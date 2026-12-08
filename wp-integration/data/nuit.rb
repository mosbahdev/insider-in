# Boîtes de nuit et bars de Paris, ajoutés à la catégorie « Soirées » de la page Activités (FR, EN, AR).
# Le rond « La nuit » de l'accueil ouvre ce filtre.
# Adresses vérifiées le 8 décembre 2026 (guides 2026 : Paris Zigzag, Time Out, Paris Eater, Numéro, sites des lieux).
# Les horaires des clubs changent selon la programmation : le bouton ouvre l'itinéraire.
# Photos : Wikimedia Commons (auteur et licence affichés) ou Unsplash déjà utilisées sur le site.
# Textes rédigés par insider in. Le script est idempotent.
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/nuit.rb
# puis : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-accueil.rb

require "uri"

COMMONS = "https://upload.wikimedia.org/wikipedia/commons/thumb/"
UNSPLASH = "https://images.unsplash.com/photo-%s?auto=format&fit=crop&w=800&q=80"

CLUB = ["Boîte de nuit", "Nightclub", "ملهى ليلي"]
BAR = ["Bar à cocktails", "Cocktail bar", "بار كوكتيل"]
PALACE = ["Bar de palace", "Palace bar", "بار فندق فاخر"]
ROOF = ["Rooftop", "Rooftop", "بار على السطح"]

GRANDS_BD = ["Grands Boulevards", "Grands Boulevards", "الجادات الكبرى"]
BASTILLE = ["Bastille", "Bastille", "الباستيل"]
PIGALLE = ["Pigalle", "Pigalle", "بيغال"]
AUSTERLITZ = ["Austerlitz", "Austerlitz", "أوسترليتز"]
CHAMPS = ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"]
MARAIS = ["Le Marais", "Le Marais", "لو ماريه"]
STRAS = ["Strasbourg – Saint-Denis", "Strasbourg – Saint-Denis", "ستراسبورغ – سان دوني"]
PALAIS_ROYAL = ["Palais-Royal", "Palais-Royal", "باليه رويال"]
OPERA = ["Opéra", "Opéra", "الأوبرا"]
OBERKAMPF = ["Oberkampf", "Oberkampf", "أوبركامف"]

def arr(n)
  fr = n == 1 ? "1<sup>er</sup> arr." : "#{n}<sup>e</sup> arr."
  en = "#{n}#{n == 1 ? "st" : n == 2 ? "nd" : n == 3 ? "rd" : "th"} arr."
  [fr, en, "الدائرة #{n}"]
end

