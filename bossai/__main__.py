"""Extract what is needed to read an enemy's AI: decompiled Lua scripts, attack data and animation timelines.

Usage: uv run python -m bossai c5080
Writes bossai/out/c5080/, and the generated reference part of its README.md. Some characters reuse another
model's animations (Isshin Ashina, c5430, plays the Sword Saint's c5400 ones): then the animations come from the
model their BehaviorParam rows belong to, or from --anim. Paths to the game and tools are in gamedata/paths.py.
"""

import argparse
import csv
import re
import subprocess
import sys
import tempfile
from pathlib import Path

from bossai import reference
from gamedata.archives import open_bnd
from gamedata.params import enum, names, param
from gamedata.paths import CHR, LUA_DECOMPILER, SCRIPTS
from gamedata.tae import read_tae

OUT = Path(__file__).parent / "out"
# SpEffects that almost every animation adds; they only clutter the timeline.
NOISE = {400300, 200004}


def split_name(text):
    """Smithbox row names read 'English -- Japanese'. Return both parts, the prefix like 'c5080_' removed."""
    en, _, jp = text.partition(" -- ")

    def strip(s):
        return re.sub(r"^c\d{4}_\s*", "", s.strip())

    return strip(en), strip(jp)


def npc_rows(chr_num):
    """Return the NpcParam ids for a character: rows whose id starts with its number."""
    return sorted(i for i in param("NpcParam") if i // 10000 == chr_num)


def decompile(npcs, out):
    """Decompile every battle and logic script the character's NPC rows use. Return the script ids and the
    (battle, logic) pairs the think rows name."""
    # Map events can switch an enemy to a think row no NpcParam row names (the Sword Saint's later phases use
    # 54000100), so take every think row that starts with the character's number too.
    chr_num = npcs[0] // 10000
    rows = set(npcs) | {i for i in param("NpcThinkParam") if i // 10000 == chr_num}
    # A think row names a battle script and a logic script; fetch only those (Fire Isshin borrows the Sword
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


def behaviors(npcs):
    """Return [(judge id, behavior row, attack row or None, names)] for the character's BehaviorParam rows."""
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
                a = atk.get(bullets[b["refId"]]["atkId_Bullet"])
            rows.append((rid % 1000, rid, b, a, split_name(names("BehaviorParam", "Japanese").get(rid, ""))))
    return rows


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
            w.writerow(
                [
                    judge,
                    rid,
                    kind,
                    en,
                    jp,
                    a["atkPhys"],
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


def write_timeline(anims, rows, scripts_text, out):
    """timeline.txt: per animation, its hitboxes, bullets and SpEffects with timings."""
    by_judge = {judge: (a, jp or en) for judge, _, _, a, (en, jp) in rows}
    sp_names = names("SpEffectParam", "Japanese")
    used = {int(n) for n in re.findall(r"\b(\d{4,5})\b", scripts_text)}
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
            e for e in anim.events if e.type in (1, 2) or (e.type in (66, 67) and e.args.get("SpEffectID") not in NOISE)
        ]
        length = max((e.end for e in anim.events if e.end < 1000), default=0)
        mark = "*" if aid % 100000000 in used else " "
        label = f"a{aid}" if aid < 100000000 else f"a{aid // 1000000:03d}_{aid % 100000000}"
        lines.append(
            f"{mark} {label}  ~{length:.2f}s{'  (events imported from another animation)' if anim.imported else ''}"
        )
        for e in hits:
            span = f"{e.start:6.2f}-{min(e.end, 99):5.2f}"
            if e.type in (1, 2):
                judge = e.args["BehaviorJudgeID"]
                a, name = by_judge.get(judge, (None, "?"))
                what = "HIT" if e.type == 1 else "BULLET"
                extra = "" if a else "  [no AtkParam]"
                lines.append(f"    {span} {what} j{judge} {name}{extra}")
            else:
                sid = e.args["SpEffectID"]
                lines.append(f"    {span} SPFX {sid} {split_name(sp_names.get(sid, '?'))[1] or sp_names.get(sid, '?')}")
    missing = sorted(n for n in used if 3000 <= n < 4000 and n not in anims)
    if missing:
        lines += [
            "",
            "Animation ids in the AI scripts that this character does not have: " + " ".join(map(str, missing)),
        ]
    (out / "timeline.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")


def write_speffects(anims, scripts_text, out):
    """speffects.txt: every SpEffect the scripts or animations mention, with its name."""
    ids = {int(n) for n in re.findall(r"\b(\d{4,7})\b", scripts_text)}
    ids |= {e.args["SpEffectID"] for a in anims.values() for e in a.events if e.type in (66, 67)}
    rows = param("SpEffectParam")
    en, jp = names("SpEffectParam"), names("SpEffectParam", "Japanese")
    lines = [
        f"{i}\t{split_name(jp.get(i, '')).__getitem__(1) or en.get(i, '')}\t{split_name(en.get(i, ''))[0]}"
        for i in sorted(ids)
        if i in rows
    ]
    (out / "speffects.txt").write_text("id\tjapanese\tenglish\n" + "\n".join(lines) + "\n", encoding="utf-8")


def animation_source(chr_id, npcs, override):
    """Return the character id whose anibnd holds the animations: the override, the character itself, or the
    model its behavior rows belong to (behaviorVariationId 54000 is c5400)."""
    if override:
        return override
    if (CHR / f"{chr_id}.anibnd.dcx").exists():
        return chr_id
    for var in sorted({param("NpcParam")[i]["behaviorVariationId"] for i in npcs}):
        other = f"c{var // 10:04d}"
        if (CHR / f"{other}.anibnd.dcx").exists():
            return other
    sys.exit(f"No {chr_id}.anibnd.dcx; give the model whose animations it uses with --anim.")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("chr", help="character id, e.g. c5080")
    parser.add_argument("--anim", help="character id whose animations to read, when it differs, e.g. c5400")
    args = parser.parse_args()
    chr_id = args.chr.lower() if args.chr.lower().startswith("c") else f"c{args.chr}"
    chr_num = int(chr_id[1:])
    out = OUT / chr_id
    out.mkdir(parents=True, exist_ok=True)

    npcs = npc_rows(chr_num)
    if not npcs:
        sys.exit(f"No NpcParam rows for {chr_id}.")
    npc_names = names("NpcParam")
    print("NPC rows:", ", ".join(f"{i} {npc_names.get(i, '')}".strip() for i in npcs))
    goals, pairs = decompile(npcs, out)
    print("AI scripts:", ", ".join(map(str, goals)))
    scripts_text = "\n".join(p.read_text(encoding="utf-8", errors="replace") for p in out.glob("*.lua"))

    anim_id = animation_source(chr_id, npcs, args.anim)
    if anim_id != chr_id:
        print(f"Animations from {anim_id}.anibnd.dcx")
    anims = read_tae(open_bnd(CHR / f"{anim_id}.anibnd.dcx")[f"{anim_id}.tae"])
    rows = behaviors(npcs)
    write_attacks(rows, out)
    write_timeline(anims, rows, scripts_text, out)
    write_speffects(anims, scripts_text, out)
    reference.write(out, pairs, anims, npc_names.get(npcs[0], chr_id))
    print(f"Wrote {out}")


if __name__ == "__main__":
    main()
