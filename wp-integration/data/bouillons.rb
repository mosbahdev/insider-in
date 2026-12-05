# Section « Les bouillons de Paris » de la page Restaurants (FR, EN, AR).
# Adresses vérifiées le 5 décembre 2026 (sites officiels et guides : Bouillon Chartier, Paris je t'aime, Sortir à Paris, Paris Zigzag).
# Textes rédigés par insider in. Usage (depuis la racine du projet) :
#   LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/bouillons.rb

# [nom, arrondissement FR/EN/AR, adresse, métro FR/EN/AR, texte FR/EN/AR, puces FR/EN/AR]
BOUILLONS = [
  ["Bouillon Chartier – Grands Boulevards", ["9ᵉ arr.", "9th arr.", "الدائرة 9"], "7 rue du Faubourg-Montmartre, 75009",
   ["Métro 8 et 9 Grands Boulevards", "Metro 8 and 9 Grands Boulevards", "المترو 8 و9 محطة غران بولفار"],
   ["Le plus célèbre, ouvert en 1896 : une immense salle d'époque, des serveurs en long tablier et l'addition griffonnée sur la nappe. On ne réserve pas, mais la file avance vite.",
    "The most famous one, open since 1896: a vast period dining room, waiters in long aprons and the bill scribbled on the tablecloth. No bookings, but the queue moves fast.",
    "الأشهر، مفتوح منذ 1896: قاعة واسعة من ذلك العصر ونُدُل بمآزر طويلة والفاتورة تُكتب على مفرش الطاولة. لا حجز مسبق، لكن الطابور يتقدّم بسرعة."],
   [["Depuis 1896", "Sans réservation"], ["Since 1896", "No bookings"], ["منذ 1896", "دون حجز"]]],
  ["Bouillon Chartier – Montparnasse", ["6ᵉ arr.", "6th arr.", "الدائرة 6"], "59 boulevard du Montparnasse, 75006",
   ["Métro Montparnasse – Bienvenüe", "Metro Montparnasse – Bienvenüe", "المترو محطة مونبارناس – بيانفونو"],
   ["Le petit frère rive gauche de Chartier, ouvert en 2019 dans une belle salle Art nouveau.",
    "Chartier's Left Bank little brother, opened in 2019 in a beautiful Art Nouveau dining room.",
    "الأخ الأصغر لشارتييه على الضفة اليسرى، افتُتح في 2019 في قاعة جميلة على طراز الفن الحديث (آر نوفو)."],
   [["Art nouveau", "Rive gauche"], ["Art Nouveau", "Left Bank"], ["آر نوفو", "الضفة اليسرى"]]],
  ["Bouillon Chartier – Gare de l'Est", ["10ᵉ arr.", "10th arr.", "الدائرة 10"], "5 rue du 8 Mai 1945, 75010",
   ["Métro 4, 5 et 7 Gare de l'Est", "Metro 4, 5 and 7 Gare de l'Est", "المترو 4 و5 و7 محطة غار دو ليست"],
   ["Ouvert en 2022 juste en face de la gare de l'Est : l'adresse idéale pour un premier repas en arrivant à Paris en train.",
    "Opened in 2022 right opposite Gare de l'Est: the perfect first meal when you arrive in Paris by train.",
    "افتُتح في 2022 مقابل محطة الشرق مباشرة: العنوان المثالي لأول وجبة عند وصولك إلى باريس بالقطار."],
   [["Face à la gare", "Pratique en train"], ["Opposite the station", "Handy by train"], ["مقابل المحطة", "عملي للمسافرين بالقطار"]]],
  ["Bouillon Pigalle", ["18ᵉ arr.", "18th arr.", "الدائرة 18"], "22 boulevard de Clichy, 75018",
   ["Métro 2 et 12 Pigalle", "Metro 2 and 12 Pigalle", "المترو 2 و12 محطة بيغال"],
   ["Ouvert en 2017, il a relancé la mode des bouillons : la cuisine française classique à petits prix, au pied de Montmartre.",
    "Opened in 2017, it relaunched the bouillon craze: classic French food at low prices, at the foot of Montmartre.",
    "افتُتح في 2017 وأعاد إحياء موضة البويون: مطبخ فرنسي كلاسيكي بأسعار منخفضة عند سفح مونمارتر."],
   [["Pied de Montmartre", "Ambiance animée"], ["Foot of Montmartre", "Lively"], ["سفح مونمارتر", "أجواء حيوية"]]],
  ["Bouillon République", ["3ᵉ arr.", "3rd arr.", "الدائرة 3"], "39 boulevard du Temple, 75003",
   ["Métro République", "Metro République", "المترو محطة ريبوبليك"],
   ["Installé dans les salons de l'ancienne brasserie Chez Jenny, tout près de la place de la République.",
    "Set in the dining rooms of the former Chez Jenny brasserie, close to Place de la République.",
    "في قاعات مطعم شي جيني القديم، على مقربة من ساحة الجمهورية."],
   [["Grande salle", "Proche du Marais"], ["Large dining room", "Near the Marais"], ["قاعة كبيرة", "قرب لو ماريه"]]],
  ["Bouillon Julien", ["10ᵉ arr.", "10th arr.", "الدائرة 10"], "16 rue du Faubourg-Saint-Denis, 75010",
   ["Métro 4, 8 et 9 Strasbourg – Saint-Denis", "Metro 4, 8 and 9 Strasbourg – Saint-Denis", "المترو 4 و8 و9 محطة ستراسبورغ – سان دوني"],
   ["Un décor Art nouveau spectaculaire de vitraux, boiseries et miroirs, à deux pas de la porte Saint-Denis.",
    "A spectacular Art Nouveau setting of stained glass, woodwork and mirrors, a stone's throw from the Porte Saint-Denis.",
    "ديكور مذهل على طراز آر نوفو من الزجاج الملوّن والخشب المنحوت والمرايا، على بعد خطوات من بوابة سان دوني."],
   [["Art nouveau", "Décor spectaculaire"], ["Art Nouveau", "Stunning setting"], ["آر نوفو", "ديكور مذهل"]]],
  ["Bouillon Racine", ["6ᵉ arr.", "6th arr.", "الدائرة 6"], "3 rue Racine, 75006",
   ["Métro 4 et 10 Odéon", "Metro 4 and 10 Odéon", "المترو 4 و10 محطة أوديون"],
   ["Un bouillon de 1906 au décor Art nouveau, entre l'Odéon et le jardin du Luxembourg.",
    "A 1906 bouillon with an Art Nouveau interior, between the Odéon and the Luxembourg Gardens.",
    "بويون يعود إلى 1906 بديكور آر نوفو، بين الأوديون وحديقة لوكسمبورغ."],
   [["Depuis 1906", "Quartier latin"], ["Since 1906", "Latin Quarter"], ["منذ 1906", "الحي اللاتيني"]]],
  ["Le Petit Bouillon Pharamond", ["1ᵉʳ arr.", "1st arr.", "الدائرة 1"], "24 rue de la Grande-Truanderie, 75001",
   ["Métro 4 Étienne Marcel · RER Châtelet – Les Halles", "Metro 4 Étienne Marcel · RER Châtelet – Les Halles", "المترو 4 محطة إتيان مارسيل · قطار RER شاتليه – لي آل"],
   ["Dans l'ancienne maison Pharamond, au cœur des Halles : la formule bouillon dans un cadre historique.",
    "In the former Pharamond house, in the heart of Les Halles: the bouillon formula in a historic setting.",
    "في دار فاراموند القديمة، في قلب لي آل: صيغة البويون في إطار تاريخي."],
   [["Les Halles", "Cadre historique"], ["Les Halles", "Historic setting"], ["لي آل", "إطار تاريخي"]]],
]

