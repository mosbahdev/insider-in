# Les bouillons de Paris comme cartes de restaurant dans la grille « Nos tables coups de cœur » (FR, EN, AR).
# - remplace la carte générique « Le bouillon parisien » par une carte par bouillon (avis visiteurs par adresse)
# - ajoute l'onglet et l'option de recherche « Bouillons »
# - retire l'ancienne section séparée #bouillons
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/bouillons.rb

require_relative "bouillons-data"

SLUGS = %w[chartier-grands-boulevards chartier-montparnasse chartier-gare-de-l-est bouillon-pigalle
           bouillon-republique bouillon-julien bouillon-racine petit-bouillon-pharamond]
QUARTIERS = [
  ["Grands Boulevards", "Grands Boulevards", "الجادات الكبرى"],
  ["Montparnasse", "Montparnasse", "مونبارناس"],
  ["Gare de l'Est", "Gare de l'Est", "محطة الشرق"],
  ["Pigalle", "Pigalle", "بيغال"],
  ["République", "République", "الجمهورية"],
  ["Strasbourg – Saint-Denis", "Strasbourg – Saint-Denis", "ستراسبورغ – سان دوني"],
  ["Odéon", "Odéon", "أوديون"],
  ["Les Halles", "Les Halles", "لي آل"],
]
# Photos d'illustration (ambiances de restaurant, pas les établissements eux-mêmes) : [id, alt FR, alt EN, alt AR]
PHOTOS = [
  ["1528605248644-14dd04022da1", "Grande tablée dans une salle de restaurant animée", "A long table in a busy dining room", "طاولة طويلة في قاعة مطعم مزدحمة"],
  ["1550966871-3ed3cdb5ed0c", "Salle de restaurant élégante aux nappes blanches", "Elegant dining room with white tablecloths", "قاعة مطعم أنيقة بمفارش بيضاء"],
  ["1517248135467-4c7edcad34c4", "Salle de restaurant chaleureuse", "A warm restaurant dining room", "قاعة مطعم دافئة"],
  ["1600891964092-4316c288032e", "Steak-frites servi dans une assiette", "Steak and fries on a plate", "ستيك مع بطاطا مقلية في طبق"],
  ["1414235077428-338989a2e8c0", "Assiette servie sur une table de restaurant", "A plate served on a restaurant table", "طبق مقدَّم على طاولة مطعم"],
  ["1544148103-0773bf10d330", "Table de restaurant avec verres et menu", "Restaurant table with glasses and a menu", "طاولة مطعم عليها أكواب وقائمة"],
  ["1452967712862-0cca1839ff27", "Assiette dressée avec légumes", "Plated dish with vegetables", "طبق منسَّق مع خضار"],
  ["1555396273-367ea4eb4db5", "Salle de restaurant spacieuse", "A spacious dining room", "قاعة مطعم واسعة"],
]

T = {
  "" => { col: 0, tab: "Bouillons", option: "Bouillon", pill: "Bouillon", price: "Moins de 25 € / pers.", ask: "Me conseiller",
          home_cta: "restaurants.html?cat=bouillon#restaurants" },
  "en/" => { col: 1, tab: "Bouillons", option: "Bouillon", pill: "Bouillon", price: "Under €25 / person", ask: "Advise me",
          home_cta: "restaurants.html?cat=bouillon#restaurants" },
  "ar/" => { col: 2, tab: "بويون", option: "بويون", pill: "بويون", price: "أقل من 25 € / للشخص", ask: "انصحني",
          home_cta: "restaurants.html?cat=bouillon#restaurants" },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
METRO = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="3" width="14" height="14" rx="3"/><path d="M8 21l2-4M16 21l-2-4M9 13h.01M15 13h.01M5 9h14"/></svg>'

T.each do |dir, t|
  f = dir + "restaurants.html"
  s = File.read(f, encoding: "utf-8")
  c = t[:col]

  # 1. Retire l'ancienne section séparée
  s.sub!(%r{\n\s*<!-- =+ BOUILLONS =+ -->\s*<section class="section" id="bouillons".*?</section>\n}m, "\n")

  # 2. Cartes de restaurant
  cards = BOUILLONS.each_with_index.map do |(name, arr, addr, metro, text, chips), i|
    photo = PHOTOS[i]
    chip_html = chips[c].map { |x| "<li>#{x}</li>" }.join
    <<~CARD
      <article class="place" data-place="#{SLUGS[i]}" data-cat="bouillon" data-quartier="#{QUARTIERS[i][c]}" data-budget="1">
                  <div class="place__media">
                    <img src="https://images.unsplash.com/photo-#{photo[0]}?auto=format&fit=crop&w=800&q=80" alt="#{photo[c + 1]}" loading="lazy">
                    <span class="pill pill--light">#{t[:pill]}</span>
                  </div>
                  <div class="place__body">
                    <span class="place__meta">#{arr[c]} · #{QUARTIERS[i][c]}</span>
                    <h3><bdi>#{name}</bdi></h3>
                    <p class="place__line">#{PIN}<bdi>#{addr}</bdi></p>
                    <p class="place__line">#{METRO}<bdi>#{metro[c]}</bdi></p>
                    <p>#{text[c]}</p>
                    <ul class="chips">#{chip_html}</ul>
                    <div class="place__foot">
                      <div class="place__price"><strong>€</strong><span>#{t[:price]}</span></div>
                      <a href="index.html#contact" class="btn btn--dark btn--sm">#{t[:ask]}</a>
                    </div>
                  </div>
                </article>

    CARD
  end.join("          ")

  parts = s.split(/(?=<article class="place")/)
  idx = parts.index { |p| p.start_with?("<article") && p.include?('data-place="bouillon-parisien"') }
  if idx
    # garde ce qui suit la carte (fin de grille éventuelle), remplace la carte elle-même
    tail = parts[idx].sub(%r{\A<article.*?</article>\n\s*}m, "")
    parts[idx] = cards + tail
    s = parts.join
  elsif !s.include?('data-place="chartier-grands-boulevards"')
    abort "#{f}: carte bouillon introuvable"
  end

  # 3. Onglet et option de recherche « Bouillons »
  s.sub!(%r{(<button class="tab" data-cat="petit-prix" aria-pressed="false">[^<]*</button>)}) { "#{$1}\n          <button class=\"tab\" data-cat=\"bouillon\" aria-pressed=\"false\">#{t[:tab]}</button>" } unless s.include?('data-cat="bouillon" aria-pressed')
  s.sub!(%r{(<option value="petit-prix">[^<]*</option>)}) { "#{$1}\n            <option value=\"bouillon\">#{t[:option]}</option>" } unless s.include?('<option value="bouillon">')

  File.write(f, s)
  puts "#{f}: #{BOUILLONS.size} cartes bouillon, onglet et option ajoutés"

  # 4. Accueil : la carte « Le bouillon parisien » ouvre la grille filtrée sur les bouillons
  h = dir + "index.html"
  hs = File.read(h, encoding: "utf-8")
  hs.gsub!('href="restaurants.html#bouillons"', %(href="#{t[:home_cta]}"))
  File.write(h, hs)
end
