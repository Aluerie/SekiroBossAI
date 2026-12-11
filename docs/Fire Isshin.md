---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🔥 Isshin Ashina

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Fire Isshin](https://aluerie.github.io/SekiroNotes/guides/memories/fire-isshin/) (Isshin Ashina, the Shura ending) picks his next move, read from his decompiled AI script (`543000_battle.lua`) and his animation timelines. The game files call him the Sword Saint on his sickbed (病床の剣聖): he is the Sword Saint's first bar with flame moves added for his second bar. Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: his second bar, after A42 has set his sword on fire.
- Blue card, <span class="c-orange">Kengeki</span>: his counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c5430" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c5430" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c5430" data-chart="choice"></div>

The act numbers (A1 to A47) are the script's own function names (Act01 to Act47); the a30xx codes are animation IDs. Distances are the script's numbers; most of them subtract his body radius. "Lost a fifth of his posture" is the script's posture ratio at 80% or less.

## 🎇 Kengeki: after a deflect

<span id="kengeki"></span>This runs before the normal choice, whenever a deflect lands either way: you deflecting him so that he recoils (only the ↻ moves), or him deflecting your attacks. "In a row" counts Kengeki since his last K4, K6 or K7.

<div class="bossai" data-boss="c5430" data-chart="kengeki"></div>

## ⚡ Interrupts: mid-action branches

These cut into what he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c5430" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- **K31 never happens.** Its weight is computed from slot 22's (`probabilities[31] = SetCoolTime(..., probabilities[22], ...)`), which is always 0 in Kengeki. It would have been the Tsubame-gaeshi a3072.
- **A41's 45 s cooldown is set on the grab (a3104)**, not on its own animation, so the two flowing slashes have no cooldown until he grabs you.
- Two interrupts listen for timing signals that none of his animations send, so they never fire: an a3104 grab at 3.5 m, and a stamina-gated a3045.
- His grab follow-up waits for a signal in a4100, which is most likely his throw: an animation in the throw range with no hits of its own.

Weights and cooldowns are the script's raw numbers. "Second bar" assumes the script's deathblow counter counts the deathblows he has left, which is how other bosses' scripts use it. Defined but unreachable acts are left out.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A37, K36, a3046) in the heading. %%

### 🖌️ A1 Three-hit combo

### 🖌️ A2 Tsubame-gaeshi

### 🖌️ A4 Flowing slash → Dragon Flash

### 🈲 A6 Two cuts → low sweep

### 🖌️ A7 Dash slash

### 🈲 A10 Right sweep → perilous thrust

### 🖌️ A11 180° turn slash

### 🖌️ A16 Left 90° turn slash

### 🖌️ A21 Turn

### 🖌️ A22 Side-step back

### 🖌️ A23 Circle

### 🖌️ A28 Walk up or circle

### 🖌️ A29 Walk to 8 m

### 🖌️ A31 Circle, guarding

### 🖌️ A41 Two flowing slashes

### 🖌️ A42 Double iai: sets his sword on fire

### 🖌️ A44 Backstep → fire fan

### 🖌️ A45 Fire overhead → low fire combo

### 🈲 A47 Low fire cut → perilous return slash

### 🎇 K1 Right sweep

### 🎇 K2 Slash → combo end

### 🎇 K4 Tsubame-gaeshi

### 🎇 K6 Overhead

### 🎇 K7 Step → perilous turning thrust

### 🎇 K8 Backstep

### 🎇 K9 Body slash → combo end

### 🎇 K11 Perilous thrust

### 🎇 K20 Body slash

### 🎇 K42 Double iai

### 🎇 K45 Body slash → fire overhead → low fire combo

### 🈲 a3077 Rising cut → low sweep

### 🖌️ a3041 Dodge → Dragon Flash

### 🈲 a3104 Grab

### 🖌️ a3007 Tsubame-gaeshi

### 🖌️ a3032 Double iai

### 🖌️ a3080 Invisible iai combo

### 🖌️ a3038 Follow-up overhead

### 🖌️ a3023 Spinning cut

### 🖌️ a3046 Step after you

### 🖌️ a3029 Dash slash

