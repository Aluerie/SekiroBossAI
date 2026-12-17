"""Read Sekiro's event scripts (event/*.emevd.dcx): which map events do what to which character.

Instruction names and argument layouts come from DarkScript3's definitions (`EMEDF`). An event can be a template
that takes parameters: `calls()` fills them in from every place that starts it (Initialize Event, or Initialize
Common Event for the templates in common_func.emevd), so the instructions it returns have concrete entity ids."""

import json
import re
import struct
from dataclasses import dataclass, field
from functools import cache

from gamedata.archives import read_dcx
from gamedata.paths import EMEDF, EVENTS

# EMEDF argument types: struct format and size.
TYPES = {0: "B", 1: "H", 2: "I", 3: "b", 4: "h", 5: "i", 6: "f", 8: "I"}
INIT_EVENT = (2000, 0)  # Initialize Event: slot, event id, parameters...
INIT_COMMON = (2000, 6)  # Initialize Common Event: event id, parameters...


@dataclass
class Instruction:
    bank: int
    index: int
    args: bytes

    @property
    def key(self):
        return self.bank, self.index


@dataclass
class Event:
    map: str
    id: int
    instructions: list[Instruction]
    # (instruction index, target byte in its args, source byte in the parameters, byte count)
    params: list[tuple[int, int, int, int]] = field(default_factory=list)


@cache
def definitions():
    """{(bank, index): (name, [(arg name, type)])}. DarkScript3's file has comments and trailing commas."""
    text = re.sub(r"(?m)^\s*//.*$", "", EMEDF.read_text(encoding="utf-8"))
    data = json.loads(re.sub(r",(\s*[\]}])", r"\1", text))
    return {
        (c["index"], i["index"]): (i["name"], [(a["name"], a["type"]) for a in i["args"]])
        for c in data["main_classes"]
        for i in c["instrs"]
    }


def read_emevd(path):
    """{event id: Event} for one .emevd.dcx."""
    data = read_dcx(path)
    if data[:4] != b"EVD\0":
        raise ValueError(f"{path} is not an EMEVD")
    (n_events, events_at, _, instrs_at, _, _, _, _, n_params, params_at, _, _, _, args_at) = struct.unpack_from(
        "<14q", data, 0x10
    )
    params = [struct.unpack_from("<qqqi", data, params_at + 0x20 * i) for i in range(n_params)]
    name = path.name.split(".")[0]
    events = {}
    for e in range(n_events):
        eid, count, first, n_p, p_at, _ = struct.unpack_from("<qqqqqi", data, events_at + 0x30 * e)
        instrs = []
        for i in range(count):
            bank, index, length, at, _ = struct.unpack_from("<iiqqq", data, instrs_at + first + 0x20 * i)
            instrs.append(Instruction(bank, index, data[args_at + at : args_at + at + length]))
        own = params[p_at // 0x20 : p_at // 0x20 + n_p] if n_p else []
        events[eid] = Event(name, eid, instrs, [(i, t, s, n) for i, t, s, n in own])
    return events


def decode(ins):
    """The instruction's arguments as {name: value}, packed C-style: each one aligned to its own size. A trailing
    'Parameters' argument (Initialize Event) comes back as a list of int32s."""
    name, layout = definitions().get(ins.key, (f"{ins.bank}[{ins.index}]", []))
    out, at = {}, 0
    for arg, kind in layout:
        if arg == "Parameters" and ins.key in (INIT_EVENT, INIT_COMMON):
            out[arg] = list(struct.unpack_from(f"<{(len(ins.args) - at) // 4}i", ins.args, at))
            break
        fmt = TYPES[kind]
        size = struct.calcsize(fmt)
        at += -at % size
        if at + size > len(ins.args):
            break
        # A name can repeat: HP checks have two "Comparison Type"s, the HP's, then the count's ("Comparison Type 2").
        key, k = arg, 1
        while key in out:
            k += 1
            key = f"{arg} {k}"
        (out[key],) = struct.unpack_from("<" + fmt, ins.args, at)
        at += size
    return name, out


@cache
def all_events():
    """{map name: {event id: Event}} for every event script."""
    return {p.name.split(".")[0]: read_emevd(p) for p in sorted(EVENTS.glob("*.emevd.dcx"))}


def starts():
    """{(map, event id): [parameter bytes]}: every place an event is started, with what it is given. Templates in
    common_func are listed under "common_func" whichever map starts them."""
    found = {}
    for map_name, events in all_events().items():
        for event in events.values():
            for ins in event.instructions:
                if ins.key == INIT_EVENT:
                    target, raw = (map_name, struct.unpack_from("<I", ins.args, 4)[0]), ins.args[8:]
                elif ins.key == INIT_COMMON:
                    target, raw = ("common_func", struct.unpack_from("<I", ins.args, 0)[0]), ins.args[4:]
                else:
                    continue
                found.setdefault(target, []).append((map_name, event.id, raw))
    return found


@dataclass
class Call:
    """One instruction as it runs: in `map`, inside `event`, which `origin` started with `params`."""

    map: str
    event: int
    origin: int | None  # the event that started this one; None when it starts itself
    params: tuple[int, ...]
    instruction: Instruction


def calls():
    """Every instruction of every event as a Call, with its parameters filled in. A template started 3 times appears
    3 times, once per start; one never started appears once, as written."""
    started = starts()
    for map_name, events in all_events().items():
        for event in events.values():
            runs = started.get((map_name, event.id)) if event.params else None
            for origin_map, origin_event, raw in runs or [(map_name, None, b"")]:
                where = origin_map if map_name == "common_func" else map_name
                params = struct.unpack_from(f"<{len(raw) // 4}i", raw)
                for i, ins in enumerate(event.instructions):
                    args = bytearray(ins.args)
                    for p_ins, target, source, count in event.params:
                        if p_ins == i and source + count <= len(raw):
                            args[target : target + count] = raw[source : source + count]
                    yield Call(where, event.id, origin_event, params, Instruction(ins.bank, ins.index, bytes(args)))
