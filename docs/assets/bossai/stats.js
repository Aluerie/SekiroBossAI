/* Boss stats tables.
   A page places <div class="bossai-stats" data-chr="c1370 c1380" data-rows="13700000 13800000"></div> (data-rows
   optional: only those NpcParam rows); this script loads assets/bossai/cXXXX.stats.json, written by
   `python -m bossai.stats`, and draws one box per fight: HP, posture, poise and damage from NG to NG+7, for the
   scaling step picked on its buttons, with or without Charmless. The secondary numbers fold away under "More". */
(() => {
  const BASE = new URL(".", document.currentScript.src).href;
  const esc = s => String(s).replace(/[&<>"']/g, c => ({"&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"}[c]));
  const num = n => n.toLocaleString("en-US");
  const times = x => x.toFixed(2);
  // An R1 (Kusabimaru's light attack) does 40 poise damage.
  const R1 = 40;
  const MAIN = [
    ["HP", v => v.hp.map(num)],
    ["Posture", v => v.posture.map(num)],
    ["Poise", v => v.poise.map(num)],
    [`Poise ÷ R1 (${R1})`, v => v.poise.map(p => (p / R1).toFixed(1))],
    ["Damage ×", v => v.attack.map(times)],
    ["Posture damage ×", v => v.postureAttack.map(times)],
  ];
  const MORE = [["Posture regen /s", v => v.regen.map(num)]];
  const CYCLES = ["NG", "NG+1", "NG+2", "NG+3", "NG+4", "NG+5", "NG+6", "NG+7"];

  function table(rows, v) {
    const head = `<tr><th></th>${CYCLES.map(c => `<th>${c}</th>`).join("")}</tr>`;
    const body = rows.map(([label, cells]) => `<tr><th>${label}</th>${cells(v).map(x => `<td>${x}</td>`).join("")}</tr>`).join("");
    return `<table class="bs-table">${head}${body}</table>`;
  }

  // One line of what he takes more or less than normal from, by kind of attack; hover a kind for its attacks.
  function resist(list) {
    const groups = {weak: [], resists: [], immune: []};
    // The Armored Warrior takes no damage from anything: say so once, then show only posture.
    const noDamage = list.some(r => r.damage === 0) && list.every(r => r.damage === null || r.damage === 0);
    for (const r of list) {
      const d = noDamage ? null : r.damage, p = r.posture;
      const parts = d !== null && d === p ? [[d, ""]]
        : [[d, " damage"], [p, " posture"]].filter(([x]) => x !== null && x !== 1);
      const by = {};
      for (const [x, what] of parts) {
        const g = x === 0 ? "immune" : x > 1 ? "weak" : "resists";
        (by[g] ||= []).push(x === 0 ? what.trim() : `×${+x.toFixed(3)}${what}`);
      }
      for (const [g, xs] of Object.entries(by)) {
        const detail = xs.filter(Boolean).join(", ");
        groups[g].push(`<span title="${esc(r.attacks)}">${esc(r.kind)}${detail ? " " + detail : ""}</span>`);
      }
    }
    const out = noDamage ? ["<b>Takes no damage.</b>"] : [];
    for (const [g, title] of [["weak", "Weak to"], ["resists", "Resists"], ["immune", "Immune to"]])
      if (groups[g].length) out.push(`<b>${title}</b> ${groups[g].join(", ")}`);
    return out.length ? `<div class="bs-res">${out.join(" · ")}</div>` : "";
  }

  // Parts of the model hits on which do more or less (Gyoubu himself, not his horse); parts alike are merged.
  function parts(list, images) {
    const fmt = (d, p) => d === p ? `×${d}` : [[d, "damage"], [p, "posture"]].filter(([x]) => x !== 1).map(([x, w]) => `×${x} ${w}`).join(", ");
    const merged = {};
    const big = r => Math.max(r.damage, r.posture);
    for (const r of [...list].sort((a, b) => big(b) - big(a))) (merged[fmt(r.damage, r.posture)] ||= []).push(r);
    const out = Object.entries(merged).map(([x, rs]) =>
      rs.map(r => `<span title="${esc(r.bodies.join(", "))}">${esc(r.part)}</span>`).join(", ") + " " + x);
    const pic = (images || []).map(([src, caption]) => `<figure class="bs-parts"><img src="${esc(BASE + src)}" alt="His part groups in a model viewer" loading="lazy">${caption ? `<figcaption>${esc(caption)}</figcaption>` : ""}</figure>`).join("");
    return out.length ? `<div class="bs-res"><b>Hits on</b> ${out.join(" · ")}${pic}</div>` : "";
  }

  // Starting SpEffects that change how he takes every hit: Apparition Defence, or always counting as airborne.
  function special(f) {
    const out = [];
    if (f.defence) out.push(`<div class="bs-res"><b>${esc(f.defence.name)}</b> ×${f.defence.rate} damage and posture damage from your hits (not from deflects, nor a deathblow's damage). A sword hit with Divine Confetti lifts it for 0.3 s.</div>`);
    if (f.airborne) out.push(`<div class="bs-res"><b>Always airborne</b>: takes what any enemy takes in the air, Projectile ×2 damage and ×8 posture damage, Shockwave ×1.5.</div>`);
    return out.join("");
  }

  function fight(f, label) {
    const steps = f.steps.length > 1
      ? `<div class="bs-steps" role="group" aria-label="Scaling step">${f.steps.map((s, i) => `<button type="button" data-i="${i}"${i ? "" : ' class="bs-on"'}>${esc(s.label)}</button>`).join("")}</div>`
      : "";
    const notes = [];
    if (f.regenSteps.length) notes.push(`Regeneration slows at low HP: ${f.regenSteps.map(([hp, x]) => `×${x} at ≤${hp}%`).join(", ")}.`);
    notes.push(f.poison >= 999 ? "Immune to poison." : `Poison resistance ${f.poison}.`);
    return `<div class="bs-fight"><div class="bs-head"><b>${esc(label)}</b>`
      + (f.area ? `<span title="The area scaling its NpcParam row uses: not always where he stands">scales as ${esc(f.area)}</span>` : "")
      + `</div><div class="bs-ctl">${steps}<label class="bs-charm"><input type="checkbox"> Charmless</label></div>`
      + `<div class="bs-tw bs-main"></div><details class="bs-more"><summary>More</summary>${special(f)}${resist(f.resist)}${parts(f.parts, f.partsImages)}<div class="bs-tw bs-sub"></div>`
      + `<p>${notes.join(" ")}</p></details></div>`;
  }

  async function render() {
    for (const el of document.querySelectorAll(".bossai-stats[data-chr]")) {
      let fights;
      try {
        const files = await Promise.all(el.dataset.chr.split(/\s+/).map(c => fetch(BASE + c + ".stats.json", {cache: "no-cache"}).then(r => r.json())));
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
      el.innerHTML = fights.map(f => fight(f, label(f))).join("");
      el.querySelectorAll(".bs-fight").forEach((box, i) => {
        const f = fights[i];
        let step = 0;
        const charm = box.querySelector(".bs-charm input");
        const redraw = () => {
          const v = f.steps[step][charm.checked ? "charmless" : "normal"];
          box.querySelector(".bs-main").innerHTML = table(MAIN, v);
          box.querySelector(".bs-sub").innerHTML = table(MORE, v);
          box.querySelectorAll(".bs-steps button").forEach(b => b.classList.toggle("bs-on", +b.dataset.i === step));
        };
        box.addEventListener("click", e => {
          const b = e.target.closest(".bs-steps button");
          if (b) { step = +b.dataset.i; redraw(); }
        });
        charm.addEventListener("change", redraw);
        redraw();
      });
    }
  }

  if (window.document$) window.document$.subscribe(render);
  else document.addEventListener("DOMContentLoaded", render);
})();
