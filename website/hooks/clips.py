"""MkDocs hook: while `mkdocs serve` runs, serve the SekiroClips folder on 127.0.0.1:8001.

On a local preview the boss AI charts load their move clips from that port instead of GitHub Pages, so clips made
with `python -m clips publish` play on the cards before they are pushed.
"""

from __future__ import annotations

import functools
import logging
import sys
import threading
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from gamedata.paths import CLIPS_REPO

PORT = 8001
log = logging.getLogger("mkdocs.hooks.clips")


class QuietHandler(SimpleHTTPRequestHandler):
    def log_message(self, format, *args):
        pass


def on_serve(server, config, builder):
    if not CLIPS_REPO.exists():
        log.info(f"No {CLIPS_REPO}, so cards have no clips in this preview.")
        return server
    handler = functools.partial(QuietHandler, directory=str(CLIPS_REPO))
    try:
        clips = ThreadingHTTPServer(("127.0.0.1", PORT), handler)
    except OSError:
        log.info(f"Port {PORT} is taken; clips are served from whatever is already running there.")
        return server
    threading.Thread(target=clips.serve_forever, daemon=True).start()
    log.info(f"Serving clips from {CLIPS_REPO} at http://127.0.0.1:{PORT}/")
    return server
