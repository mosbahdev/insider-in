# Cafés célèbres et brunchs de Paris, ajoutés comme cartes « Cafés & brunch » à la page Restaurants (FR, EN, AR).
# Adresses vérifiées le 5 décembre 2026 (Paris ZigZag, Sortir à Paris, Paris je t'aime, France.fr, PagesJaunes, Yonder, Numéro).
# Moka : 11 rue du Colisée (une fiche ancienne cite la rue Pierre-Charron).
# Textes rédigés par insider in ; photos Unsplash d'ambiance (pas les établissements eux-mêmes).
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/cafes.rb

# [slug, nom, type FR/EN/AR, arr FR/EN/AR, quartier FR/EN/AR, adresse, métro FR/EN/AR, texte FR/EN/AR, puces, budget, photo, alt FR/EN/AR]
CAFES = [
  ["bacha-coffee-champs-elysees", "Bacha Coffee", ["Café marocain", "Moroccan coffee house", "مقهى مغربي"],
   ["8ᵉ arr.", "8th arr.", "الدائرة 8"], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"],
   "26 avenue des Champs-Élysées, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Le palais du café inspiré de Marrakech, ouvert sur les Champs-Élysées en 2025 : décor orange et doré, immense carte de cafés arabica et viennoiseries. Prévoir un peu d'attente.",
    "The Marrakech-inspired coffee palace that opened on the Champs-Élysées in 2025: orange and gold decor, a huge list of arabica coffees and pastries. Expect a short wait.",
    "قصر القهوة المستوحى من مراكش، افتُتح في الشانزليزيه عام 2025: ديكور برتقالي وذهبي وقائمة ضخمة من قهوة الأرابيكا والمعجنات. توقّع بعض الانتظار."],
   [["Décor marocain", "Cafés arabica", "Boutique"], ["Moroccan decor", "Arabica coffees", "Shop"], ["ديكور مغربي", "قهوة أرابيكا", "متجر"]],
   2, "1495474472287-4d71bcdd2085", ["Amis trinquant avec des cafés latte", "Friends clinking latte cups", "أصدقاء يرفعون فناجين اللاتيه"]],
  ["moka-brunch-colisee", "Moka Brunch & Coffee", ["Brunch", "Brunch", "برانش"],
   ["8ᵉ arr.", "8th arr.", "الدائرة 8"], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"],
   "11 rue du Colisée, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Un coffee shop brunch à deux pas des Champs-Élysées, ouvert dès le matin : œufs, pancakes, toasts et cafés de spécialité, tous les jours.",
    "A brunch coffee shop just off the Champs-Élysées, open from early morning: eggs, pancakes, toasts and specialty coffee, every day.",
    "مقهى برانش على بعد خطوات من الشانزليزيه، يفتح منذ الصباح الباكر: بيض وبان كيك وتوست وقهوة مختصة، كل يوم."],
   [["Brunch tous les jours", "Rue du Colisée"], ["Brunch every day", "Rue du Colisée"], ["برانش كل يوم", "شارع الكوليزيه"]],
   2, "1509042239860-f550ce710b93", ["Cafés latte sur une table en bois entourés de plantes", "Lattes on a wooden table surrounded by plants", "فناجين لاتيه على طاولة خشبية بين النباتات"]],
  ["laduree-champs-elysees", "Ladurée Champs-Élysées", ["Salon de thé", "Tea room", "صالون شاي"],
   ["8ᵉ arr.", "8th arr.", "الدائرة 8"], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه"],
   "75 avenue des Champs-Élysées, 75008",
   ["Métro 1 George V", "Metro 1 George V", "المترو 1 محطة جورج الخامس"],
   ["La maison des macarons sur la plus belle avenue du monde : salons de thé au décor raffiné, pâtisseries et brunch le week-end.",
    "The macaron house on the world's most beautiful avenue: elegant tea rooms, pastries and weekend brunch.",
    "دار الماكرون في أجمل جادة في العالم: صالونات شاي بديكور راقٍ وحلويات وبرانش في عطلة نهاية الأسبوع."],
   [["Macarons", "Brunch week-end"], ["Macarons", "Weekend brunch"], ["ماكرون", "برانش نهاية الأسبوع"]],
   3, "1555507036-ab1f4038808a", ["Croissants et viennoiseries dorés", "Golden croissants and pastries", "كرواسون ومعجنات ذهبية"]],
  ["cafe-de-flore", "Café de Flore", ["Café littéraire", "Literary café", "مقهى أدبي"],
   ["6ᵉ arr.", "6th arr.", "الدائرة 6"], ["Saint-Germain-des-Prés", "Saint-Germain-des-Prés", "سان جيرمان دي بريه"],
   "172 boulevard Saint-Germain, 75006",
   ["Métro 4 Saint-Germain-des-Prés", "Metro 4 Saint-Germain-des-Prés", "المترو 4 محطة سان جيرمان دي بريه"],
   ["Le café mythique de Saint-Germain, longtemps fréquenté par les écrivains et les intellectuels : banquettes rouges, terrasse et chocolat chaud.",
    "Saint-Germain's legendary café, long frequented by writers and thinkers: red banquettes, a terrace and hot chocolate.",
    "المقهى الأسطوري في سان جيرمان، الذي ارتاده الكتّاب والمثقفون طويلًا: مقاعد حمراء وشرفة وشوكولاتة ساخنة."],
   [["Mythique", "Terrasse"], ["Legendary", "Terrace"], ["أسطوري", "شرفة"]],
   2, "1554118811-1e0d58224f24", ["Intérieur de café avec tables et chaises", "Café interior with tables and chairs", "داخل مقهى بطاولات وكراسٍ"]],
  ["les-deux-magots", "Les Deux Magots", ["Café littéraire", "Literary café", "مقهى أدبي"],
   ["6ᵉ arr.", "6th arr.", "الدائرة 6"], ["Saint-Germain-des-Prés", "Saint-Germain-des-Prés", "سان جيرمان دي بريه"],
   "6 place Saint-Germain-des-Prés, 75006",
   ["Métro 4 Saint-Germain-des-Prés", "Metro 4 Saint-Germain-des-Prés", "المترو 4 محطة سان جيرمان دي بريه"],
   ["Le voisin et rival du Flore, face à l'église Saint-Germain-des-Prés : une terrasse historique pour un café ou un petit-déjeuner à la parisienne.",
    "The Flore's neighbour and rival, facing the Saint-Germain-des-Prés church: a historic terrace for a coffee or a Parisian breakfast.",
    "جار مقهى فلور ومنافسه، مقابل كنيسة سان جيرمان دي بريه: شرفة تاريخية لفنجان قهوة أو فطور على الطريقة الباريسية."],
   [["Terrasse historique", "Petit-déjeuner"], ["Historic terrace", "Breakfast"], ["شرفة تاريخية", "فطور"]],
   2, "1555396273-367ea4eb4db5", ["Salle de café spacieuse", "A spacious café room", "قاعة مقهى واسعة"]],
  ["angelina-rivoli", "Angelina", ["Salon de thé", "Tea room", "صالون شاي"],
   ["1ᵉʳ arr.", "1st arr.", "الدائرة 1"], ["Tuileries", "Tuileries", "التويلري"],
   "226 rue de Rivoli, 75001",
   ["Métro 1 Tuileries", "Metro 1 Tuileries", "المترو 1 محطة التويلري"],
   ["Le salon de thé Belle Époque face au jardin des Tuileries, célèbre pour son chocolat chaud épais et son mont-blanc.",
    "The Belle Époque tea room facing the Tuileries Garden, famous for its thick hot chocolate and its mont-blanc.",
    "صالون شاي من الحقبة الجميلة مقابل حديقة التويلري، مشهور بشوكولاتته الساخنة الكثيفة وحلوى مون بلان."],
   [["Chocolat chaud", "Mont-blanc"], ["Hot chocolate", "Mont-blanc"], ["شوكولاتة ساخنة", "مون بلان"]],
   2, "1517487881594-2787fef5ebf7", ["Tasse de boisson chaude crémeuse sur une soucoupe", "A cup of creamy hot drink on a saucer", "فنجان مشروب ساخن كريمي على صحن"]],
  ["cafe-de-la-paix", "Café de la Paix", ["Grand café", "Grand café", "مقهى عريق"],
   ["9ᵉ arr.", "9th arr.", "الدائرة 9"], ["Opéra", "Opéra", "الأوبرا"],
   "5 place de l'Opéra, 75009",
   ["Métro 3, 7 et 8 Opéra", "Metro 3, 7 and 8 Opéra", "المترو 3 و7 و8 محطة الأوبرا"],
   ["Le grand café historique face à l'Opéra Garnier, avec son décor Napoléon III et sa terrasse aux premières loges sur la place.",
    "The historic grand café facing the Opéra Garnier, with its Napoleon III decor and a front-row terrace on the square.",
    "المقهى التاريخي الكبير مقابل أوبرا غارنييه، بديكوره على طراز نابليون الثالث وشرفته المطلّة مباشرة على الساحة."],
   [["Face à l'Opéra", "Terrasse"], ["Facing the Opéra", "Terrace"], ["مقابل الأوبرا", "شرفة"]],
   3, "1559339352-11d035aa65de", ["Terrasse de café ensoleillée", "A sunny café terrace", "شرفة مقهى مشمسة"]],
  ["brach-brunch", "Brach", ["Brunch", "Brunch", "برانش"],
   ["16ᵉ arr.", "16th arr.", "الدائرة 16"], ["Passy", "Passy", "باسي"],
   "1-7 rue Jean-Richepin, 75016",
   ["Métro 9 La Muette", "Metro 9 La Muette", "المترو 9 محطة لا مويت"],
   ["Le brunch de l'hôtel Brach, souvent cité parmi les meilleurs de Paris : grand buffet aux saveurs méditerranéennes dans un cadre design. Réservation conseillée.",
    "The brunch at Hotel Brach, often named among the best in Paris: a big buffet with Mediterranean flavours in a design setting. Booking recommended.",
    "برانش فندق براش، الذي يُذكر غالبًا بين أفضل البرانش في باريس: بوفيه كبير بنكهات متوسطية في أجواء عصرية. يُنصح بالحجز."],
   [["Buffet", "Week-end", "Réserver"], ["Buffet", "Weekend", "Book ahead"], ["بوفيه", "نهاية الأسبوع", "احجز مسبقًا"]],
   3, "1424847651672-bf20a4b0982b", ["Table de brunch garnie de plats variés", "A brunch table with a variety of dishes", "طاولة برانش عليها أطباق متنوعة"]],
]

