"""Small lookups for reading a boss beside `python -m bossai`: uv run python -m bossai.tools --help"""

import html
import json
import math
import os
import re
import struct
import subprocess
import sys
from collections import Counter
from functools import cache
from pathlib import Path

import click

from gamedata.archives import open_bnd
from gamedata.params import names, param
from gamedata.paths import CHR
from gamedata.tae import read_tae

ROOT = Path(__file__).parent.parent
OUT = Path(__file__).parent / "out"
CHARTS = ROOT / "docs" / "assets" / "bossai"


def name(p: str, i: int) -> str:
    """A row's Smithbox name, its English part: they read 'English -- Japanese'."""
    return html.unescape(names(p).get(i, "").split(" -- ")[0].strip())


def ints(values: tuple[str, ...]) -> list[int]:
    return [int(x) for v in values for x in v.split(",") if x]


@click.group()
def main() -> None:
    """Lookups in the game files for a boss's page."""


@main.command()
@click.argument("npc", nargs=-1, required=True)
def stats(npc: tuple[str, ...]) -> None:
    """HP, posture, poise, damage cuts and resistances of NpcParam rows, with what their starting SpEffects change.

    These are the row's own numbers: `python -m bossai.stats` gives the scaled ones the website shows, and
    `python -m bossai cXXXX` prints which map entity uses which row.
    """
    rows, sp, usual = param("NpcParam"), param("SpEffectParam"), _usual()
    for i in ints(npc):
        r = rows[i]
        ids = [v for k, v in r.items() if k.lower().startswith("speffectid") and v in sp and v > 0]
        changes: dict[str, list] = {}
        for e in dict.fromkeys(ids):
            for k, v in sp[e].items():
                wanted = "CutRate" in k or (k.startswith("regist") and "ChangeRate" in k) or k.startswith("disable")
                if wanted and str(v) != usual[k]:
                    changes.setdefault(k, []).append((e, round(v, 3)))
        click.echo(f"== {i} {name('NpcParam', i)}")
        click.echo(
            f"  HP {r['hp']}, posture {r['stamina']} (regenerates {r['staminaRecoverBaseVel']}/s),"
            f" poise {r['superArmorDurability']:g}, radius {r['hitRadius']:g} m"
        )
        click.echo(
            "  damage taken: "
            + ", ".join(
                f"{k.replace('DamageCutRate', '')} {v:.2f}" for k, v in r.items() if k.endswith("DamageCutRate")
            )
        )
        click.echo("  resistances: " + ", ".join(f"{k[7:]} {v}" for k, v in r.items() if k.startswith("resist_")))
        for k, v in changes.items():
            click.echo(f"  {k}: {v}")
        click.echo("  starts with: " + ", ".join(f"{e} {name('SpEffectParam', e)}".strip() for e in dict.fromkeys(ids)))


@cache
def _usual() -> dict[str, str]:
    sp = param("SpEffectParam")
    return {k: Counter(str(r.get(k)) for r in sp.values()).most_common(1)[0][0] for k in next(iter(sp.values()))}


@main.command()
@click.argument("ids", nargs=-1, required=True)
def speffect(ids: tuple[str, ...]) -> None:
    """The fields of SpEffects that differ from the most common value: what each one actually does."""
    sp, usual = param("SpEffectParam"), _usual()
    for i in ints(ids):
        r = sp.get(i)
        diff = (
            {k: v for k, v in r.items() if str(v) != usual[k] and "pad" not in k.lower() and not isinstance(v, bytes)}
            if r
            else None
        )
        click.echo(f"{i} {name('SpEffectParam', i)}: {diff}")


@main.command()
@click.argument("chr_")
@click.argument("ids", nargs=-1, required=True)
def find(chr_: str, ids: tuple[str, ...]) -> None:
    """Every param row and every animation event of CHR_ that holds one of IDS, in any field.

    For "what gives him this SpEffect?" or "what fires this bullet?".
    """
    want = set(ints(ids))
    for p in (
        "SpEffectParam",
        "Bullet",
        "AtkParam_Npc",
        "BehaviorParam",
        "NpcParam",
        "EquipParamGoods",
        "ThrowParam",
        "NpcThinkParam",
    ):
        for i, r in param(p).items():
            hit = {k: v for k, v in r.items() if isinstance(v, int) and v in want}
            if hit:
                click.echo(f"{p} {i} {name(p, i)}: {hit}")
    for f in sorted(CHR.glob(f"{chr_}*.anibnd.dcx")):
        for file, data in open_bnd(f).items():
            if not str(file).endswith(".tae"):
                continue
            for a, anim in read_tae(data).items():
                for e in anim.events:
                    if any(v in want for v in e.args.values() if isinstance(v, int)):
                        click.echo(f"{file} a{a} {e.start:.2f}-{e.end:.2f}s {e.name} {e.args}")


