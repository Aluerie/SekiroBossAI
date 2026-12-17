---
hide:
  - navigation
---

# 📖 How to read the charts

Every boss page has the same parts: the charts at a glance, the boss's stats, then the full charts with a card for each move. This page explains them once; words in *italics* are in the [[Glossary]].

## 🔎 At a glance

The page's main charts, packed small enough for one screen. Each move is a chip with its share of its roll: `24%` means that move comes about one time in four when that roll happens. A `*` marks a move that is only sometimes in the roll (a distance check, a second bar), so its share is the share when it is in. Click a chip to jump to its card in the full chart. Above the chart, the number of different moves in it: the full chart draws some moves in several places.

## 🌳 The full charts

- **Pink hexagons** are checks the AI script makes. Down the left edge, the checks run top to bottom and the first one that matches wins; the arrows to the right are its answers (yes, a distance, a side).
- **Orange hexagons** are the same, in the *Kengeki* chart.
- **A dashed box** is a weighted roll: the boss picks one of its cards at random, and a card with a bigger *weight* (the bar and the number by the scales icon under it) comes more often.
- **Cooldowns.** A move used recently drops to weight 1 for its cooldown: it stays in the roll, but next to weights of 100 or more it all but disappears. On a card, ⏳ marks a cooldown; <span class="c-red">🔒</span> marks a *hard* one: the move can't be picked at all until it runs out.

A page usually has three charts: **picking a normal action** (each time his last action ends), **Kengeki** (right after you deflect him), and **interrupts** (branches that cut into the action he is doing).

## 🃏 The cards

A made-up chart with every mark a card can have. Hover the marks, the animation ids and the `×2`.

<div class="bossai" data-boss="example" data-chart="example"></div>

- **The id** in the corner is the script's own name for the move: `A37` is its `Act37`, `K36` its Kengeki 36. A boss whose later bars run a second script numbers those moves `SA`/`SK`; a partner fighting beside him (the Brown ape) `BA`/`BK`; a third script `LA`/`LK`. Interrupts are named by their animation, `a3046`.
- **Animations** come next, in the order they play: `a3024 → a3082`. Hover an animation id (or tap it) for what the game files call its hits.
- **Range checks** after an animation, like `a3001 ≤3.3 m · front`: the move only goes on past that animation if it hit you, or if you are that close (and in front of him) as it ends. Otherwise the move stops there and he picks again.
- **Marks:** a red border and <span class="c-red">Perilous</span> for a *perilous attack*, with its kind (thrust, sweep, grab, or something else, like lightning); <span class="c-blue">2nd bar</span> and <span class="c-green">3rd bar</span> for moves only on that health bar; a blue card and <span class="c-orange">Kengeki</span> for a counter after a deflect; ↻ for an attack that *recoils* when deflected, which is what starts Kengeki; a teal card for movement with no attack. A page lists its own extra marks under its introduction.
- **A funnel icon** under the weight comes before a condition for the card to be in that roll at all, like "second bar".
- **Hit strips** under the animations, one line per animation that hits, with a tick every second: each bar is a hitbox while it is out, with the time it comes out under it. A <span class="c-gold">gold</span> bar *recoils* when deflected, and the R or L above it is the side he recoils to; a white bar can be deflected, but he only flinches; a <span class="c-red">red</span> bar can't be deflected. Icons above a bar: a <span class="c-red">crossed-out shield</span> when it can't be blocked, a hand for a grab, an arrow for a projectile. A red diamond is the *perilous* warning, its time in red. Hover a mark for the details.
- **▶ clip** plays a short recording of the move, where one has been cut.
- **Links:** click a card's id to link to that card; the page then opens scrolled to it.
- **×2** by the name: the move is drawn in that many places in the chart, because the script rolls it from several checks. Hover the card (or tap the ×2) to outline every copy.

## 📊 Stats

Each fight's box shows its HP, posture, poise (also divided by an R1's poise damage) and damage multipliers, from a first playthrough (NG) to NG+7. Its buttons pick the story step (time of day, Demon Bell), the checkbox Charmless; **More** folds away the rest: defences like Apparition Defence, the kinds of attack he takes more or less damage or posture damage from (hover a kind for which of your attacks it covers), the parts of his body that do (Gyoubu himself, not his horse), and posture regeneration; [[Game Mechanics]] explains those. [[Scaling]] explains where the numbers come from.
