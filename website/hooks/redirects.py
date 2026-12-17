"""MkDocs hook: keep the old page URLs working after a page is renamed.

Each old path gets a small page that sends the browser on to the new one, keeping any #card anchor.
"""

from __future__ import annotations

from html import escape
from pathlib import Path

# Old URL path: the page it moved to, by its source file.
REDIRECTS = {
    "ape-duo": "Headless Ape.md",
    "emma": "Emma, the Gentle Blade.md",
    "enshin-of-misen": "Shinobi Hunter Enshin of Misen.md",
    "fire-isshin": "Isshin Ashina.md",
    "genichiro": "Genichiro Ashina.md",
    "orin": "O'Rin of the Water.md",
    "seven-spears": "Seven Ashina Spears.md",
    "sword-saint-isshin": "Isshin, the Sword Saint.md",
}

PAGE = """<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Redirecting...</title>
<link rel="canonical" href="{url}">
<script>location.replace("{url}" + location.hash)</script>
<meta http-equiv="refresh" content="0; url={url}">
</head>
<body><a href="{url}">This page has moved.</a></body>
</html>
"""


_urls: dict[str, str] = {}


def on_files(files, config):
    _urls.update({f.src_uri: f.url for f in files.documentation_pages()})


def on_post_build(config):
    for old, src in REDIRECTS.items():
        url = escape(f"../{_urls[src]}")
        out = Path(config["site_dir"]) / old / "index.html"
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(PAGE.format(url=url), encoding="utf-8")