@main.command()
@click.argument("query")
def boss(query: str) -> None:
    """Which model and NpcParam rows a boss uses, by part of its name: health bar and Smithbox row names.

    A row id of 8 digits starts with its model (50800000 is c5080).
    """
    from gamedata.fmg import npc_names
    from gamedata.names import health_bars

    q = query.lower()
    bars = set(health_bars().values())
    for i, n in sorted(npc_names().items()):
        if q in n.lower() and i in bars:
            click.echo(f"health bar {i}: {n}")
    think = param("NpcThinkParam")
    models: dict[str, list[str]] = {}
    for i in sorted(names("NpcParam")):
        n = name("NpcParam", i)
        if n and q in n.lower():
            goal = think[i]["battleGoalID"] if i in think else None
            models.setdefault(f"c{i // 10000:04d}", []).append(f"{i} {n}" + (f" (battle {goal})" if goal else ""))
    for model, rows in models.items():
        click.echo(f"{model}:")
        for r in rows:
            click.echo(f"  {r}")


def _picked(node: object, found: set[str]) -> set[str]:
    """Every card a chart's nodes name: the `a` of each item in a pick."""
    if isinstance(node, dict):
        if isinstance(node.get("a"), str):
            found.add(node["a"])
        for v in node.values():
            _picked(v, found)
    elif isinstance(node, list):
        for v in node:
            _picked(v, found)
    return found


@main.command()
@click.argument("chr_", required=False)
def check(chr_: str | None) -> None:
    """Check a chart's JSON (every chart when CHR_ is left out): cards its charts name that `acts` lacks, and cards
    in `acts` no chart uses. Both should be empty."""
    files = [CHARTS / f"{chr_}.json"] if chr_ else sorted(CHARTS.glob("c[0-9][0-9][0-9][0-9].json"))
    bad = False
    for f in files:
        data = json.loads(f.read_text(encoding="utf-8"))
        named = _picked(data["charts"], set())
        missing, unused = sorted(named - set(data["acts"])), sorted(set(data["acts"]) - named)
        bad |= bool(missing or unused)
        click.echo(f"{f.stem}: missing {', '.join(missing) or '-'}; unused {', '.join(unused) or '-'}")
    if bad:
        sys.exit(1)


@main.command("player-anims")
@click.argument("anims", nargs=-1, required=True)
def player_anims(anims: tuple[str, ...]) -> None:
    """SpEffect, behaviour and hit events of the player's animations: what a grab does to you, say."""
    want = set(ints(anims))
    for f in sorted(CHR.glob("c0000*.anibnd.dcx")):
        for file, data in open_bnd(f).items():
            if not str(file).endswith(".tae"):
                continue
            try:
                tae = read_tae(data)
            except Exception:
                continue  # a few of the player's TAE files have layouts the template doesn't know
            for i in sorted(want & set(tae)):
                click.echo(f"== {f.name} {file} a{i}")
                for e in tae[i].events:
                    if re.search(r"SpEffect|Behavior|Attack|Throw|Judge", e.name):
                        click.echo(f"  {e.start:.2f}-{e.end:.2f}s {e.name} {e.args}")


@main.command()
@click.argument("chr_num", type=int)
def bullets(chr_num: int) -> None:
    """A character's Bullet rows (CHR_NUM: 5080 for c5080, rows 50800000 on): damage, radius, life, what each
    turns into, and the SpEffects it and the bullets it turns into apply."""
    b, atk = param("Bullet"), param("AtkParam_Npc")
    base = chr_num * 10000

    def effects(i: int) -> list[tuple[int, int]]:
        out, seen = [], set()
        while i in b and i not in seen:
            seen.add(i)
            out += [(i, v) for k, v in b[i].items() if re.fullmatch(r"spEffectId\d", k) and v > 0]
            i = b[i]["HitBulletID"]
        return out

    for i in sorted(x for x in b if base <= x < base + 10000):
        r = b[i]
        a = atk.get(r["atkId_Bullet"])
        dmg = {k[3:]: a[k] for k in ("atkPhys", "atkMag", "atkFire", "atkThun", "atkDark") if a and a.get(k)}
        radius = f"{r['hitRadius']:g}" + (f"-{r['hitRadiusMax']:g}" if r["hitRadiusMax"] > 0 else "")
        click.echo(
            f"{i} {name('Bullet', i)}: turns into {r['HitBulletID']}, leaves {r['intervalCreateBulletId']},"
            f" life {r['life']:.2f} s, radius {radius} m,"
            f" attack {r['atkId_Bullet']} {dmg}, SpEffects (bullet, id) {effects(i)}"
        )


