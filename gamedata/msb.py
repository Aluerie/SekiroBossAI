"""Find where a character is placed in the maps, and with which NpcParam and NpcThinkParam rows."""

import struct
from functools import cache

from gamedata.archives import read_dcx
from gamedata.params import param
from gamedata.paths import MAPSTUDIO


@cache
def maps():
    """{map name: unpacked MSB bytes} for every unpacked map."""
    return {path.name.split(".")[0]: read_dcx(path) for path in sorted(MAPSTUDIO.glob("*.msb.dcx"))}


def placements(chr_num):
    """[(map, entity id, think row, NpcParam row)] for every enemy of the character in the maps' MSB files.

    Rather than reading the whole MSB layout, this looks for an enemy's type data, which starts with its think row
    followed by its NpcParam row: two int32s side by side, both real rows. The enemy belongs to the character of its
    think row (the id starts with the character number), which is usually also the NpcParam row's, but a refight
    can give a character its own think rows on another one's NpcParam row: Inner Isshin runs think 54030000 on the
    Sword Saint's 54000000. The entity id, which event scripts use, is 0x60 bytes before the NpcParam row."""
    npcs = param("NpcParam")
    found = set()
    for map_name, data in maps().items():
        for think in (i for i in param("NpcThinkParam") if i and i // 10000 == chr_num):
            needle = struct.pack("<i", think)
            at = data.find(needle, 0x60)
            while at != -1:
                (npc,) = struct.unpack_from("<i", data, at + 4) if at + 8 <= len(data) else (0,)
                if at % 4 == 0 and npc in npcs and npc:
                    (entity,) = struct.unpack_from("<i", data, at + 4 - 0x60)
                    found.add((map_name, entity, think, npc))
                at = data.find(needle, at + 1)
    return sorted(found)


@cache
def position(map_name, entity):
    """(x, y, z) where the part with this entity id stands in a map, or None. These are the coordinates the game
    keeps for the player too, so SoulSplitter's position splits use them.

    A part starts with the offset of its name, and has its position at 0x20 and the offset of its entity data, which
    starts with the entity id, at 0x60. Every offset counts from the start of the part."""
    data = maps()[map_name]
    needle = struct.pack("<i", entity)
    at = data.find(needle)
    while at != -1:
        for start in range(max(at - 0x400, 0), at - 0x60, 4):
            (name_at,) = struct.unpack_from("<q", data, start)
            (entity_at,) = struct.unpack_from("<q", data, start + 0x60)
            if entity_at == at - start and 0x60 < name_at < 0x400:
                return struct.unpack_from("<3f", data, start + 0x20)
        at = data.find(needle, at + 1)
    return None
