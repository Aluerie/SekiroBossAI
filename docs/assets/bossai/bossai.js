/* Boss AI flowcharts.
   A page places <div class="bossai" data-boss="c5080" data-chart="choice"></div>; this script loads
   assets/bossai/c5080.json and draws that chart. Notes written under the page's "My notes" heading,
   one ### heading per move whose text contains the move id (A37, K36, a3046), are moved into the
   matching cards. Add data-tldr for the chart at a glance: each roll as a row of chips with its share of the roll,
   which jump to the full card when clicked (a "Back to the chart" button then returns), and hovering a chip lights up
   every chip of the same move. A card's id links to it: page/#A37 scrolls to that card and flashes it. */
(() => {
  const BASE = new URL(".", document.currentScript.src).href;
  const cache = {};
  // GitHub Pages lets a browser reuse a file for 10 minutes without asking; ask every time, so an edit shows at once.
  const FRESH = {cache: "no-cache"};
  const esc = s => String(s).replace(/[&<>"']/g, c => ({"&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"}[c]));
  // A card's cooldown, "15 s; hard 10 s after K30": ⏳ for a soft part (the move drops to weight 1), 🔒 in red for a
  // hard one (it can't be picked).
  const CD_TITLE = "Cooldown. ⏳ the move drops to weight 1; 🔒 hard: it can't be picked at all";
  const cooldown = cd => `<span class="ba-an ba-cd" title="${CD_TITLE}">` + cd.split("; ").map(p => {
    if (!/\bhard\b/.test(p)) return `⏳ ${esc(p)}`;
    return `<span class="ba-hard">🔒 ${esc(p.replace(/,? ?\bhard\b ?/, " ").trim())}</span>`;
  }).join("; ") + "</span>";
  const TAG = {
    peril: '<span class="ba-tag ba-t-peril">Perilous</span>',
    p2: '<span class="ba-tag ba-t-p2">Phase 2</span>',
    p3: '<span class="ba-tag ba-t-p3">Phase 3</span>',
    k: '<span class="ba-tag ba-t-k">Kengeki</span>',
    rc: '<span class="ba-rc" title="Recoils when deflected">↻</span>',
  };
  // Material Design icons (Pictogrammers, Apache 2.0) for the marks above a hit's bar.
  const ICON = {
    n: ["can't be blocked", "M1 4.27 2.28 3 20.5 21.22l-1.27 1.28L17 20.25c-1.43 1.32-3.13 2.29-5 2.75-5.16-1.26-9-6.45-9-12V6.27zM12 1l9 4v6c0 2.28-.65 4.5-1.77 6.41L5.65 3.82z"],
    g: ["grab", "M13 24c-3.26 0-6.19-2-7.4-5l-3.03-7.63a1 1 0 0 1 1.24-1.32l.79.26c.56.19 1.02.61 1.24 1.16L7.25 15H8V3.25a1.25 1.25 0 0 1 2.5 0V12h1V1.25a1.25 1.25 0 0 1 2.5 0V12h1V2.75a1.25 1.25 0 0 1 2.5 0V12h1V5.75a1.25 1.25 0 0 1 2.5 0V16c0 4.42-3.58 8-8 8"],
    only: ["only if", "M15 19.88c.04.3-.06.62-.29.83a.996.996 0 0 1-1.41 0L9.29 16.7a.99.99 0 0 1-.29-.83v-5.12L4.21 4.62a1 1 0 0 1 .17-1.4c.19-.14.4-.22.62-.22h14c.22 0 .43.08.62.22a1 1 0 0 1 .17 1.4L15 10.75zM7.04 5 11 10.06v5.52l2 2v-7.53L16.96 5z"],
    b: ["projectile fired", "m22 2-2 5-.97-.97L8 17.06V19l-3 3-1-2-2-1 3-3h1.94L17.97 4.97 17 4z"],
  };
  const icon = c => `<svg class="ba-ic ba-ic-${c}" viewBox="0 0 24 24"><path d="${ICON[c][1]}"/></svg>`;
  // A37, K36, a3046; a boss whose later phases run another script numbers those SA1, SK1, a100_3012, and a
  // partner fighting alongside him (the Brown ape next to the Headless Ape) BA1, BK1, and a third script LA1, LK1
  // (Shigenori Yamauchi next to the generals and the Seven Spears).
  const NOTE_ID = /\b([SBL]?[AK]\d+|a\d{3}_\d{4,5}|a\d{4,5})\b/;
  // Move clips live in the SekiroClips repo's site. Previewing locally, serve that repo's folder on port 8001.
  const LOCAL = ["127.0.0.1", "localhost"].includes(location.hostname);
  const CLIP_HOST = LOCAL ? "http://127.0.0.1:8001/" : "https://aluerie.github.io/SekiroClips/";

  function clipButton(data, key) {
    const clip = data.media && data.media.clips[key];
    if (!clip) return "";
    const url = f => esc(CLIP_HOST + data.media.base + f);
    return `<button class="ba-play" type="button" data-v="${url(clip.v)}" data-p="${url(clip.p)}">▶ clip</button>`;
  }

  // Clicking "▶ clip" opens the move's clip in its card, looping and muted; clicking again closes it.
  function toggleClip(button) {
    const card = button.closest(".ba-card");
    const open = card.querySelector("video.ba-video");
    if (open) {
      open.remove();
      button.textContent = "▶ clip";
      return;
    }
    const video = document.createElement("video");
    video.className = "ba-video";
    Object.assign(video, {muted: true, loop: true, autoplay: true, playsInline: true, controls: true});
    video.poster = button.dataset.p;
    video.src = button.dataset.v;
    button.closest(".ba-top").after(video);
    button.textContent = "✕ clip";
  }

  // Animation ids on a card show what the game files call their hits (cXXXX.names.json, written by
  // `python -m bossai`): on hover, or on a tap, which spells the name out after the id.
  const ANIM_ID = /\b(a\d{3}_\d{4,5}|a\d{4,5})\b/g;
  // With conds ({a3001: "≤3.3 m, in front"}), an animation the act's combo only goes on past under a check gets
  // that check after it.
  const animIds = (data, text, conds) => esc(text).replace(ANIM_ID, id => {
    const name = data.names && data.names[id];
    const shown = name ? `<span class="ba-aid" tabindex="0" title="${esc(name)}" data-n="${esc(name)}">${id}</span>` : id;
    const cond = conds && conds[id];
    if (!cond) return shown;
    const words = cond.split(" / ").map(alt => alt.split(", ").map(part => part
      .replace(/^≤/, "within ").replace(/^in front$/, "in front of him")).join(" and ")).join(", or ");
    const title = `The move only goes on past ${id} if ${id} hit you or, as it ends, you are ${words}; `
      + "otherwise he picks a new move.";
    return `${shown}<span class="ba-cond" title="${esc(title)}">${esc(cond.replace(/(, )?in front/g, (_, sep) => (sep ? " · front" : "front")))}</span>`;
  });

  // The range checks of a card's act (cXXXX.combos.json, written by `python -m bossai`): the chart's "scripts"
  // names the script each card prefix comes from, e.g. {"": "c5400/540000", "S": "c5400/540010"}.
  function combosOf(data, key) {
    const m = /^([SBL]?)([AK])(\d+)$/.exec(key);
    const src = m && data.scripts && data.scripts[m[1]];
    if (!src) return null;
    const [chr, script] = src.split("/");
    const fn = (m[2] === "A" ? "Act" : "Kengeki") + m[3].padStart(2, "0");
    const all = data.combos && data.combos[chr];
    return (all && all[script] && all[script][fn]) || null;
  }

  // The model whose script runs a card: the chart's "scripts" by the card's prefix (BA12 is the Brown ape's), the
  // main script for interrupts (a3046).
  function chrOf(data, key) {
    const m = /^([SBL]?)[AK]\d+$/.exec(key);
    const src = data.scripts && data.scripts[m ? m[1] : ""];
    return src ? src.split("/")[0] : null;
  }

  // Hit strips (cXXXX.hits.json, written by `python -m bossai`): one line per animation of the card that hits, on a
  // shared scale with a tick every second. A bar is a hitbox while it is out, its start time under it; above it, R/L
  // is the side he recoils to when you deflect it, and icons mark a hit that can't be blocked, a grab, a projectile. Marks: r/l recoil, f flinch only, x can't be deflected, n can't
  // be blocked, g grab, b a projectile fired, "!" the perilous warning.
  const HIT_WORDS = {
    r: "deflect: he recoils right", l: "deflect: he recoils left", f: "deflect: he only flinches",
    x: "can't be deflected", n: "can't be blocked", g: "grab", b: "projectile fired",
  };
  // Time labels closer than this (in % of the strip) to the last one drawn are left to the tooltip.
  const LABEL_GAP = 6;
  function hitStrips(data, key, moves) {
    const hits = data.hits && data.hits[chrOf(data, key)];
    if (!hits) return "";
    const ids = [...new Set(String(moves).match(ANIM_ID) || [])].filter(id => hits[id]);
    if (!ids.length) return "";
    const span = Math.max(1, Math.ceil(Math.max(...ids.flatMap(id => hits[id].map(h => h[1]))) + 0.15));
    const pct = t => (t / span * 100).toFixed(2);
    const rows = ids.map(id => {
      let last = -Infinity, lastTop = "", lastAt = -Infinity;
      const labels = [];
      const marks = hits[id].map(([start, end, m]) => {
        if (start / span * 100 - last >= LABEL_GAP) {
          last = start / span * 100;
          labels.push(`<b class="ba-ht${m === "!" ? " ba-ht-warn" : ""}" style="left:${pct(start)}%">${start}</b>`);
        }
        const time = start === end ? `${start} s` : `${start}–${end} s`;
        if (m === "!") {
          return `<i class="ba-h ba-h-warn" style="left:${pct(start)}%" title="${esc(`${id} · ${start} s · perilous warning`)}"></i>`;
        }
        const words = [...m].map(c => HIT_WORDS[c]).filter(Boolean);
        const cls = m.includes("x") ? "ba-h ba-h-x" : /[rl]/.test(m) ? "ba-h ba-h-rc" : "ba-h";
        const title = esc([`${id} · ${time}`, ...words].join(" · "));
        // Above the bar: R/L for his recoil side, then an icon per mark. Repeats of the last marks close by are left out.
        const side = m.includes("r") ? "R" : m.includes("l") ? "L" : "";
        const top = side + [...m].filter(c => ICON[c]).join("");
        const at = start / span * 100;
        let above = "";
        if (top && !(top === lastTop && at - lastAt < LABEL_GAP)) {
          const marks = (side ? `<b>${side}</b>` : "") + [...m].filter(c => ICON[c]).map(icon).join("");
          above = `<span class="ba-hm" style="left:${pct(start)}%" title="${title}">${marks}</span>`;
          lastTop = top;
          lastAt = at;
        }
        return `<i class="${cls}" style="left:${pct(start)}%;width:${pct(end - start)}%" title="${title}"></i>${above}`;
      }).join("");
      return `<div class="ba-hrow"><span class="ba-hid">${id}</span><span class="ba-hl">${marks}${labels.join("")}</span></div>`;
    }).join("");
    return `<div class="ba-hits" style="--ba-sec:${(100 / span).toFixed(3)}%" title="Timeline: when each hit comes out, in seconds from the start of its animation">${rows}</div>`;
  }

  // A chart can rename a phase tag for its boss: "tags": {"p2": "Unchained"}. The perilous tag names the attack's kind
  // (the act's "pk": thrust, sweep, grab, lightning...).
  const tag = (data, x, o) => {
    if (x === "peril" && o && o.pk) return `<span class="ba-tag ba-t-peril">Perilous ${esc(o.pk)}</span>`;
    return data.tags && data.tags[x] ? TAG[x].replace(/>[^<]*</, `>${esc(data.tags[x])}<`) : TAG[x];
  };

  // A card's share of its roll, by its cooldown: ⚖️ 24%, with the raw weight on hover ("*": only sometimes in the
  // roll, like on the chips at a glance), or a fixed chance (`p`). A card alone in its roll has none.
  function share(item, total) {
    const star = item.only ? "*" : "";
    if (item.p) return `<span class="ba-share" title="${item.p}% chance">⚖️ ${item.p}%${star}</span>`;
    if (!item.w || total <= item.w) return "";
    const pct = Math.round(item.w / total * 100) || "<1";
    const when = item.only ? `, when it is in the roll (only if ${item.only})` : "";
    const title = `Weight ${item.w} of ${total} in this roll: he picks it about ${pct}% of the time${when}`;
    return `<span class="ba-share" title="${esc(title)}">⚖️ ${pct}%${star}</span>`;
  }

  function card(data, item, total) {
    const o = Object.assign({}, data.acts[item.a], item);
    const t = o.t || [];
    const cls = ["ba-card", t.includes("peril") ? "ba-peril" : "", o.mv ? "ba-mv" : "", t.includes("k") ? "ba-kk" : ""].join(" ");
    const id = /^[SBL]?[AK]\d/.test(item.a) ? `<a class="ba-id" href="#${esc(item.a)}" title="Link to this card">${esc(item.a)}</a>` : "";
    // "only if" is a condition for the move to be in the roll; "also" is any other remark (another weight, say).
    const extra = (item.only ? `<span class="ba-only" title="Only in this roll if ${esc(item.only)}">${icon("only")}${esc(item.only)}</span>` : "")
      + (item.also ? `<span>${esc(item.also)}</span>` : "");
    const meta = extra ? `<div class="ba-meta">${extra}</div>` : "";
    return `<div class="${cls}" data-a="${esc(item.a)}"><div class="ba-top">${id}<span class="ba-nm">${esc(o.n)}</span>${t.map(x => tag(data, x, o)).join("")}</div>`
      + `<div class="ba-top"><span class="ba-an">${animIds(data, o.m, combosOf(data, item.a))}</span>${share(item, total)}${o.cd ? cooldown(o.cd) : ""}${clipButton(data, item.a)}</div>`
      + hitStrips(data, item.a, o.m)
      + `<p class="ba-d">${animIds(data, o.d)}</p>${meta}<div class="ba-notes" data-k="${esc(item.a)}"></div></div>`;
  }

  // The at-a-glance chart's chip: name, tags and the move's share of its roll ("*" marks a move that is only
  // sometimes in it), or its fixed chance (`p`, in percent: a roll like `random <= 30` rather than a weight).
  function chip(data, item, total) {
    const o = Object.assign({}, data.acts[item.a], item);
    const t = o.t || [];
    const cls = ["ba-chip", t.includes("peril") ? "ba-peril" : "", o.mv ? "ba-mv" : "", t.includes("k") ? "ba-kk" : ""].join(" ");
    const phase = ["p2", "p3"].filter(x => t.includes(x)).map(x => tag(data, x)).join("");
    const share = item.p ? `<b>${item.p}%</b>` : item.w && total > item.w ? `<b>${Math.round(item.w / total * 100) || "<1"}%${item.only ? "*" : ""}</b>` : "";
    const kind = t.includes("peril") ? `perilous ${o.pk || ""}`.trim() : "";
    const title = [item.a, kind, item.only ? `only if ${item.only}` : "", item.also || ""].filter(Boolean).join(" · ");
    // The act id first (A37); an interrupt's is its animation, which the card shows instead.
    const id = /^[SBL]?[AK]\d/.test(item.a) ? `<i>${esc(item.a)}</i>` : "";
    return `<button type="button" class="${cls}" data-a="${esc(item.a)}" title="${esc(title)}">${id}${esc(o.n)}${phase}${share}</button>`;
  }

  // Chips at a glance go in act order: the main script's acts (A3 before A11), then its Kengeki acts, then a later
  // phase's or a partner's (S, B, L), and interrupts (a3046) last.
  function actOrder(key) {
    const m = /^([SBL]?)([AK])(\d+)$/.exec(key);
    if (!m) return "9" + key;
    return `${" SBL".indexOf(m[1] || " ")}${m[2]}${m[3].padStart(4, "0")}`;
  }

  // How many times each card is drawn in a chart, {A30: 7, ...}: at a glance counts the different moves.
  function uses(spec) {
    const count = {};
    const walk = x => {
      (x.pick || []).forEach(i => { count[i.a] = (count[i.a] || 0) + 1; });
      (x.kids || []).forEach(([, kid]) => walk(kid));
      (x.ladder || []).forEach(walk);
    };
    walk(spec);
    return count;
  }

  function build(data, tldr) {
    let n = 0;
    const edges = [];
    const uid = () => "ba" + Math.random().toString(36).slice(2, 7) + n++;
    function node(x) {
      const id = uid();
      if (x.if !== undefined) return {id, html: `<div class="ba-dec${x.ken ? " ba-ken" : ""}" id="${id}">${esc(x.if)}</div>`};
      if (x.start !== undefined) return {id, html: `<div class="ba-start" id="${id}">${esc(x.start)}</div>`};
      if (x.note !== undefined) return {id, html: `<span class="ba-note" id="${id}">${x.note}</span>`};
      if (tldr) {
        const total = x.pick.reduce((sum, i) => sum + (i.w || 0), 0);
        const chips = [...x.pick].sort((p, q) => actOrder(p.a).localeCompare(actOrder(q.a))).map(i => chip(data, i, total));
        return {id, html: `<div class="ba-chips" id="${id}">${chips.join("")}</div>`};
      }
      const total = x.pick.reduce((sum, i) => sum + (i.w || 0), 0);
      const cards = x.pick.map(i => card(data, i, total)).join("");
      if (x.pick.length === 1) return {id, html: `<div id="${id}">${cards}</div>`};
      return {id, html: `<div class="ba-grp" id="${id}"><div class="ba-gh">One of these, ${x.pick.some(i => i.p) ? "by chance" : "by weight"}</div><div class="ba-cards">${cards}</div></div>`};
    }
    function tree(x) {
      const me = node(x);
      if (!x.kids) return me;
      const kids = x.kids.map(([label, child]) => {
        const r = tree(child);
        // At a glance, the label sits in line before its node, so the arrow points at the label.
        const kid = tldr ? uid() : null;
        edges.push([me.id, kid || r.id, label, "h"]);
        return `<div class="ba-kid"${kid ? ` id="${kid}"` : ""}>${label ? `<div class="ba-el">${esc(label)}</div>` : ""}${r.html}</div>`;
      }).join("");
      return {id: me.id, html: `<div class="ba-br"><div class="ba-pn">${me.html}</div><div class="ba-kids">${kids}</div></div>`};
    }
    function ladder(start, items) {
      const s = node({start});
      let prev = s.id;
      let html = `<div class="ba-rung"><div class="ba-br"><div class="ba-pn">${s.html}</div></div></div>`;
      items.forEach((t, i) => {
        const r = tree(t);
        edges.push([prev, r.id, i ? "no" : "", "v"]);
        html += `${i ? '<div class="ba-no">no ↓</div>' : ""}<div class="ba-rung">${r.html}</div>`;
        prev = r.id;
      });
      return html;
    }
    return {edges, ladder, tree};
  }

  function draw(el) {
    const svg = el.querySelector(":scope > .ba-inner > svg");
    if (!svg || getComputedStyle(svg).display === "none") return;
    const inner = svg.parentElement;
    const R = inner.getBoundingClientRect();
    let s = "";
    for (const [f, t, l, kind] of el._edges) {
      const fa = document.getElementById(f), tb = document.getElementById(t);
      if (!fa || !tb) continue;
      const a = fa.getBoundingClientRect(), b = tb.getBoundingClientRect();
      if (kind === "v") {
        const x = a.left + a.width / 2 - R.left, y1 = a.bottom - R.top, y2 = b.top - R.top - 2;
        s += `<path d="M${x} ${y1}V${y2}" marker-end="url(#${el._mid})"/>`;
        if (l) s += `<text x="${x + 8}" y="${(y1 + y2) / 2 + 4}">${esc(l)}</text>`;
      } else {
        const x1 = a.right - R.left, y1 = a.top + a.height / 2 - R.top, x2 = b.left - R.left - 2;
        const y2 = b.top + Math.min(b.height / 2, el._tldr ? 10 : 40) - R.top, mx = x1 + 18;
        s += `<path d="M${x1} ${y1}H${mx}V${y2}H${x2}" marker-end="url(#${el._mid})"/>`;
      }
    }
    svg.querySelector("g").innerHTML = s;
  }

  // Take the "My notes" section out of the page: {move id: [nodes]}.
  function collectNotes(article) {
    const notes = {};
    const h2 = [...article.querySelectorAll("h2")].find(h => /my notes/i.test(h.textContent));
    if (!h2) return notes;
    let key = null, node = h2.nextElementSibling;
    const remove = [h2];
    while (node && node.tagName !== "H2") {
      const next = node.nextElementSibling;
      if (node.tagName === "H3") {
        const m = node.textContent.match(NOTE_ID);
        key = m ? m[1] : null;
      } else if (key) {
        (notes[key] = notes[key] || []).push(node);
      }
      remove.push(node);
      node = next;
    }
    remove.forEach(x => x.remove());
    return notes;
  }

  function fillNotes(root, notes) {
    root.querySelectorAll(".ba-notes").forEach(box => {
      const nodes = notes[box.dataset.k];
      if (!nodes || !nodes.length) return;
      box.innerHTML = '<div class="ba-nh">My notes</div>';
      nodes.forEach(x => box.appendChild(x.cloneNode(true)));
    });
  }

  // A chip in the at-a-glance chart scrolls to its move's card in the full chart, and flashes it.
  function jump(chip, chart, act) {
    const a = CSS.escape(act);
    const sel = `.bossai[data-chart="${CSS.escape(chart)}"]:not([data-tldr]) .ba-card[data-a="${a}"]`;
    const target = document.querySelector(sel) || document.querySelector(`.bossai:not([data-tldr]) .ba-card[data-a="${a}"]`);
    if (!target) return;
    offerReturn(chip);
    flash(target);
  }

  // After a chip's jump, a button brings you back to where you were in the chart, and flashes the chip. It goes away
  // once used, or once you scroll back there yourself.
  let back = null;
  function offerReturn(chip) {
    if (!back) {
      back = document.createElement("button");
      back.type = "button";
      back.className = "ba-back";
      back.textContent = "↑ Back to the chart";
      back.addEventListener("click", () => {
        window.scrollTo({top: back._y, behavior: "smooth"});
        flash(back._chip, false);
        hideReturn();
      });
      window.addEventListener("scroll", () => {
        if (!back || back.hidden) return;
        const away = Math.abs(window.scrollY - back._y) > window.innerHeight / 2;
        if (away) back._left = true;
        else if (back._left) hideReturn();
      }, {passive: true});
    }
    Object.assign(back, {_y: window.scrollY, _chip: chip, _left: false, hidden: false});
    document.body.appendChild(back);
  }
  function hideReturn() {
    if (back) back.hidden = true;
  }

  // At a glance, hovering (or focusing) a chip lights up every chip of the same move and dims the rest.
  function lightUp(el, chip) {
    el.querySelectorAll(".ba-chip.ba-same").forEach(c => c.classList.remove("ba-same"));
    el.classList.toggle("ba-lit", !!chip);
    if (chip) el.querySelectorAll(`.ba-chip[data-a="${CSS.escape(chip.dataset.a)}"]`).forEach(c => c.classList.add("ba-same"));
  }

  // A link to a card, page/#A37: once the charts are drawn, and whenever the hash changes.
  function jumpToHash() {
    const key = decodeURIComponent(location.hash.slice(1));
    if (key) flash(document.querySelector(`.bossai:not([data-tldr]) .ba-card[data-a="${CSS.escape(key)}"]`));
  }

  function flash(target, scroll = true) {
    if (!target) return;
    if (scroll) target.scrollIntoView({behavior: "smooth", block: "center"});
    target.classList.remove("ba-flash");
    void target.offsetWidth;
    target.classList.add("ba-flash");
  }

  async function render() {
    hideReturn();  // from the last page, under instant navigation
    const charts = [...document.querySelectorAll(".bossai[data-boss][data-chart]")];
    if (!charts.length) return;
    const article = charts[0].closest("article") || document.body;
    const notes = collectNotes(article);
    for (const el of charts) {
      const boss = el.dataset.boss;
      // The chart, plus its clips when the boss has any (cXXXX.clips.json, written by `python -m clips publish`)
      // and the game files' attack names (cXXXX.names.json, written by `python -m bossai`).
      const optional = name => fetch(BASE + boss + name, FRESH).then(r => (r.ok ? r.json() : null)).catch(() => null);
      cache[boss] = cache[boss] || Promise.all([
        fetch(BASE + boss + ".json", FRESH).then(r => r.json()),
        optional(".clips.json"),
        optional(".names.json"),
      ]).then(([data, media, names]) => {
        // Range checks come from each model the chart's scripts belong to (a chart can borrow another's script).
        const chrs = [...new Set(Object.values(data.scripts || {}).map(s => s.split("/")[0]))];
        // Hit timings too (cXXXX.hits.json): an interrupt or a partner's card times its hits with its own model's.
        const each = file => Promise.all(chrs.map(c => fetch(BASE + c + file, FRESH).then(r => (r.ok ? r.json() : null)).catch(() => null)))
          .then(found => Object.fromEntries(chrs.map((c, i) => [c, found[i]])));
        return Promise.all([each(".combos.json"), each(".hits.json")])
          .then(([combos, hits]) => Object.assign(data, {media, names, combos, hits}));
      });
      let data;
      try {
        data = await cache[boss];
      } catch (e) {
        el.textContent = "Could not load the chart data.";
        continue;
      }
      const spec = data.charts[el.dataset.chart];
      if (!spec) {
        el.textContent = `No chart "${el.dataset.chart}" in ${boss}.json.`;
        continue;
      }
      const tldr = el.hasAttribute("data-tldr");
      if (tldr) el.classList.add("ba-tldr");
      const counts = uses(spec);
      const b = build(data, tldr);
      const html = spec.ladder ? b.ladder(spec.start, spec.ladder) : b.tree(spec).html;
      el._edges = b.edges;
      el._tldr = tldr;
      el._mid = "bam" + el.dataset.chart + (tldr ? "t" : "");
      // At a glance: how many different moves the chart holds, however many times each is drawn.
      const moves = Object.keys(counts).length;
      const count = tldr ? `<p class="ba-count">${moves} different moves in this chart.</p>` : "";
      el.innerHTML = `${count}<div class="ba-inner"><svg class="ba-edges" aria-hidden="true"><defs><marker id="${el._mid}" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto"><path d="M0 0L10 5L0 10z"/></marker></defs><g></g></svg>${html}</div>`;
      if (!tldr) fillNotes(el, notes);
      el.addEventListener("click", e => {
        const button = e.target.closest(".ba-play");
        if (button) toggleClip(button);
        const aid = e.target.closest(".ba-aid");
        if (aid) aid.classList.toggle("ba-open");
        const link = e.target.closest("a.ba-id");
        if (link && link.hash === location.hash) jumpToHash();  // no hashchange when the hash is already this card's
        const chipped = e.target.closest(".ba-chip");
        if (chipped) jump(chipped, el.dataset.chart, chipped.dataset.a);
      });
      if (tldr) {
        el.addEventListener("mouseover", e => lightUp(el, e.target.closest(".ba-chip")));
        el.addEventListener("mouseleave", () => lightUp(el, null));
        el.addEventListener("focusin", e => lightUp(el, e.target.closest(".ba-chip")));
        el.addEventListener("focusout", () => lightUp(el, null));
      }
      new ResizeObserver(() => draw(el)).observe(el.firstElementChild);
      draw(el);
    }
    if (document.fonts) document.fonts.ready.then(() => charts.forEach(draw));
    jumpToHash();
  }

  // Material's instant navigation swaps pages without reloading scripts: document$ fires on every page.
  window.addEventListener("hashchange", jumpToHash);
  if (window.document$) window.document$.subscribe(render);
  else document.addEventListener("DOMContentLoaded", render);
})();