# [slug, pastille, nom, arrondissement, quartier, adresse, accès FR/EN/AR, texte FR/EN/AR, puces FR/EN/AR, budget,
#  photo : [:commons, chemin, auteur, licence, légende FR/EN/AR] ou [:unsplash, id, légende FR/EN/AR]]
VENUES = [
  ["rex-club", CLUB, "Rex Club", arr(2), GRANDS_BD, "5 boulevard Poissonnière, 75002",
   ["Métro 8 et 9 Bonne Nouvelle", "Metro 8 and 9 Bonne Nouvelle", "المترو 8 و9 محطة بون نوفيل"],
   ["Le temple parisien de la techno et de la house, en sous-sol à côté du cinéma Grand Rex. Son système son est réputé et les plus grands DJ y passent.",
    "Paris's temple of techno and house, underground next to the Grand Rex cinema. Its sound system is renowned and the biggest DJs play here.",
    "معبد التكنو والهاوس في باريس، في قبو بجوار سينما «غران ريكس». نظامه الصوتي مشهور ويمرّ به أشهر منسّقي الموسيقى."],
   [["Techno et house", "Jusqu'à l'aube"], ["Techno and house", "Until dawn"], ["تكنو وهاوس", "حتى الفجر"]], 2,
   [:commons, "d/de/Nicolas_Jaar_live_at_Rex_Club_Paris_%28cropped%29.jpg", "Pascal Montary", "CC BY 2.0",
    ["Un live au Rex Club", "A live set at the Rex Club", "عرض حيّ في ريكس كلوب"]]],

  ["badaboum", CLUB, "Badaboum", arr(11), BASTILLE, "2 bis rue des Taillandiers, 75011",
   ["Métro 1, 5 et 8 Bastille · Métro 9 Voltaire", "Metro 1, 5 and 8 Bastille · Metro 9 Voltaire", "المترو 1 و5 و8 محطة الباستيل · المترو 9 فولتير"],
   ["Un club à taille humaine à deux pas de la Bastille : une salle de concert, une piste électro et un petit bar cosy. Idéal pour une première nuit parisienne.",
    "A human-sized club a stone's throw from Bastille: a concert room, an electro dance floor and a cosy little bar. Ideal for a first Paris night out.",
    "نادٍ بحجم إنساني على بعد خطوات من الباستيل: قاعة حفلات وحلبة إلكترو وبار صغير دافئ. مثالي لأول سهرة في باريس."],
   [["Électro", "Concerts"], ["Electro", "Concerts"], ["إلكترو", "حفلات"]], 2,
   [:commons, "8/81/Le_Badaboum_Paris_front_sign.jpg", "Shawndeney", "CC0",
    ["L'enseigne du Badaboum", "The Badaboum sign", "لافتة بادابوم"]]],

  ["la-machine-du-moulin-rouge", CLUB, "La Machine du Moulin Rouge", arr(18), PIGALLE, "90 boulevard de Clichy, 75018",
   ["Métro 2 Blanche", "Metro 2 Blanche", "المترو 2 محطة بلانش"],
   ["Juste à côté du Moulin Rouge, l'ancienne Locomotive accueille sur plusieurs niveaux concerts et grandes soirées électro du week-end. Une valeur sûre pour danser à Pigalle.",
    "Right next to the Moulin Rouge, the former Locomotive hosts concerts and big weekend electro nights across several floors. A safe bet for dancing in Pigalle.",
    "بجوار الطاحونة الحمراء مباشرة، يستضيف «لا لوكوموتيف» السابق على عدّة طوابق حفلات وسهرات إلكترو كبيرة في نهاية الأسبوع. خيار مضمون للرقص في بيغال."],
   [["Plusieurs salles", "Week-end"], ["Several rooms", "Weekends"], ["عدّة قاعات", "نهاية الأسبوع"]], 2,
   [:commons, "1/1a/Paris_75018_Boulevard_de_Clichy_no_82_Moulin_Rouge_20111228.jpg", "Dorron", "CC BY-SA 3.0",
    ["Le Moulin Rouge, voisin de La Machine", "The Moulin Rouge, next door to La Machine", "الطاحونة الحمراء، جارة «لا ماشين»"]]],

  ["djoon", CLUB, "Djoon", arr(13), AUSTERLITZ, "22 boulevard Vincent-Auriol, 75013",
   ["Métro 6 Quai de la Gare", "Metro 6 Quai de la Gare", "المترو 6 محطة كي دو لا غار"],
   ["Sous le métro aérien, un club à l'esprit new-yorkais où l'on vient vraiment pour danser : house, soul et disco, avec une foule bienveillante.",
    "Beneath the overground metro, a New York-style club where people really come to dance: house, soul and disco, with a friendly crowd.",
    "تحت المترو المعلّق، نادٍ بروح نيويوركية يأتيه الناس للرقص فعلاً: هاوس وسول وديسكو، مع جمهور ودود."],
   [["House et soul", "Pour danser"], ["House and soul", "For dancing"], ["هاوس وسول", "للرقص"]], 2,
   [:commons, "b/bd/Rapsody_%26_9th_Wonder_-_So_Miles_Party%2C_Djoon%2C_Paris_%2813967987847%29.jpg", "Coup d'Oreille", "CC BY-SA 2.0",
    ["Une soirée au Djoon", "A night at Djoon", "سهرة في دجون"]]],

  ["wanderlust", CLUB, "Wanderlust", arr(13), AUSTERLITZ, "32 quai d'Austerlitz, 75013 (Cité de la Mode et du Design)",
   ["Métro 5 et 10 Gare d'Austerlitz", "Metro 5 and 10 Gare d'Austerlitz", "المترو 5 و10 محطة أوسترليتز"],
   ["Sur le toit de la Cité de la Mode, une immense terrasse au bord de la Seine : DJ, apéro au coucher du soleil puis club. Surtout aux beaux jours, le vendredi et le samedi.",
    "On the roof of the Cité de la Mode, a huge terrace on the Seine: DJs, sunset drinks, then clubbing. Best in good weather, on Fridays and Saturdays.",
    "على سطح «مدينة الموضة»، شرفة واسعة على ضفاف السين: منسّقو موسيقى ومشروبات عند الغروب ثم سهرة. في الأيام المشمسة خصوصاً، يومي الجمعة والسبت."],
   [["Terrasse sur la Seine", "Ven. et sam."], ["Terrace on the Seine", "Fri and Sat"], ["شرفة على السين", "الجمعة والسبت"]], 2,
   [:commons, "f/f0/Paris_-_Les_Docks_-_Cit%C3%A9_de_la_Mode_et_du_Design_%2823192974366%29.jpg", "Fred Romero", "CC BY 2.0",
    ["La Cité de la Mode et du Design au bord de la Seine", "The Cité de la Mode et du Design on the Seine", "مدينة الموضة والتصميم على ضفاف السين"]]],

  ["raspoutine", CLUB, "Raspoutine", arr(8), CHAMPS, "58 rue de Bassano, 75008",
   ["Métro 1 George V", "Metro 1 George V", "المترو 1 محطة جورج الخامس"],
   ["Un décor de cabaret russe tout en velours rouge et dorures, à deux pas des Champs-Élysées. Club chic et sélectif : tenue soignée et réservation de table conseillée.",
    "A Russian-cabaret setting all red velvet and gilt, steps from the Champs-Élysées. A chic, selective club: dress smartly and book a table.",
    "ديكور كاباريه روسي من المخمل الأحمر والذهب، على بعد خطوات من الشانزليزيه. نادٍ أنيق وانتقائي: ملابس أنيقة ويُنصح بحجز طاولة."],
   [["Jeu. au sam.", "Tenue soignée"], ["Thu to Sat", "Smart dress"], ["من الخميس إلى السبت", "ملابس أنيقة"]], 3,
   [:commons, "f/fb/Entr%C3%A9e_du_Cabaret-restaurant_le_Raspoutine.JPG", "Fabio Gargano", "CC BY-SA 3.0",
    ["L'entrée du Raspoutine", "The entrance of the Raspoutine", "مدخل راسبوتين"]]],

  ["l-arc-paris", CLUB, "L'Arc Paris", arr(16), CHAMPS, "12 rue de Presbourg, 75116",
   ["Métro 1, 2 et 6 · RER A Charles de Gaulle – Étoile", "Metro 1, 2 and 6 · RER A Charles de Gaulle – Étoile", "المترو 1 و2 و6 · القطار RER A محطة شارل ديغول – إتوال"],
   ["Face à l'Arc de Triomphe, un club élégant avec terrasse, fréquenté par une clientèle jet-set. Entrée sélective : réservez une table ou arrivez tôt.",
    "Facing the Arc de Triomphe, an elegant club with a terrace and a jet-set crowd. Selective door: book a table or arrive early.",
    "قبالة قوس النصر، نادٍ أنيق بشرفة يرتاده المشاهير. الدخول انتقائي: احجز طاولة أو احضر باكراً."],
   [["Vue sur l'Arc", "Entrée sélective"], ["Arc de Triomphe view", "Selective door"], ["إطلالة على القوس", "دخول انتقائي"]], 3,
   [:commons, "8/8e/Arc_de_Triomphe_de_l%27%C3%89toile_at_night_vertical_fix.jpg", "Wilfredo Rodríguez", "CC0",
    ["L'Arc de Triomphe illuminé", "The Arc de Triomphe lit up at night", "قوس النصر مضاءً ليلاً"]]],

  ["little-red-door", BAR, "Little Red Door", arr(3), MARAIS, "60 rue Charlot, 75003",
   ["Métro 8 Filles du Calvaire", "Metro 8 Filles du Calvaire", "المترو 8 محطة فيي دو كالفير"],
   ["Derrière une petite porte rouge du Haut-Marais, l'un des bars à cocktails les plus réputés au monde, régulièrement classé parmi les World's 50 Best Bars. Créations originales, ambiance feutrée.",
    "Behind a small red door in the Haut-Marais, one of the world's most acclaimed cocktail bars, regularly ranked among the World's 50 Best Bars. Original creations, cosy atmosphere.",
    "خلف باب أحمر صغير في أعالي الماريه، أحد أشهر بارات الكوكتيل في العالم، ويُصنَّف باستمرار ضمن أفضل 50 باراً في العالم. ابتكارات أصيلة وأجواء هادئة."],
   [["World's 50 Best Bars", "Cocktails créatifs"], ["World's 50 Best Bars", "Creative cocktails"], ["أفضل 50 باراً في العالم", "كوكتيلات مبتكرة"]], 2,
   [:unsplash, "1485872299829-c673f5194813", ["Amies trinquant avec des cocktails", "Friends toasting with cocktails", "صديقات يتبادلن الأنخاب بالكوكتيلات"]]],

  ["candelaria", BAR, "Candelaria", arr(3), MARAIS, "52 rue de Saintonge, 75003",
   ["Métro 8 Filles du Calvaire", "Metro 8 Filles du Calvaire", "المترو 8 محطة فيي دو كالفير"],
   ["On traverse une petite taqueria pour pousser une porte cachée : derrière, un bar à cocktails animé, spécialiste de la tequila et du mezcal. Venez tôt, il se remplit vite.",
    "Walk through a small taqueria and push a hidden door: behind it, a lively cocktail bar specialising in tequila and mezcal. Come early, it fills up fast.",
    "تعبر مطعم تاكو صغيراً وتدفع باباً مخفياً: خلفه بار كوكتيل مفعم بالحيوية متخصّص في التكيلا والميزكال. احضر باكراً، فهو يمتلئ بسرعة."],
   [["Bar caché", "Tequila et mezcal"], ["Hidden bar", "Tequila and mezcal"], ["بار مخفي", "تكيلا وميزكال"]], 2,
   [:unsplash, "1514933651103-005eec06c04b", ["Comptoir de bar avec bouteilles", "Bar counter lined with bottles", "كاونتر بار مع زجاجات"]]],

  ["le-syndicat", BAR, "Le Syndicat", arr(10), STRAS, "51 rue du Faubourg-Saint-Denis, 75010",
   ["Métro 4 Château d'Eau", "Metro 4 Château d'Eau", "المترو 4 محطة شاتو دو"],
   ["Façade couverte d'affiches, décor brut et hip-hop : ici, tous les cocktails sont faits avec des spiritueux français, du cognac au calvados. Une adresse sans chichis.",
    "A poster-covered front, raw decor and hip-hop: every cocktail here is made with French spirits, from cognac to calvados. A no-fuss address.",
    "واجهة مغطّاة بالملصقات وديكور خام وموسيقى هيب هوب: كل الكوكتيلات هنا مصنوعة من مشروبات فرنسية، من الكونياك إلى الكالفادوس. عنوان بلا تكلّف."],
   [["100 % français", "Ambiance hip-hop"], ["100% French spirits", "Hip-hop vibe"], ["فرنسي 100%", "أجواء هيب هوب"]], 2,
   [:unsplash, "1514933651103-005eec06c04b", ["Comptoir de bar avec bouteilles", "Bar counter lined with bottles", "كاونتر بار مع زجاجات"]]],

  ["danico", BAR, "Danico", arr(2), PALAIS_ROYAL, "6 rue Vivienne, 75002 (galerie Vivienne)",
   ["Métro 3 Bourse", "Metro 3 Bourse", "المترو 3 محطة بورس"],
   ["Au fond du restaurant Daroco, dans la galerie Vivienne : un bar élégant aux cocktails inventifs, souvent cité parmi les meilleurs de Paris.",
    "At the back of the Daroco restaurant in the Galerie Vivienne: an elegant bar with inventive cocktails, often named among the best in Paris.",
    "في عمق مطعم داروكو داخل رواق فيفيان: بار أنيق بكوكتيلات مبتكرة، يُذكر كثيراً بين أفضل بارات باريس."],
   [["Galerie Vivienne", "Cocktails inventifs"], ["Galerie Vivienne", "Inventive cocktails"], ["رواق فيفيان", "كوكتيلات مبتكرة"]], 2,
   [:commons, "6/6a/Galerie_Vivienne%2C_12_March_2015.jpg", "Benh Lieu Song", "CC BY-SA 2.0",
    ["La galerie Vivienne", "The Galerie Vivienne", "رواق فيفيان"]]],

  ["bar-hemingway", PALACE, "Bar Hemingway (Ritz Paris)", arr(1), OPERA, "Hôtel Ritz, 15 place Vendôme, 75001",
   ["Métro 3, 7 et 8 Opéra · Métro 1 Tuileries", "Metro 3, 7 and 8 Opéra · Metro 1 Tuileries", "المترو 3 و7 و8 محطة الأوبرا · المترو 1 التويلري"],
   ["Le petit bar boisé du Ritz, dédié à l'écrivain : une vingtaine de places et des cocktails classiques préparés devant vous. Le luxe à l'ancienne ; réservez et soignez votre tenue.",
    "The Ritz's small wood-panelled bar, named after the writer: about twenty seats and classic cocktails made in front of you. Old-world luxury; book ahead and dress smartly.",
    "البار الخشبي الصغير في فندق الريتز، المهدى إلى الكاتب: نحو عشرين مقعداً وكوكتيلات كلاسيكية تُحضَّر أمامك. فخامة على الطراز القديم؛ احجز وارتدِ ملابس أنيقة."],
   [["Palace", "Cocktails classiques"], ["Palace hotel", "Classic cocktails"], ["فندق فاخر", "كوكتيلات كلاسيكية"]], 3,
   [:commons, "d/d7/Place_Vend%C3%B4me_-_H%C3%B4tel_Ritz_%28Paris%29.jpg", "Gzen92", "CC BY-SA 4.0",
    ["L'hôtel Ritz, place Vendôme", "The Hôtel Ritz on Place Vendôme", "فندق الريتز في ساحة فاندوم"]]],

  ["harry-s-new-york-bar", BAR, "Harry's New York Bar", arr(2), OPERA, "5 rue Daunou, 75002",
   ["Métro 3, 7 et 8 Opéra", "Metro 3, 7 and 8 Opéra", "المترو 3 و7 و8 محطة الأوبرا"],
   ["Ouvert en 1911, ce bar à l'américaine revendique l'invention du Bloody Mary. Boiseries, fanions d'universités et piano-bar au sous-sol : une institution.",
    "Open since 1911, this American-style bar claims to have invented the Bloody Mary. Wood panelling, college pennants and a piano bar downstairs: an institution.",
    "افتُتح عام 1911، ويقول هذا البار الأمريكي الطابع إنه اخترع كوكتيل «بلودي ماري». خشب ورايات جامعات وبار بيانو في الطابق السفلي: مؤسّسة عريقة."],
   [["Depuis 1911", "Piano-bar"], ["Since 1911", "Piano bar"], ["منذ 1911", "بار بيانو"]], 2,
   [:commons, "0/07/HarrysNewYorkBar_Neon.JPG", "Drhaggis", "CC BY-SA 4.0",
    ["L'enseigne lumineuse du Harry's New York Bar", "The neon sign of Harry's New York Bar", "اللافتة المضيئة لبار هاريز نيويورك"]]],

  ["le-perchoir-menilmontant", ROOF, "Le Perchoir", arr(11), OBERKAMPF, "14 rue Crespin-du-Gast, 75011",
   ["Métro 2 Ménilmontant", "Metro 2 Ménilmontant", "المترو 2 محطة مينيلمونتان"],
   ["Le rooftop qui a lancé la mode des bars sur les toits à Paris : cocktails, DJ et vue sur la ville. Arrivez tôt pour profiter du coucher du soleil, l'attente peut être longue.",
    "The rooftop that started the fashion for roof bars in Paris: cocktails, DJs and city views. Arrive early for the sunset; the queue can be long.",
    "البار الذي أطلق موضة البارات على الأسطح في باريس: كوكتيلات ومنسّقو موسيقى وإطلالة على المدينة. احضر باكراً للاستمتاع بالغروب، فقد يطول الانتظار."],
   [["Vue sur Paris", "Coucher du soleil"], ["City views", "Sunset"], ["إطلالة على باريس", "الغروب"]], 1,
   [:unsplash, "1431274172761-fca41d930114", ["Les toits de Paris", "The rooftops of Paris", "أسطح باريس"]]],
]

