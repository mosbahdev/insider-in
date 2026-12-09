# Page « Bars & nuit » (bars.html, en/bars.html, ar/bars.html) : tous les bars, pubs et boîtes de nuit
# de Paris, rangés par grand quartier comme la page Hôtels. Nos adresses testées (bars-testes.json)
# sont mêlées aux autres avec la mention « Testé · recommandé ».
# Source : OpenStreetMap (© les contributeurs d'OpenStreetMap, licence ODbL), via l'API Overpass.
# Usage (depuis la racine du dépôt) :
#   python3 wp-integration/data/bars.py              # télécharge les données du jour
#   python3 wp-integration/data/bars.py osm.json     # ou un fichier déjà téléchargé (réponse Overpass)
# Le script ajoute aussi le lien « Bars & nuit » au menu et au pied de page de toutes les pages.
# Ensuite : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-accueil.rb
import html, importlib.util, json, os, re, sys, time, unicodedata, urllib.parse, urllib.request
from datetime import date

HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("hc", os.path.join(HERE, "hotels-classes.py"))
hc = importlib.util.module_from_spec(spec)
spec.loader.exec_module(hc)
CP, ORDER, NAMES, arr_label, arr_list = hc.CP, hc.ORDER, hc.NAMES, hc.arr_label, hc.arr_list

OVERPASS = "https://overpass-api.de/api/interpreter"
QUERY = """[out:json][timeout:240];
area["boundary"="administrative"]["admin_level"="9"]["ref:INSEE"~"^751[0-2][0-9]$"]->.arrs;
foreach.arrs->.a(
  .a out tags;
  nwr(area.a)["amenity"~"^(bar|pub|nightclub)$"]["name"];
  out center tags;
);"""
TESTES = os.path.join(HERE, "bars-testes.json")
HERO = "https://images.unsplash.com/photo-1514933651103-005eec06c04b?auto=format&fit=crop&w=2400&q=80"
PIN = '<svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.1-7-11.5a7 7 0 0 1 14 0C19 14.9 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
GLASS = '<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 4h14l-7 8zM12 12v8M8 20h8"/></svg>'

