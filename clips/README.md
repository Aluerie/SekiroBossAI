# 🎞️ Boss clips

Short video clips of a boss's moves, shown on the cards of its [boss AI flowchart](../bossai/README.md#-charts-on-the-website): a card with a clip gets a **▶ clip** button that plays it inside the card.

The clips are cut out of screen recordings using an animation log. The log says when the boss started each animation and which act it was in, so every move is cut to the frame without any manual trimming.

## 🧰 Setup

- **SekiroTool** built from the `current-animation` branch of [Aluerie/SekiroTool](https://github.com/Aluerie/SekiroTool). It adds a **Log Animations** checkbox to the Target tab, which writes `%AppData%\SekiroTool\AnimationLogs\<time>.csv`: one row per animation the locked-on enemy starts, with the enemy and the act it chose. It keeps logging the last enemy locked on after the lock is lost, and stays on through loading screens.
- **OBS** recording to `D:\recordings`, with **Tools → WebSocket Server Settings → Enable WebSocket server** on. Put the server password in `~\.obs-websocket-password` (only the password, one line); it never goes in the repo.
- **ffmpeg** on the `PATH`. With an NVIDIA GPU it decodes the recordings on the GPU, about 3× faster.
- `uv sync --group clips`.

All paths are in [`gamedata/paths.py`](../gamedata/paths.py).

## 🎬 Recording

1. Tick **Log Animations** in SekiroTool's Target tab, and lock on to the boss.
2. `uv run python -m clips record` starts an OBS recording; press Enter to stop it. It also writes `<video>.sync.json` next to the video, which lines the video's time up with the log's.
3. Use SekiroTool's **Force Act** to make the boss do each move a few times, rare ones included. Turn off any overlays first: they end up in the clips.

Only recordings made with `clips record` are used: one started from OBS itself has no `.sync.json`.

### 🗺️ A whole playthrough

Nothing needs to be set per boss: each log row names its enemy, and the commands below without a boss go over every boss that has a chart. So for a run, tick **Log Animations** once, start `clips record`, and play. Lock on to each boss at least once: the log follows the last enemy locked on, so locking on to a mob in a boss fight logs the mob until you lock back on to the boss. A move already going when you lock on, or when the log or a load starts, is left out, since its start wasn't seen.

Afterwards, without naming a boss:

```
uv run python -m clips cut
```

```
uv run python -m clips publish
```

`cut` lists the enemies it left out for having no chart; name one (`cut c1000`) to cut it anyway.

## ✂️ Cutting and picking

```
uv run python -m clips cut c5080
```

This cuts every logged move that has a recording into `D:\recordings\sekiro-clips\c5080-Gyoubu-Oniwa\`:

- `A37\`, `K36\`: one clip per take of a card, from its first animation to the end of its last one (`a3082 → a3083 → a3084`), plus its recovery. A second script's acts (`SA12`, `SK5`) and a partner's (`BA12`) need the chart's `prefixes` rules (see `bossai/README.md`); without them they'd be filed under the `A`/`K` card with the same number.
- `card_a3046\`, `card_back\`: one clip per take of a card that isn't an act: an interrupt or reaction named by its animation (`a3046`), or a move named by a word (`back`, `defl`). It starts at the card's first animation (any of them, for `a3101 / a3100`) and goes on through its later ones. Its act number doesn't matter: interrupts cut into whatever act he was in. Cards that show no animation (`none`, `circle`) get no clip.
- `a3082\`: one clip per take of a single animation, for timing.

Each clip has a `.webp` still next to it. `takes.json` lists every take ever cut, so a clip you delete stays deleted (`--redo` cuts everything again).

Then it updates `picks.json`, the take each card uses. A card with no take yet gets its best one: not interrupted by a stagger, not cut off, showing the most of the card's animations, newest first. A card that already has a take keeps it, so recording again never changes clips you were happy with.

## 📋 What's left to record

```
uv run python -m clips status
```

```
uv run python -m clips status c5080
```

`status` shows, for every chart, how many of its cards have a clip on the website (and how many have a take picked but not published). Name a boss, or add `--details`, to list what is missing: the numbers to type into SekiroTool's **Force Act** and **Force Kengeki Act**, by script (`SA cards, script c5400/540010: Force Act 2 4` means forcing those numbers while that script runs: on the Sword Saint's spear bars), then the cards that can't be forced (interrupts and reactions), to provoke by hand.

## 🔁 Updating some clips

To replace a few clips, record those moves again, cut, then name the cards to re-pick: each gets its best take, and the other cards stay as they are.

```
uv run python -m clips cut c5080
```

```
uv run python -m clips pick c5080 A37 K36
```

To reject one take instead, delete its `.mp4` in `D:\recordings\sekiro-clips\c5080-Gyoubu-Oniwa\A37\` and run `pick c5080`: the next best take is picked. `pick c5080 --all` re-picks every card.

Then `publish` (below) encodes only the cards whose take changed.

## 🚀 Publishing

```
uv run python -m clips publish c5080
```

```
uv run python -m clips push
```

`publish` encodes each newly picked card clip small for the web (432p, 60 fps, ~0.1 MB a second) into `D:\CODE\SekiroClips\c5080-Gyoubu-Oniwa\`, and writes `docs/assets/bossai/c5080.clips.json`, which tells the chart which cards have a clip. `push` uploads the [SekiroClips](https://github.com/Aluerie/SekiroClips) repo, whose GitHub Pages site serves the clips. Clips already encoded are kept (delete `D:\CODE\SekiroClips\c5080-Gyoubu-Oniwa` to encode them all again, after changing the encoding say). That repo keeps one commit, replaced on every push, so re-publishing never makes it grow.

The website shows the new clips once SekiroBossAI is deployed too, since it needs the new `.clips.json`.

## 👀 Previewing locally

`uv run mkdocs serve` shows the clips as soon as `clips publish` has made them, before any push: on a local preview the chart loads them from `D:\CODE\SekiroClips` (served on port 8001 by the `website/hooks/clips.py` hook) instead of GitHub. Reload the page after publishing.
