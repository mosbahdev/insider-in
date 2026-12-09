# Fusionne dans hotels.html (FR, EN, AR) la liste officielle de tous les hôtels classés de Paris
# avec nos hôtels testés (hotels-testes.json) : chaque grand quartier (#q-…) n'a qu'une liste,
# rangée par étoiles, où nos hôtels portent la mention « Testé · recommandé ».
# Source : Atout France, « Hébergements touristiques classés en France », data.gouv.fr, Licence Ouverte (etalab).
# Usage (depuis la racine du dépôt) :
#   python3 wp-integration/data/hotels-classes.py            # télécharge le CSV du jour
#   python3 wp-integration/data/hotels-classes.py fichier.csv
# Idempotent : relancer le script remplace ce qu'il avait ajouté.
# Pour ajouter ou déplacer un hôtel testé : modifiez hotels-testes.json (nom, adresse par langue,
# « booking » = identifiant de sa page booking.com/hotel/fr/<identifiant>.html)
# et, s'il figure dans la liste officielle, TESTED ci-dessous ; puis relancez ce script.
import csv, html, io, json, os, re, sys, urllib.request
from datetime import date

URL = "https://data.classement.atout-france.fr/static/exportHebergementsClasses/hebergements_classes.csv"
DATASET = "https://www.data.gouv.fr/fr/datasets/hebergements-touristiques-classes-en-france/"