T = {
  "fr": {
    "nav": "Bars & nuit", "title": "Bars et boîtes de nuit à Paris — insider in",
    "desc": "Tous les bars, pubs et boîtes de nuit de Paris, quartier par quartier, avec nos adresses testées.",
    "alt": "Comptoir de bar avec bouteilles et ardoises", "crumb": "Bars & nuit", "home": "Accueil",
    "h1": "Où sortir à Paris&nbsp;?",
    "lead": "Bars, pubs et boîtes de nuit, quartier par quartier : la liste complète de Paris, avec les adresses que nous avons testées.",
    "cta1": "Voir les quartiers", "cta2": "Demander nos adresses",
    "h2": "Les bars et boîtes de Paris, quartier par quartier.",
    "note": "Tous les bars, pubs et boîtes de nuit référencés sur OpenStreetMap, rangés par grand quartier. Les adresses que nous avons testées portent la mention <b>Testé · recommandé</b>.",
    "search": "Nom, rue ou arrondissement…", "search_label": "Rechercher un bar ou une boîte", "count": "adresses",
    "all": "Tous", "types_label": "Filtrer par type", "jump": "Aller au quartier",
    "types": {"bar": ("Bar", "Bars"), "pub": ("Pub", "Pubs"), "nightclub": ("Boîte de nuit", "Boîtes de nuit")},
    "badge": "Testé · recommandé", "map": "Plan",
    "more": lambda n, k, arrs: "Voir les %d adresses du quartier <small>%s%s</small>" % (n, ("dont %d testée%s · " % (k, "s" if k > 1 else "")) if k else "", arrs),
    "empty": "Aucune adresse ne correspond à cette recherche.",
    "source": 'Données : <a href="https://www.openstreetmap.org/copyright" target="_blank" rel="noopener">© les contributeurs d\'OpenStreetMap</a>, licence ODbL, extraites le %s. Une adresse manque ou a fermé ? <a href="index.html#contact">Dites-le-nous</a>.',
    "cta_h": "Envie d'une soirée sur mesure ?", "cta_p": "Dites-nous ce que vous aimez : bar à cocktails, pub, club ou concert. On vous envoie nos meilleures adresses du moment.",
    "cta_b": "Nous écrire", "drink": "L'abus d'alcool est dangereux pour la santé, à consommer avec modération.",
  },
  "en": {
    "nav": "Bars & nightlife", "title": "Bars and nightclubs in Paris — insider in",
    "desc": "Every bar, pub and nightclub in Paris, area by area, with the places we have tested.",
    "alt": "Bar counter with bottles and chalkboards", "crumb": "Bars & nightlife", "home": "Home",
    "h1": "Where to go out in Paris?",
    "lead": "Bars, pubs and nightclubs, area by area: the full list for Paris, with the places we have tested.",
    "cta1": "See the areas", "cta2": "Ask for our picks",
    "h2": "Paris bars and clubs, area by area.",
    "note": "Every bar, pub and nightclub listed on OpenStreetMap, sorted by area. The places we have tested are marked <b>Tested · recommended</b>.",
    "search": "Name, street or district…", "search_label": "Search a bar or club", "count": "places",
    "all": "All", "types_label": "Filter by type", "jump": "Jump to an area",
    "types": {"bar": ("Bar", "Bars"), "pub": ("Pub", "Pubs"), "nightclub": ("Nightclub", "Nightclubs")},
    "badge": "Tested · recommended", "map": "Map",
    "more": lambda n, k, arrs: "See the %d places in this area <small>%s%s</small>" % (n, ("%d tested · " % k) if k else "", arrs),
    "empty": "No place matches this search.",
    "source": 'Data: <a href="https://www.openstreetmap.org/copyright" target="_blank" rel="noopener">© OpenStreetMap contributors</a>, ODbL licence, extracted on %s. A place is missing or has closed? <a href="index.html#contact">Let us know</a>.',
    "cta_h": "Fancy a tailor-made night out?", "cta_p": "Tell us what you like: cocktail bar, pub, club or live music. We'll send you our best places of the moment.",
    "cta_b": "Write to us", "drink": "Please drink responsibly.",
  },
  "ar": {
    "nav": "البارات والسهر", "title": "البارات والملاهي الليلية في باريس — insider in",
    "desc": "كل البارات والحانات والملاهي الليلية في باريس، حيًّا بحيّ، مع العناوين التي جرّبناها.",
    "alt": "منضدة بار مع زجاجات ولوحات", "crumb": "البارات والسهر", "home": "الرئيسية",
    "h1": "أين تسهر في باريس؟",
    "lead": "بارات وحانات وملاهٍ ليلية، حيًّا بحيّ: القائمة الكاملة لباريس، مع العناوين التي جرّبناها.",
    "cta1": "شاهد الأحياء", "cta2": "اطلب عناويننا",
    "h2": "بارات باريس وملاهيها، حيًّا بحيّ.",
    "note": "كل البارات والحانات والملاهي الليلية المسجّلة في OpenStreetMap، مرتّبة حسب الحيّ. العناوين التي جرّبناها تحمل علامة <b>مجرَّب · ننصح به</b>.",
    "search": "الاسم أو الشارع أو الدائرة…", "search_label": "ابحث عن بار أو ملهى", "count": "عنوانًا",
    "all": "الكل", "types_label": "التصفية حسب النوع", "jump": "انتقل إلى الحيّ",
    "types": {"bar": ("بار", "بارات"), "pub": ("حانة", "حانات"), "nightclub": ("ملهى ليلي", "ملاهٍ ليلية")},
    "badge": "مجرَّب · ننصح به", "map": "الخريطة",
    "more": lambda n, k, arrs: "عرض عناوين الحيّ (%d) <small>%s%s</small>" % (n, ("منها %d مجرَّبة · " % k) if k else "", arrs),
    "empty": "لا يوجد عنوان يطابق هذا البحث.",
    "source": 'البيانات: <a href="https://www.openstreetmap.org/copyright" target="_blank" rel="noopener">© المساهمون في OpenStreetMap</a>، رخصة ODbL، مستخرجة بتاريخ <bdi dir="ltr">%s</bdi>. عنوان ناقص أو مغلق؟ <a href="index.html#contact">أخبرونا</a>.',
    "cta_h": "سهرة على مقاسك؟", "cta_p": "أخبرنا بما تحب: بار كوكتيل أو حانة أو نادٍ ليلي أو موسيقى حيّة، ونرسل لك أفضل عناويننا حاليًا.",
    "cta_b": "راسلنا", "drink": "الإفراط في شرب الكحول مضرّ بالصحة.",
  },
}
PAGES = [("", "fr"), ("en/", "en"), ("ar/", "ar")]

