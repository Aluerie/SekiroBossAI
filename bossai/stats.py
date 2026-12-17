"""Boss stats for the website: HP, posture and their scaling, from NpcParam, SpEffectParam and ClearCountCorrectParam.

Usage: uv run python -m bossai.stats [c5080 ...]
Writes docs/assets/bossai/cXXXX.stats.json for the models given, or for every model a page's stats block names
(<div class="bossai-stats" data-chr="c1370 c1380">). The page's script draws the table; "📈 Scaling" on the website
explains the numbers.

How the game scales an enemy (see docs/Scaling.md for what has been checked in game):

- NpcParam growthDopingSpEffectID is the area scaling: a SpEffect whose rates multiply HP, posture, attack and so on.
  With isDopingProgressOffset set, its last digit moves with story progress (the names say 0 morning, 1 midday,
  2 evening, 3 night, 4 night with the Demon Bell); the Demon Bell moves it one step up. A Charmless first
  playthrough uses the series 700 higher (7010 -> 7710); Charmless NG+ goes back to the normal one.
- On NG+ the row's GameClearSpEffectID (same digit) multiplies on top, and so does ClearCountCorrectParam row N
  (N = NG+N; Charmless: 100 + N). That row's SuperArmorDamageRate scales poise damage taken, so poise is divided by it.
- Charmless also adds HardModeSpEffectID (for bosses: XP only).
"""

import json
import math
import re
import sys
from pathlib import Path

import click

from gamedata.fmg import npc_names
from gamedata.hkxpwv import part_groups
from gamedata.msb import placements
from gamedata.names import health_bars
from gamedata.params import names, param

DOCS = Path(__file__).parent.parent / "docs"
CHARTS = DOCS / "assets" / "bossai"
TIMES = ("Morning", "Midday", "Evening", "Night")
# (what, SpEffectParam rate, ClearCountCorrectParam rate)
RATES = (
    ("hp", "maxHpRate", "MaxHpRate"),
    ("posture", "maxStaminaRate", "MaxStaminaRate"),
    ("regen", "staminaRecoverSpeedRate", "StaminaRevoverSpeedRate"),
    ("attack", "physicsAttackPowerRate", "PhysicsAttackRate"),
    ("postureAttack", "staminaAttackRate", "StaminaAttackRate"),
)
CYCLES = range(8)  # NG, NG+1 ... NG+7
# What a boss takes from each kind of the player's attacks: (label, the attacks, damage field, posture field), named
# as in the author's SekiroNotes. The kind is the attack's AtkParam_Pc atkAttribute (posture: staminaPhysicsAttribute);
# the elements are its atkMag/atkFire/atkThun/atkDarkCorrection on the weapon's attackBase. Guard-piercing is the
# files' "dark", which the game's loading screens call a Piercing Attack: it damages through a guard. Combat arts
# spending Spirit Emblems deal it instead of physical damage (Ashina Cross: 200/400, physical 133/267 with no
# emblems). Left out: the Loaded Spear's pulls (attribute B: no damage, and thrust for posture).
KINDS = (
    ("Slash", "Kusabimaru's swings and most combat arts", "slashDamageCutRate", "slashStaminaDmgRate"),
    (
        "Thrust",
        "Kusabimaru's thrusts, Spiral Spear, Shadowrush's stab, the Loaded Spear's thrusts",
        "thrustDamageCutRate",
        "thrustStaminaDmgRate",
    ),
    (
        "Strike",
        "kicks, Praying Strikes, the Loaded Spear's cleave, Ceramic Shard, Sen Throw",
        "lightHitDamageCutRate",
        "lightHitStaminaDmgRate",
    ),
    ("Axe Strike", "the Loaded Axe and Fang and Blade's axe", "heavyHitDamageRate", "heavyHitStaminaDmgRate"),
    ("Stomp", "the jump kick, Senpou Leaping Kicks' downward kick", "antiGroundDamageRate", "antiGroundStaminaDmgRate"),
    (
        "Shockwave",
        "Dragon Flash, Senpou Leaping Kicks' leap, Projected Force",
        "antiAirDamageRate",
        "antiAirStaminaDmgRate",
    ),
    (
        "Projectile",
        "the Loaded Shuriken, Gouging Top, Phantom Kunai",
        "lightShootDamageRate",
        "lightShootStaminaDmgRate",
    ),
    (
        "No attribute",
        "the Phantom Kunai's butterflies, the upgraded Axe's and Mist Raven's explosions",
        "neutralDamageCutRate",
        "neutralStaminaDmgRate",
    ),
    # Firecrackers do no damage, and posture damage (15) only to beasts.
    ("Firecracker", "the Loaded Firecracker, on a beast", None, "attriAStaminaDmgRate"),
    ("Deathblow", "deathblow damage", "ninsatsuDamageRate", "ninsatuStaminaDmgRate"),
    (
        "Guard-piercing",
        "combat arts spending Spirit Emblems (Ashina Cross, One Mind, Floating Passage, Spiral Cloud "
        "Passage, Sakura Dance, Dragon Flash, Whirlwind Slash, Shadowfall's aerial hits), Gouging Top, Lazulite "
        "Shuriken, Spiral Spear, Piercing Sabimaru, Projected Force",
        "darkDamageCutRate",
        None,
    ),
    (
        "Magic",
        "Divine Confetti, Mortal Draw, Bestowal Ninjutsu, the Lazulite Axe, Sacred Flame and Shuriken, "
        "the Butterfly Phantom Kunai",
        "magicDamageCutRate",
        None,
    ),
    ("Fire", "Flame Vent, Sparking Axe, Leaping Flame, Great Feather Mist Raven, burning", "fireDamageCutRate", None),
    ("Lightning", "Lightning Reversal", "thunderDamageCutRate", None),
)
# Every enemy takes these while airborne (SpEffect 400240): an NpcParam row with the same rates always counts as such.
AIRBORNE = 400240
# Starting SpEffects that cut every kind of damage alike, by their name on the website.
DEFENCES = {230640: "Apparition Defence", 230641: "Apparition Defence", 230642: "Apparition Defence"}
# What the NPC part groups of a model are (gamedata.hkxpwv), for the groups NpcParam gives a multiplier.
PARTS = {
    "c5080": {
        1: "the horse's head and neck",
        2: "Gyoubu's head, chest and upper arms",
        3: "the horse's chest and front legs, Gyoubu's forearms and legs",
        4: "the horse's back and hind legs",
    },
    "c1370": {1: "head and neck", 2: "body and legs"},
    "c5100": {1: "head"},
}
PARTS["c1380"] = PARTS["c1370"]
PARTS_LIKE = {1380: 1370}  # the Sakura Bull is the Blazing Bull with other params: same model physics
# Captions for a model's part pictures when it has several (docs/assets/bossai/parts/cXXXX-N.webp).
PART_CAPTIONS = {"c5100-1": "With his head", "c5100-2": "Headless, his head in his hand"}


