# Génère reserver.html, en/reserver.html et ar/reserver.html à partir de catalogue.rb.
# En-têtes et pieds de page repris de la page « À visiter » de chaque langue.
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-reserver.rb

require_relative "catalogue"
require "erb"

L = {
  fr: {
    dir: "", src: "a-visiter.html", col: 1, title: "Réserver vos billets et visites à Paris — insider in",
    desc: "Musées, croisières, cabarets, excursions, transferts aéroport : demandez votre réservation à notre conciergerie.",
    crumb: "Réserver", h1: "Réservez vos visites avec nous",
    lead: "Musées, croisières, cabarets, excursions ou transferts depuis l'aéroport : choisissez ce qui vous fait envie, on s'occupe de la réservation.",
    see: "Voir les prestations", how_link: "Comment ça marche",
    head: "Tout ce que nous pouvons réserver pour vous.",
    note: "Cliquez sur une prestation pour nous envoyer une demande. Nous vérifions la disponibilité et vous confirmons le tarif avant toute réservation.",
    all: "Tout", count: "prestations", ask: "Demander", aria_filter: "Filtrer par catégorie",
    empty: "Aucune prestation dans cette catégorie.", reset: "Voir toutes les prestations",
    cats: { "musees" => "Musées & monuments", "croisieres" => "Croisières", "transport" => "Bus & vélo", "guidees" => "Visites guidées",
            "excursions" => "Excursions", "shows" => "Cabarets & dîners", "parcs" => "Parcs & zoos", "aeroport" => "Aéroport", "services" => "Services" },
    how_title: "Comment ça marche ?",
    steps: [["Choisissez", "Cliquez sur la prestation qui vous intéresse : votre demande est préparée automatiquement."],
            ["Envoyez votre demande", "Indiquez vos dates et le nombre de personnes dans le formulaire de contact."],
            ["Recevez la confirmation", "Nous vérifions la disponibilité et vous confirmons le tarif avant de réserver."]],
    policy: "Une fois réservés, les billets ne sont ni échangeables ni remboursables. Vérifiez bien vos dates avant de confirmer.",
    prefill: "Je souhaite réserver : ",
  },
  en: {
    dir: "en/", src: "en/a-visiter.html", col: 2, title: "Book tickets and tours in Paris — insider in",
    desc: "Museums, cruises, cabarets, day trips, airport transfers: send your booking request to our concierge.",
    crumb: "Book", h1: "Book your Paris experiences with us",
    lead: "Museums, cruises, cabarets, day trips or airport transfers: pick what you fancy and we'll take care of the booking.",
    see: "See what we offer", how_link: "How it works",
    head: "Everything we can book for you.",
    note: "Click an experience to send us a request. We check availability and confirm the price before booking anything.",
    all: "All", count: "experiences", ask: "Request", aria_filter: "Filter by category",
    empty: "Nothing in this category.", reset: "Show everything",
    cats: { "musees" => "Museums & landmarks", "croisieres" => "Cruises", "transport" => "Bus & bike", "guidees" => "Guided tours",
            "excursions" => "Day trips", "shows" => "Cabarets & dining", "parcs" => "Parks & zoos", "aeroport" => "Airport", "services" => "Services" },
    how_title: "How does it work?",
    steps: [["Choose", "Click the experience you like: your request is prepared automatically."],
            ["Send your request", "Add your dates and the number of people in the contact form."],
            ["Get confirmation", "We check availability and confirm the price before booking."]],
    policy: "Once booked, tickets can't be exchanged or refunded. Please double-check your dates before confirming.",
    prefill: "I would like to book: ",
  },
  ar: {
    dir: "ar/", src: "ar/a-visiter.html", col: 3, title: "احجز تذاكرك وجولاتك في باريس — insider in",
    desc: "متاحف ورحلات نهرية وعروض كباريه ورحلات خارج باريس ونقل من المطار: أرسل طلب الحجز إلى خدمة الكونسيرج لدينا.",
    crumb: "احجز", h1: "احجز تجاربك في باريس معنا",
    lead: "متاحف ورحلات نهرية وعروض كباريه ورحلات خارج باريس أو نقل من المطار: اختر ما يعجبك ونحن نتولّى الحجز.",
    see: "شاهد الخدمات", how_link: "كيف يعمل الحجز",
    head: "كل ما يمكننا حجزه لك.",
    note: "اضغط على خدمة لترسل لنا طلبًا. نتحقق من التوفّر ونؤكد لك السعر قبل أي حجز.",
    all: "الكل", count: "خدمة", ask: "اطلب", aria_filter: "التصفية حسب الفئة",
    empty: "لا توجد خدمات في هذه الفئة.", reset: "عرض كل الخدمات",
    cats: { "musees" => "متاحف ومعالم", "croisieres" => "رحلات نهرية", "transport" => "حافلات ودراجات", "guidees" => "جولات مع مرشد",
            "excursions" => "رحلات خارج باريس", "shows" => "كباريه وعشاء", "parcs" => "حدائق ترفيه وحيوانات", "aeroport" => "المطار", "services" => "خدمات" },
    how_title: "كيف يعمل الحجز؟",
    steps: [["اختر", "اضغط على الخدمة التي تهمّك: يُجهَّز طلبك تلقائيًا."],
            ["أرسل طلبك", "أضف تواريخك وعدد الأشخاص في نموذج التواصل."],
            ["استلم التأكيد", "نتحقق من التوفّر ونؤكد لك السعر قبل الحجز."]],
    policy: "بعد الحجز، لا يمكن استبدال التذاكر أو استرداد ثمنها. تأكّد من تواريخك قبل التأكيد.",
    prefill: "أرغب في حجز: ",
  },
}

