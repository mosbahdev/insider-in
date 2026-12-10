# Maquettes de style GO PARIS

Propositions visuelles pour la page d'accueil, servant de référence pour la refonte.
Ce ne sont pas des pages du site (`noindex`, aucun lien depuis la navigation).
Page d'ensemble : `maquettes.html` à la racine.

| Fichier | Style |
|---|---|
| `1-sombre-*.html` | Sombre et chic : fond bleu nuit, bloc logo doré, grande photo ronde, sélection en mosaïque, expériences numérotées, lettre d'information |
| `2-lumineux-*.html` | Magazine lumineux : fond ivoire, titres Cormorant Garamond en italique, photo à bord ondulé, quartiers du moment, bloc « Paris secret » |
| `3-illustre-*.html` | Clair et illustré : illustration au trait (tour Eiffel, avion, valise), recherche Où / Quand / Envie, incontournables, services numérotés, vrais chiffres du site |

Pour appliquer une proposition au site :

- Garder toutes les fonctions existantes : recherche `#mc-q`, favoris `insider-favs`, carte Leaflet, filtres, avis, liens de réservation, formulaire, routes.
- Garder les trois langues FR, EN et AR.
- Passer par les générateurs de `wp-integration/data/` : `build-accueil.rb` et `goparis.py`, avec `assets/css/goparis.css`.
- Ne pas inventer de notes, de prix ni d'avis : les maquettes n'en affichent volontairement pas.
- Les blocs `data-picture-slot` sont des emplacements de photos. La lettre d'information et la vidéo n'existent pas encore sur le site.
