"""Cut the recordings into clips, using SekiroTool's animation logs. Two kinds, each with a still frame:

- one per animation (a3082), for timing;
- one per act as the chart's cards show it (A37: a3082 → a3083 → a3084), for the cards.
"""

import csv
import json
import re
import subprocess
from dataclasses import asdict, dataclass, field
from datetime import datetime
from pathlib import Path

from gamedata.names import chr_folder
from gamedata.paths import ANIMATION_LOGS, CLIPS, RECORDINGS

CHARTS = Path(__file__).parent.parent / "docs" / "assets" / "bossai"
BEFORE = 0.25  # seconds before a take starts
# Seconds after it ends: act clips show the move off on the cards, so they keep its recovery and follow-through.
AFTER = {"animation": 0.8, "act": 1.2}
LONGEST = {"animation": 6.0, "act": 10.0}  # a take still going after this long is cut off here


@dataclass
class Row:
    """One line of an animation log: the locked-on enemy started playing an animation."""

    t: float  # system clock, ms
    npc: int  # NpcParam id: 50800000
    act: int  # the act it last chose
    kengeki: int  # the Kengeki act it last chose
    animation: int  # 3082, or 100003082 for animation 3082 of group a100
    # The first row of a target (a new lock-on, a new log, or after a loading screen): the animation was already
    # playing, so it didn't start at this time.
    new_target: bool = False
    # The chart's card prefix for the script that chose this act: "" (A37), "S" (SA37) or "B" (BA37). See prefix().
    prefix: str = ""

    @property
    def chr_id(self):
        return f"c{self.npc // 10000:04d}"

    @property
    def number(self):
        return self.animation % 1000000

    @property
    def group(self):
        """The animation group: 0 for a3082, 100 for a100_3082."""
        return self.animation // 1000000

    @property
    def is_reaction(self):
        """a8000-a8999: staggers, recoils, reactions to being deflected."""
        return 8000 <= self.number < 9000

    @property
    def is_layer(self):
        """a9000-a9999 (turning towards you, steps, idle) play on top of a move and start while it is still going,
        so they neither end a move nor start one."""
        return 9000 <= self.number < 10000


@dataclass
class Take:
    kind: str  # "animation" or "act"
    chr_id: str
    key: str  # folder name: a3082, a100_3082, A37 or K36
    start_ms: float
    end_ms: float  # when the next move started
    act: int
    animations: list[int] = field(default_factory=list)  # what it played, layers left out
    interrupted: bool = False  # ended by a reaction (a8000-a8999: a stagger, a recoil, being deflected)
    capped: bool = False  # still going when LONGEST cut it off


def animation_label(animation):
    return f"a{animation}" if animation < 100000000 else f"a{animation // 1000000:03d}_{animation % 1000000}"


def read_logs():
    """Every row of every SekiroTool animation log, in order."""
    rows = []
    for log in sorted(ANIMATION_LOGS.glob("*.csv")):
        with open(log, encoding="utf-8", newline="") as f:
            prev_npc = None
            for r in csv.DictReader(f):
                npc = int(r["npc_id"] if "npc_id" in r else r["character_id"])  # early logs: character_id
                # Logs from before the new_target column: a new target is a new enemy.
                new = r["new_target"] == "1" if "new_target" in r else npc != prev_npc
                prev_npc = npc
                row = Row(float(r["unix_ms"]), npc, int(r["act"]), int(r["kengeki_act"]), int(r["animation"]), new)
                rows.append(row)
    return rows


def read_chart(chr_id):
    path = CHARTS / f"{chr_id}.json"
    return json.loads(path.read_text(encoding="utf-8")) if path.exists() else None


def chart_cards(chart):
    """{card key: its animation numbers in order} from the boss's chart, e.g. {"A37": [3082, 3083, 3084]}; None
    without one."""
    if chart is None:
        return None
    return {key: [int(n) for n in re.findall(r"a(?:\d{3}_)?(\d{4,5})", act["m"])] for key, act in chart["acts"].items()}


def prefix(row, chart):
    """The card prefix of the script that chose the row's act, from the chart's "prefixes": the first rule whose
    NpcParam ids (`npc`) or animation group (`group`) match. A second script numbers its acts from 1 again, so its
    SA1 and the first script's A1 are different moves."""
    for rule in (chart or {}).get("prefixes", ()):
        if row.npc in rule.get("npc", ()) or row.group == rule.get("group"):
            return rule["p"]
    return ""


