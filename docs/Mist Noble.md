---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🌫️ Mist Noble

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Mist Noble](https://aluerie.github.io/SekiroNotes/guides/minibosses/mist-noble/) picks his next move, read from his decompiled AI script (`130000_battle.lua`, shared with the Palace Nobles) and his animation timelines. He has two bars, 397 HP and 150 posture.

- **Three moves.** An arm flail up close (A2), a falling stab with his flute (A4) and a long animation with no hit (A5) from range.
- **Walking into A5** starts two crawling bites. While A5 runs, his next pick is A5 again.
- **No deflects, no counters.** The script never deflects and has no Kengeki.
- **Killing him lifts the mist** of the Hidden Forest.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c1300" data-chart="choice" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1300" data-chart="choice"></div>

The act numbers (A2 to A27) are the script's own function names (Act02, …).

## ⚡ Interrupts

These cut into the action he's doing, triggered by something you do.

<div class="bossai" data-boss="c1300" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. The Palace Nobles' acts (life drain, rejuvenation, the summons) are left out: they need SpEffects the Mist Noble doesn't have.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A2, a3016) in the heading. %%

### 🖌️ A2 Arm flail

### 🖌️ A4 Falling flute stab

### 🖌️ A5 a3014 → a3015 ×3

### 🖌️ a3004 Arm flail

### 🖌️ a3016 Crawling bites
