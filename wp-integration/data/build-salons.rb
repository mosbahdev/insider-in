# Génère salons.html, en/salons.html et ar/salons.html à partir de salons-2027.rb.
# Les en-têtes et pieds de page sont repris de la page « À visiter » de chaque langue.
# Usage : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-salons.rb  (depuis la racine du projet)

require_relative "salons-2027"
require_relative "salons-articles"

# Libellés des articles dépliables
ART = {
  fr: { read: "Lire l'article", dates: "Dates", venue: "Lieu", access: "Accès", prog: "Programme 2027",
        prog_text: "Le programme détaillé, les tarifs et la billetterie 2027 sont publiés par l'organisateur sur son site officiel.",
        illus: "Photo d'illustration", tbc_suffix: "(dates exactes à confirmer)" },
  en: { read: "Read the article", dates: "Dates", venue: "Venue", access: "Getting there", prog: "2027 programme",
        prog_text: "The detailed 2027 programme, prices and tickets are published by the organiser on its official website.",
        illus: "Illustrative photo", tbc_suffix: "(exact dates to be confirmed)" },
  ar: { read: "اقرأ المقال", dates: "التواريخ", venue: "المكان", access: "الوصول", prog: "برنامج 2027",
        prog_text: "ينشر المنظّم البرنامج المفصّل والأسعار والتذاكر لعام 2027 على موقعه الرسمي.",
        illus: "صورة توضيحية", tbc_suffix: "(التواريخ الدقيقة تُحدَّد لاحقًا)" },
}
LANG_COL = { fr: 1, en: 2, ar: 3 }

def date_text(d, t, a)
  return "#{t[:months][d - 1].capitalize} 2027 #{a[:tbc_suffix]}" if d.is_a?(Integer)
  sd, sm, ed, em = d
  sm == em ? "#{sd}–#{ed} #{t[:months][sm - 1]} 2027" : "#{sd} #{t[:months][sm - 1]} – #{ed} #{t[:months][em - 1]} 2027"
end

