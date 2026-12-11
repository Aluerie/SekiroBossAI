---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 💧 O'Rin of the Water

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [O'Rin of the Water](https://aluerie.github.io/SekiroNotes/guides/minibosses/orin-of-the-water/) picks her next move, read from her decompiled AI script (`700000_battle.lua`) and her animation timelines.

- **She vanishes a lot.** Her dash (A2), her hops (A9, A10) and her drop from a ledge (A29) turn her transparent. When she reappears close to you, two quick cuts follow (a3006).
- **Her Kengeki count never resets** until she uses one of her vanishing combos. Every deflect exchange, either way, adds 1. From the third on, each deflect can trigger the vanishing combo (K44 on her last bar, K45 before), which ends in a perilous low sweep.
- **Jump slash follow-up.** After her jump slash (A7, A10, sometimes A9) she follows up: the perilous low sweep up close, a step-in upswing from further.
- **She deflects every thrust,** and grabs (a3021) 60% of the time when she breaks your guard.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Blue card, <span class="c-orange">Kengeki</span>: counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c7000" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c7000" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time her previous action ends, top to bottom. A9 needs 5 m of room to one side and waits 8 s after A2 or A29; A2 needs 5 m of room ahead.

<div class="bossai" data-boss="c7000" data-chart="choice"></div>

## 🎇 Kengeki: after a deflect

<span id="kengeki"></span>This runs before the normal choice.

<div class="bossai" data-boss="c7000" data-chart="kengeki"></div>

## ⚡ Interrupts

<div class="bossai" data-boss="c7000" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: her script has thirteen, including a seven-part combo (Act31) and four more Kengeki combos.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A7, K3, a3000) in the heading. %%

### 🖌️ A1 Dance combo

### 🖌️ A2 Vanishing dash

### 🖌️ A4 Moving cuts

### 🖌️ A7 Jump slash

### 🖌️ A9 Hop aside → step-in upswing

### 🖌️ A10 Hop aside → jump slash

### 🖌️ A29 Drops down to you

### 🎇 K6 Wraparound slash, right

### 🎇 K7 Wraparound slash, left

### 🎇 K44 Vanishing combo

### 🎇 K45 Vanishing combo

### 🖌️ a3006 Two quick cuts

### 🈲 a3023 Low sweep

### 🖌️ a3017 Step-in upswing

### 🖌️ a3009 Jump slash

### 🈲 a3021 Grab

### 🖌️ a3103 Deflects you
