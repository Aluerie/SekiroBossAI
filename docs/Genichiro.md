---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# ⚡ Genichiro Ashina

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Genichiro Ashina](https://aluerie.github.io/SekiroNotes/guides/memories/genichiro/) picks his next move, read from his decompiled AI scripts and his animation timelines. You fight him three times, and two scripts cover all three fights:

- `710000_battle.lua` runs **Genichiro** (model c7100): the tutorial fight and the first two bars on the castle rooftops.
- `711000_battle.lua` runs **Genichiro, Way of Tomoe** (model c7110): the third bar on the rooftops, and the fight before Isshin, the Sword Saint. He is a separate character with his own animations, so an animation number can mean another move than in Genichiro's script: a3009 is an arrow for Genichiro and a lariat grab for Tomoe. Acts of this script are numbered SA and SK here.

Each fight switches parts of a script on or off. The charts mark those moves *only if tutorial*, *rooftops* or *before Isshin*. Inner Genichiro, the Reflection of Strength refight, runs copies of both scripts with changes: see [[Inner Genichiro]].

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Genichiro: picking a normal action**

<div class="bossai" data-boss="c7100" data-chart="choice1" data-tldr></div>

**Genichiro: Kengeki**

<div class="bossai" data-boss="c7100" data-chart="kengeki1" data-tldr></div>

**Way of Tomoe: picking a normal action**

<div class="bossai" data-boss="c7100" data-chart="choice2" data-tldr></div>

**Way of Tomoe: Kengeki**

<div class="bossai" data-boss="c7100" data-chart="kengeki2" data-tldr></div>

## 🗺️ The fights

- **Tutorial (Ashina Outskirts, NpcParam 71000000).** Genichiro's script with SpEffect 200051, which takes out his arrow moves: all he keeps is the arrow out of his rush (a3017) and, on his last bar, the charged arrow when you use an item (a3023). It also takes out the low sweep (A34) and swaps some Kengeki answers: K20 in, K3, K15, K32, K33 and K39 out. He has two deathblows, 1598 HP and 660 posture, with the tutorial's own scaling (SpEffects 7000, 7500). The event makes you both immortal inside the arena. The fight ends with a cutscene when he brings you to 1 HP, or a different one when you empty his bars.
- **Rooftops, first two bars (NpcParam 71001000).** The same row with SpEffect 200050 instead: the arrows are in, and his first attack is the arrow into the dive slash (A15). He is immortal. When both bars are gone, a cutscene replaces him with Tomoe.
- **Rooftops, third bar: Way of Tomoe (NpcParam 71100000).** One bar, 2556 HP, 900 posture, the lightning moves, and a 0.25× multiplier on the lightning damage he takes (SpEffect 9461). The first time his weak lightning shocks you, a hint about Lightning Reversal pops up. His bar ends in a scripted deathblow.
- **Before Isshin, the Sword Saint (NpcParam 71101000).** The Tomoe row with SpEffect 3711500 ("third fight, pampas field"): no lightning at all, the Mortal Blade instead, 750 posture, slower posture recovery (30 instead of 40), and its own scaling (SpEffects 7150, 7650). When his bar is gone, the cutscene plays and Isshin steps in.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Blue card, <span class="c-orange">Kengeki</span>: his counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🗡️ Genichiro: picking a normal action

Checked every time his previous action ends, top to bottom. "His posture is down to 360" means his posture bar is at 360 of 660 or lower.

<div class="bossai" data-boss="c7100" data-chart="choice1"></div>

On top of the roll:

- **Within 5 m of you while you are knocked down or collapsing,** the perilous down-thrust (A16) joins with weight 100, even when you are behind him.
- **After a backstep** (A24, K2, K15, K43 or his answer to a hit), circling (A23) gets weight 6000, so it nearly always wins.
- **While you dash,** the arrow into the dive slash (A15), the rush (A9) and the kick (A31) drop out; the close combos drop to 5. The predictive arrow (A48) comes in with 30 on the rooftops, wherever you stand.

## 🎇 Genichiro: Kengeki

<span id="genichiro-kengeki"></span>This runs before the normal choice, whenever a deflect lands either way: you deflecting him so that he recoils (only the ↻ moves), or him deflecting your attacks. "In a row" counts his recoils to the right and his weak deflects of you. It goes back to 0 whenever he plays a perilous thrust or the low sweep a3067, a rush, or some of his hit reactions, and drops by 3 when he answers a hit with a backstep or an arrow. His recoils to the left don't add to it.

<div class="bossai" data-boss="c7100" data-chart="kengeki1"></div>

## ⚡ Genichiro: interrupts

<div class="bossai" data-boss="c7100" data-chart="interrupts1"></div>

## 🌩️ Way of Tomoe: picking a normal action

"Lightning ready" means he has not used a lightning move in the last 15 s. He never uses lightning before Isshin.

<div class="bossai" data-boss="c7100" data-chart="choice2"></div>

On top of the roll:

- **While you are knocked down or collapsing,** the forward lightning jump slash (SA18) gets weight 10¹², at any distance, if lightning is ready.
- **After some moves** (SA13, SA17, SA19, SK2, SK43, SK44, half the time SK15, or his answer to a hit), he circles you, weight 6000.
- **While you dash,** the dash thrust (SA20), the rush (SA9), the lightning arrow (SA17), the forward lightning jump slash (SA18), and SA15 and SA41 before Isshin drop out. The predictive arrow (SA48) comes in with 30, and the lightning jump slash (SA19) with 30 within 4 m.
- **For 15 s after any Mortal Blade cut,** SA9, SA40 and SA41 are off.

## 🎇 Way of Tomoe: Kengeki

<span id="tomoe-kengeki"></span>"In a row" works as for Genichiro, but his recoils to the left count too. His weak recoils (you deflecting him without a full recoil) are counted separately, until he answers one with SK30, SK31 or SK35.

<div class="bossai" data-boss="c7100" data-chart="kengeki2"></div>

## ⚡ Way of Tomoe: interrupts

<div class="bossai" data-boss="c7100" data-chart="interrupts2"></div>

## 🔍 Quirks in the scripts

- **His first Kengeki alternates K1 and K4,** but only K1 and K4 switch it: K14, its partner after a weak deflect, leaves it as it is. Tomoe's script never sets it at all, so his first answer is always SK1.
- **A9's cooldown is set on a3092,** the counter-rush, not on its own animation. A9 is locked for 30 s after it by a timer instead, and the counter-rush locks it too.
- **K33's and SK33's cooldowns are set on a3007,** the low sweep (A34, K20, SK20), so they lock each other rather than themselves. SK17's is set on a3071, which Tomoe's SK17 doesn't play (it plays a3076), so SK17 has no cooldown. SA18's and SA19's are each set on the other's animation.
- **The backstep at close range (A24) waits for timer 7,** which the script never sets. An unset timer counts as run out, so A24 is always in the roll.
- **Two checks are dead.** Genichiro has a second "you dead" branch and a "mid-deathblow" branch after the common ones, which catch both cases first. Tomoe's 5026 interrupt (a body slash right after a backstep) needs a roll of 0 or less, which never happens.
- **Genichiro listens for signal 5029,** but none of his animations send it.
- **K40, the seven-hit rush,** is added after every other Kengeki weight, so once he has lost a quarter of his HP it can come out of any deflect, even at 2.5 m+ where he otherwise does nothing.

Weights and cooldowns are the scripts' raw numbers. Distances are the script's numbers; most of them subtract his body radius. Damage is the base AtkParam value, before each fight's scaling. "Last bar" assumes the script's deathblow counter counts the deathblows he has left. Defined but unreachable acts are left out.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A11, SK38, a3092) in the heading. %%

