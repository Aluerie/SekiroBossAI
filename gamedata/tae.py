"""Read Sekiro TAE files (TimeAct, 64-bit TAE3) with DSAnimStudio's event template."""

import struct
import xml.etree.ElementTree as ET
from dataclasses import dataclass, field
from functools import cache

from gamedata.paths import TAE_TEMPLATE

FMT = {
    "s8": "b",
    "u8": "B",
    "b": "?",
    "s16": "h",
    "u16": "H",
    "s32": "i",
    "u32": "I",
    "f32": "f",
    "s64": "q",
    "u64": "Q",
}


@dataclass
class Event:
    start: float
    end: float
    type: int
    name: str
    args: dict


@dataclass
class Animation:
    id: int
    events: list = field(default_factory=list)
    imported_from: int | None = None  # the animation whose events this one copies (a3092 copies a8603)


@cache
def template(bank="14"):
    """Return {event type: (name, [(arg name, struct type)])} for a template bank (14 = Sekiro characters)."""
    events = {}
    for b in ET.parse(TAE_TEMPLATE).getroot().iter("bank"):
        if b.get("id") != bank:
            continue
        for ev in b.iter("event"):
            args = [(f.get("name") or f"arg{i}", FMT[f.tag]) for i, f in enumerate(ev) if f.tag in FMT]
            events[int(ev.attrib["id"])] = (ev.get("name") or f"Event{ev.get('id')}", args)
    return events


def read_tae(data):
    """Return {animation id: Animation} from TAE bytes."""

    def q(o):
        return struct.unpack_from("<q", data, o)[0]

    def i32(o):
        return struct.unpack_from("<i", data, o)[0]

    events_t = template()
    anims = {}
    count, table = i32(0x54), q(0x58)
    for k in range(count):
        aid, at = q(table + 16 * k), q(table + 16 * k + 8)
        headers, file_ref, n = q(at), q(at + 24), i32(at + 32)
        # A file reference of type 1 imports another animation: its data starts with an offset, then that id.
        anim = Animation(aid, imported_from=i32(q(file_ref + 8) + 8) if q(file_ref) == 1 else None)
        for e in range(n):
            h = headers + 24 * e
            start, end = struct.unpack_from("<f", data, q(h))[0], struct.unpack_from("<f", data, q(h + 8))[0]
            ev = q(h + 16)
            kind = i32(ev)
            name, fields = events_t.get(kind, (f"Event{kind}", []))
            args, pos = {}, q(ev + 8)
            for arg, fmt in fields:
                if pos + struct.calcsize(fmt) > len(data):
                    break
                args[arg] = struct.unpack_from("<" + fmt, data, pos)[0]
                pos += struct.calcsize(fmt)
            anim.events.append(Event(start, end, kind, name, args))
        anim.events.sort(key=lambda e: (e.start, e.end))
        anims[aid] = anim
    return anims
