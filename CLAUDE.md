# 🏯 SekiroNotes

Obsidian vault in `docs/`, published with Material for MkDocs. `website/hooks/obsidian.py` translates Obsidian syntax for the website. Content was imported from a Google Doc with `website/import_gdoc/import_gdoc.py`; the vault is now the source of truth, so don't re-run the importer over edited notes.

## ✍️ Writing conventions

- Only use syntax that renders in both Obsidian and MkDocs: wikilinks, `![[embeds]]`, `> [!callouts]`, `==highlight==` or `<mark>`, `%% comments %%`, inline `<span class="...">`, HTML tables. Don't use MkDocs-only syntax (`!!!` admonitions, `===` content tabs).
- Pages can have frontmatter `type:` (`boss`, `miniboss`, `mechanic`, `item`), which drives link colour and icon.
- Pages in a section share that section's cover as `banner: "[[doc-imageN.webp]]"` plus `banner_y:` (crop position in %). New pages should copy them from a sibling page.
- Open tasks are tracked in `TODO.md`.
- The author's emoji prefixes carry meaning (🪪 boss, ⚔️ combat art, 🍭 consumable, 🪣 skill, 🪚 prosthetic, 🟢 player move, 🖌️/🈲 enemy act, 🎇 kengeki). Keep them.
- Text colour classes: meaning aliases `boss`, `art`, `act`, `kengeki`, `consumable`, `skill`, `prosthetic`, `move`, `status`; colour names `c-red`, `c-orange`, … (full list in the CSS). Highlight classes: `perilous`, `safe`, `punish`, `dim`.
- Coloured table cells: `<td style="--bg:#fff2cc">`.
- Headings start with an emoji. Heading links must include it: `[[iFrames#🥐 Mystery]]`.
- Styles live only in `docs/.obsidian/snippets/sekiro.css`, which is published as `assets/sekiro.css`.
- Page order in the navigation comes from `.nav.yml` files; add new pages there.
- Large videos go on YouTube; only short clips go in `docs/assets/clips/`.

## 🔧 Checking changes

- `NO_MKDOCS_2_WARNING=1 uv run mkdocs build` must finish without warnings. Broken wikilinks and images are reported as warnings.
- Python: `uv run ruff check`, `uv run ruff format --check` and `uv run ty check` must pass. Dependencies live in `pyproject.toml` (`uv add`, groups `dev` and `gdoc`), locked in `uv.lock`.

## 🧠 Boss AI

`python -m bossai cXXXX` extracts a boss's decompiled AI scripts, attacks and animation timelines into `bossai/out/cXXXX-Name/` (e.g. `c5080-Gyoubu-Oniwa`, named by `gamedata.names.chr_folder`), which is committed together with a hand-written `README.md` summing up that boss's AI. `bossai/README.md` explains how to read them; charts are drawn on the website from `docs/assets/bossai/cXXXX.json` (see "Charts on the website" in that README). Shared game-file readers live in `gamedata/`, with all game and tool paths in `gamedata/paths.py`.

## 🎞️ Boss clips

`python -m clips` cuts boss move clips for the flowchart cards out of OBS recordings, timed by SekiroTool's animation logs, and publishes them to the separate SekiroClips repo (GitHub Pages). `clips/README.md` has the workflow.
