---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🪶 Owl (Father)

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Owl (Father)](https://aluerie.github.io/SekiroNotes/guides/memories/father/) in the Hirata Estate picks his moves, read from his decompiled AI script (`506000_battle.lua`), his bird's (`507000_battle.lua`, model c5070), the map's event script and their animation timelines. The [[Great Shinobi Owl|Great Shinobi]] at Ashina Castle runs another script on the same model; [[Inner Father|Inner Father]] runs a copy of this one with additions.

- **An attack counter.** Almost every attack raises a counter by 5 to 25. At 30 or more he takes a breather: he circles you from 3 m out, or throws firecrackers or backsteps up close. Circling resets it. At 27 or more, after a deflect, he answers with a kick or a backstep.
- **He answers your thrusts with a throw** (a3041, 32 + 208), and your rushing attacks with a special deflect.
- **Explosion slash and shuriken dash slash knock you down** (stagger 10). The explosion slash also burns (104 + 104 fire).
- **His second bar brings his bird.** Its own script and the map's events make it attack in his place and swap places with him (below).

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: second health bar only.
- Blue card, <span class="c-orange">Kengeki</span>: counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c5060" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c5060" data-chart="kengeki" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom. "Attack counter" is the counter above.

<div class="bossai" data-boss="c5060" data-chart="choice"></div>

## 🎇 Kengeki: after a deflect

<span id="kengeki"></span>This runs before the normal choice. Only a few of his attacks make him recoil when you deflect them (↻): his falling slashes and the warp charge slash after a swap with the owl, and his Kengeki slashes K1, K2 and K7. Everything else only makes him flinch, so outside his second bar Kengeki mostly starts from his deflects of your attacks.

<div class="bossai" data-boss="c5060" data-chart="kengeki"></div>

## ⚡ Interrupts

<div class="bossai" data-boss="c5060" data-chart="interrupts"></div>

## 🦉 Second bar: Owl's bird

The owl is a second enemy (entity 1000901, think row 50709000) with 9999 HP that the map's events (`m10_00_00_00`) bring in and move around. How it works:

1. **The phase change.** Your first deathblow plays one of his revive animations (a12000, a12110, a13110, a13510). At 2.83 s it sends event message 20, and the event gives him SpEffect 200051, his second-bar flag. His HP and posture totals change a moment later (SpEffects 275060 and 275061).
2. **The owl comes out (A42).** His first move on the second bar is a backstep. At its 0.73 s he turns invisible and vanishes in a puff (bullet 250600990), and the owl appears where he stood and attacks. Until then he has no Kengeki.
3. **The owl takes over.** After that, whenever one of his attacks ends with his warp signal (3506021: the end of the jump slash, the firecrackers, the curving rush, the explosion slash, the charged downswings and the perilous thrust), the event makes him vanish the same way and sends the owl in. He waits, invisible, until the owl swaps him back in. This can happen once every 20–30 s.
4. **The swap.** Each swoop of the owl has a moment where it swaps with him (SpEffects 3507000–3507002). He appears at the owl's position:
    - **In the air** (the owl's BA7): he drops into a falling slash (a3035, 176, recoils).
    - **On the ground:** he plays a20001, and his next pick is the warp charge slash (A39) from 8 m out, the low falling slash (A37) closer.
5. **The call (A20).** Every 30 s, at 3–12 m, he calls the owl to him: it dives along the ground (perilous, unblockable), and he follows with his perilous thrust.

<div class="bossai" data-boss="c5060" data-chart="bird"></div>

The owl's other acts are copies of these swoops that nothing triggers. It also flags 11005933 when it swaps, which no event reads. The owl's swoops have no hitboxes in its own animation timeline; only the low rush (BA20, 128) and two unused moves do.

## 🗺️ Map events

- **Immortality.** He is immortal until his final deathblow animation (a13700) gives him SpEffect 3506050, which also sends the owl away.
- **The arena.** If the owl leaves the arena, it is warped back to him.

Weights and cooldowns are the script's raw numbers. "Second bar" is SpEffect 200051, which the map's event gives him at the phase change. Defined but unreachable acts are left out: a poison-ball throw (a3030, A34), a throw that blocks healing (a3031, A35), two falling slashes in a row (A49), a lunge (a3041, A50), a charged downswing (a3026, A13) and more.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A17, K8, BA20, a3035) in the heading. %%

### 🖌️ A1 Slash combo

### 🖌️ A3 Zigzag → low dive → charged downswing

### 🖌️ A4 Front kick

### 🖌️ A6 Two shuriken → jump slash

### 🖌️ A7 Firecracker

### 🖌️ A8 Rush slash combo

### 🖌️ A9 Curving rush → explosion slash

### 🖌️ A10 Firecracker → shuriken dash slash

### 🖌️ A11 Zigzag → shuriken → jump slash / dash slash

### 🖌️ A12 Shuriken dash slash

### 🖌️ A15 Rush slash → low sweep → downswing

### 🖌️ A17 Firecracker / zigzag → perilous thrust

### 🖌️ A20 Calls the owl → perilous thrust

### 🖌️ A21 Turn

### 🖌️ A23 Circle

### 🖌️ A24 Backstep → circle

### 🖌️ A26 Wait

### 🖌️ A28 Circle / walk up

### 🖌️ A30 Side backstep

### 🖌️ A31 Sidestep

### 🖌️ A37 Low falling slash

### 🖌️ A39 Warp charge slash

### 🖌️ A40 Crushing throw

### 🖌️ A42 Backstep: the owl takes over

### 🎇 K1 Counter slash

### 🎇 K2 Counter slash

### 🎇 K3 Firecracker

### 🎇 K4 Shoulder bash → explosion slash

### 🎇 K5 Two quick cuts

### 🎇 K6 Slash

### 🎇 K7 Horizontal slash

### 🎇 K8 Turning low sweep

### 🎇 K9 Charged downswing

### 🎇 K11 Charged downswing

### 🎇 K12 Front kick

### 🎇 K13 Low dive slash

### 🎇 K24 Backstep

### 🖌️ a3035 Falling slash

### 🖌️ a3006 Kick-jump

### 🖌️ a3007 Kick-jump → shuriken

### 🖌️ a3034 Thrust follow-up

### 🖌️ a3028 Spinning slash

### 🖌️ a3029 Leaping spinning slash

### 🖌️ a3003 Jump slash

### 🈲 a3041 Mikiri throw

### 🈲 a3040 Crushing throw

### 🦉 BA5 Swoop, wide

### 🦉 BA7 Swoop, airborne

### 🦉 BA8 Swoop from the left

### 🦉 BA9 Swoop from the right

### 🦉 BA12 Rising swoop

### 🦉 BA20 Low rush

### 🦉 BA10 Fly around

### 🦉 BA31 Hover