### 🈲 A1 Combo → four cuts or a thrust

### 🖌️ A2 Two body cuts

### 🖌️ A3 Drawing body slash

### 🖌️ A6 Body slash from range

### 🖌️ A9 Rush

### 🖌️ A10 Two Hasso slashes

### 🈲 A11 Hasso slash → perilous hilt lift

### 🖌️ A15 Arrow → dive slash

### 🈲 A16 Perilous down-thrust

### 🖌️ A21 Turn

### 🖌️ A22 Side-step back

### 🖌️ A23 Circle

### 🖌️ A24 Backstep (→ arrow volley)

### 🖌️ A28 Walk up or circle

### 🖌️ A31 Slash → roundhouse kick

### 🈲 A34 Perilous low sweep → arrow

### 🖌️ A48 Predictive arrow → dive slash

### 🎇 K1 Quick slash

### 🎇 K2 Backstep (→ arrow volley)

### 🎇 K3 Arrow → circle

### 🎇 K4 Quick slash

### 🎇 K10 Quick slash

### 🎇 K14 Quick slash

### 🎇 K15 Jump-back shot → slash or arrows

### 🎇 K17 Quick slash

### 🎇 K20 Side-step → perilous low sweep

### 🎇 K30 Two body cuts → counter-rush

### 🎇 K31 Two body cuts → counter-rush