# Grand quartier par code postal (mêmes identifiants que wp-integration/data/hotels-quartiers.py)
CP = {
  "75008": "champs", "75017": "champs",
  "75018": "montmartre",
  "75003": "marais", "75004": "marais",
  "75001": "louvre",
  "75002": "opera", "75009": "opera",
  "75006": "germain",
  "75014": "montparnasse", "75015": "montparnasse",
  "75007": "eiffel", "75016": "eiffel", "75116": "eiffel",
  "75011": "bastille",
}
ORDER = ["champs", "montmartre", "marais", "louvre", "opera", "germain", "montparnasse", "eiffel", "bastille", "autres"]
NAMES = {
  "champs": ("Champs-Élysées & Étoile", "Champs-Élysées & Étoile", "الشانزليزيه والإتوال"),
  "montmartre": ("Montmartre & Pigalle", "Montmartre & Pigalle", "مونمارتر وبيغال"),
  "marais": ("Le Marais", "Le Marais", "حيّ الماريه"),
  "louvre": ("Louvre & Les Halles", "Louvre & Les Halles", "اللوفر ولي هال"),
  "opera": ("Opéra & Saint-Lazare", "Opéra & Saint-Lazare", "الأوبرا وسان لازار"),
  "germain": ("Saint-Germain & Luxembourg", "Saint-Germain & Luxembourg", "سان جيرمان واللوكسمبورغ"),
  "montparnasse": ("Montparnasse & rive gauche sud", "Montparnasse & the south Left Bank", "مونبارناس وجنوب الضفة اليسرى"),
  "eiffel": ("Tour Eiffel & 16e", "Eiffel Tower & 16th", "برج إيفل والدائرة 16"),
  "bastille": ("Bastille", "Bastille", "الباستيل"),
  "autres": ("Ailleurs dans Paris", "Elsewhere in Paris", "في أماكن أخرى من باريس"),
}
ARRS = {
  "champs": "8, 17", "montmartre": "18", "marais": "3, 4", "louvre": "1", "opera": "2, 9", "germain": "6",
  "montparnasse": "14, 15", "eiffel": "7, 16", "bastille": "11", "autres": "5, 10, 12, 13, 19, 20",
}
T = {
  "fr": {"col": 0, "title": "Les hôtels de Paris, quartier par quartier.",
         "note": "Dans chaque quartier : tous les hôtels classés de 1 à 5 étoiles (liste officielle), et en tête ceux où nous avons séjourné nous-mêmes, marqués <b>Testé</b>. Demandez-nous notre avis avant de réserver.",
         "search": "Nom, rue ou arrondissement…", "search_label": "Rechercher un hôtel", "count": "hôtels",
         "all": "Toutes", "stars_label": "Filtrer par étoiles", "arr": "arr.",
         "empty": "Aucun hôtel ne correspond à cette recherche.", "rooms": "ch.",
         "badge": "Testé · recommandé",
         "more": lambda n, k, arrs: "Voir les %d hôtels du quartier <small>dont %d testé%s · %s</small>" % (n, k, "s" if k > 1 else "", arrs),
         "source": 'Hôtels classés : <a href="%s" target="_blank" rel="noopener">Atout France, hébergements touristiques classés (data.gouv.fr)</a>, Licence Ouverte. Données du %s.',
         "star": lambda n: "%d étoile%s" % (n, "s" if n > 1 else "")},
  "en": {"col": 1, "title": "Paris hotels, area by area.",
         "note": "In each area: every 1 to 5-star classified hotel (official list), with the ones we have stayed in ourselves at the top, marked <b>Tested</b>. Ask us for our opinion before you book.",
         "search": "Name, street or district…", "search_label": "Search a hotel", "count": "hotels",
         "all": "All", "stars_label": "Filter by stars", "arr": "arr.",
         "empty": "No hotel matches this search.", "rooms": "rooms",
         "badge": "Tested · recommended",
         "more": lambda n, k, arrs: "See the %d hotels in this area <small>%d tested · %s</small>" % (n, k, arrs),
         "source": 'Classified hotels: <a href="%s" target="_blank" rel="noopener">Atout France, classified tourist accommodation (data.gouv.fr)</a>, Open Licence. Data as of %s.',
         "star": lambda n: "%d star%s" % (n, "s" if n > 1 else "")},
  "ar": {"col": 2, "title": "فنادق باريس، حيًّا بحيّ.",
         "note": "في كل حيّ: كل الفنادق المصنّفة من نجمة إلى 5 نجوم (القائمة الرسمية)، وفي أعلاها الفنادق التي أقمنا فيها بأنفسنا، مع علامة <b>مجرَّب</b>. اسألونا عن رأينا قبل الحجز.",
         "search": "الاسم أو الشارع أو الدائرة…", "search_label": "ابحث عن فندق", "count": "فندقًا",
         "all": "الكل", "stars_label": "التصفية حسب النجوم", "arr": "",
         "empty": "لا يوجد فندق يطابق هذا البحث.", "rooms": "غرفة",
         "badge": "مجرَّب · ننصح به",
         "more": lambda n, k, arrs: "عرض فنادق الحيّ (%d) <small>منها %d مجرَّبة · %s</small>" % (n, k, arrs),
         "source": 'الفنادق المصنّفة: <a href="%s" target="_blank" rel="noopener">Atout France، قائمة أماكن الإقامة السياحية المصنّفة (data.gouv.fr)</a>، الرخصة المفتوحة. بيانات <bdi dir="ltr">%s</bdi>.',
         "star": lambda n: "%d %s" % (n, "نجمة" if n == 1 else "نجوم")},
}
# Hôtel testé (nom affiché dans hotels.html) -> nom dans la liste Atout France (après nice()).
# Seulement les correspondances sûres ; un hôtel testé absent d'ici reste affiché sans étoiles.
TESTED = {
  "Hôtel Champs-Élysées Friedland": "Hotel Le Friedland",
  "Hôtel Colisée": "Hôtel le Colisée",
  "Hôtel Saint-Ferdinand": "Hôtel Étoile Saint Ferdinand",
  "Hôtel Splendor": "Hôtel Splendor",
  "Hôtel Basss": "Hôtel Basss",
  "Kipling Hôtel by Happyculture": "R.kipling Hôtel",
  "Hôtel Joséphine": "Hôtel Joséphine",
  "Hôtel Charles V": "Hôtel Charles V",
  "Hôtel Jacques de Molay": "Hôtel Jacques de Molay",
  "Hôtel Neuve": "Hôtel de Neuve by Happyculture",
  "Hôtel Crayon Rouge": "Hôtel Crayon Rouge",
  "Hôtel Handsome": "Hôtel Handsome",
  "Hôtel Odyssée": "Hôtel Odyssey",
  "Hôtel Louvre Opéra": "Hôtel Paris Louvre Opéra",
  "Hôtel Aston": "Hôtel Aston",
  "Hôtel Cardinal": "Hôtel le Cardinal",
  "Hôtel Cervantes by Happyculture": "Hôtel Cervantes",
  "Maison Nabi by Happyculture": "Hôtel la Maison Nabis",
  "Hôtel de Seine": "Hôtel de Seine",
  "Hôtel Trianon Rive Gauche": "Hôtel Trianon Rive Gauche",
  "Victoria Palace Hôtel": "Victoria Palace Hôtel",
  "Hôtel Bob": "Bob Hôtel & Coworking",
  "Hôtel Abaca": "Hôtel Abaca Messidor",
  "Résidence Foch": "Hôtel Résidence Foch",
  "Hôtel Ohm by Happyculture": "Hôtel Ohm by Happyculture",
  "Hôtel Exquis": "Hôtel Exquis",
  "Flanelle Hôtel": "Hôtel Flanelles",
}
PREP = {"de", "du", "des", "et", "à", "au", "aux", "sur", "en", "by", "the", "of", "and", "d"}
ART = {"la", "le", "les", "l"}
ROMAN = re.compile(r"^(i|ii|iii|iv|v|vi|vii|viii|ix|x|xii)$")

