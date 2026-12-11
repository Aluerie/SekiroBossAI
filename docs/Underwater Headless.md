---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🤿 Underwater Headless

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Underwater Headless](https://aluerie.github.io/SekiroNotes/guides/minibosses/underwater-headless/) pick their next move, read from their decompiled AI script (`134000_battle.lua`) and their animation timelines. Both, in Ashina Castle's waters and Fountainhead Palace's lake, have one bar and 1913 HP; the Ashina Castle one has 660 posture, the Fountainhead one 750. The Fountainhead one has an Illusion that dies with him.

- **Far away:** light waves (A6) and hair shots (A7). From 5 to 8 m, the grab (A4) joins them.
- **Close:** the all-around attack (A5). After it, the perilous grab (A4) is almost certain, unless it was used in the last 8 s.
- **The all-around attack can turn into a ranged move:** if you are 6 m or farther when it ends, half the time a light wave, a quarter of the time hair shots.
- **No deflects, no counters.** The script's deflect and counters are never reached.
- **The Illusion** throws its light wave every time it can.
- **The Ashina Castle one** can't see or hear you until you dive in.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c1340" data-chart="choice" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1340" data-chart="choice"></div>

The act numbers (A4 to A26) are the script's own function names (Act04, …). The a100_ codes are the underwater Headless' animations.

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by the map.

<div class="bossai" data-boss="c1340" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- His deflect and his reaction to damage are written but never called, so he never deflects, guards or backsteps when hit.
- His counters name animations he doesn't have.
- A branch waits for a signal his animations never send.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A1, A2, A3, A8, A10, A22 to A25, A27, A28, K1 to K8.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A4, a100_3020) in the heading. %%

### 🈲 A4 Grab

### 🖌️ A5 All-around attack

### 🖌️ A6 Light waves

### 🖌️ A7 Hair shots

### 🖌️ a100_3020 Light wave

### 🖌️ a100_3021 Hair shots
