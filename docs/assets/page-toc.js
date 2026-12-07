/* "On this page" dropdown in the header, for pages that hide the table of contents sidebar
   (frontmatter hide: toc). It lists the page's ## and ### headings and marks the one you are reading. */
(() => {
  const ICON = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 5h2v2H3V5m4 0h14v2H7V5M3 11h2v2H3v-2m4 0h14v2H7v-2m-4 6h2v2H3v-2m4 0h14v2H7v-2"/></svg>';
  let wrap, button, menu;

  function headings() {
    return [...document.querySelectorAll(".md-content__inner :is(h2, h3)[id]")];
  }

  function label(h) {
    const c = h.cloneNode(true);
    c.querySelectorAll(".headerlink").forEach(x => x.remove());
    return c.textContent.trim();
  }

  function fill() {
    const hs = headings();
    const top = (document.querySelector(".md-header")?.offsetHeight || 0) + 16;
    let current = hs[0];
    for (const h of hs) if (h.getBoundingClientRect().top <= top) current = h;
    menu.innerHTML = "";
    for (const h of hs) {
      const a = document.createElement("a");
      a.href = "#" + h.id;
      a.textContent = label(h);
      a.className = "ptoc-" + h.tagName.toLowerCase() + (h === current ? " ptoc-current" : "");
      menu.appendChild(a);
    }
  }

  function open(yes) {
    if (yes) fill();
    menu.hidden = !yes;
    button.setAttribute("aria-expanded", yes);
  }

  function create() {
    const inner = document.querySelector(".md-header__inner");
    if (!inner) return false;
    wrap = document.createElement("div");
    wrap.className = "ptoc";
    wrap.innerHTML = `<button class="md-header__button ptoc-button" type="button" aria-haspopup="true" aria-expanded="false" title="On this page">${ICON}<span>On this page</span></button><nav class="ptoc-menu" hidden></nav>`;
    button = wrap.firstElementChild;
    menu = wrap.lastElementChild;
    const anchor = inner.querySelector(".md-header__option, label[for=__search]");
    inner.insertBefore(wrap, anchor);
    button.addEventListener("click", () => open(menu.hidden));
    menu.addEventListener("click", e => { if (e.target.closest("a")) open(false); });
    document.addEventListener("click", e => { if (!wrap.contains(e.target)) open(false); });
    document.addEventListener("keydown", e => { if (e.key === "Escape" && !menu.hidden) { open(false); button.focus(); } });
    return true;
  }

  function update() {
    if (!wrap && !create()) return;
    open(false);
    const tocHidden = document.querySelector(".md-sidebar--secondary[hidden]");
    // Wait a tick so other page scripts (the boss AI notes) have finished moving headings.
    setTimeout(() => { wrap.hidden = !tocHidden || headings().length < 2; });
  }

  // Material's instant navigation keeps the header and swaps the page: document$ fires on every page.
  if (window.document$) window.document$.subscribe(update);
  else document.addEventListener("DOMContentLoaded", update);
})();
