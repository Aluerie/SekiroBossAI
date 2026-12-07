"""MkDocs hooks that let an Obsidian vault render as a website.

What it does:

- Pretty URLs: ``Bosses/Genichiro Ashina.md`` is served at ``bosses/genichiro-ashina/``.
- Wikilinks: ``[[Page]]``, ``[[Page#Heading]]``, ``[[Page|Text]]``, ``[[#Heading]]``,
  including the ``[[Page\\|Text]]`` form Obsidian uses inside tables.
  A link to a page whose frontmatter has ``type: boss`` gets ``data-link-type="boss"``,
  the same attribute the Supercharged Links plugin adds in Obsidian, so a single CSS
  rule styles boss links in both places.
- Embeds: ``![[image.png]]``, ``![[image.png|400]]`` (width) and ``![[clip.mp4]]``
  (silent looping video).
- YouTube: ``![caption](https://www.youtube.com/watch?v=ID&t=90)`` becomes an embedded
  player starting at the timestamp.
- Banners: frontmatter ``banner: "[[cover.webp]]"`` (optionally ``banner_y: 30`` to move
  the crop, in percent from the top) is shown as a cropped strip above the page title.
- HTML ``<img src="assets/...">`` paths, relative to the vault root or the page's folder,
  are rewritten to work from the page's URL.
- Obsidian comments ``%% ... %%`` are removed from the website.
- The Obsidian CSS snippet ``.obsidian/snippets/sekiro.css`` is published as
  ``assets/sekiro.css`` so Obsidian and the website share one stylesheet.

Code blocks and inline code are left untouched.
"""

from __future__ import annotations

import logging
import posixpath
import re
import unicodedata
from html import escape
from pathlib import Path
from urllib.parse import parse_qs, quote, urlparse

from markdown.extensions.toc import slugify as heading_slug
from mkdocs.structure.files import File, Files
from mkdocs.utils.meta import get_data

log = logging.getLogger("mkdocs.hooks.obsidian")

IMAGE_EXT = {".png", ".jpg", ".jpeg", ".gif", ".webp", ".avif", ".svg", ".bmp"}
VIDEO_EXT = {".mp4", ".webm", ".mov", ".m4v"}
SNIPPET = ".obsidian/snippets/sekiro.css"
PUBLISHED_CSS = "assets/sekiro.css"

# Lookup tables filled in on_files: lowercase name or path (no extension) -> File.
_pages: dict[str, File] = {}
_assets: dict[str, File] = {}
_link_types: dict[str, str] = {}  # page src_uri -> frontmatter "type"

TOKEN = re.compile(
    # Fenced code blocks and inline code: copied through unchanged.
    r"(?P<code>^[ \t]*(?P<fence>`{3,}|~{3,}).*?^[ \t]*(?P=fence)[ \t]*$|`[^`\n]+`)"
    # Obsidian comments.
    r"|(?P<comment>%%.*?%%)"
    # Wikilinks and embeds.
    r"|(?P<embed>!)?\[\[(?P<target>[^\]|#\\]*)(?:#(?P<heading>[^\]|\\]*))?"
    r"(?:\\?\|(?P<alias>[^\]]*))?\]\]"
    # YouTube links written as images.
    r"|!\[(?P<yt_alt>[^\]]*)\]\((?P<yt_url>https?://(?:www\.|m\.)?"
    r"(?:youtube\.com/watch\?[^)\s]+|youtu\.be/[^)\s]+))\)",
    re.MULTILINE | re.DOTALL,
)


def url_slug(text: str) -> str:
    """Turn a file or folder name into a lowercase, dash-separated URL segment."""
    ascii_text = unicodedata.normalize("NFKD", text).encode("ascii", "ignore").decode()
    slug = re.sub(r"[^\w\s-]", "", ascii_text).strip().lower()
    return re.sub(r"[-\s]+", "-", slug) or quote(text)


def _key(path: str) -> str:
    """Normalise a link target or file path for case-insensitive lookup."""
    path = path.strip().replace("\\", "/").lower()
    return path[:-3] if path.endswith(".md") else path


def on_files(files: Files, config) -> Files:
    """Give pages pretty URLs, index pages and attachments by name, publish the CSS snippet."""
    _pages.clear()
    _assets.clear()
    _link_types.clear()

    for f in files:
        if f.inclusion.is_excluded():
            continue
        if f.is_documentation_page():
            parent = posixpath.dirname(f.src_uri)
            new_parent = "/".join(url_slug(part) for part in parent.split("/")) if parent else ""
            if f.name == "index":
                f.dest_uri = posixpath.join(new_parent, "index.html")
            else:
                f.dest_uri = posixpath.join(new_parent, url_slug(f.name), "index.html")
            for cached in ("url", "abs_dest_path"):
                f.__dict__.pop(cached, None)

            _pages.setdefault(_key(f.name), f)
            _pages[_key(f.src_uri)] = f
            _, meta = get_data(f.content_string)
            if isinstance(meta.get("type"), str):
                _link_types[f.src_uri] = meta["type"].strip().lower()
        else:
            _assets.setdefault(posixpath.basename(f.src_uri).lower(), f)
            _assets[f.src_uri.lower()] = f

    snippet = Path(config["docs_dir"]) / SNIPPET
    if snippet.is_file():
        files.append(File.generated(config, PUBLISHED_CSS, content=snippet.read_text("utf-8")))
    else:
        log.warning("CSS snippet not found: %s", snippet)
    return files


def _md_link_path(target: File, page) -> str:
    """Path from the current page's source file to the target's, as a Markdown link URL."""
    base = posixpath.dirname(page.file.src_uri) or "."
    return quote(posixpath.relpath(target.src_uri, base))


