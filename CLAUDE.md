# 🧠 SekiroBossAI

How Sekiro's bosses pick their moves: scripts that read the game files, and a website that charts them. The site is an Obsidian vault in `docs/`, published with Material for MkDocs; `website/hooks/obsidian.py` translates Obsidian syntax for the website. Personal boss guides live in the sibling repo SekiroNotes (`D:\CODE\SekiroNotes`, <https://aluerie.github.io/SekiroNotes/>), which shares this site's styles and hook.

## ✍️ Writing conventions

- Only use syntax that renders in both Obsidian and MkDocs: wikilinks, `![[embeds]]`, `> [!callouts]`, `==highlight==` or `<mark>`, `%% comments %%`, inline `<span class="...">`, HTML tables. Don't use MkDocs-only syntax (`!!!` admonitions, `===` content tabs).
- Links to SekiroNotes guides are plain URLs (`https://aluerie.github.io/SekiroNotes/guides/memories/gyoubu-oniwa/`): the two vaults can't wikilink each other. The URL is the page's path, lowercased, with spaces as dashes.
- Only the home page has a cover (`banner: "[[doc-image46.webp]]"` plus `banner_y: 50`); boss pages have none, so their charts start higher.
- The author's emoji prefixes carry meaning (🪪 boss, ⚔️ combat art, 🍭 consumable, 🪣 skill, 🪚 prosthetic, 🟢 player move, 🖌️/🈲 enemy act, 🎇 kengeki). Keep them.
- Text colour classes: meaning aliases `boss`, `art`, `act`, `kengeki`, `consumable`, `skill`, `prosthetic`, `move`, `status`; colour names `c-red`, `c-orange`, … (full list in the CSS). Highlight classes: `perilous`, `safe`, `punish`, `dim`.
- Headings start with an emoji. Heading links must include it.
- Styles live only in `docs/.obsidian/snippets/sekiro.css`, which is published as `assets/sekiro.css`. SekiroNotes has its own copy; a fix to shared styles may apply to both.
- Page order in the navigation comes from `docs/.nav.yml`; add new pages there. Memories go in the order of the Reflection of Strength menu (the game's item names 11000–11170); minibosses in the order an all-bosses run meets them.
- A boss page is named after the fight, with no "AI" suffix (`Gyoubu Oniwa.md`, title `# 🏇 Gyoubu Oniwa`). The title's emoji is that boss's icon in the author's LiveSplit splits (`C:\_GAMES\Sekiro Helpers\Sekiro ABMB+E Sword.lss`, Fluent emoji); the home page uses 🧠.
- Every boss page opens with a `## 🔎 At a glance` section: its `choice` charts again with `data-tldr`, drawn small enough for one screen.
- Then a `## 📊 Stats` section: `<div class="bossai-stats" data-chr="c5080">` (optional `data-rows` picks NpcParam rows when a model spans pages), drawn from `docs/assets/bossai/cXXXX.stats.json`, which `python -m bossai.stats` writes.
- A card's text (`"d"`) says what happens, in words. No hit or warning times, no HP damage numbers, no "can't be blocked/deflected": the hit strip shows those.
- A boss's health bars are *phases*: "in phase 2", "the final phase", tags `Phase 2`/`Phase 3`. Say "bar" only for the bar itself ("three bars", "his health bar").
- Every perilous act names its kind in `"pk"` (thrust, sweep, grab, or something else: lightning, scream...); the build warns when one is missing.
- What every page would repeat lives in the Guide pages instead (`How to Read`, `Glossary`, `How the AI Works`, `Game Mechanics`, `Scaling`); boss pages link to `How to Read` under their introduction and list only their own extra card marks.

## 🔧 Checking changes

- `NO_MKDOCS_2_WARNING=1 uv run mkdocs build` must finish without warnings. Broken wikilinks and images are reported as warnings.
- A changed chart: `uv run python -m bossai.tools check cXXXX` must show `missing -; unused -`, and look at it in a browser, since the build doesn't run `bossai.js`: `uv run --with playwright python -m bossai.tools shots <page-slug> --out <folder>` takes the screenshots.
- Python: `uv run ruff check`, `uv run ruff format --check` and `uv run ty check` must pass. Dependencies live in `pyproject.toml` (`uv add`, groups `website`, `clips` and `dev`), locked in `uv.lock`.
- The project is installable only for `gamedata`, which SekiroRouting imports from this repo's git URL. Keep `gamedata` free of imports from `bossai` and `clips`.

## 🧠 Boss AI

`python -m bossai cXXXX` extracts a boss's decompiled AI scripts, attacks and animation timelines into `bossai/out/cXXXX-Name/` (e.g. `c5080-Gyoubu-Oniwa`, named by `gamedata.names.chr_folder`), which is committed together with a hand-written `README.md` summing up that boss's AI. `bossai/README.md` explains how to read them; charts are drawn on the website from `docs/assets/bossai/cXXXX.json` (see "Charts on the website" in that README). Shared game-file readers live in `gamedata/`, with all game and tool paths in `gamedata/paths.py`. Take a chart's weights and follow-ups from the simulator (`bossai.sim`, "Running a script" in `bossai/README.md`) rather than adding them up by hand.

## 🎞️ Boss clips

`python -m clips` cuts boss move clips for the flowchart cards out of OBS recordings, timed by SekiroTool's animation logs, and publishes them to the separate SekiroClips repo (GitHub Pages). `clips/README.md` has the workflow.
