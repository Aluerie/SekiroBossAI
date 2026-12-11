---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🪖 Generals

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the Ashina [Generals](https://aluerie.github.io/SekiroNotes/guides/minibosses/generals/) and Shigenori Yamauchi pick their next move, read from their decompiled AI scripts (`102000_battle.lua`, `102010_battle.lua`) and their animation timelines. All of them have two bars.

| Who | Where | HP | Posture | Script |
|---|---|---|---|---|
| Naomori Kawarada | Ashina Outskirts | 1273 | 480 | the generals' |
| Tenzen Yamauchi | Ashina Outskirts | 1273 | 600 | the generals' |
| Kuranosuke Matsumoto | Ashina Castle | 1273 | 600, regenerates twice as fast | the generals' |
| Shigenori Yamauchi | Ashina Reservoir | 1113 | 180 | his own |

- **Naomori is the plain one.** Tenzen and Kuranosuke carry an extra SpEffect (200051) that unlocks three counters (K2, K7, K11) and the jumping slash on the second bar. Naomori instead opens with the low sweep (A3), and never picks the advancing thrust (A7) or the deadly stance (A9).
- **The deadly stance (A9).** Tenzen and Kuranosuke hold a stance from about 10 m, then strike as soon as you come within 5.2 m in front of them. After it, 15 s before the next stance. It carries weight 800 at 5 m and farther, so from range it is their most likely pick.
- **Half posture changes the rolls.** Once his posture is half broken, the far roll is down to the jumping slash, the advancing thrust and a leap back into a3020, which has no hit.
- **Kuranosuke answers items.** When you use an item, at most every 10 s: the neck grab within 5.1 m, the advancing thrust within 6 m.
- **Shigenori is simpler.** Only four attacks. After each one, his next pick is a strafe, a backstep or a back-off (the combo stays in at weight 1). He counters only after he deflects or blocks you, and backsteps from damage at most every 6 s.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action: the generals**

<div class="bossai" data-boss="c1020" data-chart="choice" data-tldr></div>

**Kengeki: the generals after a deflect**

<div class="bossai" data-boss="c1020" data-chart="kengeki" data-tldr></div>

**Picking a normal action: Shigenori Yamauchi**

<div class="bossai" data-boss="c1020" data-chart="choiceL" data-tldr></div>

**Kengeki: Shigenori Yamauchi**

<div class="bossai" data-boss="c1020" data-chart="kengekiL" data-tldr></div>

## 🌳 Picking a normal action: the generals

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1020" data-chart="choice"></div>

The act numbers (A1 to A31, K1 to K18) are the script's own function names (Act01, Kengeki01, …).

## 🎇 Kengeki: the generals after a deflect

<div class="bossai" id="kengeki" data-boss="c1020" data-chart="kengeki"></div>

## ⚡ Interrupts: the generals

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c1020" data-chart="interrupts"></div>

## 🌳 Picking a normal action: Shigenori Yamauchi

His script's acts are drawn with an L in front (LA1, LK5) to keep them apart from the generals'.

<div class="bossai" data-boss="c1020" data-chart="choiceL"></div>

## 🎇 Kengeki: Shigenori Yamauchi

<div class="bossai" id="kengeki-shigenori" data-boss="c1020" data-chart="kengekiL"></div>

## ⚡ Interrupts: Shigenori Yamauchi

<div class="bossai" data-boss="c1020" data-chart="interruptsL"></div>

## 🔍 Quirks in the scripts

- The low sweep (A3) is meant to go on into two more low cuts (a3005), but the check is written as `not thinkParam == ...`, which is always false, so they never play.
- a3020 (A16) sends event message 10, which no map event reads. After it, Naomori doesn't counter your deflects for 10 s while his posture is half broken.
- Shigenori's map events swap his think row and warp him to a new spot; both rows run the same script.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A10, A11, A26, A28, K13 to K15 for the generals; LA5 for Shigenori.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, LK5, a3015) in the heading. %%

### 🖌️ A1 Three-hit combo

### 🖌️ A2 Jumping slash

### 🈲 A3 Low sweep

### 🖌️ A4 High sweep → low sweep

### 🖌️ A5 Dodge → helmet splitter

### 🖌️ A6 Sword-lock shove → body slash or kick

### 🈲 A7 Advancing thrust

### 🈲 A8 Neck grab

### 🖌️ A9 Deadly stance

### 🖌️ A16 Leap back → a3020 (no hit)

### 🖌️ K1 Quick cut

### 🖌️ K2 Three fast cuts

### 🖌️ K3 Quick cut

### 🖌️ K4 Ramming slash

### 🖌️ K5 Diagonal slash

### 🖌️ K6 Rising slash

### 🈲 K7 Figure-eight → thrust

### 🖌️ K8 Strong vertical cut

### 🖌️ K9 Rising slash

### 🖌️ K10 Diagonal slash

### 🖌️ K11 Strong kick

### 🈲 K12 Strong low sweep

### 🖌️ K16 Strong vertical cut

### 🖌️ K18 Jumping slash

### 🖌️ a3007 Dodge → helmet splitter

### 🈲 a3010 Advancing thrust

### 🈲 a3012 Neck grab

### 🖌️ a3015 Strike from the stance

### 🖌️ a3088 Strong vertical cut

### 🖌️ LA1 Three-hit combo

### 🖌️ LA2 Jumping slash

### 🖌️ LA3 High sweep → low sweep

### 🖌️ LA4 Dodge → helmet splitter

### 🖌️ LK5 Diagonal slash

### 🖌️ LK8 Strong body slash

### 🖌️ LK9 Rising slash

### 🖌️ LK16 Strong vertical cut

### 🖌️ LK17 Strong vertical cut
