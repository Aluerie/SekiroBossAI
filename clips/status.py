"""How many of each chart's cards have a clip, and what to record for the rest.

A card counts when it shows animations: acts (A37, K36), and the interrupts and reactions named by an animation
(a3046) or a word ("back"). Cards that show none ("none", "circle": walking) can't have a clip. The missing acts are
listed as the numbers to give SekiroTool's Force Act and Force Kengeki Act, grouped by the script that runs them;
the other cards can't be forced, so they are listed by name, for provoking them by hand.
"""

import json
import re
from dataclasses import dataclass, field

from clips.cut import ACT_KEY, CHARTS, CLIPS, card_key, other_cards, read_chart
from gamedata.names import chr_folder

BAR = 20  # width of the coverage bar, in characters


@dataclass
class Coverage:
    chr_id: str
    cards: list[str]  # the cards that can have a clip, in chart order
    published: set[str] = field(default_factory=set)  # with a clip on the website
    picked: set[str] = field(default_factory=set)  # with a take picked, not published yet

    @property
    def missing(self):
        return [c for c in self.cards if c not in self.published and c not in self.picked]

    @property
    def percent(self):
        return 100 * len(self.published) / len(self.cards) if self.cards else 100


def chart_order(chart):
    """Every card key on the chart's charts, in the order they first come, without repeats."""
    keys = []

    def walk(node):
        keys.extend(item["a"] for item in node.get("pick", ()))
        for _, kid in node.get("kids", ()):
            walk(kid)
        for rung in node.get("ladder", ()):
            walk(rung)

    for spec in chart["charts"].values():
        walk(spec)
    return list(dict.fromkeys(keys))


def coverage(chr_id):
    chart = read_chart(chr_id)
    others = other_cards(chart)
    cards = [k for k in chart_order(chart) if ACT_KEY.fullmatch(k) or k in others]
    media = CHARTS / f"{chr_id}.clips.json"
    published = set(json.loads(media.read_text(encoding="utf-8"))["clips"]) if media.exists() else set()
    picks_path = CLIPS / chr_folder(chr_id) / "picks.json"
    picks = json.loads(picks_path.read_text(encoding="utf-8")) if picks_path.exists() else {}
    picked = {card_key(k) for k in picks} - {None} - published
    return Coverage(chr_id, cards, published & set(cards), picked & set(cards))


def bar(percent):
    full = round(percent / 100 * BAR)
    return "█" * full + "·" * (BAR - full)


def force_lists(chr_id, missing):
    """Lines of act numbers to force: "Force Act: 3 5 21", per script prefix ("S" is the chart's second script)."""
    chart = read_chart(chr_id)
    scripts = chart.get("scripts", {})
    acts: dict[tuple[str, str], list[int]] = {}
    for key in missing:
        m = re.fullmatch(r"([SBL]?)([AK])(\d+)", key)
        if m:
            acts.setdefault((m[1], m[2]), []).append(int(m[3]))
    lines = []
    for (prefix, kind), numbers in sorted(acts.items()):
        what = "Force Act" if kind == "A" else "Force Kengeki Act"
        where = f"{prefix}{kind} cards, script {scripts.get(prefix, '?')}: " if prefix else ""
        lines.append(f"{where}{what} " + " ".join(map(str, sorted(numbers))))
    names = {k: v.get("n", "") for k, v in chart["acts"].items()}
    others = [f"{k} {names[k]}" for k in missing if not ACT_KEY.fullmatch(k)]
    if others:
        lines.append("Not forceable (interrupts, reactions), provoke by hand:")
        lines += [f"  {o}" for o in others]
    return lines


def status(chr_filter=None, details=False):
    """Print each chart's clip coverage; with a boss or `details`, what is left to record."""
    ids = [chr_filter] if chr_filter else sorted(p.stem for p in CHARTS.glob("c????.json"))
    rows = [coverage(i) for i in ids]
    width = max(len(chr_folder(r.chr_id)) for r in rows)
    for r in rows:
        count = f"{len(r.published):3}/{len(r.cards)}"
        line = f"{chr_folder(r.chr_id):<{width}}  {bar(r.percent)} {r.percent:3.0f}%  {count}"
        if r.picked:
            line += f"  (+{len(r.picked)} picked, not published)"
        print(line)
        if (details or chr_filter) and r.missing:
            for text in force_lists(r.chr_id, r.missing):
                print(f"    {text}")
        if (details or chr_filter) and r.picked:
            picked = " ".join(k for k in r.cards if k in r.picked)
            print(f"    Picked, run `clips publish {r.chr_id}`: {picked}")
    if len(rows) > 1:
        done, total = sum(len(r.published) for r in rows), sum(len(r.cards) for r in rows)
        print(f"{'All charts':<{width}}  {bar(100 * done / total)} {100 * done / total:3.0f}%  {done}/{total}")
        if not details:
            print("Name a boss (`clips status c5080`) or add --details for what to record.")
