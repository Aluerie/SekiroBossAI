---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🦉 Great Shinobi Owl

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How [Great Shinobi Owl](https://aluerie.github.io/SekiroNotes/guides/memories/owl/) at the top of Ashina Castle picks his moves, read from his decompiled AI script (`506001_battle.lua`), the map's event script and his animation timelines. He shares his model and animations with [[Owl Father|Owl (Father)]], but his script is a different one: its act numbers don't match Father's, so its moves are numbered SA and SK here.

- **Healing block and poison.** His powder throws (SA9, SA11) block your healing. While they're on you he always runs at you, and he stops throwing the powder. While you're poisoned he throws it more (SA9 ×1.5, SA11 ×2). On his second bar, when his kick hits you he throws poison balls (a3030).
- **He answers your thrusts with a throw** (a3041, 32 + 208), and your rushing attacks and shuriken with a special deflect.
- **Begging.** After your first deathblow he kneels and begs, then escapes in smoke (below).
- **Smoke bomb.** On his second bar his favourite Kengeki answer is a smoke bomb (SK8, weight 800 to 1500), but only once every 25 s.
- **Unlike Father, he has no bird and no attack-counter breathers.** His counter only matters after a deflect.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: second health bar only.
- Blue card, <span class="c-orange">Kengeki</span>: counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c5060" data-chart="choiceS" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c5060" data-chart="kengekiS" data-tldr></div>

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom. The approaches are mostly walks (he runs 30% of the time), except while you're blocked from healing and for 2 s after you hit him with a shuriken.

<div class="bossai" data-boss="c5060" data-chart="choiceS"></div>

## 🎇 Kengeki: after a deflect

<span id="kengeki"></span>This runs before the normal choice. Only the third slash of his combo (a3002) and his Kengeki slashes SK1, SK2 and SK7 make him recoil when you deflect them (↻). "Attack counter" goes up with every attack; his side backsteps, SK3 and SK24 reset it.

<div class="bossai" data-boss="c5060" data-chart="kengekiS"></div>

The script also has a branch for an attack counter of 25 or more after you deflect him to his right (SK1 200, SK3 100), but the "22 or more" check above it always catches it first.

## ⚡ Interrupts

<div class="bossai" data-boss="c5060" data-chart="interruptsS"></div>

## 🙏 The begging: his phase change

A map event (`m11_01_00_00`, 11115870) runs it, not the AI:

1. Your first deathblow plays one of his revive animations, which sends event message 20 at 2.83 s.
2. The event hides his health bar, gives him SpEffect 200051 (his second-bar flag) and starts the begging (a20005): he kneels, and at 3.40 s a 0-damage burst staggers you if you are close. Then he loops a21003, with a deathblow marker on him.
3. He ends it with a smoke bomb (a20006–a20008), when:
    - you come within 2 m of him, once 2.5 s have passed,
    - you attack him from any side (not with a deathblow) or hit him with a shuriken,
    - or he has begged six times.
4. The smoke bomb refills his HP for the second bar and changes his HP and posture totals (275061). Its event message 60 brings his health bar back, and his next pick is the healing-block throw (300), SA8 (100) or SA9 (100).

The begging only happens while flag 11110860 is off; the event sets it after the first begging, and after that your first deathblow only gives him SpEffect 200051.

He is immortal until his final deathblow animation (a13700) gives him SpEffect 3506050.

Weights and cooldowns are the script's raw numbers. "Second bar" is SpEffect 200051, which the map's event gives him at the phase change. Defined but unreachable acts are left out: copies of Father's warp attacks (A10, A49), a lunge (a3041, A50), zigzag combos (A32, A33), a charged downswing (a3026, A13 and SK11), and more. The rush slash combo SA8 has no cooldown.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (SA9, SK8, a3030) in the heading. %%

### 🖌️ SA1 Slash combo

### 🖌️ SA2 Shuriken dash slash

### 🖌️ SA4 Front kick

### 🖌️ SA6 Two shuriken → jump slash

### 🖌️ SA8 Rush slash → slash / kick

### 🖌️ SA9 Curving rush → healing-block throw

### 🖌️ SA11 Healing-block throw

### 🖌️ SA14 Posture recovery

### 🖌️ SA21 Turn

### 🖌️ SA28 Circle / walk up

### 🖌️ SA30 Side backstep

### 🖌️ SA40 Crushing throw

### 🎇 SK1 Counter slash

### 🎇 SK2 Counter slash

### 🎇 SK3 Firecracker

### 🎇 SK4 Shoulder bash → explosion slash

### 🎇 SK6 Slash

### 🎇 SK7 Horizontal slash

### 🎇 SK8 Smoke bomb

### 🎇 SK9 Turning low sweep

### 🎇 SK10 Charged downswing

### 🎇 SK12 Front kick

### 🎇 SK24 Backstep

### 🖌️ a3030 Poison balls

### 🖌️ a3007 Kick-jump → shuriken

### 🖌️ a3003 Jump slash

### 🈲 a3041 Mikiri throw

### 🈲 a3040 Crushing throw
