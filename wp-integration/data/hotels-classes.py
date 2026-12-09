# Ajoute à hotels.html (FR, EN, AR) la liste officielle de tous les hôtels classés de Paris,
# rangés dans les mêmes grands quartiers que « Les hôtels testés ».
# Source : Atout France, « Hébergements touristiques classés en France », data.gouv.fr, Licence Ouverte (etalab).
# Usage (depuis la racine du dépôt) :
#   python3 wp-integration/data/hotels-classes.py            # télécharge le CSV du jour
#   python3 wp-integration/data/hotels-classes.py fichier.csv
# Idempotent : relancer le script remplace le bloc entre les marqueurs.
import csv, html, io, re, sys, urllib.request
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
  "fr": {"col": 0, "title": "Tous les hôtels classés de Paris.",
         "note": "La liste officielle des hôtels classés de 1 à 5 étoiles, rangée par grand quartier. Ce ne sont pas des hôtels testés par nous : pour un avis, demandez-nous.",
         "search": "Nom, rue ou arrondissement…", "search_label": "Rechercher un hôtel classé", "count": "hôtels",
         "all": "Toutes", "stars_label": "Filtrer par étoiles", "nav": "Aller au quartier", "arr": "arr.",
         "empty": "Aucun hôtel classé ne correspond à cette recherche.", "rooms": "ch.",
         "source": 'Source : <a href="%s" target="_blank" rel="noopener">Atout France, hébergements touristiques classés (data.gouv.fr)</a>, Licence Ouverte. Données du %s.',
         "star": lambda n: "%d étoile%s" % (n, "s" if n > 1 else "")},
  "en": {"col": 1, "title": "Every classified hotel in Paris.",
         "note": "The official list of 1 to 5-star classified hotels, sorted by area. These are not hotels we have tested: ask us for an opinion.",
         "search": "Name, street or district…", "search_label": "Search a classified hotel", "count": "hotels",
         "all": "All", "stars_label": "Filter by stars", "nav": "Jump to an area", "arr": "arr.",
         "empty": "No classified hotel matches this search.", "rooms": "rooms",
         "source": 'Source: <a href="%s" target="_blank" rel="noopener">Atout France, classified tourist accommodation (data.gouv.fr)</a>, Open Licence. Data as of %s.',
         "star": lambda n: "%d star%s" % (n, "s" if n > 1 else "")},
  "ar": {"col": 2, "title": "كل الفنادق المصنّفة في باريس.",
         "note": "القائمة الرسمية للفنادق المصنّفة من نجمة إلى 5 نجوم، مرتّبة حسب الحيّ. هذه ليست فنادق جرّبناها بأنفسنا: اسألونا عن رأينا.",
         "search": "الاسم أو الشارع أو الدائرة…", "search_label": "ابحث عن فندق مصنّف", "count": "فندقًا",
         "all": "الكل", "stars_label": "التصفية حسب النجوم", "nav": "انتقل إلى الحيّ", "arr": "",
         "empty": "لا يوجد فندق مصنّف يطابق هذا البحث.", "rooms": "غرفة",
         "source": 'المصدر: <a href="%s" target="_blank" rel="noopener">Atout France، قائمة أماكن الإقامة السياحية المصنّفة (data.gouv.fr)</a>، الرخصة المفتوحة. بيانات <bdi dir="ltr">%s</bdi>.',
         "star": lambda n: "%d %s" % (n, "نجمة" if n == 1 else "نجوم")},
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

