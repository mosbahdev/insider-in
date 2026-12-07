# Restaurants des Champs-Élysées, un par type de cuisine, ajoutés comme cartes à la page Restaurants (FR, EN, AR).
# Adresses vérifiées le 5 décembre 2026 (Al Ajami devenu Al Fayez, 58 rue François-Iᵉʳ : site officiel alfayez.fr) (Sortir à Paris, Gault&Millau, Bonjour RATP, Paris Gourmand, Paris Select Book).
# Textes rédigés par insider in ; photos Unsplash d'ambiance (pas les établissements eux-mêmes).
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/champs-elysees.rb

# [slug, nom, type FR/EN/AR, adresse, métro FR/EN/AR, texte FR/EN/AR, puces FR/EN/AR, budget, photo, alt FR/EN/AR]
RESTOS_CE = [
  ["mun-champs-elysees", "Mūn", ["Festif", "Festive", "أجواء احتفالية"], "52 avenue des Champs-Élysées, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Un rooftop au sommet du 52 avenue des Champs-Élysées : cuisine japonaise contemporaine, vue panoramique et ambiance club en soirée.",
    "A rooftop at the top of 52 avenue des Champs-Élysées: contemporary Japanese food, panoramic views and a club atmosphere at night.",
    "سطح مطعم في أعلى 52 جادة الشانزليزيه: مطبخ ياباني معاصر وإطلالة بانورامية وأجواء نادٍ ليلي في المساء."],
   [["Rooftop", "Vue panoramique", "Soirée"], ["Rooftop", "Panoramic view", "Night out"], ["سطح", "إطلالة بانورامية", "سهرة"]],
   3, "1485872299829-c673f5194813", ["Amies trinquant avec des cocktails", "Friends toasting with cocktails", "صديقات يرفعن كؤوس الكوكتيل"]],
  ["al-fayez", "Al Fayez", ["Libanais", "Lebanese", "لبناني"], "58 rue François-Iᵉʳ, 75008",
   ["Métro 1 George V", "Metro 1 George V", "المترو 1 محطة جورج الخامس"],
   ["L'ancien Al Ajami, rebaptisé Al Fayez avec la même équipe : une adresse libanaise du Triangle d'or, à deux pas des Champs-Élysées. Mezzés, grillades et douceurs orientales, aussi à emporter.",
    "Formerly Al Ajami, renamed Al Fayez with the same team: a Lebanese address in the Golden Triangle, a stone's throw from the Champs-Élysées. Mezze, grilled dishes and oriental sweets, also to take away.",
    "مطعم العجمي سابقًا، أصبح اسمه الفايز مع الفريق نفسه: عنوان لبناني في المثلث الذهبي على بعد خطوات من الشانزليزيه. مازة ومشاوٍ وحلويات شرقية، مع خدمة الطلبات الخارجية."],
   [["Mezzés", "Ex-Al Ajami", "À emporter"], ["Mezze", "Formerly Al Ajami", "Takeaway"], ["مازة", "العجمي سابقًا", "طلبات خارجية"]],
   2, "1555939594-58d7cb561ad1", ["Plateau de grillades et de mezzés à partager", "A platter of grilled meats and mezze to share", "طبق مشاوٍ ومازة للمشاركة"]],
  ["yatai-ramen", "Yatai Ramen", ["Asiatique", "Asian", "آسيوي"], "127 rue du Faubourg-Saint-Honoré, 75008",
   ["Métro 9 Saint-Philippe-du-Roule", "Metro 9 Saint-Philippe-du-Roule", "المترو 9 محطة سان فيليب دو رول"],
   ["Un restaurant de ramen japonais à deux pas des Champs-Élysées, pour un bol chaud et généreux sans se ruiner.",
    "A Japanese ramen restaurant a stone's throw from the Champs-Élysées, for a hearty hot bowl that won't break the bank.",
    "مطعم رامن ياباني على بعد خطوات من الشانزليزيه، لوعاء ساخن وسخي دون إنفاق كبير."],
   [["Ramen", "Petit prix"], ["Ramen", "Budget"], ["رامن", "اقتصادي"]],
   1, "1557872943-16a5ac26437e", ["Bol de ramen avec œuf mollet et porc", "A bowl of ramen with soft-boiled egg and pork", "وعاء رامن مع بيضة ولحم"]],
  ["terrasse-montaigne", "La Terrasse Montaigne", ["Méditerranéen", "Mediterranean", "متوسطي"], "25 avenue Montaigne, 75008",
   ["Métro 9 Alma – Marceau", "Metro 9 Alma – Marceau", "المترو 9 محطة ألما – مارسو"],
   ["Sur l'avenue Montaigne, une terrasse au luxe détendu : cuisine légère d'inspiration italienne et saveurs méditerranéennes, idéale aux beaux jours.",
    "On avenue Montaigne, a relaxed-luxury terrace: light Italian-inspired cooking and Mediterranean flavours, perfect in fine weather.",
    "في جادة مونتين، شرفة فاخرة وهادئة: مطبخ خفيف بإلهام إيطالي ونكهات متوسطية، مثالية في الأيام المشمسة."],
   [["Terrasse", "Saveurs italiennes"], ["Terrace", "Italian flavours"], ["شرفة", "نكهات إيطالية"]],
   3, "1559339352-11d035aa65de", ["Terrasse de restaurant ensoleillée", "A sunny restaurant terrace", "شرفة مطعم مشمسة"]],
  ["fouquets", "Le Fouquet's", ["Brasserie mythique", "Iconic brasserie", "براسري أسطورية"], "99 avenue des Champs-Élysées, 75008",
   ["Métro 1 George V", "Metro 1 George V", "المترو 1 محطة جورج الخامس"],
   ["La brasserie mythique des Champs-Élysées depuis 1899, avec sa célèbre terrasse rouge face à l'avenue.",
    "The legendary Champs-Élysées brasserie since 1899, with its famous red terrace facing the avenue.",
    "البراسري الأسطورية في الشانزليزيه منذ 1899، بشرفتها الحمراء الشهيرة المطلّة على الجادة."],
   [["Depuis 1899", "Terrasse"], ["Since 1899", "Terrace"], ["منذ 1899", "شرفة"]],
   3, "1559925393-8be0ec4767c8", ["Terrasse de restaurant dans une rue parisienne", "Restaurant terrace on a Paris street", "شرفة مطعم في شارع باريسي"]],
  ["l-avenue", "L'Avenue", ["Brasserie chic", "Chic brasserie", "براسري أنيقة"], "41 avenue Montaigne, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["La brasserie chic de l'avenue Montaigne, rendez-vous du monde de la mode, pour un déjeuner ou un dîner entre deux boutiques.",
    "The chic brasserie of avenue Montaigne, a favourite with the fashion crowd, for lunch or dinner between boutiques.",
    "البراسري الأنيقة في جادة مونتين، ملتقى عالم الموضة، لغداء أو عشاء بين متجرين."],
   [["Mode", "Shopping"], ["Fashion", "Shopping"], ["موضة", "تسوّق"]],
   3, "1550966871-3ed3cdb5ed0c", ["Salle de restaurant élégante aux nappes blanches", "Elegant dining room with white tablecloths", "قاعة مطعم أنيقة بمفارش بيضاء"]],

  # --- Rues voisines des Champs-Élysées (ajout du 5 décembre 2026) ---
  # Sources : Paris je t'aime, Sortir à Paris, guide Michelin, Bonjour RATP, OpenTable, Paris Gourmand, Gilles Pudlowski, Time Out.
  ["boeuf-sur-le-toit", "Le Bœuf sur le Toit", ["Brasserie", "Brasserie", "براسري"], "34 rue du Colisée, 75008",
   ["Métro 9 Saint-Philippe-du-Roule", "Metro 9 Saint-Philippe-du-Roule", "المترو 9 محطة سان فيليب دو رول"],
   ["Une brasserie mythique au décor Art déco, qui porte le nom d'un célèbre cabaret des Années folles. Fruits de mer et grands classiques.",
    "A legendary brasserie with an Art Deco interior, named after a famous Roaring Twenties cabaret. Seafood and great classics.",
    "براسري أسطورية بديكور آر ديكو، تحمل اسم كباريه شهير من العشرينيات الصاخبة. مأكولات بحرية وأطباق كلاسيكية كبرى."],
   [["Rue du Colisée", "Art déco"], ["Rue du Colisée", "Art Deco"], ["شارع الكوليزيه", "آر ديكو"]],
   2, "1555396273-367ea4eb4db5", ["Salle de restaurant spacieuse", "A spacious dining room", "قاعة مطعم واسعة"]],
  ["colisee-56", "Colisée 56", ["Bistrot chic", "Chic bistro", "بيسترو أنيق"], "56 rue du Colisée, 75008",
   ["Métro 9 Saint-Philippe-du-Roule", "Metro 9 Saint-Philippe-du-Roule", "المترو 9 محطة سان فيليب دو رول"],
   ["Un bistrot chic de la rue du Colisée, pour un déjeuner d'affaires ou un dîner détendu à deux pas des Champs-Élysées.",
    "A chic bistro on rue du Colisée, for a business lunch or a relaxed dinner a stone's throw from the Champs-Élysées.",
    "بيسترو أنيق في شارع الكوليزيه، لغداء عمل أو عشاء هادئ على بعد خطوات من الشانزليزيه."],
   [["Rue du Colisée", "Déjeuner d'affaires"], ["Rue du Colisée", "Business lunch"], ["شارع الكوليزيه", "غداء عمل"]],
   2, "1544148103-0773bf10d330", ["Table de restaurant avec verres et menu", "Restaurant table with glasses and a menu", "طاولة مطعم عليها أكواب وقائمة"]],
  ["le-sens-unique", "Le Sens Unique", ["Bistrot du Sud-Ouest", "South-West bistro", "بيسترو جنوب غرب فرنسا"], "47 rue de Ponthieu, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Un bistrot parisien aux accents du Périgord : cuisine traditionnelle et généreuse, dans une rue parallèle aux Champs-Élysées.",
    "A Parisian bistro with a Périgord accent: hearty traditional cooking, on a street parallel to the Champs-Élysées.",
    "بيسترو باريسي بنكهة منطقة بيريغور: مطبخ تقليدي وسخي، في شارع موازٍ للشانزليزيه."],
   [["Rue de Ponthieu", "Cuisine du terroir"], ["Rue de Ponthieu", "Regional cooking"], ["شارع بونتيو", "مطبخ محلي"]],
   2, "1600891964092-4316c288032e", ["Steak-frites servi dans une assiette", "Steak and fries on a plate", "ستيك مع بطاطا مقلية في طبق"]],
  ["lasserre", "Lasserre", ["Gastronomique", "Fine dining", "مطعم راقٍ"], "17 avenue Franklin-D.-Roosevelt, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Une grande table de cuisine française classique, étoilée au guide Michelin, célèbre pour son toit qui s'ouvre sur le ciel de Paris.",
    "A grand table of classic French cuisine, starred in the Michelin Guide, famous for its roof that opens onto the Paris sky.",
    "مطعم فاخر للمطبخ الفرنسي الكلاسيكي حائز على نجمة ميشلان، يشتهر بسقفه الذي ينفتح على سماء باريس."],
   [["Étoile Michelin", "Toit ouvrant"], ["Michelin star", "Opening roof"], ["نجمة ميشلان", "سقف متحرّك"]],
   3, "1452967712862-0cca1839ff27", ["Assiette dressée avec légumes", "Plated dish with vegetables", "طبق منسَّق مع خضار"]],
  ["le-clarence", "Le Clarence", ["Gastronomique", "Fine dining", "مطعم راقٍ"], "31 avenue Franklin-D.-Roosevelt, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Une table gastronomique installée dans un hôtel particulier, distinguée par le guide Michelin. Pour une très grande occasion.",
    "A fine-dining restaurant set in a private mansion, recognised by the Michelin Guide. For a very special occasion.",
    "مطعم فاخر في قصر خاص، حاصل على تقدير دليل ميشلان. لمناسبة استثنائية."],
   [["Guide Michelin", "Hôtel particulier"], ["Michelin Guide", "Private mansion"], ["دليل ميشلان", "قصر خاص"]],
   3, "1414235077428-338989a2e8c0", ["Assiette servie sur une table de restaurant", "A plate served on a restaurant table", "طبق مقدَّم على طاولة مطعم"]],
  ["petit-beefbar", "Le Petit Beefbar", ["Viandes", "Meat", "لحوم"], "16 avenue Franklin-D.-Roosevelt, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["La version décontractée du Beefbar : viandes de qualité et street food chic, à deux pas du rond-point des Champs-Élysées.",
    "The laid-back version of Beefbar: quality meat and chic street food, a few steps from the Champs-Élysées roundabout.",
    "النسخة المريحة من Beefbar: لحوم عالية الجودة وأطباق شارع أنيقة، على بعد خطوات من دوّار الشانزليزيه."],
   [["Viandes", "Décontracté"], ["Meat", "Laid-back"], ["لحوم", "أجواء مريحة"]],
   3, "1529193591184-b1d58069ecdd", ["Viande grillée sur une planche", "Grilled meat on a board", "لحم مشوي على لوح"]],
  ["maison-francois-1er", "Maison François 1er", ["Brasserie", "Brasserie", "براسري"], "64 rue François-Iᵉʳ, 75008",
   ["Métro 1 George V", "Metro 1 George V", "المترو 1 محطة جورج الخامس"],
   ["Une brasserie élégante à l'esprit bistrot de quartier, au cœur du Triangle d'or. Pratique avant ou après le shopping.",
    "An elegant brasserie with a neighbourhood-bistro feel, in the heart of the Golden Triangle. Handy before or after shopping.",
    "براسري أنيقة بروح بيسترو الحي، في قلب المثلث الذهبي. مناسبة قبل التسوّق أو بعده."],
   [["Rue François-Iᵉʳ", "Triangle d'or"], ["Rue François-Iᵉʳ", "Golden Triangle"], ["شارع فرانسوا الأول", "المثلث الذهبي"]],
   2, "1517248135467-4c7edcad34c4", ["Salle de restaurant chaleureuse", "A warm restaurant dining room", "قاعة مطعم دافئة"]],
  ["ma-dame-marignan", "Ma Dame (Hôtel Marignan)", ["Restaurant d'hôtel", "Hotel restaurant", "مطعم فندق"], "12 rue de Marignan, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Le restaurant de l'hôtel Marignan Champs-Élysées : une cuisine délicate dans un cadre feutré, à deux pas de l'avenue.",
    "The restaurant of the Marignan Champs-Élysées hotel: delicate cooking in a cosy setting, just off the avenue.",
    "مطعم فندق مارينيان الشانزليزيه: مطبخ رقيق في أجواء هادئة، على بعد خطوات من الجادة."],
   [["Rue de Marignan", "Cadre feutré"], ["Rue de Marignan", "Cosy setting"], ["شارع مارينيان", "أجواء هادئة"]],
   3, "1550966871-3ed3cdb5ed0c", ["Salle de restaurant élégante aux nappes blanches", "Elegant dining room with white tablecloths", "قاعة مطعم أنيقة بمفارش بيضاء"]],
  ["fermette-marbeuf", "La Fermette Marbeuf", ["Brasserie Belle Époque", "Belle Époque brasserie", "براسري الحقبة الجميلة"], "5 rue Marbeuf, 75008",
   ["Métro 9 Alma – Marceau", "Metro 9 Alma – Marceau", "المترو 9 محطة ألما – مارسو"],
   ["Une brasserie célèbre pour son spectaculaire décor Art nouveau de 1900 : verrière, céramiques et vitraux. Cuisine française traditionnelle.",
    "A brasserie famous for its spectacular 1900 Art Nouveau interior: glass roof, ceramics and stained glass. Traditional French cooking.",
    "براسري شهيرة بديكورها المذهل على طراز آر نوفو من عام 1900: سقف زجاجي وخزف وزجاج ملوّن. مطبخ فرنسي تقليدي."],
   [["Rue Marbeuf", "Art nouveau 1900"], ["Rue Marbeuf", "1900 Art Nouveau"], ["شارع ماربوف", "آر نوفو 1900"]],
   2, "1554907984-15263bfd63bd", ["Salle d'époque aux murs rouges ornés de tableaux", "Period room with red walls hung with paintings", "قاعة قديمة بجدران حمراء مزيّنة باللوحات"]],
  ["baroche", "Baroche", ["Brasserie", "Brasserie", "براسري"], "101 rue La Boétie, 75008",
   ["Métro 1 et 9 Franklin D. Roosevelt", "Metro 1 and 9 Franklin D. Roosevelt", "المترو 1 و9 محطة فرانكلين روزفلت"],
   ["Une brasserie de quartier à l'angle de la rue de Ponthieu et de la rue La Boétie : cuisine française traditionnelle, charcuteries et pâté en croûte maison, service du matin au soir.",
    "A neighbourhood brasserie on the corner of rue de Ponthieu and rue La Boétie: traditional French cooking, charcuterie and house pâté en croûte, served from morning to night.",
    "براسري حيّ على زاوية شارع بونتيو وشارع لا بويسي: مطبخ فرنسي تقليدي ولحوم مقدّدة وفطيرة باتيه منزلية، مع خدمة من الصباح حتى المساء."],
   [["Rue de Ponthieu", "Pâté en croûte", "Service continu"], ["Rue de Ponthieu", "Pâté en croûte", "All-day service"], ["شارع بونتيو", "فطيرة باتيه", "خدمة متواصلة"]],
   2, "1414235077428-338989a2e8c0", ["Assiette servie sur une table de restaurant", "A plate served on a restaurant table", "طبق مقدَّم على طاولة مطعم"]],
]

