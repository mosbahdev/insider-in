# Boulangeries célèbres de Paris, ajoutées comme cartes « Boulangeries » de la page Restaurants (FR, EN, AR) :
# onglet et option de recherche dédiés, filtres quartier et budget, lien depuis la spécialité « Croissant & pain au chocolat ».
# Faits vérifiés le 6 décembre 2026 (sites des maisons, Wikipédia, Ville de Paris, Paris je t'aime, Sortir à Paris, Gault&Millau).
# Photos des devantures : Wikimedia Commons, sous licence libre, avec auteur et licence affichés sous chaque photo.
# Maison Landemaine (26 rue des Martyrs) écartée : plusieurs sources indiquent que cette boutique a fermé.
# Textes rédigés par insider in.
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/boulangeries.rb

COMMONS = "https://upload.wikimedia.org/wikipedia/commons/thumb/"

# [slug, nom, type FR/EN/AR, arr FR/EN/AR, quartier FR/EN/AR, adresse FR/EN/AR, métro FR/EN/AR ou nil, texte FR/EN/AR, puces,
#  [repère, libellé FR/EN/AR], [chemin photo Commons, page Commons, auteur, licence, légende FR/EN/AR]]
BAKERIES = [
  ["maison-kayser-monge", "Maison Kayser", ["Boulangerie", "Bakery", "مخبز"],
   ["5ᵉ arr.", "5th arr.", "الدائرة 5"], ["Quartier latin", "Latin Quarter", "الحي اللاتيني"],
   ["8 rue Monge, 75005 (boutique historique)", "8 rue Monge, 75005 (original shop)", "8 rue Monge، 75005 (المتجر الأول)"],
   ["Métro 10 Maubert – Mutualité", "Metro 10 Maubert – Mutualité", "المترو 10 محطة موبير – ميتواليتيه"],
   ["Éric Kayser ouvre sa première boulangerie rue Monge le 13 septembre 1996 et remet à l'honneur le pain au levain liquide. La maison compte aujourd'hui des boutiques dans tout Paris et dans le monde ; ses croissants et sa baguette Monge sont des classiques.",
    "Éric Kayser opened his first bakery on rue Monge on 13 September 1996 and brought liquid sourdough back into fashion. The house now has shops all over Paris and around the world; its croissants and Monge baguette are classics.",
    "افتتح إريك كايزر أول مخبز له في شارع مونج في 13 سبتمبر 1996 وأعاد الاعتبار لخبز الخميرة الطبيعية السائلة. للدار اليوم متاجر في كل أنحاء باريس والعالم، وكرواسونها وباغيت «مونج» من الكلاسيكيات."],
   [["Pain au levain", "Croissant"], ["Sourdough", "Croissant"], ["خبز بالخميرة الطبيعية", "كرواسون"]],
   ["1996", ["Depuis", "Since", "منذ"]],
   ["7/78/Boulangerie_%C3%89ric_Kayser.jpg", "File:Boulangerie_%C3%89ric_Kayser.jpg", "Thomon", "CC BY-SA 4.0",
    ["Boutique Éric Kayser, place du Général-Patton", "Éric Kayser shop, place du Général-Patton", "متجر إريك كايزر، ساحة الجنرال باتون"]]],
  ["paul-boulangerie", "Paul", ["Chaîne de boulangeries", "Bakery chain", "سلسلة مخابز"],
   ["Tout Paris", "All of Paris", "كل باريس"], ["Gares et quartiers centraux", "Stations and central areas", "المحطات والأحياء المركزية"],
   ["Des dizaines de boutiques, dont les grandes gares", "Dozens of shops, including the main stations", "عشرات المتاجر، منها المحطات الكبرى"],
   nil,
   ["Une histoire de famille née en 1889 à Croix, près de Lille, et reprise par la famille Holder. Avec ses façades noires et dorées, Paul est l'une des boulangeries les plus faciles à trouver à Paris : pratique pour un croissant ou un sandwich sur le pouce.",
    "A family story that began in 1889 in Croix, near Lille, later run by the Holder family. With its black and gold shopfronts, Paul is one of the easiest bakeries to find in Paris: handy for a croissant or a quick sandwich.",
    "قصة عائلية بدأت عام 1889 في كروا قرب ليل، ثم تولّتها عائلة هولدر. بواجهاتها السوداء والذهبية، يُعدّ «بول» من أسهل المخابز التي تجدها في باريس: عملي لكرواسون أو شطيرة سريعة."],
   [["Partout", "Sur le pouce"], ["Everywhere", "On the go"], ["في كل مكان", "وجبة سريعة"]],
   ["1889", ["Depuis", "Since", "منذ"]],
   ["c/c1/Kiosque_Paul%2C_Jardin_du_Carrousel%2C_Paris_2009.jpg", "File:Kiosque_Paul,_Jardin_du_Carrousel,_Paris_2009.jpg", "Alex Proimos", "CC BY 2.0",
    ["Kiosque Paul au jardin du Carrousel (2009)", "Paul kiosk in the Jardin du Carrousel (2009)", "كشك «بول» في حديقة الكاروسيل (2009)"]]],
  ["brioche-doree", "Brioche Dorée", ["Boulangerie-café", "Bakery café", "مخبز ومقهى"],
   ["Tout Paris", "All of Paris", "كل باريس"], ["Gares et centres commerciaux", "Stations and shopping centres", "المحطات والمراكز التجارية"],
   ["Gares, centres commerciaux et Carrousel du Louvre", "Stations, shopping centres and the Carrousel du Louvre", "المحطات والمراكز التجارية وكاروسيل اللوفر"],
   nil,
   ["La chaîne de boulangeries-cafés fondée en 1976 à Brest par Louis Le Duff. On la croise surtout dans les gares et les centres commerciaux : viennoiseries, sandwichs et formules petit-déjeuner à prix doux, idéales avant un train.",
    "The bakery-café chain founded in 1976 in Brest by Louis Le Duff. You'll mostly find it in stations and shopping centres: pastries, sandwiches and good-value breakfast deals, perfect before a train.",
    "سلسلة المخابز والمقاهي التي أسّسها لويس لو دوف عام 1976 في بريست. تجدها خصوصًا في المحطات والمراكز التجارية: معجنات وشطائر وعروض فطور بأسعار معقولة، مثالية قبل ركوب القطار."],
   [["Petit-déjeuner", "Gares"], ["Breakfast", "Stations"], ["فطور", "محطات"]],
   ["1976", ["Depuis", "Since", "منذ"]],
   ["4/47/La_Brioche_Dor%C3%A9e%2C_144_Avenue_des_Champs-%C3%89lys%C3%A9es%2C_6_March_2015.jpg", "File:La_Brioche_Dor%C3%A9e,_144_Avenue_des_Champs-%C3%89lys%C3%A9es,_6_March_2015.jpg", "Ana Paula Hirama", "CC BY-SA 2.0",
    ["Terrasse Brioche Dorée sur les Champs-Élysées (2015)", "Brioche Dorée terrace on the Champs-Élysées (2015)", "شرفة «بريوش دوريه» في الشانزليزيه (2015)"]]],
  ["poilane-cherche-midi", "Poilâne", ["Boulangerie historique", "Historic bakery", "مخبز تاريخي"],
   ["6ᵉ arr.", "6th arr.", "الدائرة 6"], ["Saint-Germain-des-Prés", "Saint-Germain-des-Prés", "سان جيرمان دي بريه"],
   ["8 rue du Cherche-Midi, 75006", "8 rue du Cherche-Midi, 75006", "8 rue du Cherche-Midi، 75006"],
   ["Métro 10 et 12 Sèvres – Babylone", "Metro 10 and 12 Sèvres – Babylone", "المترو 10 و12 محطة سيفر – بابيلون"],
   ["Pierre Poilâne ouvre cette boulangerie en 1932. Sa miche au levain, cuite au feu de bois dans le four du sous-sol, est devenue célèbre dans le monde entier. La maison est aujourd'hui dirigée par sa petite-fille Apollonia.",
    "Pierre Poilâne opened this bakery in 1932. His sourdough miche, baked in the wood-fired oven in the basement, became famous worldwide. The house is now run by his granddaughter Apollonia.",
    "افتتح بيير بوالان هذا المخبز عام 1932. أصبح رغيفه الكبير بالخميرة الطبيعية، المخبوز في فرن الحطب في القبو، مشهورًا في العالم كله. تديره اليوم حفيدته أبولونيا."],
   [["Miche au levain", "Four à bois"], ["Sourdough miche", "Wood-fired oven"], ["رغيف بالخميرة الطبيعية", "فرن حطب"]],
   ["1932", ["Depuis", "Since", "منذ"]],
   ["f/f7/Paris_6e_Rue_du_Cherche-Midi_8_Poil%C3%A2ne_321.jpg", "File:Paris_6e_Rue_du_Cherche-Midi_8_Poil%C3%A2ne_321.jpg", "GFreihalter", "CC BY-SA 4.0",
    ["Devanture Poilâne, 8 rue du Cherche-Midi", "Poilâne shopfront, 8 rue du Cherche-Midi", "واجهة بوالان، 8 rue du Cherche-Midi"]]],
  ["stohrer-montorgueil", "Stohrer", ["Pâtisserie historique", "Historic pastry shop", "محل حلويات تاريخي"],
   ["2ᵉ arr.", "2nd arr.", "الدائرة 2"], ["Montorgueil", "Montorgueil", "مونتورغاي"],
   ["51 rue Montorgueil, 75002", "51 rue Montorgueil, 75002", "51 rue Montorgueil، 75002"],
   ["Métro 3 Sentier", "Metro 3 Sentier", "المترو 3 محطة سانتييه"],
   ["La plus ancienne pâtisserie de Paris, fondée en 1730 par Nicolas Stohrer, pâtissier de la cour de Louis XV. On y vient pour le baba au rhum, mais aussi pour ses viennoiseries et son décor d'époque dans la rue piétonne Montorgueil.",
    "The oldest pastry shop in Paris, founded in 1730 by Nicolas Stohrer, pastry chef to the court of Louis XV. People come for the rum baba, but also for the pastries and the period decor on pedestrian rue Montorgueil.",
    "أقدم محل حلويات في باريس، أسّسه نيكولا ستورر، حلواني بلاط لويس الخامس عشر، عام 1730. يأتيه الناس من أجل البابا بالروم، وأيضًا من أجل المعجنات وديكوره التاريخي في شارع مونتورغاي المخصّص للمشاة."],
   [["Baba au rhum", "Rue piétonne"], ["Rum baba", "Pedestrian street"], ["بابا بالروم", "شارع للمشاة"]],
   ["1730", ["Depuis", "Since", "منذ"]],
   ["9/9c/Patisserie_Stohrer_%28Paris%29.jpg", "File:Patisserie_Stohrer_(Paris).jpg", "Tangopaso", "domaine public",
    ["Devanture Stohrer, 51 rue Montorgueil", "Stohrer shopfront, 51 rue Montorgueil", "واجهة ستورر، 51 rue Montorgueil"]]],
  ["du-pain-et-des-idees", "Du Pain et des Idées", ["Boulangerie", "Bakery", "مخبز"],
   ["10ᵉ arr.", "10th arr.", "الدائرة 10"], ["Canal Saint-Martin", "Canal Saint-Martin", "قناة سان مارتان"],
   ["34 rue Yves Toudic, 75010", "34 rue Yves Toudic, 75010", "34 rue Yves Toudic، 75010"],
   ["Métro 5 Jacques Bonsergent", "Metro 5 Jacques Bonsergent", "المترو 5 محطة جاك بونسيرجان"],
   ["Ouverte en 2002 par Christophe Vasseur dans une ancienne boulangerie au décor de 1875. Ses escargots (pistache-chocolat notamment) et son « pain des amis » sont réputés. Attention : fermée le week-end.",
    "Opened in 2002 by Christophe Vasseur in an old bakery with 1875 decor. Its escargots (especially pistachio-chocolate) and its 'pain des amis' loaf are famous. Note: closed at weekends.",
    "افتتحه كريستوف فاسور عام 2002 في مخبز قديم بديكور يعود إلى 1875. حلوى «الإسكارغو» (خصوصًا بالفستق والشوكولاتة) وخبز «بان دي زامي» مشهوران. تنبيه: مغلق في عطلة نهاية الأسبوع."],
   [["Escargot pistache", "Fermé le week-end"], ["Pistachio escargot", "Closed weekends"], ["إسكارغو بالفستق", "مغلق نهاية الأسبوع"]],
   ["2002", ["Depuis", "Since", "منذ"]],
   ["9/9b/Du_Pain_et_des_Id%C3%A9es%2C_34_rue_Yves_Toudic%2C_75010_Paris%2C_September_2017.jpg", "File:Du_Pain_et_des_Id%C3%A9es,_34_rue_Yves_Toudic,_75010_Paris,_September_2017.jpg", "bslax28", "CC BY 2.0",
    ["Devanture Du Pain et des Idées (2017)", "Du Pain et des Idées shopfront (2017)", "واجهة «دو بان إي دي زيديه» (2017)"]]],
  ["utopie-boulangerie", "Utopie", ["Boulangerie", "Bakery", "مخبز"],
   ["11ᵉ arr.", "11th arr.", "الدائرة 11"], ["Oberkampf", "Oberkampf", "أوبركامف"],
   ["20 rue Jean-Pierre-Timbaud, 75011", "20 rue Jean-Pierre-Timbaud, 75011", "20 rue Jean-Pierre-Timbaud، 75011"],
   ["Métro 3 Parmentier", "Metro 3 Parmentier", "المترو 3 محطة بارمنتييه"],
   ["Son boulanger Xavier Netry a remporté le Grand prix de la meilleure baguette de Paris en 2024. Une boulangerie de quartier créative, aussi connue pour ses viennoiseries et ses pâtisseries originales.",
    "Its baker Xavier Netry won the Grand Prix for the best baguette in Paris in 2024. A creative neighbourhood bakery, also known for its pastries and original cakes.",
    "فاز خبّازها كزافييه نيتري بالجائزة الكبرى لأفضل باغيت في باريس عام 2024. مخبز حيّ مبدع، معروف أيضًا بمعجناته وحلوياته المبتكرة."],
   [["Meilleure baguette 2024", "Viennoiseries"], ["Best baguette 2024", "Pastries"], ["أفضل باغيت 2024", "معجنات"]],
   ["2024", ["Meilleure baguette de Paris", "Best baguette in Paris", "أفضل باغيت في باريس"]],
   ["c/c6/Paris_Boulangerie_Xavier_Netry_-_Utopie_2024-8003.jpg", "File:Paris_Boulangerie_Xavier_Netry_-_Utopie_2024-8003.jpg", "GodeNehler", "CC BY-SA 4.0",
    ["Devanture Utopie, rue Jean-Pierre-Timbaud", "Utopie shopfront, rue Jean-Pierre-Timbaud", "واجهة «أوتوبي»، rue Jean-Pierre-Timbaud"]]],
  ["grenier-a-pain-abbesses", "Le Grenier à Pain", ["Boulangerie", "Bakery", "مخبز"],
   ["18ᵉ arr.", "18th arr.", "الدائرة 18"], ["Montmartre", "Montmartre", "مونمارتر"],
   ["38 rue des Abbesses, 75018", "38 rue des Abbesses, 75018", "38 rue des Abbesses، 75018"],
   ["Métro 12 Abbesses", "Metro 12 Abbesses", "المترو 12 محطة أبيس"],
   ["Au pied de la butte Montmartre, la boulangerie de Djibril Bodian, deux fois lauréat du Grand prix de la meilleure baguette de Paris (2010 et 2015). Parfait pour un croissant avant de monter au Sacré-Cœur.",
    "At the foot of Montmartre, the bakery of Djibril Bodian, twice winner of the Grand Prix for the best baguette in Paris (2010 and 2015). Perfect for a croissant before climbing up to Sacré-Cœur.",
    "عند سفح مونمارتر، مخبز جبريل بوديان، الفائز مرتين بالجائزة الكبرى لأفضل باغيت في باريس (2010 و2015). مثالي لكرواسون قبل الصعود إلى كنيسة القلب المقدس."],
   [["Meilleure baguette 2010 et 2015", "Montmartre"], ["Best baguette 2010 & 2015", "Montmartre"], ["أفضل باغيت 2010 و2015", "مونمارتر"]],
   ["2010 · 2015", ["Meilleure baguette de Paris", "Best baguette in Paris", "أفضل باغيت في باريس"]],
   ["2/26/Paris_Boulangerie_Le_Grenier_%C3%A0_pain_-_Djibril_Bodian_-_2015_-_2010-8038.jpg", "File:Paris_Boulangerie_Le_Grenier_%C3%A0_pain_-_Djibril_Bodian_-_2015_-_2010-8038.jpg", "GodeNehler", "CC BY-SA 4.0",
    ["Devanture Le Grenier à Pain, rue des Abbesses", "Le Grenier à Pain shopfront, rue des Abbesses", "واجهة «لو غرونييه آ بان»، rue des Abbesses"]]],
]

