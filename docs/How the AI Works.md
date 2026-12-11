---
hide:
  - navigation
---

# ⚙️ How the AI works

Every Sekiro boss runs a Lua script that picks his moves. The scripts share one shape, so once you know it, every boss page reads the same way.

## 🔁 The loop

The script decides only **between actions**: each time his last action ends, it runs `Activate` and picks the next one. Nothing in that pick sees what you are doing in the middle of his combo; it looks at the moment it runs.

`Activate` is a ladder of checks, top to bottom, and the first that matches decides. The top rungs are special cases: right after you deflect him (Kengeki), the intro, you dead or resurrecting, map-event commands. The bottom rung is the normal choice, usually split by distance and by which side of him you are on, ending in a weighted roll.

## 🎲 Rolls and cooldowns

A roll gives each move a weight; the chance of a move is its weight over the total. Cooldowns change weights:

- **Soft cooldown**, almost every one: a recent move drops to weight 1. It all but disappears next to weights of 100, but when everything else in the roll is 0 it comes every time.
- **Hard cooldown**: weight 0, the move can't be picked. Only a handful of moves use one (the headless Guardian Ape's screams, the Sword Saint's double light wave).
- **Timer locks** work like hard cooldowns: a move starts a timer, and another move stays out of the roll until it runs out. Many of the waits the scripts really enforce are these: Genichiro's seven-hit rush, Tomoe's Mortal Blades.
- **Boosts**, rare: a move's weight goes *up* for a while after an animation. Lady Butterfly's moves after her leap back are one.

## ✂️ Combos that stop early

A combo is a chain of animations, and each link can check range: `a3001 ≤3.3 m · front` on a card means the next animation only comes if you are that close and in front of him as `a3001` ends. Out of range, the combo stops and he picks again, which is why backing off can cut a string short. **An attack that hits you keeps the combo going**, in range or not.

## 🎇 Kengeki

After you deflect a hit that makes him *recoil*, `Kengeki_Activate` runs before the normal choice and picks a counter by how he recoiled (normal or strong) and how far you are. Attacks that don't recoil him skip it.

## ⚡ Interrupts

`Interrupt` runs during an action. Animations add signal SpEffects at set moments; when one is up and a condition holds, the script cuts the action into another one: a drift-turn that ends in a sweep or a lunge by distance, a grab when a pass touches you. Things you do trigger them too: using an item, throwing a shuriken, stepping into an area around him.

## 🛡️ Blocking your attacks

When you attack in front of him, he answers with a block or a deflect. Most bosses deflect if a roll of 1–100 is at most *(blocks in a row) × 50*: the first hit of a string is blocked, the second deflected half the time, the third always. A gap of over a second starts the count again. Thrusts are deflected or blocked by a fixed rule each boss starts with.

## 🗺️ Map events

The AI only picks moves. The map's event script changes the boss from outside: immortality between bars, stagger sizes that step up at an HP share, AI swaps between phases, getting him unstuck from terrain. Each page has a section for what its map events add.

## ⛏️ How this was read

- **AI scripts**: unpacked from the game's archives with UXM, decompiled with DSLuaDecompiler. The functions the scripts call come from [ERAiAPI](https://eladidu.github.io/readable-ds-lua/), a reconstruction of Elden Ring's AI, which uses the same engine.
- **Animations**: the TAE timelines, read with DSAnimStudio's Sekiro template: hit windows, combo windows, SpEffects.
- **Map events**: decoded with DarkScript3's instruction definitions.
- **Params**: stats, attacks and SpEffects, read with Smithbox's field layouts and its community row names.
- **Checked in game**: SekiroTool's animation logs, and the move clips on the cards.

The scripts that do this, and notes on reading the files, are on [GitHub](https://github.com/Aluerie/SekiroBossAI/tree/main/bossai).
