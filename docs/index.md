---
banner: "[[doc-image46.webp]]"
banner_y: 50
---

# 🧠 Sekiro Boss AI

How Sekiro's bosses and minibosses pick their moves, read from the game's own files: their decompiled AI scripts, their animation timelines and the maps' event scripts. Every page charts one fight, with a card for each move, and most cards play a short clip of it.

## 📖 Reading a chart

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: second health bar only.
- Blue card, <span class="c-orange">Kengeki</span>: counters after you deflect the boss.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

Every page explains what is special about its fight below its charts.

## 🔗 See also

- [Sekiro Notes](https://aluerie.github.io/SekiroNotes/): guides for the same bosses, each linking to its page here.
- [Source on GitHub](https://github.com/Aluerie/SekiroBossAI): the scripts that read the game files and draw these charts.
