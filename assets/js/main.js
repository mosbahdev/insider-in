// insider in — comportements partagés
(function () {
  const $ = (s, root) => (root || document).querySelector(s);
  const $$ = (s, root) => Array.from((root || document).querySelectorAll(s));

  /* ---------- Textes selon la langue de la page ---------- */
  const LANG = (document.documentElement.lang || "fr").slice(0, 2);
  const I18N = {
    fr: {
      everywhere: "Tout Paris",
      thanks: (n) => "Merci" + (n ? " " + n : "") + " ! Votre demande est bien notée, réponse sous 48 h.",
      slides: [
        { tag: "18e arr.", title: "Montmartre", text: "La butte des artistes : escaliers, vignes, ateliers et la plus belle vue depuis le Sacré-Cœur.", alt: "Rue pentue de Montmartre au petit matin" },
        { tag: "1er & 4e arr.", title: "Île de la Cité", text: "Le berceau de Paris : Notre-Dame, la Sainte-Chapelle et les quais au fil de l'eau.", alt: "La Seine et ses quais vus depuis l'île de la Cité" },
        { tag: "7e arr.", title: "Autour de la tour Eiffel", text: "Rues pavées, marchés et pique-nique au Champ-de-Mars, avec la Dame de fer en toile de fond.", alt: "Rue pavée menant à la tour Eiffel" },
        { tag: "8e arr.", title: "Champs-Élysées", text: "Les grandes perspectives : l'Arc de Triomphe, les avenues et les palaces de la rive droite.", alt: "L'Arc de Triomphe et l'étoile vus du ciel" },
        { tag: "5e arr.", title: "Quartier latin", text: "Librairies, petites salles de cinéma et cafés étudiants, à deux pas de la Seine.", alt: "Les toits de Paris vus d'en haut" },
      ],
    },
    en: {
      everywhere: "All of Paris",
      thanks: (n) => "Thank you" + (n ? " " + n : "") + "! Your request has been received, we'll reply within 48 hours.",
      slides: [
        { tag: "18th arr.", title: "Montmartre", text: "The artists' hill: stairways, vineyards, studios and the best view in town from Sacré-Cœur.", alt: "Sloping Montmartre street in the early morning" },
        { tag: "1st & 4th arr.", title: "Île de la Cité", text: "Where Paris began: Notre-Dame, the Sainte-Chapelle and the riverside quays.", alt: "The Seine and its quays seen from the Île de la Cité" },
        { tag: "7th arr.", title: "Around the Eiffel Tower", text: "Cobbled streets, markets and picnics on the Champ-de-Mars, with the Iron Lady as a backdrop.", alt: "Cobbled street leading to the Eiffel Tower" },
        { tag: "8th arr.", title: "Champs-Élysées", text: "The grand perspectives: the Arc de Triomphe, the avenues and the palace hotels of the Right Bank.", alt: "Aerial view of the Arc de Triomphe and the Étoile" },
        { tag: "5th arr.", title: "Latin Quarter", text: "Bookshops, small art-house cinemas and student cafés, a stone's throw from the Seine.", alt: "The rooftops of Paris seen from above" },
      ],
    },
    ar: {
      everywhere: "كل باريس",
      thanks: (n) => "شكرًا" + (n ? " " + n : "") + "! وصلنا طلبك، وسنرد عليك خلال 48 ساعة.",
      slides: [
        { tag: "الدائرة 18", title: "مونمارتر", text: "تلة الفنانين: سلالم وكروم ومراسم، وأجمل إطلالة على المدينة من كنيسة القلب المقدس.", alt: "شارع منحدر في مونمارتر في الصباح الباكر" },
        { tag: "الدائرتان 1 و4", title: "جزيرة لا سيتيه", text: "مهد باريس: نوتردام، والكنيسة المقدسة (سانت شابيل)، وأرصفة نهر السين.", alt: "نهر السين وأرصفته من جزيرة لا سيتيه" },
        { tag: "الدائرة 7", title: "حول برج إيفل", text: "شوارع مرصوفة وأسواق ونزهات في حديقة شان دو مارس، والبرج الحديدي في الخلفية.", alt: "شارع مرصوف يؤدي إلى برج إيفل" },
        { tag: "الدائرة 8", title: "الشانزليزيه", text: "المناظر الكبرى: قوس النصر والجادات الواسعة وفنادق القصور على الضفة اليمنى.", alt: "قوس النصر وساحة النجمة من الأعلى" },
        { tag: "الدائرة 5", title: "الحي اللاتيني", text: "مكتبات ودور سينما صغيرة ومقاهٍ طلابية، على بعد خطوات من نهر السين.", alt: "أسطح باريس من الأعلى" },
      ],
    },
  };
  const T = I18N[LANG] || I18N.fr;

  /* ---------- Menu mobile ---------- */
  const header = $(".site-header");
  const toggle = $(".nav-toggle");
  if (header && toggle) {
    toggle.addEventListener("click", () => {
      const open = header.classList.toggle("menu-open");
      toggle.setAttribute("aria-expanded", String(open));
    });
    $$(".nav a").forEach((a) =>
      a.addEventListener("click", () => {
        header.classList.remove("menu-open");
        toggle.setAttribute("aria-expanded", "false");
      })
    );
  }

  /* ---------- Filtres des adresses ---------- */
  const places = $$(".place, .fair");
  const tabs = $$(".tab");
  const empty = $("#empty");
  const form = $("#search-form");
  const state = { cat: "all", quartier: "all", budget: "all" };

  // Remplit la liste des quartiers à partir des cartes
  const quartierSelect = $("#s-quartier");
  if (quartierSelect) {
    [...new Set(places.map((p) => p.dataset.quartier))]
      .filter((q) => q !== T.everywhere)
      .sort((a, b) => a.localeCompare(b, LANG))
      .forEach((q) => quartierSelect.add(new Option(q, q)));
  }

  function applyFilters() {
    let shown = 0;
    // Plusieurs catégories possibles, séparées par une virgule (ex. « balade,croisiere »)
    const cats = state.cat.split(",");
    places.forEach((p) => {
      const ok =
        (state.cat === "all" || (p.dataset.cat || "").split(" ").some((c) => cats.includes(c))) &&
        (state.quartier === "all" || p.dataset.quartier === state.quartier || p.dataset.quartier === T.everywhere) &&
        (state.budget === "all" || p.dataset.budget === state.budget);
      p.hidden = !ok;
      if (ok) shown++;
    });
    tabs.forEach((t) => t.setAttribute("aria-pressed", String(t.dataset.cat === state.cat || (state.cat !== "all" && cats.includes(t.dataset.cat)))));
    if (empty) empty.hidden = shown > 0;
    // Page Salons : masque les mois vides et met à jour le compteur
    $$(".fair-month").forEach((m) => { m.hidden = !$$(".fair", m).some((f) => !f.hidden); });
    const fairCount = $("#fair-count");
    if (fairCount) fairCount.textContent = shown;
  }

  function setCategory(cat) {
    state.cat = cat;
    if (form) form.cat.value = [...form.cat.options].some((o) => o.value === cat) ? cat : "all";
    applyFilters();
  }

  tabs.forEach((t) => t.addEventListener("click", () => setCategory(t.dataset.cat)));

  $$("[data-filter-link]").forEach((a) =>
    a.addEventListener("click", () => setCategory(a.dataset.filterLink))
  );

  if (form) {
    form.addEventListener("submit", (e) => {
      e.preventDefault();
      state.cat = form.cat.value;
      state.quartier = form.quartier.value;
      state.budget = form.budget.value;
      applyFilters();
      const target = $(form.dataset.target || "#adresses");
      if (target) target.scrollIntoView({ behavior: "smooth" });
    });
  }

  // Catégorie passée dans l'adresse (ex. index.html?cat=restaurant#adresses)
  const wanted = new URLSearchParams(location.search).get("cat");
  if (wanted && wanted.split(",").every((c) => tabs.some((t) => t.dataset.cat === c))) setCategory(wanted);

  const reset = $("#reset-filters");
  if (reset) {
    reset.addEventListener("click", () => {
      state.cat = state.quartier = state.budget = "all";
      if (form) form.reset();
      applyFilters();
    });
  }

  /* ---------- Hôtels par quartier : recherche + étoiles (testés et classés) ---------- */
  const triedSearch = $("#tried-search");
  if (triedSearch) {
    const norm = (s) => s.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");
    const groups = $$(".tried__group");
    const count = $("#tried-count");
    const none = $("#tried-empty");
    const starBtns = $$(".classed-stars button");
    let stars = "all";
    const items = groups.map((g) => $$(".tried-list li, .classed-list li", g).map((li) => [li, norm(li.textContent)]));
    const run = () => {
      const q = norm(triedSearch.value.trim());
      let total = 0;
      groups.forEach((g, i) => {
        let n = 0, more = 0;
        items[i].forEach(([li, text]) => {
          const ok = (stars === "all" || li.dataset.stars === stars) && (!q || text.includes(q));
          li.hidden = !ok;
          if (ok) { n++; if (li.closest(".tried__more")) more++; }
        });
        g.hidden = n === 0;
        const d = $(".tried__more", g);
        if (d) {
          d.hidden = more === 0;
          if (q) d.open = more > 0;
        }
        total += n;
      });
      count.textContent = total;
      none.hidden = total > 0;
    };
    triedSearch.addEventListener("input", run);
    starBtns.forEach((b) => b.addEventListener("click", () => {
      stars = b.dataset.stars;
      starBtns.forEach((x) => x.setAttribute("aria-pressed", String(x === b)));
      run();
    }));
  }

  /* ---------- Carrousel des quartiers ---------- */
  const stage = $("#stage");
  if (stage) {
    const u = (id, w) => `https://images.unsplash.com/photo-${id}?auto=format&fit=crop&w=${w}&q=80`;
    const ids = [
      "1471623432079-b009d30b6729",
      "1503917988258-f87a78e3c995",
      "1549144511-f099e773c147",
      "1520939817895-060bdaf4fe1b",
      "1550340499-a6c60fc8287c",
    ];
    const slides = T.slides.map((s, k) => Object.assign({ id: ids[k] }, s));
    const rtl = document.documentElement.dir === "rtl";

    const bg = $(".stage__bg", stage);
    const img = $(".stage__img", stage);
    const prevImg = $(".stage__prev", stage);
    const nextImg = $(".stage__next", stage);
    const dots = $(".stage__dots", stage);
    let i = 0;

    slides.forEach((s, k) => {
      const d = document.createElement("button");
      d.setAttribute("aria-label", s.title);
      d.addEventListener("click", () => show(k));
      dots.appendChild(d);
    });

    function show(k) {
      i = (k + slides.length) % slides.length;
      const s = slides[i];
      const p = slides[(i - 1 + slides.length) % slides.length];
      const n = slides[(i + 1) % slides.length];
      bg.src = u(s.id, 1600);
      img.src = u(s.id, 1100);
      img.alt = s.alt;
      prevImg.src = u(p.id, 300);
      prevImg.alt = p.title;
      nextImg.src = u(n.id, 300);
      nextImg.alt = n.title;
      $(".stage__tag", stage).textContent = s.tag;
      $(".stage__title", stage).textContent = s.title;
      $(".stage__text", stage).textContent = s.text;
      $$("button", dots).forEach((d, j) => d.setAttribute("aria-current", String(j === i)));
    }

    $$("[data-dir]", stage).forEach((b) =>
      b.addEventListener("click", () => show(i + Number(b.dataset.dir)))
    );
    stage.tabIndex = 0;
    stage.addEventListener("keydown", (e) => {
      if (e.key === "ArrowLeft") show(i + (rtl ? 1 : -1));
      if (e.key === "ArrowRight") show(i + (rtl ? -1 : 1));
    });
    show(0);
  }

  /* ---------- Avis des visiteurs (stockés dans WordPress) ---------- */
  // À la mise en ligne, remplacez cette adresse par celle de votre WordPress.
  const REVIEWS_API = "http://insider-in.local/wp-json/insider/v1";

  const RV = {
    fr: {
      give: "Donner mon avis", short: "Avis", first: "Soyez le premier à donner votre avis",
      count: (n) => n + " avis", label: "Avis des visiteurs", none: "Aucun avis publié pour l'instant. Soyez le premier !",
      loading: "Chargement des avis…", loadError: "Les avis sont momentanément indisponibles.",
      formTitle: "Donner mon avis", rating: "Votre note", name: "Votre prénom", text: "Votre avis",
      textHint: "Ce que vous avez aimé, ce qui pourrait être mieux… (10 caractères minimum)",
      note: "Votre avis sera publié après validation par notre équipe.", send: "Envoyer mon avis", sending: "Envoi…",
      thanks: "Merci ! Votre avis a bien été reçu. Il sera publié après validation.",
      needRating: "Choisissez une note de 1 à 5 étoiles.", tooShort: "Votre avis doit faire au moins 10 caractères.",
      needName: "Indiquez votre prénom.", error: "Impossible d'envoyer votre avis pour le moment. Réessayez plus tard.",
      close: "Fermer", stars: (n) => n + " étoile" + (n > 1 ? "s" : "") + " sur 5", outOf: "/5",
    },
    en: {
      give: "Write a review", short: "Reviews", first: "Be the first to write a review",
      count: (n) => n + (n > 1 ? " reviews" : " review"), label: "Visitor reviews", none: "No reviews published yet. Be the first!",
      loading: "Loading reviews…", loadError: "Reviews are temporarily unavailable.",
      formTitle: "Write a review", rating: "Your rating", name: "Your first name", text: "Your review",
      textHint: "What you liked, what could be better… (10 characters minimum)",
      note: "Your review will be published once approved by our team.", send: "Send my review", sending: "Sending…",
      thanks: "Thank you! Your review has been received. It will be published once approved.",
      needRating: "Choose a rating from 1 to 5 stars.", tooShort: "Your review must be at least 10 characters long.",
      needName: "Please enter your first name.", error: "Your review couldn't be sent right now. Please try again later.",
      close: "Close", stars: (n) => n + " out of 5 stars", outOf: "/5",
    },
    ar: {
      give: "أضف رأيك", short: "الآراء", first: "كن أول من يضيف رأيه",
      count: (n) => n + " " + (n === 1 ? "رأي" : n === 2 ? "رأيان" : n <= 10 ? "آراء" : "رأيًا"), label: "آراء الزوار", none: "لا توجد آراء منشورة بعد. كن الأول!",
      loading: "جارٍ تحميل الآراء…", loadError: "الآراء غير متاحة مؤقتًا.",
      formTitle: "أضف رأيك", rating: "تقييمك", name: "اسمك الأول", text: "رأيك",
      textHint: "ما الذي أعجبك، وما الذي يمكن تحسينه… (10 أحرف على الأقل)",
      note: "سيُنشر رأيك بعد مراجعته من فريقنا.", send: "أرسل رأيي", sending: "جارٍ الإرسال…",
      thanks: "شكرًا! وصلنا رأيك، وسيُنشر بعد المراجعة.",
      needRating: "اختر تقييمًا من 1 إلى 5 نجوم.", tooShort: "يجب أن يتكون رأيك من 10 أحرف على الأقل.",
      needName: "اكتب اسمك الأول.", error: "تعذّر إرسال رأيك الآن. حاول مرة أخرى لاحقًا.",
      close: "إغلاق", stars: (n) => n + " من 5 نجوم", outOf: "/5",
    },
  }[LANG] || null;

  const slug = (s) =>
    s.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "").slice(0, 70);

  /* ---------- Boutons de réservation (Booking, puis d'autres plateformes) ---------- */
  // Une ligne par plateforme. « on: true » l'affiche à côté de chaque hôtel testé et de chaque hôtel classé.
  // « aff » : identifiant d'affilié, à renseigner quand la plateforme a accepté l'inscription.
  // Les plateformes encore désactivées : vérifier l'adresse de recherche et le paramètre d'affilié avant de les activer.
  // Lien direct vers la fiche de l'hôtel quand on la connaît (data-bk = identifiant booking.com),
  // sinon recherche du nom de l'hôtel. Expedia, Hotels.com et Agoda n'ont pas d'adresse de fiche
  // devinable : on passe par la recherche Google limitée au site (« J'ai de la chance »), qui
  // ouvre directement la fiche de l'hôtel sur la plateforme.
  const lucky = (site, q) => "https://www.google.com/search?" + new URLSearchParams({ btnI: "1", q: "site:" + site + " " + q });
  const PLATFORMS = [
    { id: "booking", on: true, name: "Booking", color: "#003b95", aff: "",
      url: (q, lang, aff, bk) => {
        const params = new URLSearchParams(aff ? { aid: aff } : {});
        if (bk) return "https://www.booking.com/hotel/fr/" + bk + "." + ({ fr: "fr", en: "en-gb", ar: "ar" }[lang] || "fr") + ".html" + (aff ? "?" + params : "");
        return "https://www.booking.com/searchresults.html?" + new URLSearchParams(Object.assign({ ss: q, lang: { fr: "fr", en: "en-gb", ar: "ar" }[lang] || "fr" }, aff ? { aid: aff } : {}));
      } },
    { id: "expedia", on: true, name: "Expedia", color: "#1e243a", aff: "",
      url: (q, lang) => lucky(lang === "fr" ? "expedia.fr" : "expedia.com", q) },
    { id: "hotelscom", on: true, name: "Hotels.com", color: "#d32f2f", aff: "",
      url: (q, lang) => lucky(lang === "fr" ? "fr.hotels.com" : "hotels.com", q) },
    { id: "agoda", on: true, name: "Agoda", color: "#5c2d91", aff: "",
      url: (q) => lucky("agoda.com", q) },
  ].filter((p) => p.on);
  const BTXT = {
    fr: { one: (p) => "Voir sur " + p, aria: (n, p) => "Voir " + n + " sur " + p },
    en: { one: (p) => "View on " + p, aria: (n, p) => "View " + n + " on " + p },
    ar: { one: (p) => "عرض على " + p, aria: (n, p) => "عرض " + n + " على " + p },
  }[LANG] || null;
  const ARROW = '<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M7 17 17 7M8 7h9v9"/></svg>';
  // Hôtels testés hors de Paris : on précise la ville pour que la recherche tombe juste.
  const BK_CITY = { "Hôtel Atrium": "Suresnes", "Hôtel Bootcamp by Happyculture": "Issy-les-Moulineaux" };
  const bookLinks = (name, query, bk) => PLATFORMS.map((p) => {
    const a = document.createElement("a");
    a.className = "booking-link booking-link--" + p.id;
    a.style.setProperty("--bk", p.color);
    a.href = p.url(query, LANG, p.aff, bk);
    a.target = "_blank";
    a.rel = "nofollow sponsored noopener";
    a.setAttribute("aria-label", BTXT.aria(name, p.name));
    a.innerHTML = ARROW + (PLATFORMS.length === 1 ? BTXT.one(p.name) : p.name);
    return a;
  });
  if (BTXT && PLATFORMS.length) {
    // Hôtels testés (ancienne liste séparée)
    $$(".tried-list li").forEach((li) => {
      const n = $(".tried__name", li);
      if (!n) return;
      const name = n.textContent.trim();
      const where = BK_CITY[name] || (li.closest("#q-autour") ? "" : "Paris");
      const box = document.createElement("span");
      box.className = "tried__actions";
      bookLinks(name, where ? name + ", " + where : name).forEach((a) => box.appendChild(a));
      li.appendChild(box);
    });
    // Listes par quartier (hôtels classés + testés) : boutons créés à l'ouverture de la liste
    const fillList = (root) => {
      $$(".classed-list li", root).forEach((li) => {
        const n = $(".classed__name", li);
        if (!n) return;
        const name = n.textContent.trim();
        const where = BK_CITY[name] || (li.closest("#q-autour") ? "" : "Paris");
        let box = $(".classed__actions", li);
        if (!box) {
          box = document.createElement("span");
          box.className = "classed__actions";
          li.appendChild(box);
        }
        box.prepend(...bookLinks(name, where ? name + ", " + where : name, li.dataset.bk));
      });
    };
    $$(".classed__group, .tried__more").forEach((g) => {
      const fill = () => {
        if (g.dataset.bk) return;
        g.dataset.bk = "1";
        fillList(g);
      };
      if (g.open) fill();
      g.addEventListener("toggle", () => { if (g.open) fill(); });
    });
    $$(".tried__group--q > .classed-list").forEach(fillList);
  }

  // Un lien vers un quartier (#q-…) ouvre sa liste d'hôtels
  const openArea = () => {
    const g = /^#q-[\w-]+$/.test(location.hash) && $(location.hash);
    const d = g && $(".tried__more", g);
    if (d) d.open = true;
  };
  openArea();
  window.addEventListener("hashchange", openArea);

  // Les hôtels testés reçoivent un identifiant tiré de leur nom (identique dans les 3 langues).
  $$(".tried-list li, .classed-list li.is-tested").forEach((li) => {
    const n = $(".tried__name", li);
    if (n) li.dataset.place = "teste-" + slug(n.textContent);
  });

  const reviewable = $$("[data-place]");
  if (RV && reviewable.length) {
    const STAR = '<svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="m12 2.8 2.8 5.7 6.3.9-4.6 4.4 1.1 6.2L12 17.1 6.4 20l1.1-6.2L2.9 9.4l6.3-.9L12 2.8Z"/></svg>';
    const nameOf = (el) => ($(".tried__name", el) || $("h3", el)).textContent.trim();
    let summary = {};

    // Bouton sous chaque lieu
    reviewable.forEach((el) => {
      const btn = document.createElement("button");
      btn.type = "button";
      if (el.matches(".tried-list li")) {
        btn.className = "reviews-link";
        ($(".tried__actions", el) || el).appendChild(btn);
      } else if (el.matches(".classed-list li")) {
        btn.className = "reviews-link";
        let box = $(".classed__actions", el);
        if (!box) {
          box = document.createElement("span");
          box.className = "classed__actions";
          el.appendChild(box);
        }
        box.appendChild(btn);
      } else {
        btn.className = "reviews-btn";
        $(".place__body", el).appendChild(btn);
      }
      btn.addEventListener("click", () => openReviews(el));
      el._rvBtn = btn;
    });

    function paintButtons() {
      reviewable.forEach((el) => {
        const s = summary[el.dataset.place];
        const b = el._rvBtn;
        if (b.classList.contains("reviews-link")) {
          b.innerHTML = STAR + " " + (s ? s.avg.toLocaleString(LANG) : RV.short);
          b.setAttribute("aria-label", RV.label + " · " + nameOf(el));
        } else {
          b.innerHTML = s
            ? `${STAR}<strong>${s.avg.toLocaleString(LANG)}</strong><span>${RV.count(s.count)}</span><em>${RV.give}</em>`
            : `${STAR}<span>${RV.first}</span>`;
        }
      });
    }
    paintButtons();

    fetch(REVIEWS_API + "/summary")
      .then((r) => (r.ok ? r.json() : {}))
      .then((data) => { summary = data || {}; paintButtons(); })
      .catch(() => {});

    // Fenêtre des avis (créée une seule fois)
    const dlg = document.createElement("dialog");
    dlg.className = "rv";
    dlg.setAttribute("aria-labelledby", "rv-title");
    dlg.innerHTML = `
      <div class="rv__head">
        <div>
          <small>${RV.label}</small>
          <h3 id="rv-title"></h3>
          <p class="rv__avg"></p>
        </div>
        <button type="button" class="rv__close" aria-label="${RV.close}">
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><path d="M6 6l12 12M18 6 6 18"/></svg>
        </button>
      </div>
      <div class="rv__list" aria-live="polite"></div>
      <form class="rv__form" novalidate>
        <h4>${RV.formTitle}</h4>
        <fieldset class="rv__stars">
          <legend>${RV.rating}</legend>
          ${[1, 2, 3, 4, 5].map((n) => `
            <label title="${RV.stars(n)}">
              <input type="radio" name="rating" value="${n}">
              <span class="visually-hidden">${RV.stars(n)}</span>
              ${STAR.replace('width="14" height="14"', 'width="28" height="28"')}
            </label>`).join("")}
        </fieldset>
        <label class="rv__field">${RV.name}
          <input name="name" type="text" maxlength="60" autocomplete="given-name">
        </label>
        <label class="rv__field">${RV.text}
          <textarea name="text" rows="4" maxlength="1500" placeholder="${RV.textHint}"></textarea>
        </label>
        <input name="website" type="text" class="rv__hp" tabindex="-1" autocomplete="off" aria-hidden="true">
        <p class="rv__note">${RV.note}</p>
        <div class="rv__actions">
          <button type="submit" class="btn btn--dark">${RV.send}</button>
          <p class="rv__msg" role="status"></p>
        </div>
      </form>`;
    document.body.appendChild(dlg);

    const form = $(".rv__form", dlg);
    const msg = $(".rv__msg", dlg);
    const list = $(".rv__list", dlg);
    const starsBox = $(".rv__stars", dlg);
    let current = null;

    const paintStars = (v) =>
      $$("label", starsBox).forEach((l, i) => l.classList.toggle("on", i < v));
    starsBox.addEventListener("change", (e) => paintStars(Number(e.target.value)));
    $$("label", starsBox).forEach((l, i) => {
      l.addEventListener("mouseenter", () => paintStars(i + 1));
      l.addEventListener("mouseleave", () => paintStars(Number(form.elements.rating.value || 0)));
    });

    $(".rv__close", dlg).addEventListener("click", () => dlg.close());
    dlg.addEventListener("click", (e) => { if (e.target === dlg) dlg.close(); });

    function openReviews(el) {
      current = el.dataset.place;
      $("#rv-title", dlg).textContent = nameOf(el);
      const s = summary[current];
      $(".rv__avg", dlg).innerHTML = s ? `${STAR} <strong>${s.avg.toLocaleString(LANG)}</strong>${RV.outOf} · ${RV.count(s.count)}` : "";
      form.reset();
      form.hidden = false;
      paintStars(0);
      msg.textContent = "";
      msg.className = "rv__msg";
      list.innerHTML = `<p class="rv__empty">${RV.loading}</p>`;
      dlg.showModal();

      fetch(`${REVIEWS_API}/reviews?place=${encodeURIComponent(current)}`)
        .then((r) => { if (!r.ok) throw new Error(); return r.json(); })
        .then((items) => {
          list.innerHTML = "";
          if (!items.length) {
            list.innerHTML = `<p class="rv__empty">${RV.none}</p>`;
            return;
          }
          const fmt = new Intl.DateTimeFormat(LANG, { day: "numeric", month: "long", year: "numeric" });
          items.forEach((it) => {
            const art = document.createElement("article");
            art.className = "rv__item";
            const head = document.createElement("div");
            head.className = "rv__item-head";
            const who = document.createElement("strong");
            who.textContent = it.name;
            const stars = document.createElement("span");
            stars.className = "rv__item-stars";
            stars.setAttribute("aria-label", RV.stars(it.rating));
            stars.textContent = "★".repeat(it.rating) + "☆".repeat(5 - it.rating);
            const date = document.createElement("time");
            date.dateTime = it.date;
            date.textContent = fmt.format(new Date(it.date));
            head.append(who, stars, date);
            const p = document.createElement("p");
            p.textContent = it.text;
            if (it.lang && it.lang !== LANG) p.lang = it.lang;
            art.append(head, p);
            list.appendChild(art);
          });
        })
        .catch(() => { list.innerHTML = `<p class="rv__empty">${RV.loadError}</p>`; });
    }

    form.addEventListener("submit", (e) => {
      e.preventDefault();
      const rating = Number(form.elements.rating.value || 0);
      const name = form.elements.name.value.trim();
      const text = form.elements.text.value.trim();
      const fail = (t) => { msg.textContent = t; msg.className = "rv__msg is-error"; };
      if (!rating) return fail(RV.needRating);
      if (!name) return fail(RV.needName);
      if (text.length < 10) return fail(RV.tooShort);

      const btn = $("button[type=submit]", form);
      btn.disabled = true;
      btn.textContent = RV.sending;
      fetch(REVIEWS_API + "/reviews", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ place: current, name, rating, text, lang: LANG, website: form.elements.website.value }),
      })
        .then((r) => r.json().then((d) => ({ ok: r.ok, d })))
        .then(({ ok, d }) => {
          if (!ok) throw new Error((d && d.message) || "");
          form.reset();
          paintStars(0);
          msg.textContent = RV.thanks;
          msg.className = "rv__msg is-ok";
        })
        .catch((err) => fail(LANG === "fr" && err.message ? err.message : RV.error))
        .finally(() => { btn.disabled = false; btn.textContent = RV.send; });
    });
  }

  /* ---------- Apparition au défilement ---------- */
  const items = $$(".reveal");
  if ("IntersectionObserver" in window) {
    const io = new IntersectionObserver(
      (entries) =>
        entries.forEach((en) => {
          if (en.isIntersecting) {
            en.target.classList.add("is-in");
            io.unobserve(en.target);
          }
        }),
      { threshold: 0, rootMargin: "0px 0px -8% 0px" } // seuil 0 : les très longs blocs (listes d'hôtels) apparaissent aussi
    );
    items.forEach((el) => io.observe(el));
  } else {
    items.forEach((el) => el.classList.add("is-in"));
  }

  /* ---------- Formulaire de contact (pas encore relié à un envoi réel) ---------- */
  const contact = $(".form");
  if (contact) {
    contact.addEventListener("submit", (e) => {
      e.preventDefault();
      const name = contact.nom.value.trim();
      $(".form__note", contact).textContent = T.thanks(name);
      contact.reset();
    });
  }

  /* ---------- Demande de réservation : pré-remplit le formulaire de contact ---------- */
  // Arrivée depuis la page Réserver : index.html?offre=<nom>#contact
  const offre = new URLSearchParams(location.search).get("offre");
  const msgField = $("#message");
  if (offre && msgField && !msgField.value) {
    const intro = { fr: "Je souhaite réserver : ", en: "I would like to book: ", ar: "أرغب في حجز: " }[LANG] || "";
    msgField.value = intro + offre.slice(0, 120) + "\n";
    const nameField = $("#nom");
    if (nameField) nameField.focus({ preventScroll: true });
  }

  const year = $("[data-year]");
  if (year) year.textContent = new Date().getFullYear();

  // GO PARIS : l'en-tête se fixe en haut, sur fond navy, dès qu'on fait défiler la page
  const stick = () => document.body.classList.toggle("gp-stuck", window.scrollY > 90);
  window.addEventListener("scroll", stick, { passive: true });
  stick();
})();
