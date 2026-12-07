# 🎞️ Boss clips

Short video clips of a boss's moves, shown on the cards of its [boss AI flowchart](../bossai/README.md#-charts-on-the-website): a card with a clip gets a **▶ clip** button that plays it inside the card.

The clips are cut out of screen recordings using an animation log. The log says when the boss started each animation and which act it was in, so every move is cut to the frame without any manual trimming.

## 🧰 Setup

- **SekiroTool** built from the `current-animation` branch of [Aluerie/SekiroTool](https://github.com/Aluerie/SekiroTool). It adds a **Log Animations** checkbox to the Target tab, which writes `%AppData%\SekiroTool\AnimationLogs\<time>.csv`: one row per animation the locked-on enemy starts, with the act it chose.
- **OBS** recording to `D:\recordings`, with **Tools → WebSocket Server Settings → Enable WebSocket server** on. Put the server password in `~\.obs-websocket-password` (only the password, one line); it never goes in the repo.
- **ffmpeg** on the `PATH`. With an NVIDIA GPU it decodes the recordings on the GPU, about 3× faster.
- `uv sync --group clips`.

All paths are in [`gamedata/paths.py`](../gamedata/paths.py).

## 🎬 Recording

1. Start the fight, lock on to the boss, and tick **Log Animations** in SekiroTool's Target tab.
2. `uv run python -m clips record` starts an OBS recording; press Enter to stop it. It also writes `<video>.sync.json` next to the video, which lines the video's time up with the log's.
3. Use SekiroTool's **Force Act** to make the boss do each move a few times, rare ones included. Turn off any overlays first: they end up in the clips.

Only recordings made with `clips record` are used: one started from OBS itself has no `.sync.json`.

## ✂️ Cutting and picking

```
uv run python -m clips cut c5080
```

This cuts every logged move that has a recording into `D:\recordings\clips\c5080\`:

- `A37\`, `K36\`: one clip per take of a card, from its first animation to the end of its last one (`a3082 → a3083 → a3084`), plus its recovery.
- `a3082\`: one clip per take of a single animation, for timing.

Each clip has a `.webp` still next to it. `takes.json` lists every take ever cut, so a clip you delete stays deleted (`--redo` cuts everything again).

Then it writes `picks.json`, the best take of each card: one that wasn't interrupted by a stagger, wasn't cut off, and shows the most of the card's animations, newest first. Watch the picks; if one is bad, delete its `.mp4` and pick again:

```
uv run python -m clips pick c5080
```

## 🚀 Publishing

```
uv run python -m clips publish c5080
```

```
uv run python -m clips push
```

`publish` encodes each picked card clip small for the web (432p, 60 fps, ~0.1 MB a second) into `D:\CODE\SekiroClips\c5080\`, and writes `docs/assets/bossai/c5080.clips.json`, which tells the chart which cards have a clip. `push` uploads the [SekiroClips](https://github.com/Aluerie/SekiroClips) repo, whose GitHub Pages site serves the clips. That repo keeps one commit, replaced on every push, so re-publishing never makes it grow.

The website shows the new clips once SekiroNotes is deployed too, since it needs the new `.clips.json`.

## 👀 Previewing locally

On `127.0.0.1` the chart loads clips from port 8001 instead of GitHub, so serve the SekiroClips folder next to `mkdocs serve`:

```
uv run python -m http.server 8001 -d D:\CODE\SekiroClips --bind 127.0.0.1
```
