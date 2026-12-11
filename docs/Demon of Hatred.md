---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 😈 Demon of Hatred

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Demon of Hatred](https://aluerie.github.io/SekiroNotes/guides/memories/demon/) picks his next move, read from his decompiled AI script (`702000_battle.lua`) and his animation timelines.

- **Three bars, five states.** On the first bar he has his own roll. After your first deathblow his first pick is the transformation (A31): his HP refills and an explosion goes off around him. The second bar starts with a short roll (backsteps, sidesteps, the cut-through sweep) until he breathes fire (A34); then the full second-bar roll, with the fire orbs (A37) and more fire from range. The third bar starts with the fire ring (A12), and adds the jump with an explosion (A36).
- **Opener.** On later attempts his first pick is three swipes (A45). On the first meeting the map event skips it.
- **Close-attack count.** His cut-through sweep (A10), long backstep (A29) and jumping explosion (A36) start at weight 0. Each claw combo, headbutt or stomp adds 1 to a count that multiplies their weights (the foot stomps add 2), and using one of them sets the count back to 1. So they don't come before his first close attack, and come more often the longer you stay close.
- **The 15 s lock.** After the cut-through sweep, the big jump (A17), the long backstep or the jumping explosion, he doesn't rush in from 10–25 m (claw combo, leaping slam, flaming sweep, shove, stomp, lunging grab) for 15 s.
- **The 20 s after the fire ring.** On the third bar the fire ring opens a 20 s window: from 25 m and beyond he picks the lunging grab and the leaping slam instead of fire from range, and his cut-through sweep chains into the flaming one.
- **Room.** The cut-through sweep needs 15 m in front of him, the long backstep 15 m behind, a sidestep 15 m to one side.
- **No guard, no counters.** He never blocks or deflects your attacks (his script asks for guard animations he doesn't have), and his Kengeki answer is always "do nothing".

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: from the second bar on.
- <span class="c-green">3rd bar</span>: third bar only.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c7020" data-chart="choice" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom. "× close-attack count" multiplies the weight shown.

<div class="bossai" data-boss="c7020" data-chart="choice"></div>

The act numbers (A1 to A45) are the script's own function names (Act01 to Act45), and the a30xx codes are his animation IDs.

## ⚡ Interrupts

These cut into the action he's doing, triggered by timing windows in his animations or by something you do. Several of them end a combo early: on the first two bars his three flaming sweeps (A11) stop after the first one when you are within 6 m.

<div class="bossai" data-boss="c7020" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A4, A7, A14, A15, A16, A18, A25, A27, A30, A33, A38, A39, A42 and the four Kengeki counters.

## 🗺️ Map events: outside the AI script

- **First meeting.** Until the fight starts he takes no damage, and the event gives him commands: attacks by distance (A40, A41, A43, A44), then a pose (A32). When you come within 20 m or hit him, he turns hostile; the fight proper starts, with his health bar, when you both are in the arena.
- **Third bar.** When one bar is left, an event switches him to the third-bar state and to bigger HP and posture totals.
- **The end.** The final deathblow is an event, after the transformation, when his bars run out.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, K10, a3021) in the heading. %%

### 🖌️ A1 Claw → arm slams

### 🖌️ A2 Headbutt → double headbutt

### 🖌️ A3 Leaping slam

### 🖌️ A5 Flaming sweep → stomp → upswing

### 🖌️ A6 Shove → flaming sweep

### 🖌️ A8 Stomp

### 🖌️ A9 Lunging grab

### 🈲 A10 Cut-through sweep

### 🖌️ A11 Flaming sweeps ×3

### 🈲 A12 Fire ring

### 🖌️ A13 Flaming slam

### 🖌️ A17 Jump → shockwaves

### 🖌️ A19 Foot stomps

### 🖌️ A21 Turn

### 🖌️ A22 Sidestep

### 🖌️ A23 Strafe

### 🖌️ A24 Backstep

### 🖌️ A26 Wait

### 🖌️ A28 Keep his distance

### 🖌️ A29 Long backstep

### 🖌️ A31 Transformation

### 🖌️ A32 Pre-fight pose

### 🖌️ A34 Upswing → slam → fire breath

### 🖌️ A35 Fireball

### 🖌️ A36 Jump → explosion

### 🖌️ A37 Fire orbs

### 🖌️ A40 Stomp

### 🖌️ A41 Flaming sweeps

### 🖌️ A43 Flaming sweep → upswing

### 🖌️ A44 Foot stomps

### 🖌️ A45 Opener: three swipes

### 🖌️ a3011 Flaming upswing

### 🖌️ a3019 Stomp

### 🈲 a3025 Cut-through sweep

### 🈲 a3026 Flaming cut-through sweep

### 🖌️ a3039 Second fireball

### 🖌️ a3048 Upswing → slam → fire breath

### 🖌️ a3049 Fireball

### 🖌️ a3052 Three-hit shove

### 🖌️ a5201 Backstep

### 🖌️ a20003 Shrugs off the whistle
