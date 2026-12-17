"""Run a decompiled battle script against a fake `ai` (mock.lua) and count what it queues.

lupa has no wheels for the project's Python yet, so this runs on 3.13 outside the project's environment:
uv run --no-project --python 3.13 --with lupa --with click python -m bossai.sim --help

The shared scripts in bossai/out/common/ are loaded after the mock, so helpers such as SpaceCheck and
ReturnKengekiSpecialEffect run as in the game; the mock's install() then puts back what it counts.

The fake answers every question from `cfg`: `d` distance, `hp` HP rate, `ang` your angle from his front (0, 90 right,
180 behind), `me`/`you`/`ev` SpEffects on him, you or the event target, `int` the interrupts that fired, `sig`/`off`
the SpEffect that just came on or went off, `num` his numbered slots, `timers` his running timers, `passed` seconds
since each animation (for SetCoolTime), `ns`/`nsmax` the deathblows he has taken and can take, `sp` his posture left
(0: broken), `region` the map regions you stand in, `flags` the event flags that are on, `guard` whether you guard,
`role` his team role in a group fight (`ROLE_TYPE_Kankyaku`), `fd` the distance to his partner. Random numbers are
drawn evenly over the runs, so 1,000 runs give the odds to about 0.1%.
"""

import re
from pathlib import Path
from typing import Any

import lupa.lua51 as lupa  # ty: ignore[import-not-found]

MOCK = Path(__file__).with_name("mock.lua")
OUT = Path(__file__).parent.parent / "out"
# Shared scripts the battle scripts call into; the mock overrides some of their functions after loading them.
COMMON = ("common_battle_func.lua", "common_func.lua", "common_func_FDP.lua", "common_func_NTC.lua")
# ai_define.lua's number constants (COMMON_SP_EFFECT_PC_BREAK = 110125), but not the families the mock answers by
# name: TARGET_SELF stays "TARGET_SELF".
CONSTANT = re.compile(r"^(\w+) = (-?\d+(?:\.\d+)?)\s*$", re.MULTILINE)
BY_NAME = re.compile(r"^(AI|TARGET|INTERUPT|GOAL|GUARD|ROLE_TYPE|ORDER_TYPE)_")


def find_script(name: str) -> Path:
    """A battle script by path, by id (540010), or the one in bossai/out/cXXXX-*/ (the first, if there are several)."""
    path = Path(name)
    if path.is_file():
        return path
    found = sorted(OUT.glob(f"*/{name}_battle.lua")) or sorted(OUT.glob(f"{name}-*/*_battle.lua"))
    if not found:
        raise FileNotFoundError(f"no battle script for {name}: run python -m bossai cXXXX first")
    return found[0]


# A jump the decompiler left without its label (102010_battle.lua): Lua 5.1 can't parse it, and dropping it falls
# through to the code after its if, where it leads.
DANGLING_GOTO = re.compile(r"^\s*goto basicblock_\d+\s*$", re.MULTILINE)


def read(path: Path) -> str:
    return DANGLING_GOTO.sub("", path.read_text(encoding="utf-8").replace("\r", "").lstrip("\ufeff"))


class Sim:
    def __init__(self, path: Path, runs: int = 1000) -> None:
        self.lua = lupa.LuaRuntime(unpack_returned_tuples=True)
        self.lua.execute(read(MOCK))
        for name in COMMON:
            if (OUT / "common" / name).exists():
                self.lua.execute(read(OUT / "common" / name))
        self.g = self.lua.globals()
        if (OUT / "common" / "ai_define.lua").exists():
            for name, value in CONSTANT.findall(read(OUT / "common" / "ai_define.lua")):
                if not BY_NAME.match(name):
                    self.g[name] = float(value) if "." in value else int(value)
        self.g.install()
        self.lua.execute(read(path))
        self.runs = runs
        self.errors: dict[str, int] = {}
        self.observed: dict[str, set[int]] = {}

    def _lua(self, v: Any) -> Any:
        if isinstance(v, (set, tuple, frozenset, list)):
            return self.lua.table_from(dict.fromkeys(v, True))
        if isinstance(v, dict):
            return self.lua.table_from(v)
        return v

    def _go(self, what: str, idx: int | None = None, runs: int | None = None, **cfg: Any) -> list[tuple[str, float]]:
        self.g.cfg = self.lua.table_from({k: self._lua(v) for k, v in cfg.items()})
        n = runs or self.runs
        res, errs, obs = self.g.simrun(what, n, idx)
        self.errors = dict(errs)
        self.observed = {k: set(v) for k, v in obs.items()}
        return sorted(((k, 100 * v / n) for k, v in res.items()), key=lambda x: (-round(x[1]), x[0]))

    def interrupt(self, **cfg: Any) -> list[tuple[str, float]]:
        """What `Interrupt` queues: "a3001 > a3005", "REPLAN", or "-" for nothing, with its share in percent."""
        return self._go("int", **cfg)

    def act(self, i: int, **cfg: Any) -> list[tuple[str, float]]:
        """What act `i` queues, after `Activate` has run with the same cfg: a Kengeki act if `Activate` went
        through Kengeki_Activate (see `kind`)."""
        return self._go("act", i, **cfg)

    def weights(self, **cfg: Any) -> dict[int, float]:
        """The weights `Activate` hands to `Common_Battle_Activate`, after cooldowns; or those `Kengeki_Activate`
        hands to `Common_Kengeki_Activate`, when a deflect SpEffect is on him (see `kind`)."""
        self._go("activate", runs=1, **cfg)
        return dict(self.g.weights)

    def registered(self, **cfg: Any) -> set[int]:
        """The act numbers `Activate` registers (Kengeki acts, if it went through Kengeki_Activate), leaving out
        those registered with a function the script never defines."""
        self._go("activate", runs=1, **cfg)
        acts = self.g.allacts
        return {int(k) for k, v in acts.items() if v.f is not None} if acts else set()

    @property
    def kind(self) -> str:
        """Whose weights the last run gave: "A" for acts, "K" for Kengeki acts."""
        return str(self.g.kind)

    @property
    def undefined(self) -> set[str]:
        """Globals the script reads but nothing defines: typos, missing functions."""
        return set(self.g.undefined)

    @property
    def unknown(self) -> set[str]:
        """`ai:` methods the mock doesn't know (they answer false)."""
        return set(self.g.unknown)


def show(result: list[tuple[str, float]]) -> str:
    return "  ".join(f"{k} {v:.0f}%" for k, v in result)


def sweep(sim: Sim, step: float = 0.5, top: float = 25.0, **cfg: Any) -> list[tuple[float, float, str]]:
    """`Interrupt` from 0 m to `top`: the distance bands where its answer stays the same."""
    rows: list[tuple[float, float, str]] = []
    prev, start = None, 0.0
    for i in range(int(top / step)):
        key = show(sim.interrupt(d=round(i * step + step / 2, 3), **cfg))
        if key != prev:
            if prev is not None:
                rows.append((start, round(i * step, 1), prev))
            prev, start = key, round(i * step, 1)
    rows.append((start, top, prev or "-"))
    return rows
