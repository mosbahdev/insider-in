# Croisières sur la Seine : nouvelle catégorie « Croisières » de la page Activités (FR, EN, AR),
# avec onglet et option de recherche dédiés. Le rond « Croisières » de l'accueil pointe vers ce filtre.
# Compagnies : Bateaux Mouches, Bateaux Parisiens, Vedettes de Paris, Batobus, Paris Seine (dont le dîner Maxim's),
# Ducasse sur Seine, Le Diamant Bleu et Trattoria en Seine.
# Faits vérifiés le 8 décembre 2026 (Paris je t'aime, sites des compagnies et revendeurs) ; tarifs en fourchettes.
# Photos : Wikimedia Commons, sous licence libre, avec auteur et licence affichés sous chaque photo.
# Textes rédigés par insider in. Le script est idempotent.
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/croisieres.rb
# puis : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-accueil.rb (rond de l'accueil, recherche, cœurs)

COMMONS = "https://upload.wikimedia.org/wikipedia/commons/thumb/"

PROMENADE = ["Croisière commentée", "Sightseeing cruise", "رحلة مع تعليق"]
DINER = ["Dîner-croisière", "Dinner cruise", "عشاء على متن قارب"]
NAVETTE = ["Bateau-navette", "River shuttle", "قارب نقل"]
NOEL = ["Offres Noël et Nouvel An", "Christmas and New Year offers", "عروض الميلاد ورأس السنة"]

