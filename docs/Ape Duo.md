---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🦍 Headless Ape and the Brown ape

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the [Headless Ape and the Brown ape](https://aluerie.github.io/SekiroNotes/guides/memories/duo-ape-p2/) (Ashina Depths) fight together, read from their decompiled AI scripts, their animation timelines and the map's event script.

- **The Headless Ape** (NpcParam 51000100: 2240 HP, 750 posture) runs `510010_battle.lua`, the same script as the Sunken Valley ape after he loses his head. His charts are on [[Guardian Ape#💀 Headless: picking a normal action|the Guardian Ape's page]]; this page lists what changes here.
- **The Brown ape** (the game calls her the bride, 嫁猿; NpcParam 51000010: 1600 HP, 480 posture) runs `510001_battle.lua`. It's a copy of the Guardian Ape's first-bar script with the same moves and act numbers (BA here), but a new, much shorter choice: most of her attacks are answers to his moves.
- **They give each other orders.** Many of his moves send a "bride command" SpEffect (嫁猿命令用, 3510900 to 3510905) at a set moment, and her interrupts answer it. Two of her moves send commands back, which make him hold back and then attack again.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Teal card: movement, no attack.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

<div class="bossai" data-boss="c5100" data-chart="choice3" data-tldr></div>

## 🗺️ How the fight runs

From the map's event script (`m17_00_00_00`):

1. **He's alone at first.** He waits (a21005) until you enter area 1702870, then rises into a20005 with his AI on; his health bar shows 2 s later.
2. **She arrives for his last bar.** Once he's down to one health bar, the event sends him AI command 10: he walks to point 1702871. There, command 11 makes him howl (a100_3018). 3 s later she drops in (a20020: lands at 1.63 s, sweeps at 3.87 s, slams at 4.50 s), and 2 s after that he goes back to his normal choice. Each is made the other's event target, which is how they watch each other's moves.
3. **Event message 10 from you.** Each time you send it, the event makes her play 20200 and you 710203. The Sunken Valley ape gets the same pair when you send it with his bars at 0, which points to a deathblow.
4. **His death ends the fight.** His death animation (a100_12090) sends 5035 at 7.60 s: she gets AI command 10 and turns to him (BA20). At 9.50 s (message 30) the boss counts as defeated, and the event changes the team of him, her and his centipede (1700851).

## 🤝 How they work together

His moves send her orders (3510900 to 3510905 are on him, and her script watches them through her event target):

| His move | Sends | She answers |
|---|---|---|
| Scream (SA6, a3007) at 3.43 s; short scream (SK11, a3050) at 1.27 s | 3510904 | Runs to 5 m: drumming rush (a3019 → a3020), then sweep and hop back (BA2) |
| Sword slam or thrust (end of SA1); leap sweep (SA4, SA41) at 2.43 s; dive (SA10) at 2.03 s; slide-cut Kengeki (SK8) at 1.00 s; his a100_8010 stagger | 3510905 | 80%: runs to 5 m and uppercuts (a3006); 20%: leaps on you from up to 25 m (a3007) |
| Slide cut (SA7) at 0.63 s; writhing (SA9) at 1.37 s; your deflect knocking him into a recoil (a100_8600–8603) at 0.63 s | 3510902 | a3029, at most once every 8 s |
| a100_8605 at 1.97 s (his script never plays it) | 3510903 | Leaps on you (a3007) |
| His sword slam or thrust, scream, leap sweep and dive hold 3510900 the whole time | 3510900 | She keeps circling instead of attacking (BA43) |

Her moves send two orders back:

- **Her drumming rush** (a3019) sends 3510900 at its start: he **holds back** for up to 14 s, circling, side-spinning and leaping away, and walks back to her if she's 10 m+ away.
- **Her hop back** (a3023, the end of BA2) sends 3510901: he stops holding back and re-plans at once.

So the loop is: he screams, she rushes in while he backs off, she sweeps and hops back, and he attacks again. If she dies, he stops holding back too.

## 💀 What changes for the Headless Ape here

- **His own branches.** His NpcParam row adds SpEffect 5021. At 10–20 m it adds the leap sweep into a slam (SA41). At 3–10 m he gets SA40 (writhing into a slam) and SA41 instead of SA4 and SA9.
- **Holding back,** above. Deathblowing her (SpEffect 110030 on you) also makes him hold back.
- **No water event** (the Sunken Valley's AI command 20) and **no stagger flipping**: he has medium staggers (5305) for the whole fight.

## 🐒 The Brown ape: picking a normal action

Checked every time her previous action ends, top to bottom. She has no Kengeki: none of her hits recoil when deflected, and the counters her script names aren't among her animations.

<div class="bossai" data-boss="c5100" data-chart="choice3"></div>

## 📣 The Brown ape: answering his orders

Her interrupts, apart from a firecracker: unlike the Guardian Ape's first bar, she slams you out of the very first one.

<div class="bossai" data-boss="c5100" data-chart="orders"></div>

## 🤕 Her staggers

Like the Guardian Ape's first bar, a map event (11705886) steps her stagger size small → medium → large → small on event messages 70, 80 and 90: see [[Guardian Ape#🤕 Staggers|the table there]].

Weights and cooldowns are the script's raw numbers. a3012, a3018 and a3029 have no hitbox in their timelines, so their cards say only what the files show.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (BA2, a3019) in the heading. %%

### 🖌️ BA2 Sweep → hop back

### 🖌️ BA11 Sweep

### 🖌️ BA20 Turns to him

### 🖌️ BA21 Back to him

### 🖌️ BA27 Back off

### 🖌️ BA39 Back off

### 🖌️ BA41 Turn

### 🖌️ BA42 Side spin

### 🖌️ BA43 Circle, circle, attack

### 🖌️ BA44 Leap back

### 🖌️ a3019 Drumming rush

### 🖌️ a3006 Uppercut

### 🖌️ a3007 Leaping attack

### 🖌️ a3029 No hit

### 🖌️ a5201 Backstep

### 🖌️ a3031 Firecracker counter
