---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🗡️ Ashina Elite

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Ashina Elites](https://aluerie.github.io/SekiroNotes/guides/minibosses/elite/), Jinsuke Saze and Ujinari Mizuo, pick their next move, read from their decompiled AI script (`140020_battle.lua`) and their animation timelines. Both are in Ashina Castle and run the same script, with two bars, 714 HP and 270 posture. The plain Ashina Fencers use other scripts.

- **Sheathed, then drawn.** He starts with his sword sheathed, in the iai stance. His only attacks from it are the iai slash (a moving draw cut into Tsubame-gaeshi) and the step-in pommel strike that leads into it. The slash leaves his sword drawn, and with his sword drawn his next pick is almost always to sheathe it again (A15, weight 3000).
- **Stepping in front of him.** While sheathed, coming within 5.2 m in front of him starts the iai slash 80% of the time (else a backstep), at most once every 4 s. Within 2.5 m to his side, he backsteps instead.
- **After the slash.** Late in the slash, with you within 2 m in front, he steps back while sheathing (70%) or sidesteps; with you on a side within 4 m, he sidesteps away. Staying within 2.5 m then makes the step-in pommel strike his next pick.
- **Deflects.** He deflects every thrust, and once he has blocked one of your hits, every hit after it in a row.
- **Counters.** Only within 2.8 m; the only attack among them is the reverse body cut (K12), plus a perilous low sweep (K14) when his sword is drawn.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1400" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1400" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1400" data-chart="choice"></div>

The act numbers (A3 to A27, K12 to K17) are the script's own function names (Act03, Kengeki12, …). The a100_ codes are his sheathed (iai) animations, the a3xxx codes his sword-drawn ones.

## 🎇 Kengeki: after a deflect

<div class="bossai" id="kengeki" data-boss="c1400" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c1400" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- His counter table weighs thirteen counters and then sets them all to 0 before a second, shorter table: only four of them can come.
- The script has its own deflect logic for the iai stance, but never calls it; the shared one runs instead.
- A few branches can't be reached: the drawn-sword picks lower in the chain, and one of the reactions late in the iai slash.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A14, A28, K1, K2, K5, K6, K8–K11, K13, K16.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, K14, a100_3010) in the heading. %%

### 🖌️ A3 Step-in pommel strike → iai slash

### 🖌️ A10 Iai slash

### 🖌️ K12 Reverse body cut

### 🈲 K14 Recovery, or a low sweep

### 🖌️ a100_3010 Iai slash
