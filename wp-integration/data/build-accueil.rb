# Accueil « Stories » (maquette C), page Favoris et barre d'onglets du bas, en FR, EN et AR.
#
# 1. Lit toutes les cartes .place des pages Restaurants, Hôtels, Activités et À visiter, leur ajoute un
#    attribut data-key (identique dans les 3 langues) et écrit l'index de recherche assets/js/index-<lang>.js.
# 2. Génère index.html (accueil Stories) et favoris.html dans chaque langue. Le formulaire de contact
#    et le pied de page de l'ancien accueil sont conservés tels quels.
# 3. Ajoute la barre d'onglets du bas (Accueil, Explorer, Agenda, Favoris) et les cœurs favoris aux autres pages.
#
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-accueil.rb

require "json"

DIRS = { "" => :fr, "en/" => :en, "ar/" => :ar }
PAGES = %w[restaurants hotels activites a-visiter]
OTHER_PAGES = %w[restaurants hotels activites a-visiter reserver salons concerts]
VERSION = "76"

def strip(h) = h.to_s.gsub(/<[^>]+>/, "").gsub("&amp;", "&").gsub(/\s+/, " ").strip
def esc(s) = s.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;").gsub('"', "&quot;")
def slug(s) = s.unicode_normalize(:nfd).gsub(/\p{Mn}/, "").downcase.gsub(/[^a-z0-9]+/, "-").gsub(/^-|-$/, "")[0, 70]

# Coordonnées (approximatives, à quelques dizaines de mètres) des adresses à lieu fixe, pour « Près de vous ».
# Clé = nom français de la carte.
GEO = {
  "La tour Eiffel" => [48.8584, 2.2945], "L'Arc de Triomphe" => [48.8738, 2.2950],
  "Le musée du Louvre" => [48.8606, 2.3376], "Musée Carnavalet" => [48.8575, 2.3625],
  "Notre-Dame et l'île de la Cité" => [48.8530, 2.3499], "Montmartre et le Sacré-Cœur" => [48.8867, 2.3431],
  "L'esplanade du Trocadéro" => [48.8619, 2.2888], "Les toits des grands magasins" => [48.8738, 2.3320],
  "Bouillon Chartier – Grands Boulevards" => [48.8719, 2.3436], "Bouillon Chartier – Montparnasse" => [48.8434, 2.3283],
  "Bouillon Chartier – Gare de l'Est" => [48.8762, 2.3584], "Bouillon Pigalle" => [48.8822, 2.3375],
  "Bouillon République" => [48.8658, 2.3655], "Bouillon Julien" => [48.8714, 2.3536],
  "Bouillon Racine" => [48.8506, 2.3410], "Le Petit Bouillon Pharamond" => [48.8628, 2.3478],
  "Café de Flore" => [48.8541, 2.3325], "Les Deux Magots" => [48.8540, 2.3332], "Angelina" => [48.8650, 2.3284],
  "Café de la Paix" => [48.8708, 2.3316], "Ladurée Champs-Élysées" => [48.8712, 2.3013],
  "Le Fouquet's" => [48.8719, 2.3003], "La Fermette Marbeuf" => [48.8689, 2.3022],
  "Maison Kayser" => [48.8495, 2.3510], "Poilâne" => [48.8511, 2.3283], "Stohrer" => [48.8648, 2.3468],
  "Du Pain et des Idées" => [48.8705, 2.3631], "Utopie" => [48.8663, 2.3716], "Le Grenier à Pain" => [48.8846, 2.3381],
  "Le musée d'Orsay" => [48.8600, 2.3266], "Le musée de l'Orangerie" => [48.8638, 2.3227],
  "Bourse de Commerce – Pinault Collection" => [48.8629, 2.3428], "Fondation Louis Vuitton" => [48.8766, 2.2633],
  "La Galerie Dior" => [48.8663, 2.3046], "Maison Gainsbourg" => [48.8580, 2.3308],
  "L'Atelier des Lumières" => [48.8619, 2.3807], "L'Hôtel de la Marine" => [48.8668, 2.3228],
  "Le Grand Palais" => [48.8661, 2.3125], "Muséum d'Histoire naturelle – Grande Galerie de l'Évolution" => [48.8423, 2.3561],
  "La Cité des sciences et de l'industrie" => [48.8956, 2.3880], "La Cité de l'architecture et du patrimoine" => [48.8627, 2.2884],
  "La Sainte-Chapelle et la Conciergerie" => [48.8555, 2.3450], "Les Catacombes de Paris" => [48.8338, 2.3324],
  "L'Opéra Garnier" => [48.8720, 2.3316], "Le château de Versailles" => [48.8049, 2.1204],
  "Rex Club" => [48.8706, 2.3473], "Badaboum" => [48.8536, 2.3746], "La Machine du Moulin Rouge" => [48.8839, 2.3322],
  "Djoon" => [48.8350, 2.3727], "Wanderlust" => [48.8405, 2.3705], "Raspoutine" => [48.8712, 2.3007], "L'Arc Paris" => [48.8728, 2.2941],
  "Little Red Door" => [48.8635, 2.3633], "Candelaria" => [48.8631, 2.3637], "Le Syndicat" => [48.8710, 2.3536], "Danico" => [48.8664, 2.3394],
  "Bar Hemingway (Ritz Paris)" => [48.8682, 2.3285], "Harry's New York Bar" => [48.8696, 2.3317], "Le Perchoir" => [48.8674, 2.3843],
  "Moulin Rouge" => [48.8841, 2.3322], "Crazy Horse" => [48.8668, 2.3010], "Paradis Latin" => [48.8466, 2.3519],
  "Madame Brasserie" => [48.8570, 2.2990], "Bus Toqué" => [48.8735, 2.2985],
  "Croisière au coucher du soleil" => [48.8573, 2.3403], "Les quais, de Notre-Dame au Pont-Neuf" => [48.8540, 2.3460],
  "Bateaux Mouches" => [48.8637, 2.3056], "Bateaux Parisiens" => [48.8598, 2.2918], "Vedettes de Paris" => [48.8573, 2.2902],
  "Batobus" => [48.8521, 2.3478], "Paris Seine · Maxim's" => [48.8611, 2.3237], "Ducasse sur Seine" => [48.8626, 2.2938],
  "Le Diamant Bleu · Trattoria en Seine" => [48.8544, 2.2806],
  "Hôtel particulier du Marais" => [48.8590, 2.3600], "Boutique-hôtel de Saint-Germain" => [48.8535, 2.3330],
  "Hôtel design près de l'Opéra" => [48.8718, 2.3340], "Chambre calme côté 7e" => [48.8560, 2.3030],
  "Chambres familiales au Quartier latin" => [48.8475, 2.3460], "Appart-hôtel à Bastille" => [48.8540, 2.3720],
  "Petit hôtel de Montmartre" => [48.8855, 2.3390], "Hôtel simple des Grands Boulevards" => [48.8710, 2.3480],
}