def nice(name):
  """« HÔTEL DE L'ÉLYSÉE » -> « Hôtel de l'Élysée », « FOUQUET'S » -> « Fouquet's »"""
  out, prev = [], ""
  for i, w in enumerate(re.split(r"(\s+|-|')", name.strip().lower())):
    if not w or re.fullmatch(r"\s+|-|'", w):
      out.append(w)
      continue
    if i > 0 and out[-1] == "'" and w in ("s", "t"):
      out.append(w)
    elif i > 0 and ROMAN.match(w):
      out.append(w.upper())
    elif i > 0 and (w in PREP or (w in ART and prev in PREP)):
      out.append(w)
    else:
      out.append(w[0].upper() + w[1:])
    prev = w
  return "".join(out)

def arr_label(cp, lang):
  n = 16 if cp == "75116" else int(cp[-2:])
  if lang == "fr":
    return "%d<sup>%s</sup> arr." % (n, "er" if n == 1 else "e")
  if lang == "en":
    suf = "st" if n in (1, 21) else "nd" if n == 2 else "rd" if n == 3 else "th"
    return "%d%s arr." % (n, suf)
  return "الدائرة %d" % n

def arr_list(qid, lang):
  nums = [int(x) for x in ARRS[qid].split(", ")]
  if lang == "ar":
    return "الدوائر " + "، ".join(str(n) for n in nums) if len(nums) > 1 else "الدائرة %d" % nums[0]
  return ", ".join(re.sub(r" arr\.$", "", arr_label("750%02d" % n, lang)) for n in nums) + " arr."

def load(path):
  if path:
    raw = open(path, encoding="utf-8").read()
  else:
    raw = urllib.request.urlopen(URL, timeout=120).read().decode("utf-8")
  rows = csv.DictReader(io.StringIO(raw), delimiter=";")
  hotels = []
  for r in rows:
    if r["TYPOLOGIE ÉTABLISSEMENT"] != "HÔTEL DE TOURISME" or not r["CODE POSTAL"].startswith("75"):
      continue
    m = re.match(r"(\d)", r["CLASSEMENT"])
    if not m:
      continue
    site = r["SITE INTERNET"].strip()
    if site.startswith("www."):
      site = "https://" + site
    hotels.append({
      "name": nice(r["NOM COMMERCIAL"]), "stars": int(m.group(1)), "addr": nice(r["ADRESSE"]) if r["ADRESSE"].isupper() else r["ADRESSE"].strip(),
      "cp": r["CODE POSTAL"].strip(), "rooms": r["NOMBRE DE CHAMBRES"].strip(),
      "site": site if re.match(r"https?://[^\s\"<>]+$", site) else "",
      "q": CP.get(r["CODE POSTAL"].strip(), "autres"),
    })
  return hotels