def fetch():
  data = urllib.parse.urlencode({"data": QUERY}).encode()
  for i in range(5):
    try:
      return urllib.request.urlopen(urllib.request.Request(OVERPASS, data=data, headers={"User-Agent": "insider-in-site-generator"}), timeout=300).read().decode("utf-8")
    except Exception as e:  # serveur public parfois saturé
      print("Overpass, essai %d : %s" % (i + 1, e))
      time.sleep(30)
  sys.exit("Overpass injoignable")

def key(s):
  s = unicodedata.normalize("NFD", s.lower())
  return " ".join(re.sub(r"[^a-z0-9]+", " ", "".join(c for c in s if not unicodedata.combining(c))).split())

def load(raw):
  """Réponse Overpass -> liste de lieux {name, type, addr, cp, site, lat, lon}, sans doublons."""
  places, cp, seen = [], None, set()
  for el in json.loads(raw)["elements"]:
    tags = el.get("tags", {})
    if el["type"] == "area":
      ref = tags.get("ref:INSEE", "")
      cp = "750%s" % ref[-2:] if ref.startswith("751") else None
      continue
    if not cp or not tags.get("name"):
      continue
    lat = el.get("lat") or el.get("center", {}).get("lat")
    lon = el.get("lon") or el.get("center", {}).get("lon")
    k = (key(tags["name"]), round(lat or 0, 3), round(lon or 0, 3))
    if k in seen:
      continue
    seen.add(k)
    street = " ".join(x for x in (tags.get("addr:housenumber"), tags.get("addr:street")) if x)
    site = tags.get("website") or tags.get("contact:website") or ""
    if site and not site.startswith("http"):
      site = "https://" + site
    places.append({"name": tags["name"].strip(), "type": tags["amenity"], "addr": street, "cp": cp,
                   "site": site if re.match(r"https?://[^\s\"<>]+$", site) else "", "lat": lat, "lon": lon,
                   "q": CP.get(cp, "autres")})
  return places

def li(p, t, lang, tested):
  e = html.escape
  name = "<bdi>%s</bdi>" % e(p["name"])
  if p["site"]:
    name = '<a href="%s" target="_blank" rel="noopener nofollow">%s</a>' % (e(p["site"], quote=True), name)
  maps = "https://www.google.com/maps/search/?" + urllib.parse.urlencode({"api": "1", "query": "%s, %s Paris" % (p["name"], p["addr"]) if p["addr"] else "%s,%s" % (p["lat"], p["lon"])})
  addr = ("<bdi>%s</bdi> · " % e(p["addr"])) if p["addr"] else ""
  addr += '%s · <a href="%s" target="_blank" rel="noopener">%s</a>' % (arr_label(p["cp"], lang), e(maps, quote=True), t["map"])
  typ = '<span class="bar-type bar-type--%s">%s %s</span>' % (p["type"], GLASS, t["types"][p["type"]][0])
  cls = ' class="is-tested"' if tested else ""
  tags = '<span class="tried__tags"><span class="tried__badge">%s</span></span>' % t["badge"] if tested else ""
  nm = "classed__name tried__name" if tested else "classed__name"
  return '<li%s data-stars="%s"><span class="%s">%s</span>%s%s<span class="classed__addr">%s</span></li>' % (cls, p["type"], nm, name, typ, tags, addr)