def animation_takes(rows, cards):
    """Every logged animation that a chart shows (or, without a chart, every attack: a3000 to a4999). It lasts until
    the next animation that replaces it."""
    for i, row in enumerate(rows):
        if row.new_target:  # caught mid-animation
            continue
        card = cards[row.chr_id]
        wanted = any(row.number in c for c in card.values()) if card is not None else 3000 <= row.number < 5000
        if not wanted:
            continue
        nxt = next((r for r in rows[i + 1 :] if r.npc != row.npc or not r.is_layer), None)
        same = nxt is not None and nxt.npc == row.npc
        end = nxt.t if nxt and same else row.t + LONGEST["animation"] * 1000
        take = Take("animation", row.chr_id, animation_label(row.animation), row.t, end, row.act, [row.number])
        take.interrupted = same and nxt is not None and nxt.is_reaction
        yield take


def act_takes(rows, cards):
    """Every act a card shows, from its first animation to the end of its last.

    An act starts when the log's act or Kengeki act changes. A forced act repeats with the same number, so an
    animation coming round again starts a new take. An animation that isn't on the act's card (a stagger, say)
    ends it early. An act already going when the enemy became the target is left out: its start wasn't seen."""
    current: Take | None = None
    seen: list[int] = []  # animations of the current take so far
    prev = None
    joined = False  # the enemy became the target in the middle of this act
    for row in rows:
        if row.is_layer and not row.new_target:
            continue
        card = cards[row.chr_id] or {}
        same_enemy = prev is not None and prev.npc == row.npc
        new_kengeki = same_enemy and row.kengeki != prev.kengeki and row.kengeki != 0
        new_act = not same_enemy or row.act != prev.act or row.prefix != prev.prefix
        prev = row
        # The take goes on while the act stays the same and the animation is the card's next one.
        same_act = not new_kengeki and not new_act
        act_key = f"{row.prefix}A{row.act}"
        # Until the act changes, or its first animation plays again (a forced act repeating).
        first = (card.get(act_key) or [None])[0]
        joined = row.new_target or (joined and same_act and row.number != first)
        goes_on = current is not None and same_act and not row.new_target
        if goes_on and row.number in card.get(current.key, ()) and row.number not in seen:
            seen.append(row.number)
            continue
        if current:
            current.end_ms = row.t
            current.animations = seen
            # A recoil after the card's last animation is how a deflected move ends; before it, the move was cut short.
            card_order = card.get(current.key, [])
            current.interrupted = row.is_reaction and bool(card_order) and seen[-1] != card_order[-1]
            yield current
            current = None
        if joined:
            continue
        # A Kengeki answer, or the act; after a Kengeki answer the act's own animations take over again.
        key = f"{row.prefix}K{row.kengeki}" if new_kengeki else act_key
        if row.number not in card.get(key, ()):
            key = act_key if row.number in card.get(act_key, ()) else None
        if key:
            current, seen = Take("act", row.chr_id, key, row.t, row.t, row.act), [row.number]
    if current:
        current.end_ms = current.start_ms + LONGEST["act"] * 1000
        current.animations = seen
        yield current


def all_takes():
    rows = read_logs()
    charts = {chr_id: read_chart(chr_id) for chr_id in {r.chr_id for r in rows}}
    cards = {chr_id: chart_cards(chart) for chr_id, chart in charts.items()}
    for row in rows:
        row.prefix = prefix(row, charts[row.chr_id])
    for take in [*animation_takes(rows, cards), *act_takes(rows, cards)]:
        limit = take.start_ms + LONGEST[take.kind] * 1000
        take.capped = take.end_ms >= limit
        take.end_ms = min(take.end_ms, limit)
        yield take


def recordings():
    """[(start ms, end ms, video path)] for every recording made with `python -m clips record`."""
    out = []
    for sync in RECORDINGS.rglob("*.sync.json"):
        s = json.loads(sync.read_text(encoding="utf-8"))
        if Path(s["video"]).exists():
            out.append((s["start_unix_ms"], s["end_unix_ms"], s["video"]))
    return out


def ffmpeg(*args):
    subprocess.run(["ffmpeg", "-hide_banner", "-loglevel", "error", "-y", *map(str, args)], check=True)


# Decoding a 1440p AV1 recording is most of the work; the GPU does it ~3x faster. None once it has failed.
hwaccel = ["-hwaccel", "cuda"]


def cut_one(take, video, clip):
    global hwaccel
    at = (take.start_ms - video[0]) / 1000 - BEFORE
    length = (take.end_ms - take.start_ms) / 1000 + BEFORE + AFTER[take.kind]
    # Seeking before -i and re-encoding gives frame-accurate cuts.
    encode = ["-c:v", "libx264", "-preset", "veryfast", "-crf", "22", "-pix_fmt", "yuv420p", "-movflags", "+faststart"]
    source = ["-ss", f"{at:.3f}", "-i", video[2], "-t", f"{length:.3f}", "-an", "-vf", "scale=-2:720", *encode, clip]
    try:
        ffmpeg(*hwaccel, *source)
    except subprocess.CalledProcessError:
        if not hwaccel:
            raise
        hwaccel = []
        print("GPU decoding failed; decoding on the CPU from now on.")
        ffmpeg(*source)
    # The still comes from the small clip just cut, not the recording.
    ffmpeg("-ss", f"{BEFORE:.3f}", "-i", clip, "-frames:v", "1", "-vf", "scale=-2:360", clip.with_suffix(".webp"))


