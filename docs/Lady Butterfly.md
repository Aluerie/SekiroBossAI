---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🦋 Lady Butterfly

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Lady Butterfly](https://aluerie.github.io/SekiroNotes/guides/memories/lady-butterfly/) picks her next move, read from her decompiled AI script (`509000_battle.lua`) and her animation timelines. Both health bars run the same script, but they are two separate enemies in the map: when the first bar is gone, a map event swaps in the second, whose NpcParam row turns on her illusion branches.

- **The wires are a state.** Several moves take her up onto the wires (A2, A5, A15, A16, A32, the end of combo C). While she is up there she picks only from a few wire moves, and when a wire leap ends, the script sends her straight into the next one by distance: the drop throw if you are knocked down, needles from far, a dive from mid range, a leap back from close.
- **Two counters steer her.** Each attack adds 3 to 10 attack points; at 20 she strafes once and the count starts over. Separately, combos A, B and C, the plain somersault (A9's second half) and the needle rush (A1) each add 1 to a combo count; from 3 on, her roll is a wire move instead (A2, A5, A15, A37); all but A5 set the count back to 0.
- **Second bar: illusion.** Her first pick after the entrance (A38) is the illusion (A7, or A11 close up). It lasts at least 20 s; she then ends it with the butterfly change (A8, A14), unless all eight phantoms are dead at that moment (a map event holds her back until one returns). After that, she casts it again only once her HP is at 60% or less or her SP at 80% or less, 60 s after the change.
- **Second bar: butterflies.** Many of her moves leave butterflies that fly at you a moment later. The bullets are named "after HU" (お蝶_HU後), her second bar; the needle rush (A1) and the illusion are second-bar only.
- **After a leap back, a boost.** For a few seconds after `a3222` (no act plays it; it is most likely the landing of her leap back, `a3220`), the needle rush (A1, 5 s), combo C (A10) and the needle lunge (A18, 3 s) get weights 400, 300 and 500 whenever they are in the roll.
- **Nightjar Slash and dashing.** Up close, Nightjar Slash makes her answer with a roundhouse kick (A45) or a backstep needle throw (A6). While you dash, her perilous low slash (A9) and zigzag leaps (A19) get ten times the weight, and she won't use the drop throw (A16) or the wire stomp (A37).

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: second health bar only.
- Blue card, <span class="c-orange">Kengeki</span>: her counters after a deflect.
- ↻: recoils when deflected.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c5090" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c5090" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time her previous action ends, top to bottom. Two things change the rolls at the bottom: for 10 s after her needles from the wires (A43) or a dive she starts when you come near (interrupts), combo A, combo B and the needle lunge (A3, A4, A18) join whichever roll is picked at weight 100, and the wire stomp (A37) within 6 m. With no floor 3 m behind her, the strafe (A23) gets weight 50 and the backstep (A24) none.

<div class="bossai" data-boss="c5090" data-chart="choice"></div>

The act numbers (A1 to A45) are the script's own function names (Act01 to Act45), and the a30xx codes are her animation IDs. "Something in the way toward you" is a wall within 2 m on the line to you.

## 🎇 Kengeki: after a deflect

<span id="kengeki"></span>This runs before the normal choice. Her script answers only two kinds of exchange:

- **You deflect her and she plays the strong special recoil** (`a8602`/`a8603`). A normal recoil (`a8600`/`a8601`) gets no answer. Which of the two a deflect causes isn't in the AI files. Every special recoil adds 1 to a count and the kicks K2 and K3 add 3 more, so the second special recoil after a kick usually reaches 5: the perilous low slash (K4) on her right, the three-hit combo (K5) on her left, and the count goes back to 0.
- **She deflects you.** Within 4 m she answers with the back kick into combo B (K10) most of the time; with her back to a wall, the jump onto the wires (K6) instead of the backstep moves.

Her blocks (`a8500`/`a8501`) get no answer. Whether she blocks or deflects is the shared rule (see `bossai/README.md`, "Blocking and deflecting your attacks"): every block within 1 s of the last raises her deflect chance by 50%, so the third hit of a string is always deflected. She deflects thrusts at once, and an attack during the first moments of a special recoil gets `a3103` instead.

<div class="bossai" data-boss="c5090" data-chart="kengeki"></div>

## ⚡ Interrupts

These cut into the action she's doing, triggered by timing windows in her animations or by something you do. The first branch is the end of the wire leaps: late in combo C's needle leap (`a3010`), the somersault onto the wires (`a3015`, `a3022`).

<div class="bossai" data-boss="c5090" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. Defined but unreachable acts are left out: A13, A17, A26, A27, A29, A34, A40, K7, K8, K11, and the phantom commands (A35, A36: `a3028`/`a3029`), which would have told the phantoms to attack or hold.

## 🗺️ Map events: outside the AI script

- **Two enemies, one boss.** The first bar is entity 1000800 (NpcParam 50900000). When its health bars run out, the event disables it and enables 1000810 (NpcParam 50900001, with the second-bar SpEffect 200051 and animation group `a100_`), on top of the Buddha statue. Her AI stays off until you walk into area 1002830; she then jumps down (A38).
- **Phantoms.** Eight phantoms come out while her illusion is on and each comes back 4 to 5 s after you kill it. When all eight are dead at once, the event sets an AI command that keeps her from ending the illusion; it clears as soon as one is back. When her last bar is gone, the event kills them.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, K10, a3240) in the heading. %%

### 🖌️ A1 Needle-and-kick rush

### 🖌️ A2 Somersault onto the wires → needles

### 🖌️ A3 Combo A

### 🖌️ A4 Combo B

### 🖌️ A5 Onto the wires → dive → spin kick

### 🖌️ A6 Backstep needle throw

### 🖌️ A7 Illusion

### 🖌️ A8 Butterfly change

### 🈲 A9 Perilous low slash → somersault

### 🖌️ A10 Combo C

### 🖌️ A11 Backstep → illusion

### 🖌️ A12 Spread needles

### 🖌️ A14 Backstep → butterfly change

### 🖌️ A15 Onto the wires → needles

### 🈲 A16 Wire drop throw

### 🖌️ A18 Needle → lunging slash

### 🖌️ A19 Zigzag wire leaps

### 🖌️ A20 Approach

### 🖌️ A21 Turn

### 🖌️ A22 Sidestep

### 🖌️ A23 Strafe

### 🖌️ A24 Backstep

### 🖌️ A25 Back away

### 🖌️ A28 Stay near you

### 🖌️ A30 Along the wires

### 🖌️ A32 Onto the wires

### 🖌️ A37 Wire stomp

### 🖌️ A38 Drop from the Buddha

### 🖌️ A41 Leap up

### 🖌️ A42 Leap back

### 🖌️ A43 Needles from the wires

### 🖌️ A45 Roundhouse kick

### 🎇 K1 Backstep needle throw

### 🎇 K2 Roundhouse kick

### 🎇 K3 Spinning back kick

### 🎇 K4 Perilous low slash

### 🎇 K5 Three-hit combo

### 🎇 K6 Onto the wires → needle lunge

### 🎇 K9 Backstep → wire stomp

### 🎇 K10 Back kick → combo B

### 🈲 a3240 Wire drop throw

### 🖌️ a3200 Needles from the wires

### 🖌️ a3230 Dive

### 🖌️ a3220 Leap back

### 🖌️ a3210 Leap off

### 🖌️ a3250 Leap away

### 🖌️ a3022 Somersault onto the wires

### 🖌️ a3008 Combo C

### 🖌️ a3032 Zigzag wire leaps

### 🖌️ a5201 Backstep

### 🖌️ a3100 Block

### 🖌️ a3102 Block on the wires
