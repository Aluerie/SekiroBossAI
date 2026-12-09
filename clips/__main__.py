"""Boss animation clips.

  uv run python -m clips record          start an OBS recording; Enter stops it
  uv run python -m clips cut [c5080]     cut every logged move out of the recordings, then pick takes
  uv run python -m clips pick c5080 A37  give these cards their best take again (--all: every card)
  uv run python -m clips publish [c5080] encode newly picked act clips into the SekiroClips repo, for the website
  uv run python -m clips push            upload the SekiroClips repo (replaces its single commit)

Without a boss, cut, pick and publish go over every boss that has a chart, so one recording of a whole playthrough
fills every boss it met. Before recording, tick "Log Animations" in SekiroTool's Target tab; it logs the last enemy
locked on, and stays on through loading screens.

Clips go to D:\\recordings\\clips\\<boss>\\<A37 or a3082>\\, one per take, with a still frame. Each card's take is
listed in picks.json there. A card keeps its take until you delete that take's .mp4 (the next best is picked) or
name the card in `pick`, so a new recording only fills cards that had none.
"""

import argparse

from clips import cut, publish, record


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("record", help="record with OBS until Enter is pressed")
    p = sub.add_parser("cut", help="cut logged animations out of the recordings")
    p.add_argument("boss", nargs="?", help="only this character, e.g. c5080")
    p.add_argument("--redo", action="store_true", help="cut clips again, deleted ones too")
    p = sub.add_parser("pick", help="give cards their best take again")
    p.add_argument("boss", nargs="?", help="e.g. c5080; every boss without one")
    p.add_argument("cards", nargs="*", help="cards or animations to pick again, e.g. A37 K36 a3082")
    p.add_argument("--all", action="store_true", help="pick again for every card")
    p = sub.add_parser("publish", help="encode picked act clips for the website")
    p.add_argument("boss", nargs="?", help="e.g. c5080; every boss without one")
    sub.add_parser("push", help="upload the SekiroClips repo")
    args = parser.parse_args()
    if getattr(args, "boss", None):
        args.boss = args.boss.split("-")[0].lower()  # c5080, or a folder name: c5080-Gyoubu-Oniwa
    if args.command == "record":
        record.record()
    elif args.command == "pick":
        if args.cards and not args.boss:
            parser.error("name the boss of the cards, e.g. pick c5080 A37")
        for boss in [args.boss] if args.boss else cut.bosses("takes.json"):
            cut.pick(boss, args.cards, args.all)
    elif args.command == "publish":
        for boss in [args.boss] if args.boss else cut.bosses("picks.json"):
            publish.publish(boss)
    elif args.command == "push":
        publish.push()
    else:
        cut.cut(args.boss, args.redo)


if __name__ == "__main__":
    main()
