---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 💃 Emma

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Emma](https://aluerie.github.io/SekiroNotes/guides/memories/emma/) (Emma, the Gentle Blade, the Shura ending) picks her next move, read from her decompiled AI script (`740000_battle.lua`) and her animation timelines. After her comes [[Fire Isshin|Isshin Ashina]].

- **One roll by distance.** From 7 m and beyond she walks up; from 5 m the jumping thrust (at most every 30 s) or the stepping rising slash; closer, her combos.
- **The iai.** She sheathes her sword and draws it in a two-hit iai (A42 and the ends of several counters). While she holds it sheathed, any attack on her gets a special deflect, and if you are 6.5 m or more away, or get more than 7 m away, she draws at once with a quick two-hit slash. She uses the iai more once either of you is under 60% HP or posture, and always when you are knocked down (at most every 10 s).
- **Jumps.** Starting a jump within 6 m of her brings the anti-air slash; jumping within 4 m in front of her during an action interrupts it with the same slash.
- **Counters.** After most deflects she counters within 4 m. She counts the exchanges, never resetting the count between strings, and every fifth one is the four-hit whirlwind (K3), at any distance; her own deflects within 4 m count twice.
- **She always deflects thrusts.** Her parry rank is the top one, so a thrust is deflected every time; in her iai stance it gets the special deflect instead.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Blue card, <span class="c-orange">Kengeki</span>: her counters after a deflect or a block.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c7400" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect or a block**

<div class="bossai" data-boss="c7400" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time her previous action ends, top to bottom.

<div class="bossai" data-boss="c7400" data-chart="choice"></div>

The act numbers (A1 to A42) are the script's own function names (Act01 to Act42), and the a30xx codes are her animation IDs.

## 🎇 Kengeki: after a deflect or a block

<span id="kengeki"></span>This runs before the normal choice. Whether she blocks or deflects your attacks is the shared rule (see `bossai/README.md`, "Blocking and deflecting your attacks") with weight 50, except for thrusts, rushing attacks and her iai stance (see the interrupts).

<div class="bossai" data-boss="c7400" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action she's doing, triggered by timing windows in her animations or by something you do.

<div class="bossai" data-boss="c7400" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A2, A3, A5, A6, A9, A11–A14, A17–A20, A22, A24–A26, A30, A31, A40, A41, and K1, K8, K10, K11, K13, K14, K20, K22, K23, K30–K33.

## 🗺️ Map events: outside the AI script

- **Start.** After her cutscene, her AI is turned on and her health bar appears 2 s later.
- **After her.** Once she is defeated, walking on brings the cutscene and the fight with Isshin Ashina.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, K10, a3021) in the heading. %%

### 🖌️ A1 Combo A

### 🈲 A4 Slash → low sweep

### 🖌️ A7 Anti-air slash

### 🈲 A8 Jumping thrust

### 🈲 A10 Draw cut → thrust

### 🖌️ A15 Backstep → rising slash

### 🖌️ A16 Stepping rising slash

### 🖌️ A21 Turn

### 🖌️ A23 Strafe

### 🖌️ A27 Find a way to you

### 🖌️ A28 Stay near you

### 🖌️ A29 Walk up

### 🖌️ A42 Iai

### 🎇 K2 Slash → Combo A

### 🎇 K3 Whirlwind slashes

### 🎇 K4 Low sweep

### 🎇 K5 Sweep

### 🎇 K6 Rising slash

### 🎇 K7 Rising slash → Combo B → iai

### 🎇 K9 Backstep

### 🎇 K12 Backstep → rising slash

### 🎇 K21 Throw

### 🎇 K40 Draw cut → thrust

### 🎇 K41 Draw cut → Combo B → iai

### 🎇 K42 Combo B → iai

### 🖌️ a3008 Anti-air slash

### 🈲 a3013 Jumping thrust

### 🖌️ a3019 Quick draw

### 🖌️ a3020 Sheathe → iai

### 🖌️ a3026 Iai after the throw

### 🖌️ a3027 Stepping rising slash

### 🖌️ a5201 Backstep

### 🖌️ a5202 Sidestep
