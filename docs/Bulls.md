---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🐂 Blazing Bull and Sakura Bull

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Blazing Bull](https://aluerie.github.io/SekiroNotes/guides/minibosses/bull/) (Ashina Castle) and the Sakura Bull of the Palace (Fountainhead Palace) pick their moves, read from their decompiled AI script (`137000_battle.lua`) and their animation timelines. Both run the same script with the same animations. What differs:

| | HP / posture | Burns you | Own branches |
|---|---|---|---|
| Blazing Bull | 2232 / 600 | yes: his horns are on fire | none |
| Sakura Bull of the Palace | 3191 / 990 | no | an area he won't leave (the last chart) |

- **Damage** on the cards is the Blazing Bull's attack table. The Sakura Bull has his own, without fire.
- **Most of his attacks come from interrupts.** His normal choice mostly decides whether he runs, turns or stops. While he runs, the interrupts pick the hit whenever you come into his front cone, and the same happens as he turns.
- **He counts his rush passes.** From the 6th, he may pull up (A31), which resets the count, or toss you with a swerve.
- **Firecrackers stop him.** After 4.23 s he hits back, or with low stamina he flies into a rage (A4).

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Blue card, <span class="c-orange">Kengeki</span>: counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1370" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1370" data-chart="kengeki" data-tldr></div>

## 🤩 Staggers: short, long, final

His stagger animation is not picked by the AI script but by a map event (11115204 for the Blazing Bull, 12505550 for the Sakura Bull), and it changes with his HP:

| He has | Staggers play | Length | Can't be staggered again for |
|---|---|---|---|
| SpEffect 5306, from the start | short (a8000) | recovers from 1.33 s | 1.67 s |
| 5305, "medium only" | long (a8010) | recovers from 2.17 s | 2.17 s |
| 5304, "large only" | final (a8020) | recovers from 2.63 s | 4.27 s |

- Every stagger (and the firecracker reaction, a20110) sends event message 70 at its first frame. The event waits for that message **and** HP at 80% or less to swap 5306 for 5305, then for the message and 50% or less to swap 5305 for 5304.
- The stagger that sends the message has already started with the old animation. So the first stagger below 80% is still short and the ones after it are long; the first below 50% is long and the ones after it are final.
- The final stagger sends SpEffect 5027 at 2.47 s, and his AI answers it with the raging rush (A4): the berserk run after a final stagger.
- A firecracker counts too: its reaction sends the same message, so scaring him below a threshold moves him on to the next stagger type, just like a stagger would.

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom. "Side" and "behind" are 120° cones.

<div class="bossai" data-boss="c1370" data-chart="choice"></div>

## ➕ Added to every roll

<div class="bossai" data-boss="c1370" data-chart="extras"></div>

## ⚡ Interrupts: his hits on the run

<div class="bossai" data-boss="c1370" data-chart="interrupts"></div>

## 🎇 Kengeki: after a deflect

<span id="kengeki"></span>Only his rush (a3000) recoils when deflected.

<div class="bossai" data-boss="c1370" data-chart="kengeki"></div>

## 🌸 Sakura Bull: staying in his area

His NpcParam row carries SpEffect 3138040, which turns on a branch for two map areas: his own (2502571) and an outer one (2502570). It overrides the roll above. While he stands outside his area, his interrupts are off as well.

<div class="bossai" data-boss="c1370" data-chart="sakura"></div>

Weights and cooldowns are the script's raw numbers. The script never plays his "flame rage" (a3020, Act03).

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A7, K3, a3000) in the heading. %%

### 🖌️ A1 Charge

### 🖌️ A2 Wheel round to you

### 🖌️ A4 Raging rush

### 🖌️ A5 Rodeo swing

### 🖌️ A6 Head toss

### 🖌️ A7 Head swings

### 🖌️ A8 Head-shaking start

### 🖌️ A31 Pulls up

### 🖌️ A32 Roams

### 🎇 K1 Swerving tackle

### 🎇 K2 Swerving tackle

### 🖌️ a3000 Rush

### 🖌️ a3033 Drift toss

### 🖌️ a3017 Swerving tackle

### 🖌️ a3012 Head toss

### 🖌️ a3013 Head-shaking start

### 🖌️ a3010 Rodeo swing