def section(hotels, lang, day):
  t = T[lang]
  e = html.escape
  out = ["    <!-- ============ HÔTELS CLASSÉS (début) ============ -->",
         '    <section class="section" id="classes" style="padding-top: 0;">',
         '      <div class="wrap">',
         '        <div class="head reveal">',
         '          <h2 class="h2">%s</h2>' % t["title"],
         '          <p class="muted head__note">%s</p>' % t["note"],
         "        </div>",
         '        <div class="tried-bar reveal">',
         '          <label class="tried-search">',
         '            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>',
         '            <input type="search" id="classed-search" placeholder="%s" aria-label="%s" autocomplete="off">' % (t["search"], t["search_label"]),
         "          </label>",
         '          <p class="tried-count"><strong id="classed-count">%d</strong> %s</p>' % (len(hotels), t["count"]),
         "        </div>",
         '        <div class="classed-stars" role="group" aria-label="%s">' % t["stars_label"],
         '          <button type="button" data-stars="all" aria-pressed="true">%s</button>' % t["all"]]
  for n in range(5, 0, -1):
    out.append('          <button type="button" data-stars="%d" aria-pressed="false" aria-label="%s">%d %s</button>' % (n, t["star"](n), n, STAR))
  out.append("        </div>")
  out.append('        <nav class="tried-nav" aria-label="%s">' % t["nav"])
  for qid in ORDER:
    out.append('          <a href="#c-%s">%s</a>' % (qid, NAMES[qid][t["col"]]))
  out.append("        </nav>")
  out.append('        <div class="classed">')
  for qid in ORDER:
    group = sorted((h for h in hotels if h["q"] == qid), key=lambda h: (-h["stars"], h["name"].lower()))
    if not group:
      continue
    out.append('          <details class="classed__group" id="c-%s">' % qid)
    out.append('            <summary><span class="classed__title">%s</span><span class="classed__arr">%s</span><span class="classed__n">%d</span></summary>' % (
      NAMES[qid][t["col"]], arr_list(qid, lang), len(group)))
    out.append('            <ul class="classed-list">')
    for h in group:
      name = "<bdi>%s</bdi>" % e(h["name"])
      if h["site"]:
        name = '<a href="%s" target="_blank" rel="noopener nofollow">%s</a>' % (e(h["site"], quote=True), name)
      rooms = (" · %s %s" % (h["rooms"], t["rooms"])) if h["rooms"].isdigit() else ""
      out.append('              <li data-stars="%d"><span class="classed__name">%s</span><span class="classed__stars" role="img" aria-label="%s">%s</span><span class="classed__addr"><bdi>%s</bdi> · %s%s</span></li>' % (
        h["stars"], name, t["star"](h["stars"]), "★" * h["stars"], e(h["addr"]), arr_label(h["cp"], lang), rooms))
    out.append("            </ul>")
    out.append("          </details>")
  out.append("        </div>")
  out.append('        <p class="empty" id="classed-empty" hidden>%s</p>' % t["empty"])
  out.append('        <p class="classed-source">%s</p>' % (t["source"] % (DATASET, day)))
  out.append("      </div>")
  out.append("    </section>")
  out.append("    <!-- ============ HÔTELS CLASSÉS (fin) ============ -->")
  return "\n".join(out)

def main():
  hotels = load(sys.argv[1] if len(sys.argv) > 1 else None)
  d = date.today()
  days = {"fr": d.strftime("%d/%m/%Y"), "en": d.strftime("%d/%m/%Y"), "ar": d.strftime("%d/%m/%Y")}
  for path, lang in [("hotels.html", "fr"), ("en/hotels.html", "en"), ("ar/hotels.html", "ar")]:
    page = open(path, encoding="utf-8").read()
    block = section(hotels, lang, days[lang])
    m = re.search(r"    <!-- =+ HÔTELS CLASSÉS \(début\) =+ -->.*?<!-- =+ HÔTELS CLASSÉS \(fin\) =+ -->", page, flags=re.S)
    if m:
      page = page[:m.start()] + block + page[m.end():]
    else:
      start = page.index('<section class="section" id="testes"')
      end = page.index("</section>", start) + len("</section>")
      page = page[:end] + "\n\n" + block + page[end:]
    open(path, "w", encoding="utf-8").write(page)
    print(path, len(hotels), "hôtels classés")

main()