T = {
  "" => { col: 0, ask: "Me conseiller",
          price: { 1 => "Moins de 25 € / pers.", 2 => "25 à 60 € / pers.", 3 => "Plus de 60 € / pers." } },
  "en/" => { col: 1, ask: "Advise me",
          price: { 1 => "Under €25 / person", 2 => "€25 to €60 / person", 3 => "Over €60 / person" } },
  "ar/" => { col: 2, ask: "انصحني",
          price: { 1 => "أقل من 25 € / للشخص", 2 => "من 25 إلى 60 € / للشخص", 3 => "أكثر من 60 € / للشخص" } },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'

T.each do |dir, t|
  f = dir + "restaurants.html"
  s = File.read(f, encoding: "utf-8")
  if s.include?('data-place="bacha-coffee-champs-elysees"')
    puts "#{f}: déjà fait"
    next
  end
  c = t[:col]
  cards = CAFES.map do |slug, name, type, arr, quartier, addr, metro, text, chips, budget, photo, alt|
    <<~CARD.chomp
      <article class="place" data-place="#{slug}" data-cat="cafe" data-quartier="#{quartier[c]}" data-budget="#{budget}">
                  <div class="place__media">
                    <img src="https://images.unsplash.com/photo-#{photo}?auto=format&fit=crop&w=800&q=80" alt="#{alt[c]}" loading="lazy">
                    <span class="pill pill--light">#{type[c]}</span>
                  </div>
                  <div class="place__body">
                    <span class="place__meta">#{arr[c]} · #{quartier[c]}</span>
                    <h3><bdi>#{name}</bdi></h3>
                    <p class="place__line">#{PIN}<bdi>#{addr}</bdi></p>
                    <p class="place__line">#{METRO}<bdi>#{metro[c]}</bdi></p>
                    <p>#{text[c]}</p>
                    <ul class="chips">#{chips[c].map { |x| "<li>#{x}</li>" }.join}</ul>
                    <div class="place__foot">
                      <div class="place__price"><strong>#{"€" * budget}</strong><span>#{t[:price][budget]}</span></div>
                      <a href="index.html#contact" class="btn btn--dark btn--sm">#{t[:ask]}</a>
                    </div>
                  </div>
                </article>
    CARD
  end

  # Insère les cartes juste après la dernière carte « cafe » existante (brunch du canal)
  anchor = s.index('data-place="brunch-canal-saint-martin"') or abort("#{f}: carte brunch introuvable")
  at = s.index("</article>", anchor) + "</article>".length
  s.insert(at, "\n\n          " + cards.join("\n\n          "))

  File.write(f, s)
  puts "#{f}: #{CAFES.size} cafés et brunchs ajoutés"
end
