# Passage de « insider in » à « GO PARIS » (logo, textes, titres).
# Idempotent : relancer le script ne change rien une fois la marque en place.
# Lancer depuis la racine du dépôt : python3 wp-integration/data/rebrand-go-paris.py
#
# Ne touche PAS aux identifiants techniques (stockage des favoris « insider-favs »,
# window.INSIDER_INDEX, API WordPress des avis « insider/v1 ») pour ne rien casser.
import glob
import re

def mark(uid):
    """Monogramme GO PARIS en ligne : le G suit la couleur du texte (currentColor), la tour reste rouge."""
    return (
        f'<svg class="logo__mark gp-mark" viewBox="0 0 48 48" aria-hidden="true"><defs>'
        f'<g id="gpt-{uid}"><rect x="21.4" y="2.2" width="1.2" height="5.4" rx=".6"/><path d="M20.7 7.4h2.6l1.5 9.6h-5.6z"/>'
        f'<rect x="17.9" y="16.6" width="8.2" height="1.8" rx=".5"/><path d="M19.4 18.4h5.2l2.2 8h-9.6z"/>'
        f'<rect x="15.9" y="26.2" width="12.2" height="2" rx=".6"/><path d="M16.9 28.2h10.2l3.6 11.4h-4.1q-2.2-6.8-4.6-6.8t-4.6 6.8h-4.1z"/></g>'
        f'<mask id="gpm-{uid}"><rect width="48" height="48" fill="#fff"/><use href="#gpt-{uid}" fill="#000" stroke="#000" stroke-width="3.2" stroke-linejoin="round"/></mask></defs>'
        f'<path mask="url(#gpm-{uid})" d="M38.6 13.2A18 18 0 1 0 41.8 27H31" fill="none" stroke="currentColor" stroke-width="4.6" stroke-linecap="round" stroke-linejoin="round"/>'
        f'<use href="#gpt-{uid}" fill="#D92532"/></svg>'
    )

WORD = '<span class="gp-word">GO <span>PARIS</span></span>'

def rebrand(s, is_ruby=False):
    # 1. Pictogrammes des en-têtes et pieds de page (ancien « i » tour Eiffel ou monogramme déjà posé)
    n = [0]
    def repl_mark(m):
        n[0] += 1
        return mark(("h", "f", "x", "y")[min(n[0] - 1, 3)])
    s = re.sub(r'<svg class="logo__mark[^"]*".*?</svg>', repl_mark, s, flags=re.S)
    # 2. Textes du logo
    s = re.sub(r'<span class="logo__text">insider in<small>[^<]*</small></span>', f'<span class="logo__text">{WORD}</span>', s)
    s = re.sub(r'<span><b>insider in</b><small>[^<]*</small></span>', WORD, s)
    # 3. Le nom partout ailleurs
    for a, b in [("insider in Paris", "GO PARIS"), ("insider in باريس", "GO PARIS"),
                 ("d'insider in", "de GO PARIS"), ("insider in", "GO PARIS")]:
        s = s.replace(a, b)
    return s

files = (glob.glob("*.html") + glob.glob("en/*.html") + glob.glob("ar/*.html")
         + glob.glob("wp-integration/data/*.rb") + ["assets/css/style.css", "assets/js/main.js", "wp-integration/fiche-maquette.md"])
for f in files:
    s = open(f, encoding="utf-8").read()
    t = rebrand(s)
    if t != s:
        open(f, "w", encoding="utf-8").write(t)
        print("mis à jour :", f)
