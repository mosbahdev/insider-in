/* Accueil « Stories », favoris et barre d'onglets.
   Données : window.INSIDER_INDEX (assets/js/index-<langue>.js), généré par wp-integration/data/build-accueil.rb.
   Les favoris sont gardés sur l'appareil du visiteur (localStorage), par clé d'adresse commune aux 3 langues. */
(function () {
  const $ = (s, r) => (r || document).querySelector(s);
  const $$ = (s, r) => Array.from((r || document).querySelectorAll(s));
  const LANG = (document.documentElement.lang || "fr").slice(0, 2);
  const INDEX = window.INSIDER_INDEX || [];
  const BY_KEY = Object.fromEntries(INDEX.map((e) => [e.k, e]));

  const I = {
    fr: { locale: "fr-FR", fav: "Ajouter aux favoris", unfav: "Retirer des favoris", none: "Aucune adresse ne correspond. Essayez un quartier, « croissant » ou « musée ».",
      empty: "Aucun favori pour l'instant. Touchez le cœur d'une adresse pour la retrouver ici.", browse: "Découvrir les adresses",
      geoWait: "Recherche de votre position…", geoErr: "Position indisponible : voici les adresses autour du Marais.",
      far: "Vous semblez loin de Paris : voici les adresses autour du Marais.", here: "Autour de vous" },
    en: { locale: "en-GB", fav: "Add to favourites", unfav: "Remove from favourites", none: "No place matches. Try a neighbourhood, “croissant” or “museum”.",
      empty: "No favourites yet. Tap the heart on a place to find it here.", browse: "Discover places",
      geoWait: "Finding your location…", geoErr: "Location unavailable: here are places around Le Marais.",
      far: "You seem to be far from Paris: here are places around Le Marais.", here: "Around you" },
    ar: { locale: "ar-u-nu-latn", fav: "أضف إلى المفضلة", unfav: "احذف من المفضلة", none: "لا يوجد عنوان مطابق. جرّب اسم حيّ أو «كرواسون» أو «متحف».",
      empty: "لا توجد مفضلات بعد. اضغط على القلب في أي عنوان لتجده هنا.", browse: "اكتشف العناوين",
      geoWait: "جارٍ تحديد موقعك…", geoErr: "تعذّر تحديد الموقع: إليك العناوين حول لو ماريه.",
      far: "يبدو أنك بعيد عن باريس: إليك العناوين حول لو ماريه.", here: "حولك" },
  }[LANG] || {};

  const esc = (s) => String(s || "").replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
  const norm = (s) => String(s || "").toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "");
  const HEART = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10z"/></svg>';

  /* ---------- Favoris ---------- */
  const STORE = "insider-favs";
  let favs = [];
  try { favs = JSON.parse(localStorage.getItem(STORE)) || []; } catch (e) { favs = []; }
  const isFav = (k) => favs.includes(k);
  function toggleFav(k) {
    favs = isFav(k) ? favs.filter((x) => x !== k) : [k].concat(favs);
    try { localStorage.setItem(STORE, JSON.stringify(favs)); } catch (e) { /* stockage indisponible */ }
    syncHearts();
    renderFavs();
  }
  function heart(k) {
    return `<button type="button" class="mc-heart" data-fav="${esc(k)}" aria-pressed="false" aria-label="${esc(I.fav)}">${HEART}</button>`;
  }
  function syncHearts() {
    $$("[data-fav]").forEach((b) => {
      const on = isFav(b.dataset.fav);
      b.setAttribute("aria-pressed", String(on));
      b.setAttribute("aria-label", on ? I.unfav : I.fav);
    });
  }
  document.addEventListener("click", (e) => {
    const b = e.target.closest("[data-fav]");
    if (!b) return;
    e.preventDefault();
    e.stopPropagation();
    toggleFav(b.dataset.fav);
  });

  // Cœur sur chaque carte d'adresse des pages du guide
  $$(".place[data-key] .place__media").forEach((m) => m.insertAdjacentHTML("beforeend", heart(m.closest(".place").dataset.key)));

  // Ligne d'adresse (recherche, près de vous, favoris)
  function row(e, extra) {
    return `<div class="item"><a class="mc-cover" href="${esc(e.u)}" aria-label="${esc(e.n)}"></a>` +
      `<span class="ph"><img src="${esc(e.i)}" alt="" loading="lazy"></span>` +
      `<div><h4><bdi>${esc(e.n)}</bdi></h4><p>${esc([e.c, e.m].filter(Boolean).join(" · "))}</p></div>` +
      (extra ? `<em>${esc(extra)}</em>` : heart(e.k)) + `</div>`;
  }

  function renderFavs() {
    const box = $("#mc-favs");
    if (!box) return;
    const list = favs.map((k) => BY_KEY[k]).filter(Boolean);
    box.innerHTML = list.length
      ? list.map((e) => row(e)).join("")
      : `<div class="mc-favempty"><p>${esc(I.empty)}</p><a href="index.html">${esc(I.browse)}</a></div>`;
    syncHearts();
  }

  /* ---------- Arrivée sur une adresse précise (?place=clé) ---------- */
  const wanted = new URLSearchParams(location.search).get("place");
  if (wanted) {
    const card = $(`.place[data-key="${CSS.escape(wanted)}"]`);
    if (card) {
      card.hidden = false;
      card.classList.add("is-target");
      setTimeout(() => card.scrollIntoView({ behavior: "smooth", block: "center" }), 300);
    }
  }

  /* ---------- Accueil ---------- */
  const greet = $("#mc-greet");
  if (greet) {
    const now = new Date();
    const d = new Intl.DateTimeFormat(I.locale, { weekday: "long", day: "numeric", month: "long" }).format(now);
    $("#mc-date").textContent = d.charAt(0).toUpperCase() + d.slice(1);
    const h = now.getHours();
    greet.innerHTML = h >= 5 && h < 17 ? greet.dataset.day : greet.dataset.night;
  }

  // Coups de cœur du jour : une sélection qui change chaque jour (même sélection pour tous ce jour-là)
  const picksBox = $("#mc-picks");
  if (picksBox && INDEX.length) {
    const t = new Date();
    let seed = t.getFullYear() * 10000 + (t.getMonth() + 1) * 100 + t.getDate();
    const rand = () => ((seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648);
    // Les hôtels ont leur propre partie plus bas (« Où dormir à Paris ? »)
    const groups = [["restaurants", 2], ["a-visiter", 2], ["activites", 2]];
    const picks = [];
    groups.forEach(([page, n]) => {
      const pool = INDEX.filter((e) => e.u.startsWith(page + ".html") && e.i && e.d);
      for (let i = 0; i < n && pool.length; i++) picks.push(pool.splice(Math.floor(rand() * pool.length), 1)[0]);
    });
    picksBox.innerHTML = picks.map((e) =>
      `<article class="big"><span class="ph"><img src="${esc(e.i)}" alt="" loading="lazy"></span>` +
      `<a class="mc-cover" href="${esc(e.u)}" aria-label="${esc(e.n)}"></a>${heart(e.k)}` +
      `<div class="txt"><span class="mc-pill">${esc([e.c, e.m.split(" · ").pop()].filter(Boolean).join(" · "))}</span>` +
      `<h3><bdi>${esc(e.n)}</bdi></h3><p>${esc(e.d)}</p></div></article>`).join("");
  }

  // Où dormir à Paris ? : tous les hôtels du guide
  const hotelsBox = $("#mc-hotels");
  if (hotelsBox) {
    hotelsBox.innerHTML = INDEX.filter((e) => e.u.startsWith("hotels.html") && e.i).map((e) =>
      `<article class="big"><span class="ph"><img src="${esc(e.i)}" alt="" loading="lazy"></span>` +
      `<a class="mc-cover" href="${esc(e.u)}" aria-label="${esc(e.n)}"></a>${heart(e.k)}` +
      `<div class="txt"><span class="mc-pill">${esc(e.m.split(" · ").pop())}</span>` +
      `<h3><bdi>${esc(e.n)}</bdi></h3><p>${esc(e.d)}</p></div></article>`).join("");
  }

  // Recherche dans tout le guide
  const q = $("#mc-q");
  const results = $("#mc-results");
  if (q && results) {
    const run = () => {
      const words = norm(q.value).split(/\s+/).filter(Boolean);
      if (!words.length) { results.hidden = true; results.innerHTML = ""; return; }
      const hits = INDEX.filter((e) => { const h = norm([e.n, e.c, e.m, e.s || e.d].join(" ")); return words.every((w) => h.includes(w)); }).slice(0, 8);
      results.hidden = false;
      results.innerHTML = hits.length ? hits.map((e) => row(e)).join("") : `<p class="mc-empty">${esc(I.none)}</p>`;
      syncHearts();
    };
    q.addEventListener("input", run);
    q.addEventListener("keydown", (e) => {
      if (e.key === "Enter") { const first = $(".mc-cover", results); if (first) location.href = first.href; }
    });
    const focusSearch = () => { if (location.hash === "#explorer") { q.scrollIntoView({ block: "start" }); q.focus({ preventScroll: true }); } };
    window.addEventListener("hashchange", focusSearch);
    focusSearch();
  }

  // Près de vous : par défaut autour du Marais, ou autour du visiteur s'il l'accepte
  const nearBox = $("#mc-near");
  if (nearBox) {
    const MARAIS = [48.8576, 2.3622];
    const AREAS = [
      ["Le Marais", "Le Marais", "لو ماريه", 48.8576, 2.3600], ["Saint-Germain", "Saint-Germain", "سان جيرمان", 48.8540, 2.3330],
      ["Quartier latin", "Latin Quarter", "الحي اللاتيني", 48.8490, 2.3470], ["Montmartre", "Montmartre", "مونمارتر", 48.8867, 2.3431],
      ["Opéra", "Opéra", "الأوبرا", 48.8710, 2.3320], ["Champs-Élysées", "Champs-Élysées", "الشانزليزيه", 48.8700, 2.3070],
      ["Tour Eiffel", "Eiffel Tower", "برج إيفل", 48.8584, 2.2945], ["Louvre", "Louvre", "اللوفر", 48.8606, 2.3376],
      ["Canal Saint-Martin", "Canal Saint-Martin", "قناة سان مارتان", 48.8710, 2.3650], ["Bastille", "Bastille", "الباستيل", 48.8530, 2.3690],
      ["Oberkampf", "Oberkampf", "أوبركامف", 48.8650, 2.3730], ["Montparnasse", "Montparnasse", "مونبارناس", 48.8420, 2.3210],
      ["Île de la Cité", "Île de la Cité", "جزيرة لا سيتيه", 48.8540, 2.3470],
    ];
    const col = { fr: 0, en: 1, ar: 2 }[LANG] || 0;
    const dist = (a, b) => {
      const R = 6371000, r = Math.PI / 180;
      const dLat = (b[0] - a[0]) * r, dLon = (b[1] - a[1]) * r;
      const x = Math.sin(dLat / 2) ** 2 + Math.cos(a[0] * r) * Math.cos(b[0] * r) * Math.sin(dLon / 2) ** 2;
      return 2 * R * Math.asin(Math.sqrt(x));
    };
    const fmt = (m) => m < 1000 ? `${Math.max(50, Math.round(m / 50) * 50)} m`
      : `${new Intl.NumberFormat(I.locale, { maximumFractionDigits: 1 }).format(m / 1000)} km`;
    const note = (msg) => {
      let n = $(".mc-note");
      if (!n) { n = document.createElement("p"); n.className = "mc-note"; nearBox.before(n); }
      n.textContent = msg; n.hidden = !msg;
    };
    function show(pos, label) {
      const list = INDEX.filter((e) => e.g).map((e) => [dist(pos, e.g), e]).sort((a, b) => a[0] - b[0]).slice(0, 4);
      nearBox.innerHTML = list.map(([m, e]) => row(e, fmt(m))).join("");
      const area = AREAS.map((a) => [dist(pos, [a[3], a[4]]), a]).sort((a, b) => a[0] - b[0])[0][1];
      $("#mc-area").textContent = label || area[col];
      $("#mc-map").href = `https://www.openstreetmap.org/#map=16/${pos[0].toFixed(4)}/${pos[1].toFixed(4)}`;
    }
    show(MARAIS);
    const btn = $("#mc-locate");
    if (btn && "geolocation" in navigator) {
      btn.addEventListener("click", () => {
        note(I.geoWait);
        navigator.geolocation.getCurrentPosition((p) => {
          const me = [p.coords.latitude, p.coords.longitude];
          if (dist(me, MARAIS) > 20000) { note(I.far); show(MARAIS); return; }
          note("");
          show(me);
        }, () => { note(I.geoErr); show(MARAIS); }, { enableHighAccuracy: true, timeout: 10000, maximumAge: 60000 });
      });
    } else if (btn) btn.hidden = true;
  }

  renderFavs();
  syncHearts();
})();
