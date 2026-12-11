---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🔮 Shichimen Warrior

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Shichimen Warriors](https://aluerie.github.io/SekiroNotes/guides/minibosses/shichikek/) pick their next move, read from their decompiled AI script (`108000_battle.lua`) and their animation timelines. All three (Abandoned Dungeon, the Guardian Ape's burrow, Fountainhead Palace) run the same script with the same stats: two bars, 1596 HP and 420 posture.

- **He opens with the mass summon** (A10), and repeats it from 15 m once 30 s have passed: then it is twice as likely as everything else together.
- **First bar, with room behind him:** mostly paired shots: homing (A34, A43), rapid fire (A33, A42), big balls (A36). Up close, the two melee swings (A7, A8) too.
- **First bar, with his back to a wall:** the torrent (A20) and the doubled shots (A37, A38, A39).
- **Second bar:** the same, plus the paired shots A42 and A43 from 15 m.
- **On his second bar he teleports.** After some of his reactions he vanishes, reappears at a point chosen by where you stand, and casts the torrent.
- **The Abandoned Dungeon one** only casts the torrent after a teleport.
- **No deflects in practice.** His only deflect waits for a signal nothing sends.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c1080" data-chart="choice" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1080" data-chart="choice"></div>

The act numbers (A7 to A43) are the script's own function names (Act07, …).

## ⚡ Interrupts

These cut into the action he's doing, triggered by something you do.

<div class="bossai" data-boss="c1080" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- The torrent's cooldown is set on the sweep (A8's a3031), not on the torrent itself.
- Nothing sets 5025 or 5026, so the back-off (A25), the melee shortcut and his only deflect never come from them.
- Each kind of shot shares one 8 s cooldown across all its acts: after any rapid fire, every rapid-fire act waits; the same for homing shots and big balls.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A1 to A6, A11 to A16, A23, A27, A28, A31, A40, A41, A46, A47, A48.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, A20) in the heading. %%

### 🖌️ A7 Overhead swing

### 🖌️ A8 Sweep → sweep

### 🖌️ A10 Mass summon

### 🖌️ A20 Torrent

### 🖌️ A22 Sidestep shot

### 🖌️ A32 Rapid fire → homing → big ball

### 🖌️ A33 Rapid fire ×2

### 🖌️ A34 Homing ×2

### 🖌️ A36 Big ball ×2

### 🖌️ A37 Rapid fire ×2

### 🖌️ A38 Homing ×2

### 🖌️ A39 Big ball ×2

### 🖌️ A42 Rapid fire → rapid fire

### 🖌️ A43 Homing → homing