# [slug, pastille, nom, arr FR/EN/AR, quartier FR/EN/AR, embarquement FR/EN/AR, accès FR/EN/AR, texte FR/EN/AR,
#  puces FR/EN/AR, budget, prix FR/EN/AR, site officiel, [chemin Commons, auteur, licence, légende FR/EN/AR]]
CRUISES = [
  ["bateaux-mouches", PROMENADE, "Bateaux Mouches",
   ["8<sup>e</sup> arr.", "8th arr.", "الدائرة 8"], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"],
   ["Port de la Conférence, pont de l'Alma, 75008", "Port de la Conférence, Pont de l'Alma, 75008", "ميناء لا كونفيرانس، جسر ألما، 75008"],
   ["Métro 9 Alma – Marceau", "Metro 9 Alma – Marceau", "المترو 9 محطة ألما – مارسو"],
   ["La compagnie qui a donné son nom aux bateaux-mouches, sur la Seine depuis 1949. Une boucle commentée d'environ 1 h 10 devant la tour Eiffel, le Louvre et Notre-Dame, et des déjeuners et dîners à bord.",
    "The company that gave its name to Paris sightseeing boats, on the Seine since 1949. A commented loop of about 1 h 10 past the Eiffel Tower, the Louvre and Notre-Dame, plus lunches and dinners on board.",
    "الشركة التي أعطت اسمها لقوارب النزهة في باريس، على نهر السين منذ 1949. جولة مع تعليق لنحو ساعة وعشر دقائق أمام برج إيفل واللوفر ونوتردام، مع غداء وعشاء على متن القارب."],
   [["Depuis 1949", "1 h 10"], ["Since 1949", "1 h 10"], ["منذ 1949", "ساعة و10 دقائق"]],
   1, ["Moins de 25 € la balade", "Under €25 for the cruise", "أقل من 25 € للجولة"], "https://www.bateaux-mouches.fr/",
   ["e/e5/Bateaux_Mouches_Paris_2011.jpg", "Daniel Stockman", "CC BY-SA 2.0",
    ["Un bateau-mouche sur la Seine", "A Bateaux Mouches boat on the Seine", "قارب من باتو موش على نهر السين"]], true],

  ["bateaux-parisiens", PROMENADE, "Bateaux Parisiens",
   ["7<sup>e</sup> arr.", "7th arr.", "الدائرة 7"], ["Tour Eiffel", "Eiffel Tower", "برج إيفل"],
   ["Port de la Bourdonnais, au pied de la tour Eiffel, 75007", "Port de la Bourdonnais, at the foot of the Eiffel Tower, 75007", "ميناء لا بوردونيه، عند سفح برج إيفل، 75007"],
   ["RER C Champ de Mars – Tour Eiffel · Métro 6 Bir-Hakeim", "RER C Champ de Mars – Tour Eiffel · Metro 6 Bir-Hakeim", "القطار RER C محطة شان دو مارس – برج إيفل · المترو 6 بير حكيم"],
   ["On embarque au pied de la tour Eiffel pour une croisière commentée d'environ une heure. Le soir, les dîners-croisières avec vue sur les monuments illuminés sont un classique des grandes occasions.",
    "Board at the foot of the Eiffel Tower for a commented cruise of about an hour. In the evening, dinner cruises past the illuminated monuments are a classic for special occasions.",
    "تصعد إلى القارب عند سفح برج إيفل في جولة مع تعليق لنحو ساعة. وفي المساء، يُعدّ العشاء على متن القارب أمام المعالم المضاءة من كلاسيكيات المناسبات الخاصة."],
   [["Départ tour Eiffel", "Dîners-croisières"], ["Eiffel Tower departure", "Dinner cruises"], ["الانطلاق من برج إيفل", "عشاء على القارب"]],
   1, ["Moins de 25 € la balade", "Under €25 for the cruise", "أقل من 25 € للجولة"], "https://www.bateauxparisiens.com/",
   ["7/70/Paris_75007_Port_de_La_Bourdonnais_Bateaux_Parisiens_20161101_%2802%29.jpg", "Guilhem Vellut", "CC BY 2.0",
    ["Les Bateaux Parisiens au port de la Bourdonnais", "Bateaux Parisiens at Port de la Bourdonnais", "قوارب باتو باريزيان في ميناء لا بوردونيه"]], true],

  ["vedettes-de-paris", PROMENADE, "Vedettes de Paris",
   ["7<sup>e</sup> arr.", "7th arr.", "الدائرة 7"], ["Tour Eiffel", "Eiffel Tower", "برج إيفل"],
   ["Port de Suffren, au pied de la tour Eiffel, 75007", "Port de Suffren, at the foot of the Eiffel Tower, 75007", "ميناء سوفرن، عند سفح برج إيفل، 75007"],
   ["Métro 6 Bir-Hakeim", "Metro 6 Bir-Hakeim", "المترو 6 بير حكيم"],
   ["Des bateaux plus petits et plus intimes, au départ du port de Suffren. Croisière commentée d'une heure, et des formules avec une coupe de champagne ou un goûter à bord.",
    "Smaller, more intimate boats leaving from Port de Suffren. A one-hour commented cruise, with options including a glass of champagne or an afternoon snack on board.",
    "قوارب أصغر وأكثر حميمية تنطلق من ميناء سوفرن. جولة مع تعليق لمدة ساعة، مع عروض تشمل كأس شمبانيا أو وجبة خفيفة على متن القارب."],
   [["Petits bateaux", "1 h"], ["Smaller boats", "1 h"], ["قوارب صغيرة", "ساعة واحدة"]],
   1, ["Moins de 25 € la balade", "Under €25 for the cruise", "أقل من 25 € للجولة"], "https://www.vedettesdeparis.fr/",
   ["b/b8/Vedettes_de_Paris%2C_10_September_2016.jpg", "Guilhem Vellut", "CC BY 2.0",
    ["Un bateau des Vedettes de Paris sur la Seine", "A Vedettes de Paris boat on the Seine", "قارب من فيديت دو باري على نهر السين"]], false],

  ["batobus", NAVETTE, "Batobus",
   ["Tout Paris", "All of Paris", "كل باريس"], ["Bords de Seine", "Along the Seine", "ضفاف السين"],
   ["Escales tour Eiffel, musée d'Orsay, Saint-Germain-des-Prés, Notre-Dame, Jardin des Plantes, Hôtel de Ville, Louvre, Champs-Élysées",
    "Stops at the Eiffel Tower, Musée d'Orsay, Saint-Germain-des-Prés, Notre-Dame, Jardin des Plantes, Hôtel de Ville, Louvre, Champs-Élysées",
    "محطات عند برج إيفل ومتحف أورسيه وسان جيرمان دي بري ونوتردام وحديقة النباتات والبلدية واللوفر والشانزليزيه"],
   nil,
   ["La navette fluviale à arrêts libres : avec un pass d'un ou deux jours, on monte et on descend à chaque escale, au rythme des visites. Pratique pour relier les grands musées sans prendre le métro.",
    "The hop-on hop-off river shuttle: with a one- or two-day pass, get on and off at every stop at your own pace. Handy for linking the big museums without taking the metro.",
    "قارب نقل نهري بمحطات حرّة: بتذكرة ليوم أو يومين، تصعد وتنزل في كل محطة على راحتك. عملي للتنقّل بين المتاحف الكبرى دون ركوب المترو."],
   [["Pass 1 ou 2 jours", "Arrêts libres"], ["1- or 2-day pass", "Hop on, hop off"], ["تذكرة ليوم أو يومين", "محطات حرّة"]],
   1, ["Moins de 25 € le pass 1 jour", "Under €25 for a 1-day pass", "أقل من 25 € لتذكرة يوم"], "https://www.batobus.com/",
   ["d/d3/Batobus_on_the_Seine.jpg", "DiscoA340", "CC BY-SA 4.0",
    ["Un Batobus sur la Seine", "A Batobus on the Seine", "قارب باتوبوس على نهر السين"]], false],

  ["paris-seine-maxims", DINER, "Paris Seine · Maxim's",
   ["7<sup>e</sup> arr.", "7th arr.", "الدائرة 7"], ["Saint-Germain-des-Prés", "Saint-Germain-des-Prés", "سان جيرمان دي بري"],
   ["Port de Solférino, au pied du musée d'Orsay, 75007", "Port de Solférino, below the Musée d'Orsay, 75007", "ميناء سولفيرينو، أسفل متحف أورسيه، 75007"],
   ["RER C Musée d'Orsay · Métro 12 Solférino", "RER C Musée d'Orsay · Metro 12 Solférino", "القطار RER C محطة متحف أورسيه · المترو 12 سولفيرينو"],
   ["Des dîners-croisières en deux services chaque soir au départ du port de Solférino. La formule Maxim's, inspirée du célèbre restaurant de la rue Royale, sert un menu avec champagne au son d'un piano et d'une voix jazzy.",
    "Dinner cruises in two sittings every evening from Port de Solférino. The Maxim's option, inspired by the famous rue Royale restaurant, serves a menu with champagne to a piano and a jazzy singer.",
    "عشاء على متن قارب في دورتين كل مساء من ميناء سولفيرينو. عرض «ماكسيمز»، المستوحى من المطعم الشهير في شارع رويال، يقدّم قائمة مع الشمبانيا على أنغام البيانو وصوت مغنٍّ بأسلوب الجاز."],
   [["Maxim's", "Musique live"], ["Maxim's", "Live music"], ["ماكسيمز", "موسيقى حيّة"]],
   3, ["Plus de 60 € / pers.", "Over €60 / person", "أكثر من 60 € / للشخص"], "https://www.parisseine.com/",
   ["c/c2/View_of_the_Seine_River_from_a_boat_with_a_reflexion_of_the_Eiffel_Tower_at_night.jpg", "Corinne Potet", "CC BY 3.0",
    ["La Seine de nuit vue d'un bateau", "The Seine at night seen from a boat", "نهر السين ليلاً من على متن قارب"]], true],

  ["ducasse-sur-seine", DINER, "Ducasse sur Seine",
   ["16<sup>e</sup> arr.", "16th arr.", "الدائرة 16"], ["Trocadéro", "Trocadéro", "تروكاديرو"],
   ["Port Debilly, près du pont d'Iéna, 75116", "Port Debilly, near the Pont d'Iéna, 75116", "ميناء دوبيي، قرب جسر إيينا، 75116"],
   ["Métro 6 et 9 Trocadéro · Métro 6 Passy", "Metro 6 and 9 Trocadéro · Metro 6 Passy", "المترو 6 و9 محطة تروكاديرو · المترو 6 باسي"],
   ["Le bateau-restaurant d'Alain Ducasse, 100 % électrique, glisse en silence face à la tour Eiffel depuis 2018. Déjeuners et dîners gastronomiques préparés à bord : la croisière des grandes occasions.",
    "Alain Ducasse's fully electric restaurant boat has glided silently past the Eiffel Tower since 2018. Fine-dining lunches and dinners cooked on board: the cruise for special occasions.",
    "قارب-مطعم ألان دوكاس، الكهربائي بالكامل، يبحر بصمت أمام برج إيفل منذ 2018. غداء وعشاء فاخران يُحضَّران على متن القارب: رحلة المناسبات الكبرى."],
   [["Bateau électrique", "Gastronomique"], ["Electric boat", "Fine dining"], ["قارب كهربائي", "مطبخ فاخر"]],
   3, ["Plus de 60 € / pers.", "Over €60 / person", "أكثر من 60 € / للشخص"], "https://www.ducasse-seine.com/",
   ["0/0f/View_up_the_Seine_from_Pont_d%27I%C3%A9na%2C_Paris%2C_2016.jpg", "DimiTalen", "CC0",
    ["La Seine vue du pont d'Iéna, à côté du port Debilly", "The Seine from the Pont d'Iéna, next to Port Debilly", "نهر السين من جسر إيينا بجوار ميناء دوبيي"]], false],

  ["diamant-bleu-trattoria-en-seine", DINER, "Le Diamant Bleu · Trattoria en Seine",
   ["16<sup>e</sup> arr.", "16th arr.", "الدائرة 16"], ["Passy", "Passy", "باسي"],
   ["Port de Passy, 75016 (2 rue du Ranelagh ; vérifiez le quai sur votre billet)", "Port de Passy, 75016 (2 rue du Ranelagh; check the pier on your ticket)", "ميناء باسي، 75016 (2 شارع رانيلاغ؛ تحقّق من الرصيف على تذكرتك)"],
   ["RER C Avenue du Président Kennedy", "RER C Avenue du Président Kennedy", "القطار RER C محطة أفنيو دو بريزيدان كينيدي"],
   ["Deux ambiances au port de Passy : le Diamant Bleu, dîner-croisière gourmand avec musique et piste de danse, et Trattoria en Seine à bord du Théo, un menu italien (antipasti, pâtes, tiramisu) au déjeuner ou au dîner.",
    "Two moods at Port de Passy: the Diamant Bleu, a gourmet dinner cruise with music and a dance floor, and Trattoria en Seine aboard the Théo, an Italian menu (antipasti, pasta, tiramisu) for lunch or dinner.",
    "أجواء مختلفة في ميناء باسي: «لو ديامان بلو»، عشاء فاخر على القارب مع موسيقى وحلبة رقص، و«تراتوريا أون سين» على متن قارب «تيو» بقائمة إيطالية (مقبلات ومعكرونة وتيراميسو) للغداء أو العشاء."],
   [["Piste de danse", "Cuisine italienne"], ["Dance floor", "Italian cuisine"], ["حلبة رقص", "مطبخ إيطالي"]],
   3, ["Plus de 60 € / pers.", "Over €60 / person", "أكثر من 60 € / للشخص"], "https://parisjetaime.com/restaurant/le-diamant-bleu-la-croisiere-gourmande-p3433",
   ["9/90/Le_port_de_Passy_depuis_l%27%C3%AEle_aux_Cygnes_-_A40355.jpg", "Chevalier Georges", "CC BY-SA 4.0",
    ["Le port de Passy vu de l'île aux Cygnes", "Port de Passy seen from the Île aux Cygnes", "ميناء باسي من جزيرة البجع"]], true],
]

