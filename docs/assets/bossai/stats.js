/* Boss stats tables.
   A page places <div class="bossai-stats" data-chr="c1370 c1380" data-rows="13700000 13800000"></div> (data-rows
   optional: only those NpcParam rows); this script loads assets/bossai/cXXXX.stats.json, written by
   `python -m bossai.stats`, and draws one table per fight: HP, posture and the rest from NG to NG+7, for the time
   of day (or Demon Bell) picked on its buttons, with or without Charmless. */
(() => {
  const BASE = new URL(".", document.currentScript.src).href;
  const esc = s => String(s).replace(/[&<>"']/g, c => ({"&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"}[c]));
  const num = n => n.toLocaleString("en-US");
  const ROWS = [
    ["hp", "HP", num],
    ["posture", "Posture", num],
    ["regen", "Posture regen /s", num],
    ["attack", "Damage ×", x => x.toFixed(2)],
    ["postureAttack", "Posture damage ×", x => x.toFixed(2)],
  ];
  const CYCLES = ["NG", "NG+1", "NG+2", "NG+3", "NG+4", "NG+5", "NG+6", "NG+7"];

  function table(step, charmless) {
    const v = step[charmless ? "charmless" : "normal"];
    const head = `<tr><th></th>${CYCLES.map(c => `<th>${c}</th>`).join("")}</tr>`;
    const body = ROWS.map(([k, label, fmt]) => `<tr><th>${label}</th>${v[k].map(x => `<td>${fmt(x)}</td>`).join("")}</tr>`).join("");
    return `<table class="bs-table">${head}${body}</table>`;
  }

  function fight(f, label) {
    const base = [`HP <b>${num(f.hp)}</b>`, `posture <b>${num(f.posture)}</b>`];
    let regen = `regenerates <b>${f.regen}</b>/s`;
    if (f.regenSteps.length) regen += ` (${f.regenSteps.map(([hp, x]) => `×${x} at ≤${hp}% HP`).join(", ")})`;
    base.push(regen);
    if (f.taken.fire) base.push(`takes fire ×${f.taken.fire}`);
    if (f.taken.lightning) base.push(`takes lightning ×${f.taken.lightning}`);
    base.push(f.poison >= 999 ? "immune to poison" : `poison resistance ${f.poison}`);
    const steps = f.steps.length > 1
      ? `<div class="bs-steps" role="group" aria-label="Time of day">${f.steps.map((s, i) => `<button type="button" data-i="${i}"${i ? "" : ' class="bs-on"'}>${esc(s.label)}</button>`).join("")}</div>`
      : "";
    return `<div class="bs-fight"><div class="bs-head"><b>${esc(label)}</b>${f.area ? `<span title="The area scaling its NpcParam row uses: not always where he stands">scales as ${esc(f.area)}</span>` : ""}</div>`
      + `<div class="bs-base">${base.join(" · ")}</div>${steps}<div class="bs-tw">${table(f.steps[0], false)}</div></div>`;
  }

  async function render() {
    for (const el of document.querySelectorAll(".bossai-stats[data-chr]")) {
      let fights;
      try {
        const files = await Promise.all(el.dataset.chr.split(/\s+/).map(c => fetch(BASE + c + ".stats.json").then(r => r.json())));
        fights = files.flatMap(d => d.fights);
      } catch (e) {
        el.textContent = "Could not load the stats.";
        continue;
      }
      const only = el.dataset.rows ? el.dataset.rows.split(/\s+/).map(Number) : null;
      if (only) fights = only.map(r => fights.find(f => f.row === r)).filter(Boolean);
      // Fights with the same health bar name (the four Folding Screen Monkeys) are told apart by their row's name.
      const label = f => fights.filter(g => g.name === f.name).length > 1 && f.rowName.includes(" - ")
        ? `${f.name}: ${f.rowName.split(" - ").pop()}` : f.name;
      el.innerHTML = `<label class="bs-charm"><input type="checkbox"> Charmless</label>`
        + fights.map(f => fight(f, label(f))).join("");
      const state = fights.map(() => 0);
      const redraw = () => el.querySelectorAll(".bs-fight").forEach((box, i) => {
        box.querySelector(".bs-tw").innerHTML = table(fights[i].steps[state[i]], el.querySelector(".bs-charm input").checked);
        box.querySelectorAll(".bs-steps button").forEach(b => b.classList.toggle("bs-on", +b.dataset.i === state[i]));
      });
      el.addEventListener("click", e => {
        const b = e.target.closest(".bs-steps button");
        if (!b) return;
        state[[...el.querySelectorAll(".bs-fight")].indexOf(b.closest(".bs-fight"))] = +b.dataset.i;
        redraw();
      });
      el.querySelector(".bs-charm input").addEventListener("change", redraw);
    }
  }

  if (window.document$) window.document$.subscribe(render);
  else document.addEventListener("DOMContentLoaded", render);
})();
