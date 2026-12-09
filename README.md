# 🏯 SekiroNotes

Personal Sekiro knowledge base: boss guides, mechanics, challenge-run tips and a bank of great runs. It's written in [Obsidian](https://obsidian.md) and published as a website with [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/).

## 🗂️ Layout

| Path | What |
|---|---|
| `docs/` | The Obsidian vault and the website content |
| `docs/.obsidian/snippets/sekiro.css` | Shared styles: link colours, highlights, table tints |
| `docs/assets/attachments/` | Screenshots (Obsidian pastes go here) |
| `docs/assets/doc/` | Images imported from the Google Doc |
| `docs/assets/clips/` | Short video clips |
| `docs/**/.nav.yml` | Page order in the website navigation |
| `docs/_drafts/` | Work in progress, not published |
| `docs/_templates/` | Obsidian templates, not published |
| `mkdocs.yml` | Website settings: theme, colours, plugins |
| `website/hooks/obsidian.py` | Converts Obsidian syntax for the website |
| `website/overrides/` | Theme override that draws page banners |
| `website/import_gdoc/` | One-off Google Docs importer |
| `gamedata/` | Readers for Sekiro's game files (archives, params, animation timelines). Game and tool paths are in `paths.py` |
| `bossai/` | Reads a boss's AI from the game files and charts how it picks moves |
| `clips/` | Cuts boss move clips out of recordings for the flowchart cards; they are hosted in the [SekiroClips](https://github.com/Aluerie/SekiroClips) repo |
| `routing/` | Calculator for the fastest All Unique Bosses route |
| `private/` | Personal files, not committed (the Google Docs export) |
| `TODO.md` | Open tasks for this repo |

## 📝 Writing in Obsidian

1. Install Obsidian: `winget install Obsidian.Obsidian`
2. **Open folder as vault** and pick `docs/`.
3. Settings → Community plugins → turn on community plugins, then install:
   - **Supercharged Links**: in its settings, add `type` under *Target Attributes for styled links*. This colours boss and mechanic links.
   - **Image Converter** (optional): converts pasted screenshots to WebP.
   - **Pixel Banner** (optional): shows the `banner:` cover image at the top of notes, like the website does.
4. Settings → Core plugins → enable **Templates**. The template folder is already set to `_templates`.

See `docs/Meta/Formatting Cheatsheet.md` for all supported formatting.

## 👀 Local preview

```sh
uv sync
uv run mkdocs serve
```

Then open <http://127.0.0.1:8000>. The page reloads on every save, and drafts are visible here. Boss move clips play from the local SekiroClips folder, so new ones show up before they are pushed.

## 📥 Importing from Google Docs

`website/import_gdoc/import_gdoc.py` converts the Google Docs .docx export into the vault. It keeps text colours, coloured table cells and highlights, splits the doc into pages following its tabs, and converts images to WebP.

```sh
uv sync --group gdoc   # also needs ffmpeg on PATH
uv run website/import_gdoc/import_gdoc.py "private/export.docx"
```

> [!warning]
> Re-running it **overwrites** every imported page. Once you edit notes in Obsidian, the vault is the source of truth.

## 🚀 Publishing

Every push to `main` builds and deploys the site to GitHub Pages via `.github/workflows/deploy.yml`.

One-time setup: create the GitHub repo, push, and set the repo's **Settings → Pages → Source** to **GitHub Actions**.

Boss move clips are published separately, to the SekiroClips repo: see [`clips/README.md`](clips/README.md).