def section(places, t, lang, day, pics, testes):
  out = ['    <section class="section" id="bars" data-no-book>', '      <div class="wrap">',
         '        <div class="head reveal">', '          <h2 class="h2">%s</h2>' % t["h2"],
         '          <p class="muted head__note">%s</p>' % t["note"], "        </div>",
         '        <div class="tried-bar reveal">', '          <label class="tried-search">',
         '            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>',
         '            <input type="search" id="tried-search" placeholder="%s" aria-label="%s" autocomplete="off">' % (t["search"], t["search_label"]),
         "          </label>",
         '          <p class="tried-count"><strong id="tried-count">%d</strong> %s</p>' % (len(places), t["count"]),
         '          <a href="index.html#contact" class="btn btn--dark btn--sm">%s</a>' % t["cta2"], "        </div>",
         '        <div class="classed-stars" role="group" aria-label="%s">' % t["types_label"],
         '          <button type="button" data-stars="all" aria-pressed="true">%s</button>' % t["all"]]
  for ty in ("bar", "pub", "nightclub"):
    out.append('          <button type="button" data-stars="%s" aria-pressed="false">%s <small>%d</small></button>' % (ty, t["types"][ty][1], sum(p["type"] == ty for p in places)))
  out += ["        </div>", '        <nav class="tried-nav" aria-label="%s">' % t["jump"]]
  for qid in ORDER:
    out.append('          <a href="#q-%s">%s</a>' % (qid, NAMES[qid][hc.T[lang]["col"]]))
  out += ["        </nav>", '        <div class="tried">']
  for qid in ORDER:
    group = sorted((p for p in places if p["q"] == qid), key=lambda p: key(p["name"]))
    if not group:
      continue
    k = sum(key(p["name"]) in testes for p in group)
    pic = '<img src="%s" alt="" loading="lazy">' % pics[qid] if pics.get(qid) else PIN
    out += ['          <div class="tried__group tried__group--q reveal" id="q-%s">' % qid,
            '            <div class="tried__head"><span class="tried__pic">%s</span><div><h3>%s <span>%d</span></h3><p class="tried__arr">%s</p></div></div>' % (
              pic, NAMES[qid][hc.T[lang]["col"]], len(group), arr_list(qid, lang)),
            '            <details class="tried__more">',
            "              <summary>%s</summary>" % t["more"](len(group), k, arr_list(qid, lang)),
            '              <ul class="classed-list">']
    out += ["                " + li(p, t, lang, key(p["name"]) in testes) for p in group]
    out += ["              </ul>", "            </details>", "          </div>"]
  out += ["        </div>", '        <p class="empty" id="tried-empty" hidden>%s</p>' % t["empty"],
          '        <p class="classed-source">%s</p>' % (t["source"] % day),
          '        <p class="classed-source">%s</p>' % t["drink"], "      </div>", "    </section>"]
  return "\n".join(out)

