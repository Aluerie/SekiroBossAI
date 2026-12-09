"""Read the game's text (msg/engus/*.msgbnd.dcx): item names, NPC names as the health bars show them, and so on."""

import struct
from functools import cache

from gamedata.archives import open_bnd
from gamedata.paths import MSG


def read_fmg(data):
    """{id: text} from an FMG (version 2, as in Sekiro). Ids are stored as ranges, each pointing into one table of
    string offsets; an empty entry has offset 0 and is left out."""
    groups, _, _, offsets_at = struct.unpack_from("<iiiq", data, 0x0C)
    out = {}
    for g in range(groups):
        index, first, last, _ = struct.unpack_from("<iiii", data, 0x28 + 0x10 * g)
        for n, text_id in enumerate(range(first, last + 1)):
            (at,) = struct.unpack_from("<q", data, offsets_at + 8 * (index + n))
            if at:
                end = at
                while data[end : end + 2] != b"\0\0":
                    end += 2
                out[text_id] = data[at:end].decode("utf-16-le")
    return out


@cache
def texts(archive, name):
    """{id: text} of one FMG, e.g. texts("item", "NPC名") for NPC names."""
    return read_fmg(open_bnd(MSG / f"{archive}.msgbnd.dcx")[f"{name}.fmg"])


def npc_names():
    """{name id: name}: the names health bars and lock-on show, e.g. 905400 Isshin, the Sword Saint."""
    return texts("item", "NPC名")