# ---------- 1. Cartes et index de recherche ----------
CARD_RE = %r{<article class="place"[^>]*>.*?</article>}m
fr_keys = {}
PAGES.each do |page|
  fr = File.read("#{page}.html", encoding: "utf-8")
  fr_keys[page] = fr.scan(CARD_RE).map do |a|
    name = strip(a[%r{<h3>(.*?)</h3>}m, 1])
    [a[/data-place="([^"]+)"/, 1] || slug(name), name]
  end
end

INDEX = {}
DIRS.each do |dir, lang|
  INDEX[lang] = []
  PAGES.each do |page|
    f = "#{dir}#{page}.html"
    s = File.read(f, encoding: "utf-8")
    i = -1
    s.gsub!(CARD_RE) do |a|
      i += 1
      key, fr_name = fr_keys[page].fetch(i) { abort "#{f}: carte #{i} absente en français" }
      a = a.sub(/ data-key="[^"]*"/, "").sub('<article class="place"', %(<article class="place" data-key="#{key}"))
      body = a[%r{<div class="place__body">(.*)}m, 1]
      desc = body.scan(%r{<p>(.*?)</p>}m).map { |x| strip(x[0]) }.first.to_s
      e = {
        k: key, n: strip(a[%r{<h3>(.*?)</h3>}m, 1]), c: strip(a[%r{<span class="pill[^"]*">(.*?)</span>}m, 1]),
        m: strip(a[%r{class="place__meta">(.*?)</span>}m, 1]), d: desc.split(/(?<=[.!?])\s/).first.to_s,
        i: a[/<img src="([^"]+)"/, 1], u: "#{page}.html?place=#{key}", t: a[/data-cat="([^"]+)"/, 1],
      }
      # Texte de recherche : description complète et puces
      e[:s] = (body.scan(%r{<p>(.*?)</p>}m).map { |x| strip(x[0]) } + a.scan(%r{<li>(.*?)</li>}m).map { |x| strip(x[0]) }).join(" ")
      e[:g] = GEO[fr_name] if GEO[fr_name]
      INDEX[lang] << e
      a
    end
    File.write(f, s)
  end
  File.write("assets/js/index-#{lang}.js",
             "// Généré par wp-integration/data/build-accueil.rb : toutes les adresses du guide, pour la recherche et l'accueil.\n" \
             "window.INSIDER_INDEX = #{JSON.generate(INDEX[lang])};\n")
  puts "assets/js/index-#{lang}.js : #{INDEX[lang].size} adresses, #{INDEX[lang].count { |e| e[:g] }} localisées"
end

# ---------- Textes ----------
T = {
  fr: {
    title: "GO PARIS — Découvrez Paris autrement", fav_title: "Mes favoris — GO PARIS",
    welcome: "Bienvenue sur GO PARIS", hero_h1: "Découvrez Paris <em>autrement</em>", hero_lead: "Des recommandations authentiques, des expériences inoubliables.",
    hero_alt: "Une rue haussmannienne qui mène à la tour Eiffel, sous un ciel bleu", hero_search: "Rechercher un lieu, une expérience...", go: "Explorer",
    must_h: "Les incontournables", must_all: "Tout voir", tag: "Guide de Paris", home_label: "GO PARIS, accueil",
    desc: "Le guide de Paris par ceux qui y vivent : restaurants, boulangeries, hôtels, sorties et adresses près de vous.",
    day: "Bonjour, on fait <em>quoi aujourd'hui ?</em>", night: "Bonsoir, on sort <em>où ce soir ?</em>",
    themes: "Thèmes", search: "Un resto, un quartier, une envie…", search_label: "Rechercher dans le guide",
    picks: "En ce moment à Paris", all: "Tout voir", agenda_all: "Tout l'agenda", hotels_h: "Où dormir à Paris ?", hotels_lead: "Tous les hôtels classés, quartier par quartier, et ceux où nous avons séjourné.", hotels_tot: "%d hôtels", hotels_t: "%d testés", hotels_t1: "1 testé", hotels_all: "Tous les hôtels", hotels_n: "%d hôtels testés", hotels_one: "1 hôtel testé", hotels_more: "et %d autres", hotels_more1: "et 1 autre", map_label: "Carte de toutes nos adresses", envies_h: "Envie de…",
    near: "Près de vous", near_default: "Le Marais", around: "Autour de moi", map: "Carte",
    tab_home: "Accueil", tab_explore: "Explorer", tab_agenda: "Agenda", tab_fav: "Favoris",
    fav_h1: "Mes <em>favoris</em>", fav_lead: "Les adresses que vous avez aimées, gardées sur cet appareil.",
    nav: "Navigation de l'application", lang: "Langue",
    stories: [["Restos", "restaurants.html", "restaurant"], ["Croissants", "restaurants.html?cat=boulangerie#restaurants", "boulangerie"],
              ["Brunch", "restaurants.html?cat=cafe#restaurants", "cafe"],
              ["Culture", "a-visiter.html?cat=musee,monument#lieux", "musee"], ["Balades", "activites.html?cat=balade,croisiere#activites", "croisiere"],
              ["Nuit", "activites.html?cat=soiree#activites", "soiree"], ["Cabarets", "activites.html?cat=spectacle#activites", "spectacle"], ["Concerts", "concerts.html", "concert"], ["Salons", "salons.html", "salon"]],
    envies: [["Un brunch", "restaurants.html?cat=cafe#restaurants", "brach"], ["Un croissant", "restaurants.html?cat=boulangerie#restaurants", "stohrer"],
             ["Voir Paris d'en haut", "a-visiter.html?cat=panorama#lieux", "trocadero"], ["Une soirée", "activites.html?cat=soiree#activites", "soiree"]],
  },
  en: {
    title: "GO PARIS — Discover Paris differently", fav_title: "My favourites — GO PARIS",
    welcome: "Welcome to GO PARIS", hero_h1: "Discover Paris <em>differently</em>", hero_lead: "Authentic recommendations, unforgettable experiences.",
    hero_alt: "A Haussmann-style street leading to the Eiffel Tower under a blue sky", hero_search: "Search for a place, an experience...", go: "Explore",
    must_h: "Must-sees", must_all: "See all", tag: "Paris guide", home_label: "GO PARIS, home",
    desc: "The Paris guide by people who live there: restaurants, bakeries, hotels, outings and places near you.",
    day: "Good morning, what shall we <em>do today?</em>", night: "Good evening, where shall we <em>go tonight?</em>",
    themes: "Themes", search: "A restaurant, a neighbourhood, a craving…", search_label: "Search the guide",
    picks: "Happening in Paris", all: "See all", agenda_all: "Full agenda", hotels_h: "Where to stay in Paris?", hotels_lead: "Every classified hotel, area by area, and the ones we have stayed in.", hotels_tot: "%d hotels", hotels_t: "%d tested", hotels_t1: "1 tested", hotels_all: "All hotels", hotels_n: "%d tested hotels", hotels_one: "1 tested hotel", hotels_more: "and %d more", hotels_more1: "and 1 more", map_label: "Map of all our places", envies_h: "In the mood for…",
    near: "Near you", near_default: "Le Marais", around: "Around me", map: "Map",
    tab_home: "Home", tab_explore: "Explore", tab_agenda: "Agenda", tab_fav: "Favourites",
    fav_h1: "My <em>favourites</em>", fav_lead: "The places you liked, saved on this device.",
    nav: "App navigation", lang: "Language",
    stories: [["Restaurants", "restaurants.html", "restaurant"], ["Croissants", "restaurants.html?cat=boulangerie#restaurants", "boulangerie"],
              ["Brunch", "restaurants.html?cat=cafe#restaurants", "cafe"],
              ["Culture", "a-visiter.html?cat=musee,monument#lieux", "musee"], ["Strolls", "activites.html?cat=balade,croisiere#activites", "croisiere"],
              ["Nightlife", "activites.html?cat=soiree#activites", "soiree"], ["Cabarets", "activites.html?cat=spectacle#activites", "spectacle"], ["Concerts", "concerts.html", "concert"], ["Fairs", "salons.html", "salon"]],
    envies: [["A brunch", "restaurants.html?cat=cafe#restaurants", "brach"], ["A croissant", "restaurants.html?cat=boulangerie#restaurants", "stohrer"],
             ["Paris from above", "a-visiter.html?cat=panorama#lieux", "trocadero"], ["A night out", "activites.html?cat=soiree#activites", "soiree"]],
  },
  ar: {
    title: "GO PARIS — اكتشف باريس بطريقة مختلفة", fav_title: "مفضلاتي — GO PARIS",
    welcome: "مرحبًا بك في GO PARIS", hero_h1: "اكتشف باريس <em>بطريقة مختلفة</em>", hero_lead: "توصيات أصيلة وتجارب لا تُنسى.",
    hero_alt: "شارع باريسي بمبانٍ هوسمانية يؤدي إلى برج إيفل تحت سماء زرقاء", hero_search: "ابحث عن مكان أو تجربة...", go: "استكشف",
    must_h: "معالم لا تفوَّت", must_all: "عرض الكل", tag: "دليل باريس", home_label: "GO PARIS، الصفحة الرئيسية",
    desc: "دليل باريس من سكانها: مطاعم ومخابز وفنادق ونزهات وعناوين بالقرب منك.",
    day: "صباح الخير، <em>ماذا نفعل اليوم؟</em>", night: "مساء الخير، <em>أين نخرج الليلة؟</em>",
    themes: "مواضيع", search: "مطعم، حيّ، رغبة…", search_label: "ابحث في الدليل",
    picks: "يحدث الآن في باريس", all: "عرض الكل", agenda_all: "كل المواعيد", hotels_h: "أين تقيم في باريس؟", hotels_lead: "كل الفنادق المصنّفة حيًّا بحيّ، والفنادق التي أقمنا فيها.", hotels_tot: "%d فندقًا", hotels_t: "%d مجرَّبة", hotels_t1: "1 مجرَّب", hotels_all: "كل الفنادق", hotels_n: "%d فنادق مجرَّبة", hotels_one: "فندق واحد مجرَّب", hotels_more: "و%d فنادق أخرى", hotels_more1: "وفندق آخر", map_label: "خريطة كل عناويننا", envies_h: "رغبة في…",
    near: "بالقرب منك", near_default: "لو ماريه", around: "حولي", map: "الخريطة",
    tab_home: "الرئيسية", tab_explore: "استكشف", tab_agenda: "المواعيد", tab_fav: "المفضلة",
    fav_h1: "<em>مفضلاتي</em>", fav_lead: "العناوين التي أعجبتك، محفوظة على هذا الجهاز.",
    nav: "تنقل التطبيق", lang: "اللغة",
    stories: [["مطاعم", "restaurants.html", "restaurant"], ["كرواسون", "restaurants.html?cat=boulangerie#restaurants", "boulangerie"],
              ["برانش", "restaurants.html?cat=cafe#restaurants", "cafe"],
              ["ثقافة", "a-visiter.html?cat=musee,monument#lieux", "musee"], ["نزهات", "activites.html?cat=balade,croisiere#activites", "croisiere"],
              ["سهر", "activites.html?cat=soiree#activites", "soiree"], ["كاباريه", "activites.html?cat=spectacle#activites", "spectacle"], ["حفلات", "concerts.html", "concert"], ["صالونات", "salons.html", "salon"]],
    envies: [["برانش", "restaurants.html?cat=cafe#restaurants", "brach"], ["كرواسون", "restaurants.html?cat=boulangerie#restaurants", "stohrer"],
             ["باريس من الأعلى", "a-visiter.html?cat=panorama#lieux", "trocadero"], ["سهرة", "activites.html?cat=soiree#activites", "soiree"]],
  },
}

# Textes de la refonte animée (sections inspirées du modèle reference-go-paris)
N2 = {
  fr: { hero_title: "Paris<br>vu de<br>l'intérieur", tested: "Testé pour vous", hero_side: "Le carnet des voyageurs qui veulent vivre la ville comme ceux qui y vivent.",
        explore: "Explorer le guide", univers: "Nos univers à Paris", explore_h: "Explorer",
        tiles: ["Restaurants", "Hôtels", "Croisières", "À visiter", "Sorties", "Pâtisseries"], see: "Voir",
        words: ["Bonnes adresses", "*Vrais Parisiens", "Séjour sur mesure", "Croissants", "*Rooftops", "Bistrots", "Croisières", "*Musées", "Quartiers"],
        about_k: "À propos", about_h: "GO PARIS", about_btn: "Séjour sur mesure", favs: "Nos coups de cœur",
        prio: "Votre séjour, notre priorité", prio_p: "Écrivez-nous : on vous répond avec des adresses choisies pour vous.",
        gallery: "Paris en images", banner: "Découvrez votre Paris.", plan: "Planifier mon séjour", guide: "Voir le guide" },
  en: { hero_title: "Paris<br>from the<br>inside", tested: "Tested for you", hero_side: "The notebook for travellers who want to live the city like the people who live there.",
        explore: "Explore the guide", univers: "Our Paris worlds", explore_h: "Explore",
        tiles: ["Restaurants", "Hotels", "Cruises", "Sights", "Nights out", "Pastries"], see: "See",
        words: ["Good addresses", "*Real Parisians", "Tailor-made stays", "Croissants", "*Rooftops", "Bistros", "Cruises", "*Museums", "Neighbourhoods"],
        about_k: "About", about_h: "GO PARIS", about_btn: "Tailor-made stay", favs: "Our favourites",
        prio: "Your stay, our priority", prio_p: "Write to us: we reply with places chosen for you.",
        gallery: "Paris in pictures", banner: "Discover your Paris.", plan: "Plan my stay", guide: "See the guide" },
  ar: { hero_title: "باريس<br>من<br>الداخل", tested: "جرّبناه لك", hero_side: "دفتر المسافرين الذين يريدون عيش المدينة كما يعيشها سكانها.",
        explore: "استكشف الدليل", univers: "عوالمنا في باريس", explore_h: "استكشف",
        tiles: ["مطاعم", "فنادق", "رحلات نهرية", "أماكن للزيارة", "سهرات", "حلويات"], see: "عرض",
        words: ["عناوين مميزة", "*باريسيون حقيقيون", "إقامة حسب الطلب", "كرواسون", "*أسطح", "مطاعم صغيرة", "رحلات نهرية", "*متاحف", "أحياء"],
        about_k: "من نحن", about_h: "GO PARIS", about_btn: "إقامة حسب الطلب", favs: "مختاراتنا",
        prio: "إقامتك أولويتنا", prio_p: "راسلنا: نردّ عليك بعناوين مختارة لك.",
        gallery: "باريس بالصور", banner: "اكتشف باريسك.", plan: "خطّط لإقامتي", guide: "تصفّح الدليل" },
}
ARROW = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg>'

# Image d'un thème : la première carte de la catégorie (ou de la page), ou une photo choisie
def theme_img(lang, cat, url)
  idx = INDEX[lang]
  pick = {
    "restaurant" => idx.find { |e| e[:k] =~ /bouillon/ }, "hotel" => idx.find { |e| e[:u].start_with?("hotels") },
    "salon" => idx.find { |e| e[:k] =~ /arc-de-triomphe/ }, "brach" => idx.find { |e| e[:k] =~ /brach/ },
    "stohrer" => idx.find { |e| e[:k] =~ /stohrer/ }, "trocadero" => idx.find { |e| e[:k] =~ /trocadero/ },
    "concert" => { i: "https://upload.wikimedia.org/wikipedia/commons/thumb/9/97/Olympia%2C_28_Boulevard_des_Capucines_-_Paris_%283769633929%29.jpg/640px-Olympia%2C_28_Boulevard_des_Capucines_-_Paris_%283769633929%29.jpg" },
  }[cat] || idx.find { |e| e[:t] == cat } || idx.first
  pick[:i]
end

LOGO = <<~SVG.chomp
  <svg width="40" height="40" viewBox="0 0 48 48" aria-hidden="true"><defs><g id="gpth"><rect x="21.4" y="2.2" width="1.2" height="5.4" rx=".6"/><path d="M20.7 7.4h2.6l1.5 9.6h-5.6z"/><rect x="17.9" y="16.6" width="8.2" height="1.8" rx=".5"/><path d="M19.4 18.4h5.2l2.2 8h-9.6z"/><rect x="15.9" y="26.2" width="12.2" height="2" rx=".6"/><path d="M16.9 28.2h10.2l3.6 11.4h-4.1q-2.2-6.8-4.6-6.8t-4.6 6.8h-4.1z"/></g><mask id="gpmh"><rect width="48" height="48" fill="#fff"/><use href="#gpth" fill="#000" stroke="#000" stroke-width="3.2" stroke-linejoin="round"/></mask></defs><path mask="url(#gpmh)" d="M38.6 13.2A18 18 0 1 0 41.8 27H31" fill="none" stroke="#D6AD62" stroke-width="4.6" stroke-linecap="round" stroke-linejoin="round"/><use href="#gpth" fill="currentColor"/></svg>
SVG
ICON = {
  home: '<path d="M4 11l8-7 8 7v9H4z"/>', explore: '<circle cx="12" cy="12" r="9"/><path d="M15.5 8.5l-2 5-5 2 2-5z"/>',
  agenda: '<rect x="4" y="5" width="16" height="15" rx="2"/><path d="M4 10h16M9 3v4M15 3v4"/>',
  fav: '<path d="M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10z"/>',
}
SEARCH_SVG = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="M20 20l-4-4"/></svg>'
PIN_SVG = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'

def tabbar(t, active, home_prefix = "")
  tabs = [[:home, "index.html", t[:tab_home]], [:explore, "index.html#explorer", t[:tab_explore]],
          [:agenda, "salons.html", t[:tab_agenda]], [:fav, "favoris.html", t[:tab_fav]]]
  links = tabs.map do |k, href, label|
    href = home_prefix + href.sub("index.html", "") if k == :explore && active == :home
    cur = k == active ? ' class="on" aria-current="page"' : ""
    %(<a href="#{href}"#{cur} data-tab="#{k}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">#{ICON[k]}</svg>#{label}</a>)
  end
  %(<div class="mc-tabbar"><nav aria-label="#{t[:nav]}">\n    #{links.join("\n    ")}\n  </nav></div>)
end

def lang_switch(t, lang, page)
  items = { fr: ["FR", "", "fr"], en: ["EN", "en/", "en"], ar: ["ع", "ar/", "ar"] }
  up = lang == :fr ? "" : "../"
  links = items.map do |k, (label, d, code)|
    cur = k == lang ? ' aria-current="true"' : %( hreflang="#{code}")
    %(<a href="#{up}#{d}#{page}" lang="#{code}"#{cur}>#{label}</a>)
  end
  %(<nav class="mc-lang" aria-label="#{t[:lang]}">#{links.join}</nav>)
end

def head_for(src, t, extra_title = nil)
  head = src[%r{<head>.*?</head>}m]
  head = head.sub(%r{<title>.*?</title>}, "<title>#{esc(extra_title || t[:title])}</title>")
  head = head.sub(%r{<meta name="description" content="[^"]*">}, %(<meta name="description" content="#{esc(t[:desc])}">))
    head = head.gsub(/style\.css\?v=\d+/, "style.css?v=#{VERSION}")
  head = head.gsub(%r{\n  <link rel="stylesheet" href="[^"]*stories\.css[^"]*">}, "")
  head.sub("</head>", %(  <link rel="stylesheet" href="#{t[:up]}assets/css/stories.css?v=#{VERSION}">\n</head>))
end

# Clé de chaque univers du carrousel, d'après son lien
CAT_KEYS = [["boulangerie", "croissants"], ["cat=cafe", "brunch"], ["musee", "culture"], ["balade", "balades"],
            ["soiree", "nuit"], ["spectacle", "cabarets"], ["salons.html", "salons"], ["concerts.html", "concerts"], ["restaurants.html", "restos"]]

# ---------- 2. Accueil et Favoris ----------
DIRS.each do |dir, lang|
  t = T[lang].merge(up: dir.empty? ? "" : "../")
  src = File.read("#{dir}index.html", encoding: "utf-8")
  contact = src[%r{    <!-- =+ (CONTACT|التواصل) =+ -->.*?</section>\n}m] or abort("#{dir}index.html : contact introuvable")
  footer = src[%r{  <!-- =+ (PIED DE PAGE|FOOTER|التذييل)[^>]*-->.*?</footer>\n}m] || src[%r{  <footer class="site-footer">.*?</footer>\n}m] or abort("#{dir}index.html : pied de page introuvable")
  footer = footer.gsub('href="#quartiers"', 'href="a-visiter.html"').gsub('href="#histoires"', 'href="activites.html"')
  html_open = src[/<!doctype html>\s*<html[^>]*>/mi] or abort("#{dir}index.html : <html> introuvable")

  # Carrousel « on fait quoi aujourd'hui ? » : une couleur par univers ; une image 3D
  # (assets/img/3d/<clé>.png) remplace la photo dès qu'elle est ajoutée au dépôt
  stories = t[:stories].each_with_index.map do |(label, href, cat), i|
    key = CAT_KEYS.find { |pat, _| href.include?(pat) }&.last || "x"
    # .png transparent : l'objet flotte sur la couleur de la carte ; .jpg : image d'IA à fond uni, montée en entier
    png, jpg = "assets/img/3d/#{key}.png", "assets/img/3d/#{key}.jpg"
    obj, kind = File.exist?(jpg) ? [jpg, " is-ai"] : File.exist?(png) ? [png, " is-3d"] : [nil, ""]
    img = obj ? %(<img class="gx-cat__obj" src="#{t[:up]}#{obj}?v=#{VERSION}" alt="" loading="lazy">) : %(<img src="#{theme_img(lang, cat, href)}" alt="" loading="lazy">)
    %(<a class="mc-story gx-cat gx-cat--#{key}#{kind}" href="#{href}" style="--i:#{i}"><span class="ring"><span class="ph">#{img}</span></span><span class="gx-cat__name">#{label}</span></a>)
  end
  # Où dormir : un bloc par grand quartier, lu dans la page Hôtels (voir hotels-classes.py)
  hp = File.read("#{dir}hotels.html", encoding: "utf-8")
  areas = hp.scan(%r{<div class="tried__group tried__group--q[^"]*" id="q-([\w-]+)">\s*<div class="tried__head"><span class="tried__pic"><img src="([^"]+)"[^>]*></span><div><h3>(.*?) <span>(\d+)</span></h3>.*?<ul class="classed-list">(.*?)</ul>}m).map do |qid, img, h, n, ul|
    names = ul.scan(%r{tried__name"><bdi>([^<]*)<}).flatten
    count = names.size == 1 ? t[:hotels_one] : t[:hotels_n].sub("%d", names.size.to_s)
    if n.to_i > names.size # quartier avec la liste des hôtels classés : « 274 hôtels · 4 testés »
      count = t[:hotels_tot].sub("%d", n) + " · " + (names.size == 1 ? t[:hotels_t1] : t[:hotels_t].sub("%d", names.size.to_s))
    end
    rest = names.size - 3
    more = rest == 1 ? " " + t[:hotels_more1] : rest > 1 ? " " + t[:hotels_more].sub("%d", rest.to_s) : ""
    %(<article class="big mc-area"><span class="ph"><img src="#{img}" alt="" loading="lazy"></span>) +
      %(<a class="mc-cover" href="hotels.html#q-#{qid}" aria-label="#{esc(strip(h))}"></a>) +
      %(<div class="txt"><span class="mc-pill">#{count}</span><h3>#{h}</h3><p><bdi>#{esc(names.first(3).join(" · "))}</bdi>#{more}</p></div></article>)
  end
  abort("#{dir}hotels.html : aucun quartier trouvé") if areas.empty?

  must = %w[la-tour-eiffel le-musee-du-louvre l-arc-de-triomphe notre-dame-et-l-ile-de-la-cite montmartre-et-le-sacre-c-ur musee-d-orsay].map do |k|
    e = INDEX[lang].find { |x| x[:k] == k } or abort("incontournable introuvable : #{k}")
    %(<article class="big gp-must"><span class="ph"><img src="#{esc(e[:i])}" alt="" loading="lazy"></span>) +
      %(<a class="mc-cover" href="#{esc(e[:u])}" aria-label="#{esc(e[:n])}"></a><button type="button" class="mc-heart" data-fav="#{esc(e[:k])}" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true">#{ICON[:fav]}</svg></button>) +
      %(<div class="txt"><span class="mc-pill">#{esc(e[:c])}</span><h3><bdi>#{esc(e[:n])}</bdi></h3><p class="mc-where"><bdi>#{esc(e[:m])}</bdi></p></div></article>)
  end

  n2 = N2[lang]
  by = ->(k) { INDEX[lang].find { |x| x[:k] == k } or abort("adresse introuvable : #{k}") }
  pic = ->(k, cls = "", speed = nil, cap = false) {
    e = by.(k)
    sp = speed ? %( data-speed="#{speed}") : ""
    %(<figure class="pic #{cls}"><img src="#{esc(e[:i])}" alt="#{esc(e[:n])}" loading="lazy"#{sp}>) +
      (cap ? %(<figcaption><bdi>#{esc(e[:n])}</bdi></figcaption>) : "") + %(</figure>)
  }
  # Le menu du site (repris de la page Hôtels), avec « Accueil » comme lien actif
  site_header = hp[%r{      <header class="site-header">.*?</header>}m] or abort("#{dir}hotels.html : en-tête introuvable")
  site_header = site_header.gsub(' aria-current="page"', "").sub('<a href="index.html">', '<a href="index.html" aria-current="page">')
  site_header = site_header.gsub(%r{(<nav class="lang".*?</nav>)}m) { $1.gsub("hotels.html", "index.html") }
  site_header = site_header.gsub(%r{<span class="gp-icons">.*?</a></span>\n\s*}m, "")
  tiles = [["restaurant", "restaurants.html", "chartier-grands-boulevards", "t-tall"], ["hotel", "hotels.html", nil, ""],
           ["croisiere", "activites.html?cat=balade,croisiere#activites", "bateaux-mouches", ""], ["visite", "a-visiter.html", "le-musee-du-louvre", "t-wide"],
           ["soiree", "activites.html?cat=soiree#activites", "bar-hemingway", ""], ["patisserie", "restaurants.html?cat=boulangerie#restaurants", "stohrer-montorgueil", "t-wide"]]
  tiles = tiles.each_with_index.map do |(cat, href, k, cls), i|
    tsrc = k ? by.(k)[:i] : theme_img(lang, "hotel", href)
    %(<a class="tile #{cls}" href="#{href}"><img src="#{esc(tsrc)}" alt="" loading="lazy"><span class="tile__label">#{n2[:tiles][i]}</span>) +
      %(<span class="tile__go" aria-hidden="true">#{ARROW}</span></a>)
  end
  vig = %w[du-pain-et-des-idees croisiere-au-coucher-du-soleil montmartre-et-le-sacre-c-ur].map { |k| %(<span class="vig"><img src="#{esc(by.(k)[:i])}" alt="" loading="lazy"></span>) }
  cloud = n2[:words].each_with_index.map do |w, i|
    word = w.start_with?("*") ? %(<span class="framed">#{w[1..]}</span>) : %(<span>#{w}</span>)
    word + ([1, 4, 7].include?(i) ? vig[[1, 4, 7].index(i)] : "")
  end
  favs = must.first(4).map { |m| m.sub('class="big gp-must"', 'class="fav-card"') }

  envies = t[:envies].map do |label, href, cat|
    %(<a href="#{href}" class="mc-envie"><span class="ph"><img src="#{theme_img(lang, cat, href)}" alt="" loading="lazy"></span><span>#{label}</span></a>)
  end

  home = <<~HTML
    #{html_open}
    #{head_for(src, t)}
    <body class="mc-page gp-hasHero gx-home">

      <div class="mc">
        <!-- 0. Héros -->
        <section class="hero gx-hero" aria-label="GO PARIS">
          <img class="hero__img gx-hero__img" src="#{t[:up]}assets/img/hero-accueil.jpg" alt="#{esc(t[:hero_alt])}" fetchpriority="high">
    #{site_header}
          <div class="gx-hero__body">
            <h1 class="gx-hero__title" data-letters>#{n2[:hero_title]}</h1>
            <div class="gx-hero__foot">
              <div class="gx-hero__side">
                <p>#{n2[:hero_side]}</p>
              </div>
            </div>
          </div>
        </section>

        <!-- Recherche, salutation et thèmes (onglet Explorer) -->
        <section class="sec gx-explore">
          <div class="mc-hello gp-hello"><p id="mc-date"></p><p class="gp-greet" id="mc-greet" data-day="#{esc(t[:day])}" data-night="#{esc(t[:night])}">#{t[:night]}</p></div>
          <form class="mc-search" id="explorer" role="search" onsubmit="return false">
            #{SEARCH_SVG}
            <input id="mc-q" type="search" placeholder="#{esc(t[:hero_search])}" aria-label="#{esc(t[:search_label])}" autocomplete="off">
            <button type="submit" class="gp-go">#{t[:go]}</button>
          </form>
          <div class="mc-near mc-results" id="mc-results" aria-live="polite" hidden></div>
          <nav class="mc-stories" aria-label="#{t[:themes]}">
            #{stories.join("\n        ")}
          </nav>
        </section>

        <!-- En ce moment à Paris (agenda), juste sous le carrousel -->
        <section class="sec">
          <div class="mc-h"><h2>#{t[:picks]}</h2><a href="salons.html">#{t[:agenda_all]}</a></div>
          <div class="hscroll mc-snap" id="mc-picks"></div>
        </section>

        <!-- Où dormir à Paris, juste après l'agenda -->
        <section class="sec mc-stay" id="quartiers" aria-labelledby="mc-stay-h">
          <div class="mc-h"><h2 id="mc-stay-h">#{t[:hotels_h]}</h2><a href="hotels.html">#{t[:hotels_all]}</a></div>
          <p class="mc-note">#{t[:hotels_lead]}</p>
          <div class="hscroll mc-snap mc-hotels mc-areas" id="mc-areas">
            #{areas.join("\n          ")}
          </div>
        </section>

        <!-- 1. Nos univers -->
        <section class="sec" id="univers">
          <h2 class="sec__h" data-split>#{n2[:univers]}</h2>
          <div class="tiles" data-stagger>
            #{tiles.join("\n        ")}
          </div>
        </section>

        <!-- 2. Bande bleu nuit : nuage de mots -->
        <section class="sec dark gx-band">
          <p class="cloud rv">#{cloud.join(" ")}</p>
          <div class="gx-duo" data-stagger>
            #{pic.("l-esplanade-du-trocadero", "", 0.12, true)}
            #{pic.("les-quais-de-notre-dame-au-pont-neuf", "", 0.16, true)}
          </div>
        </section>

        <!-- 3. À propos -->
        <section class="sec gx-about">
          <div class="gx-about__top">
            <h2 class="sec__h" data-split><span class="gx-kicker">#{n2[:about_k]} —</span> #{n2[:about_h]}</h2>
            <div class="rv">
              <p>#{t[:desc]}</p>
              <a class="btn pill-btn" href="#contact">#{n2[:about_btn]}</a>
            </div>
          </div>
          <div class="gx-about__pics">
            #{pic.("musee-carnavalet", "gx-small rv", 0.1)}
            #{pic.("les-toits-des-grands-magasins", "gx-large rv", 0.16)}
          </div>
        </section>

        <!-- 4. Nos coups de cœur -->
        <section class="sec gx-favs" id="adresses">
          <h2 class="sec__h sec__h--center" data-split>#{n2[:favs]}</h2>
          <div class="fav-row" data-stagger>
            #{favs.join("\n        ")}
          </div>
        </section>

        <!-- Contenus existants : envies, hôtels, près de vous -->
        <section class="sec" id="histoires">
          <div class="mc-h"><h2>#{t[:envies_h]}</h2></div>
          <div class="mc-envies" data-stagger>
            #{envies.join("\n        ")}
          </div>
        </section>

        <section class="sec">
          <div class="mc-h"><h2>#{t[:near]} · <span id="mc-area">#{t[:near_default]}</span></h2><a href="https://www.openstreetmap.org/#map=15/48.8576/2.3622" id="mc-map" target="_blank" rel="noopener">#{t[:map]}</a></div>
          <div class="gp-nearmap">
          <div class="gp-nearlist">
          <button type="button" class="mc-locate" id="mc-locate">#{PIN_SVG}#{t[:around]}</button>
          <div class="mc-near" id="mc-near"></div>
          </div>
          <div class="mc-mapwrap">
            <div class="mc-bigmap" id="mc-bigmap" dir="ltr" role="region" aria-label="#{t[:map_label]}" data-lenis-prevent></div>
            <ul class="mc-legend" id="mc-legend"></ul>
          </div>
          </div>
        </section>

        <!-- 5. Votre séjour, notre priorité -->
        <section class="sec dark gx-prio">
          <h2 class="sec__h" data-split>#{n2[:prio]}</h2>
          <div class="gx-prio__pics">
            #{pic.("notre-dame-et-l-ile-de-la-cite", "gx-tall", nil).sub('class="pic', 'data-grow class="pic')}
            #{pic.("opera-garnier", "gx-tall", nil).sub('class="pic', 'data-grow class="pic')}
          </div>
          <p class="gx-prio__p rv">#{n2[:prio_p]}</p>
        </section>

        <!-- 6. Paris en images -->
        <section class="sec gx-gallery">
          <h2 class="sec__h" data-split>#{n2[:gallery]}</h2>
          <div class="collage" data-stagger>
            #{pic.("l-arc-de-triomphe", "c1", 0.1)}
            #{pic.("sainte-chapelle-et-conciergerie", "c2", 0.14)}
            #{pic.("musee-d-orsay", "c3", 0.18)}
            #{pic.("grand-palais", "c4", 0.12)}
            #{pic.("le-perchoir-menilmontant", "c5", 0.16)}
          </div>
        </section>

        <!-- 7. Bannière -->
        <section class="sec gx-banner">
          #{pic.("la-tour-eiffel", "gx-banner__img", 0.14)}
          <div class="gx-banner__body">
            <h2 class="sec__h" data-split>#{n2[:banner]}</h2>
            <div class="gx-banner__btns rv">
              <a class="btn btn--dark" href="#contact">#{n2[:plan]}</a>
              <a class="btn gx-btn-white" href="#univers">#{n2[:guide]}</a>
            </div>
          </div>
        </section>
      </div>

      <main class="mc-classic">

    #{contact}
      </main>

    #{footer}
      #{tabbar(t, :home)}

      <script src="assets/js/main.js?v=#{VERSION}"></script>
      <script src="#{t[:up]}assets/js/index-#{lang}.js?v=#{VERSION}"></script>
      <script src="#{t[:up]}assets/js/agenda-#{lang}.js?v=#{VERSION}"></script>
      <script src="#{t[:up]}assets/js/stories.js?v=#{VERSION}"></script>
    </body>
    </html>
  HTML
  # Liens d'assets : dans en/ et ar/, l'ancien accueil utilise déjà ../assets
  home = home.gsub(%(src="assets/js/main.js), %(src="#{t[:up]}assets/js/main.js))
  File.write("#{dir}index.html", home.gsub(/\n{3,}/, "\n\n"))

  fav = <<~HTML
    #{html_open}
    #{head_for(src, t, t[:fav_title]).sub(/(<link rel="alternate" hreflang="[a-z]+" href="[^"]*?)index\.html">/) { "#{$1}favoris.html\">" }.gsub(/(<link rel="alternate" hreflang="[a-z]+" href="[^"]*?)index\.html">/) { "#{$1}favoris.html\">" }}
    <body class="mc-page">

      <div class="mc">
        <div class="narrow">
          <header class="mc-top">
            <a href="index.html" class="mc-logo" aria-label="#{t[:home_label]}">
              #{LOGO}
              <span><b>GO PARIS</b><small>#{t[:tag]}</small></span>
            </a>
            #{lang_switch(t, lang, "favoris.html")}
          </header>
          <div class="mc-hello"><h1>#{t[:fav_h1]}</h1><p>#{t[:fav_lead]}</p></div>
          <div class="mc-near" id="mc-favs"></div>
        </div>
      </div>

      #{tabbar(t, :fav)}

      <script src="#{t[:up]}assets/js/index-#{lang}.js?v=#{VERSION}"></script>
      <script src="#{t[:up]}assets/js/stories.js?v=#{VERSION}"></script>
    </body>
    </html>
  HTML
  File.write("#{dir}favoris.html", fav.gsub(/\n{3,}/, "\n\n"))
  puts "#{dir}index.html et #{dir}favoris.html : accueil Stories"

  # ---------- 3. Barre d'onglets et cœurs sur les autres pages ----------
  OTHER_PAGES.each do |page|
    f = "#{dir}#{page}.html"
    s = File.read(f, encoding: "utf-8")
    s.sub!(%r{\n  <div class="mc-tabbar">.*?</nav></div>(?=\n)}m, "")
    s.gsub!(%r{\n  <script src="[^"]*assets/js/(index-[a-z]+|stories)\.js[^"]*"></script>}, "")
    s.sub!(%r{\n  <link rel="stylesheet" href="[^"]*stories\.css[^"]*">}, "")
    s.gsub!(/(style\.css|main\.js)\?v=\d+/) { "#{$1}?v=#{VERSION}" }
    s.sub!("</head>", %(  <link rel="stylesheet" href="#{t[:up]}assets/css/stories.css?v=#{VERSION}">\n</head>))
    active = %w[salons concerts].include?(page) ? :agenda : nil
    s.sub!(%r{(\n  <script src="[^"]*main\.js[^"]*"></script>)}) do
      "\n  #{tabbar(t, active)}#{$1}\n  <script src=\"#{t[:up]}assets/js/index-#{lang}.js?v=#{VERSION}\"></script>\n  <script src=\"#{t[:up]}assets/js/stories.js?v=#{VERSION}\"></script>"
    end or abort("#{f}: script main.js introuvable")
    File.write(f, s)
  end
  puts "#{dir}: barre d'onglets ajoutée à #{OTHER_PAGES.size} pages"
end

# ---------- 4. Identité GO PARIS (logo, nom, polices, goparis.css) sur toutes les pages ----------
system("python3", File.join(__dir__, "goparis.py")) or abort("goparis.py a échoué")
