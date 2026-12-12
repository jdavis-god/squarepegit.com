/* Store links. Paste each URL here once the listing is live; empty means "coming soon". */
const STORES = {
  "stash.microsoft": "",
  "stash.mac": "",
  "stash.iphone": "https://apps.apple.com/app/id6845277029",
  "snapper.microsoft": "",
  "snapper.mac": "",
  "voyagent.iphone": ""   /* live after App Review: https://apps.apple.com/app/id6846542080 */
};

(() => {
  const root = document.documentElement;
  const base = document.currentScript?.src.replace(/assets\/site\.js.*$/, "") || "/";

  /* ---- theme: system by default, remembered when chosen ---- */
  const themeButtons = document.querySelectorAll("[data-theme-set]");
  function applyTheme(mode) {
    if (mode === "light" || mode === "dark") root.dataset.theme = mode;
    else delete root.dataset.theme;
    themeButtons.forEach(b => b.setAttribute("aria-pressed", String(b.dataset.themeSet === (mode || "system"))));
  }
  applyTheme(localStorage.getItem("theme") || "system");
  themeButtons.forEach(b => b.addEventListener("click", () => {
    const m = b.dataset.themeSet;
    if (m === "system") localStorage.removeItem("theme"); else localStorage.setItem("theme", m);
    applyTheme(m);
  }));

  /* ---- store buttons: lit when a URL exists ---- */
  document.querySelectorAll("[data-store]").forEach(a => {
    const url = STORES[a.dataset.store];
    if (url) {
      a.href = url;
      a.classList.remove("is-unlit");
      a.removeAttribute("aria-disabled");
      a.rel = "noopener";
    } else {
      a.removeAttribute("href");
      a.classList.add("is-unlit");
      a.setAttribute("aria-disabled", "true");
    }
  });

  /* ---- keyboard legends: Windows or Mac ---- */
  const isMac = /Mac|iPhone|iPad/.test(navigator.platform || navigator.userAgent);
  let os = localStorage.getItem("os") || (isMac ? "mac" : "win");
  const osButtons = document.querySelectorAll("[data-os-set]");
  function applyOS(v) {
    os = v;
    document.querySelectorAll("[data-os-only]").forEach(el => { el.hidden = el.dataset.osOnly !== v; });
    osButtons.forEach(b => b.setAttribute("aria-pressed", String(b.dataset.osSet === v)));
  }
  applyOS(os);
  osButtons.forEach(b => b.addEventListener("click", () => { localStorage.setItem("os", b.dataset.osSet); applyOS(b.dataset.osSet); }));

  /* ---- the apps answering their keys ---- */
  const stage = document.createElement("div");
  stage.className = "stage";
  stage.hidden = true;
  document.body.append(stage);
  let openApp = null;

  function press(app) {
    document.querySelectorAll(`[data-app="${app}"] .key`).forEach(k => {
      k.classList.add("is-down");
      setTimeout(() => k.classList.remove("is-down"), 160);
    });
  }

  function close() {
    if (!openApp) return;
    stage.classList.remove("is-open");
    openApp = null;
    const note = stage.querySelector(".stage-note");
    if (note) note.remove();
    setTimeout(() => { if (!openApp) { stage.hidden = true; stage.innerHTML = ""; } }, 420);
  }

  function open(app) {
    if (openApp === app) { close(); return; }
    press(app);
    const winKeys = "<kbd>Esc</kbd>";
    if (app === "stash") {
      stage.innerHTML = `
        <div class="dim" data-close></div>
        <p class="stage-note">This is Stash's clipboard history (sample data). Press ${winKeys} to close.</p>
        <div class="drawer" role="dialog" aria-label="Stash clipboard history, sample">
          <img src="${base}assets/img/stash-drawer.png" width="2400" height="258" alt="Stash's history drawer: a search box, shelves named Work, Snippets and Home, and a row of copied items including an email, a link, an image, code, a colour and a table.">
        </div>`;
    } else {
      stage.innerHTML = `
        <div class="dim" data-close></div>
        <p class="stage-note">This is Snapper's capture toolbar. Press ${winKeys} to close.</p>
        <div class="shot" role="dialog" aria-label="Snapper area capture, demonstration">
          <div class="sel"></div>
          <i class="corner c1"></i><i class="corner c2"></i><i class="corner c3"></i><i class="corner c4"></i>
          <span class="size">760 × 420</span>
          <img class="bar" src="${base}assets/img/snapper-toolbar.png" width="698" height="54" alt="Snapper's toolbar: Area, Fullscreen, Window, Scrolling, Timer, Text and Record, with the selection size 760 by 420.">
        </div>`;
    }
    stage.className = "stage stage--" + app;
    stage.hidden = false;
    openApp = app;
    requestAnimationFrame(() => requestAnimationFrame(() => stage.classList.add("is-open")));
  }

  stage.addEventListener("click", e => { if (e.target.closest("[data-close]")) close(); });
  document.querySelectorAll("[data-trigger]").forEach(el => el.addEventListener("click", () => open(el.dataset.trigger)));

  const onPage = app => document.querySelector(`[data-app="${app}"]`);
  document.addEventListener("keydown", e => {
    if (e.key === "Escape") { close(); return; }
    const mod = e.ctrlKey || e.metaKey;
    if (mod && e.shiftKey && !e.altKey && e.code === "KeyV" && onPage("stash")) { e.preventDefault(); open("stash"); }
    else if (e.altKey && e.shiftKey && e.code === "Digit1" && onPage("snapper")) { e.preventDefault(); open("snapper"); }
  });
  /* Windows only reports Print Screen on key up */
  document.addEventListener("keyup", e => { if (e.key === "PrintScreen" && onPage("snapper")) open("snapper"); });
})();