L = {
  fr: {
    dir: "", src: "a-visiter.html", title: "Salons et foires 2027 à Paris — GO PARIS",
    desc: "Le calendrier 2027 des salons et foires ouverts au public à Paris : dates, lieux et conseils pour organiser votre séjour.",
    crumb: "Salons 2027", h1: "Salons et foires 2027 à Paris",
    lead: "Agriculture, art, vin, tourisme, sport ou pop culture : tous les grands salons ouverts au public en 2027, mois par mois, pour caler votre voyage au bon moment.",
    see: "Voir le calendrier", tip_link: "Réserver son hôtel",
    head: "Le calendrier 2027.",
    note: "Dates communiquées par les organisateurs et l'Office de tourisme de Paris. Elles peuvent changer : vérifiez sur le site officiel du salon avant de réserver.",
    all: "Tous", cats: { "art" => "Art, design & livres", "food" => "Gastronomie & vins", "leisure" => "Sport, nature & voyage", "life" => "Maison, bien-être & animaux", "tech" => "Auto, aéro & tech", "pop" => "Mode & pop culture" },
    months: %w[janvier février mars avril mai juin juillet août septembre octobre novembre décembre],
    mshort: %w[janv. févr. mars avr. mai juin juil. août sept. oct. nov. déc.],
    tbc: "À confirmer", venue_tbc: "Lieu à confirmer", count: "salons",
    empty: "Aucun salon dans cette catégorie.", reset: "Voir tous les salons",
    tip_title: "Salon en vue ? Réservez votre hôtel tôt.",
    tip_text: "Pendant les grands salons (Agriculture, Rétromobile, VivaTech, Salon du Bourget…), les hôtels autour de la Porte de Versailles et de Villepinte se remplissent vite et les prix grimpent. Réservez dès que vos dates sont fixées.",
    source: "Sources : calendrier des foires et salons de l'Office de tourisme de Paris (Paris je t'aime) et sites des organisateurs, vérifiés le 5 décembre 2026.",
    source_link: "Consulter le calendrier officiel",
    aria_filter: "Filtrer par thème",
  },
  en: {
    dir: "en/", src: "en/a-visiter.html", title: "Paris trade fairs & shows 2027 — GO PARIS",
    desc: "The 2027 calendar of fairs and shows open to the public in Paris: dates, venues and tips to plan your stay.",
    crumb: "Fairs 2027", h1: "Paris fairs & shows in 2027",
    lead: "Farming, art, wine, travel, sport or pop culture: every major show open to the public in 2027, month by month, so you can time your trip just right.",
    see: "See the calendar", tip_link: "Book a hotel",
    head: "The 2027 calendar.",
    note: "Dates provided by the organisers and the Paris tourist office. They may change: check the show's official website before you book.",
    all: "All", cats: { "art" => "Art, design & books", "food" => "Food & wine", "leisure" => "Sport, nature & travel", "life" => "Home, wellbeing & pets", "tech" => "Cars, aerospace & tech", "pop" => "Fashion & pop culture" },
    months: %w[January February March April May June July August September October November December],
    mshort: %w[Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec],
    tbc: "TBC", venue_tbc: "Venue to be confirmed", count: "shows",
    empty: "No show in this category.", reset: "Show all fairs",
    tip_title: "Coming for a show? Book your hotel early.",
    tip_text: "During the big shows (Agriculture, Rétromobile, VivaTech, the Paris Air Show…), hotels around Porte de Versailles and Villepinte fill up fast and prices climb. Book as soon as your dates are set.",
    source: "Sources: Paris tourist office (Paris je t'aime) calendar of fairs and shows and the organisers' websites, checked 5 December 2026.",
    source_link: "See the official calendar",
    aria_filter: "Filter by theme",
  },
  ar: {
    dir: "ar/", src: "ar/a-visiter.html", title: "معارض باريس 2027 — GO PARIS",
    desc: "تقويم 2027 للمعارض المفتوحة للجمهور في باريس: التواريخ والأماكن ونصائح لتنظيم إقامتك.",
    crumb: "معارض 2027", h1: "معارض باريس في 2027",
    lead: "زراعة وفن ونبيذ وسياحة ورياضة وثقافة شعبية: كل المعارض الكبرى المفتوحة للجمهور في 2027، شهرًا بشهر، لتختار الوقت المناسب لرحلتك.",
    see: "شاهد التقويم", tip_link: "احجز فندقك",
    head: "تقويم 2027.",
    note: "تواريخ قدّمها المنظّمون لمكتب السياحة في باريس، وقد تتغيّر: تحقّق من الموقع الرسمي للمعرض قبل الحجز.",
    all: "الكل", cats: { "art" => "فن وتصميم وكتب", "food" => "طعام ونبيذ", "leisure" => "رياضة وطبيعة وسفر", "life" => "منزل وعافية وحيوانات", "tech" => "سيارات وطيران وتقنية", "pop" => "موضة وثقافة شعبية" },
    months: %w[يناير فبراير مارس أبريل مايو يونيو يوليو أغسطس سبتمبر أكتوبر نوفمبر ديسمبر],
    mshort: %w[يناير فبراير مارس أبريل مايو يونيو يوليو أغسطس سبتمبر أكتوبر نوفمبر ديسمبر],
    tbc: "يُحدَّد لاحقًا", venue_tbc: "المكان يُحدَّد لاحقًا", count: "معرضًا",
    empty: "لا يوجد معرض في هذه الفئة.", reset: "عرض كل المعارض",
    tip_title: "قادم من أجل معرض؟ احجز فندقك مبكرًا.",
    tip_text: "خلال المعارض الكبرى (الزراعة، ريتروموبيل، فيفاتك، معرض لو بورجيه للطيران…) تمتلئ الفنادق القريبة من بورت دو فرساي وفيلبانت بسرعة وترتفع الأسعار. احجز فور تحديد تواريخك.",
    source: "المصادر: تقويم المعارض لمكتب السياحة في باريس (Paris je t'aime) والمواقع الرسمية للمنظّمين، تم التحقق منها في 5 ديسمبر 2026.",
    source_link: "اطّلع على التقويم الرسمي",
    aria_filter: "التصفية حسب الموضوع",
  },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
ARROW = '<svg class="flip" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg>'
SOURCE_URL = "https://parisjetaime.com/article/calendrier-foires-salons-paris-a674"

def esc(s)
  s.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;")
end

def date_box(d, t)
  return %(<div class="fair__date is-tbc"><strong>#{t[:mshort][d - 1]}</strong><span>#{t[:tbc]}</span></div>) if d.is_a?(Integer)
  sd, sm, ed, em = d
  # En arabe (droite à gauche) : chiffres forcés de gauche à droite, tiret simple entre les mois
  rtl = t[:dir] == "ar/"
  sep = rtl ? " – " : " → "
  days = sm == em ? "#{sd}–#{ed}" : "#{sd}#{rtl ? "–" : " → "}#{ed}"
  span = sm == em ? t[:mshort][sm - 1] : "#{t[:mshort][sm - 1]}#{sep}#{t[:mshort][em - 1]}"
  %(<div class="fair__date"><strong dir="ltr">#{days}</strong><span>#{span}</span></div>)
end

def month_of(d)
  d.is_a?(Integer) ? d : d[1]
end

L.each do |lang, t|
  src = File.read(t[:src], encoding: "utf-8")
  out = src.dup

  # <head> : titre, description, liens de langue
  out.sub!(%r{<title>.*?</title>}, "<title>#{esc(t[:title])}</title>")
  out.sub!(%r{<meta name="description" content="[^"]*">}, %(<meta name="description" content="#{esc(t[:desc])}">))
  out.gsub!(%r{(<link rel="alternate" hreflang="[a-z]+" href="[^"]*?)a-visiter\.html">}) { "#{$1}salons.html\">" }

  # Sélecteur de langue → cette page ; plus de lien actif dans le menu
  out.sub!(%r{<nav class="lang".*?</nav>}m) { |m| m.gsub("a-visiter.html", "salons.html") }
  out.sub!(%r{<a href="a-visiter\.html" aria-current="page">}, '<a href="a-visiter.html">')

  # Image du hero : photo combinée des trois grands parcs des expositions (Wikimedia Commons)
  trio_label = {
    fr: ["Les parcs des expositions de Paris : Porte de Versailles, Porte Maillot et Villepinte", "Photos"],
    en: ["Paris exhibition centres: Porte de Versailles, Porte Maillot and Villepinte", "Photos"],
    ar: ["مراكز المعارض في باريس: بورت دو فرساي وبورت مايو وفيلبانت", "الصور"],
  }[lang]
  trio_names = {
    fr: [["Porte de Versailles", "Paris Expo"], ["Porte Maillot", "Palais des Congrès"], ["Villepinte", "Paris Nord"]],
    en: [["Porte de Versailles", "Paris Expo"], ["Porte Maillot", "Palais des Congrès"], ["Villepinte", "Paris Nord"]],
    ar: [["بورت دو فرساي", "باريس إكسبو"], ["بورت مايو", "قصر المؤتمرات"], ["فيلبانت", "باريس نور"]],
  }[lang]
  trio_imgs = [
    "https://upload.wikimedia.org/wikipedia/commons/thumb/9/96/Paris_-_Parc_des_expositions_de_la_porte_de_Versailles_-_19_April_2015.jpg/960px-Paris_-_Parc_des_expositions_de_la_porte_de_Versailles_-_19_April_2015.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/thumb/4/47/Paris_75017_Concorde-Lafayette_from_the_Arc_de_Triomphe_2010-04-18.jpg/1280px-Paris_75017_Concorde-Lafayette_from_the_Arc_de_Triomphe_2010-04-18.jpg",
    "https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/Parc_Expositions_Paris_Nord_Villepinte_-_Villepinte_%28FR93%29_-_2024-08-01_-_1.jpg/1280px-Parc_Expositions_Paris_Nord_Villepinte_-_Villepinte_%28FR93%29_-_2024-08-01_-_1.jpg",
  ]
  figs = trio_imgs.each_with_index.map do |u, i|
    %(<figure><img src="#{u}" alt="" #{i.zero? ? 'fetchpriority="high"' : 'loading="lazy"'}><figcaption><strong>#{trio_names[i][0]}</strong><small>#{trio_names[i][1]}</small></figcaption></figure>)
  end
  trio = <<~HTML.chomp
    <div class="hero__img hero__trio" role="img" aria-label="#{esc(trio_label[0])}">
            #{figs.join("\n        ")}
          </div>
          <p class="hero__credit">#{trio_label[1]} : Fred Romero (CC BY 2.0), Erik Drost (CC BY 2.0), Chabe01 (CC BY-SA 4.0) · Wikimedia Commons</p>
  HTML
  out.sub!(%r{<img class="hero__img"\s+src="https://images\.unsplash\.com/photo-1524396309943-e03f5249f002[^"]*"\s+alt="[^"]*">}m) { trio }

  # Texte du hero
  crumbs_home = out[%r{<nav class="crumbs".*?<a href="index\.html">([^<]*)</a>}m, 1]
  hero = <<~HTML.chomp
    <div class="hero__text">
                <nav class="crumbs" aria-label="#{lang == :ar ? "مسار التنقل" : lang == :en ? "Breadcrumb" : "Fil d'Ariane"}">
                  <a href="index.html">#{crumbs_home}</a>
                  <span aria-hidden="true">/</span>
                  <span aria-current="page">#{t[:crumb]}</span>
                </nav>
                <h1>#{esc(t[:h1])}</h1>
                <p class="hero__lead">#{esc(t[:lead])}</p>
                <div class="hero__actions">
                  <a href="#calendrier" class="btn btn--light">#{t[:see]}</a>
                  <a href="hotels.html" class="hero__link">#{t[:tip_link]}
                    #{ARROW}
                  </a>
                </div>
              </div>
  HTML
  ok = out.sub!(%r{<div class="hero__text">.*?\n    </section>}m) { "#{hero}\n        </div>\n      </div>\n    </section>" }
  abort "#{t[:src]}: hero introuvable" unless ok

  # Barre de recherche supprimée (pas de recherche sur cette page)
  out.sub!(%r{\s*<!-- =+ (RECHERCHE|SEARCH|البحث) =+ -->.*?(?=\s*<main>)}m, "")

  # Contenu principal
  tabs = [%(<button class="tab" data-cat="all" aria-pressed="true">#{t[:all]}</button>)] +
         t[:cats].map { |k, v| %(<button class="tab" data-cat="#{k}" aria-pressed="false">#{v}</button>) }

  months = SALONS_2027.group_by { |s| month_of(s[1]) }.sort.map do |m, list|
    items = list.map do |name, d, venue, cat|
      v = venue ? esc(venue) : t[:venue_tbc]
      a = ART[lang]
      photo, *texts = ARTICLES.fetch(name)
      text = texts[LANG_COL[lang] - 1]
      access = venue && ACCESS[venue] ? ACCESS[venue][LANG_COL[lang] - 1] : nil
      access_row = access ? %(<div><dt>#{a[:access]}</dt><dd><bdi>#{esc(access)}</bdi></dd></div>) : ""
      article = <<~ART.chomp
                        <details class="fair-article">
                          <summary>#{a[:read]}</summary>
                          <div class="fair-article__inner">
                            <figure>
                              <img src="https://images.unsplash.com/photo-#{photo}?auto=format&fit=crop&w=900&q=75" alt="" loading="lazy">
                              <figcaption>#{a[:illus]} · Unsplash</figcaption>
                            </figure>
                            <p>#{esc(text)}</p>
                            <dl>
                              <div><dt>#{a[:dates]}</dt><dd>#{date_text(d, t, a)}</dd></div>
                              <div><dt>#{a[:venue]}</dt><dd><bdi>#{v}</bdi></dd></div>
                              #{access_row}
                              <div><dt>#{a[:prog]}</dt><dd>#{a[:prog_text]}</dd></div>
                            </dl>
                          </div>
                        </details>
      ART
      <<~LI.chomp
                    <li class="fair" data-cat="#{cat}">
                      #{date_box(d, t)}
                      <div class="fair__body">
                        <h3><bdi>#{esc(name)}</bdi></h3>
                        <p class="fair__venue">#{PIN}<bdi>#{v}</bdi></p>
      #{article}
                      </div>
                      <span class="fair__cat">#{t[:cats][cat]}</span>
                    </li>
      LI
    end
    <<~MONTH.chomp
                <section class="fair-month reveal" aria-labelledby="mois-#{m}">
                  <h3 class="fair-month__title" id="mois-#{m}">#{t[:months][m - 1].capitalize} 2027</h3>
                  <ul class="fair-list">
      #{items.join("\n")}
                  </ul>
                </section>
    MONTH
  end

  main = <<~HTML
    <main>

        <!-- ============ CALENDRIER 2027 ============ -->
        <section class="section" id="calendrier">
          <div class="wrap">
            <div class="head reveal">
              <h2 class="h2">#{t[:head]}</h2>
              <p class="muted head__note">#{t[:note]}</p>
            </div>

            <div class="tabs" role="group" aria-label="#{t[:aria_filter]}">
              #{tabs.join("\n          ")}
            </div>
            <p class="fair-count"><strong id="fair-count">#{SALONS_2027.size}</strong> #{t[:count]}</p>

            <div class="fair-months">
    #{months.join("\n")}
            </div>

            <div class="empty" id="empty" hidden>
              <p>#{t[:empty]}</p>
              <button class="btn btn--outline btn--sm" id="reset-filters">#{t[:reset]}</button>
            </div>

            <p class="fair-source">#{t[:source]} <a href="#{SOURCE_URL}" target="_blank" rel="noopener">#{t[:source_link]}</a></p>
          </div>
        </section>

        <!-- ============ CONSEIL HÔTEL ============ -->
        <section class="wrap" style="padding-bottom: clamp(72px, 9vw, 120px);">
          <div class="cta reveal">
            <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=2200&q=80" alt="" loading="lazy">
            <div class="cta__inner">
              <h2>#{t[:tip_title]}</h2>
              <div class="cta__side">
                <p>#{t[:tip_text]}</p>
                <div>
                  <a href="hotels.html" class="btn btn--light">#{t[:tip_link]}</a>
                </div>
              </div>
            </div>
          </div>
        </section>

      </main>
  HTML
  out.sub!(%r{<main>.*?</main>\n}m, main)

  dest = "#{t[:dir]}salons.html"
  File.write(dest, out)
  puts "#{dest}: #{SALONS_2027.size} salons, #{months.size} mois"
end