def _youtube(alt: str, url: str) -> str:
    """Render a responsive YouTube player, honouring a ``t=`` start time."""
    parsed = urlparse(url)
    query = parse_qs(parsed.query)
    video_id = parsed.path.lstrip("/") if "youtu.be" in parsed.netloc else query.get("v", [""])[0]
    start = 0
    t = query.get("t", query.get("start", ["0"]))[0]
    match = re.fullmatch(r"(?:(\d+)h)?(?:(\d+)m)?(?:(\d+)s?)?", t)
    if match:
        h, m, s = (int(x or 0) for x in match.groups())
        start = h * 3600 + m * 60 + s
    src = f"https://www.youtube-nocookie.com/embed/{quote(video_id)}"
    if start:
        src += f"?start={start}"
    caption = f"<figcaption>{escape(alt)}</figcaption>" if alt else ""
    return (
        f'<figure class="video-embed"><div class="video-embed__frame">'
        f'<iframe src="{src}" title="{escape(alt or "YouTube video")}" loading="lazy" '
        f'allow="encrypted-media; picture-in-picture; fullscreen" allowfullscreen></iframe>'
        f"</div>{caption}</figure>"
    )


def _embed(target: str, alias: str | None, page) -> str:
    """Render ``![[file]]``: images, looping videos, or a plain link for embedded notes."""
    asset = _assets.get(_key(target)) or _assets.get(posixpath.basename(_key(target)))
    if asset is None:
        if _key(target) in _pages:
            return _wikilink(target, None, alias, page)
        log.warning("%s: embedded file not found: %s", page.file.src_uri, target)
        return f'<span class="wikilink-missing">{escape(target)}</span>'

    ext = posixpath.splitext(asset.src_uri)[1].lower()
    if ext in VIDEO_EXT:
        src = escape(asset.url_relative_to(page.file))
        return f'<video class="clip" src="{src}" autoplay loop muted playsinline controls></video>'
    if ext in IMAGE_EXT:
        attrs = ""
        alt = ""
        if alias:
            size = re.fullmatch(r"(\d+)(?:x(\d+))?", alias.strip())
            if size:
                attrs = f'{{ width="{size.group(1)}" }}'
            else:
                alt = alias
        return f"![{alt}]({_md_link_path(asset, page)}){attrs}"
    return f"[{alias or posixpath.basename(asset.src_uri)}]({_md_link_path(asset, page)})"


def _wikilink(target: str, heading: str | None, alias: str | None, page) -> str:
    """Render ``[[Page#Heading|Text]]`` as a Markdown link tagged with the page's type."""
    anchor = f"#{heading_slug(heading, '-')}" if heading else ""

    if not target.strip():  # [[#Heading]] on the same page
        return f"[{alias or heading}]({anchor})"

    found = _pages.get(_key(target))
    if found is None:
        log.warning("%s: link to missing page: %s", page.file.src_uri, target)
        return f'<span class="wikilink-missing">{escape(alias or target)}</span>'

    text = alias or (f"{target.strip()} › {heading}" if heading else target.strip())
    attrs = ".wikilink"
    link_type = _link_types.get(found.src_uri)
    if link_type:
        attrs += f' data-link-type="{escape(link_type)}"'
    return f"[{text}]({_md_link_path(found, page)}{anchor}){{ {attrs} }}"


def on_page_markdown(markdown: str, page, config, files) -> str:
    """Convert Obsidian syntax in a page's Markdown into what MkDocs understands."""

    def replace(m: re.Match) -> str:
        if m["code"]:
            return m["code"]
        if m["comment"]:
            return ""
        if m["yt_url"]:
            return _youtube(m["yt_alt"], m["yt_url"])
        alias = m["alias"].strip() if m["alias"] else None
        if m["embed"]:
            return _embed(m["target"], alias, page)
        return _wikilink(m["target"], m["heading"], alias, page)

    _resolve_banner(page)
    markdown = TOKEN.sub(replace, markdown)
    return HTML_IMG_SRC.sub(lambda m: _html_img(m, page), markdown)


def _resolve_banner(page) -> None:
    """Turn frontmatter ``banner: "[[image.webp]]"`` into ``banner_url`` for the page template."""
    banner = page.meta.get("banner")
    if not isinstance(banner, str) or not banner.strip():
        return
    name = banner.strip().removeprefix("[[").removesuffix("]]").split("|")[0]
    asset = _assets.get(_key(name)) or _assets.get(posixpath.basename(_key(name)))
    if asset is None:
        log.warning("%s: banner image not found: %s", page.file.src_uri, name)
        return
    page.meta["banner_url"] = asset.url_relative_to(page.file)
    y = page.meta.get("banner_y")
    page.meta["banner_position"] = f"center {y}%" if isinstance(y, (int, float)) else "center"


HTML_IMG_SRC = re.compile(r'(<img\b[^>]*?\bsrc=")([^"]+)(")')


def _html_img(m: re.Match, page) -> str:
    """Resolve an HTML ``<img src>`` written relative to the vault root or the page's folder."""
    src = m.group(2)
    if re.match(r"^(?:[a-z]+:|/|#)", src):
        return m.group(0)
    base = posixpath.dirname(page.file.src_uri)
    asset = _assets.get(posixpath.normpath(posixpath.join(base, src)).lower()) or _assets.get(src.lower())
    if asset is None:
        log.warning("%s: image not found: %s", page.file.src_uri, src)
        return m.group(0)
    return f"{m.group(1)}{escape(asset.url_relative_to(page.file))}{m.group(3)}"