T = {
  "" => { col: 0, ask: "Me conseiller", photo: "Photo", license_pd: "domaine public", everywhere: "Tout Paris",
          tab: "Boulangeries", option: "Boulangerie", link: "Voir les boulangeries", since: "Depuis",
          price: "Moins de 25 € / pers." },
  "en/" => { col: 1, ask: "Advise me", photo: "Photo", license_pd: "public domain", everywhere: "All of Paris",
          tab: "Bakeries", option: "Bakery", link: "See the bakeries", since: "Since",
          price: "Under €25 / person" },
  "ar/" => { col: 2, ask: "انصحني", photo: "صورة", license_pd: "ملكية عامة", everywhere: "كل باريس",
          tab: "مخابز", option: "مخبز", link: "شاهد المخابز", since: "منذ",
          price: "أقل من 25 € / للشخص" },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'
ARROW = '<svg class="flip" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg>'

T.each do |dir, t|
  f = dir + "restaurants.html"
  s = File.read(f, encoding: "utf-8")
  if s.include?('data-cat="boulangerie"')
    puts "#{f}: déjà fait"
    next
  end
  c = t[:col]
  cards = BAKERIES.map do |slug, name, type, arr, quartier, addr, metro, text, chips, since, photo|
    path, page, author, license, caption = photo
    lic = license == "domaine public" ? t[:license_pd] : license
    # Chaînes : visibles quel que soit le quartier choisi
    q = arr[c] == t[:everywhere] ? t[:everywhere] : quartier[c]
    metro_line = metro ? %(\n                <p class="place__line">#{METRO}<bdi>#{metro[c]}</bdi></p>) : ""
    # Année de fondation en première puce (les boulangeries primées ont déjà leur prix dans les puces)
    puces = since[1][0] == "Depuis" ? ["#{t[:since]} #{since[0]}"] + chips[c] : chips[c]
    <<~CARD.chomp
      <article class="place" data-place="#{slug}" data-cat="boulangerie" data-quartier="#{q}" data-budget="1">
                <div class="place__media">
                  <img src="#{COMMONS}#{path}/960px-#{path.split("/").last}" alt="#{caption[c]}" loading="lazy">
                  <span class="pill pill--light">#{type[c]}</span>
                </div>
                <p class="bakery__credit">#{t[:photo]} : <a href="https://commons.wikimedia.org/wiki/#{page}" target="_blank" rel="noopener">#{author}, #{lic}</a> · Wikimedia Commons</p>
                <div class="place__body">
                  <span class="place__meta">#{arr[c]} · #{quartier[c]}</span>
                  <h3><bdi>#{name}</bdi></h3>
                  <p class="place__line">#{PIN}<bdi>#{addr[c]}</bdi></p>#{metro_line}
                  <p>#{text[c]}</p>
                  <ul class="chips">#{puces.map { |x| "<li>#{x}</li>" }.join}</ul>
                  <div class="place__foot">
                    <div class="place__price"><strong>€</strong><span>#{t[:price]}</span></div>
                    <a href="index.html#contact" class="btn btn--dark btn--sm">#{t[:ask]}</a>
                  </div>
                </div>
              </article>
    CARD
  end

  # Cartes ajoutées à la fin de la grille des adresses, avant le message « aucun résultat »
  ok = s.sub!(%r{(</article>)(\s*</div>\s*<div class="empty" id="empty")}) { "#{$1}\n\n          #{cards.join("\n\n          ")}#{$2}" }
  abort("#{f}: fin de la grille introuvable") unless ok

  # Onglet et option de recherche, après « Cafés & brunch »
  ok = s.sub!(%r{(<button class="tab" data-cat="cafe"[^\n]*</button>)}) { "#{$1}\n          <button class=\"tab\" data-cat=\"boulangerie\" aria-pressed=\"false\">#{t[:tab]}</button>" }
  abort("#{f}: onglet café introuvable") unless ok
  ok = s.sub!(%r{(<option value="cafe">[^\n]*</option>)}) { "#{$1}\n            <option value=\"boulangerie\">#{t[:option]}</option>" }
  abort("#{f}: option café introuvable") unless ok

  # Lien depuis la carte « Croissant & pain au chocolat » : filtre sur les boulangeries
  start = s.index('id="specialites"') or abort("#{f}: section spécialités introuvable")
  card_end = s.index("</article>", start)
  chips_at = s.rindex('<ul class="chips">', card_end)
  s.insert(chips_at, %(<a href="#restaurants" data-filter-link="boulangerie" class="hero__link area__link">#{t[:link]} #{ARROW}</a>\n            ))

  File.write(f, s)
  puts "#{f}: #{BAKERIES.size} boulangeries ajoutées à la grille"
end