### 🎇 K32 Two arrows → dive slash

### 🎇 K33 Two arrows → forward slash

### 🎇 K38 Leap-down slash → perilous follow-up

### 🎇 K39 Arrows → dive slash

### 🎇 K40 Seven-hit rush

### 🎇 K43 Perilous backstep thrust

### 🖌️ a3102 Special deflect

### 🖌️ a3092 Counter-rush

### 🖌️ a3017 Arrow out of the rush

### 🖌️ a3023 Charged arrow

### 🈲 SA1 Combo → four cuts or a thrust

### 🖌️ SA2 Two body cuts

### 🖌️ SA3 Drawing body slash

### 🖌️ SA6 Body slash from range

### 🈲 SA9 Rush → low sweep or Mortal Blade

### 🖌️ SA10 Two Hasso slashes

### 🖌️ SA13 Arrow (→ lightning arrow)

### 🖌️ SA15 Arrow → dive slash or Mortal Blade

### 🈲 SA17 Lightning arrow

### 🈲 SA18 Forward lightning jump slash

### 🈲 SA19 Lightning jump slash

### 🈲 SA20 Perilous dash thrust

### 🖌️ SA21 Turn

### 🖌️ SA22 Side-step back

### 🖌️ SA28 Walk up or circle

### 🖌️ SA40 Mortal Blade

### 🖌️ SA41 Slash → kick → Mortal Blade

### 🖌️ SA48 Predictive arrow → dive slash or Mortal Blade

### 🎇 SK1 Quick slash

### 🎇 SK2 Backstep

### 🎇 SK4 Quick slash

### 🎇 SK14 Quick slash

### 🎇 SK15 Jump-back shot → slash or arrows

### 🎇 SK17 Quick slash

### 🎇 SK20 Side-step → perilous low sweep

### 🎇 SK22 Two arrows → Mortal Blade

### 🎇 SK30 Two body cuts → counter-rush

### 🎇 SK31 Two body cuts → counter-rush

### 🎇 SK32 Two arrows → forward lightning jump slash

### 🎇 SK33 Two arrows → forward slash

### 🎇 SK35 Body slash

### 🎇 SK38 Leap-down slash → follow-up

### 🎇 SK39 Arrows → dive slash

### 🎇 SK40 Seven-hit rush

### 🎇 SK43 Perilous backstep thrust

### 🎇 SK44 Perilous low sweep

### 🎇 SK45 Lightning jump slash

### 🎇 SK46 Lightning arrow

### 🈲 a3009 Perilous lariat grab

### 🈲 a3080 Perilous thrust after a throw

### 🖌️ a3085 Mortal Blade

### 🖌️ a3086 Second Mortal Blade cut

### 🈲 a3008 Perilous dash thrust

### 🖌️ a3018 Two arrows
