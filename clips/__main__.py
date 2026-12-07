"""Boss animation clips.

  uv run python -m clips record        start an OBS recording; Enter stops it
  uv run python -m clips cut [c5080]   cut every logged animation out of the recordings, then pick takes
  uv run python -m clips pick c5080    pick again after deleting takes you don't want
  uv run python -m clips publish c5080 encode the picked act clips into the SekiroClips repo, for the website
  uv run python -m clips push          upload the SekiroClips repo (replaces its single commit)

Before recording, tick "Log Animations" in SekiroTool's Target tab with the boss locked on, and force acts to get
each move a few times. Clips go to D:\\recordings\\clips\\<boss>\\<A37 or a3082>\\, one per take, with a still frame.
The best take of each is listed in picks.json there: delete a take's .mp4 to reject it, and the next best is picked.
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
    sub.add_parser("pick", help="pick each card's best take again").add_argument("boss", help="e.g. c5080")
    sub.add_parser("publish", help="encode picked act clips for the website").add_argument("boss", help="e.g. c5080")
    sub.add_parser("push", help="upload the SekiroClips repo")
    args = parser.parse_args()
    if args.command == "record":
        record.record()
    elif args.command == "pick":
        cut.pick(args.boss)
    elif args.command == "publish":
        publish.publish(args.boss)
    elif args.command == "push":
        publish.push()
    else:
        cut.cut(args.boss, args.redo)


if __name__ == "__main__":
    main()
