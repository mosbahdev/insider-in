# Génère concerts.html, en/concerts.html et ar/concerts.html à partir de concerts-data.rb.
# Les en-têtes et pieds de page sont repris de la page « À visiter » de chaque langue (comme build-salons.rb).
# Usage : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/build-concerts.rb  (depuis la racine du projet)
# Ensuite : build-accueil.rb (barre d'onglets, identité, cache).

require "date"
require_relative "concerts-data"
require_relative "concerts-info"
require "json"

# Photos d'artistes : Wikimedia Commons (licences libres), choisies par concerts-photos.json
# { "artiste" => { "thumb" => URL vignette, "page" => page Commons, "author" => auteur, "license" => licence } }
PHOTOS = JSON.parse(File.read(File.join(__dir__, "concerts-photos.json"), encoding: "utf-8"))

# Salles : [nom FR/EN, nom AR, site officiel ou nil, filtre]
VENUES = {
  "olympia"  => ["Olympia", "الأولمبيا", "https://www.olympiahall.com/", "olympia"],
  "bercy"    => ["Accor Arena (Bercy)", "أكور أرينا (بيرسي)", "https://www.accorarena.com/", "bercy"],
  "pdla"     => ["Paris La Défense Arena", "باريس لا ديفانس أرينا", "https://www.parisladefense-arena.com/", "pdla"],
  "zenith"   => ["Zénith de Paris", "زينيت باريس", "https://www.zenith-paris.com/", "zenith"],
  "dome"     => ["Dôme de Paris", "قبة باريس", nil, "dome"],
  "sdf"      => ["Stade de France", "ستاد دو فرانس", "https://www.stadefrance.com/", "sdf"],
  "chapelle" => ["Arena Porte de la Chapelle", "أرينا بورت دو لا شابيل", nil, "autres"],
  "seine"    => ["La Seine Musicale", "لا سين ميوزيكال", "https://www.laseinemusicale.com/", "autres"],
  "casino"   => ["Casino de Paris", "كازينو دو باري", "https://www.casinodeparis.fr/", "autres"],
  "pleyel"   => ["Salle Pleyel", "قاعة بلييل", "https://www.sallepleyel.com/", "autres"],
  "rex"      => ["Grand Rex", "غران ريكس", "https://www.legrandrex.com/", "autres"],
}

HERO_IMG = "https://upload.wikimedia.org/wikipedia/commons/thumb/9/97/Olympia%2C_28_Boulevard_des_Capucines_-_Paris_%283769633929%29.jpg/1280px-Olympia%2C_28_Boulevard_des_Capucines_-_Paris_%283769633929%29.jpg"
SOURCE_URL = "https://www.sortiraparis.com/scenes/concert-musique"

