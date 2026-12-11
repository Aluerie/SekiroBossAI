---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🐍 Snake Eyes

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Snake Eyes](https://aluerie.github.io/SekiroNotes/guides/minibosses/snake-eyes/) Shirafuji and Shirahagi pick their next move, read from their decompiled AI script (`119010_battle.lua`, the Sunken Valley snipers') and their animation timelines. Both are in Sunken Valley, with two bars and 1597 HP; Shirafuji has 480 posture, Shirahagi 420.

- **Far away, he shoots.** From 7 m and farther, the aimed shot (A1) is his most likely pick, with the bayonet combo (A10) and, within 15 m, the anchor hook (A11).
- **Close, he hooks.** Within 7 m the anchor hook has weight 600 against 130 for each bayonet combo, but a 35 s cooldown: after it, the three bayonet combos share the roll.
- **Stepping in while he aims** makes him break off: a backstep shot with room behind him, a kick without.
- **No path to you**, he only fires aimed shots, as long as he can see you.
- **Counters** come only within 3 m: after he deflects you, most likely the kick into a shot (K5).

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1190" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1190" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1190" data-chart="choice"></div>

The act numbers (A1 to A31, K1 to K9) are the script's own function names (Act01, Kengeki01, …). The a100_ codes are the snipers' animations.

## 🎇 Kengeki: after a deflect

<div class="bossai" id="kengeki" data-boss="c1190" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c1190" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- His counters don't check whether his posture is broken.
- The backstep shot counter (K9) has its cooldown set on another animation, so it has none.
- The strafe calls a misspelled function (`TmiingSetTimer`) right after it starts.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A3, A4, A5, A25, A26, A28, A29, A30, A40, K6, K7, K8.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A1, K5, a100_3081) in the heading. %%

### 🖌️ A1 Aimed shot

### 🖌️ A2 Quick shot

### 🖌️ A10 Bayonet combo

### 🈲 A11 Anchor hook

### 🖌️ A12 Swing up → low shot

### 🖌️ A13 Swing → kick → shot

### 🖌️ A31 Aimed shot

### 🈲 K1 Anchor hook

### 🖌️ K2 Diagonal cut

### 🖌️ K3 Sweep

### 🖌️ K4 Diagonal cut

### 🖌️ K5 Kick → shot

### 🖌️ K9 Backstep shot

### 🈲 a100_3013 Anchor hook

### 🖌️ a100_3017 Swing

### 🖌️ a100_3070 Kick

### 🖌️ a100_3081 Backstep shot
