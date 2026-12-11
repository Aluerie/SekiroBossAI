---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🎯 Enshin of Misen

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Enshin of Misen](https://aluerie.github.io/SekiroNotes/guides/minibosses/enshin/) picks his next move, read from his decompiled AI script (`105000_battle.lua`) and his animation timelines. Every Shinobi Hunter runs the same script; Enshin has two bars, 1276 HP and 360 posture.

- **Mostly perilous thrusts.** The four thrusts, the charged thrust, the turning thrusts and the flash-step thrust are all perilous thrusts.
- **Range decides.** From 10 m and farther, the flash-step thrust (A7) has weight 800, but a 40 s cooldown. From 2 to 10 m, the charged thrust (A4) and the butt strikes (A3) join. Within 2 m, only the feint sweep, the butt strikes and the charged thrust, which starts with a leap back.
- **Behind him.** Within 3 m right behind him he turns and thrusts (A5); and once every 5 s, stepping within 4 m behind him during an action does the same.
- **Jumping.** He has no anti-air thrust: when you jump close in front, he leaps back; to his side, he sidesteps. Other Shinobi Hunters thrust upward instead.
- **After a Mikiri.** If his posture has 30% or less left, the reaction ends in a knock-away and a flash-step thrust.
- **His fight shows the tutorial** for countering thrust attacks.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1050" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1050" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1050" data-chart="choice"></div>

The act numbers (A1 to A27, K1 to K5) are the script's own function names (Act01, Kengeki01, …).

## 🎇 Kengeki: after a deflect

<div class="bossai" id="kengeki" data-boss="c1050" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c1050" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- The jump reactions are written for an anti-air thrust (a3003) that only Hunters with SpEffect 5020 have; Enshin's row doesn't, so close jumps in front of him get nothing, or a leap back.
- SpEffect 107710 (named "Divine Abduction - AI Sound") would make him turn and thrust; nothing in his files sends it.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A10, A22, A24, A25, A26, A28, K4.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, K2, a3090) in the heading. %%

### 🈲 A1 Four thrusts

### 🖌️ A2 Feint sweep

### 🈲 A3 Butt strikes → turning thrust

### 🈲 A4 Charged thrust

### 🈲 A5 Turning thrust

### 🈲 A6 Butt sweep → low sweep

### 🈲 A7 Flash-step thrust

### 🈲 K1 Four thrusts

### 🈲 K2 Butt strikes → turning thrust

### 🈲 K3 Butt jab → turning thrust

### 🈲 K5 Low sweep

### 🈲 a3003 Anti-air thrust

### 🈲 a3012 Turning thrust

### 🈲 a3024 Turning thrust

### 🈲 a3090 Blow-away → flash-step thrust
