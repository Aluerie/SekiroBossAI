---
banner: "[[doc-image46.webp]]"
banner_y: 50
cssclasses:
  - boss-index
hide:
  - navigation
  - toc
---

# 🧠 Sekiro Boss AI

How Sekiro's bosses and minibosses pick their moves, read from the game's own files: their decompiled AI scripts, their animation timelines and the maps' event scripts. Each page charts one fight: first at a glance, then with a card for each move, most of them with a short clip.

## ⚔️ Memories

In the order of the Mortal Journey gauntlet, then the two memories it leaves out.

- [[Gyoubu Oniwa|🏇 Gyoubu Oniwa]]
- [[Lady Butterfly|🦋 Lady Butterfly]]
- [[Genichiro|⚡ Genichiro Ashina]]
- [[Guardian Ape|🦧 Guardian Ape and Headless Ape]]
- [[Corrupted Monk|🛖 Corrupted Monk]]
- [[Great Shinobi Owl|🦉 Great Shinobi Owl]]
- [[Ape Duo|🦍 Headless Ape and the Brown ape]]
- [[Emma|💃 Emma]]
- [[Fire Isshin|🔥 Isshin Ashina]]
- [[Owl Father|🪶 Owl (Father)]]
- [[Demon of Hatred|😈 Demon of Hatred]]
- [[Sword Saint Isshin|🌾 Isshin, the Sword Saint]]
- [[Inner Genichiro|⚡ Inner Genichiro]]
- [[Inner Father|🪶 Inner Father]]
- [[Inner Isshin|🌾 Inner Isshin]]
- [[Folding Screen Monkeys|🙈 Folding Screen Monkeys]]
- [[Divine Dragon|🐉 Divine Dragon]]

## 👹 Minibosses

In the order an all-bosses run meets them.

- [[Generals|🪖 Generals]]
- [[Chained Ogre|👹 Chained Ogre]]
- [[Enshin of Misen|🎯 Enshin of Misen]]
- [[Drunkards|🍺 Drunkards]]
- [[Bulls|🐂 Blazing Bull and Sakura Bull]]
- [[Armored Warrior|🛡️ Armored Warrior]]
- [[Long-arm Centipede|🐛 Long-arm Centipede]]
- [[Ashina Elite|🗡️ Ashina Elite]]
- [[Snake Eyes|🐍 Snake Eyes]]
- [[Headless|👻 Headless]]
- [[Mist Noble|🌫️ Mist Noble]]
- [[O'Rin|💧 O'Rin of the Water]]
- [[Lone Shadows|🥷 Lone Shadows]]
- [[Underwater Headless|🤿 Underwater Headless]]
- [[Seven Spears|🍡 Seven Spears]]
- [[Shichimen Warrior|🔮 Shichimen Warrior]]
- [[Okami Leader Shizu|🌸 Okami Leader Shizu]]

## 📖 Reading a chart

Each pink hexagon is a condition the script checks; down the left, the first one that matches wins. Dashed boxes are a weighted roll: a bigger weight means a higher chance, and a move on cooldown drops to weight 1, so it only comes when little else is in the roll; a <span class="c-red">hard</span> one takes it out.

- Red border, <span class="c-red">Perilous</span>: perilous attack.
- <span class="c-blue">2nd bar</span>: second health bar only.
- Blue card, <span class="c-orange">Kengeki</span>: counters after you deflect the boss.
- ↻: recoils when deflected, which starts Kengeki.
- Teal card: movement, no attack.

## 🔗 See also

- [Sekiro Notes](https://aluerie.github.io/SekiroNotes/): guides for the same bosses, each linking to its page here.
- [Source on GitHub](https://github.com/Aluerie/SekiroBossAI): the scripts that read the game files and draw these charts.
