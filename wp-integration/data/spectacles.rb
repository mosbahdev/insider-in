# Shows et dîners-spectacles : nouvelle catégorie « Shows » de la page Activités (FR, EN, AR),
# avec onglet et option de recherche dédiés. Le rond « Shows » de l'accueil pointe vers ce filtre.
# Lieux : Moulin Rouge, Crazy Horse, Paradis Latin, Madame Brasserie (tour Eiffel), Bus Toqué.
# Faits vérifiés le 8 décembre 2026 (Paris je t'aime, tour Eiffel, Sortir à Paris, Agenda culturel) ; tarifs en fourchettes.
# Photos : Wikimedia Commons, sous licence libre, avec auteur et licence affichés sous chaque photo.
# Textes rédigés par insider in. Le script est idempotent.
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/spectacles.rb
# puis : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-accueil.rb

COMMONS = "https://upload.wikimedia.org/wikipedia/commons/thumb/"

CABARET = ["Cabaret", "Cabaret", "كاباريه"]
INSOLITE = ["Restaurant insolite", "Unusual restaurant", "مطعم غير مألوف"]
NOEL = ["Offres Noël et Nouvel An", "Christmas and New Year offers", "عروض الميلاد ورأس السنة"]

# [slug, pastille, nom, arr FR/EN/AR, quartier FR/EN/AR, adresse FR/EN/AR, accès FR/EN/AR, texte FR/EN/AR,
#  puces FR/EN/AR, budget, lien, [chemin Commons, auteur, licence, légende FR/EN/AR]]
SHOWS = [
  ["moulin-rouge", CABARET, "Moulin Rouge",
   ["18<sup>e</sup> arr.", "18th arr.", "الدائرة 18"], ["Pigalle", "Pigalle", "بيغال"],
   ["82 boulevard de Clichy, 75018", "82 boulevard de Clichy, 75018", "82 جادة كليشي، 75018"],
   ["Métro 2 Blanche", "Metro 2 Blanche", "المترو 2 محطة بلانش"],
   ["Le cabaret le plus célèbre du monde, né en 1889 sous son moulin rouge, berceau du French cancan. Plumes, strass et grands tableaux : en revue seule avec champagne ou en dîner-spectacle.",
    "The world's most famous cabaret, born in 1889 beneath its red windmill, home of the French cancan. Feathers, rhinestones and grand tableaux: show with champagne or dinner and show.",
    "أشهر كاباريه في العالم، وُلد عام 1889 تحت طاحونته الحمراء، وهو مهد رقصة الكانكان الفرنسية. ريش وبريق ولوحات كبرى: عرض مع الشمبانيا أو عشاء مع العرض."],
   [["Depuis 1889", "French cancan"], ["Since 1889", "French cancan"], ["منذ 1889", "الكانكان الفرنسي"]],
   3, "https://www.moulinrouge.fr/",
   ["7/78/Moulin_Rouge%2C_Paris_April_2011.jpg", "Christine Zenino", "CC BY 2.0",
    ["Le Moulin Rouge illuminé, boulevard de Clichy", "The Moulin Rouge lit up on boulevard de Clichy", "الطاحونة الحمراء مضاءة في جادة كليشي"]], false],

  ["crazy-horse", CABARET, "Crazy Horse",
   ["8<sup>e</sup> arr.", "8th arr.", "الدائرة 8"], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"],
   ["12 avenue George-V, 75008", "12 avenue George-V, 75008", "12 جادة جورج الخامس، 75008"],
   ["Métro 9 Alma – Marceau · Métro 1 George V", "Metro 9 Alma – Marceau · Metro 1 George V", "المترو 9 ألما – مارسو · المترو 1 جورج الخامس"],
   ["Fondé en 1951, le cabaret chic de l'avenue George-V a fait de l'art du nu un spectacle de lumière : danseuses, jeux de projections et mises en scène très graphiques. Une soirée pour adultes, élégante et audacieuse.",
    "Founded in 1951, the chic cabaret on avenue George-V turned the art of the nude into a show of light: dancers, projections and very graphic staging. An elegant, daring night out for adults.",
    "تأسّس عام 1951، وحوّل هذا الكاباريه الأنيق في جادة جورج الخامس فنّ الجسد إلى عرض من الضوء: راقصات وإسقاطات ضوئية وإخراج فنّي جريء. سهرة أنيقة للبالغين."],
   [["Depuis 1951", "Adultes"], ["Since 1951", "Adults only"], ["منذ 1951", "للبالغين"]],
   3, "https://www.lecrazyhorseparis.com/",
   ["8/86/12_avenue_George-V%2C_Paris_8e.jpg", "Polymagou", "CC BY-SA 4.0",
    ["Le 12 avenue George-V, adresse du Crazy Horse", "12 avenue George-V, home of the Crazy Horse", "12 جادة جورج الخامس، عنوان كريزي هورس"]], false],

  ["paradis-latin", CABARET, "Paradis Latin",
   ["5<sup>e</sup> arr.", "5th arr.", "الدائرة 5"], ["Quartier latin", "Latin Quarter", "الحي اللاتيني"],
   ["28 rue du Cardinal-Lemoine, 75005", "28 rue du Cardinal-Lemoine, 75005", "28 شارع الكاردينال لوموان، 75005"],
   ["Métro 10 Cardinal Lemoine", "Metro 10 Cardinal Lemoine", "المترو 10 محطة كاردينال لوموان"],
   ["Le plus ancien cabaret de Paris, au cœur du Quartier latin. Sa revue « L'Oiseau Paradis », signée Kamel Ouali, mêle danse, chant et acrobaties ; « Mon Premier Cabaret » est pensé pour les enfants.",
    "The oldest cabaret in Paris, in the heart of the Latin Quarter. Its revue L'Oiseau Paradis, by Kamel Ouali, blends dance, song and acrobatics; Mon Premier Cabaret is made for children.",
    "أقدم كاباريه في باريس، في قلب الحي اللاتيني. عرضه «لوازو بارادي» من إخراج كمال والي يمزج الرقص والغناء والألعاب البهلوانية، و«كاباريهي الأول» مخصّص للأطفال."],
   [["Revue de Kamel Ouali", "Version enfants"], ["Revue by Kamel Ouali", "Children's version"], ["عرض كمال والي", "نسخة للأطفال"]],
   3, "https://www.paradislatin.com/",
   ["a/ac/Paradis_Latin%2C_Paris_23_September_2016.jpg", "Guilhem Vellut", "CC BY 2.0",
    ["La façade du Paradis Latin", "The front of the Paradis Latin", "واجهة بارادي لاتان"]], true],

  ["madame-brasserie", INSOLITE, "Madame Brasserie",
   ["7<sup>e</sup> arr.", "7th arr.", "الدائرة 7"], ["Tour Eiffel", "Eiffel Tower", "برج إيفل"],
   ["Tour Eiffel, 1er étage, avenue Gustave-Eiffel, 75007", "Eiffel Tower, 1st floor, avenue Gustave-Eiffel, 75007", "برج إيفل، الطابق الأول، جادة غوستاف إيفل، 75007"],
   ["Métro 6 Bir-Hakeim · RER C Champ de Mars – Tour Eiffel", "Metro 6 Bir-Hakeim · RER C Champ de Mars – Tour Eiffel", "المترو 6 بير حكيم · القطار RER C شان دو مارس – برج إيفل"],
   ["La brasserie du premier étage de la tour Eiffel, ouverte en 2022 avec le chef étoilé Thierry Marx : cuisine de saison et vue sur la Seine. La réservation donne accès au premier étage.",
    "The brasserie on the Eiffel Tower's first floor, opened in 2022 with Michelin-starred chef Thierry Marx: seasonal cooking and views over the Seine. Your booking includes access to the first floor.",
    "مطعم الطابق الأول في برج إيفل، افتُتح عام 2022 مع الطاهي الحائز على نجمة ميشلان تييري ماركس: مطبخ موسمي وإطلالة على السين. الحجز يشمل الصعود إلى الطابق الأول."],
   [["Thierry Marx", "Dans la tour Eiffel"], ["Thierry Marx", "Inside the Eiffel Tower"], ["تييري ماركس", "داخل برج إيفل"]],
   3, "https://parisjetaime.com/restaurant/madame-brasserie-p3334",
   ["a/a9/58_Tour_Eiffel_restaurant%2C_Paris_April_2011.jpg", "Cristian Bortes", "CC BY 2.0",
    ["Le restaurant du premier étage de la tour Eiffel (2011)", "The restaurant on the Eiffel Tower's first floor (2011)", "مطعم الطابق الأول في برج إيفل (2011)"]], false],

  ["bus-toque", INSOLITE, "Bus Toqué",
   ["8<sup>e</sup> arr.", "8th arr.", "الدائرة 8"], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"],
   ["Départ avenue des Champs-Élysées, 75008 (adresse exacte sur la réservation)", "Departs from avenue des Champs-Élysées, 75008 (exact address on booking)", "الانطلاق من جادة الشانزليزيه، 75008 (العنوان الدقيق في الحجز)"],
   ["Métro 1, 2 et 6 · RER A Charles de Gaulle – Étoile", "Metro 1, 2 and 6 · RER A Charles de Gaulle – Étoile", "المترو 1 و2 و6 · القطار RER A محطة شارل ديغول – إتوال"],
   ["Un restaurant dans un bus à impériale qui fait le tour des monuments pendant le déjeuner ou le dîner. Deux bus, deux ambiances : « Champs-Élysées », haussmannien, et « Saint-Germain 1920 », Art déco.",
    "A restaurant in a double-decker bus that tours the monuments during lunch or dinner. Two buses, two moods: the Haussmann-style Champs-Élysées and the Art Deco Saint-Germain 1920.",
    "مطعم داخل حافلة بطابقين تجول بين المعالم أثناء الغداء أو العشاء. حافلتان وأجواء مختلفة: «الشانزليزيه» بطابع هوسماني، و«سان جيرمان 1920» بطابع آرت ديكو."],
   [["Champs-Élysées", "Saint-Germain 1920"], ["Champs-Élysées", "Saint-Germain 1920"], ["الشانزليزيه", "سان جيرمان 1920"]],
   3, "https://parisjetaime.com/restaurant/bus-toque-p3431",
   ["c/c4/Arc_Triomphe.jpg", "Benh Lieu Song", "CC BY-SA 3.0",
    ["L'Arc de Triomphe, sur le parcours du Bus Toqué", "The Arc de Triomphe, on the Bus Toqué route", "قوس النصر على مسار باص توكيه"]], false],
]

