"""Ask a battle script what it does: uv run --no-project --python 3.13 --with lupa --with click python -m bossai.sim

SCRIPT is a cXXXX id (its first script in bossai/out/), a script id (540010) or a path to a decompiled *_battle.lua.
"""

import click

from bossai.sim import Sim, find_script, show, sweep


def ints(text: str) -> tuple[int, ...]:
    return tuple(int(x) for x in text.split(",") if x)


def floats(text: str) -> tuple[float, ...]:
    return tuple(float(x) for x in text.split(",") if x)


def slots(text: str) -> dict[int, float]:
    return {int(k): float(v) for k, v in (x.split("=") for x in text.split(",") if x)}


def state(f):
    """The options every command shares."""
    for opt in reversed(
        [
            click.option("--me", default="", help="SpEffects on him, comma-separated (phase flags, cooldowns)."),
            click.option(
                "--ken",
                default=0,
                help="A deflect SpEffect on him (200200, 200227...): Activate then runs Kengeki_Activate first.",
            ),
            click.option("--you", default="", help="SpEffects on you, comma-separated."),
            click.option("--hp", default=1.0, help="His HP rate, 0 to 1."),
            click.option("--ns", default=0, help="Deathblows he has taken (GetNinsatsuNum)."),
            click.option("--nsmax", default=1, help="Deathblows he can take (GetNinsatsuMaxNum)."),
            click.option("--sp", default=100.0, help="His posture left, as GetSp reads it: 0 is broken."),
            click.option("--ang", default=0.0, help="Your angle from his front: 0 in front, 90 right, 180 behind."),
            click.option("--num", default="", help="His numbered slots: 0=1,2=1."),
            click.option("--timers", default="", help="His running timers, seconds left: 2=5."),
            click.option(
                "--region", default="", help="Map regions you stand in (IsInsideTargetRegion), comma-separated."
            ),
            click.option("--flags", default="", help="Event flags that are on (IsEventFlag), comma-separated."),
            click.option("--role", default="", help="His team role: Kankyaku (watching), Torimaki (surrounding)."),
            click.option(
                "--fd", default=-1.0, help="Distance to his partner (TARGET_FRI_0); below 0: the same as to you."
            ),
            click.option("--runs", default=1000, help="Runs per answer."),
        ]
    ):
        f = opt(f)
    return f


def setup(
    script: str,
    runs: int,
    me: str,
    ken: int,
    you: str,
    hp: float,
    ns: int,
    nsmax: int,
    sp: float,
    ang: float,
    num: str,
    timers: str,
    region: str,
    flags: str,
    role: str,
    fd: float,
) -> tuple[Sim, dict]:
    sim = Sim(find_script(script), runs)
    cfg = {
        "me": (*ints(me), *((ken,) if ken else ())),
        "you": ints(you),
        "hp": hp,
        "ns": ns,
        "nsmax": nsmax,
        "sp": sp,
        "ang": ang,
        "num": slots(num),
        "timers": slots(timers),
        "region": ints(region),
        "flags": ints(flags),
    }
    if role:
        cfg["role"] = f"ROLE_TYPE_{role}"
    if fd >= 0:
        cfg["fd"] = fd
    return sim, cfg


def report(sim: Sim) -> None:
    if sim.errors:
        click.echo(f"  script errors: {sim.errors}")


@click.group()
def main() -> None:
    """Run a decompiled battle script against a fake AI and print the odds of what it does."""


@main.command()
@click.argument("script")
@click.option("--d", "dists", default="1,3,5,7,9,12,16,20,30", help="Distances to try, comma-separated.")
@state
def weights(script: str, dists: str, runs: int, **kw) -> None:
    """The weights Activate gives each act at each distance, and their shares. With --ken, the Kengeki acts'
    (K), unless Kengeki_Activate gives them all 0 there."""
    sim, cfg = setup(script, runs, **kw)
    for d in floats(dists):
        w = {k: v for k, v in sim.weights(d=d, **cfg).items() if v}
        total = sum(w.values()) or 1
        click.echo(
            f"{d:>5g} m  "
            + "  ".join(
                f"{sim.kind}{a}:{v:g} ({100 * v / total:.0f}%)" for a, v in sorted(w.items(), key=lambda x: -x[1])
            )
        )
        report(sim)
    if sim.undefined or sim.unknown:
        click.echo(f"undefined globals: {sorted(sim.undefined)}; unknown ai methods: {sorted(sim.unknown)}")


@main.command("act")
@click.argument("script")
@click.argument("acts", default="")
@click.option("--d", "dists", default="3,12", help="Distances to try, comma-separated.")
@state
def act_(script: str, acts: str, dists: str, runs: int, **kw) -> None:
    """What each act queues (every registered one by default), and the follow-up signals it switches on. With --ken, the
    Kengeki acts."""
    sim, cfg = setup(script, runs, **kw)
    registered = sim.registered(d=floats(dists)[0], **cfg)
    for i in ints(acts) or sorted(registered):
        if i not in registered:
            click.echo(f"{sim.kind}{i}: not registered")
            continue
        for d in floats(dists):
            out = sim.act(i, d=d, **cfg)
            seen = sorted(set().union(*sim.observed.values())) if sim.observed else []
            click.echo(f"{sim.kind}{i} at {d:g} m: {show(out)}" + (f"  observes {seen}" if seen else ""))
            report(sim)


@main.command("signal")
@click.argument("script")
@click.argument("signals")
@click.option("--off", is_flag=True, help="The SpEffect went off (INTERUPT_InactivateSpecialEffect) instead.")
@click.option("--top", default=25.0, help="Farthest distance.")
@click.option("--step", default=0.5, help="Distance step.")
@state
def signal(script: str, signals: str, off: bool, top: float, step: float, runs: int, **kw) -> None:
    """Interrupt's answer to follow-up SIGNALS (SpEffects, comma-separated), by distance band."""
    sim, cfg = setup(script, runs, **kw)
    for sig in ints(signals):
        click.echo(f"== {sig}" + (" off" if off else ""))
        if off:
            fired = {"off": sig, "int": ("INTERUPT_InactivateSpecialEffect",)}
        else:
            # The signal is on him (HasSpecialEffectId) and is what activated (GetSpecialEffectActivateInterruptType).
            fired = {"me": (sig, *cfg["me"]), "sig": sig, "int": ("INTERUPT_ActivateSpecialEffect",)}
        for a, b, key in sweep(sim, step, top, **(cfg | fired)):
            click.echo(f"  {a:g}-{b:g} m: {key}")
        report(sim)


@main.command("interrupt")
@click.argument("script")
@click.argument("kinds")
@click.option("--top", default=25.0, help="Farthest distance.")
@click.option("--step", default=0.5, help="Distance step.")
@state
def interrupt(script: str, kinds: str, top: float, step: float, runs: int, **kw) -> None:
    """Interrupt's answer to other KINDS (ParryTiming, ShootImpact, Damaged...: comma-separated), by distance band."""
    sim, cfg = setup(script, runs, **kw)
    for kind in kinds.split(","):
        click.echo(f"== {kind}")
        for a, b, key in sweep(sim, step, top, **(cfg | {"int": (f"INTERUPT_{kind}",)})):
            click.echo(f"  {a:g}-{b:g} m: {key}")
        report(sim)


if __name__ == "__main__":
    main()