L = {
  fr: {
    dir: "", src: "a-visiter.html", title: "Concerts à Paris 2026-2027 : Olympia, Bercy, La Défense Arena… — GO PARIS",
    desc: "Les grands concerts à Paris de décembre 2026 à décembre 2027 : artistes, dates et salles (Olympia, Accor Arena, Paris La Défense Arena, Zénith, Dôme de Paris, Stade de France…).",
    crumb: "Concerts", h1: "Les grands concerts à Paris",
    lead: "Olympia, Accor Arena, Paris La Défense Arena, Zénith, Dôme de Paris, Stade de France… Tous les artistes attendus de décembre 2026 à décembre 2027, mois par mois.",
    see: "Voir les concerts", tip_link: "Réserver son hôtel",
    head: "Le programme des salles.",
    note: "Dates annoncées par les salles et les tourneurs. Elles peuvent changer (report, date ajoutée) : vérifiez sur le site officiel de la salle avant d'acheter vos billets.",
    all: "Toutes les salles", autres: "Autres salles", arabes: "Artistes arabes",
    months: %w[janvier février mars avril mai juin juillet août septembre octobre novembre décembre],
    mshort: %w[janv. févr. mars avr. mai juin juil. août sept. oct. nov. déc.],
    and: "et", from: "du", to: "au", tbc: "dates à préciser", dates: "Dates", site: "Site de la salle", n_dates: "%d dates",
    count: "concerts", empty: "Aucun concert dans cette salle.", reset: "Voir tous les concerts",
    tip_title: "Un concert à Paris ? Réservez votre hôtel tôt.",
    tip_text: "Les soirs de grands concerts (Stade de France, La Défense Arena, Bercy), les hôtels proches se remplissent vite. Réservez dès que vous avez vos billets, et pensez au dernier métro ou RER pour le retour.",
    source: "Source : guides mensuels « Concerts à Paris » de Sortir à Paris, relevés le 11 décembre 2026.",
    source_link: "Voir les guides", credits: "Crédits photos (Wikimedia Commons)", aria_filter: "Filtrer par salle", credit: "Photo : l'Olympia, Elliott Brown (CC BY 2.0) · Wikimedia Commons",
    hero_alt: "La façade de l'Olympia, boulevard des Capucines",
  },
  en: {
    dir: "en/", src: "en/a-visiter.html", title: "Paris concerts 2026-2027: Olympia, Bercy, La Défense Arena… — GO PARIS",
    desc: "Major concerts in Paris from December 2026 to December 2027: artists, dates and venues (Olympia, Accor Arena, Paris La Défense Arena, Zénith, Dôme de Paris, Stade de France…).",
    crumb: "Concerts", h1: "Big concerts in Paris",
    lead: "Olympia, Accor Arena, Paris La Défense Arena, Zénith, Dôme de Paris, Stade de France… Every artist coming from December 2026 to December 2027, month by month.",
    see: "See the concerts", tip_link: "Book a hotel",
    head: "What's on at the venues.",
    note: "Dates announced by the venues and promoters. They can change (postponed, extra date): check the venue's official website before buying tickets.",
    all: "All venues", autres: "Other venues", arabes: "Arab artists",
    months: %w[January February March April May June July August September October November December],
    mshort: %w[Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec],
    and: "and", from: "from", to: "to", tbc: "dates TBC", dates: "Dates", site: "Venue website", n_dates: "%d dates",
    count: "concerts", empty: "No concert at this venue.", reset: "Show all concerts",
    tip_title: "Coming for a concert? Book your hotel early.",
    tip_text: "On big concert nights (Stade de France, La Défense Arena, Bercy), nearby hotels fill up fast. Book as soon as you have your tickets, and check the last metro or RER for the way back.",
    source: "Source: Sortir à Paris monthly “Concerts in Paris” guides, checked 11 December 2026.",
    source_link: "See the guides", credits: "Photo credits (Wikimedia Commons)", aria_filter: "Filter by venue", credit: "Photo: the Olympia, Elliott Brown (CC BY 2.0) · Wikimedia Commons",
    hero_alt: "The Olympia's façade on Boulevard des Capucines",
  },
  ar: {
    dir: "ar/", src: "ar/a-visiter.html", title: "حفلات باريس 2026-2027: الأولمبيا، بيرسي، لا ديفانس أرينا… — GO PARIS",
    desc: "أكبر الحفلات الموسيقية في باريس من ديسمبر 2026 إلى ديسمبر 2027: الفنانون والتواريخ والقاعات (الأولمبيا، أكور أرينا، باريس لا ديفانس أرينا، زينيت، قبة باريس، ستاد دو فرانس…).",
    crumb: "حفلات", h1: "الحفلات الكبرى في باريس",
    lead: "الأولمبيا وأكور أرينا وباريس لا ديفانس أرينا وزينيت وقبة باريس وستاد دو فرانس… كل الفنانين المنتظرين من ديسمبر 2026 إلى ديسمبر 2027، شهرًا بشهر.",
    see: "شاهد الحفلات", tip_link: "احجز فندقك",
    head: "برنامج القاعات.",
    note: "تواريخ أعلنتها القاعات ومنظّمو الجولات، وقد تتغيّر (تأجيل أو موعد إضافي): تحقّق من الموقع الرسمي للقاعة قبل شراء التذاكر.",
    all: "كل القاعات", autres: "قاعات أخرى", arabes: "فنانون عرب",
    months: %w[يناير فبراير مارس أبريل مايو يونيو يوليو أغسطس سبتمبر أكتوبر نوفمبر ديسمبر],
    mshort: %w[يناير فبراير مارس أبريل مايو يونيو يوليو أغسطس سبتمبر أكتوبر نوفمبر ديسمبر],
    and: "و", from: "من", to: "إلى", tbc: "التواريخ تُحدَّد لاحقًا", dates: "التواريخ", site: "موقع القاعة", n_dates: "%d مواعيد",
    count: "حفلة", empty: "لا توجد حفلات في هذه القاعة.", reset: "عرض كل الحفلات",
    tip_title: "قادم من أجل حفلة؟ احجز فندقك مبكرًا.",
    tip_text: "في ليالي الحفلات الكبرى (ستاد دو فرانس، لا ديفانس أرينا، بيرسي) تمتلئ الفنادق القريبة بسرعة. احجز فور حصولك على التذاكر، وتحقّق من موعد آخر مترو أو قطار RER للعودة.",
    source: "المصدر: الأدلة الشهرية «حفلات في باريس» لموقع Sortir à Paris، تم التحقق منها في 11 ديسمبر 2026.",
    source_link: "اطّلع على الأدلة", credits: "مصادر الصور (ويكيميديا كومنز)", aria_filter: "التصفية حسب القاعة", credit: "الصورة: الأولمبيا، Elliott Brown (CC BY 2.0) · ويكيميديا كومنز",
    hero_alt: "واجهة الأولمبيا في جادة الكابوسين",
  },
}