T = {
  "" => { file: "restaurants.html", col: 0, marker: /\n\s*<!-- =+ SPÉCIALITÉS =+ -->/,
          title: "Les bouillons de Paris.",
          note: "Nés au XIXᵉ siècle pour nourrir les Parisiens à petit prix, les bouillons servent une cuisine française classique, vite et pas cher, dans des salles souvent superbes. Nos 8 adresses préférées.",
          card_link: "Voir les 8 bouillons de Paris", tip: "Astuce : venez avant 12 h ou après 14 h, et avant 19 h le soir, pour éviter la file d'attente." },
  "en/" => { file: "en/restaurants.html", col: 1, marker: /\n\s*<!-- =+ DISHES =+ -->/,
          title: "The bouillons of Paris.",
          note: "Born in the 19th century to feed Parisians cheaply, bouillons serve classic French food, fast and affordable, often in stunning dining rooms. Our 8 favourite addresses.",
          card_link: "See the 8 bouillons of Paris", tip: "Tip: come before noon or after 2 pm, and before 7 pm in the evening, to avoid the queue." },
  "ar/" => { file: "ar/restaurants.html", col: 2, marker: /\n\s*<!-- =+ الأطباق =+ -->/,
          title: "مطاعم البويون في باريس.",
          note: "نشأت مطاعم البويون في القرن التاسع عشر لإطعام الباريسيين بأسعار زهيدة، وتقدّم مطبخًا فرنسيًا كلاسيكيًا بسرعة وبسعر منخفض، غالبًا في قاعات رائعة. عناويننا الثمانية المفضّلة.",
          card_link: "شاهد بويونات باريس الثمانية", tip: "نصيحة: تعال قبل الظهر أو بعد الثانية، وقبل السابعة مساءً، لتتجنّب الطابور." },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'
DOWN = '<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 5v14M6 13l6 6 6-6"/></svg>'

T.each do |dir, t|
  f = t[:file]
  s = File.read(f, encoding: "utf-8")
  if s.include?('id="bouillons"')
    puts "#{f}: section déjà présente"
    next
  end
  c = t[:col]
  cards = BOUILLONS.each_with_index.map do |(name, arr, addr, metro, text, chips), i|
    chip_html = chips[c].map { |x| "<li>#{x}</li>" }.join
    <<~CARD.chomp
              <article class="area bouillon reveal">
                <span class="area__num">#{format("%02d", i + 1)} · #{arr[c]}</span>
                <h3><bdi>#{name}</bdi></h3>
                <p class="bouillon__line">#{PIN}<bdi>#{addr}</bdi></p>
                <p class="bouillon__line">#{METRO}<bdi>#{metro[c]}</bdi></p>
                <p>#{text[c]}</p>
                <ul class="chips">#{chip_html}</ul>
              </article>
    CARD
  end
  section = <<~HTML

        <!-- ============ BOUILLONS ============ -->
        <section class="section" id="bouillons" style="padding-top: 0;">
          <div class="wrap">
            <div class="head reveal">
              <h2 class="h2">#{t[:title]}</h2>
              <p class="muted head__note">#{t[:note]}</p>
            </div>
            <div class="areas">
    #{cards.join("\n")}
            </div>
            <p class="steps__policy reveal">#{t[:tip]}</p>
          </div>
        </section>
  HTML
  m = s.index(t[:marker]) or abort("#{f}: repère introuvable")
  s.insert(m, section.rstrip + "\n")

  # Lien depuis la carte « Le bouillon parisien »
  link = %(<a class="book-link" href="#bouillons">#{t[:card_link]} #{DOWN}</a>)
  parts = s.split(/(?=<article class="place")/)
  idx = parts.index { |p| p.start_with?("<article") && p.include?('data-place="bouillon-parisien"') }
  abort "#{f}: carte bouillon introuvable" unless idx
  parts[idx] = parts[idx].sub(/(\n\s*)<div class="place__foot">/) { "#{$1}#{link}#{$1}<div class=\"place__foot\">" }
  File.write(f, parts.join)
  puts "#{f}: 8 bouillons + lien sur la carte"
end

# Accueil : la carte « Le bouillon parisien » renvoie vers la nouvelle section
{ "index.html" => "", "en/index.html" => "en/", "ar/index.html" => "ar/" }.each do |f, dir|
  s = File.read(f, encoding: "utf-8")
  next if s.include?('restaurants.html#bouillons')
  parts = s.split(/(?=<article class="place")/)
  idx = parts.index { |p| p.start_with?("<article") && p.include?('data-place="bouillon-parisien"') }
  next puts("#{f}: carte introuvable") unless idx
  parts[idx] = parts[idx].sub('<a href="restaurants.html" class="btn btn--dark btn--sm">', '<a href="restaurants.html#bouillons" class="btn btn--dark btn--sm">')
  File.write(f, parts.join)
  puts "#{f}: bouton Découvrir → section bouillons"
end
