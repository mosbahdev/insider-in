<?php
/**
 * Plugin Name: insider in — Avis des visiteurs
 * Description: Reçoit les avis laissés sur le site insider in (hôtels, restaurants) et les enregistre comme commentaires en attente de validation. Les avis approuvés sont renvoyés au site par l'API REST.
 * Version: 1.0.0
 * Author: moussaa's world
 *
 * Installation : copier ce fichier dans wp-content/mu-plugins/ (WordPress le charge automatiquement).
 *
 * Fonctionnement :
 *  - Tous les avis sont rattachés à une page cachée « Avis des visiteurs » (créée automatiquement).
 *  - Chaque avis garde le lieu concerné (insider_place), la note de 1 à 5 (insider_rating) et la langue (insider_lang).
 *  - Un avis n'est JAMAIS publié directement : il attend votre approbation dans Commentaires.
 *
 * API :
 *  GET  /wp-json/insider/v1/reviews?place=<id>   → avis approuvés d'un lieu
 *  GET  /wp-json/insider/v1/summary              → nombre d'avis et note moyenne par lieu
 *  POST /wp-json/insider/v1/reviews              → envoi d'un avis (place, name, rating, text, lang, website = piège à robots)
 */

if (!defined('ABSPATH')) {
    exit;
}

const INSIDER_REVIEWS_OPTION = 'insider_reviews_page_id';
const INSIDER_PLACE_PATTERN  = '/^[a-z0-9-]{2,80}$/';

/* ------------------------------------------------------------------
 * Page support (cachée) qui porte tous les avis
 * ------------------------------------------------------------------ */
function insider_reviews_page_id(): int
{
    $id = (int) get_option(INSIDER_REVIEWS_OPTION);
    if ($id && get_post($id)) {
        return $id;
    }
    $id = wp_insert_post([
        'post_type'      => 'page',
        'post_status'    => 'private',
        'post_title'     => 'Avis des visiteurs (insider in)',
        'post_content'   => 'Page technique : elle regroupe les avis laissés sur le site insider in. Ne pas supprimer.',
        'comment_status' => 'open',
    ]);
    if (is_wp_error($id) || !$id) {
        return 0;
    }
    update_option(INSIDER_REVIEWS_OPTION, (int) $id, false);
    return (int) $id;
}

/* Un avis envoyé par le site part toujours en modération (sauf spam détecté). */
add_filter('pre_comment_approved', function ($approved, $data) {
    if ((int) ($data['comment_post_ID'] ?? 0) === (int) get_option(INSIDER_REVIEWS_OPTION)
        && $approved !== 'spam' && $approved !== 'trash' && !is_wp_error($approved)) {
        return 0;
    }
    return $approved;
}, 99, 2);

/* ------------------------------------------------------------------
 * API REST
 * ------------------------------------------------------------------ */
add_action('rest_api_init', function () {

    register_rest_route('insider/v1', '/reviews', [
        [
            'methods'             => 'GET',
            'permission_callback' => '__return_true',
            'args'                => [
                'place' => ['required' => true, 'type' => 'string', 'validate_callback' => 'insider_valid_place'],
            ],
            'callback'            => function (WP_REST_Request $req) {
                $comments = get_comments([
                    'post_id'    => insider_reviews_page_id(),
                    'status'     => 'approve',
                    'meta_key'   => 'insider_place',
                    'meta_value' => $req['place'],
                    'orderby'    => 'comment_date_gmt',
                    'order'      => 'DESC',
                    'number'     => 50,
                ]);
                return array_map(function ($c) {
                    return [
                        'name'   => $c->comment_author,
                        'rating' => (int) get_comment_meta($c->comment_ID, 'insider_rating', true),
                        'text'   => $c->comment_content,
                        'date'   => mysql_to_rfc3339($c->comment_date_gmt) . 'Z',
                        'lang'   => get_comment_meta($c->comment_ID, 'insider_lang', true) ?: 'fr',
                    ];
                }, $comments);
            },
        ],
        [
            'methods'             => 'POST',
            'permission_callback' => '__return_true',
            'callback'            => 'insider_reviews_create',
        ],
    ]);

    register_rest_route('insider/v1', '/summary', [
        'methods'             => 'GET',
        'permission_callback' => '__return_true',
        'callback'            => function () {
            $out = [];
            $comments = get_comments([
                'post_id' => insider_reviews_page_id(),
                'status'  => 'approve',
                'fields'  => 'ids',
                'number'  => 0,
            ]);
            foreach ($comments as $id) {
                $place  = get_comment_meta($id, 'insider_place', true);
                $rating = (int) get_comment_meta($id, 'insider_rating', true);
                if (!$place || $rating < 1) {
                    continue;
                }
                $out[$place]['count'] = ($out[$place]['count'] ?? 0) + 1;
                $out[$place]['sum']   = ($out[$place]['sum'] ?? 0) + $rating;
            }
            foreach ($out as $place => $v) {
                $out[$place] = ['count' => $v['count'], 'avg' => round($v['sum'] / $v['count'], 1)];
            }
            return (object) $out;
        },
    ]);
});

