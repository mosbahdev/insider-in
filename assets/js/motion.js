/* GO PARIS — animations partagées par toutes les pages (FR, EN, AR).
   - défilement natif du navigateur (direct, sans amorti ni effet lié au défilement) ;
   - apparition au défilement (.rv), en cascade ([data-stagger] → --d), titres mot par mot ([data-split]),
     titre du héros lettre par lettre ([data-letters]) ;
   - photos qui grandissent à leur apparition ([data-grow]) ; uniquement transform et opacity ;
   - prefers-reduced-motion : tout est affiché directement, sans mouvement.
   Ne pas confondre .rv (apparition) avec <dialog class="rv"> (fenêtre des avis, main.js) : celle-ci est exclue. */
(function () {
  const doc = document.documentElement;
  const body = document.body;
  body.classList.remove("no-js");
  const reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  if (reduce) { body.classList.add("rm"); return; }
  body.classList.add("motion");
  const RTL = doc.dir === "rtl";
  const $$ = (s, r) => Array.from((r || document).querySelectorAll(s));

  /* ---------- Préparation des éléments ---------- */
  // Titres et contenus des pages intérieures : on leur donne l'apparition sans toucher au HTML
  $$("main .section .head, .place, .tried__group, .fair, .faq, .footer-top > div, .contact > *")
    .forEach((el) => { if (!el.closest("dialog") && !el.classList.contains("reveal")) el.classList.add("rv"); });

  // Cascade : 0,1 s d'écart entre les éléments d'un même groupe
  $$("[data-stagger], .places, .footer-top, .tiles, .fav-row").forEach((g) => {
    Array.from(g.children).forEach((c, i) => {
      if (c.classList.contains("reveal")) return;
      c.classList.add("rv");
      c.style.setProperty("--d", `${Math.min(i, 8) * 0.1}s`);
    });
  });

  // Découpe d'un titre en morceaux (mots, ou lettres) qui apparaissent l'un après l'autre
  function split(el, mode, step) {
    if (el.dataset.done) return;
    el.dataset.done = "1";
    const copy = el.cloneNode(true);
    copy.querySelectorAll("br").forEach((br) => br.replaceWith(" "));
    el.setAttribute("aria-label", copy.textContent.replace(/\s+/g, " ").trim());
    let i = 0;
    const walk = (node) => {
      Array.from(node.childNodes).forEach((n) => {
        if (n.nodeType === 3) {
          const frag = document.createDocumentFragment();
          n.textContent.split(/(\s+)/).forEach((word) => {
            if (!word) return;
            if (/^\s+$/.test(word)) { frag.appendChild(document.createTextNode(word)); return; }
            const w = document.createElement("span");
            w.className = "w";
            w.setAttribute("aria-hidden", "true");
            if (mode === "letters") {
              Array.from(word).forEach((ch) => {
                const l = document.createElement("span");
                l.className = "l";
                l.textContent = ch;
                l.style.setProperty("--d", `${(i++ * step).toFixed(3)}s`);
                w.appendChild(l);
              });
            } else {
              w.textContent = word;
              w.style.setProperty("--d", `${(i++ * step).toFixed(3)}s`);
            }
            frag.appendChild(w);
          });
          n.replaceWith(frag);
        } else if (n.nodeType === 1 && n.tagName !== "BR") {
          walk(n);
        }
      });
    };
    walk(el);
    el.classList.add(mode === "letters" ? "split-l" : "split-w");
  }
  // L'arabe s'écrit en lettres liées : on le découpe par mots, jamais par lettres
  $$("[data-letters]").forEach((el) => split(el, RTL ? "words" : "letters", RTL ? 0.12 : 0.035));
  $$("[data-split], .sec__h").forEach((el) => split(el, "words", 0.08));
  // Titre du héros des pages intérieures
  $$(".hero--page h1").forEach((el) => split(el, RTL ? "words" : "letters", RTL ? 0.12 : 0.035));

  /* ---------- Apparition au défilement (une seule fois) ---------- */
  const targets = $$(".rv, .split-w, .split-l, [data-grow]").filter((el) => el.tagName !== "DIALOG");
  if ("IntersectionObserver" in window) {
    const io = new IntersectionObserver((entries) => {
      entries.forEach((e) => {
        if (!e.isIntersecting) return;
        e.target.classList.add("in");
        io.unobserve(e.target);
      });
    }, { threshold: 0.12, rootMargin: "0px 0px -8% 0px" });
    targets.forEach((el) => io.observe(el));
  } else {
    targets.forEach((el) => el.classList.add("in"));
  }
  // Le héros s'anime dès le chargement
  // (deux images d'affichage : l'état de départ doit être peint avant la transition)
  requestAnimationFrame(() => requestAnimationFrame(() => {
    body.classList.add("loaded");
    $$(".hero__img").forEach((img) => {
      if (img.animate) img.animate(
        [{ transform: "scale(1.14)", filter: "blur(12px)" }, { transform: "scale(1)", filter: "blur(0)" }],
        { duration: 2600, easing: "cubic-bezier(.16,1,.3,1)" }
      );
    });
    $$(".hero .split-l, .hero .split-w").forEach((el) => el.classList.add("in"));
  }));

  /* Défilement : celui du navigateur, direct et fluide (pas de défilement amorti ni d'effet
     lié au défilement, qui décalent l'image d'une frame et donnent des à-coups sur mobile).
     Les photos [data-grow] grandissent une fois, à leur apparition. */
})();
