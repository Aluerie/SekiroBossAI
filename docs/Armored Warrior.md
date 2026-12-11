---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🛡️ Armored Warrior

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the Armored Warrior picks his next move, read from his decompiled AI script (`113000_battle.lua`) and his animation timelines.

- **His Kengeki count drives the fight.** Every deflect exchange adds 1. At 4 he stops countering, and his next action is the rage (A7): he shakes himself, then a four-hit rush.
- **A posture break resets it.** When you break his posture and knock him over, the count goes to 0, then to 2 as he gets up. So two more deflect exchanges are enough to send him back into the rage.
- **A stagger or a Mikiri adds 3.** His 5-hit stagger (a8010, a8011) and his reaction to a Mikiri (a13800, most likely) add 3 to the count: after one deflect exchange, either sends him into the rage.
- **The edge kills him.** The map marks seven areas along the arena's edges (2002900–2002906) and flags him (SpEffect 3113070) while he stands in one. Knocked into the edge, he plays a20000: fall-prevention off, map collision off, and he goes over. A map event kills him once he is down.
- **His Kengeki doesn't stop his normal choice.** Every other boss's script returns after a Kengeki answer; his forgets to. So after each deflect exchange he also picks a normal move and queues it after the answer. Picking A6 this way starts its 5 s cooldown even when the shove never comes, which is why K5 (the shove answer) is so rare.
- **He never deflects you.** His script calls `self.Parry` and `self.Damaged` without defining them.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Blue card, <span class="c-orange">Kengeki</span>: counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1130" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1130" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom. Every attack has a soft 20 s cooldown, so he favours the attacks he hasn't used lately; once all of them are cooling down, they are equally likely. A6 (or K5) blocks A6 for 5 s.

<div class="bossai" data-boss="c1130" data-chart="choice"></div>

## 🎇 Kengeki: after a deflect

<span id="kengeki"></span>This runs first, and then his normal choice runs anyway (see above). He only counters when you deflect him hard enough that he recoils. The count includes this exchange.

<div class="bossai" data-boss="c1130" data-chart="kengeki"></div>

## ⚡ Interrupts

<div class="bossai" data-boss="c1130" data-chart="interrupts"></div>

## 🔍 Quirks in the script

- When you get SpEffect 3113000 ("dash upswing judgment"), he is meant to play a3030. His animations have no a3030, so nothing happens.
- His rage is also reachable from his Kengeki answer K1 (a3090 or a3094), which is never weighted.
- `Kengeki_Activate` calls `Common_Kengeki_Activate` without `return`, so `Activate` never sees that he answered and goes on to the normal choice.
- The rush (a3092, a3093) has SpEffect 5350, which turns off all his hit reactions. The scream before it (a3094) has 5359 instead, which only swaps them, so he can most likely be staggered there. A stagger before 2.10 s would stop the signal that starts the rush: a likely cause of his "cancelled" rages, still to test in game.

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A7, K3, a3000) in the heading. %%

### 🈲 A1 High swing → swings or Mikiri thrust

### 🈲 A2 Hilt hit → swing → Mikiri thrust

### 🖌️ A3 The "Throw"

### 🖌️ A4 Overhead slam

### 🖌️ A5 Running overhead

### 🖌️ A6 Shove → overhead

### 🖌️ A7 Berserk: rage → four-hit rush

### 🈲 A40 Walk up → random combo

### 🎇 K3 Hilt hit (left) → Mikiri thrust

### 🎇 K4 Hilt hit (right) → swing → Mikiri thrust

### 🎇 K5 Shove → overhead

### 🖌️ a20000 Goes over the edge