def build(tpl, places, lang, day, testes):
  t = T[lang]
  e = html.escape
  s = tpl
  s = re.sub(r"<title>.*?</title>", "<title>%s</title>" % t["title"], s, count=1)
  s = re.sub(r'<meta name="description" content="[^"]*">', '<meta name="description" content="%s">' % e(t["desc"], quote=True), s, count=1)
  s = re.sub(r'(<link rel="alternate" hreflang="\w+" href="[^"]*?)hotels\.html"', r'\1bars.html"', s)
  s = re.sub(r'(<nav class="lang".*?</nav>)', lambda m: m.group(1).replace("hotels.html", "bars.html"), s, count=1)
  s = s.replace(' aria-current="page">%s</a>' % re.search(r'<a href="hotels.html" aria-current="page">([^<]*)</a>', s).group(1),
                ">%s</a>" % re.search(r'<a href="hotels.html" aria-current="page">([^<]*)</a>', s).group(1), 1)
  s = s.replace('<a href="bars.html">%s</a>' % t["nav"], '<a href="bars.html" aria-current="page">%s</a>' % t["nav"], 1)
  s = re.sub(r'(<img class="hero__img"\s+src=")[^"]*("\s+alt=")[^"]*"', lambda m: m.group(1) + HERO + m.group(2) + e(t["alt"], quote=True) + '"', s, count=1)
  s = re.sub(r'(<nav class="crumbs".*?<span aria-current="page">)[^<]*(</span>)', lambda m: m.group(1) + t["crumb"] + m.group(2), s, count=1, flags=re.S)
  s = re.sub(r"<h1>.*?</h1>", "<h1>%s</h1>" % t["h1"], s, count=1)
  s = re.sub(r'<p class="hero__lead">.*?</p>', '<p class="hero__lead">%s</p>' % t["lead"], s, count=1)
  s = re.sub(r'(<div class="hero__actions">\s*<a href=")[^"]*(" class="btn btn--light">)[^<]*(</a>\s*<a href=")[^"]*(" class="hero__link">)[^<]*',
             lambda m: m.group(1) + "#bars" + m.group(2) + t["cta1"] + m.group(3) + "index.html#contact" + m.group(4) + t["cta2"] + "\n                ", s, count=1)
  s = re.sub(r"\n  <!-- =+ RECHERCHE =+ -->.*?(?=\n  <main>)", "", s, count=1, flags=re.S)
  pics = dict(re.findall(r'id="q-([\w-]+)">\s*<div class="tried__head"><span class="tried__pic"><img src="([^"]+)"', tpl))
  cta = ['    <section class="wrap" style="padding-bottom: clamp(72px, 9vw, 120px);">', '      <div class="cta reveal">',
         '        <img src="https://images.unsplash.com/photo-1485872299829-c673f5194813?auto=format&fit=crop&w=2200&q=80" alt="" loading="lazy">',
         '        <div class="cta__inner">', "          <h2>%s</h2>" % t["cta_h"], '          <div class="cta__side">',
         "            <p>%s</p>" % t["cta_p"], '            <div><a href="index.html#contact" class="btn btn--light">%s</a></div>' % t["cta_b"],
         "          </div>", "        </div>", "      </div>", "    </section>"]
  main = "<main>\n\n" + section(places, t, lang, day, pics, testes) + "\n\n" + "\n".join(cta) + "\n\n  </main>"
  s = re.sub(r"<main>.*?</main>", lambda m: main, s, count=1, flags=re.S)
  return s

def add_nav(dir, lang):
  """Lien « Bars & nuit » juste après « Hôtels » dans le menu et le pied de page de chaque page."""
  label = T[lang]["nav"]
  for f in sorted(os.listdir(dir or ".")):
    path = os.path.join(dir, f)
    if not f.endswith(".html"):
      continue
    s = open(path, encoding="utf-8").read()
    if 'href="bars.html"' in s:
      continue
    s2 = re.sub(r'(\n(\s*)<a href="hotels.html"(?: aria-current="page")?>[^<]*</a>)(?=\n\s*<a )', lambda m: m.group(1) + "\n%s<a href=\"bars.html\">%s</a>" % (m.group(2), label), s, count=1)
    s2 = re.sub(r'(\n(\s*)<li><a href="hotels.html">[^<]*</a></li>)', lambda m: m.group(1) + "\n%s<li><a href=\"bars.html\">%s</a></li>" % (m.group(2), label), s2, count=1)
    if s2 != s:
      open(path, "w", encoding="utf-8").write(s2)

def main():
  raw = open(sys.argv[1], encoding="utf-8").read() if len(sys.argv) > 1 else fetch()
  places = load(raw)
  if len(places) < 500:
    sys.exit("Seulement %d lieux : la réponse Overpass semble incomplète" % len(places))
  testes = {key(n) for n in json.load(open(TESTES, encoding="utf-8"))["noms"]}
  day = date.today().strftime("%d/%m/%Y")
  for dir, lang in PAGES:
    add_nav(dir, lang)
    tpl = open(dir + "hotels.html", encoding="utf-8").read()
    open(dir + "bars.html", "w", encoding="utf-8").write(build(tpl, places, lang, day, testes))
  print(len(places), "lieux :", {ty: sum(p["type"] == ty for p in places) for ty in ("bar", "pub", "nightclub")},
        "dont", sum(key(p["name"]) in testes for p in places), "testés")

if __name__ == "__main__":
  main()
