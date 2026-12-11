---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🐉 Divine Dragon

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Divine Dragon](https://aluerie.github.io/SekiroNotes/guides/memories/divine-dragon/) picks his next move, read from his decompiled AI script (`520000_battle.lua`) and his animation timelines. Most of this fight is map events (lightning, the trees, the deathblows); his script only picks his attacks.

- **He never moves.** Every pick is an attack in place, chosen mostly by how high you are above him (on the trees or in the air), not by distance.
- **The gale.** In the main phase the gale (A5), which blows you back, has weight 10000 in every roll, so it comes whenever its 40 s cooldown is over.
- **Two phases.** The main phase lasts until his HP reaches 30%. Then a map event forces a long storm animation, in which the trees around him wither, and he switches to a second roll: the gale or the crush close in, sword-wave combos from afar, and every 30 s the double strike into four strikes (A47), which ends holding the storm; his next pick is then the storm into a rising wind (A18).
- **His script's first phase never runs.** It has a roll of its own, but the map event gives him the main-phase state as soon as his fight starts.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c5200" data-chart="choice" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom. Heights are how far you are above him.

<div class="bossai" data-boss="c5200" data-chart="choice"></div>

The act numbers (A3 to A47) are the script's own function names (Act03 to Act47), and the a30xx codes are his animation IDs.

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by what you do.

<div class="bossai" data-boss="c5200" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A1, A2 and A4 (only the unused first phase weights them), and A7, A15–A17, A20–A24, A31–A34, A42, A45, A46.

## 🗺️ Map events: outside the AI script

- **Start.** His fight starts after a cutscene, when the health bar before it (the Old Dragons of the Tree's) runs out.
- **Lightning.** The events, not his script, strike you with lightning every 5–10 s, punish you for touching the lightning warnings, and fire the wide attack at the end of his rising wind unless you are in a Storm Jump.
- **Lightning Reversal.** Before 30% HP, a Lightning Reversal into his hand, body or head makes him recoil. After the storm at 30%, one into his head makes him collapse, and the final deathblow follows.
- **The tree branches.** While he holds the storm in the second phase, the Old Dragons' Tree Branches are moved next to him and attack.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, K10, a3021) in the heading. %%

### 🖌️ A3 Slam → low sweeps ×2

### 🖌️ A5 Gale

### 🖌️ A6 Crush → shove

### 🖌️ A8 Figure-eight slashes

### 🈲 A9 Low sweep → low sweeps

### 🖌️ A11 Rising diagonal slash

### 🖌️ A12 Diagonal slash

### 🖌️ A13 Low sweep → low sweeps

### 🖌️ A14 Rushing bites

### 🖌️ A18 Storm → rising wind

### 🖌️ A26 Wait

### 🖌️ A35 Low sweeps → slam

### 🖌️ A40 Slam ×4

### 🈲 A41 Low sweep → low sweeps

### 🖌️ A43 Diagonal slash

### 🖌️ A44 Rising diagonal slash

### 🈲 A47 Double strike → four strikes → storm

### 🖌️ a3017 Right sweep → neck attack

### 🖌️ a3018 Left sweep → neck attack

### 🖌️ a3032 Neck attack

### 🖌️ a3039 Rising wind
