"""Extract what is needed to read an enemy's AI: decompiled Lua scripts, attack data and animation timelines.

Usage: uv run python -m bossai c5080
Writes bossai/out/c5080-Gyoubu-Oniwa/, and the generated reference part of its README.md. "common" instead of an id
writes bossai/out/common/: the shared scripts every enemy's script calls into. Some characters reuse another
model's animations (Isshin Ashina, c5430, plays the Sword Saint's c5400 ones): then the animations come from the
model their BehaviorParam rows belong to, or from --anim. Paths to the game and tools are in gamedata/paths.py.
"""

import csv
import html
import json
import re
import subprocess
import sys
import tempfile
from collections import defaultdict
from functools import cache
from pathlib import Path

import click

from bossai import reference
from gamedata.archives import open_bnd
from gamedata.emevd import calls, decode
from gamedata.msb import placements
from gamedata.names import chr_folder, chr_name
from gamedata.params import enum, names, param
from gamedata.paths import CHR, LUA_DECOMPILER, SCRIPTS
from gamedata.tae import read_tae

OUT = Path(__file__).parent / "out"
# The website's chart data: cXXXX.json written by hand, cXXXX.names.json by this command.
CHARTS = Path(__file__).parent.parent / "docs" / "assets" / "bossai"
# SpEffects that almost every animation adds; they only clutter the timeline.
NOISE = {400300, 200004}
# TAE SetEzStateRequestID: an event message that map events wait for with "IF Character Has Event Message".
MESSAGE = 231


def split_name(text):
    """Smithbox row names read 'English -- Japanese'. Return both parts, the prefix like 'c5080_' removed."""
    en, _, jp = text.partition(" -- ")

    def strip(s):
        return re.sub(r"^c\d{4}_\s*", "", s.strip())

    return strip(en), strip(jp)


