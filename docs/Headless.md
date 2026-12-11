---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 👻 Headless

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Headless](https://aluerie.github.io/SekiroNotes/guides/minibosses/headless-surface/) on land pick their next move, read from their decompiled AI script (`135000_battle.lua`) and their animation timelines. All three (Ashina Outskirts, Ashina Depths, Sunken Valley) run the same script with the same stats: two bars, 1915 HP and 600 posture. The two underwater Headless use another script.

- **With his back to you, he grabs.** Whenever he ends up behind you, the grab window (A6) has weight 1000, well above everything else.
- **Far away:** slams with a run-up (A1, A2), the flying press (A12) and hair shots (A40).
- **Close:** slam pairs (A9, A10, A14, A15), the slam combos (A45, A46), the four two-handed slams (A4) and, every 15 s, the all-around attack (A13).
- **After the all-around attack** he turns invisible: if you are in his area, out of the water, he appears on top of you and opens a grab window; otherwise he reappears where he was.
- **Slams can chain.** When a slam ends close to you, the all-around attack can follow; farther away, a scuttling sweep.
- **His swamp comes back.** The map asks him to raise it again 10 s after one of his reactions clears it.
- **The Ashina Outskirts one** stays away until you step into his area.
- **Counters** only come after you deflect him and are within 4 m: slashes and slams, or the all-around attack.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1350" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1350" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c1350" data-chart="choice"></div>

The act numbers (A1 to A46, K1 to K10) are the script's own function names (Act01, Kengeki01, …).

## 🎇 Kengeki: after a deflect

<div class="bossai" id="kengeki" data-boss="c1350" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations, by the map or by something you do.

<div class="bossai" data-boss="c1350" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- He never deflects or blocks: the script has no deflect at all.
- The all-around attack from a counter (K10) doesn't restart its 15 s timer, so after one, the next can come right away.
- Some branches wait for signals nothing sends: the rise (A30), a 1.5 s wait (A26) and an endure reaction.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A3, A8, A11, A22, A24, A31, K5 to K8, K20, K21.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A1, K3, a3012) in the heading. %%

### 🖌️ A1 Left slam → right slam

### 🖌️ A2 Right → left → right slam

### 🖌️ A4 Four two-handed slams

### 🖌️ A5 All-around attack

### 🖌️ A6 Grab window

### 🖌️ A7 Swamp

### 🖌️ A9 Left slam → left slam

### 🖌️ A10 Right slam → left slam

### 🖌️ A12 Flying press

### 🖌️ A13 All-around attack

### 🖌️ A14 Left slam → right slam

### 🖌️ A15 Right slam → left slam

### 🖌️ A30 Rise

### 🖌️ A40 Hair shots

### 🖌️ A45 Slam → fast sweep → left slam

### 🖌️ A46 Slam → slam down → left slam

### 🖌️ K1 Rising slash

### 🖌️ K2 Rising slash

### 🖌️ K3 Two-handed slam

### 🖌️ K4 Two-handed slam

### 🖌️ K10 All-around attack

### 🈲 a3012 Grab

### 🖌️ a3014 All-around attack

### 🖌️ a3032 Scuttle

### 🖌️ a3033 Scuttling sweep
