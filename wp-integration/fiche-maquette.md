# Fiche maquette — insider in (référence d'intégration WordPress)

Mesurée par script (`wp-integration/audit.js`) sur `index.html` à 1440, 768 et 375. Langues : FR (référence), EN, AR (RTL).

## Fondations

| Élément | Valeur |
|---|---|
| Police | **Inter** 400 / 500 / 600 (Google Fonts). Arabe : **IBM Plex Sans Arabic** 400 / 500 / 600 |
| Encre | `#111111` (texte, boutons sombres) |
| Encre douce | `#6B6B67` (textes secondaires) |
| Fond | `#FFFFFF` · fond doux `#F4F4F1` · filets `#E6E6E1` · scène sombre `#1A1A1A` |
| Accent étoile | `#E0A526` |
| Conteneur | max 1320 px, marge latérale `clamp(16px, 3.5vw, 40px)` → contenu **100 → 1340** à 1440, **27 → 741** à 768, **16 → 359** à 375 |
| Rayons | 999 px (pastilles, boutons) · 28 px (grands blocs, hero) · 20 px (cartes) · 14 px (images de cartes) · 50 % (ronds) ; hero 22 px sous 600 |
| Ombres | carte flottante `0 20px 40px rgba(0,0,0,.18)` · barre de recherche `0 18px 50px rgba(17,17,17,.10)` · carte scène `0 30px 60px rgba(0,0,0,.30)` · survol carte `0 16px 40px rgba(17,17,17,.08)` |
| Paddings de section | `clamp(72px, 9vw, 120px)` → 120 (1440) / 72 (768, 375) |
| Points de rupture maquette | 1100 · 900 · 600 → kit Elementor : mobile 600, mobile extra 900, tablette 1100 |

## Échelle typographique (taille / interligne / graisse / approche)

| Rôle | 1440 | 768 | 375 |
|---|---|---|---|
| H1 hero | 68 / 1.08 / 500 / −0.025em | 38.4 | 38 |
| H2 section `clamp(32px,4.2vw,52px)` | 52 / 1.08 / 500 / −0.025em | 32.3 | 32 |
| Titre avec image `clamp(30px,4.4vw,54px)` | 54 / 1.15 | 33.8 | 30 |
| H2 appel `clamp(32px,4.6vw,58px)` | 58 / 1.08 | 35.3 | 32 |
| H3 carte | 20 / 1.08 / 500 / −0.02em | 20 | 20 |
| H3 atout / histoire | 18 / 1.08 / 500 | | |
| Texte courant | 16 / 1.55 / 400 | | 16 |
| Texte carte | 14 / 1.55 / 400, `#6B6B67` | | |
| Méta (majuscules) | 11 / 500 / +0.08em | | |
| Pastille | 12 / 500 / +0.04em majuscules | | |
| Bouton | 14 / 500 (petit : 13) | | |
| Logo | 19 / 600 / −0.02em + « PARIS » 9.5 / 500 / +0.34em | | |
| Mot-symbole pied de page | `clamp(64px, 17.5vw, 270px)` / 0.78 / −0.055em majuscules | 134 | 65.6 |

## Composants interactifs

Menu mobile (≤ 900) · sélecteur de langue · onglets de filtre des cartes · carrousel des quartiers (précédent/suivant, points, clavier) · accordéons FAQ · survols (cartes : ombre + translation −2 px, zoom image 1.04 ; boutons) · formulaire de contact · fenêtre d'avis · recherche dans les hôtels testés · apparition au défilement.

## Classement des sections

| Page | Section | Classement | Remplacement proposé |
|---|---|---|---|
| Toutes | Header (dans le hero) | Astra (écart possible) | En-tête transparent Astra par-dessus le hero ; sélecteur de langue Polylang |
| Toutes | Hero arrondi + carte flottante | Natif fidèle | — |
| Toutes | Barre de recherche (4 champs + bouton) | **À retravailler** | V4 n'a aucun champ de formulaire → barre d'accès rapide identique (4 cases icône + libellé + valeur, liens vers les rubriques) + bouton sombre |
| Accueil, rubriques | Filtres par onglets + cartes | Natif (équivalent) | Onglets V4 : un panneau par catégorie (cartes = composant réutilisé). Filtres quartier/budget perdus → écart |
| Accueil | Titre avec image intégrée | Natif + CSS de titre | `<em>` dans le titre, habillé en pastille-image par la CSS des titres |
| Accueil | Carrousel des quartiers (contenu injecté en JS) | **À retravailler** | Onglets V4 (5 panneaux construits) ; précédent/suivant/clavier par le JS autorisé qui bascule les onglets. Flou d'arrière-plan (`filter`) refusé → voile sombre |
| Accueil | Histoires, atouts, appel | Natif fidèle | — |
| Accueil | Formulaire de contact | WPForms Lite | Widget WPForms inséré par l'API (exception) |
| Hôtels | Liste des 46 hôtels testés + recherche | **À retravailler** | Liste statique fidèle (pas de champ de recherche en V4) |
| Hôtels, Restaurants | Fenêtre d'avis (injectée en JS) | **Remplacée** (accord utilisateur) | Formulaire WPForms « Donner mon avis » (lieu, note, prénom, avis) ; affichage public des avis retiré |
| Rubriques | Quartiers / spécialités / journée (cartes texte) | Natif fidèle | — |
| Rubriques | Atouts / conseils | Natif fidèle | — |
| Rubriques | FAQ | Natif (accordéon V4) | — |
| À visiter | Itinéraires 1-2-3 jours | Natif fidèle | — |
| Toutes | Pied de page + mot-symbole géant | Astra (écart possible) | 4 widgets + 2 HTML ; image de fond de rangée + CSS |
| Toutes | Apparition au défilement | Natif | Interactions V4 « fondu » |
