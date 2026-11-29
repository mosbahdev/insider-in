# Liens de réservation vers Mon Petit Paris (monpetitparis.com).
# Leurs CGV interdisent de reprendre leur contenu et leurs prix sans autorisation écrite :
# on ne met donc que des liens, avec nos propres libellés, sans prix ni description reprise.
# Leur site n'existe qu'en français (les adresses /en/ renvoient une erreur 404).
#
# Usage (depuis la racine du projet) : LANG=en_US.UTF-8 ruby -Eutf-8:utf-8 wp-integration/data/mon-petit-paris.rb

MPP = "https://monpetitparis.com/fr/"
OFFERS = {
  eiffel_top:  "visits/189/eiffel-tower-summit-access",
  eiffel_2nd:  "visits/2/eiffel-tower-fast-access-2d-floor",
  cruise:      "cruises/135/1hour-cruise-on-the-seine-river-vedettes-de-paris-option-with-glass-of-champagne",
  dinner:      "seine-cruises/174/diner-cruise-at-paris-seine",
  notre_dame:  "walking-tours/182/notredame-cathedral-ile-de-la-cite",
  versailles:  "monuments-and-sites/163/guided-tour-of-versailles-with-priority-access-half-day",
  loire:       "excursions-from-paris/160/loire-valley-castle-guided-visit",
  disney:      "disneyland-paris/186/disneyland-paris-1day-ticket-1-or-2-parks",
  bus:         "city-tours/26/tootbus-paris-discovery-1-or-2-days",
}

T = {
  "" => {
    book: "Réserver sur Mon Petit Paris", ext: "",
    title: "Billets et visites à réserver en ligne",
    note: "Ces billets se réservent sur Mon Petit Paris, un site de réservation indépendant d'insider in. Les prix et conditions sont indiqués sur leur site.",
    names: { eiffel_top: "Tour Eiffel · accès au sommet", eiffel_2nd: "Tour Eiffel · accès réservé au 2ᵉ étage", cruise: "Croisière d'une heure sur la Seine",
             dinner: "Dîner-croisière sur la Seine", notre_dame: "Visite à pied : Notre-Dame et l'île de la Cité", versailles: "Versailles en visite guidée (demi-journée)",
             loire: "Excursion aux châteaux de la Loire", disney: "Disneyland Paris · billet 1 jour", bus: "Bus touristique Tootbus (1 ou 2 jours)" },
    groups: { "Monuments" => %i[eiffel_top eiffel_2nd], "Sur la Seine" => %i[cruise dinner], "Visites guidées" => %i[notre_dame versailles bus], "Hors de Paris" => %i[loire disney] },
  },
  "en/" => {
    book: "Book on Mon Petit Paris", ext: " (in French)",
    title: "Tickets and tours to book online",
    note: "These tickets are booked on Mon Petit Paris, a booking site independent from insider in (French-language site). Prices and conditions are shown on their site.",
    names: { eiffel_top: "Eiffel Tower · summit access", eiffel_2nd: "Eiffel Tower · reserved access to the 2nd floor", cruise: "One-hour Seine cruise",
             dinner: "Seine dinner cruise", notre_dame: "Walking tour: Notre-Dame and the Île de la Cité", versailles: "Guided tour of Versailles (half day)",
             loire: "Loire Valley châteaux day trip", disney: "Disneyland Paris · 1-day ticket", bus: "Tootbus sightseeing bus (1 or 2 days)" },
    groups: { "Landmarks" => %i[eiffel_top eiffel_2nd], "On the Seine" => %i[cruise dinner], "Guided tours" => %i[notre_dame versailles bus], "Outside Paris" => %i[loire disney] },
  },
  "ar/" => {
    book: "احجز عبر Mon Petit Paris", ext: " (بالفرنسية)",
    title: "تذاكر وجولات للحجز عبر الإنترنت",
    note: "تُحجز هذه التذاكر عبر موقع Mon Petit Paris، وهو موقع حجز مستقل عن insider in (موقع باللغة الفرنسية). الأسعار والشروط معروضة على موقعهم.",
    names: { eiffel_top: "برج إيفل · الصعود إلى القمة", eiffel_2nd: "برج إيفل · دخول محجوز إلى الطابق الثاني", cruise: "رحلة نهرية لمدة ساعة على السين",
             dinner: "عشاء على متن رحلة نهرية في السين", notre_dame: "جولة سيرًا: نوتردام وجزيرة لا سيتيه", versailles: "جولة مع مرشد في فرساي (نصف يوم)",
             loire: "رحلة إلى قصور اللوار", disney: "ديزني لاند باريس · تذكرة ليوم واحد", bus: "حافلة Tootbus السياحية (يوم أو يومان)" },
    groups: { "معالم" => %i[eiffel_top eiffel_2nd], "على نهر السين" => %i[cruise dinner], "جولات مع مرشد" => %i[notre_dame versailles bus], "خارج باريس" => %i[loire disney] },
  },
}

