/* Boss AI as one graph (experiment).
   A page places <div class="bossai-graph" data-boss="c5080"></div>; this script loads assets/bossai/c5080.json and
   draws its "choice", "kengeki" and "interrupts" charts as one graph: every check once, every move once, and the
   arrows between them. A move that several checks can pick gets several arrows in, not several copies.
   Dashed arrows lead from a move to what can follow it: an interrupt whose trigger animation the move plays, or
   Kengeki after a move that recoils when deflected. Hover a node to light up its arrows; click a move for its card.
   The layout is ELK's layered algorithm (elkjs, EPL-2.0), loaded from jsDelivr only on pages with a graph. */
(() => {
  const BASE = new URL(".", document.currentScript.src).href;
  const ELK_URL = "https://cdn.jsdelivr.net/npm/elkjs@0.12.2/lib/elk.bundled.js";
  const ANIM_ID = /\b(a\d{3}_\d{4,5}|a\d{4,5})\b/g;
  const esc = s => String(s).replace(/[&<>"']/g, c => ({"&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"}[c]));
  let elkReady = null;

  function loadElk() {
    elkReady = elkReady || new Promise((resolve, reject) => {
      const s = document.createElement("script");
      s.src = ELK_URL;
      s.onload = () => resolve(new window.ELK());
      s.onerror = reject;
      document.head.appendChild(s);
    });
    return elkReady;
  }

  // The graph's nodes and edges from the chart data. Nodes: {id, kind, html}; edges: {from, to, label, kind}.
  function model(data) {
    const nodes = new Map(), edges = [];
    let n = 0;
    const add = (id, kind, html) => { if (!nodes.has(id)) nodes.set(id, {id, kind, html}); return id; };
    // from is a node or a ladder's port ("start:choice.p3"); src is the node it belongs to, for hover.
    const edge = (from, to, label = "", kind = "", src = from) => edges.push({from, to, label, kind, src});
    const move = key => {
      const o = data.acts[key] || {n: key};
      const t = o.t || [];
      const cls = ["ba-chip", t.includes("peril") ? "ba-peril" : "", o.mv ? "ba-mv" : "", t.includes("k") ? "ba-kk" : ""].join(" ");
      const phase = t.includes("p2") ? '<span class="ba-tag ba-t-p2">2nd bar</span>' : "";
      const kind = t.includes("peril") ? ` · perilous ${o.pk || ""}` : "";
      return add("m:" + key, "move", `<button type="button" class="${cls}" data-a="${esc(key)}" title="${esc(key + kind)}">${esc(o.n)}${phase}</button>`);
    };
    // A chart node; returns its id, or null for a note that only points elsewhere.
    function walk(x, chart) {
      if (x.if !== undefined) {
        const id = add(`d${n++}`, "dec", `<div class="ba-dec${x.ken || chart === "kengeki" ? " ba-ken" : ""}">${esc(x.if)}</div>`);
        nodes.get(id).text = x.if;
        nodes.get(id).chart = chart;
        for (const [label, kid] of x.kids || []) link(id, kid, label, chart, id);
        return id;
      }
      if (x.note !== undefined) {
        if (/#kengeki/.test(x.note)) return "start:kengeki";
        return add(`n${n++}`, "note", `<span class="ba-note">${x.note.replace(/<[^>]+>/g, "")}</span>`);
      }
      return null;
    }
    function link(from, kid, label, chart, src) {
      if (kid.pick) {
        const total = kid.pick.reduce((sum, i) => sum + (i.w || 0), 0);
        for (const i of kid.pick) {
          const share = i.w && total > i.w ? `${Math.round(i.w / total * 100) || "<1"}%${i.only ? "*" : ""}` : "";
          edge(from, move(i.a), [label, share].filter(Boolean).join(" · "), "", src);
        }
        return;
      }
      const to = walk(kid, chart);
      if (to) edge(from, to, label, "", src);
    }
    for (const [name, spec] of Object.entries(data.charts)) {
      if (!["choice", "kengeki", "interrupts"].includes(name)) continue;
      const ken = name === "kengeki" ? " ba-ken" : "";
      if (spec.ladder) {
        // A ladder is one node: its checks top to bottom, the first that matches wins, each with arrows out of its
        // own row (a port).
        const id = "start:" + name;
        const rows = spec.ladder.map((r, i) => `<div class="ba-dec${ken}" data-p="${i}">${esc(r.if !== undefined ? r.if : "otherwise")}</div>`);
        add(id, "ladder", `<div class="ba-gladder"><div class="ba-start">${esc(spec.start || name)}</div>${rows.join('<div class="ba-gno">no ↓</div>')}</div>`);
        nodes.get(id).ports = spec.ladder.length;
        spec.ladder.forEach((rung, i) => {
          const port = `${id}.p${i}`;
          if (rung.if === undefined) link(port, rung, "", name, id);
          else for (const [label, kid] of rung.kids || []) link(port, kid, label === "yes" ? "" : label, name, id);
        });
        continue;
      }
      const start = add("start:" + name, "start", `<div class="ba-start">${esc(spec.start || name)}</div>`);
      {
        for (const [label, kid] of spec.kids || []) link(start, kid, label, name);
      }
    }
    // Interrupts: a dashed arrow from each move that plays the trigger animation named in the check, else from the
    // "while an action is running" start.
    const plays = key => new Set(String((data.acts[key] || {}).m || "").match(ANIM_ID) || []);
    const moves = [...nodes.values()].filter(x => x.kind === "move").map(x => x.id.slice(2));
    for (const e of edges.filter(e => e.from === "start:interrupts")) {
      const trigger = nodes.get(e.to).text || "";
      const anims = (trigger.match(ANIM_ID) || []).filter(a => !/^a2/.test(a));
      const from = moves.filter(k => anims.some(a => plays(k).has(a)));
      if (from.length) {
        e.drop = true;
        from.forEach(k => edge("m:" + k, e.to, "", "after"));
      }
    }
    // Kengeki: a dashed arrow from every move that recoils when deflected.
    if (nodes.has("start:kengeki")) {
      for (const k of moves) {
        if (((data.acts[k] || {}).t || []).includes("rc")) edge("m:" + k, "start:kengeki", "", "deflect");
      }
    }
    return {nodes: [...nodes.values()], edges: edges.filter(e => !e.drop)};
  }

  async function render(el) {
    const boss = el.dataset.boss;
    const [data, elk] = await Promise.all([
      fetch(BASE + boss + ".json", {cache: "no-cache"}).then(r => r.json()),
      loadElk(),
    ]);
    const g = model(data);
    // Measure the nodes as the page draws them.
    el.innerHTML = `<div class="bossai ba-tldr ba-graph"><div class="ba-gnodes">${g.nodes.map(x => `<div class="ba-gn ba-gn-${x.kind}" data-id="${esc(x.id)}">${x.html}</div>`).join("")}</div></div>`;
    const box = el.querySelector(".ba-graph");
    const holders = new Map([...box.querySelectorAll(".ba-gn")].map(d => [d.dataset.id, d]));
    const size = id => { const r = holders.get(id).getBoundingClientRect(); return {width: Math.ceil(r.width), height: Math.ceil(r.height)}; };
    const graph = {
      id: "root",
      layoutOptions: {
        "elk.algorithm": "layered",
        "elk.direction": "RIGHT",
        "elk.edgeRouting": "ORTHOGONAL",
        "elk.layered.spacing.nodeNodeBetweenLayers": "46",
        "elk.spacing.nodeNode": "8",
        "elk.spacing.edgeEdge": "4",
        "elk.spacing.edgeNode": "8",
        "elk.layered.nodePlacement.strategy": "NETWORK_SIMPLEX",
        "elk.layered.crossingMinimization.strategy": "LAYER_SWEEP",
        "elk.edgeLabels.inline": "true",
      },
      children: g.nodes.map(x => {
        const child = {id: x.id, ...size(x.id)};
        if (!x.ports) return child;
        // A ladder's ports sit on its right edge, level with each check.
        const top = holders.get(x.id).getBoundingClientRect().top;
        child.layoutOptions = {"elk.portConstraints": "FIXED_POS"};
        child.ports = [...holders.get(x.id).querySelectorAll("[data-p]")].map(row => {
          const r = row.getBoundingClientRect();
          return {id: `${x.id}.p${row.dataset.p}`, x: child.width, y: r.top - top + r.height / 2, width: 0, height: 0,
            layoutOptions: {"elk.port.side": "EAST"}};
        });
        return child;
      }),
      edges: g.edges.map((e, i) => ({
        id: "e" + i, sources: [e.from], targets: [e.to],
        labels: e.label ? [{text: e.label, width: e.label.length * 5.4 + 6, height: 11}] : [],
      })),
    };
    const out = await elk.layout(graph);
    for (const c of out.children) Object.assign(holders.get(c.id).style, {left: c.x + "px", top: c.y + "px"});
    const paths = out.edges.map((e, i) => {
      const s = e.sections[0];
      const pts = [s.startPoint, ...(s.bendPoints || []), s.endPoint];
      const d = "M" + pts.map(p => `${p.x} ${p.y}`).join("L");
      const kind = g.edges[i].kind;
      const label = (e.labels || []).map(l => `<text x="${l.x + 2}" y="${l.y + 9}">${esc(l.text)}</text>`).join("");
      return `<g class="ba-ge${kind ? " ba-ge-" + kind : ""}" data-s="${esc(g.edges[i].src)}" data-t="${esc(g.edges[i].to)}"><path d="${d}" marker-end="url(#bagm)"/>${label}</g>`;
    }).join("");
    box.style.width = out.width + "px";
    box.style.height = out.height + "px";
    box.insertAdjacentHTML("afterbegin", `<svg class="ba-gedges" width="${out.width}" height="${out.height}"><defs><marker id="bagm" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M0 0L10 5L0 10z"/></marker></defs>${paths}</svg>`);
    box.classList.add("ba-laid");
    // Hover a node: its arrows stand out, the rest fade.
    box.addEventListener("mouseover", e => {
      const node = e.target.closest(".ba-gn");
      if (!node) return;
      box.classList.add("ba-focus");
      box.querySelectorAll(".ba-ge").forEach(x => x.classList.toggle("ba-on", x.dataset.s === node.dataset.id || x.dataset.t === node.dataset.id));
    });
    box.addEventListener("mouseout", e => {
      if (!e.relatedTarget || !e.relatedTarget.closest || !e.relatedTarget.closest(".ba-gn")) box.classList.remove("ba-focus");
    });
    // Click a move: its card in the full chart.
    box.addEventListener("click", e => {
      const chip = e.target.closest(".ba-chip");
      if (!chip) return;
      const card = document.querySelector(`.bossai:not([data-tldr]) .ba-card[data-a="${CSS.escape(chip.dataset.a)}"]`);
      if (!card) return;
      card.scrollIntoView({behavior: "smooth", block: "center"});
      card.classList.remove("ba-flash");
      void card.offsetWidth;
      card.classList.add("ba-flash");
    });
  }

  function renderAll() {
    document.querySelectorAll(".bossai-graph[data-boss]").forEach(el => render(el).catch(err => {
      el.textContent = "Could not draw the graph.";
      console.error(err);
    }));
  }
  if (window.document$) window.document$.subscribe(renderAll);
  else document.addEventListener("DOMContentLoaded", renderAll);
})();
