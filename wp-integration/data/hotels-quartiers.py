# Regroupe les « hôtels testés » de hotels.html (FR, EN, AR) par grand quartier de Paris.
# ANCIEN : la page Hôtels est maintenant produite par hotels-classes.py, et les hôtels testés sont dans hotels-testes.json.
# Ce fichier garde seulement l'historique des quartiers (images, textes) ; ne le relancez pas.
# Chaque <li> existant est recopié tel quel (le nom garde le même identifiant d'avis),
# on ajoute seulement l'adresse vérifiée quand elle manquait.
# Idempotent : relancer le script depuis la racine du dépôt reconstruit le même bloc.
#   python3 wp-integration/data/hotels-quartiers.py
import re

U = "https://images.unsplash.com/photo-%s?auto=format&fit=crop&w=400&q=70"
W = "https://upload.wikimedia.org/wikipedia/commons/thumb/"

# (id, image, {lang: (titre, arrondissements, description)}, [(nom affiché, {lang: adresse ou None})])
Q = [
  ("champs", U % "1509439581779-6298f75bf6e5", {
     "fr": ("Champs-Élysées & Étoile", "8<sup>e</sup> & 17<sup>e</sup> arr.", "Arc de Triomphe, grandes avenues, boutiques de luxe et restaurants."),
     "en": ("Champs-Élysées & Étoile", "8th & 17th arr.", "Arc de Triomphe, grand avenues, luxury shops and restaurants."),
     "ar": ("الشانزليزيه والإتوال", "الدائرتان 8 و17", "قوس النصر والجادّات الكبرى ومتاجر الفخامة والمطاعم.")},
   [("Hôtel Champs-Élysées Friedland", None),
    ("Hôtel Colisée", {"fr": "6 rue du Colisée · 8<sup>e</sup>", "en": "6 rue du Colisée · 8th", "ar": "6 rue du Colisée · الدائرة 8"}),
    ("Hôtel Saint-Ferdinand", {"fr": "Étoile · 17<sup>e</sup>", "en": "Étoile · 17th", "ar": "الإتوال · الدائرة 17"}),
    ("Hôtel Splendor", {"fr": "38 rue Cardinet, près du parc Monceau · 17<sup>e</sup>", "en": "38 rue Cardinet, near Parc Monceau · 17th", "ar": "38 rue Cardinet قرب حديقة مونسو · الدائرة 17"})]),
  ("montmartre", U % "1471623432079-b009d30b6729", {
     "fr": ("Montmartre & Pigalle", "9<sup>e</sup> & 18<sup>e</sup> arr.", "Sacré-Cœur, petites rues, artistes et ambiance de village."),
     "en": ("Montmartre & Pigalle", "9th & 18th arr.", "Sacré-Cœur, little streets, artists and a village feel."),
     "ar": ("مونمارتر وبيغال", "الدائرتان 9 و18", "الساكري كور والأزقّة الصغيرة والفنانون وأجواء القرية.")},
   [("Hôtel Basss", None), ("Hôtel Frochot", None),
    ("Kipling Hôtel by Happyculture", None),
    ("Hôtel Joséphine", {"fr": "67 rue Blanche · 9<sup>e</sup>", "en": "67 rue Blanche · 9th", "ar": "67 rue Blanche · الدائرة 9"})]),
  ("marais", U % "1554907984-15263bfd63bd", {
     "fr": ("Le Marais", "3<sup>e</sup> & 4<sup>e</sup> arr.", "Boutiques, cafés, galeries d'art et hôtels particuliers."),
     "en": ("Le Marais", "3rd & 4th arr.", "Boutiques, cafés, art galleries and old mansions."),
     "ar": ("حيّ الماريه", "الدائرتان 3 و4", "متاجر ومقاهٍ وصالات فنية وقصور قديمة.")},
   [("Hôtel Charles V", {"fr": "20 rue Saint-Paul · 4<sup>e</sup>", "en": "20 rue Saint-Paul · 4th", "ar": "20 rue Saint-Paul · الدائرة 4"}),
    ("Hôtel Jacques de Molay", {"fr": "94 rue des Archives · 3<sup>e</sup>", "en": "94 rue des Archives · 3rd", "ar": "94 rue des Archives · الدائرة 3"}),
    ("Hôtel Neuve", {"fr": "Rue Neuve-Saint-Pierre · 4<sup>e</sup>", "en": "Rue Neuve-Saint-Pierre · 4th", "ar": "rue Neuve-Saint-Pierre · الدائرة 4"})]),
  ("louvre", U % "1567942585146-33d62b775db0", {
     "fr": ("Louvre & Les Halles", "1<sup>er</sup> arr.", "Le Louvre, le jardin des Tuileries et le cœur commerçant de Paris."),
     "en": ("Louvre & Les Halles", "1st arr.", "The Louvre, the Tuileries garden and the shopping heart of Paris."),
     "ar": ("اللوفر ولي هال", "الدائرة 1", "متحف اللوفر وحديقة التويلري وقلب باريس التجاري.")},
   [("Hôtel Crayon Rouge", None),
    ("Hôtel Handsome", {"fr": "83 rue Rambuteau · 1<sup>er</sup>", "en": "83 rue Rambuteau · 1st", "ar": "83 rue Rambuteau · الدائرة 1"}),
    ("Hôtel Odyssée", {"fr": "19 rue Hérold · 1<sup>er</sup>", "en": "19 rue Hérold · 1st", "ar": "19 rue Hérold · الدائرة 1"}),
    ("Hôtel Louvre Opéra", {"fr": "Rue des Moulins · 1<sup>er</sup>", "en": "Rue des Moulins · 1st", "ar": "rue des Moulins · الدائرة 1"})]),
  ("opera", W + "2/24/Principal_facade_of_the_Op%C3%A9ra_Garnier_20150803.jpg/480px-Principal_facade_of_the_Op%C3%A9ra_Garnier_20150803.jpg", {
     "fr": ("Opéra & Saint-Lazare", "2<sup>e</sup>, 8<sup>e</sup> & 9<sup>e</sup> arr.", "Opéra Garnier, Galeries Lafayette, Printemps et grands magasins."),
     "en": ("Opéra & Saint-Lazare", "2nd, 8th & 9th arr.", "Opéra Garnier, Galeries Lafayette, Printemps and the department stores."),
     "ar": ("الأوبرا وسان لازار", "الدوائر 2 و8 و9", "أوبرا غارنييه وغاليري لافاييت وبرانتان والمتاجر الكبرى.")},
   [("10 Opéra", {"fr": "10 rue du Helder · 9<sup>e</sup>", "en": "10 rue du Helder · 9th", "ar": "10 rue du Helder · الدائرة 9"}),
    ("Hôtel Aston", {"fr": "Cité Bergère, Grands Boulevards · 9<sup>e</sup>", "en": "Cité Bergère, Grands Boulevards · 9th", "ar": "Cité Bergère، الغران بولفار · الدائرة 9"}),
    ("Hôtel Cardinal", {"fr": "Rue du Cardinal-Mercier · 9<sup>e</sup>", "en": "Rue du Cardinal-Mercier · 9th", "ar": "rue du Cardinal-Mercier · الدائرة 9"}),
    ("Hôtel Cervantes by Happyculture", {"fr": "Rue de Berne, près de Saint-Lazare · 8<sup>e</sup>", "en": "Rue de Berne, near Saint-Lazare · 8th", "ar": "rue de Berne قرب سان لازار · الدائرة 8"}),
    ("Maison Nabi by Happyculture", {"fr": "Rue de Parme · 9<sup>e</sup>", "en": "Rue de Parme · 9th", "ar": "rue de Parme · الدائرة 9"}),
    ("Hôtel Monsieur", {"fr": "Rue des Mathurins · 8<sup>e</sup>", "en": "Rue des Mathurins · 8th", "ar": "rue des Mathurins · الدائرة 8"})]),
  ("germain", U % "1554118811-1e0d58224f24", {
     "fr": ("Saint-Germain & Luxembourg", "6<sup>e</sup> arr.", "Cafés historiques, librairies, galeries et jardin du Luxembourg."),
     "en": ("Saint-Germain & Luxembourg", "6th arr.", "Historic cafés, bookshops, galleries and the Luxembourg garden."),
     "ar": ("سان جيرمان واللوكسمبورغ", "الدائرة 6", "مقاهٍ تاريخية ومكتبات وصالات فنية وحديقة اللوكسمبورغ.")},
   [("Hôtel de Seine", {"fr": "Rue de Seine · 6<sup>e</sup>", "en": "Rue de Seine · 6th", "ar": "rue de Seine · الدائرة 6"}),
    ("Hôtel Légende", {"fr": "Rue de Rennes · 6<sup>e</sup>", "en": "Rue de Rennes · 6th", "ar": "rue de Rennes · الدائرة 6"}),
    ("Hôtel Trianon Rive Gauche", None)]),
  ("montparnasse", U % "1550966871-3ed3cdb5ed0c", {
     "fr": ("Montparnasse & rive gauche sud", "6<sup>e</sup>, 14<sup>e</sup> & 15<sup>e</sup> arr.", "La gare Montparnasse, des brasseries mythiques et des rues plus calmes."),
     "en": ("Montparnasse & the south Left Bank", "6th, 14th & 15th arr.", "Montparnasse station, legendary brasseries and quieter streets."),
     "ar": ("مونبارناس وجنوب الضفة اليسرى", "الدوائر 6 و14 و15", "محطة مونبارناس ومطاعم البراسري الشهيرة وشوارع أهدأ.")},
   [("La Parisienne Hôtel", {"fr": "Boulevard du Montparnasse · 6<sup>e</sup>", "en": "Boulevard du Montparnasse · 6th", "ar": "boulevard du Montparnasse · الدائرة 6"}),
    ("Victoria Palace Hôtel", {"fr": "Rue Blaise-Desgoffe · 6<sup>e</sup>", "en": "Rue Blaise-Desgoffe · 6th", "ar": "rue Blaise-Desgoffe · الدائرة 6"}),
    ("Hôtel Bob", {"fr": "Rue Pernety · 14<sup>e</sup>", "en": "Rue Pernety · 14th", "ar": "rue Pernety · الدائرة 14"}),
    ("Hôtel Abaca", {"fr": "Rue de Vaugirard, près de Paris Expo · 15<sup>e</sup>", "en": "Rue de Vaugirard, near Paris Expo · 15th", "ar": "rue de Vaugirard قرب معرض باريس · الدائرة 15"})]),
  ("eiffel", U % "1511739001486-6bfe10ce785f", {
     "fr": ("Tour Eiffel & 16e", "7<sup>e</sup>, 15<sup>e</sup> & 16<sup>e</sup> arr.", "La tour Eiffel, le Trocadéro et de beaux quartiers résidentiels."),
     "en": ("Eiffel Tower & 16th", "7th, 15th & 16th arr.", "The Eiffel Tower, Trocadéro and elegant residential streets."),
     "ar": ("برج إيفل والدائرة 16", "الدوائر 7 و15 و16", "برج إيفل والتروكاديرو وأحياء سكنية أنيقة.")},
   [("Eiffel Terrasse", None), ("Hôtel Grenelle", None), ("Résidence Foch", None),
    ("Hôtel Ohm by Happyculture", {"fr": "Rue Claude-Terrasse, Auteuil · 16<sup>e</sup>", "en": "Rue Claude-Terrasse, Auteuil · 16th", "ar": "rue Claude-Terrasse، أوتوي · الدائرة 16"})]),
  ("bastille", U % "1488459716781-31db52582fe9", {
     "fr": ("Bastille", "11<sup>e</sup> arr.", "Bars, restaurants, marché d'Aligre et vie nocturne."),
     "en": ("Bastille", "11th arr.", "Bars, restaurants, the Aligre market and nightlife."),
     "ar": ("الباستيل", "الدائرة 11", "حانات ومطاعم وسوق أليغر وحياة ليلية.")},
   [("Hôtel Exquis", {"fr": "Rue de Charonne · 11<sup>e</sup>", "en": "Rue de Charonne · 11th", "ar": "rue de Charonne · الدائرة 11"})]),
  ("autres", None, {
     "fr": ("Ailleurs dans Paris", "", "Nos autres adresses testées. Demandez-nous le quartier exact avant de réserver."),
     "en": ("Elsewhere in Paris", "", "Our other tested hotels. Ask us for the exact area before booking."),
     "ar": ("في أماكن أخرى من باريس", "", "فنادق أخرى جرّبناها. اسألونا عن الحيّ بالضبط قبل الحجز.")},
   [("Grand Hôtel", None), ("Flanelle Hôtel", None), ("Hôtel Easy by Happyculture", None),
    ("Hôtel Paris Seine", None), ("Hôtel Stella", None), ("Hôtel Voltaire", None), ("The Place Hôtel", None)]),
]
# Titres complets des groupes (le nom court sert aux pastilles de navigation)
H = {
  "champs": {"fr": "Hôtels près des Champs-Élysées", "en": "Hotels near the Champs-Élysées", "ar": "فنادق قرب الشانزليزيه"},
  "montmartre": {"fr": "Hôtels à Montmartre & Pigalle", "en": "Hotels in Montmartre & Pigalle", "ar": "فنادق في مونمارتر وبيغال"},
  "marais": {"fr": "Hôtels dans le Marais", "en": "Hotels in Le Marais", "ar": "فنادق في حيّ الماريه"},
  "louvre": {"fr": "Hôtels près du Louvre & des Halles", "en": "Hotels near the Louvre & Les Halles", "ar": "فنادق قرب اللوفر ولي هال"},
  "opera": {"fr": "Hôtels près de l'Opéra & Saint-Lazare", "en": "Hotels near Opéra & Saint-Lazare", "ar": "فنادق قرب الأوبرا وسان لازار"},
  "germain": {"fr": "Hôtels à Saint-Germain & Luxembourg", "en": "Hotels in Saint-Germain & Luxembourg", "ar": "فنادق في سان جيرمان واللوكسمبورغ"},
  "montparnasse": {"fr": "Hôtels à Montparnasse & rive gauche sud", "en": "Hotels in Montparnasse & the south Left Bank", "ar": "فنادق في مونبارناس وجنوب الضفة اليسرى"},
  "eiffel": {"fr": "Hôtels près de la tour Eiffel", "en": "Hotels near the Eiffel Tower", "ar": "فنادق قرب برج إيفل"},
  "bastille": {"fr": "Hôtels à Bastille", "en": "Hotels in Bastille", "ar": "فنادق في الباستيل"},
}
OUT = {  # sortis de « À Paris » : ils sont en proche banlieue
  "Hôtel Atrium": {"fr": "Suresnes · Hauts-de-Seine", "en": "Suresnes · Hauts-de-Seine", "ar": "سورين · أو دو سين"},
  "Hôtel Bootcamp by Happyculture": {"fr": "Issy-les-Moulineaux · Collection Happyculture", "en": "Issy-les-Moulineaux · Happyculture collection", "ar": "إيسي ليه مولينو · مجموعة Happyculture"},
}
T = {
  "fr": {"near": "Hôtels à côté de", "around": "Autour de Paris", "nav": "Aller au quartier"},
  "en": {"near": "Hotels near", "around": "Around Paris", "nav": "Jump to an area"},
  "ar": {"near": "فنادق قرب", "around": "حول باريس", "nav": "انتقل إلى الحيّ"},
}