T = {
  "" => { col: 0, photo: "Photo", go: "Itinéraire",
          price: { 1 => "Moins de 25 € / pers.", 2 => "25 à 60 € / pers.", 3 => "Plus de 60 € / pers." } },
  "en/" => { col: 1, photo: "Photo", go: "Directions",
          price: { 1 => "Under €25 / person", 2 => "€25 to €60 / person", 3 => "Over €60 / person" } },
  "ar/" => { col: 2, photo: "صورة", go: "الاتجاهات",
          price: { 1 => "أقل من 25 € / للشخص", 2 => "من 25 إلى 60 € / للشخص", 3 => "أكثر من 60 € / للشخص" } },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'

T.each do |dir, t|
  f = dir + "activites.html"
  s = File.read(f, encoding: "utf-8")
  c = t[:col]
  cards = VENUES.reject { |v| s.include?(%(data-place="#{v[0]}")) }.map do |slug, pill, name, ar, quartier, addr, metro, text, chips, budget, photo|
    if photo[0] == :commons
      _, path, author, license, caption = photo
      file = path.split("/").last
      img = "#{COMMONS}#{path}/960px-#{file}"
      credit = %(\n                <p class="bakery__credit">#{t[:photo]} : <a href="https://commons.wikimedia.org/wiki/File:#{file}" target="_blank" rel="noopener">#{author}, #{license}</a> · Wikimedia Commons</p>)
    else
      _, id, caption = photo
      img = UNSPLASH % id
      credit = ""
    end
    maps = "https://www.google.com/maps/search/?api=1&query=" + URI.encode_www_form_component("#{name.sub(/ \(.*\)/, "")}, #{addr.sub(/ \(.*\)/, "")}, France")
    <<~CARD.chomp
      <article class="place" data-place="#{slug}" data-cat="soiree" data-quartier="#{quartier[c]}" data-budget="#{budget}">
                <div class="place__media">
                  <img src="#{img}" alt="#{caption[c]}" loading="lazy">
                  <span class="pill pill--light">#{pill[c]}</span>
                </div>#{credit}
                <div class="place__body">
                  <span class="place__meta">#{ar[c]} · #{quartier[c]}</span>
                  <h3><bdi>#{name}</bdi></h3>
                  <p class="place__line">#{PIN}<bdi>#{addr}</bdi></p>
                  <p class="place__line">#{METRO}<bdi>#{metro[c]}</bdi></p>
                  <p>#{text[c]}</p>
                  <ul class="chips">#{chips[c].map { |x| "<li>#{x}</li>" }.join}</ul>
                  <div class="place__foot">
                    <div class="place__price"><strong>#{"€" * budget}</strong><span>#{t[:price][budget]}</span></div>
                    <a href="#{maps}" class="btn btn--dark btn--sm" target="_blank" rel="noopener">#{t[:go]}</a>
                  </div>
                </div>
              </article>
    CARD
  end

  unless cards.empty?
    # Après la dernière carte « Soirées » existante (bars à cocktails cachés)
    start = s.index('data-key="bars-a-cocktails-caches"') or abort("#{f}: carte bars cachés introuvable")
    stop = s.index("</article>", start) + "</article>".length
    s.insert(stop, "\n\n          #{cards.join("\n\n          ")}")
  end
  File.write(f, s)
  puts "#{f}: #{cards.size} adresses de nuit ajoutées"
end
