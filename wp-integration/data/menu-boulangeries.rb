# Ajoute « Boulangeries » à côté de « Restaurants » partout (FR, EN, AR) :
# - menu principal et pied de page de toutes les pages → restaurants.html filtrée sur les boulangeries ;
# - page d'accueil : onglet, option « Je cherche » et 4 cartes de boulangeries dans la liste des adresses.
# Les données des boulangeries viennent de boulangeries.rb.
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/menu-boulangeries.rb

# Charge BAKERIES et COMMONS sans relancer la génération de boulangeries.rb
eval(File.read(File.join(__dir__, "boulangeries.rb"), encoding: "utf-8").split(/^T = \{/).first)

LINK = "restaurants.html?cat=boulangerie#restaurants"
HOME = %w[maison-kayser-monge paul-boulangerie brioche-doree poilane-cherche-midi]

L = {
  "" => { col: 0, menu: "Boulangeries", tab: "Boulangeries", option: "Une boulangerie", budget: "Petit budget",
          discover: "Découvrir", photo: "Photo", pd: "domaine public", everywhere: "Tout Paris" },
  "en/" => { col: 1, menu: "Bakeries", tab: "Bakeries", option: "A bakery", budget: "Low budget",
          discover: "Discover", photo: "Photo", pd: "public domain", everywhere: "All of Paris" },
  "ar/" => { col: 2, menu: "المخابز", tab: "المخابز", option: "مخبز", budget: "ميزانية صغيرة",
          discover: "اكتشف", photo: "صورة", pd: "ملكية عامة", everywhere: "كل باريس" },
}
PAGES = %w[index a-visiter activites hotels reserver restaurants salons]

L.each do |dir, t|
  c = t[:col]
  PAGES.each do |page|
    f = "#{dir}#{page}.html"
    s = File.read(f, encoding: "utf-8")
    if s.include?(%(href="#{LINK}"))
      puts "#{f}: déjà fait"
      next
    end

    # Menu principal : juste après le lien Restaurants
    ok = s.sub!(%r{(<nav class="nav" id="nav".*?\n(\s*)<a href="restaurants\.html"[^>]*>[^<]*</a>)}m) { "#{$1}\n#{$2}<a href=\"#{LINK}\">#{t[:menu]}</a>" }
    abort("#{f}: lien Restaurants du menu introuvable") unless ok

    # Pied de page
    ok = s.sub!(%r{(\n(\s*)<li><a href="restaurants\.html">[^<]*</a></li>)}) { "#{$1}\n#{$2}<li><a href=\"#{LINK}\">#{t[:menu]}</a></li>" }
    abort("#{f}: lien Restaurants du pied de page introuvable") unless ok

    if page == "index"
      ok = s.sub!(%r{(\n(\s*)<button class="tab" data-cat="restaurant"[^\n]*</button>)}) { "#{$1}\n#{$2}<button class=\"tab\" data-cat=\"boulangerie\" aria-pressed=\"false\">#{t[:tab]}</button>" }
      abort("#{f}: onglet Restaurants introuvable") unless ok
      ok = s.sub!(%r{(\n(\s*)<option value="restaurant">[^\n]*</option>)}) { "#{$1}\n#{$2}<option value=\"boulangerie\">#{t[:option]}</option>" }
      abort("#{f}: option restaurant introuvable") unless ok

      cards = BAKERIES.select { |b| HOME.include?(b[0]) }.map do |slug, name, type, arr, quartier, _addr, _metro, text, _chips, _since, photo|
        path, wpage, author, license, caption = photo
        lic = license == "domaine public" ? t[:pd] : license
        q = arr[c] == t[:everywhere] ? t[:everywhere] : quartier[c]
        intro = text[c].split(/(?<=\.)\s/).first
        <<~CARD.chomp
          <article class="place" data-place="#{slug}" data-cat="boulangerie" data-quartier="#{q}" data-budget="1">
                      <div class="place__media">
                        <img src="#{COMMONS}#{path}/960px-#{path.split("/").last}" alt="#{caption[c]}" loading="lazy">
                        <span class="pill pill--light">#{type[c]}</span>
                      </div>
                      <p class="bakery__credit">#{t[:photo]} : <a href="https://commons.wikimedia.org/wiki/#{wpage}" target="_blank" rel="noopener">#{author}, #{lic}</a> · Wikimedia Commons</p>
                      <div class="place__body">
                        <span class="place__meta">#{arr[c]} · #{quartier[c]}</span>
                        <h3><bdi>#{name}</bdi></h3>
                        <p>#{intro}</p>
                        <div class="place__foot">
                          <div class="place__price"><strong>€</strong><span>#{t[:budget]}</span></div>
                          <a href="#{LINK}" class="btn btn--dark btn--sm">#{t[:discover]}</a>
                        </div>
                      </div>
                    </article>
        CARD
      end
      # Après la dernière carte restaurant de la liste
      last = s.rindex('data-cat="restaurant" data-quartier') or abort("#{f}: carte restaurant introuvable")
      at = s.index("</article>", last) + "</article>".length
      s.insert(at, "\n\n          " + cards.join("\n\n          "))
    end

    File.write(f, s)
    puts "#{f}: menu#{page == "index" ? ", onglet, recherche et 4 cartes" : ""}"
  end
end