STAR = '<svg width="12" height="12" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="m12 2.5 2.9 6.1 6.6.8-4.9 4.6 1.3 6.6L12 17.3l-5.9 3.3 1.3-6.6L2.5 9.4l6.6-.8Z"/></svg>'
I = "            "

def classed_li(h, t, lang):
  e = html.escape
  name = "<bdi>%s</bdi>" % e(h["name"])
  if h["site"]:
    name = '<a href="%s" target="_blank" rel="noopener nofollow">%s</a>' % (e(h["site"], quote=True), name)
  rooms = (" · %s %s" % (h["rooms"], t["rooms"])) if h["rooms"].isdigit() else ""
  return '<li data-stars="%d"><span class="classed__name">%s</span><span class="classed__stars" role="img" aria-label="%s">%s</span><span class="classed__addr"><bdi>%s</bdi> · %s%s</span></li>' % (
    h["stars"], name, t["star"](h["stars"]), "★" * h["stars"], e(h["addr"]), arr_label(h["cp"], lang), rooms)

TESTES = os.path.join(os.path.dirname(os.path.abspath(__file__)), "hotels-testes.json")

def tested_li(x, h, t, lang):
  """Hôtel testé : même ligne que les autres, avec la mention « Testé · recommandé »."""
  e = html.escape
  stars = ('<span class="classed__stars" role="img" aria-label="%s">%s</span>' % (t["star"](h["stars"]), "★" * h["stars"])) if h else ""
  if h:
    rooms = (" · %s %s" % (h["rooms"], t["rooms"])) if h["rooms"].isdigit() else ""
    addr = "<bdi>%s</bdi> · %s%s" % (e(h["addr"]), arr_label(h["cp"], lang), rooms)
  else:
    addr = x["meta"]
  bk = ' data-bk="%s"' % e(x["booking"], quote=True) if x.get("booking") else ""
  return '<li class="is-tested"%s%s><span class="classed__name tried__name"><bdi>%s</bdi></span>%s<span class="tried__tags"><span class="tried__badge">%s</span></span>%s</li>' % (
    ' data-stars="%d"' % h["stars"] if h else "", bk, e(x["name"]), stars, t["badge"],
    '<span class="classed__addr">%s</span>' % addr if addr else "")

def clean(page):
  """Retire ce que ce script avait ajouté hors des quartiers (pour pouvoir le relancer)."""
  page = re.sub(r"\n?[ ]*<!-- classés:début -->.*?<!-- classés:fin -->", "", page, flags=re.S)
  page = re.sub(r"\n*    <!-- =+ HÔTELS CLASSÉS \(début\) =+ -->.*?<!-- =+ HÔTELS CLASSÉS \(fin\) =+ -->", "", page, flags=re.S)
  return page

