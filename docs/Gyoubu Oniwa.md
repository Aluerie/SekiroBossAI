---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🏇 Gyoubu Oniwa

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Gyoubu Oniwa](https://aluerie.github.io/SekiroNotes/guides/memories/gyoubu-oniwa/) picks his next move, read from his decompiled AI script (`508000_battle.lua`) and his animation timelines. Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: second health bar only.
- Blue card, <span class="c-orange">Kengeki</span>: his counters after you deflect him.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c5080" data-chart="choice" data-tldr></div>

**Kengeki: after you perfectly deflect him**

<div class="bossai" data-boss="c5080" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c5080" data-chart="choice"></div>

The act numbers (A1 to A46) are the script's own function names (Act01 to Act46), and the a30xx codes are his animation IDs. "Galloping" is a state flag that his running animations set.

## 🎇 Kengeki: after you perfectly deflect him

This check runs before the normal choice. It only fires if the attack you deflected makes him recoil (marked ↻): both hits of the two-sweep attacks (a3000, a3008), the downward slash (a3001), the run-through sweep (a3024), every hit of Swinging Assault, the first hit of a3039, the finisher of combo 1 (a3084) and the last hit of a3089. His other attacks only make him flinch, and he carries on.

<div class="bossai" id="kengeki" data-boss="c5080" data-chart="kengeki"></div>

## ⚡ Interrupts: mid-action branches

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c5080" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. "Second bar" assumes the script's deathblow counter counts the deathblows he has left, which is how other bosses' scripts use it. Defined but unreachable acts and cut attacks are left out.

## 🗺️ Map events: outside the AI script

The arena's event script handles something the AI can't see:

- **Stuck on a tree.** When he is in one of two spots of the arena while you are elsewhere and more than 4 m away, the event marks him as stuck on a tree, and his AI answers with A22, galloping free to a fixed point. The mark clears once you come within 3 m or he reaches that point.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A37, K36, a3046) in the heading. %%

### 🖌️ A1 Two sweeps

### 🖌️ A2 Knock-away

### 🖌️ A3 Run-through sweep → combo 1

### 🖌️ A4 Left backhand swing

### 🖌️ A8 Hind-leg kick

### 🖌️ A9 Two sweeps, slow wind-up

### 🈲 A10 Perilous thrust

### 🖌️ A11 Spear sweep + spin

### 🖌️ A12 Swinging Assault

### 🖌️ A13 Two-hit combo

### 🖌️ A16 Downward slash

### 🖌️ A22 Gallop free

### 🖌️ A25 Charging passes

### 🖌️ A28 Circle

### 🖌️ A30 Gallop, circle, drift-turn

### 🖌️ A31 Gallop and drift-turn

### 🖌️ A32 Stop galloping

### 🖌️ A33 Ride right, drift-turn

### 🖌️ A34 Intro

### 🖌️ A35 Brush attack → stab

### 🖌️ A37 Combo 1

### 🖌️ A42 Thrust → slam → rising slash

### 🖌️ A46 Jumping combo → sweep

### 🎇 K3 Knock-away

### 🎇 K36 Jump slash → full chain

### 🎇 K35 Thrust → slam → rising slash

### 🎇 K10 Right-turn sweeping charge

### 🎇 K30 Gallop away

### 🖌️ a3005 Gallop in, short-rush sweep

### 🖌️ a3024 Run-through sweep

### 🖌️ a3097 Big travelling attack

### 🈲 a3019 Extended grab → drift

### 🖌️ a3046 Spear spin

### 🈲 a3018 Grab

### 🖌️ a20000 Wire stagger

### 🖌️ a20001 Stopped by the wire

### 🖌️ a3090 Slam