def npc_rows(chr_num):
    """Return the NpcParam ids for a character: rows whose id starts with its number."""
    return sorted(i for i in param("NpcParam") if i // 10000 == chr_num)


def decompile(chr_num, npcs, placed, out):
    """Decompile every battle and logic script the character's NPC rows and placements use. Return the script ids
    and the (battle, logic) pairs the think rows name."""
    # Map events can switch an enemy to a think row no NpcParam row names (the Sword Saint's later phases use
    # 54000100), so take every think row that starts with the character's number too, and the ones the maps give.
    rows = {i for i in npcs if i // 10000 == chr_num} | {i for i in param("NpcThinkParam") if i // 10000 == chr_num}
    rows |= {t for _, _, t, _ in placed}
    # A think row names a battle script and a logic script; fetch only those (Isshin Ashina borrows the Sword
    # Saint's logic, not his battle script).
    wanted, pairs = set(), set()
    for i in sorted(rows):
        think = param("NpcThinkParam").get(i)
        if think:
            wanted |= {(think["battleGoalID"], "battle"), (think["logicId"], "logic")}
            pairs.add((think["battleGoalID"], think["logicId"]))
    goals = {g for g, _ in wanted if g > 0}
    found = {}
    for bnd in sorted(SCRIPTS.glob("*.luabnd.dcx")):
        for name, blob in open_bnd(bnd).items():
            m = re.match(r"(\d+)_(battle|logic)\.lua$", name)
            if m and (int(m[1]), m[2]) in wanted:
                found.setdefault(name, {})[blob] = bnd.name
    with tempfile.TemporaryDirectory() as tmp:
        for name, versions in found.items():
            for n, (blob, where) in enumerate(versions.items()):
                stem = name.removesuffix(".lua") + (f"_v{n + 1}" if len(versions) > 1 else "")
                src = Path(tmp) / f"{stem}.lua"
                src.write_bytes(blob)
                subprocess.run([LUA_DECOMPILER, src, "-o", out / f"{stem}.lua"], check=True, capture_output=True)
                print(f"{stem}.lua (from {where})")
    return sorted(goals), pairs


def write_common():
    """Decompile every shared script of aicommon.luabnd.dcx into out/common/: the helpers boss scripts call
    (Common_ActivateAct, Common_Parry, SetCoolTime), the goals behind AddSubGoal and ai_define.lua's constants."""
    out = OUT / "common"
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        for name, blob in sorted(open_bnd(SCRIPTS / "aicommon.luabnd.dcx").items()):
            if not name.endswith(".lua"):  # aiCommon.luagnl and .luainfo list the goals; they aren't code
                continue
            src = Path(tmp) / Path(name).name
            src.write_bytes(blob)
            subprocess.run([LUA_DECOMPILER, src, "-o", out / src.name], check=True, capture_output=True)
            print(src.name)
    print(f"Wrote {out}")


def ai_constants():
    """{name: number} of the shared constants in ai_define.lua (aicommon.luabnd.dcx), which scripts sometimes use
    as slot numbers: ai:SetTimer(AI_TIMER_PARRY_INTERVAL, 0.1) is timer 14."""
    blob = open_bnd(SCRIPTS / "aicommon.luabnd.dcx")["ai_define.lua"]
    with tempfile.TemporaryDirectory() as tmp:
        src, dec = Path(tmp) / "ai_define.lua", Path(tmp) / "ai_define.dec.lua"
        src.write_bytes(blob)
        subprocess.run([LUA_DECOMPILER, src, "-o", dec], check=True, capture_output=True)
        text = dec.read_text(encoding="utf-8", errors="replace")
    return {m[1]: int(m[2]) for m in re.finditer(r"^([A-Za-z_]\w*) = (-?\d+)\s*$", text, re.MULTILINE)}


def hurts(a):
    """Whether an attack row deals damage to the player."""
    return bool(a and a["opposeTarget"] and (a["atkPhys"] or any(a[k] for k in ELEMENTS)))


def bullet_attack(bullet):
    """(attack row, the bullet it belongs to) for a bullet. A bullet is often only a shell that deals nothing: the
    damage sits in a bullet it turns into when it lands (HitBulletID) or leaves behind as it flies
    (intervalCreateBulletId), as with the Sword Saint's power waves. Then that one's attack, the first found."""
    bullets, atk = param("Bullet"), param("AtkParam_Npc")
    own = atk.get(bullets[bullet]["atkId_Bullet"]) if bullet in bullets else None
    if hurts(own):
        return own, bullet
    seen, todo = set(), [bullet]
    while todo:
        i = todo.pop(0)
        if i in seen or i not in bullets:
            continue
        seen.add(i)
        a = atk.get(bullets[i]["atkId_Bullet"])
        if hurts(a):
            return a, i
        todo += [bullets[i]["HitBulletID"], bullets[i]["intervalCreateBulletId"]]
    return own, bullet


def behaviors(npcs):
    """Return [(judge id, behavior row, attack row or None, names)] for the character's BehaviorParam rows. A
    bullet's attack row is the one that damages you: see bullet_attack."""
    variations = {param("NpcParam")[i]["behaviorVariationId"] for i in npcs}
    beh, atk, bullets = param("BehaviorParam"), param("AtkParam_Npc"), param("Bullet")
    rows = []
    for var in sorted(variations):
        base = 200000000 + var * 1000
        for rid in range(base, base + 1000):
            if rid not in beh:
                continue
            b = beh[rid]
            a = None
            if b["refType"] == 0:
                a = atk.get(b["refId"])
            elif b["refType"] == 1 and b["refId"] in bullets:
                a = bullet_attack(b["refId"])[0]
            rows.append((rid % 1000, rid, b, a, split_name(names("BehaviorParam", "Japanese").get(rid, ""))))
    return rows


# AtkParam's damage fields besides atkPhys, by their Smithbox names (atkDark is what Inner Genichiro's ghostly
# rising slash deals).
ELEMENTS = {"atkMag": "magic", "atkFire": "fire", "atkThun": "lightning", "atkDark": "dark"}


def damage(a):
    """Damage by type: "64", or "0 + 160 lightning" for an attack that only deals lightning."""
    extra = [f"{a[k]} {name}" for k, name in ELEMENTS.items() if a[k]]
    return " + ".join([str(a["atkPhys"]), *extra]) if extra else a["atkPhys"]


def write_attacks(rows, out):
    """attacks.csv: one line per BehaviorParam row, with the attack's damage and how it can be defended."""
    attr = enum("ATKPARAM_ATKATTR_TYPE")
    react = {0: "", 1: "recoil right", 2: "recoil left", 11: "flinch only", 12: "add 2", 13: "add 3", 14: "add 4"}
    with open(out / "attacks.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            [
                "judge",
                "behavior",
                "kind",
                "name_en",
                "name_jp",
                "damage",
                "posture",
                "stagger",
                "type",
                "blockable",
                "deflectable",
                "on_deflect",
                "grab",
                "hits",
                "speffects",
                "note",
            ]
        )
        for judge, rid, b, a, (en, jp) in rows:
            kind = {0: "attack", 1: "bullet", 2: "speffect"}.get(b["refType"], str(b["refType"]))
            if a is None:
                w.writerow([judge, rid, kind, en, jp] + [""] * 10 + ["missing AtkParam row: never hits"])
                continue
            targets = "player" if a["opposeTarget"] else ("allies/objects only" if a["friendlyTarget"] else "nobody")
            warn = "perilous warning" if "危険" in jp else ""
            if kind == "bullet" and (via := bullet_attack(b["refId"])[1]) != b["refId"]:
                warn = "; ".join(filter(None, [warn, f"damage from bullet {via}, which it turns into or leaves"]))
            w.writerow(
                [
                    judge,
                    rid,
                    kind,
                    en,
                    jp,
                    damage(a),
                    a["directAtkStamDamage"],
                    a["dmgLevel"],
                    attr.get(a["atkAttribute"], a["atkAttribute"]),
                    "no" if a["disableGuard_vsGuardAttribute0"] else "yes",
                    "no" if a["disableJustGuard_vsGuardAttribute0"] else "yes",
                    react.get(a["justDeflectedAction"], a["justDeflectedAction"]),
                    {1: "grab start", 2: "grab hit"}.get(a["throwFlag"], ""),
                    targets,
                    " ".join(str(a[f"spEffectId{i}"]) for i in range(5) if a[f"spEffectId{i}"] > 0),
                    warn,
                ]
            )


def anim_label(aid):
    """a3007 for group a000, a100_3007 for the animations a SpEffect's animIdOffset swaps in."""
    return f"a{aid}" if aid < 100000000 else f"a{aid // 1000000:03d}_{aid % 100000000}"


def judges_by_group(rows, npcs, name):
    """{animation group: {judge id: (attack row, name)}}. Rows that start with an animIdOffset SpEffect (200031)
    play that group (a100_), so their behavior variation names its hits: the Seven Spears' spear rows and the
    generals' sword rows share judge ids. Key None holds every variation, for groups no row starts in."""
    offsets = param("SpEffectParam")
    group_vars = defaultdict(set)
    for npc, ids in starting_speffects(npcs).items():
        offset = max((offsets[i]["animIdOffset"] for i in ids if i in offsets), default=-1)
        group_vars[max(offset, 0) // 1000000].add(param("NpcParam")[npc]["behaviorVariationId"])
    out = {None: {judge: (a, name(en, jp)) for judge, _, _, a, (en, jp) in rows}}
    for group, variations in group_vars.items():
        mine = [r for r in rows if (r[1] - 200000000) // 1000 in variations]
        own = {judge: (a, name(en, jp)) for judge, _, _, a, (en, jp) in mine}
        out[group] = out[None] | own
    return out


@cache
def state_speffects():
    """{state info: [SpEffect ids]}: which SpEffects put a character in a state. A hit's StateInfo makes it count
    only in that state: the Blazing Bull's burning hits need 3137040."""
    out = defaultdict(list)
    for i, row in param("SpEffectParam").items():
        if row["stateInfo"] > 0:
            out[row["stateInfo"]].append(i)
    return out


def state_note(state, own):
    """ "  (only with SpEffect 3137040 ...)" for a hit that needs a state: the SpEffects that give it, the
    character's own (`own`: those it starts with or its animations add) if it has any."""
    if state <= 0:
        return ""
    ids = state_speffects().get(state, [])
    ids = [i for i in ids if i in own] or ids[:4]
    if not ids:
        return f"  (only in state {state})"
    name = html.unescape(split_name(names("SpEffectParam").get(ids[0], ""))[0]) if len(ids) == 1 else ""
    return f"  (only with SpEffect {'/'.join(map(str, ids))}{' ' + name if name else ''})"


def write_timeline(anims, rows, npcs, scripts_text, out):
    """timeline.txt: per animation, its hitboxes, bullets and SpEffects with timings."""
    groups = judges_by_group(rows, npcs, lambda en, jp: jp or en)
    sp_names = names("SpEffectParam", "Japanese")
    used = {int(n) for n in re.findall(r"\b(\d{4,5})\b", scripts_text)}
    # His SpEffects, and those of other models that play his behaviour rows (the Sakura Bull plays the Blazing
    # Bull's, so its spirit hits need its 3138040).
    variations = {param("NpcParam")[i]["behaviorVariationId"] for i in npcs}
    sharing = [i for i, r in param("NpcParam").items() if r["behaviorVariationId"] in variations]
    own = {i for ids in starting_speffects(sharing).values() for i in ids}
    own |= {e.args["SpEffectID"] for a in anims.values() for e in a.events if e.type in (66, 67)}
    lines = [
        "Times are seconds into the animation. * = the AI scripts mention this animation id.",
        "a100_3007 is animation 3007 of group a100: a SpEffect with animIdOffset 100000000 swaps a whole",
        "group in (e.g. a boss's later phase), and the scripts then name the same numbers.",
        "",
    ]
    for aid, anim in sorted(anims.items()):
        if not 3000 <= aid % 100000000 < 100000:
            continue
        hits = [
            e
            for e in anim.events
            if e.type in (1, 2, MESSAGE) or (e.type in (66, 67) and e.args.get("SpEffectID") not in NOISE)
        ]
        length = max((e.end for e in anim.events if e.end < 1000), default=0)
        mark = "*" if aid % 100000000 in used else " "
        imported = f"  (events imported from {anim_label(anim.imported_from)})" if anim.imported_from else ""
        lines.append(f"{mark} {anim_label(aid)}  ~{length:.2f}s{imported}")
        for e in hits:
            span = f"{e.start:6.2f}-{min(e.end, 99):5.2f}"
            if e.type in (1, 2):
                judge = e.args["BehaviorJudgeID"]
                by_judge = groups.get(aid // 1000000, groups[None])
                a, name = by_judge.get(judge, (None, "?"))
                what = "HIT" if e.type == 1 else "BULLET"
                extra = state_note(e.args.get("StateInfo", 0), own) if a else "  [no AtkParam]"
                lines.append(f"    {span} {what} j{judge} {name}{extra}")
            elif e.type == MESSAGE:
                lines.append(f"    {span} MSG {e.args['EzStateRequestID']} (event message: see events.txt)")
            else:
                sid = e.args["SpEffectID"]
                lines.append(f"    {span} SPFX {sid} {split_name(sp_names.get(sid, '?'))[1] or sp_names.get(sid, '?')}")
    # A later bar can play another group (a100_3290): an id missing from a000 but there is not missing.
    missing = sorted(n for n in used if 3000 <= n < 4000 and n not in {a % 100000000 for a in anims})
    if missing:
        lines += [
            "",
            "Animation ids in the AI scripts that this character does not have: " + " ".join(map(str, missing)),
        ]
    (out / "timeline.txt").write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")


def attack_name(en, jp):
    """'Right vertical swing from standby (右縦振り)' from the row names 'c1130: Nanban armor_right vertical swing
    from standby' and 'c1130:南蛮甲冑_待機からの右縦振り': the model id and the enemy's name dropped. The English is a
    machine translation ('Extrude' for 押し出し, a shove), so the Japanese comes along."""

    def strip(s):
        s = re.sub(r"^c\d{4}:\s*", "", s.strip())
        return s.split("_", 1)[1].strip() if "_" in s else s

    en, jp = strip(en), strip(jp)
    en = en[:1].upper() + en[1:]
    return f"{en} ({jp})" if en and jp and jp != en else en or jp


def write_names(anims, rows, npcs, chr_id):
    """docs/assets/bossai/cXXXX.names.json: {animation label: what the game files call its hits}, for the chart
    cards' hover text on animation ids. Only hits that can reach you and deal damage count, not perilous warnings,
    sonar bullets, Mikiri dummies or hitboxes that break objects."""
    groups = judges_by_group(rows, npcs, attack_name)
    out = {}
    for aid, anim in sorted(anims.items()):
        if not 3000 <= aid % 100000000 < 100000:
            continue
        by_judge = groups.get(aid // 1000000, groups[None])
        hits = []
        for e in anim.events:
            a, name = by_judge.get(e.args.get("BehaviorJudgeID"), (None, "")) if e.type in (1, 2) else (None, "")
            hurts = a and (a["atkPhys"] or any(a[k] for k in ELEMENTS))
            if hurts and a["opposeTarget"] and name:
                hits.append(name)
        if hits:
            out[anim_label(aid)] = " · ".join(dict.fromkeys(hits))
    path = CHARTS / f"{chr_id}.names.json"
    path.write_bytes((json.dumps(out, indent=1, ensure_ascii=False) + "\n").encode("utf-8"))


def hit_marks(a, jp, bullet):
    """The letters the chart's hit strips read for one hitbox: r/l recoil right/left when deflected, f flinch only,
    x can't be deflected, n can't be blocked, g grab, b a projectile fired; ! alone for the perilous warning."""
    if bullet and "危険" in jp:
        return "!"
    # Hits that can't be deflected often still name a deflect result in AtkParam; it never happens, so drop it.
    if a["disableJustGuard_vsGuardAttribute0"]:
        marks = "x"
    else:
        marks = {1: "r", 2: "l", 11: "f"}.get(a["justDeflectedAction"], "")
    marks += "n" if a["disableGuard_vsGuardAttribute0"] else ""
    marks += "g" if a["throwFlag"] else ""
    return marks + ("b" if bullet else "")


def write_hits(anims, rows, npcs, chr_id):
    """docs/assets/bossai/cXXXX.hits.json: {animation label: [[start s, end s, marks], ...]}, when each hitbox is
    out and what a deflect does to it, for the timing strips on the chart cards. The same hits as names.json, plus
    the perilous warning (a dummy bullet whose name says 危険) as "!"."""
    groups = judges_by_group(rows, npcs, lambda en, jp: jp)
    out = {}
    for aid, anim in sorted(anims.items()):
        if not 3000 <= aid % 100000000 < 100000:
            continue
        # An animation that imports another's events (a3092 from a8603) has none of its own.
        events = anim.events or (anims[anim.imported_from].events if anim.imported_from in anims else [])
        by_judge = groups.get(aid // 1000000, groups[None])
        hits = []
        for e in events:
            if e.type not in (1, 2):
                continue
            a, jp = by_judge.get(e.args.get("BehaviorJudgeID"), (None, ""))
            if a is None:
                continue
            warning = e.type == 2 and "危険" in jp
            hurts = a["atkPhys"] or any(a[k] for k in ELEMENTS)
            if warning or (hurts and a["opposeTarget"]):
                hits.append([round(e.start, 2), round(min(e.end, e.start + 5), 2), hit_marks(a, jp, e.type == 2)])
        if hits:
            out[anim_label(aid)] = hits
    # One line per animation, so a change shows up as one line in a diff.
    lines = [f" {json.dumps(k)}: {json.dumps(v, separators=(',', ':'))}" for k, v in out.items()]
    path = CHARTS / f"{chr_id}.hits.json"
    path.write_bytes(("{\n" + ",\n".join(lines) + "\n}\n").encode("utf-8"))


def write_combos(combos, chr_id):
    """docs/assets/bossai/cXXXX.combos.json: {battle script id: {act function: {animation: check}}}, the range and
    angle checks that keep each act's combo going, for the chart cards (a chart's "scripts" says which script
    its cards come from)."""
    path = CHARTS / f"{chr_id}.combos.json"
    path.write_bytes((json.dumps(combos, indent=1, ensure_ascii=False) + "\n").encode("utf-8"))


def starting_speffects(npcs):
    """{NpcParam id: [SpEffect ids]}: the SpEffects each row gives the character from the start."""
    rows = param("NpcParam")
    return {i: [v for k, v in rows[i].items() if re.fullmatch(r"spEffectID\d+", k) and v > 0] for i in npcs}


def map_events(entities):
    """{(map, event, template, params): [(name, args)]}: every map event run that names one of the entities. A run
    of a common_func template is keyed by the map and event that started it, plus the template's id."""
    runs = {}
    for c in calls():
        key = (c.map, c.origin, c.event, c.params) if c.origin is not None else (c.map, c.event, None, c.params)
        runs.setdefault(key, []).append(decode(c.instruction))
    return {
        k: v
        for k, v in runs.items()
        if any(x in entities for _, args in v for name, x in args.items() if "Entity" in name and isinstance(x, int))
    }


def entity_thinks(placed):
    """{entity: {think row}}: per placed enemy, every think row it runs: the one the map gives it and the ones its
    map events switch it to (Set Character AI ID)."""
    runs = {}
    for _, entity, think, _ in placed:
        if entity:
            runs.setdefault(entity, set()).add(think)
    for steps in map_events(set(runs)).values():
        for name, args in steps:
            if name == "Set Character AI ID" and args.get("Entity ID") in runs:
                runs[args["Entity ID"]].add(args["AI ID"])
    return runs


def ai_runs(runs):
    """[{(battle, logic)}]: per placed enemy, the script pairs of its think rows. One enemy's scripts share its
    AI's slots."""
    thinks = param("NpcThinkParam")
    return [{(thinks[t]["battleGoalID"], thinks[t]["logicId"]) for t in rows if t in thinks} for rows in runs.values()]


def hit_radii(placed, runs, npcs):
    """{battle script id: {radius}}: the collision radius of the enemies that run each battle script, which
    ai:GetMapHitRadius(TARGET_SELF) reads (NpcParam hitRadius, 対マップあたりの半径). A script no placed enemy
    runs gets the radii of all the character's rows, under the key None."""
    thinks, rows = param("NpcThinkParam"), param("NpcParam")

    def radius(npc):
        return round(rows[npc]["hitRadius"], 2)

    out = {None: {radius(i) for i in npcs if i in rows}}
    for _, entity, think, npc in placed:
        if npc not in rows:
            continue
        for t in runs.get(entity) or {think}:
            if t in thinks:
                out.setdefault(thinks[t]["battleGoalID"], set()).add(radius(npc))
    return out


def stats(npcs):
    """Lines with each NpcParam row's HP, posture, posture regeneration and collision radius, and how much slower
    his posture regenerates below an HP share: SpEffects like 300600 (HP 80% or less) multiply the regeneration
    rate, and they stack, so a boss with 300600-300602 regenerates at 0.6, 0.3 and 0.1 times the base."""
    npc_param, effects = param("NpcParam"), param("SpEffectParam")
    lines = ["Stats (NpcParam: hp, stamina = posture, staminaRecoverBaseVel = posture regeneration, hitRadius):"]
    for npc, ids in starting_speffects(npcs).items():
        row = npc_param[npc]
        lines.append(
            f"  {npc}: HP {row['hp']}, posture {row['stamina']}, regenerates {row['staminaRecoverBaseVel']}/s, "
            f"radius {row['hitRadius']:g} m"
        )
        rate, steps = 1.0, []
        for i in sorted(ids, key=lambda i: -effects.get(i, {}).get("conditionHp", -1)):
            e = effects.get(i, {})
            if e.get("conditionHp", -1) > 0 and e.get("staminaRecoverSpeedRate", 1) != 1:
                rate *= e["staminaRecoverSpeedRate"]
                steps.append(f"≤{e['conditionHp']:g}% HP ×{rate:.2g}")
        if steps:
            lines.append(f"    posture regeneration: {', '.join(steps)} (SpEffects multiply)")
    return lines


def write_events(npcs, entities, out):
    """events.txt: the SpEffects the character starts with, then every map event that names it, decoded. Map events
    do what the AI scripts can't see: HP thresholds, SpEffect swaps, AI swaps, leashes, health bars."""
    sp_names = names("SpEffectParam", "Japanese")

    def sp(i):
        return f"{i} {split_name(sp_names.get(i, '?'))[1] or sp_names.get(i, '?')}"

    def value(name, v):
        if isinstance(v, float):
            return f"{v:g}"
        if "Entity" in name and v in entities:
            return f"{v} (him)"
        if "SpEffect" in name and v > 0:
            return sp(v)
        return str(v)

    lines = [*stats(npcs), "", "Starting SpEffects (NpcParam spEffectID0-31):"]
    for npc, ids in starting_speffects(npcs).items():
        lines += [f"  {npc}:"] + [f"    {sp(i)}" for i in ids]
    lines += [
        "",
        "Map events that name him (entity " + ", ".join(map(str, sorted(entities))) + "), as they run.",
        "IF lines add to a condition group (negative: OR, positive: AND, 0: the event waits for it).",
        "Runs of shared common_func templates come after the map's own events.",
    ]
    found = map_events(entities)
    # A template runs once per enemy it is given: print it once, with every start listed above it.
    by_template = {}
    for map_name, event, template, params in found:
        if template:
            by_template.setdefault(template, []).append((map_name, event, params))
    for map_name, event, template, params in sorted(found, key=lambda k: (k[2] is not None, k[2] or 0, k[:2])):
        if template:
            starts = by_template.pop(template, None)
            if starts is None:
                continue
            lines += ["", f"== common_func template {template}, started by:"]
            lines += [f"     {m} event {e}, given {' '.join(map(str, p))}" for m, e, p in sorted(starts)]
            lines.append("   as run by the first of them:")
        else:
            lines += ["", f"== {map_name} event {event}"]
        for n, (name, args) in enumerate(found[map_name, event, template, params]):
            lines.append(f"  {n:3}  {name}  " + "; ".join(f"{k}: {value(k, v)}" for k, v in args.items()))
    (out / "events.txt").write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")


def write_speffects(anims, scripts_text, npcs, out):
    """speffects.txt: every SpEffect the scripts, animations or NpcParam rows mention, with its name."""
    ids = {int(n) for n in re.findall(r"\b(\d{4,7})\b", scripts_text)}
    ids |= {i for row in starting_speffects(npcs).values() for i in row}
    ids |= {e.args["SpEffectID"] for a in anims.values() for e in a.events if e.type in (66, 67)}
    rows = param("SpEffectParam")
    en, jp = names("SpEffectParam"), names("SpEffectParam", "Japanese")
    lines = [
        f"{i}\t{split_name(jp.get(i, '')).__getitem__(1) or en.get(i, '')}\t{split_name(en.get(i, ''))[0]}"
        for i in sorted(ids)
        if i in rows
    ]
    (out / "speffects.txt").write_text(
        "id\tjapanese\tenglish\n" + "\n".join(lines) + "\n", encoding="utf-8", newline="\n"
    )


def has_animations(chr_id):
    """Whether the model's anibnd has animations of its own: Inner Isshin's c5403.tae is empty, and the Folding
    Screen Monkeys' c1260.anibnd holds no TAE at all."""
    path = CHR / f"{chr_id}.anibnd.dcx"
    tae = open_bnd(path).get(f"{chr_id}.tae") if path.exists() else None
    return bool(tae and read_tae(tae))


def animation_source(chr_id, npcs, override):
    """Return the character id whose anibnd holds the animations: the override, the character itself, or the
    model its behavior rows belong to (behaviorVariationId 54000 is c5400)."""
    if override:
        return override
    if has_animations(chr_id):
        return chr_id
    for var in sorted({param("NpcParam")[i]["behaviorVariationId"] for i in npcs}):
        other = f"c{var // 10:04d}"
        if has_animations(other):
            return other
    sys.exit(f"No {chr_id}.anibnd.dcx; give the model whose animations it uses with --anim.")


@click.command(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
@click.argument("character")
@click.option("--anim", help="Character id whose animations to read, when it differs, e.g. c5400.")
def main(character, anim):
    """Extract one character, given as its id such as c5080 or 5080, or "common" for the shared scripts."""
    if character.lower() == "common":
        write_common()
        return
    chr_id = character.lower() if character.lower().startswith("c") else f"c{character}"
    chr_num = int(chr_id[1:])
    # Which think row each placed enemy runs is set in the maps, not in NpcParam; scripts can branch on it.
    placed = placements(chr_num)
    # Its own rows, and the rows its placed enemies use when they are another number's: Inner Genichiro (c7103) is
    # placed with Genichiro's, and the Seven Spears (c1020 think rows) with 1021xxxx rows of their own.
    npcs = sorted(set(npc_rows(chr_num)) | {npc for _, _, _, npc in placed})
    if not npcs:
        sys.exit(f"No NpcParam rows for {chr_id}.")
    out = OUT / chr_folder(chr_id)
    out.mkdir(parents=True, exist_ok=True)
    npc_names = names("NpcParam")
    print("NPC rows:", ", ".join(f"{i} {npc_names.get(i, '')}".strip() for i in npcs))
    for map_name, entity, think, npc in placed:
        print(f"  {map_name}: entity {entity}, NpcParam {npc} {npc_names.get(npc, '')}, think row {think}")
    goals, pairs = decompile(chr_num, npcs, placed, out)
    print("AI scripts:", ", ".join(map(str, goals)))
    scripts_text = "\n".join(p.read_text(encoding="utf-8", errors="replace") for p in out.glob("*.lua"))

    anim_id = animation_source(chr_id, npcs, anim)
    if anim_id != chr_id:
        print(f"Animations from {anim_id}.anibnd.dcx")
    anims = read_tae(open_bnd(CHR / f"{anim_id}.anibnd.dcx")[f"{anim_id}.tae"])
    rows = behaviors(npcs)
    write_attacks(rows, out)
    write_timeline(anims, rows, npcs, scripts_text, out)
    write_names(anims, rows, npcs, chr_id)
    write_hits(anims, rows, npcs, chr_id)
    write_speffects(anims, scripts_text, npcs, out)
    write_events(npcs, {entity for _, entity, _, _ in placed} - {0}, out)
    runs = entity_thinks(placed)
    radii = hit_radii(placed, runs, npcs)
    combos = reference.write(out, pairs, anims, chr_name(chr_id) or chr_id, ai_constants(), ai_runs(runs), radii)
    write_combos(combos, chr_id)
    print(f"Wrote {out}")


if __name__ == "__main__":
    main()
