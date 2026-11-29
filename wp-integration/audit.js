/*
 * insider in — script d'audit réutilisable (maquette HTML et site WordPress)
 * À exécuter dans la console de la page (ou via l'outil navigateur).
 *
 *   INSIDER_AUDIT.spec()      → fiche de la maquette : palette, polices, échelle typo, rayons, ombres
 *   INSIDER_AUDIT.grid()      → bords gauche/droit du header, de chaque section et du footer
 *   INSIDER_AUDIT.overflow()  → défilement horizontal réel + éléments qui débordent
 *   INSIDER_AUDIT.texts(sel)  → styles typographiques des éléments texte d'une zone
 *   INSIDER_AUDIT.boxes(sel)  → géométrie (x, y, largeur, hauteur, paddings, gap) des conteneurs d'une zone
 *   INSIDER_AUDIT.parasites() → paddings parasites et textes écrasés (largeur < 40px ou hauteur de ligne > 3 lignes pour 1 mot)
 *
 * Géométrie uniquement sur les conteneurs, typographie uniquement sur les éléments texte.
 */
(function () {
  const r = (n) => Math.round(n * 10) / 10;
  const vis = (el) => {
    const s = getComputedStyle(el);
    const b = el.getBoundingClientRect();
    return s.display !== "none" && s.visibility !== "hidden" && b.width > 0 && b.height > 0;
  };
  const TEXT = "h1,h2,h3,h4,h5,h6,p,a,button,label,small,strong,em,span,li,summary,input,select,textarea,time,figcaption,blockquote,cite";
  const ownText = (el) => [...el.childNodes].some((n) => n.nodeType === 3 && n.textContent.trim());

  function typo(el) {
    const s = getComputedStyle(el);
    return {
      family: s.fontFamily.split(",")[0].replace(/["']/g, "").trim(),
      size: s.fontSize, weight: s.fontWeight, lh: s.lineHeight, ls: s.letterSpacing,
      color: s.color, transform: s.textTransform, align: s.textAlign, style: s.fontStyle,
    };
  }

  function spec() {
    const colors = {}, bgs = {}, radii = {}, shadows = {}, fonts = {}, scale = {};
    document.querySelectorAll("body *").forEach((el) => {
      if (!vis(el)) return;
      const s = getComputedStyle(el);
      if (ownText(el)) {
        colors[s.color] = (colors[s.color] || 0) + 1;
        const f = s.fontFamily.split(",")[0].replace(/["']/g, "").trim() + " " + s.fontWeight;
        fonts[f] = (fonts[f] || 0) + 1;
        const k = `${el.tagName.toLowerCase()} ${s.fontSize}/${s.lineHeight} w${s.fontWeight} ls${s.letterSpacing}${s.textTransform !== "none" ? " " + s.textTransform : ""}`;
        scale[k] = (scale[k] || 0) + 1;
      }
      if (s.backgroundColor !== "rgba(0, 0, 0, 0)") bgs[s.backgroundColor] = (bgs[s.backgroundColor] || 0) + 1;
      if (s.borderTopLeftRadius !== "0px") radii[s.borderTopLeftRadius] = (radii[s.borderTopLeftRadius] || 0) + 1;
      if (s.boxShadow !== "none") shadows[s.boxShadow] = (shadows[s.boxShadow] || 0) + 1;
    });
    const sort = (o) => Object.entries(o).sort((a, b) => b[1] - a[1]);
    return { width: innerWidth, colors: sort(colors), backgrounds: sort(bgs), fonts: sort(fonts), radii: sort(radii), shadows: sort(shadows), scale: sort(scale) };
  }

  // Zones de la grille : header, chaque section de premier niveau, footer
  function zones() {
    const list = [];
    const add = (name, el) => el && list.push([name, el]);
    add("header", document.querySelector("header.site-header .wrap, #masthead .ast-container, header .ast-builder-grid-row, header"));
    document.querySelectorAll("main > section, main > div > section, .hero-shell, .search, [data-elementor-type='wp-page'] > .e-con, [data-elementor-type='wp-page'] > div > .e-con, [data-elementor-type='wp-page'] > *").forEach((s, i) => {
      const inner = s.querySelector(":scope > .wrap, :scope > .e-con-inner, :scope > div") || s;
      add((s.id || s.className.toString().split(" ")[0] || "section") + "#" + i, inner);
    });
    add("footer", document.querySelector("footer .wrap, footer .ast-container, footer"));
    return list;
  }

  function contentEdges(el) {
    const b = el.getBoundingClientRect();
    const s = getComputedStyle(el);
    return { left: r(b.left + parseFloat(s.paddingLeft)), right: r(b.right - parseFloat(s.paddingRight)) };
  }

  function grid() {
    return zones().map(([n, el]) => ({ zone: n, ...contentEdges(el), outerLeft: r(el.getBoundingClientRect().left), outerRight: r(el.getBoundingClientRect().right) }));
  }

  function overflow() {
    const w = document.documentElement.clientWidth;
    const out = [];
    document.querySelectorAll("body *").forEach((el) => {
      if (!vis(el)) return;
      const b = el.getBoundingClientRect();
      if (b.right > w + 1 || b.left < -1) {
        // ignore les enfants d'un parent qui coupe le débordement
        let p = el.parentElement, clipped = false;
        while (p && p !== document.body) {
          const ps = getComputedStyle(p);
          if (ps.overflowX !== "visible" || ps.overflow === "hidden") { clipped = true; break; }
          p = p.parentElement;
        }
        if (!clipped) out.push({ el: el.tagName.toLowerCase() + "." + el.className.toString().split(" ")[0], left: r(b.left), right: r(b.right) });
      }
    });
    return { scrollWidth: document.documentElement.scrollWidth, clientWidth: w, horizontalScroll: document.documentElement.scrollWidth > w, offenders: out.slice(0, 20) };
  }

  function texts(sel) {
    const root = typeof sel === "string" ? document.querySelector(sel) : sel || document.body;
    if (!root) return "zone introuvable : " + sel;
    const out = [];
    root.querySelectorAll(TEXT).forEach((el) => {
      if (!vis(el) || !ownText(el)) return;
      out.push({ text: el.textContent.trim().replace(/\s+/g, " ").slice(0, 40), tag: el.tagName.toLowerCase(), ...typo(el) });
    });
    return out;
  }

  function boxes(sel) {
    const root = typeof sel === "string" ? document.querySelector(sel) : sel || document.body;
    if (!root) return "zone introuvable : " + sel;
    const out = [];
    [root, ...root.querySelectorAll("*")].forEach((el) => {
      if (!vis(el) || ownText(el) && !el.children.length) return;
      const s = getComputedStyle(el);
      if (!/(flex|grid|block)/.test(s.display)) return;
      const b = el.getBoundingClientRect();
      out.push({
        el: el.tagName.toLowerCase() + "." + el.className.toString().split(" ").filter(Boolean).slice(0, 2).join("."),
        x: r(b.left), y: r(b.top + scrollY), w: r(b.width), h: r(b.height),
        pad: s.padding, gap: s.gap, display: s.display, radius: s.borderRadius, bg: s.backgroundColor,
      });
    });
    return out;
  }

  function parasites() {
    const out = [];
    document.querySelectorAll("body *").forEach((el) => {
      if (!vis(el)) return;
      const s = getComputedStyle(el);
      const b = el.getBoundingClientRect();
      if (ownText(el)) {
        const lh = parseFloat(s.lineHeight) || parseFloat(s.fontSize) * 1.2;
        const words = el.textContent.trim().split(/\s+/).length;
        if (b.width < 40 && el.textContent.trim().length > 6) out.push({ issue: "texte écrasé", el: el.tagName, text: el.textContent.trim().slice(0, 30), w: r(b.width) });
        if (words <= 2 && b.height > lh * 2.5) out.push({ issue: "mot coupé sur plusieurs lignes", el: el.tagName, text: el.textContent.trim().slice(0, 30), h: r(b.height) });
      }
    });
    return out;
  }

  window.INSIDER_AUDIT = { spec, grid, overflow, texts, boxes, parasites, zones };
  return "INSIDER_AUDIT prêt";
})();