PIN = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21Z"/><circle cx="12" cy="9.5" r="2.5"/></svg>'
MIC = '<svg width="34" height="34" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="2" width="6" height="12" rx="3"/><path d="M5 10a7 7 0 0 0 14 0M12 17v4M8 21h8"/></svg>'
ARROW = '<svg class="flip" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg>'

def esc(s) = s.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;").gsub('"', "&quot;")

def first_month(d) = d.is_a?(String) ? d[0, 7] : d.first[0, 7]

# Texte complet des dates : « 15 et 16 décembre 2026 », « du 9 au 28 décembre 2026 », « 16 et 17 déc. 2026, 9 et 10 nov. 2027 »
def dates_text(d, series, t)
  return "#{t[:months][d[5, 2].to_i - 1].capitalize} #{d[0, 4]} (#{t[:tbc]})" if d.is_a?(String)
  ds = d.map { |s| Date.parse(s) }
  return "#{t[:from]} #{ds[0].day} #{t[:months][ds[0].month - 1]} #{t[:to]} #{ds[1].day} #{t[:months][ds[1].month - 1]} #{ds[1].year}" if series
  ds.group_by { |x| [x.year, x.month] }.map do |(y, m), xs|
    days = xs.map(&:day)
    list = days.size == 1 ? days[0].to_s : "#{days[0..-2].join(", ")} #{t[:and]} #{days[-1]}"
    "#{list} #{t[:months][m - 1]} #{y}"
  end.join(" · ")
end

