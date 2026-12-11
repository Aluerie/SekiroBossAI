---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🍶 Isshin, the Sword Saint

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Isshin, the Sword Saint](https://aluerie.github.io/SekiroNotes/guides/memories/sword-saint-isshin/) picks his next move, read from his decompiled AI scripts and his animation timelines. He runs two scripts:

- `540000_battle.lua` for his first bar: sword only. It is also the base of [[Fire Isshin|Fire Isshin's AI]].
- `540010_battle.lua` for his last two bars: spear, pistol, and lightning on the last one. His phase change (A40) sets an animation offset (SpEffect 200031), and the map's event script waits for it and swaps his AI. From then on every animation number refers to his second set (`a100_` in the game files): a3007 is the jumping spear strike there, not the Tsubame-gaeshi it is on his first bar. Acts of this script are numbered SA and SK here.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Blue card, <span class="c-orange">Kengeki</span>: his counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**First bar: picking a normal action**

<div class="bossai" data-boss="c5400" data-chart="choice1" data-tldr></div>

**First bar: Kengeki**

<div class="bossai" data-boss="c5400" data-chart="kengeki1" data-tldr></div>

**Spear bars: picking a normal action**

<div class="bossai" data-boss="c5400" data-chart="choice2" data-tldr></div>

**Spear bars: Kengeki**

<div class="bossai" data-boss="c5400" data-chart="kengeki2" data-tldr></div>

## 🗡️ First bar: picking a normal action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c5400" data-chart="choice1"></div>

## 🎇 First bar: Kengeki

<span id="first-bar-kengeki"></span>This runs before the normal choice, whenever a deflect lands either way: you deflecting him so that he recoils (only the ↻ moves), or him deflecting your attacks. "In a row" counts Kengeki since his last K4, K5, K6 or K7.

<div class="bossai" data-boss="c5400" data-chart="kengeki1"></div>

## ⚡ First bar: interrupts

<div class="bossai" data-boss="c5400" data-chart="interrupts1"></div>

## 🔱 Spear bars: picking a normal action

<div class="bossai" data-boss="c5400" data-chart="choice2"></div>

Lightning replaces two moves on his last bar: the jumping spear strike a3009 becomes a3056, and the backstep sweep a3022 becomes a3055. After a lightning move he uses the plain versions for 8 s.

## 🎇 Spear bars: Kengeki

<span id="spear-kengeki"></span>

<div class="bossai" data-boss="c5400" data-chart="kengeki2"></div>

## ⚡ Spear bars: interrupts

<div class="bossai" data-boss="c5400" data-chart="interrupts2"></div>

## 🔍 Quirks in the scripts

- **SA14 never happens.** The script gives it weight only after one of his perilous spear thrusts and once timer 6 has run out, and the very next line sets its weight back to 0 whenever timer 6 has run out. It was a100_3008, a 240-damage slash (脱力斬り) with a delayed explosion.
- **K31 never happens** on his first bar, for the same copy-paste reason as Fire Isshin's: its weight comes from slot 22.
- **A6's cooldown is set on a3019**, which his first-bar script never plays, so A6 has no cooldown; and A9's is set on a3004, A6's animation.
- His first bar never grabs: the grab interrupt waits for a timing signal that none of his sword animations send.
- Inner Isshin, his Reflection of Strength refight, runs copies of these scripts with changes: see [[Inner Isshin]].

Weights and cooldowns are the scripts' raw numbers. Distances are the script's numbers; most of them subtract his body radius. "Last bar" assumes the script's deathblow counter counts the deathblows he has left. Defined but unreachable acts are left out.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A37, SK4, a100_3012) in the heading. %%

### 🖌️ A1 Three-hit combo

### 🖌️ A2 Tsubame-gaeshi

### 🖌️ A4 Flowing slash → Dragon Flash

### 🈲 A6 Two cuts → low sweep

### 🈲 A10 Right sweep → perilous thrust

### 🖌️ A11 180° turn slash

### 🖌️ A16 Left 90° turn slash

### 🖌️ A21 Turn

### 🖌️ A22 Side-step back

### 🖌️ A23 Circle

### 🖌️ A28 Walk up or circle

### 🖌️ A29 Walk to 8 m

### 🎇 K1 Right sweep

### 🎇 K2 Slash → combo end

### 🎇 K7 Step → perilous turning thrust

### 🎇 K8 Backstep

### 🎇 K9 Body slash → combo end

### 🎇 K11 Perilous thrust

### 🈲 a3077 Rising cut → low sweep

### 🖌️ a3041 Dodge → Dragon Flash

### 🖌️ a3023 Spinning cut

### 🖌️ a3046 Step after you

### 🖌️ A7 Dash slash

### 🖌️ A8 Side dash → slashes

### 🖌️ A9 Body slash

### 🖌️ A15 Strong vertical iai with a wave

### 🈲 A40 Phase change

### 🎇 K3 Slash → combo end

### 🎇 K4 Tsubame-gaeshi

### 🎇 K5 Body slash → strong iai

### 🎇 K6 Helmet splitter

### 🎇 K30 Strong vertical iai with a wave

### 🎇 K40 Phase change

### 🖌️ a3012 Follow-up overhead

### 🖌️ a3024 Dash slash

### 🖌️ SA1 Combo → spear finisher

### 🖌️ SA2 Spear slam

### 🖌️ SA4 Jumping spear strike

### 🈲 SA6 Jumping spear strike, lightning on the last bar

### 🈲 SA8 Five-hit rush

### 🖌️ SA9 Jumping spear stab

### 🖌️ SA10 Sword and spear

### 🈲 SA12 Turning cuts → perilous spear thrust

### 🈲 SA13 Backstep sweep → pistol → spear

### 🖌️ SA16 Combo → rush

### 🖌️ SA17 Pistol volley

### 🖌️ SA21 Turn

### 🖌️ SA22 Side-step

### 🖌️ SA23 Circle

### 🖌️ SA28 Walk up or circle

### 🈲 SA40 Perilous spear thrust

### 🖌️ SA45 Double light wave

### 🎇 SK1 Sword and spear

### 🎇 SK2 Slash → rush

### 🎇 SK3 Slash → spear blow

### 🎇 SK4 Backstep sweep → pistol → spear

### 🎇 SK5 Passing body cut

### 🎇 SK6 Pistol shot (→ low spear sweep)

### 🎇 SK8 Iai

### 🎇 SK9 Spear blow

### 🎇 SK11 Iai

### 🎇 SK20 Backstep

### 🎇 SK31 Perilous spear thrust, long knockback

### 🎇 SK32 Pistol volley

### 🎇 SK35 Spear blow

### 🎇 SK36 Spear sweep → spear blow

### 🎇 SK38 Spear blow → pistol shot

### 🖌️ a100_3012 Jumping spear stab

### 🖌️ a100_3007 Jumping spear strike

### 🖌️ a100_3015 Spear pull

### 🖌️ a100_3013 Sword and spear

### 🖌️ a100_3028 Rush, second cut

### 🖌️ a100_3026 Spear sweep → two cuts

