"""MkDocs hook: make the boss AI charts' moves searchable, and check that each chart exists.

The charts are drawn in the browser by ``assets/bossai/bossai.js``, so the search index never sees their cards. This
hook writes each full chart's moves into its ``<div class="bossai">`` as a hidden list (``ba-index``): the search
plugin indexes the text, and the script replaces it with the chart. A chart div naming a missing ``cXXXX.json`` or
chart is a build warning, and so is a perilous move that doesn't say its kind (``"pk": "thrust"``).
"""

from __future__ import annotations

import json
import logging
import re
from functools import cache
from html import escape
from pathlib import Path

log = logging.getLogger("mkdocs.hooks.bossai")

CHART_DIV = re.compile(r'(<div class="bossai"(?P<attrs>[^>]*)>)\s*(</div>)')
ATTR = re.compile(r'data-([\w-]+)(?:="([^"]*)")?')


@cache
def _chart_data(path: Path) -> dict | None:
    return json.loads(path.read_text("utf-8")) if path.is_file() else None


def _moves(spec: dict) -> list[dict]:
    """The chart's picks in order, each card once."""
    out: dict[str, dict] = {}

    def walk(node: dict) -> None:
        for item in node.get("pick", ()):
            out.setdefault(item["a"], item)
        for _, kid in node.get("kids", ()):
            walk(kid)
        for rung in node.get("ladder", ()):
            walk(rung)

    walk(spec)
    return list(out.values())


def on_config(config):
    _chart_data.cache_clear()  # `mkdocs serve` rebuilds: read edited chart files again
    return config


def on_page_content(html: str, page, config, files) -> str:
    folder = Path(config["docs_dir"]) / "assets" / "bossai"

    def fill(m: re.Match) -> str:
        attrs = dict(ATTR.findall(m["attrs"]))
        boss, chart = attrs.get("boss"), attrs.get("chart")
        if not boss or not chart:
            return m[0]
        data = _chart_data(folder / f"{boss}.json")
        if data is None:
            log.warning("%s: chart data not found: assets/bossai/%s.json", page.file.src_uri, boss)
            return m[0]
        spec = data["charts"].get(chart)
        if spec is None:
            log.warning("%s: no chart %r in %s.json", page.file.src_uri, chart, boss)
            return m[0]
        if "tldr" in attrs:  # the full chart on the same page lists the same moves
            return m[0]
        items = []
        for item in _moves(spec):
            act = {**data["acts"].get(item["a"], {}), **item}
            if "peril" in act.get("t", ()) and not act.get("pk"):
                log.warning("%s: perilous %s in %s.json has no kind (pk)", page.file.src_uri, item["a"], boss)
            text = " — ".join(x for x in (act.get("n"), act.get("d")) if x)
            items.append(f"<li><b>{escape(item['a'])}</b> {escape(text)}</li>")
        return f'{m[1]}<ul class="ba-index">{"".join(items)}</ul>{m[3]}'

    return CHART_DIV.sub(fill, html)
