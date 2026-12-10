# 📝 TODO

## 🖼️ Moveset diagrams (draw.io)

The boss guides have a "🚛 Moveset Diagram" row that is empty: the diagrams were not part of the Google Docs export.

- [ ] Export each draw.io diagram as PNG. Prefer **PNG with "Include a copy of my diagram"** enabled (`.drawio.png`): it is a normal image but stays editable in draw.io.
- [ ] Put them in `docs/assets/diagrams/`, named after the boss (e.g. `Genichiro.drawio.png`).
- [ ] Embed each one in its boss page's "Moveset Diagram" row.

## 🏷️ Official names

The game's own names (health bars, `item.msgbnd.dcx` → `NPC名.fmg`; `gamedata/names.py` reads them) differ from the nicknames used across the notes.

- [ ] Decide which pages, titles and links should use the official names, e.g. "Fire Isshin" → Isshin Ashina, "Sword Saint Isshin" → Isshin, the Sword Saint, "Bull" → Blazing Bull.
- [ ] Rename them, keeping the nickname where people search for it, and fix the wikilinks.

## ⏱️ Autosplits

Start splits that would misfire are now Position splits around where the boss stands (`route.py`, `positions.csv`). Check them in the next run:

- [ ] Position boxes (8 m): Yamauchi, Tenzen, Juzou 1, Juzou 2, Shizu. Does each fire when the real fight starts, and not when you first see the boss? Tune `BOX` in `route.py`, or give a boss its own spot.
- [ ] Flags never tested: Seven Spears `9202`, Yashariku `9204`, the deathblow kill flags of the memory bosses, and the Reflection flags.
- [ ] Ako's kill split and Sword Saint Isshin's kill split stayed empty in the first All Bosses run, although their flags look right in the event scripts. Find out why.

## 🧮 Routing items

Teach `routing/route.py` the item supply, so a route that runs out of Confetti or Gachiin's Sugar pays for the pick-ups or the backtracking.

- [ ] Confetti: 2 per Headless, 2 per Shichimen, none for O'Rin (her barrier only slows HP damage, and she dies to posture). Never on Demon of Hatred, who has no barrier. Supply: pick-ups, and the merchant after True Monk at 300 each.
- [ ] Gachiin's Sugar needed: Elite 1 stealth deathblow (with both stealth skills), Gun Fort (1–2), Shirahagi's gunner, Mibu nightjars in the evening (2 spots), Juzou 2, Seven Spears 2, Yashariku, Shigekichi.
- [ ] Gachiin's Sugar to save time: Ogre deathblow, Middle Hirata Skip for Enshin (can fail and need a retry), Matsumoto, Front Dojo skip before Genichiro and again for Owl, Folding Screen Monkeys, Shirafuji's first phase, the way to Shizu without Lake Skip. Measure how many seconds each saves.
- [ ] Gachiin's Sugar unsure: Tokujiro, Masanaga 1 (the dogs), Seven Spears 1.
- [ ] Gachiin's Spiritfall after killing Gachiin replaces the pick-ups, which may make Gachiin the best Headless to choose.
- [ ] Check the walking lines in `routing/data/lines.csv` and the guessed walks in it (Ogre → Gyoubu 120 s, Tenzen → Gyoubu 90 s), and the order inside Mibu.

## 🤝 CONTRIBUTING.md

Write a solid `CONTRIBUTING.md` so other people can help:

- [ ] Setup: cloning, Obsidian vault and plugins, local preview with `mkdocs serve`.
- [ ] Writing conventions: page frontmatter (`type`, `tags`, `banner`), emoji prefixes, colour classes, links, callouts. Link to the formatting cheatsheet.
- [ ] Media rules: screenshots as WebP, short clips only, long videos on YouTube, credit other people's runs.
- [ ] Workflow: branch, commit style, pull request, what gets reviewed.
- [ ] How to suggest a fix without git (GitHub issue or editing a file in the browser).
