---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🐛 Long-arm Centipede

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Long-arm Centipedes](https://aluerie.github.io/SekiroNotes/guides/minibosses/centipede/), Sen'un (Senpou Temple) and Giraffe (Sunken Valley), pick their next move, read from their decompiled AI script (`104000_battle.lua`) and their animation timelines. Both run the same script with the same stats: two bars, 1274 HP and 360 posture.

- **One roll at every distance.** Two flurries and a strafe: the flurry with a perilous low cross (A8, first bar only), the plain flurry (A11) and circling you (A23, then not again for 20 s). How far you are doesn't change the weights.
- **On his second bar** the low-cross flurry is gone: only the plain flurry and the strafe are left.
- **Counters.** After a strong deflect of him, always the perilous low cross (K3). Nothing after anything else.
- **Fire bombs** only come when he has no path to you, or when you stand in one area of Senpou Temple.
- **Sen'un heals** fully whenever his part of the map unloads while he is alive.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1040" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1040" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1040" data-chart="choice"></div>

The act numbers (A8 to A46, K3) are the script's own function names (Act08, Kengeki03, …).

## 🎇 Kengeki: after a deflect

<div class="bossai" id="kengeki" data-boss="c1040" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c1040" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- His damage reaction calls a function the script never defines, so it does nothing.
- A perilous low cross from range (A9, a3025) is written but never weighted.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A9, A10, A26, A28, A30, A41.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A8, K3) in the heading. %%

### 🈲 A8 Flurry → low cross → flurry

### 🖌️ A11 Flurry

### 🖌️ A45 Fire bombs

### 🖌️ A46 Fire bombs, twice

### 🈲 K3 Low cross