def area_and_step(name):
    """("Ashina Outskirts", "Morning") from "Area Scaling - Ashina Outskirts (Morning)"."""
    name = re.sub(r"^Area Scaling - ", "", name or "")
    m = re.match(r"(.*) \(([^()]*Demon Bell)\)$", name)
    if m:
        return m.group(1), m.group(2).replace("Demon Bell", "Bell")
    m = re.match(r"(.*) \((" + "|".join(TIMES) + r")\)$", name)
    return (m.group(1), m.group(2)) if m else (name, "Normal")


def rates(effect, kind):
    """{what: rate} of a SpEffect (kind "sp") or ClearCountCorrectParam row (kind "cc"); 1 where it has none."""
    col = 1 if kind == "sp" else 2
    return {r[0]: (effect or {}).get(r[col], 1.0) or 1.0 for r in RATES}


def floor(x):
    """Round down, past float32 noise: 4.35 is stored as 4.3499999."""
    return math.floor(x + 1e-3)


def regen_steps(npc_row, effects):
    """[[HP %, multiplier]]: starting SpEffects like 300600 slow posture regeneration below an HP share; they stack."""
    ids = [v for k, v in npc_row.items() if re.fullmatch(r"spEffectID\d+", k) and v > 0]
    rate, steps = 1.0, []
    for i in sorted(ids, key=lambda i: -effects.get(i, {}).get("conditionHp", -1)):
        e = effects.get(i, {})
        if e.get("conditionHp", -1) > 0 and e.get("staminaRecoverSpeedRate", 1) != 1:
            rate *= e["staminaRecoverSpeedRate"]
            steps.append([round(e["conditionHp"]), round(rate, 3)])
    return steps


def fights(chr_num):
    """Every placed enemy of the model that gets a health bar, once per distinct NpcParam row."""
    bars, text = health_bars(), npc_names()
    placed = placements(chr_num)
    # The Folding Screen Monkeys' bar is on their group entity (2000800), not on each monkey (2000801-2000804): a
    # model with no bar of its own takes the bar of the entity its id rounds down to.
    group = not any(bars.get(e) in text for _, e, _, _ in placed)
    out, seen = [], set()
    for map_name, entity, _, row in placed:
        bar = bars.get(entity) or (bars.get(entity - entity % 10) if group else None)
        if bar not in text or row in seen:
            continue
        seen.add(row)
        out.append((text[bar], map_name, row))
    return out