T = {
  "" => { col: 0, photo: "Photo", site: "Infos et réservation", tab: "Croisières", option: "Croisières" },
  "en/" => { col: 1, photo: "Photo", site: "Info and booking", tab: "Cruises", option: "Cruises" },
  "ar/" => { col: 2, photo: "صورة", site: "معلومات وحجز", tab: "رحلات نهرية", option: "رحلات نهرية" },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'
EVERYWHERE = ["Tout Paris", "All of Paris", "كل باريس"]

T.each do |dir, t|
  f = dir + "activites.html"
  s = File.read(f, encoding: "utf-8")
  c = t[:col]

  # Onglet et option de recherche, après « Soirées »
  unless s.include?('data-cat="croisiere" aria-pressed')
    s.sub!(%r{(<button class="tab" data-cat="soiree"[^\n]*</button>)}) { "#{$1}\n          <button class=\"tab\" data-cat=\"croisiere\" aria-pressed=\"false\">#{t[:tab]}</button>" } or abort("#{f}: onglet soirée introuvable")
    s.sub!(%r{(<option value="soiree">[^\n]*</option>)}) { "#{$1}\n            <option value=\"croisiere\">#{t[:option]}</option>" } or abort("#{f}: option soirée introuvable")
  end

  cards = CRUISES.reject { |x| s.include?(%(data-place="#{x[0]}")) }.map do |slug, pill, name, arr, quartier, addr, metro, text, chips, budget, price, site, photo, noel|
    path, author, license, caption = photo
    file = path.split("/").last
    q = arr[c] == EVERYWHERE[c] ? EVERYWHERE[c] : quartier[c]
    metro_line = metro ? %(\n                <p class="place__line">#{METRO}<bdi>#{metro[c]}</bdi></p>) : ""
    puces = chips[c] + (noel ? [NOEL[c]] : [])
    <<~CARD.chomp
      <article class="place" data-place="#{slug}" data-cat="croisiere" data-quartier="#{q}" data-budget="#{budget}">
                <div class="place__media">
                  <img src="#{COMMONS}#{path}/960px-#{file}" alt="#{caption[c]}" loading="lazy">
                  <span class="pill pill--light">#{pill[c]}</span>
                </div>
                <p class="bakery__credit">#{t[:photo]} : <a href="https://commons.wikimedia.org/wiki/File:#{file}" target="_blank" rel="noopener">#{author}, #{license}</a> · Wikimedia Commons</p>
                <div class="place__body">
                  <span class="place__meta">#{arr[c]} · #{quartier[c]}</span>
                  <h3><bdi>#{name}</bdi></h3>
                  <p class="place__line">#{PIN}<bdi>#{addr[c]}</bdi></p>#{metro_line}
                  <p>#{text[c]}</p>
                  <ul class="chips">#{puces.map { |x| "<li>#{x}</li>" }.join}</ul>
                  <div class="place__foot">
                    <div class="place__price"><strong>#{"€" * budget}</strong><span>#{price[c]}</span></div>
                    <a href="#{site}" class="btn btn--dark btn--sm" target="_blank" rel="noopener">#{t[:site]}</a>
                  </div>
                </div>
              </article>
    CARD
  end

  unless cards.empty?
    s.sub!(%r{(</article>)(\s*</div>\s*<div class="empty" id="empty")}) { "#{$1}\n\n          #{cards.join("\n\n          ")}#{$2}" } or abort("#{f}: fin de la grille introuvable")
  end
  File.write(f, s)
  puts "#{f}: #{cards.size} croisières ajoutées"
end