EXT = '<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M7 17 17 7M8 7h9v9"/></svg>'

# Cartes concernées : [page, numéro de la carte (à partir de 1), offre]
CARDS = [
  ["index.html", 5, :cruise], ["index.html", 7, :notre_dame],
  ["activites.html", 3, :cruise], ["activites.html", 4, :notre_dame],
  ["a-visiter.html", 1, :eiffel_top], ["a-visiter.html", 5, :notre_dame],
]

def link_html(t, key)
  %(<a class="book-link" href="#{MPP}#{OFFERS[key]}" target="_blank" rel="noopener">#{t[:book]}#{t[:ext]} #{EXT}</a>)
end

T.each do |dir, t|
  # 1. Lien sous les cartes concernées
  CARDS.group_by(&:first).each do |page, list|
    f = dir + page
    s = File.read(f, encoding: "utf-8")
    next puts("#{f}: déjà fait") if s.include?('class="book-link"')
    parts = s.split(/(?=<article class="place")/)
    list.each do |_, n, key|
      art = parts[n]
      abort "#{f}: carte #{n} introuvable" unless art&.start_with?("<article")
      parts[n] = art.sub(/(\n\s*)<div class="place__foot">/) { "#{$1}#{link_html(t, key)}#{$1}<div class=\"place__foot\">" }
    end
    File.write(f, parts.join)
    puts "#{f}: #{list.size} liens"
  end

  # 2. Liste de billets sur la page Activités (après la grille d'activités)
  f = dir + "activites.html"
  s = File.read(f, encoding: "utf-8")
  next if s.include?('id="billets"')
  groups = t[:groups].map do |label, keys|
    items = keys.map { |k| %(              <li><a href="#{MPP}#{OFFERS[k]}" target="_blank" rel="noopener"><span>#{t[:names][k]}</span>#{EXT}</a></li>) }.join("\n")
    %(          <div class="tickets__group">\n            <h3>#{label}</h3>\n            <ul>\n#{items}\n            </ul>\n          </div>)
  end.join("\n")
  block = <<~HTML

        <!-- ============ BILLETS (liens Mon Petit Paris) ============ -->
        <section class="section" id="billets" style="padding-top: 0;">
          <div class="wrap">
            <div class="tickets reveal">
              <div class="tickets__head">
                <h2 class="h2">#{t[:title]}</h2>
                <p class="muted">#{t[:note]}</p>
              </div>
              <div class="tickets__groups">
    #{groups}
              </div>
            </div>
          </div>
        </section>
  HTML
  marker = s.index(/\n\s*<!-- =+ (JOURNÉE IDÉALE|PERFECT DAY|اليوم المثالي) =+ -->/)
  abort "#{f}: repère introuvable" unless marker
  s.insert(marker, block.rstrip + "\n")
  File.write(f, s)
  puts "#{f}: liste de billets ajoutée"
end