T = {
  "" => { col: 0, tab: "Champs-Élysées", quartier: "Champs-Élysées", ask: "Me conseiller",
          price: { 1 => "Moins de 25 € / pers.", 2 => "25 à 60 € / pers.", 3 => "Plus de 60 € / pers." } },
  "en/" => { col: 1, tab: "Champs-Élysées", quartier: "Champs-Élysées", ask: "Advise me",
          price: { 1 => "Under €25 / person", 2 => "€25 to €60 / person", 3 => "Over €60 / person" } },
  "ar/" => { col: 2, tab: "الشانزليزيه", quartier: "الشانزليزيه", ask: "انصحني",
          price: { 1 => "أقل من 25 € / للشخص", 2 => "من 25 إلى 60 € / للشخص", 3 => "أكثر من 60 € / للشخص" } },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'

T.each do |dir, t|
  f = dir + "restaurants.html"
  s = File.read(f, encoding: "utf-8")
  first_run = !s.include?('data-cat="champs" data-quartier')
  todo = RESTOS_CE.reject { |r| s.include?(%(data-place="#{r[0]}")) }
  if todo.empty?
    puts "#{f}: déjà fait"
    next
  end
  c = t[:col]
  cards = todo.map do |slug, name, type, addr, metro, text, chips, budget, photo, alt|
    <<~CARD.chomp
      <article class="place" data-place="#{slug}" data-cat="champs" data-quartier="#{t[:quartier]}" data-budget="#{budget}">
                  <div class="place__media">
                    <img src="https://images.unsplash.com/photo-#{photo}?auto=format&fit=crop&w=800&q=80" alt="#{alt[c]}" loading="lazy">
                    <span class="pill pill--light">#{type[c]}</span>
                  </div>
                  <div class="place__body">
                    <span class="place__meta">#{c == 2 ? "الدائرة 8" : c == 1 ? "8th arr." : "8ᵉ arr."} · #{t[:quartier]}</span>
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

  # Insère les cartes après la dernière carte Champs-Élysées (ou à la fin de la grille au premier passage)
  if first_run
    empty = s.index('<div class="empty" id="empty"') or abort("#{f}: grille introuvable")
    last = s.rindex("</article>", empty) or abort("#{f}: dernière carte introuvable")
  else
    last = s.index("</article>", s.rindex('data-cat="champs" data-quartier'))
  end
  at = last + "</article>".length
  s.insert(at, "\n\n          " + cards.join("\n\n          "))
  if !first_run
    File.write(f, s)
    puts "#{f}: #{todo.size} restaurant(s) ajouté(s) aux Champs-Élysées"
    next
  end

  # Onglet « Champs-Élysées » (après « Bouillons »)
  s.sub!(%r{(<button class="tab" data-cat="bouillon" aria-pressed="false">[^<]*</button>)}) { "#{$1}\n          <button class=\"tab\" data-cat=\"champs\" aria-pressed=\"false\">#{t[:tab]}</button>" } or abort("#{f}: onglet Bouillons introuvable")
  s.sub!(%r{(<option value="bouillon">[^<]*</option>)}) { "#{$1}\n            <option value=\"champs\">#{t[:tab]}</option>" }

  File.write(f, s)
  puts "#{f}: #{RESTOS_CE.size} restaurants des Champs-Élysées ajoutés"
end
