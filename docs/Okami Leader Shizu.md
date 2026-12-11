---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🌸 Okami Leader Shizu

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Okami Leader Shizu](https://aluerie.github.io/SekiroNotes/guides/minibosses/shizu/) picks her next move, read from her decompiled AI script (`131030_battle.lua`, shared with the Okami who kick balls) and her animation timelines. She is in Fountainhead Palace, with one bar, 791 HP and 150 posture.

- **Far, lightning.** From 7 m, the perilous lightning ball (A1), the header and spin kick (A6) and strafing (A23) share the roll evenly.
- **Mid range, volleys.** From 4.5 to 7 m, mostly the two volleys (A5), then the leaps into volleys (A10).
- **Close, kick-ups.** Within 4.5 m, the kick-ups into leaps (A7) or the leaps into volleys (A10).
- **Leaps need room.** Without 3 m of room back-left and back-right she doesn't leap at all.
- **No deflects, no counters.** The script never deflects and has no Kengeki. Hitting her, with room behind her, can make her leap away.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c1310" data-chart="choice" data-tldr></div>

## 🌳 Picking a normal action

Checked every time her previous action ends, top to bottom.

<div class="bossai" data-boss="c1310" data-chart="choice"></div>

The act numbers (A1 to A26) are the script's own function names (Act01, …). The a300_ codes are the ball-kicking Okami's animations.

## ⚡ Interrupts

These cut into the action she's doing, triggered by something you do.

<div class="bossai" data-boss="c1310" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- From 40 m, with you in or under the water, her pick is the lightning ball made for the map (A11), at weight 100000000000. The map also makes her target you while you are in the water.
- When she gets hit with no room to leap, her damage reaction stops before doing anything.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A2, A3, A4, A8, A22, A24, A25, A27, A28.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A1, a300_3045) in the heading. %%

### 🈲 A1 Lightning overhead kick

### 🖌️ A5 Volley → volley

### 🖌️ A6 Header → heel → spin kick

### 🖌️ A7 Kick-ups → leaps

### 🖌️ A10 Leaps → volleys

### 🈲 A11 Lightning overhead kick, map version

### 🖌️ a300_3044 Two leaps

### 🖌️ a300_3045 Leap → volleys
