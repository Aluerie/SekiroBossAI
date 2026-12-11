---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🍡 Seven Spears

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Seven Spears](https://aluerie.github.io/SekiroNotes/guides/minibosses/seven-spears/) pick their next move, read from their decompiled AI script (`102020_battle.lua`) and their animation timelines. Shume Masaji Oniwa and Shikibu Toshikatsu Yamauchi, both in the Ashina Reservoir map, run the same script with the same stats: 1598 HP and 600 posture over two bars, regenerating posture twice as fast as most. They use the generals' model with its spear animations (the a100_ group).

- **Range picks.** From 7 m and farther, the most likely picks are the dashing thrust (SA5) and the three thrusts (SA10). From 3 to 7 m, the overhead swing (SA6), the slam (SA7) and, between 5 and 7 m, the deadly stance (SA8). Up close, the shove combo (SA3) and the rising thrust (SA11) join.
- **The overhead swing (SA6)** can't come again for 12 s after itself or one of the counters that share its swing (SK5, SK9, SK10).
- **The deadly stance (SA8).** From 1.50 s into the stance, he strikes as soon as you are within 7 m.
- **You posture-broken.** He picks the dashing thrust (SA5) or the leaping strike (SA9).
- **Items.** When you use one within 8.5 m, at most every 5 s, he answers with the leaping strike.
- **His reaction to a Mikiri** (a13800): 1.20 s in, half the time a rising strike or a slam.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1020" data-chart="choiceS" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1020" data-chart="kengekiS" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1020" data-chart="choiceS"></div>

The act numbers (SA1 to SA27, SK1 to SK11) are the script's own function names (Act01, Kengeki01, …) with an S in front, since this chart shares its file with the generals'.

## 🎇 Kengeki: after a deflect

<div class="bossai" id="kengeki-spears" data-boss="c1020" data-chart="kengekiS"></div>

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c1020" data-chart="interruptsS"></div>

## 🔍 Quirks in the script

- His damage reaction calls `self.Damaged`, which the script never defines, so it does nothing.
- A branch for a dashing thrust at 6 to 8 m (signal 5026) never fires: no animation sends that signal.
- No turn act is ever weighted: he doesn't turn to you on his own when you are behind him.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: SA20 to SA26, SA28, SA31, SA40 to SA43, SK4, SK7, SK24, SK30.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (SA3, a100_3014) in the heading. %%

### 🈲 SA1 Thrust → sweep → slam

### 🈲 SA2 Low sweep → swing → dash thrust

### 🖌️ SA3 Shove → three-hit combo

### 🖌️ SA4 Two sweeps

### 🈲 SA5 Dash thrust

### 🈲 SA6 Overhead swing → dash thrust

### 🖌️ SA7 Slam → rising strike

### 🖌️ SA8 Deadly stance

### 🖌️ SA9 Leaping strike

### 🈲 SA10 Three thrusts

### 🈲 SA11 Rising thrust

### 🖌️ SK1 Sweep

### 🈲 SK2 Reverse sweep → thrust

### 🈲 SK3 Low sweep

### 🈲 SK5 Overhead swing → dash thrust

### 🈲 SK6 Three thrusts

### 🈲 SK8 Rising thrust

### 🖌️ SK9 Overhead swing → sweep

### 🖌️ SK10 Overhead swing → sweep

### 🈲 SK11 Low sweep

### 🖌️ a100_3014 Strike from the stance

### 🖌️ a100_3016 Leaping strike

### 🖌️ a100_3080 Rising strike

### 🖌️ a100_3082 Recovery with no hit

### 🖌️ a100_3083 Slam
