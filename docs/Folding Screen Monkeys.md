---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🙈 Folding Screen Monkeys

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Folding Screen Monkeys](https://aluerie.github.io/SekiroNotes/guides/memories/monkeys/) behave, read from their decompiled AI scripts (`126000_battle.lua`, `126000_logic.lua`) and the map events of their arena. All four run the same script; what sets them apart is their senses, a marker SpEffect each, and the map events built around them.

- **Senses.** The Seeing monkey sees 70 m and is deaf. The Hearing monkey hears 30 m and sees less, and goes deaf in one room. The Speaking monkey sees 50 m in a narrow cone and is deaf. The Invisible monkey sees and smells everything within 180 m: it always knows where you are.
- **They run.** At 1 m or more, a monkey looks up a point by the room it is in and the room you are in, and runs there. At the point it watches you while you are in front of it; after 7 s there without seeing you, it forgets you. Their attacks sit behind a distance check that almost never passes: they only come within 1 m, right after you get up from a resurrection, or when a monkey can't reach you.
- **The howl.** The first time the Speaking monkey spots you, it howls; for 1 s the Seeing and Hearing monkeys then see in every direction within 180 m.
- **The Invisible monkey** stays within 10 m of you while you look away, holds still while you look at it, and is warped next to you if you get more than 30 m away in one area. Its footsteps show only in two areas.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1.

- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c1260" data-chart="choice" data-tldr></div>

## 🌳 Picking an action

Checked every time a monkey's previous action ends, top to bottom. The first three hexagons are the logic script, the rest the battle script.

<div class="bossai" data-boss="c1260" data-chart="choice"></div>

The act numbers are the script's own function names (Act07 to Act27), and the a3xxx/a2xxxx codes are their animation IDs (group `a400_`).

## ⚡ Interrupts

<div class="bossai" data-boss="c1260" data-chart="interrupts"></div>

Defined but unreachable acts are left out: A1 to A6, A8, A25, A28.

## 🗺️ Map events: outside the AI script

- **Health bar and victory.** The bar appears once any of the four is fully alerted. The fight is won when all four are dead; nine ordinary monkeys in the area die with them.
- **Hearing monkey.** Deaf while it is in its resting area, where it sits with its ears covered while it hasn't noticed you. If an object nearby is used (ObjAct 12000825) while it is in area 2002553, it is stunned: 2.8 s later it reels, then sits for 8 s with its senses off.
- **Seeing monkey.** In area 2002880, or area 2002870 once an object (ObjAct 12000810) has been used, it forgets you 2 s after it arrives alerted, then rests there.
- **Invisible monkey.** You looking at it (or standing in certain rooms) makes it hold still. Near an ordinary monkey, or in those rooms, it isn't warped to you.
- **Reset.** In one area, the retry effect (やりなおし鈴) fades you out and puts you and all four monkeys back at their starting points, with the monkeys' memory of you wiped.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A17, a20015) in the heading. %%

### 🖌️ A7 Pounce

### 🖌️ A10 Hop

### 🖌️ A11 Hop back

### 🖌️ A12 Hop left

### 🖌️ A13 Hop right

### 🖌️ A14 Long leaps left

### 🖌️ A15 Long leaps right

### 🖌️ A16 Stay near you

### 🖌️ A17 Run to a hiding point

### 🖌️ A21 Turn

### 🖌️ A22 Sidestep

### 🖌️ A23 Strafe

### 🖌️ A24 Backstep

### 🖌️ A26 Wait

### 🖌️ A27 Keep its distance

### 🖌️ a20005 Spots you (Seeing)

### 🖌️ a20010 Hears you (Hearing)

### 🖌️ a20015 Howl (Speaking)

### 🖌️ a20013 Rest, ears covered (Hearing)

### 🖌️ a20006 Rest (Seeing)