function insider_valid_place($value): bool
{
    return is_string($value) && preg_match(INSIDER_PLACE_PATTERN, $value) === 1;
}

function insider_reviews_create(WP_REST_Request $req)
{
    // Piège à robots : ce champ est invisible pour les humains.
    if (trim((string) $req['website']) !== '') {
        return new WP_REST_Response(['status' => 'pending'], 201);
    }

    $place  = (string) $req['place'];
    $name   = trim(wp_strip_all_tags((string) $req['name']));
    $text   = trim(wp_strip_all_tags((string) $req['text']));
    $rating = (int) $req['rating'];
    $lang   = in_array($req['lang'], ['fr', 'en', 'ar'], true) ? $req['lang'] : 'fr';

    if (!insider_valid_place($place)) {
        return new WP_Error('insider_place', 'Lieu inconnu.', ['status' => 400]);
    }
    if ($name === '' || mb_strlen($name) > 60) {
        return new WP_Error('insider_name', 'Prénom manquant ou trop long.', ['status' => 400]);
    }
    if ($rating < 1 || $rating > 5) {
        return new WP_Error('insider_rating', 'La note doit être comprise entre 1 et 5.', ['status' => 400]);
    }
    if (mb_strlen($text) < 10 || mb_strlen($text) > 1500) {
        return new WP_Error('insider_text', "L'avis doit faire entre 10 et 1500 caractères.", ['status' => 400]);
    }

    // Limite simple : 5 avis par adresse IP toutes les 10 minutes.
    $ip  = $_SERVER['REMOTE_ADDR'] ?? '';
    $key = 'insider_rl_' . md5($ip);
    $hits = (int) get_transient($key);
    if ($hits >= 5) {
        return new WP_Error('insider_rate', 'Trop d\'avis envoyés. Réessayez dans quelques minutes.', ['status' => 429]);
    }
    set_transient($key, $hits + 1, 10 * MINUTE_IN_SECONDS);

    $page = insider_reviews_page_id();
    if (!$page) {
        return new WP_Error('insider_page', 'Stockage des avis indisponible.', ['status' => 500]);
    }

    // wp_new_comment applique les protections WordPress (doublons, flood, anti-spam)
    // et prévient le modérateur par e-mail selon vos réglages.
    $id = wp_new_comment([
        'comment_post_ID'      => $page,
        'comment_author'       => $name,
        'comment_author_email' => '',
        'comment_author_url'   => '',
        'comment_content'      => $text,
        'comment_type'         => 'comment',
        'comment_meta'         => [
            'insider_place'  => $place,
            'insider_rating' => $rating,
            'insider_lang'   => $lang,
        ],
    ], true);

    if (is_wp_error($id)) {
        $code = $id->get_error_code() === 'comment_duplicate' ? 409 : 400;
        return new WP_Error($id->get_error_code(), $id->get_error_message(), ['status' => $code]);
    }

    return new WP_REST_Response(['status' => 'pending'], 201);
}

/* ------------------------------------------------------------------
 * Administration : colonnes « Lieu » et « Note » dans Commentaires
 * ------------------------------------------------------------------ */
add_filter('manage_edit-comments_columns', function ($cols) {
    $cols['insider_place']  = 'Lieu (insider in)';
    $cols['insider_rating'] = 'Note';
    return $cols;
});

add_action('manage_comments_custom_column', function ($col, $id) {
    if ($col === 'insider_place') {
        echo esc_html(get_comment_meta($id, 'insider_place', true));
    }
    if ($col === 'insider_rating') {
        $r = (int) get_comment_meta($id, 'insider_rating', true);
        echo $r ? esc_html(str_repeat('★', $r) . str_repeat('☆', 5 - $r)) : '';
    }
}, 10, 2);
