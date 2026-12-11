---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 👹 Chained Ogre

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Chained Ogre](https://aluerie.github.io/SekiroNotes/guides/minibosses/chained-ogre/) picks his next move, read from his decompiled AI script (`502000_battle.lua`) and his animation timelines. The Ashina Outskirts ogre and the Ashina Castle ogre run the same script with the same stats: 2560 HP and 750 posture.

- **Chained, then unchained.** He starts chained, with kicks only: low kicks, a front kick, a dashing toe kick and dropkicks. Breaking his chains swaps in a second set of animations: the same kicks, plus grabs, tackles, a slam and an elbow drop.
- **What breaks the chains.** He picks the chain break (A10) once his HP is at 70% or less, or after his fire reaction. Breaking his posture while he is chained also unchains him, with no chain break.
- **The first grab.** At the Outskirts, his first pick once unchained is a dashing grab: the long one (A8) from 5 m, else the short one (A9). The Castle ogre doesn't have this.
- **Grab after grab.** In the recovery of a grab or the slam, he follows up when you are in front of him: a slam, an elbow drop or a tackle at 1.3 m, a grab or a tackle within 4.8 m, a dropkick or a long tackle within 8.8 m. Only the close follow-up has a 10 s cooldown, so the farther ones can chain grab into grab.
- **No counters.** He never deflects or blocks, and deflecting his attacks doesn't start counters.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack (all his grabs and tackles).
- <span class="c-blue">Unchained</span>: only once his chains are off. A card picked in both states shows its chained animation; the unchained rolls show the a100_ version.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c5020" data-chart="choice" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c5020" data-chart="choice"></div>

The act numbers (A1 to A47) are the script's own function names (Act01 to Act47). The a3xxx codes are his chained animations and the a100_3xxx codes his unchained ones.

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c5020" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- When you are above or below him and he can't reach you, he may pick the slam (A7) or the elbow drop (A11) while still chained. Those animations don't exist chained.
- A transition animation after the chains break (A20) and a 30 s lock on his grabs are only for a version of him that isn't placed in the game.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A20, A26, A28, A30, A31, A41.

## 🗺️ Map events: outside the AI script

- **Ashina Outskirts.** He thrashes in his chains once you come within 35 m.
- **Ashina Castle.** He sleeps, deaf and blind, until you walk up to him, hit him, or hit him with a shard, oil, ash, poison or a firecracker.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, a100_3016) in the heading. %%

### 🖌️ A1 Low kicks

### 🖌️ A2 Front kick

### 🖌️ A3 Dashing toe kick

### 🖌️ A4 Dropkick

### 🖌️ A5 Running dropkick

### 🈲 A6 Grab

### 🖌️ A7 Two-handed slam

### 🈲 A8 Long dash grab

### 🈲 A9 Dash grab

### 🖌️ A10 Breaks his chains

### 🖌️ A11 Elbow drop

### 🈲 A13 Tackle grab

### 🈲 A14 Long tackle grab

### 🖌️ A45 Two-handed slam (stuck)

### 🖌️ A46 Dashing toe kick (stuck)

### 🖌️ a100_3016 Elbow drop after the low kicks
