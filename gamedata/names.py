"""Names people can read for character models, from the game's own health bars where it has them."""

import re
from functools import cache

from gamedata.emevd import calls, decode
from gamedata.fmg import npc_names
from gamedata.msb import placements
from gamedata.params import names

BAR = ("Display Boss Health Bar", "Display Miniboss Health Bar")
# Typos in Smithbox's row names, for models the game never names on a health bar.
SMITHBOX_FIXES = {"Chained Orge": "Chained Ogre"}
# Models whose health bar names don't make a model name: c5070 is Owl (Father)'s bird (長の梟), not Owl himself;
# c1020's bars name six different generals and spearmen, which share no words.
OVERRIDES = {"c5070": "Owl's Bird", "c1020": "Samurai General"}


@cache
def health_bars():
    """{entity id: name id} for every enemy an event gives a boss or mini-boss health bar."""
    bars = {}
    for c in calls():
        name, args = decode(c.instruction)
        if name in BAR and args.get("Disabled/Enabled") == 1:
            bars.setdefault(args["Entity ID"], args["Name ID"])
    return bars


def official_names(chr_num):
    """The health bar names of the model's placed enemies, most common first: ["Lone Shadow Masanaga the
    Spear-Bearer", "Lone Shadow Vilehand", ...]."""
    bars, text = health_bars(), npc_names()
    found = [text[bars[e]] for _, e, _, _ in placements(chr_num) if bars.get(e) in text]
    return sorted(set(found), key=lambda n: (-found.count(n), found.index(n)))


def smithbox_name(chr_num):
    """The name most of the model's NpcParam rows have in Smithbox, without its location ("Gyoubu Oniwa - Ashina
    Outskirts"), or None."""
    found = [re.sub(r"^c\d{4}_\s*|\s+-\s.*$", "", n.partition(" -- ")[0]) for i, n in names("NpcParam").items()
             if i // 10000 == chr_num]  # fmt: skip
    found = [n for n in found if n]
    if not found:
        return None
    name = max(found, key=found.count)  # the first of the most common: c5430 is Isshin Ashina, not the Tengu
    return SMITHBOX_FIXES.get(name, name)


@cache
def chr_name(chr_id):
    """The model's name: its health bar name ("Isshin, the Sword Saint"), the words its bosses' names share when
    several bosses use it ("Lone Shadow" for Masanaga, Vilehand and the Longswordsman), else Smithbox's name."""
    if chr_id in OVERRIDES:
        return OVERRIDES[chr_id]
    num = int(chr_id[1:])
    bars = official_names(num)
    if bars:
        words = [b.split() for b in bars]
        shared = next((n for n in range(min(map(len, words))) if len({w[n] for w in words}) > 1), min(map(len, words)))
        return " ".join(words[0][:shared]) if shared else bars[0]
    return smithbox_name(num)


@cache
def chr_folder(chr_id):
    """A folder name people can read: "c5080-Gyoubu-Oniwa"; just "c5080" when the model has no name."""
    name = chr_name(chr_id)
    return f"{chr_id}-{re.sub(r'[^A-Za-z0-9]+', '-', name).strip('-')}" if name else chr_id