def load_ledger(chr_id):
    """{"A37/<time>.mp4": take} for every take ever cut for the boss. A take listed here whose clip is gone was
    deleted on purpose, and isn't cut again."""
    path = CLIPS / chr_folder(chr_id) / "takes.json"
    return json.loads(path.read_text(encoding="utf-8")) if path.exists() else {}


def save_json(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        json.dump(data, f, indent=1)


def has_chart(chr_id):
    return (CHARTS / f"{chr_id}.json").exists()


def cut(chr_filter=None, redo=False):
    """Cut every take into CLIPS/c5080-Gyoubu-Oniwa/<a3082 or A37>/<time>.mp4, then pick a take per card.

    Without chr_filter, only enemies with a chart are cut: a playthrough's log has every enemy ever locked on."""
    videos = recordings()
    ledgers = {}
    made, skipped = {"animation": 0, "act": 0}, 0
    no_chart = set()
    for take in all_takes():
        if chr_filter and take.chr_id != chr_filter:
            continue
        if not chr_filter and not has_chart(take.chr_id):
            no_chart.add(take.chr_id)
            continue
        video = next((v for v in videos if v[0] <= take.start_ms - BEFORE * 1000 and take.end_ms <= v[1]), None)
        if not video:
            skipped += 1
            continue
        ledger = ledgers.setdefault(take.chr_id, load_ledger(take.chr_id))
        stamp = datetime.fromtimestamp(take.start_ms / 1000).strftime("%Y%m%d-%H%M%S-%f")[:-3]
        name = f"{take.key}/" + (f"{stamp}_act{take.act:02d}.mp4" if take.kind == "animation" else f"{stamp}.mp4")
        clip = CLIPS / chr_folder(take.chr_id) / name
        known = name in ledger or clip.exists()  # clips cut before the ledger existed count as known too
        ledger[name] = asdict(take)
        if known and not redo:
            continue
        clip.parent.mkdir(parents=True, exist_ok=True)
        cut_one(take, video, clip)
        made[take.kind] += 1
        print(f"{take.chr_id} {name} ({(take.end_ms - take.start_ms) / 1000:.1f} s)")
    for chr_id, ledger in ledgers.items():
        save_json(CLIPS / chr_folder(chr_id) / "takes.json", ledger)
        pick(chr_id)
    print(f"Cut {made['animation']} animation clips and {made['act']} act clips into {CLIPS}.")
    if skipped:
        print(f"{skipped} logged takes had no recording.")
    if no_chart:
        print(f"Left out enemies with no chart (name one to cut it anyway): {', '.join(sorted(no_chart))}.")


def bosses(file):
    """Every boss with a chart and this file (takes.json, picks.json) in its clips folder."""
    return sorted(p.stem for p in CHARTS.glob("c????.json") if (CLIPS / chr_folder(p.stem) / file).exists())


def score(take):
    """Higher is better: whole (not interrupted, not cut off), the most of the card's animations, then newest."""
    return (not take["interrupted"], not take["capped"], len(set(take["animations"])), take["start_ms"])


def pick(chr_id, keys=(), everything=False):
    """Write CLIPS/c5080-Gyoubu-Oniwa/picks.json: {card or animation: a take still on disk}.

    A card keeps the take it has, so new recordings don't change picks already made. A card gets its best take
    when it has none yet, when its picked clip was deleted, when it is one of `keys` (A37, a3082), or when
    `everything` is set."""
    folder = CLIPS / chr_folder(chr_id)
    old = json.loads((folder / "picks.json").read_text(encoding="utf-8")) if (folder / "picks.json").exists() else {}
    best = {}
    for name, take in load_ledger(chr_id).items():
        if (folder / name).exists() and (take["key"] not in best or score(take) > score(best[take["key"]][1])):
            best[take["key"]] = (name, take)
    picks, changed = {}, []
    for key, (name, _) in sorted(best.items()):
        keep = not everything and key not in keys and key in old and (folder / old[key]).exists()
        picks[key] = old[key] if keep else name
        if picks[key] != old.get(key):
            changed.append(key)
    save_json(folder / "picks.json", picks)
    acts = sum(1 for k in picks if not k.startswith("a"))
    print(f"{chr_id}: {acts} acts and {len(picks) - acts} animations have a take.", end=" ")
    print(f"New picks: {', '.join(changed)}." if changed else "No pick changed.")
    return picks
