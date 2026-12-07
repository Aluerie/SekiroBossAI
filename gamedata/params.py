"""Decode Sekiro params with Smithbox's field layouts, and look up Smithbox's row names."""

import json
import re
import struct
import xml.etree.ElementTree as ET
from functools import cache

from gamedata.archives import open_bnd
from gamedata.paths import GAMEPARAM, PARAM_DEFS, ROW_NAMES

TYPES = {"s8": "b", "u8": "B", "dummy8": "B", "s16": "h", "u16": "H", "s32": "i", "u32": "I", "f32": "f"}
SIZES = {"fixstr": 1, "fixstrW": 2}

# Param file name -> Smithbox definition, where they differ.
DEFS = {
    "AtkParam_Npc": "AtkParam",
    "AtkParam_Pc": "AtkParam",
    "Bullet": "BulletParam",
    "SpEffectParam": "SpEffect",
    "BehaviorParam_PC": "BehaviorParam",
}


@cache
def gameparam(path=GAMEPARAM):
    """Return {param name: bytes} from gameparam.parambnd.dcx."""
    return {name.removesuffix(".param"): blob for name, blob in open_bnd(path).items()}


@cache
def layout(definition):
    """Return a Smithbox definition's layout: ([(field, struct type, byte offset, first bit or None, bit count)],
    row size)."""
    fields, pos, group_size, group_start, used = [], 0, None, 0, 0
    for field in ET.parse(PARAM_DEFS / f"{definition}.xml").getroot().iter("Field"):
        m = re.match(r"(\w+)\s+(\w+)(?:\[(\d+)\])?(?::(\d+))?", field.attrib["Def"])
        if not m:
            raise ValueError(f"{definition}.xml: can't read field {field.attrib['Def']!r}")
        kind, name, length, bits = m.groups()
        size = SIZES.get(kind) or struct.calcsize(TYPES[kind])
        if bits:
            if group_size != size or used + int(bits) > 8 * size:
                group_size, group_start, used = size, pos, 0
                pos += size
            fields.append((name, TYPES[kind], group_start, used, int(bits)))
            used += int(bits)
            continue
        group_size = None
        if kind not in SIZES and kind != "dummy8":
            fields.append((name, TYPES[kind], pos, None, None))
        pos += size * int(length or 1)
    return fields, pos


@cache
def param(name):
    """Return {row id: {field: value}} for a param in the game's gameparam, bit fields included."""
    data = gameparam()[name]
    fields, size = layout(DEFS.get(name, name))
    count = struct.unpack_from("<H", data, 0xA)[0]
    index = [struct.unpack_from("<iiqq", data, 0x40 + 24 * i) for i in range(count)]
    if count > 1 and index[1][2] - index[0][2] != size:
        raise ValueError(f"{name}: the definition does not match the row size")
    rows = {}
    for rid, _, off, _ in index:
        row = {}
        for field, fmt, pos, bit, bits in fields:
            value = struct.unpack_from("<" + fmt, data, off + pos)[0]
            row[field] = value if bit is None else (value >> bit) & ((1 << bits) - 1)
        rows[rid] = row
    return rows


@cache
def names(name, language="English"):
    """Return {row id: name} from Smithbox's row names for a param."""
    path = ROW_NAMES / language / f"{name}.json"
    if not path.exists():
        return {}
    entries = json.loads(path.read_text(encoding="utf-8"))["Entries"]
    return {e["ID"]: e["Entries"][0] for e in entries if e["Entries"] and e["Entries"][0]}


@cache
def enum(name):
    """Return {value: label} for one of Smithbox's param enums, e.g. ATKPARAM_ATKATTR_TYPE."""
    data = json.loads((PARAM_DEFS.parent / "Param Enums" / f"{name}.json").read_text(encoding="utf-8"))
    return {int(o["Key"]): o["Names"][0]["Text"] for o in data["Options"]}