T = {
  "" => { col: 0, photo: "Photo", site: "Infos et réservation", tab: "Shows", price: "Plus de 60 € / pers." },
  "en/" => { col: 1, photo: "Photo", site: "Info and booking", tab: "Shows", price: "Over €60 / person" },
  "ar/" => { col: 2, photo: "صورة", site: "معلومات وحجز", tab: "عروض", price: "أكثر من 60 € / للشخص" },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'

T.each do |dir, t|
  f = dir + "activites.html"
  s = File.read(f, encoding: "utf-8")
  c = t[:col]

  # Onglet et option de recherche, après « Croisières »
  unless s.include?('data-cat="spectacle" aria-pressed')
    s.sub!(%r{(<button class="tab" data-cat="croisiere"[^\n]*</button>)}) { "#{$1}\n          <button class=\"tab\" data-cat=\"spectacle\" aria-pressed=\"false\">#{t[:tab]}</button>" } or abort("#{f}: onglet croisières introuvable")
    s.sub!(%r{(<option value="croisiere">[^\n]*</option>)}) { "#{$1}\n            <option value=\"spectacle\">#{t[:tab]}</option>" } or abort("#{f}: option croisières introuvable")
  end

  cards = SHOWS.reject { |x| s.include?(%(data-place="#{x[0]}")) }.map do |slug, pill, name, arr, quartier, addr, metro, text, chips, budget, site, photo, noel|
    path, author, license, caption = photo
    file = path.split("/").last
    puces = chips[c] + (noel ? [NOEL[c]] : [])
    <<~CARD.chomp
      <article class="place" data-place="#{slug}" data-cat="spectacle" data-quartier="#{quartier[c]}" data-budget="#{budget}">
                <div class="place__media">
                  <img src="#{COMMONS}#{path}/960px-#{file}" alt="#{caption[c]}" loading="lazy">
                  <span class="pill pill--light">#{pill[c]}</span>
                </div>
                <p class="bakery__credit">#{t[:photo]} : <a href="https://commons.wikimedia.org/wiki/File:#{file}" target="_blank" rel="noopener">#{author}, #{license}</a> · Wikimedia Commons</p>
                <div class="place__body">
                  <span class="place__meta">#{arr[c]} · #{quartier[c]}</span>
                  <h3><bdi>#{name}</bdi></h3>
                  <p class="place__line">#{PIN}<bdi>#{addr[c]}</bdi></p>
                  <p class="place__line">#{METRO}<bdi>#{metro[c]}</bdi></p>
                  <p>#{text[c]}</p>
                  <ul class="chips">#{puces.map { |x| "<li>#{x}</li>" }.join}</ul>
                  <div class="place__foot">
                    <div class="place__price"><strong>#{"€" * budget}</strong><span>#{t[:price]}</span></div>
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
  puts "#{f}: #{cards.size} shows ajoutés"
end
