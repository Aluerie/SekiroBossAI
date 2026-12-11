---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🦧 Guardian Ape and Headless Ape

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Guardian Ape](https://aluerie.github.io/SekiroNotes/guides/memories/ape/) (Sunken Valley) picks his moves, read from his decompiled AI scripts and his animation timelines. He runs two scripts:

- `510000_battle.lua` for his first bar.
- `510010_battle.lua` once he's headless. It's the same script the Headless Ape in Ashina Depths runs; that fight, with the Brown ape, is on [[Ape Duo|its own page]]. The headless moves are a separate animation set (`a100_` in the game files), so a3007 here is his scream, not the jump of his first bar. Acts of this script are numbered SA and SK here.

- **His first bar has no Kengeki.** None of his hits make him recoil when deflected, and the counters his script names (a3050 to a3085) aren't among his first-bar animations.
- **Below 60% HP every charge ends in a grab.** His charge (a3026) sends a signal at 1.53 s, and from then on the interrupt swaps whatever follows for the perilous passing grab (a3027).
- **The water.** While you swim or dive, a map event sends him AI command 20: he throws dung from his first bar, and screams from his spot once headless.
- **Firecrackers.** The first one only arms his counter; from the second on, he slams you out of the flinch (a3031) if you're in front of him.
- **Some moves are never picked.** His first-bar script still has a branch for a partner ape and another for behaviour pattern 0 (SpEffect 200050). He has neither, and his dung scatter (a3028, A15), a3029 (A19) and circling (A43) are only weighted there. A perilous leap into the passing grab (a3008, A3) isn't weighted anywhere.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Blue card, <span class="c-orange">Kengeki</span>: counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**First bar: picking a normal action**

<div class="bossai" data-boss="c5100" data-chart="choice1" data-tldr></div>

**Headless: picking a normal action**

<div class="bossai" data-boss="c5100" data-chart="choice2" data-tldr></div>

**Headless: Kengeki**

<div class="bossai" data-boss="c5100" data-chart="kengeki2" data-tldr></div>

## 🔪 Losing his head

The second bar is a map event (11705821), not the AI:

1. Your first deathblow plays a13700, where you cut his neck. At 6.13 s it sends event message 20; his health bar goes away 7.5 s after the cut.
2. 12 s after the message, the event makes him stand up (a20000) and swaps his AI to think row 51000100, the headless script. It also moves his lock-on point and resets him to small staggers.
3. a20000 moves him onto the `a100_` animations, restores his HP, changes his HP and posture totals (275100), makes him immune to poison and stops his burn and firecracker reactions. At 3.80 s it sends message 60, and his health bar comes back.

## 🤕 Staggers

His stagger size isn't fixed: a map event (11705827 on his first bar) steps it through small, medium and large, one step for each event message, always in this order:

| Step | Waits for message | Sent by |
|---|---|---|
| small → medium | 70 | a20010 (at the start) |
| medium → large | 80 | a20011 (start), a20015 / a20016 (0.10 s) |
| large → small | 90 | a20011 (3.90 s), a20015 / a20016 (start), his posture breaks a8300–a8330 (start) |

- **A 240 HP body part** (11705829, first bar only): when it's emptied, he plays a20016, the long flinch, and the part refills. During a posture break it stays at 1 HP instead. a20015 and a20016 send 5027 at about 2.65 s, and a choice made while it lasts is the charge (A48).
- **The Loaded Spear** (11705830) is the only thing that hurts a second, 1 HP part. Breaking it plays a20010 (it starts over each time).
- **Headless**, he starts on small staggers again (event 11705821), and event 11705833 flips small and medium each time a100_8000 or a100_8010 sends message 100.

## 🐒 First bar: picking a normal action

Checked every time his previous action ends, top to bottom. While you're knocked down, A5, A13, A33, A34, A36 and A42 drop to weight 1.

<div class="bossai" data-boss="c5100" data-chart="choice1"></div>

## ⚡ First bar: interrupts

<div class="bossai" data-boss="c5100" data-chart="interrupts1"></div>

## 💀 Headless: picking a normal action

"Holding back" is his partner logic for the Brown ape (Ashina Depths). The Sunken Valley ape has no partner, so for him it only applies while you have SpEffect 110030 ("during deathblow"). The rows marked Ashina Depths and Sunken Valley come from SpEffect 5021, which only the Depths ape has. While you're knocked down, SA22 and SA24 drop to weight 1.

<div class="bossai" data-boss="c5100" data-chart="choice2"></div>

## 🎇 Headless: Kengeki

<span id="kengeki-headless"></span>Every deflect recoil adds 1 to his Kengeki count, and only SK4 and SK7 reset it. So his counters alternate: one by distance, then SK4 or SK7. Their 8 s cooldowns are soft and nothing else is in that roll, so they come even while cooling down.

<div class="bossai" data-boss="c5100" data-chart="kengeki2"></div>

## ⚡ Headless: interrupts

<div class="bossai" data-boss="c5100" data-chart="interrupts2"></div>

Weights and cooldowns are the script's raw numbers. a3018, a3029 and a3064 have no hitbox in their timelines, so their cards say only what the files show.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A7, SK3, a3000) in the heading. %%

### 🖌️ A1 Rush

### 🖌️ A2 Low sweep → uppercut

### 🖌️ A4 Backhands

### 🖌️ A5 Sweep → leap or hop

### 🖌️ A6 a3018

### 🖌️ A7 Drumming rush

### 🖌️ A9 Sweep → flailing fall

### 🖌️ A10 Charge → rush

### 🖌️ A11 Charge → sweep

### 🖌️ A12 Dung throw

### 🖌️ A13 Swipes, watching his back

### 🈲 A14 Grab

### 🖌️ A18 a3018

### 🖌️ A33 Drumming sideways

### 🖌️ A34 Drumming sideways

### 🖌️ A36 Side spin → drumming

### 🖌️ A39 Back off

### 🖌️ A42 Side spin

### 🖌️ A48 Charge

### 🈲 a3027 Passing grab

### 🖌️ a3018 After a charge

### 🖌️ a3015 Leap back → dung throw

### 🖌️ a3031 Firecracker counter

### 🖌️ a20006 Starts the fight

### 🖌️ SA1 Sword cuts → slam or thrust

### 🈲 SA4 Leap → upside-down sweep

### 🖌️ SA5 Advancing cuts

### 🈲 SA6 Scream

### 🈲 SA7 Slide cut

### 🖌️ SA8 Foot slashes

### 🖌️ SA9 Writhing

### 🖌️ SA10 Dive

### 🖌️ SA12 To his spot → scream

### 🖌️ SA21 Turn

### 🖌️ SA22 Side spin

### 🖌️ SA23 Circle

### 🖌️ SA24 Leap back

### 🖌️ SA27 Back off

### 🖌️ SA30 To the Brown ape

### 🖌️ SA40 Writhing → slam

### 🈲 SA41 Upside-down sweep → slam

### 🖌️ a100_3018 Calls the Brown ape

### 🖌️ a100_3016 More writhing

### 🖌️ a100_3012 Dive

### 🎇 SK1 Two cuts

### 🎇 SK2 Slam

### 🎇 SK3 Foot slashes

### 🎇 SK4 Five cuts

### 🎇 SK5 Cut

### 🎇 SK6 Writhing

### 🎇 SK7 Gets up → slam

### 🎇 SK8 Slide cut

### 🎇 SK9 Cut

### 🎇 SK10 a3064

### 🎇 SK11 Short scream
