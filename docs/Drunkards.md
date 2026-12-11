---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🍺 Drunkards

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [drunkards](https://aluerie.github.io/SekiroNotes/guides/minibosses/drunktard/) pick their next move, read from their decompiled AI script (`107000_battle.lua`) and their animation timelines. All four run the same script, with two bars each.

| Who | Where | HP | Posture | Breath |
|---|---|---|---|---|
| Juzou the Drunkard | Hirata Estate (both visits) | 1917 | 750 | poison |
| Shigekichi of the Red Guard | Ashina Outskirts | 2237 | 840 | fire |
| Tokujiro the Glutton | Mibu Village | 1917 | 750 | poison |

- **Mouth empty, mouth full.** He starts with an empty mouth. A drink (A8) fills it; spitting a mist (A9, A20, K4) or spitting on his sword (A10) empties it again. With an empty mouth he can't spit or coat his sword; with a full one he can't drink.
- **From range he drinks.** From 7 m and farther, the drink has weight 2000 against 300 for his attacks. With a full mouth, the sword coating (2000) and the double spit (800) take over. Once his HP or his posture is at 25% or less, he stops drinking, spitting and coating.
- **The coated sword.** For 15 s his attacks carry poison or fire, and the slashes, the downswings and the low sweep (A1, A3, A12, A13) have triple weight.
- **Palm thrusts lead somewhere.** When a palm thrust reaches you, he follows up: a drink (empty mouth, you not guarding), a spit (full mouth), or else a two-handed downswing.
- **Staggering him.** His longer hit reactions end in a recovery (a3103) that counts as a deflect; with a full mouth his counter is then always the spit into a perilous low sweep (K4).

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1070" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1070" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1070" data-chart="choice"></div>

The act numbers (A1 to A31, K1 to K6) are the script's own function names (Act01, Kengeki01, …).

## 🎇 Kengeki: after a deflect

<div class="bossai" id="kengeki" data-boss="c1070" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c1070" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- He has no reaction to projectiles, and none to rushing attacks; unblockable attacks get his normal deflect-or-block.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A25, A26, A28, A41.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, K4, a3018) in the heading. %%

### 🖌️ A1 Diagonal slash → second slash

### 🖌️ A2 Palm thrusts

### 🖌️ A3 One-handed sweep → reverse sweep

### 🖌️ A4 Shoulder charge

### 🖌️ A5 Feint slap → rising cut

### 🖌️ A6 Stomp

### 🖌️ A7 Charging headbutt

### 🖌️ A8 Takes a drink

### 🖌️ A9 Spits mist twice

### 🖌️ A10 Coats his sword

### 🈲 A11 Stomp grab

### 🖌️ A12 Charged downswing → second downswing

### 🈲 A13 Low sweep

### 🖌️ A20 Spits mist twice, from where he stands

### 🖌️ A30 Run in → diagonal slash

### 🖌️ A31 Run in → palm thrusts

### 🖌️ K1 Slap → rising cut

### 🖌️ K2 One-handed sweep → reverse sweep

### 🖌️ K3 Palm thrust → palm thrust

### 🈲 K4 Spit → low sweep

### 🖌️ K5 Reverse diagonal slash

### 🖌️ K6 Diagonal slash

### 🖌️ a3003 Two-handed downswing

### 🖌️ a3018 Takes a drink

### 🖌️ a3022 Spits mist