def shown(fight):
    """What the page shows of a fight: all but the row it comes from."""
    return {k: v for k, v in fight.items() if k not in ("row", "rowName", "map")}


def stats(chr_num):
    npc, effects, cc = param("NpcParam"), param("SpEffectParam"), param("ClearCountCorrectParam")
    sp_names, row_names = names("SpEffectParam"), names("NpcParam")
    out = []
    for name, map_name, row in fights(chr_num):
        r = npc[row]
        growth, clear, hard = r["growthDopingSpEffectID"], r["GameClearSpEffectID"], r["HardModeSpEffectID"]
        digits = range(5) if r["isDopingProgressOffset"] else range(1)
        area = area_and_step(sp_names.get(growth))[0] if growth > 0 else ""
        steps = []
        for d in digits:
            g = effects.get(growth + d) if growth > 0 else None
            if growth > 0 and g is None:
                continue  # no step for that time in this area
            label = area_and_step(sp_names.get(growth + d))[1] if growth > 0 else "Normal"
            step = {"label": label}
            for charmless in (False, True):
                # A Charmless first playthrough has its own area scaling, 700 higher: Gyoubu Charmless at dawn has
                # 3062 HP (2552 * 1.2 from 7710). Charmless NG+ goes back to the normal series: 13321 on NG+1 is
                # 2552 * 4.35 * 1.2, from 7010.
                area_rates = rates(g, "sp")
                first_rates = rates(effects.get(growth + 700 + d, g) if charmless else g, "sp")
                hard_rates = rates(effects.get(hard) if charmless and hard > 0 else None, "sp")
                cycle_rates = rates(effects.get(clear + d) if clear > 0 else None, "sp")

                def mult(what, n, charmless=charmless, a=area_rates, f=first_rates, h=hard_rates, c=cycle_rates):
                    """NG+n's multiplier: area, Charmless, and on NG+ the cycle SpEffect and ClearCountCorrectParam."""
                    if not n:
                        return f[what] * h[what]
                    return a[what] * h[what] * c[what] * rates(cc.get(n + (100 if charmless else 0)), "cc")[what]

                bases = {"hp": r["hp"], "posture": r["stamina"], "regen": r["staminaRecoverBaseVel"]}
                # The game drops the fraction: Gyoubu's NG+7 HP is 16651 (2552 * 4.35 * 1.5 = 16651.8).
                values = {w: [floor(b * mult(w, n)) for n in CYCLES] for w, b in bases.items()}
                values |= {w: [round(mult(w, n) + 1e-9, 3) for n in CYCLES] for w in ("attack", "postureAttack")}
                # Poise (superArmorDurability) only scales on NG+, by the poise damage the cycle's row lets through.
                sa = [cc[n + (100 if charmless else 0)]["SuperArmorDamageRate"] if n else 1 for n in CYCLES]
                values["poise"] = [floor(r["superArmorDurability"] / x) for x in sa]
                step["charmless" if charmless else "normal"] = values
            steps.append(step)
        kinds, defence, airborne = resistances(r, effects)
        fight = {
            "row": row,
            "name": name,
            "rowName": row_names.get(row, ""),
            "area": area,
            "map": map_name,
            "hp": r["hp"],
            "posture": r["stamina"],
            "regen": r["staminaRecoverBaseVel"],
            "regenSteps": regen_steps(r, effects),
            "poison": r["resist_poison"],
            "resist": kinds,
            "defence": defence,
            "airborne": airborne,
            "parts": body_parts(f"c{chr_num:04d}", r),
            "partsImages": parts_images(chr_num),
            "steps": steps,
        }
        # Two rows the same in all that is shown (Lady Butterfly's 50900000 and 50900001) are one fight here.
        if not any(shown(f) == shown(fight) for f in out):
            out.append(fight)
    return out


def parts_images(chr_num):
    """A model viewer's pictures of the part groups, put in docs/assets/bossai/parts by hand: [["parts/c5080.webp",
    caption], ...]. A model with several (the Guardian Ape before and after he loses his head) names them
    cXXXX-1.webp, cXXXX-2.webp, ..., with captions in PART_CAPTIONS. A model whose part groups are another's
    shows that one's pictures (PARTS_LIKE)."""
    chr_num = PARTS_LIKE.get(chr_num, chr_num)
    found = sorted((CHARTS / "parts").glob(f"c{chr_num:04d}*.webp"))
    return [[f"parts/{p.name}", PART_CAPTIONS.get(p.stem, "")] for p in found]


