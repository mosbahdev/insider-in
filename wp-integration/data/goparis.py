"""Identité GO PARIS sur toutes les pages HTML (FR à la racine, en/ et ar/).

- logo : le G doré qui entoure la tour Eiffel, et le nom « GO PARIS » ;
- nom du site dans les titres, le pied de page et les mentions (« insider in » -> « GO PARIS ») ;
- polices Playfair Display (titres) et Inter (texte), IBM Plex Sans Arabic en arabe ;
- feuille assets/css/goparis.css chargée en dernier (palette navy, or, ivoire) ;
- icônes Rechercher et Favoris dans l'en-tête des pages du guide.

Le script est idempotent. build-accueil.rb l'appelle à la fin ; on peut aussi le lancer seul :
    python3 wp-integration/data/goparis.py
"""
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parents[2]
VERSION = "71"

TOWER = ('<rect x="21.4" y="2.2" width="1.2" height="5.4" rx=".6"/><path d="M20.7 7.4h2.6l1.5 9.6h-5.6z"/>'
         '<rect x="17.9" y="16.6" width="8.2" height="1.8" rx=".5"/><path d="M19.4 18.4h5.2l2.2 8h-9.6z"/>'
         '<rect x="15.9" y="26.2" width="12.2" height="2" rx=".6"/>'
         '<path d="M16.9 28.2h10.2l3.6 11.4h-4.1q-2.2-6.8-4.6-6.8t-4.6 6.8h-4.1z"/>')


def mark(uid, cls='class="logo__mark" ', size=""):
    """Le G doré autour de la tour Eiffel (la tour prend la couleur du texte)."""
    return (f'<svg {cls}{size}viewBox="0 0 48 48" aria-hidden="true"><defs><g id="gpt{uid}">{TOWER}</g>'
            f'<mask id="gpm{uid}"><rect width="48" height="48" fill="#fff"/><use href="#gpt{uid}" fill="#000" stroke="#000" stroke-width="3.2" stroke-linejoin="round"/></mask></defs>'
            f'<path mask="url(#gpm{uid})" d="M38.6 13.2A18 18 0 1 0 41.8 27H31" fill="none" stroke="#D6AD62" stroke-width="4.6" stroke-linecap="round" stroke-linejoin="round"/>'
            f'<use href="#gpt{uid}" fill="currentColor"/></svg>')


TXT = {
    "fr": {"tag": "Guide de Paris", "home": "GO PARIS, accueil", "search": "Rechercher", "fav": "Favoris"},
    "en": {"tag": "Paris guide", "home": "GO PARIS, home", "search": "Search", "fav": "Favourites"},
    "ar": {"tag": "دليل باريس", "home": "GO PARIS، الصفحة الرئيسية", "search": "ابحث", "fav": "المفضلة"},
}
ICON_SEARCH = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="M20 20l-4-4"/></svg>'
ICON_FAV = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10z"/></svg>'
FONTS = "family=Inter:wght@400;500;600;700&family=Jost:wght@300;400;500&family=Playfair+Display:ital,wght@0,500;0,600;0,700;1,500;1,600&display=swap"


def add_class(attrs, cls):
    m = re.search(r'class="([^"]*)"', attrs)
    if not m:
        return f'{attrs} class="{cls}"'
    if cls in m.group(1).split():
        return attrs
    return attrs.replace(m.group(0), f'class="{m.group(1)} {cls}"', 1)


def rebrand(path, lang):
    s = path.read_text(encoding="utf-8")
    t = TXT[lang]
    up = "" if lang == "fr" else "../"
    n = iter(range(1, 100))

    # Logo des pages du guide (en-tête et pied de page)
    s = re.sub(r'<svg class="logo__mark".*?</svg>', lambda m: mark(next(n)), s, flags=re.S)
    s = re.sub(r'<span class="logo__text">.*?</small></span>',
               f'<span class="logo__text">GO PARIS<small>{t["tag"]}</small></span>', s, flags=re.S)
    s = re.sub(r'(class="logo" aria-label=")[^"]*(")', rf'\g<1>{t["home"]}\2', s)

    # Nom du site
    s = s.replace("insider in Paris", "GO PARIS").replace("insider in باريس", "GO PARIS")
    s = s.replace("d'insider in", "de GO PARIS").replace("insider in", "GO PARIS")

    # Polices
    fonts = ("family=IBM+Plex+Sans+Arabic:wght@400;500;600&family=Noto+Kufi+Arabic:wght@300;400;500&" if lang == "ar" else "") + FONTS
    if path.name == "index.html":  # salutation de l'accueil : Cormorant Garamond (et Aref Ruqaa en arabe)
        fonts = ("family=Aref+Ruqaa:wght@700&" if lang == "ar" else "family=Cormorant+Garamond:ital,wght@0,600;1,600&") + fonts
    s = re.sub(r'(https://fonts\.googleapis\.com/css2\?)[^"]*', rf"\g<1>{fonts}", s)

    # Couleur de la barre du navigateur sur téléphone
    s = re.sub(r'\n  <meta name="theme-color"[^>]*>', "", s)
    s = s.replace('<meta name="viewport"', '<meta name="theme-color" content="#1C1A17">\n  <meta name="viewport"', 1)

    # Feuille GO PARIS, toujours en dernier
    s = re.sub(r'\n  <link rel="stylesheet" href="[^"]*goparis\.css[^"]*">', "", s)
    s = s.replace("</head>", f'  <link rel="stylesheet" href="{up}assets/css/goparis.css?v={VERSION}">\n</head>', 1)

    # Refonte animée : thème partagé (après goparis.css) et animations, sur toutes les pages
    s = re.sub(r'\n  <link rel="stylesheet" href="[^"]*theme\.css[^"]*">', "", s)
    s = s.replace("</head>", f'  <link rel="stylesheet" href="{up}assets/css/theme.css?v={VERSION}">\n</head>', 1)
    s = re.sub(r'\n  <script src="[^"]*motion\.js[^"]*"></script>', "", s)
    s = s.replace("</body>", f'  <script src="{up}assets/js/motion.js?v={VERSION}"></script>\n</body>', 1)
    # Sans JavaScript tout reste visible : motion.js retire la classe no-js
    s = re.sub(r'<body([^>]*)>', lambda m: "<body" + add_class(m.group(1), "no-js") + ">", s, count=1)

    # Icônes Rechercher et Favoris dans l'en-tête des pages du guide
    s = re.sub(r'<span class="gp-icons">.*?</a></span>\n            ', "", s, flags=re.S)
    icons = (f'<span class="gp-icons"><a class="gp-icon" href="index.html#explorer" aria-label="{t["search"]}">{ICON_SEARCH}</a>'
             f'<a class="gp-icon" href="favoris.html" aria-label="{t["fav"]}">{ICON_FAV}</a></span>')
    s = s.replace('<div class="header-actions">\n            <nav class="lang"',
                  f'<div class="header-actions">\n            {icons}\n            <nav class="lang"', 1)
    path.write_text(s, encoding="utf-8")


def main():
    for d, lang in (("", "fr"), ("en", "en"), ("ar", "ar")):
        for p in sorted((ROOT / d).glob("*.html")):
            rebrand(p, lang)
    # Icône de l'onglet du navigateur
    fav = mark("f", cls="", size='xmlns="http://www.w3.org/2000/svg" ').replace('aria-hidden="true"', "").replace('fill="currentColor"', 'fill="#1C1A17"')
    (ROOT / "assets/img/logo-mark.svg").write_text(fav + "\n", encoding="utf-8")
    print("GO PARIS : identité appliquée à toutes les pages")


if __name__ == "__main__":
    main()
