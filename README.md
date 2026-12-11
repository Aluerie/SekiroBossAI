# 🧠 SekiroBossAI

How Sekiro's bosses and minibosses pick their moves, read from the game's own files and charted on a website: <https://aluerie.github.io/SekiroBossAI/>.

Personal boss guides live in [SekiroNotes](https://github.com/Aluerie/SekiroNotes), and link here for each boss's AI. The move clips on the chart cards are hosted in [SekiroClips](https://github.com/Aluerie/SekiroClips).

## 🗂️ Layout

| Path | What |
|---|---|
| `gamedata/` | Readers for Sekiro's game files (archives, params, maps, event scripts, animation timelines). Game and tool paths are in `paths.py` |
| `bossai/` | Reads a boss's AI from the game files into `bossai/out/`. [`bossai/README.md`](bossai/README.md) explains the output and the charts |
| `clips/` | Cuts boss move clips out of recordings for the chart cards. See [`clips/README.md`](clips/README.md) |
| `docs/` | The Obsidian vault and the website content: one page per fight |
| `docs/assets/bossai/` | Chart data (`cXXXX.json`, plus generated names, range checks, hit timings, stats and clips) and the script that draws it (`bossai.js`) |
| `docs/.obsidian/snippets/sekiro.css` | Styles, shared by Obsidian and the website |
| `mkdocs.yml` | Website settings |
| `website/hooks/` | `obsidian.py` converts Obsidian syntax; `bossai.py` puts the charts' moves in the search index; `clips.py` serves local clips during `mkdocs serve` |
| `website/overrides/` | Theme override that draws page banners |
| `TODO.md` | Open tasks |

## 👀 Local preview

```sh
uv sync
uv run mkdocs serve
```

Then open <http://127.0.0.1:8000>. Boss move clips play from the local SekiroClips checkout (`D:\CODE\SekiroClips`), so new ones show up before they are pushed.

## 🚀 Publishing

Every push to `main` builds and deploys the site to GitHub Pages via `.github/workflows/deploy.yml`. Clips are published separately, to the SekiroClips repo: see [`clips/README.md`](clips/README.md).

## 📦 Using `gamedata` elsewhere

The project installs as a package that holds only `gamedata`, so other repos can read the game files with it:

```sh
uv add --group extract "sekirobossai @ git+https://github.com/Aluerie/SekiroBossAI"
```