def merge(page, hotels, lang, day, testes):
  t = T[lang]
  page = clean(page)
  by_name = {h["name"].lower(): h for h in hotels}
  used = {id(by_name[v.lower()]) for v in TESTED.values() if v.lower() in by_name}
  total = 0
  # Chaque quartier : une seule liste, hôtels testés mêlés aux autres, par étoiles puis par nom
  def group(m):
    nonlocal total
    qid = m.group(2)
    rows = []
    for x in testes.get(qid, []):
      h = by_name.get(TESTED.get(x["name"], "").lower())
      rows.append(((-(h["stars"] if h else 0), x["name"].lower()), tested_li(x, h, t, lang)))
    tested_n = len(rows)
    rows += [((-h["stars"], h["name"].lower()), classed_li(h, t, lang)) for h in hotels if h["q"] == qid and id(h) not in used]
    rows.sort(key=lambda r: r[0])
    n = len(rows)
    total += n
    head = re.sub(r"(<h3>.*?) <span>\d+</span></h3>", lambda x: "%s <span>%d</span></h3>" % (x.group(1), n), m.group(1), count=1)
    lis = ["  " + r[1] for r in rows]
    if n > tested_n:
      body = ['<details class="tried__more">', '  <summary>%s</summary>' % t["more"](n, tested_n, arr_list(qid, lang)),
              '  <ul class="classed-list">'] + ["  " + l for l in lis] + ["  </ul>", "</details>"]
    else:
      body = ['<ul class="classed-list">'] + lis + ["</ul>"]
    return head + "\n".join("            " + l for l in body) + m.group(3)
  page = re.sub(r'(<div class="tried__group tried__group--q[^"]*" id="q-([\w-]+)">\n[^\n]*<div class="tried__head">[^\n]*\n)(?s:.*?)(\n          </div>)', group, page)
  # 3. En-tête, compteur, étoiles et source
  sec = page.index('id="testes"')
  end = page.index("</section>", sec)
  part = page[sec:end]
  part = re.sub(r'<h2 class="h2">.*?</h2>', '<h2 class="h2">%s</h2>' % t["title"], part, count=1)
  part = re.sub(r'<p class="muted head__note">.*?</p>', '<p class="muted head__note">%s</p>' % t["note"], part, count=1)
  part = re.sub(r'(<input type="search" id="tried-search") placeholder="[^"]*" aria-label="[^"]*"', r'\1 placeholder="%s" aria-label="%s"' % (t["search"], t["search_label"]), part, count=1)
  part = re.sub(r'<strong id="tried-count">\d+</strong> [^<]*</p>', '<strong id="tried-count">%d</strong> %s</p>' % (total, t["count"]), part, count=1)
  part = re.sub(r'<p class="empty" id="tried-empty" hidden>.*?</p>', '<p class="empty" id="tried-empty" hidden>%s</p>' % t["empty"], part, count=1)
  stars = ['<!-- classés:début -->', '<div class="classed-stars" role="group" aria-label="%s">' % t["stars_label"],
           '  <button type="button" data-stars="all" aria-pressed="true">%s</button>' % t["all"]]
  for k in range(5, 0, -1):
    stars.append('  <button type="button" data-stars="%d" aria-pressed="false" aria-label="%s">%d %s</button>' % (k, t["star"](k), k, STAR))
  stars += ["</div>", "<!-- classés:fin -->"]
  part = part.replace('        <nav class="tried-nav"', "\n".join("        " + x for x in stars) + '\n        <nav class="tried-nav"', 1)
  src = ["<!-- classés:début -->", '<p class="classed-source">%s</p>' % (t["source"] % (DATASET, day)), "<!-- classés:fin -->"]
  part = re.sub(r'(<p class="empty" id="tried-empty" hidden>.*?</p>)', lambda x: x.group(1) + "\n" + "\n".join("        " + y for y in src), part, count=1)
  return page[:sec] + part + page[end:], total

def main():
  hotels = load(sys.argv[1] if len(sys.argv) > 1 else None)
  day = date.today().strftime("%d/%m/%Y")
  testes = json.load(open(TESTES, encoding="utf-8"))
  for path, lang in [("hotels.html", "fr"), ("en/hotels.html", "en"), ("ar/hotels.html", "ar")]:
    page = open(path, encoding="utf-8").read()
    page, total = merge(page, hotels, lang, day, testes[lang])
    open(path, "w", encoding="utf-8").write(page)
    print(path, total, "hôtels")

if __name__ == "__main__":
  main()
