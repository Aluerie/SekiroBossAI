---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🛖 Corrupted Monk

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Corrupted Monk](https://aluerie.github.io/SekiroNotes/guides/memories/corrupted-monk/) picks her next move, read from her decompiled AI script (`500000_battle.lua`) and her animation timelines. The Illusion on the Mibu bridge and the True Monk at the Fountainhead run the same script; they differ in their stats, their number of bars and the map events around them.

- **Illusion: one bar.** The Illusion has a single bar (3513 HP, 990 posture, regenerating 240/s), so she is always on her last bar: her spinning slashes (A22) come at her first pick after the entrance and every 50 s after that. Her illusion-break reaction (`a20150`, 幻術解除: what a Snap Seed does) works twice; the third time she cuts it short with the leaping back sweep, and after that it no longer plays.
- **True Monk: three bars.** On the second bar the water hide (A16) comes at her first pick and every 70 s: she sinks, decoys come up around you in waves, and she comes back up when the third decoy swings after 20 s. On the third bar she turns into the centipede form, the third-bar moves below, and the spinning slashes come back every 50 s.
- **Third bar: the centipede form.** A transformation (`a20015`) switches her to the centipede versions of her animations (harder hits) and raises her HP and posture regeneration. Many of her moves leave the roll (the jump slash, the perilous sweeps and thrust, the close slashes); the slam (A4), the running low sweep (A24) and the centipede spray (A26) come in, and her three-hit combo gets new endings. She no longer blocks or deflects: her script stops calling the guard logic.
- **Her first pick is an opener** (A27): she walks up, then by distance the rushing slash, the spinning jump slash, or the three-hit combo.
- **Dash and guard.** While you dash, her jump slash, low sweep and running low sweep weigh 1.5 times as much, the three-hit combo half, and a strafe joins the roll. While you guard, the perilous low sweep (A5) weighs ten times as much.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: the True Monk's second bar only.
- <span class="c-green">3rd bar</span>: the centipede form only.
- Blue card, <span class="c-orange">Kengeki</span>: her counters after a deflect or a block.
- ↻: recoils when deflected.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c5000" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect or a block**

<div class="bossai" data-boss="c5000" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time her previous action ends, top to bottom. The areas are places in the arenas that the script names by number; what they cover isn't in the AI files, but she picks only jump and anti-air attacks in them.

<div class="bossai" data-boss="c5000" data-chart="choice"></div>

The act numbers (A1 to A43) are the script's own function names (Act01 to Act43), and the a30xx codes are her animation IDs. Damage numbers are the True Monk's before the centipede form.

## 🎇 Kengeki: after a deflect or a block

<span id="kengeki"></span>This runs before the normal choice. She answers every exchange except from 10 m or more, or touching:

- **You deflect her.** Her first counter is one of a pair, by turns (a switch flips each time she uses any of these paired counters). While the string goes on, each further deflect gives another of the pair with a falling chance (below a roll of 1 to 3), else a big counter, and the count goes back to 0. The count also goes back to 0 at the end of most of her attacks, so a string only builds while she keeps recoiling. A light recoil (`a8700`/`a8701`) always gets a pair counter, shared half and half with the centipede spray on the third bar.
- **She deflects you.** A roll of three counters.
- **She blocks you.** Two thirds of the time a counter: a sweep for the first two blocks of a string, then a spinning attack. There is no counter once she has lost a bar and the water hide's 70 s are up.

Whether she blocks or deflects is the shared rule (see `bossai/README.md`, "Blocking and deflecting your attacks"), with weight 50: every block within 1 s of the last raises her deflect chance by 50%, so the third hit of a string is always deflected. On the third bar she does neither.

<div class="bossai" data-boss="c5000" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action she's doing, triggered by timing windows in her animations, by map events or by something you do.

<div class="bossai" data-boss="c5000" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A9, A10, A12, A15, A23, A25, A28, A40, A41, A44 to A49, K3, K4, K7, K8, K19, K22, K23, K26.

## 🗺️ Map events: outside the AI script

- **Entrances.** The Illusion waits until you are within 20 m, then comes in (`a20005`). The True Monk waits until you enter the arena, then opens with a blow-away swing (`a20006`).
- **Water hide and decoys.** While she is hidden she is invisible, unless you stand in area 2502854, and 1.2 s after she goes under she is moved to a set point. Three decoys (a model of their own, c5005) come up at random points around you, chosen by where you stand; each gets a command that makes it attack once: a rising slash, a slash, then the spinning jump slash. They keep coming in waves while she is hidden.
- **The third bar.** When her last bar starts, an event plays `a20010` (she takes no damage and no posture damage while it runs).
- **The end.** When her bars run out, the final deathblow is an event; during it, another Corrupted Monk without AI (entity 2500852) is placed on her and plays its own animation (`a20000`).

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, K10, a3021) in the heading. %%

### 🖌️ A1 Jump slash

### 🖌️ A2 Rushing rising slash

### 🈲 A3 Three-hit combo

### 🖌️ A4 Slam

### 🈲 A5 Perilous low sweep → rising slash

### 🖌️ A6 Close rising slash

### 🈲 A7 Downward slash → perilous sweep

### 🈲 A8 Perilous thrust

### 🖌️ A11 Upward thrust

### 🖌️ A13 Mid-range rising slash

### 🖌️ A14 Spinning jump slash

### 🖌️ A16 Water hide

### 🖌️ A17 Vertical jump slash

### 🖌️ A18 Jumping spin slash

### 🖌️ A19 Anti-air spinning jump slash

### 🖌️ A20 Rising dragon slash

### 🖌️ A21 Leaping back sweep

### 🖌️ A22 Spinning slashes

### 🈲 A24 Running low sweep

### 🈲 A26 Centipede spray

### 🖌️ A27 Opener

### 🖌️ A30 Go around → three-hit combo

### 🖌️ A31 Three-hit combo

### 🖌️ A39 Wait

### 🖌️ A42 Sidestep

### 🖌️ A43 Strafe

### 🎇 K1 Right sweep

### 🎇 K2 Left sweep

### 🎇 K5 Left sweep

### 🎇 K6 Right sweep

### 🎇 K9 Right sweep

### 🎇 K10 Perilous thrust

### 🎇 K11 Spinning retreat sweep

### 🎇 K12 Leaping back sweep

### 🎇 K13 Shove → big slash

### 🎇 K14 Left sweep

### 🎇 K15 Rising diagonal slash

### 🎇 K16 Perilous spinning low sweep

### 🎇 K17 Three-hit blow-away

### 🎇 K18 Rising slash → perilous low → slash

### 🎇 K20 Left sweep

### 🎇 K21 Spinning rising slash

### 🎇 K24 Right sweep

### 🎇 K25 Spinning slam

### 🎇 K30 Centipede spray

### 🖌️ a3021 Rushing slash → slam

### 🖌️ a3034 Come up out of the water

### 🖌️ a5201 Backstep
