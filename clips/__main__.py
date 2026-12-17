"""Boss animation clips.

  uv run python -m clips record          start an OBS recording; Enter stops it
  uv run python -m clips cut [c5080]     cut every logged move out of the recordings, then pick takes
  uv run python -m clips pick c5080 A37  give these cards their best take again (--all: every card)
  uv run python -m clips publish [c5080] encode newly picked act clips into the SekiroClips repo, for the website
  uv run python -m clips push            upload the SekiroClips repo (replaces its single commit)
  uv run python -m clips status [c5080]  how many cards have a clip, and the acts to force for the rest

Without a boss, cut, pick and publish go over every boss that has a chart, so one recording of a whole playthrough
fills every boss it met. Before recording, tick "Log Animations" in SekiroTool's Target tab; it logs the last enemy
locked on, and stays on through loading screens.

Clips go to D:\\recordings\\sekiro-clips\\<boss>\\<A37, card_a3046 or a3082>\\, one per take, with a still frame.
Each card's take is listed in picks.json there. A card keeps its take until you delete that take's .mp4 (the next
best is picked) or name the card in `pick`, so a new recording only fills cards that had none.
"""

import click

from clips import cut, publish, record, status


def boss_id(boss):
    """Return the character id of a boss given as c5080 or as a folder name such as c5080-Gyoubu-Oniwa."""
    return boss.split("-")[0].lower() if boss else None


@click.group(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
def main():
    """Boss animation clips."""


@main.command("record")
def record_command():
    """Record with OBS until Enter is pressed."""
    record.record()


@main.command("cut")
@click.argument("boss", required=False)
@click.option("--redo", is_flag=True, help="Cut clips again, deleted ones too.")
def cut_command(boss, redo):
    """Cut logged animations out of the recordings. BOSS: only this character, e.g. c5080."""
    cut.cut(boss_id(boss), redo)


@main.command("pick")
@click.argument("boss", required=False)
@click.argument("cards", nargs=-1)
@click.option("--all", "every", is_flag=True, help="Pick again for every card.")
def pick_command(boss, cards, every):
    """Give cards their best take again.

    BOSS is e.g. c5080, every boss without one. CARDS are cards or animations to pick again, e.g. A37 K36 a3082.
    """
    boss = boss_id(boss)
    if cards and not boss:
        raise click.UsageError("Name the boss of the cards, e.g. pick c5080 A37.")
    for one in [boss] if boss else cut.bosses("takes.json"):
        cut.pick(one, list(cards), every)


@main.command("publish")
@click.argument("boss", required=False)
def publish_command(boss):
    """Encode picked act clips for the website. BOSS: e.g. c5080, every boss without one."""
    boss = boss_id(boss)
    for one in [boss] if boss else cut.bosses("picks.json"):
        publish.publish(one)


@main.command("push")
def push_command():
    """Upload the SekiroClips repo."""
    publish.push()


@main.command("status")
@click.argument("boss", required=False)
@click.option("--details", is_flag=True, help="List what is left to record for every boss.")
def status_command(boss, details):
    """Show how many cards have a clip. BOSS: also list the acts to force for the rest, e.g. c5080."""
    status.status(boss_id(boss), details)


if __name__ == "__main__":
    main()