@main.command()
@click.argument("chr_num", type=int)
def throws(chr_num: int) -> None:
    """ThrowParam rows and grab attacks of a character (CHR_NUM: 5080 for c5080)."""
    keys = ("atkAnimId", "defAnimId", "escHp", "Dist", "throwTypeId", "selfEscCycleTime")
    for i, r in param("ThrowParam").items():
        if r["AtkChrId"] == chr_num:
            click.echo(f"{i}: { ({k: v for k, v in r.items() if v and k in keys}) }")
    for i, r in param("AtkParam_Npc").items():
        if i // 10000 == chr_num and (r.get("throwTypeId") or r.get("throwFlag")):
            dmg = {k: v for k, v in r.items() if k.startswith("atk") and v and isinstance(v, (int, float))}
            click.echo(
                f"attack {i}: throw {r.get('throwTypeId')}, {dmg},"
                f" SpEffects {[v for k, v in r.items() if k.startswith('spEffectId')]}"
            )


def root_motion(data: bytes) -> list[tuple[float, float, float, float]] | None:
    """The root motion track of a Havok animation: (x, y, z, w) per frame at 30 fps, z forward. None if not found."""
    start = data.index(b"DATA", 24) + 4
    it = data.index(b"ITEM")
    n = struct.unpack(">I", data[it - 4 : it])[0] & 0x3FFFFFFF
    items = [struct.unpack_from("<III", data, it + 4 + 12 * i) for i in range((n - 8) // 12)]
    offsets = sorted({o for _, o, _ in items})
    best = None
    for _, o, count in items:
        if count < 8 or start + o + 16 * count > len(data):
            continue
        nxt = next((x for x in offsets if x > o), None)
        if nxt is not None and nxt - o < 16 * count:
            continue
        v = [struct.unpack_from("<4f", data, start + o + 16 * i) for i in range(count)]
        sane = all(abs(x) < 1e-3 for x in v[0]) and all(math.isfinite(x) and abs(x) < 200 for row in v for x in row)
        if sane and (nxt is None or nxt - o < 16 * count + 32):
            best = v
    return best


def _lengths(chr_: str) -> dict[tuple[int, int], float]:
    """{(group, number): seconds} from timeline.txt, where a3000 is group 0 and a100_3000 group 100."""
    lengths: dict[tuple[int, int], float] = {}
    for f in OUT.glob(f"{chr_}-*/timeline.txt"):
        for g, a, t in re.findall(r"(?m)^\W*a(?:(\d{3})_)?(\d+)\s+~([\d.]+)s", f.read_text("utf-8")):
            lengths.setdefault((int(g or 0), int(a)), float(t))
    return lengths


@main.command()
@click.argument("chr_")
@click.argument("anims", nargs=-1)
def motion(chr_: str, anims: tuple[str, ...]) -> None:
    """How far he moves in each animation: forward/sideways metres at each hit, at the end, and the farthest.

    Some animations are sampled at 60 fps: where the track is far longer than timeline.txt says, it is halved. With no
    ANIMS, every animation of CHR_ that hits.
    """
    want = set(ints(anims))
    lengths, hits_file = _lengths(chr_), CHARTS / f"{chr_}.hits.json"
    hits = json.loads(hits_file.read_text("utf-8")) if hits_file.exists() else {}
    for f in sorted(CHR.glob(f"{chr_}*.anibnd.dcx")):
        for k, data in open_bnd(f).items():
            m = re.match(r"a(\d+)_0*(\d+)\.hkx", str(k))
            if not m or (want and int(m[2]) not in want):
                continue
            group, n = int(m[1]), int(m[2])
            h = hits.get(f"a{group:03d}_{n}" if group else f"a{n}", [])
            if not want and not h:
                continue
            v = root_motion(data)
            if not v:
                continue
            length = (len(v) - 1) / 30
            if (t := lengths.get((group, n), lengths.get((0, n)))) and length > 1.3 * t:
                length /= 2

            def at(t: float, v=v, length=length) -> tuple[float, float, float, float]:
                return v[min(len(v) - 1, round(t / length * (len(v) - 1)))] if length else v[0]

            marks = " ".join(f"{x[0]}s:{-at(x[0])[2]:.1f}/{at(x[0])[0]:.1f}" for x in h[:10])
            click.echo(
                f"a{group:03d}_{n} {length:.2f}s  hits {marks or '-'}  end {-v[-1][2]:.1f}/{v[-1][0]:.1f}"
                f"  farthest {max(abs(p[2]) for p in v):.1f}"
            )


SQUEEZE = [
    (r"ai:HasSpecialEffectId\(TARGET_SELF, (\d+)\) == false", r"!S\1"),
    (r"ai:HasSpecialEffectId\(TARGET_SELF, (\d+)\)( == true)?", r"S\1"),
    (r"ai:HasSpecialEffectId\(TARGET_ENE_0, (\d+)\)", r"YOU\1"),
    (r"ai:GetSpecialEffectActivateInterruptType\(0\) == (\d+)", r"SIG==\1"),
    (r"ai:GetSpecialEffectInactivateInterruptType\(0\) == (\d+)", r"OFF==\1"),
    (r"ai:IsInsideTarget(?:Custom)?\((?:TARGET_SELF, )?TARGET_ENE_0, AI_DIR_TYPE_(\w+), ", r"IN(\1, "),
    (r"ai:IsInterupt\(INTERUPT_(\w+)\)", r"INT_\1"),
    (r"ai:AddObserveSpecialEffectAttribute\(TARGET_SELF, (\d+)\)", r"obs+\1"),
    (r"ai:DeleteObserveSpecialEffectAttribute\(TARGET_SELF, (\d+)\)", r"obs-\1"),
    (r"goal:AddSubGoal\(GOAL_COMMON_(\w+), [\w.]+, ", r"GO(\1, "),
    (r"probabilities\[(\d+)\] = ", r"A\1="),
]
DROP = re.compile(
    r"^\s*(end|)$|ClearSubGoal|DeleteObserve\(\d+\)|local target = TARGET_ENE_0|f\d+_local\d+ = 0$|"
    r"local goalLife(_\d+)? = |GetWellSpace|local distanceEnemy(_\d+)? = ai:GetDist\(TARGET_ENE_0\)|return true|"
    r"^\s*do$|^\s*if false then$"
)


@main.command()
@click.argument("script", type=click.Path(exists=True, path_type=Path))
@click.argument("first", type=int)
@click.argument("last", type=int)
def squeeze(script: Path, first: int, last: int) -> None:
    """Lines FIRST to LAST of a decompiled script, shortened to read a long Interrupt or Activate at a glance."""
    lines = script.read_text(encoding="utf-8").splitlines()
    for n in range(first - 1, min(last, len(lines))):
        s = lines[n]
        if DROP.search(s):
            continue
        t = s.strip()
        for a, b in SQUEEZE:
            t = re.sub(a, b, t)
        t = t.replace("distanceEnemy", "d").replace("animationId", "an").replace(" then", "").replace(", 0, 0, 0)", ")")
        click.echo(f"{n + 1:>5} {' ' * ((len(s) - len(s.lstrip())) // 4)}{t}")


@main.command()
@click.argument("pages", nargs=-1, required=True)
@click.option("--out", type=click.Path(file_okay=False, path_type=Path), required=True, help="Folder for the images.")
@click.option("--port", default=8123)
def shots(pages: tuple[str, ...], out: Path, port: int) -> None:
    """Build the site, serve it and screenshot every chart of PAGES (gyoubu-oniwa, guardian-ape...), with the
    console's errors. A page is its URL path: the page's name lowercased, with spaces as dashes.

    Needs Playwright and Edge: uv run --with playwright python -m bossai.tools shots ...
    """
    from playwright.sync_api import sync_playwright  # ty: ignore[import-not-found]

    out.mkdir(parents=True, exist_ok=True)
    subprocess.run(
        [sys.executable, "-m", "mkdocs", "build", "-q"],
        cwd=ROOT,
        check=True,
        env=os.environ | {"NO_MKDOCS_2_WARNING": "1"},
    )
    server = subprocess.Popen(
        [sys.executable, "-m", "http.server", str(port), "--bind", "127.0.0.1", "-d", str(ROOT / ".site")],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )
    try:
        with sync_playwright() as pw:
            browser = pw.chromium.launch(channel="msedge")
            page = browser.new_page(viewport={"width": 1700, "height": 1000}, color_scheme="dark")
            # A boss with no clips yet has no cXXXX.clips.json: that 404 is expected.
            page.on(
                "console",
                lambda m: (
                    click.echo(f"  console {m.type}: {m.text} {m.location.get('url', '')}")
                    if m.type == "error" and "clips.json" not in m.location.get("url", "")
                    else None
                ),
            )
            page.on("pageerror", lambda e: click.echo(f"  page error: {e}"))
            for page_name in pages:
                slug = page_name.strip("/")
                page.goto(f"http://127.0.0.1:{port}/{slug}/")
                page.wait_for_timeout(2500)
                charts = page.query_selector_all(".bossai")
                click.echo(
                    f"{slug}: {page.title()}, {len(charts)} charts,"
                    f" overflow {page.evaluate('document.documentElement.scrollWidth - innerWidth')} px"
                )
                file = slug.replace("/", "_")
                for i, c in enumerate(charts):
                    c.screenshot(path=str(out / f"{file}{i}.png"))
                page.evaluate("scrollTo(0, 0)")
                page.screenshot(path=str(out / f"{file}-top.png"))
            browser.close()
    finally:
        server.terminate()


if __name__ == "__main__":
    main()