def date_box(d, series, t)
  return %(<div class="fair__date is-tbc"><strong>#{t[:mshort][d[5, 2].to_i - 1]}</strong><span>#{d[0, 4]}</span></div>) if d.is_a?(String)
  ds = d.map { |s| Date.parse(s) }
  same = ds.all? { |x| x.month == ds[0].month && x.year == ds[0].year }
  if series
    big = "#{ds[0].day}–#{ds[1].day}"
  elsif same && ds.size <= 3
    big = ds.map(&:day).join(" · ")
  else
    big = ds[0].day.to_s
  end
  small = same ? t[:mshort][ds[0].month - 1] : "#{t[:mshort][ds[0].month - 1]} +"
  %(<div class="fair__date"><strong dir="ltr">#{big}</strong><span>#{small}</span></div>)
end

L.each do |lang, t|
  src = File.read(t[:src], encoding: "utf-8")
  out = src.dup

  out.sub!(%r{<title>.*?</title>}, "<title>#{esc(t[:title])}</title>")
  out.sub!(%r{<meta name="description" content="[^"]*">}, %(<meta name="description" content="#{esc(t[:desc])}">))
  out.gsub!(%r{(<link rel="alternate" hreflang="[a-z]+" href="[^"]*?)a-visiter\.html">}) { "#{$1}concerts.html\">" }
  out.sub!(%r{<nav class="lang".*?</nav>}m) { |m| m.gsub("a-visiter.html", "concerts.html") }
  out.sub!(%r{<a href="a-visiter\.html" aria-current="page">}, '<a href="a-visiter.html">')

  # Photo du hero : l'Olympia
  hero_img = %(<img class="hero__img" src="#{HERO_IMG}" alt="#{esc(t[:hero_alt])}" fetchpriority="high">\n          <p class="hero__credit">#{esc(t[:credit])}</p>)
  ok = out.sub!(%r{<img class="hero__img"\s+src="[^"]*"\s+alt="[^"]*"[^>]*>}m) { hero_img }
  abort "#{t[:src]}: image du hero introuvable" unless ok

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
                  <a href="#concerts" class="btn btn--light">#{t[:see]}</a>
                  <a href="hotels.html" class="hero__link">#{t[:tip_link]}
                    #{ARROW}
                  </a>
                </div>
              </div>
  HTML
  ok = out.sub!(%r{<div class="hero__text">.*?\n    </section>}m) { "#{hero}\n        </div>\n      </div>\n    </section>" }
  abort "#{t[:src]}: hero introuvable" unless ok
  out.sub!(%r{\s*<!-- =+ (RECHERCHE|SEARCH|البحث) =+ -->.*?(?=\s*<main>)}m, "")

  filters = VENUES.values.map { |v| v[3] }.uniq
  tabs = [%(<button class="tab" data-cat="all" aria-pressed="true">#{t[:all]}</button>),
          %(<button class="tab" data-cat="arabes" aria-pressed="false">#{t[:arabes]}</button>)] +
         filters.map do |f|
           label = f == "autres" ? t[:autres] : VENUES.values.find { |v| v[3] == f }[lang == :ar ? 1 : 0]
           %(<button class="tab" data-cat="#{f}" aria-pressed="false">#{esc(label)}</button>)
         end

  months = CONCERTS.group_by { |c| first_month(c[2]) }.sort.map do |ym, list|
    y, m = ym.split("-").map(&:to_i)
    items = list.sort_by { |c| Array(c[2]).first }.map do |artist, vk, d, series|
      v = VENUES.fetch(vk)
      vname = lang == :ar ? v[1] : v[0]
      site = v[2] ? %( · <a href="#{v[2]}" target="_blank" rel="noopener">#{t[:site]}</a>) : ""
      li = { fr: 0, en: 1, ar: 2 }.fetch(lang)
      desc = "#{INFO.fetch(artist)[li]} #{VENUE_INFO.fetch(vk)[li]}"
      ph = PHOTOS[artist]
      pic = ph ? %(<img src="#{esc(ph["thumb"])}" alt="#{esc(artist)}" loading="lazy" decoding="async">) :
                 %(<span class="fair__ph" aria-hidden="true">#{MIC}</span>)
      <<~LI.chomp
                    <li class="fair fair--pic" data-cat="#{v[3]}#{AR_NAMES.key?(artist) ? " arabes" : ""}">
                      <div class="fair__media">#{pic}#{date_box(d, series, t)}</div>
                      <div class="fair__body">
                        <h3><bdi>#{esc(lang == :ar ? AR_NAMES.fetch(artist, artist) : artist)}</bdi></h3>
                        <p class="fair__venue">#{PIN}<bdi>#{esc(vname)}</bdi></p>
                        <p class="fair__when">#{esc(dates_text(d, series, t))}#{site}</p>
                        <p class="fair__desc">#{esc(desc)}</p>
                      </div>
                    </li>
      LI
    end
    <<~MONTH.chomp
                <section class="fair-month reveal" aria-labelledby="mois-#{ym}">
                  <h3 class="fair-month__title" id="mois-#{ym}">#{t[:months][m - 1].capitalize} #{y}</h3>
                  <ul class="fair-list">
      #{items.join("\n")}
                  </ul>
                </section>
    MONTH
  end

  credits = CONCERTS.map(&:first).uniq.select { |a| PHOTOS[a] }.sort.map do |a|
    ph = PHOTOS[a]
    %(<bdi>#{esc(a)}</bdi> : <a href="#{esc(ph["page"])}" target="_blank" rel="noopener">#{esc(ph["author"].to_s.empty? ? "Wikimedia Commons" : ph["author"])}</a> (#{esc(ph["license"])}))
  end.join(" · ")
  main = <<~HTML
    <main>

        <!-- ============ CONCERTS ============ -->
        <section class="section" id="concerts">
          <div class="wrap">
            <div class="head reveal">
              <h2 class="h2">#{t[:head]}</h2>
              <p class="muted head__note">#{t[:note]}</p>
            </div>

            <div class="tabs" role="group" aria-label="#{t[:aria_filter]}">
              #{tabs.join("\n          ")}
            </div>
            <p class="fair-count"><strong id="fair-count">#{CONCERTS.size}</strong> #{t[:count]}</p>

            <div class="fair-months">
    #{months.join("\n")}
            </div>

            <div class="empty" id="empty" hidden>
              <p>#{t[:empty]}</p>
              <button class="btn btn--outline btn--sm" id="reset-filters">#{t[:reset]}</button>
            </div>

            <p class="fair-source">#{t[:source]} <a href="#{SOURCE_URL}" target="_blank" rel="noopener">#{t[:source_link]}</a></p>
            <details class="fair-credits">
              <summary>#{t[:credits]}</summary>
              <p>#{credits}</p>
            </details>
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

  dest = "#{t[:dir]}concerts.html"
  File.write(dest, out)
  puts "#{dest}: #{CONCERTS.size} concerts, #{months.size} mois"
end