ARROW = '<svg class="flip" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg>'

def esc(s)
  s.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;").gsub('"', "&quot;")
end

L.each do |lang, t|
  src = File.read(t[:src], encoding: "utf-8")
  out = src.dup

  out.sub!(%r{<title>.*?</title>}, "<title>#{esc(t[:title])}</title>")
  out.sub!(%r{<meta name="description" content="[^"]*">}, %(<meta name="description" content="#{esc(t[:desc])}">))
  out.gsub!(%r{(<link rel="alternate" hreflang="[a-z]+" href="[^"]*?)a-visiter\.html">}) { "#{$1}reserver.html\">" }
  out.sub!(%r{<nav class="lang".*?</nav>}m) { |m| m.gsub("a-visiter.html", "reserver.html") }
  out.sub!(%r{<a href="a-visiter\.html" aria-current="page">}, '<a href="a-visiter.html">')
  out.sub!(%r{<a href="reserver\.html">}, '<a href="reserver.html" aria-current="page">')

  out.sub!(%r{src="https://images\.unsplash\.com/photo-1524396309943-e03f5249f002[^"]*"\s+alt="[^"]*"}m,
           %(src="https://images.unsplash.com/photo-1499856871958-5b9627545d1a?auto=format&fit=crop&w=2400&q=80"\n           alt="#{lang == :fr ? "Le pont Alexandre III illuminé à la tombée de la nuit" : lang == :en ? "The Pont Alexandre III lit up at nightfall" : "جسر ألكسندر الثالث مضاءً عند الغروب"}"))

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
                  <a href="#prestations" class="btn btn--light">#{t[:see]}</a>
                  <a href="#comment" class="hero__link">#{t[:how_link]}
                    #{ARROW.sub('width="14" height="14"', 'width="16" height="16"')}
                  </a>
                </div>
              </div>
  HTML
  ok = out.sub!(%r{<div class="hero__text">.*?\n    </section>}m) { "#{hero}\n        </div>\n      </div>\n    </section>" }
  abort "#{t[:src]}: hero introuvable" unless ok
  out.sub!(%r{\s*<!-- =+ (RECHERCHE|SEARCH|البحث) =+ -->.*?(?=\s*<main>)}m, "")

  tabs = [%(<button class="tab" data-cat="all" aria-pressed="true">#{t[:all]}</button>)] +
         t[:cats].map { |k, v| %(<button class="tab" data-cat="#{k}" aria-pressed="false">#{v}</button>) }

  groups = CATALOGUE.group_by(&:first).map do |cat, list|
    items = list.map do |row|
      name = row[t[:col]]
      fr_name = row[1]
      href = "index.html?offre=#{ERB::Util.url_encode(name)}#contact"
      <<~LI.chomp
                    <li class="fair offer" data-cat="#{cat}">
                      <a class="offer__link" href="#{href}" data-offre="#{esc(fr_name)}">
                        <span class="offer__name"><bdi>#{esc(name)}</bdi></span>
                        <span class="offer__cta">#{t[:ask]} #{ARROW}</span>
                      </a>
                    </li>
      LI
    end
    <<~GROUP.chomp
                <section class="fair-month reveal" aria-labelledby="cat-#{cat}">
                  <h3 class="fair-month__title" id="cat-#{cat}">#{t[:cats][cat]} <span class="offer-count">#{list.size}</span></h3>
                  <ul class="offer-list">
      #{items.join("\n")}
                  </ul>
                </section>
    GROUP
  end

  steps = t[:steps].each_with_index.map do |(h, p), i|
    %(          <li class="step"><span class="step__num">#{i + 1}</span><div><h3>#{h}</h3><p>#{p}</p></div></li>)
  end

  main = <<~HTML
    <main>

        <!-- ============ PRESTATIONS ============ -->
        <section class="section" id="prestations">
          <div class="wrap">
            <div class="head reveal">
              <h2 class="h2">#{t[:head]}</h2>
              <p class="muted head__note">#{t[:note]}</p>
            </div>

            <div class="tabs" role="group" aria-label="#{t[:aria_filter]}">
              #{tabs.join("\n          ")}
            </div>
            <p class="fair-count"><strong id="fair-count">#{CATALOGUE.size}</strong> #{t[:count]}</p>

            <div class="fair-months">
    #{groups.join("\n")}
            </div>

            <div class="empty" id="empty" hidden>
              <p>#{t[:empty]}</p>
              <button class="btn btn--outline btn--sm" id="reset-filters">#{t[:reset]}</button>
            </div>
          </div>
        </section>

        <!-- ============ COMMENT ÇA MARCHE ============ -->
        <section class="section stories-bg" id="comment">
          <div class="wrap">
            <div class="head reveal">
              <h2 class="h2">#{t[:how_title]}</h2>
            </div>
            <ol class="steps reveal">
    #{steps.join("\n")}
            </ol>
            <p class="steps__policy reveal">#{t[:policy]}</p>
          </div>
        </section>

      </main>
  HTML
  out.sub!(%r{<main>.*?</main>\n}m, main)

  dest = "#{t[:dir]}reserver.html"
  File.write(dest, out)
  puts "#{dest}: #{CATALOGUE.size} prestations, #{groups.size} catégories"
end
