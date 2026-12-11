---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🥷 Lone Shadows

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the four [Lone Shadows](https://aluerie.github.io/SekiroNotes/guides/minibosses/lone-shadows/) mini-bosses pick their next move, read from their decompiled AI script (`147000_battle.lua`) and their animation timelines. They don't have copies of one script: all four run the very same one, and so does every ordinary Lone Shadow. What sets them apart is a few flags on each enemy, and a couple of branches that check which one is running the script.

Their health bars read Lone Shadow Masanaga the Spear-Bearer (both fights), Lone Shadow Vilehand and Lone Shadow Longswordsman. The game's text has a fifth name, Lone Shadow Masanari the Fellblade, that no fight shows: probably a cut boss.

| | Moveset | Own branches | First action | HP / posture |
|---|---|---|---|---|
| Masanaga the Spear-Bearer, Hirata Estate | kicks | none | whistles for his three hounds (A20) | 1913 / 540 |
| Masanaga the Spear-Bearer, Ashina Castle | poison hand | when you're right above or below him (A37) | eats a candy on his second bar (A43) | 1917 / 540 |
| Vilehand, Ashina Castle | poison hand | surrounds you 19% of the time when told | none | 1913 / 540 |
| Longswordsman, Ashina Reservoir | kicks | when you're above or below him, in the normal choice and in Kengeki | none | 1433 / 480 |

- **Kick style** (SpEffect 5022) keeps the kicks: the heel drop on you when you are knocked down, and the perilous thrust kick after K4.
- **Poison hand** (SpEffect 5021) adds the poison-hand moves (A17, A33, A35, K22), swaps the end of A1 and A4 for a poison-hand strike, and comes with poison immunity.
- **Mini-boss** (SpEffect 5023, all four): the poison-hand ones get A3, A16 and A42 back, which plain poison-hand Lone Shadows lose; they all punish items, follow up when an attack ends (5029), and stop throwing kunai while you hold up the Loaded Umbrella.
- **Vilehand's partner** (think row 14701003) is an ordinary kick-style Lone Shadow (1117 HP): no mini-boss flag, and he surrounds you 39% of the time when told.

## 🔎 At a glance

The charts below at a glance, each small enough for one screen: every roll's moves, with their share of it. Click a move for its card.

**Picking a normal action**

<div class="bossai" data-boss="c1470" data-chart="choice" data-tldr></div>

**Kengeki: after a deflect**

<div class="bossai" data-boss="c1470" data-chart="kengeki" data-tldr></div>

## 🗺️ What the map events add

The map's event scripts set up each fight around the AI:

- **Hirata Masanaga's hounds.** Three Lone Shadow Hounds (78 HP) wait hidden. When he enters combat the event marks him as calling them (3147110) and sends them in, jumping in one after another; when all three are down it marks him again and brings them back, twice, then never again (3147112). The AI answers the mark with the whistle (A20). He carries the "allies spawned" flag (3147111) from the start, though, and that's what the event waits for, so going by the files the hounds come whether or not the whistle plays out.
- **Wandering off.** Hirata Masanaga and Castle Masanaga each walk a set route once you step into a marked area near them.
- **The Longswordsman starts out as someone you can talk to:** his AI stays off, and he can't be thrown or take posture damage, until you hit him or walk into his area.
- **Vilehand's partner** is made to target you once you come within 20 m.
- **Ordering a dog first** (A19 as a first action) is for an ordinary Lone Shadow with a hound at Ashina Castle, during the invasion, not for the bosses.
- The four bosses only get "surround" or "watch" roles if their think row allows it: Vilehand and his partner don't, so for them the group rung never fires.

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- Blue card, <span class="c-orange">Kengeki</span>: his counters after a deflect.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🌳 Picking a normal action

Checked every time his previous action ends, top to bottom. Moves marked "only if poison hand" are in the roll for Vilehand and Castle Masanaga only.

<div class="bossai" data-boss="c1470" data-chart="choice"></div>

## ➕ Added to every roll

After the roll above is set up, these change it, whichever branch it came from.

<div class="bossai" data-boss="c1470" data-chart="extras"></div>

Then some moves drop out: the backsteps (A24, A25) for a few seconds after one, any move without room for it, A42 in the map area 1112250, and the kunai while you hold up the Loaded Umbrella.

## 🎇 Kengeki: after a deflect

This check runs before the normal choice. He counters both when you deflect him and when he deflects you.

<div class="bossai" id="kengeki" data-boss="c1470" data-chart="kengeki"></div>

## ⚡ Interrupts: mid-action branches

These cut into the action he's doing, triggered by timing windows in his animations or by something you do.

<div class="bossai" data-boss="c1470" data-chart="interrupts"></div>

Weights and cooldowns are the script's raw numbers. "Second bar" assumes the script's deathblow counter counts the deathblows he has left, which is how other bosses' scripts use it. Which boss runs which think row comes from the map files. Defined but unreachable acts and cut attacks are left out.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A37, K36, a3046) in the heading. %%

### 🖌️ A1 Double slash

### 🖌️ A2 Rush → slash-through → sweep

### 🖌️ A3 Upward kick → figure-eight slash

### 🖌️ A4 Roundhouse → jump kick

### 🖌️ A6 Jumping heel drop

### 🖌️ A8 Somersault kick

### 🖌️ A11 Figure-eight slash

### 🖌️ A13 Figure-eight slash, slower

### 🖌️ A16 Slash → kick

### 🖌️ A17 Poison-hand stance

### 🖌️ A19 Orders his dog

### 🖌️ A20 Calls for help

### 🖌️ A30 Kunai

### 🖌️ A32 Slash back → dog whistle

### 🖌️ A33 Poison-hand combo

### 🖌️ A35 Slash → poison-hand combo

### 🖌️ A37 Upward kick → figure-eight slash, up close

### 🖌️ A40 Catches his breath

### 🈲 A42 Two kicks → thrust kick

### 🖌️ A43 Eats a candy

### 🎇 K2 Roundhouse kick

### 🎇 K3 Horizontal slash

### 🎇 K4 Upward slash (→ thrust kick)

### 🎇 K5 Slash → roundhouse

### 🎇 K6 Kick rush

### 🎇 K10 Hop back → jump kick

### 🎇 K11 Upward kick → thrust kick

### 🎇 K18 Figure-eight slash

### 🎇 K22 Poison-hand combo

### 🎇 K40 Heel drop → sweep