def with_meta(li, meta):
  if meta is None:
    return li
  m = re.search(r'<span class="tried__meta">([^<]*(?:<sup>[^<]*</sup>[^<]*)*)</span>', li)
  if m:
    cur = m.group(1)
    if cur.startswith(meta) or "Happyculture" not in cur:
      return li
    return li.replace(m.group(0), '<span class="tried__meta">%s · %s</span>' % (meta, cur), 1)
  return re.sub(r'(<span class="tried__name">[^<]*</span>)', r'\1<span class="tried__meta">' + meta.replace("\\", r"\\") + "</span>", li, count=1)

def build(path, lang):
  html = open(path, encoding="utf-8").read()
  start = html.index('        <div class="tried">')
  end = html.index('        <p class="empty" id="tried-empty"')
  block = html[start:end]
  lis = {}
  for li in re.findall(r'<li>.*?</li>', block, flags=re.S):
    name = re.search(r'tried__name">([^<]*)<', li).group(1)
    lis[name] = li
  used = set()
  t = T[lang]
  out = ['        <nav class="tried-nav" aria-label="%s">' % t["nav"]]
  for qid, img, txt, hs in Q:
    out.append('          <a href="#q-%s">%s</a>' % (qid, re.sub(r"<[^>]+>", "", txt[lang][0])))
  out.append('          <a href="#q-autour">%s</a>' % t["around"])
  out.append('        </nav>\n')
  out.append('        <div class="tried">')
  for qid, img, txt, hs in Q:
    title, arr, desc = txt[lang]
    h = H[qid][lang] if qid in H else title
    items = []
    for name, meta in hs:
      li = lis[name]
      used.add(name)
      items.append("              " + with_meta(li, meta[lang] if meta else None))
    pic = '<img src="%s" alt="" loading="lazy">' % img if img else '<svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.1-7-11.5a7 7 0 0 1 14 0C19 14.9 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
    out.append('          <div class="tried__group tried__group--q reveal" id="q-%s">' % qid)
    out.append('            <div class="tried__head"><span class="tried__pic">%s</span><div><h3>%s <span>%d</span></h3>%s<p class="tried__desc">%s</p></div></div>' % (
      pic, h, len(items), ('<p class="tried__arr">%s</p>' % arr) if arr else "", desc))
    out.append('            <ul class="tried-list">')
    out += items
    out.append('            </ul>\n          </div>')
  # Autour de Paris : tout ce qui n'est rangé dans aucun quartier, plus les 2 hôtels sortis de Paris
  old = [lis[n] for n in lis if n not in used and n not in OUT]
  used.update(old_n for old_n in lis if old_n not in used)
  moved = []
  for n, meta in OUT.items():
    li = lis[n]
    li = re.sub(r'<span class="tried__meta">[^<]*</span>', "", li)
    moved.append(with_meta(li, meta[lang]))
  rest = old + moved
  out.append('          <div class="tried__group tried__group--q reveal" id="q-autour">')
  out.append('            <div class="tried__head"><span class="tried__pic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 12h18M12 3a14 14 0 0 1 0 18M12 3a14 14 0 0 0 0 18"/><circle cx="12" cy="12" r="9"/></svg></span><div><h3>%s <span>%d</span></h3></div></div>' % (t["around"], len(rest)))
  out.append('            <ul class="tried-list">')
  out += ["              " + li for li in rest]
  out.append('            </ul>\n          </div>')
  out.append('        </div>\n\n')
  assert len(rest) + sum(len(hs) for _, _, _, hs in Q) == len(lis), "hôtel perdu"
  new = "\n".join(out)
  # la nav peut déjà exister d'un passage précédent
  nav_start = html.find('        <nav class="tried-nav"')
  if 0 <= nav_start < start:
    start = nav_start
  html = html[:start] + new + html[end:]
  open(path, "w", encoding="utf-8").write(html)
  total = sum(len(hs) for _, _, _, hs in Q) + len(rest)
  print(path, "groupes:", len(Q) + 1, "hôtels:", total)

for p, l in [("hotels.html", "fr"), ("en/hotels.html", "en"), ("ar/hotels.html", "ar")]:
  build(p, l)