def body_parts(chr_name, r):
    """The parts of the model that take more or less than normal: label, the ragdoll bodies, damage, posture."""
    out = []
    bodies = part_groups(chr_name)
    for g in sorted({g for _, g in bodies} - {0}):
        d, p = (round(r.get(f"{k}_DamageGroup{g}", 1), 3) for k in ("damageRate", "staminaDamageRate"))
        if abs(d - 1) > 1e-6 or abs(p - 1) > 1e-6:
            label = PARTS.get(chr_name, {}).get(g, f"part group {g}")
            out.append({"part": label, "bodies": [b for b, x in bodies if x == g], "damage": d, "posture": p})
    return out


def sp_field(field, columns):
    """The SpEffectParam field that scales the same thing as an NpcParam damage or posture field, or None."""
    for f in (
        field,
        "def" + field[0].upper() + field[1:],
        "def" + field[0].upper() + field[1:].replace("DamageRate", "DmgRate"),
    ):
        if f in columns:
            return f
    return None


def resistances(r, effects):
    """What this NpcParam row takes more or less than normal from, with its starting SpEffects.

    Returns (kinds: [{kind, attacks, damage, posture}], defence: {name, rate} or None, airborne: bool). A starting
    SpEffect cutting all kinds alike is the defence (Apparition Defence); the others multiply into the kinds (the
    Sword Saint's lightning x0.25).
    """
    columns = next(iter(effects.values())).keys()
    start = [s for s in (r[f"spEffectID{i}"] for i in range(32)) if s > 0 and s in effects]
    defence = None
    rates = {}  # NpcParam field -> multiplier
    for _, _, dmg, stam in KINDS:
        for f in (dmg, stam):
            if f:
                rates[f] = r[f]
    for s in start:
        own = {f: effects[s][sf] for f in rates if (sf := sp_field(f, columns))}
        # Deathblow damage stays whole: the defence doesn't save him from a deathblow.
        cut = {round(x, 3) for f, x in own.items() if f != "ninsatsuDamageRate"}
        if len(cut) == 1 and abs(next(iter(cut)) - 1) > 1e-6:
            defence = {
                "name": DEFENCES.get(s, names("SpEffectParam").get(s, str(s))),
                "rate": round(next(iter(own.values())), 3),
            }
            continue
        for f, x in own.items():
            rates[f] *= x
    air = effects[AIRBORNE]
    airborne = all(
        abs(rates[f] - air[sp_field(f, columns)]) < 1e-6
        for f in ("lightShootDamageRate", "lightShootStaminaDmgRate", "antiAirDamageRate", "antiAirStaminaDmgRate")
    )
    out = []
    for label, attacks, dmg, stam in KINDS:
        if airborne and label in ("Projectile", "Shockwave"):
            continue
        d = round(rates[dmg], 3) if dmg else None
        p = round(rates[stam], 3) if stam else None
        if label == "Firecracker" and p == 0:
            p = None  # zero on almost every row: only beasts take firecracker posture damage at all
        if any(x is not None and abs(x - 1) > 1e-6 for x in (d, p)):
            out.append({"kind": label, "attacks": attacks, "damage": d, "posture": p})
    return out, defence, airborne


def page_models():
    """Every model a page's stats block names."""
    found = set()
    for f in DOCS.glob("*.md"):
        for chrs in re.findall(r'class="bossai-stats"[^>]*data-chr="([^"]+)"', f.read_text(encoding="utf-8")):
            found |= set(chrs.split())
    return sorted(found)


@click.command(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
@click.argument("models", nargs=-1)
def main(models):
    """Write the stats of the models given (c5080 or 5080), or of every model a page's stats block names."""
    models = [m.lower() if m.lower().startswith("c") else f"c{m}" for m in models] or page_models()
    if not models:
        sys.exit("No models given, and no page has a stats block.")
    for chr_id in models:
        data = stats(int(chr_id[1:]))
        if not data:
            print(f"{chr_id}: no placed enemy with a health bar")
            continue
        path = CHARTS / f"{chr_id}.stats.json"
        path.write_text(
            json.dumps({"fights": data}, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n"
        )
        print(f"{chr_id}: {', '.join(f['name'] for f in data)} -> {path.name}")


if __name__ == "__main__":
    main()
