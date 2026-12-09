"""Import the Google Docs .docx export of the Sekiro notes into the Obsidian vault.

Usage:
    .venv/Scripts/python website/import_gdoc/import_gdoc.py "notes.docx" [--docs docs] [--work tmp-dir]

Steps:
1. Mark coloured text runs and shaded table cells inside the .docx so Pandoc keeps them.
2. Convert with Pandoc and the ``gdoc.lua`` filter.
3. Clean up headings, split the result into pages following the Google Docs tabs,
   and write them into the vault together with ``.nav.yml`` ordering files.
4. Convert the images to WebP in ``docs/assets/doc/``.

Generated pages and images are overwritten on every run.
"""

from __future__ import annotations

import re
import shutil
import subprocess
import tempfile
import xml.etree.ElementTree as ET
import zipfile
from dataclasses import dataclass, field
from pathlib import Path

import click
import pypandoc

W_NS = "http://schemas.openxmlformats.org/wordprocessingml/2006/main"
W = f"{{{W_NS}}}"

# Text colours used often enough to deserve a class name (hex -> name).
PALETTE = {
    "e06666": "red",
    "ff9900": "orange",
    "188038": "green",
    "1155cc": "linkblue",
    "ff00ff": "magenta",
    "9900ff": "purple",
    "3c78d8": "royal",
    "bf9000": "gold",
    "ff3fc0": "pink",
    "a64d79": "plum",
    "4a86e8": "blue",
    "990000": "darkred",
    "93c47d": "lightgreen",
    "666666": "grey",
}
# Near-black text colours: treated as the default text colour.
IGNORED_COLOURS = {"000000", "222222", "434343"}

IMAGE_DIR = "assets/doc"
MAX_IMAGE_WIDTH = 1920


@dataclass
class Tab:
    """One Google Docs tab: where it starts and where it goes in the vault."""

    title: str  # shown in the navigation, with emoji
    start: str  # regex matching the tab's first top-level heading (after cleanup)
    dest: str  # "Folder/Page.md" for a single page, "Folder/" to split into one page per H1
    meta: dict = field(default_factory=dict)  # extra frontmatter for every page


TABS = [
    Tab("📚 What is it", r"Sekiro Notes.*Irene", "index.md"),
    Tab("📝 #Personal TODO", r"NG\+7 UDB Night Kills", "_drafts/Personal TODO.md"),
    Tab("🌐 Links", r"Spreadsheets and info", "Links.md"),
    Tab("💜 References", r"Hitless Runs Reference", "References.md"),
    Tab("🪦 Memories", r"Gyoubu Oniwa", "Guides/Memories/", {"type": "boss"}),
    Tab("💽 Minibosses", r"Chained Ogre", "Guides/Minibosses/", {"type": "miniboss"}),
    Tab("🏃 Running Sections", r"Running Sections, Skips", "Guides/Running Sections/"),
    Tab("🩸 Common Tips", r"Common Combat Tips", "Guides/Common Tips.md"),
    Tab("⛏️ Pick Ups", r"Legend", "Guides/Pick Ups.md"),
    Tab("🧪 Theory & Data", r"The Basics", "Learning/Theory & Data/"),
    Tab("🤖 How to read AI files", r"Links and Disclaimers", "Learning/How to read AI files.md"),
    Tab("🏃 Hitless Runs", r"Image Templates", "Hitless Runs/index.md"),
    Tab("🍷 All Bosses, MiniBosses", r"All Bosses, Minibosses - Sword", "Hitless Runs/All Bosses, MiniBosses.md"),
    Tab("🎗️ All Unique Bosses", r"All Unique Bosses$", "Hitless Runs/All Unique Bosses.md"),
    Tab("🔥 Shura Meta", r"Shura Meta Run Notes", "Hitless Runs/Shura Meta.md"),
    Tab("🎑 Misc", r"Art used for Covers", "Misc/index.md"),
    Tab("🖊️ Templates #ForEditing", r"Special Symbols", "Misc/Templates.md"),
    Tab("⛳ AutoSplitter Flags", r"SoulSplitter v2 Update", "Misc/AutoSplitter Flags.md"),
]

# Folder titles and order for the website navigation.
FOLDERS = {
    "": [
        "index.md",
        "Links.md",
        "References.md",
        ("🐐 Guides", "Guides"),
        ("🏫 Learning", "Learning"),
        ("🏃 Hitless Runs", "Hitless Runs"),
        ("🎑 Misc", "Misc"),
        ("🛠️ Meta", "Meta"),
        "Tags.md",
    ],
    "Guides": [
        ("🪦 Memories", "Memories"),
        ("💽 Minibosses", "Minibosses"),
        ("🏃 Running Sections", "Running Sections"),
        "Common Tips.md",
        "Pick Ups.md",
    ],
    "Learning": [("🧪 Theory & Data", "Theory & Data"), "How to read AI files.md"],
    "Hitless Runs": ["index.md", "All Bosses, MiniBosses.md", "All Unique Bosses.md", "Shura Meta.md"],
    "Misc": ["index.md", "Templates.md", "AutoSplitter Flags.md"],
}


# ----------------------------------------------------------------- 1. docx pre-processing


def prepare_docx(src: Path, dest: Path) -> None:
    """Copy the .docx, tagging coloured runs with a character style and shaded cells with a marker."""
    ET.register_namespace("w", W_NS)
    with zipfile.ZipFile(src) as zin:
        doc = ET.fromstring(zin.read("word/document.xml"))
        styles = ET.fromstring(zin.read("word/styles.xml"))

        _register_all_namespaces(zin.read("word/document.xml"))
        _round_decimal_sizes(doc)
        colours = _tag_coloured_runs(doc)
        _mark_shaded_cells(doc)
        _add_grid_rows(doc)

        for hex_ in sorted(colours):
            style = ET.SubElement(
                styles, f"{W}style", {f"{W}type": "character", f"{W}customStyle": "1", f"{W}styleId": f"SkC{hex_}"}
            )
            ET.SubElement(style, f"{W}name", {f"{W}val": f"SkC {hex_}"})

        with zipfile.ZipFile(dest, "w", zipfile.ZIP_DEFLATED) as zout:
            for item in zin.infolist():
                if item.filename == "word/document.xml":
                    zout.writestr(item, ET.tostring(doc, xml_declaration=True, encoding="UTF-8"))
                elif item.filename == "word/styles.xml":
                    zout.writestr(item, ET.tostring(styles, xml_declaration=True, encoding="UTF-8"))
                else:
                    zout.writestr(item, zin.read(item.filename))


# Media file name -> vertical crop position in percent, from the crops made in Google Docs.
CROP_Y: dict[str, int] = {}


def read_image_crops(docx: Path) -> None:
    """Remember how each image was cropped vertically in Google Docs (``a:srcRect``).

    The value is the CSS ``object-position`` percentage that shows the same strip.
    """
    with zipfile.ZipFile(docx) as z:
        doc = z.read("word/document.xml").decode("utf-8")
        rels_xml = z.read("word/_rels/document.xml.rels").decode("utf-8")
    rels = {}
    for rel in re.findall(r"<Relationship [^>]*>", rels_xml):
        rid, target = re.search(r'Id="([^"]+)"', rel), re.search(r'Target="media/([^"]+)"', rel)
        if rid and target:
            rels[rid.group(1)] = target.group(1)
    for m in re.finditer(r'r:embed="([^"]+)"(.*?)</pic:blipFill>', doc, re.S):
        rect = re.search(r"<a:srcRect([^/]*)/>", m.group(2))
        name = rels.get(m.group(1))
        if not rect or not name:
            continue
        top = int((re.search(r'\bt="(-?\d+)"', rect.group(1)) or [0, 0])[1])
        bottom = int((re.search(r'\bb="(-?\d+)"', rect.group(1)) or [0, 0])[1])
        if top + bottom > 0:
            CROP_Y.setdefault(name, round(100 * top / (top + bottom)))


def _register_all_namespaces(xml_bytes: bytes) -> None:
    """Keep the original namespace prefixes so Pandoc still recognises the XML."""
    for prefix, uri in re.findall(rb'xmlns:(\w+)="([^"]+)"', xml_bytes):
        ET.register_namespace(prefix.decode(), uri.decode())


def _round_decimal_sizes(doc: ET.Element) -> None:
    """Round decimal sizes such as ``w:w="18096.02"`` to integers.

    Google Docs writes them, but .docx only allows integers, and Pandoc silently drops
    tables it can't parse because of them.
    """
    for el in doc.iter():
        for key, value in el.attrib.items():
            if key.startswith(W) and re.fullmatch(r"-?\d+\.\d+", value):
                el.set(key, str(round(float(value))))


def _tag_coloured_runs(doc: ET.Element) -> set[str]:
    """Give every coloured run outside hyperlinks the character style ``SkC<hex>``."""
    in_link = {r for link in doc.iter(f"{W}hyperlink") for r in link.iter(f"{W}r")}
    used: set[str] = set()
    for run in doc.iter(f"{W}r"):
        rpr = run.find(f"{W}rPr")
        if rpr is None or run in in_link:
            continue
        colour = rpr.find(f"{W}color")
        if colour is None:
            continue
        hex_ = (colour.get(f"{W}val") or "").lower()
        if not re.fullmatch(r"[0-9a-f]{6}", hex_) or hex_ in IGNORED_COLOURS:
            continue
        for old in rpr.findall(f"{W}rStyle"):
            rpr.remove(old)
        rpr.insert(0, ET.Element(f"{W}rStyle", {f"{W}val": f"SkC{hex_}"}))
        used.add(hex_)
    return used


def _mark_shaded_cells(doc: ET.Element) -> None:
    """Put a ``⟦bg:<hex>⟧`` marker at the start of every shaded table cell."""
    for cell in doc.iter(f"{W}tc"):
        shd = cell.find(f"{W}tcPr/{W}shd")
        fill = (shd.get(f"{W}fill") or "").lower() if shd is not None else ""
        if not re.fullmatch(r"[0-9a-f]{6}", fill) or fill == "ffffff":
            continue
        para = cell.find(f"{W}p")
        if para is None:
            continue
        run = ET.Element(f"{W}r")
        ET.SubElement(run, f"{W}t").text = f"⟦bg:{fill}⟧"
        ppr = para.find(f"{W}pPr")
        para.insert(1 if ppr is not None else 0, run)


def _add_grid_rows(doc: ET.Element) -> None:
    """Insert a first row with one cell per grid column into every table.

    Pandoc takes a table's column count from its first row, so a table whose first row
    is one merged cell would lose all other columns. The Lua filter removes these rows.
    """
    for table in doc.iter(f"{W}tbl"):
        cols = len(table.findall(f"{W}tblGrid/{W}gridCol"))
        first = table.find(f"{W}tr")
        if cols < 2 or first is None:
            continue
        row = ET.Element(f"{W}tr")
        for _ in range(cols):
            cell = ET.SubElement(row, f"{W}tc")
            run = ET.SubElement(ET.SubElement(cell, f"{W}p"), f"{W}r")
            ET.SubElement(run, f"{W}t").text = "⟦grid⟧"
        table.insert(list(table).index(first), row)


# -------------------------------------------------------------------- 2. pandoc


def run_pandoc(docx: Path, work: Path) -> str:
    """Convert the prepared .docx to GitHub-flavoured Markdown with the Lua filter."""
    import os

    env = dict(os.environ, SK_PALETTE=",".join(f"{k}={v}" for k, v in PALETTE.items()))
    out = work / "all.md"
    subprocess.run(
        [
            pypandoc.get_pandoc_path(),
            str(docx),
            "-f",
            "docx+styles",
            "-t",
            "gfm",
            "--wrap=none",
            f"--extract-media={work / 'media'}",
            "--lua-filter",
            str(Path(__file__).with_name("gdoc.lua")),
            "-o",
            str(out),
        ],
        check=True,
        env=env,
    )
    return out.read_text("utf-8")


# ------------------------------------------------------------------ 3. markdown cleanup

HEADING = re.compile(r"^(#{1,6})[ \t]*(.*?)[ \t]*$")
NUMBERING = re.compile(r"^\d+(?:\.\d+)*\.?\s*(?=\S)")
LEADING_SYMBOLS = re.compile(r"^([^\w\s(\"'«]+)\s*(?=\w)")
# Images extracted by pandoc: group 1 is the media file name, group 2 the other attributes.
IMG = re.compile(r'<img src="(?:[^"]*?[/\\])?media[/\\](?:media[/\\])?([^"/\\]+)"([^>]*?)\s*/?>')


def clean_heading_text(text: str) -> str:
    """Strip numbering and inline formatting from a heading, put a space after a leading emoji."""
    text = re.sub(r"</?(u|strong|em|span|mark)[^>]*>", "", text)
    text = re.sub(r"(\*\*|__)", "", text).strip()
    text = NUMBERING.sub("", text)
    text = LEADING_SYMBOLS.sub(lambda m: m.group(1) + " ", text)
    return text.strip()


def clean_markdown(md: str) -> list[str]:
    """Clean headings, drop empty ones, and squeeze blank lines."""
    out: list[str] = []
    in_fence = False
    for line in md.splitlines():
        if line.startswith("```"):
            in_fence = not in_fence
        m = None if in_fence else HEADING.match(line)
        if m:
            if IMG.fullmatch(m.group(2).strip()):  # heading containing only an image
                out.append(m.group(2).strip())
                continue
            text = clean_heading_text(m.group(2))
            if not text:
                continue
            line = f"{m.group(1)} {text}"
        out.append(line)
    text = re.sub(r"\n{3,}", "\n\n", "\n".join(out))
    return text.split("\n")


def is_banner(line: str) -> bool:
    """A tab cover image, as marked by gdoc.lua (classes may be dropped, the height stays)."""
    return bool(IMG.search(line)) and ('class="banner"' in line or 'height="213"' in line)


@dataclass
class Page:
    path: str  # relative to docs/
    lines: list[str]
    meta: dict
    tab: Tab | None = None


def split_tabs(lines: list[str]) -> list[Page]:
    """Cut the document at each tab's first heading and turn every tab into one or more pages."""
    starts: list[int] = []
    pos = 0
    for tab in TABS:
        pattern = re.compile(rf"^# .*{tab.start}")
        for i in range(pos, len(lines)):
            if pattern.match(lines[i]):
                starts.append(i)
                pos = i + 1
                break
        else:
            raise SystemExit(f"Start of tab {tab.title!r} not found (pattern {tab.start!r})")

    # A tab starts at its cover image when there is one before its first heading
    # (sometimes with an intro paragraph between the cover and the heading).
    for n in range(1, len(starts)):
        for i in range(starts[n] - 1, starts[n - 1], -1):
            if lines[i].startswith("#"):
                break
            if is_banner(lines[i]):
                starts[n] = i
                break
    starts[0] = 0  # the first tab also gets whatever precedes its heading (its banner)

    pages: list[Page] = []
    for n, tab in enumerate(TABS):
        chunk = lines[starts[n] : starts[n + 1] if n + 1 < len(TABS) else len(lines)]
        new = split_by_h1(tab, chunk) if tab.dest.endswith("/") else [single_page(tab, chunk)]
        for page in new:
            page.tab = tab
        pages.extend(new)
    return pages


def spread_banners(pages: list[Page]) -> None:
    """Give every page its tab's cover image as ``banner``.

    A tab without a cover borrows the one of an earlier tab in the same top-level folder.
    """
    by_tab: dict[str, tuple] = {}
    for page in pages:
        if "banner" in page.meta and page.tab:
            by_tab.setdefault(page.tab.title, (page.meta["banner"], page.meta.get("banner_y")))
    by_folder: dict[str, tuple] = {}
    for tab in TABS:
        folder = tab.dest.split("/")[0] if "/" in tab.dest else ""
        if tab.title in by_tab:
            by_folder.setdefault(folder, by_tab[tab.title])
        elif folder in by_folder:
            by_tab[tab.title] = by_folder[folder]
    for page in pages:
        if page.tab and page.tab.title in by_tab:
            banner, y = by_tab[page.tab.title]
            page.meta["banner"] = banner
            page.meta.pop("banner_y", None)
            if y is not None:
                page.meta["banner_y"] = y


def single_page(tab: Tab, chunk: list[str]) -> Page:
    """The whole tab as one page titled with the tab name; its headings move one level down."""
    body = []
    for line in chunk:
        m = HEADING.match(line)
        if m and len(m.group(1)) < 6:
            line = "#" + line
        body.append(line)
    return Page(tab.dest, [f"# {tab.title}", "", *body], dict(tab.meta))


def split_by_h1(tab: Tab, chunk: list[str]) -> list[Page]:
    """One page per top-level heading; text before the first heading goes to the first page."""
    sections: list[list[str]] = []
    preamble: list[str] = []
    for line in chunk:
        if line.startswith("# "):
            sections.append([line])
        elif sections:
            sections[-1].append(line)
        else:
            preamble.append(line)
    pages = []
    used: set[str] = set()
    for i, section in enumerate(sections):
        title = section[0][2:]
        name = page_name(title)
        while name.lower() in used:
            name += " 2"
        used.add(name.lower())
        lines = section if i else [*preamble, *section]
        if i == 0 and preamble:  # keep the title first, banner right under it
            lines = [section[0], "", *preamble, *section[1:]]
        pages.append(Page(f"{tab.dest}{name}.md", lines, dict(tab.meta)))
    return pages


def page_name(title: str) -> str:
    """File name for a page: the heading without leading emoji or characters Obsidian forbids."""
    name = re.sub(r"^[^\w(]+", "", title).replace("/", " and ")
    name = re.sub(r'[\\:*?"<>|#^\[\]]', "", name)
    return re.sub(r"\s+", " ", name).strip() or "Untitled"


def fix_images(page: Page, images: dict[str, str]) -> None:
    """Point image placeholders at the converted files: embeds in Markdown, vault paths in HTML."""
    in_html = 0
    out = []
    for line in page.lines:
        in_html += line.count("<table") - line.count("</table>")
        inside = in_html > 0 or "<table" in line or "</table>" in line

        def repl(m: re.Match, inside: bool = inside) -> str:
            name = images.setdefault(m.group(1), webp_name(m.group(1)))
            width = re.search(r'width="(\d+)"', m.group(2))
            if inside:
                w = f' width="{width.group(1)}"' if width else ""
                return f'<img src="{IMAGE_DIR}/{name}"{w} />'
            if is_banner(m.group(0)):  # tab cover: becomes the page banner
                page.meta.setdefault("banner", f'"[[{name}]]"')
                if m.group(1) in CROP_Y:
                    page.meta.setdefault("banner_y", CROP_Y[m.group(1)])
                return ""
            return f"![[{name}|{width.group(1)}]]" if width else f"![[{name}]]"

        out.append(IMG.sub(repl, line))
    page.lines = out


# Sites whose links get a logo from the CSS; the doc's hand-made square "icons" before them go.
ICON_SITES = (
    "youtube.com",
    "youtu.be",
    "twitch.tv",
    "fxtwitch.seria.moe",
    "discord.com",
    "discord.gg",
    "github.com",
    "reddit.com",
    "google.com",
    "bilibili.com",
    "biligame.com",
    "fandom.com",
)
# The doc's hand-made link icons: coloured squares, 🐈‍⬛ GitHub, 🐽 Discord, 🔳 Bilibili.
# A square that is part of a joined emoji (like the ⬛ in 🐈‍⬛) is not an icon on its own.
_ICON = "(?:🐈‍⬛|🐽|🔳|(?<!‍)[🟥🟧🟨🟩🟦🟪🟫⬛⬜])"
# The icon alone, or wrapped in a span (and underline) that contains nothing else.
_WRAPPED_ICON = rf"(?:<span [^>]*>(?:<u>)?{_ICON}(?:</u>)?</span>|{_ICON})"
_LINK_START = r'(?:<a href="|\[(?:\\.|[^\]\n])*\]\()(https?://[^"\)\s]+)'

LINK_SQUARE = re.compile(rf"{_WRAPPED_ICON}\s*(?={_LINK_START})")
# An icon at the end of a longer coloured span: remove just the icon, keep the closing tags.
TRAILING_ICON = re.compile(rf"{_ICON}(?=\s*(?:</u>)?\s*</span>\s*{_LINK_START})")
# Google Docs sometimes leaves the link's first letters with the icon: 🟩C<a>ombat Art Stats</a>
ICON_WITH_SPLIT_TEXT = re.compile(
    rf'<span [^>]*>{_ICON}(?:<u>)?([^<>\s]{{1,3}})(?:</u>)?</span>(<a href="(https?://[^"]+)"[^>]*>)'
)
SQUARE_INSIDE_HTML_LINK = re.compile(rf'(<a href="(https?://[^"]+)"[^>]*>)\s*{_WRAPPED_ICON}\s*')
SQUARE_INSIDE_MD_LINK = re.compile(rf"\[\s*{_WRAPPED_ICON}\s*((?:\\.|[^\]\n])*\]\((https?://[^)\s]+))")


def _has_icon(url: str) -> bool:
    host = re.sub(r"^https?://", "", url).split("/")[0].lower()
    return any(host == s or host.endswith("." + s) for s in ICON_SITES)


def strip_link_squares(text: str) -> str:
    """Remove the doc's hand-made icons before or at the start of links to sites that get a CSS logo."""
    text = ICON_WITH_SPLIT_TEXT.sub(lambda m: m.group(2) + m.group(1) if _has_icon(m.group(3)) else m.group(0), text)
    text = LINK_SQUARE.sub(lambda m: "" if _has_icon(m.group(1)) else m.group(0), text)
    text = TRAILING_ICON.sub(lambda m: "" if _has_icon(m.group(1)) else m.group(0), text)
    text = SQUARE_INSIDE_HTML_LINK.sub(lambda m: m.group(1) if _has_icon(m.group(2)) else m.group(0), text)
    return SQUARE_INSIDE_MD_LINK.sub(lambda m: "[" + m.group(1) if _has_icon(m.group(2)) else m.group(0), text)


def webp_name(media: str) -> str:
    stem, ext = media.rsplit(".", 1)
    return f"doc-{stem}.{'gif' if ext.lower() == 'gif' else 'webp'}"


def frontmatter(meta: dict) -> list[str]:
    if not meta:
        return []
    return ["---", *(f"{k}: {v}" for k, v in meta.items()), "---", ""]


# ------------------------------------------------------------------- 4. output


def write_pages(pages: list[Page], docs: Path) -> None:
    for page in pages:
        path = docs / page.path
        path.parent.mkdir(parents=True, exist_ok=True)
        text = strip_link_squares("\n".join(frontmatter(page.meta) + page.lines).strip() + "\n")
        path.write_text(re.sub(r"\n{3,}", "\n\n", text), "utf-8")


def write_nav(pages: list[Page], docs: Path) -> None:
    """Write ``.nav.yml`` files so the site keeps the document's order."""
    import json

    def entry(item) -> str:
        if isinstance(item, tuple):
            return f"  - {json.dumps(item[0], ensure_ascii=False)}: {json.dumps(item[1], ensure_ascii=False)}"
        return f"  - {json.dumps(item, ensure_ascii=False)}"

    folders = dict(FOLDERS)
    for tab in TABS:
        if tab.dest.endswith("/"):
            folder = tab.dest.rstrip("/")
            folders[folder] = [Path(p.path).name for p in pages if p.path.startswith(tab.dest)]
    for folder, items in folders.items():
        (docs / folder).mkdir(parents=True, exist_ok=True)
        (docs / folder / ".nav.yml").write_text("nav:\n" + "\n".join(entry(i) for i in items) + "\n", "utf-8")


def convert_images(images: dict[str, str], media: Path, docs: Path) -> None:
    out_dir = docs / IMAGE_DIR
    out_dir.mkdir(parents=True, exist_ok=True)
    found = {p.name: p for p in media.rglob("*") if p.is_file()}
    for src_name, dest_name in images.items():
        src = found.get(src_name)
        if src is None:
            print(f"  ! missing image {src_name}")
            continue
        dest = out_dir / dest_name
        if dest.suffix == ".gif":
            shutil.copyfile(src, dest)
            continue
        subprocess.run(
            [
                "ffmpeg",
                "-loglevel",
                "error",
                "-y",
                "-i",
                str(src),
                "-vf",
                f"scale='min({MAX_IMAGE_WIDTH},iw)':-1",
                "-c:v",
                "libwebp",
                "-quality",
                "82",
                str(dest),
            ],
            check=True,
        )


@click.command(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
@click.argument("docx", type=click.Path(exists=True, dir_okay=False, path_type=Path))
@click.option("--docs", type=click.Path(file_okay=False, path_type=Path), default=Path("docs"), show_default=True)
@click.option("--work", type=click.Path(file_okay=False, path_type=Path), help="Keep intermediate files here.")
def main(docx: Path, docs: Path, work: Path | None) -> None:
    """Import the .docx export into the vault."""
    work = work or Path(tempfile.mkdtemp(prefix="sekiro-import-"))
    work.mkdir(parents=True, exist_ok=True)
    print("1/4 preparing docx")
    prepared = work / "prepared.docx"
    read_image_crops(docx)
    prepare_docx(docx, prepared)
    print("2/4 running pandoc")
    md = run_pandoc(prepared, work)
    print("3/4 splitting into pages")
    pages = split_tabs(clean_markdown(md))
    images: dict[str, str] = {}
    for page in pages:
        fix_images(page, images)
    spread_banners(pages)
    write_pages(pages, docs)
    write_nav(pages, docs)
    print(f"    {len(pages)} pages")
    print(f"4/4 converting {len(images)} images")
    convert_images(images, work / "media", docs)
    print("done")


if __name__ == "__main__":
    main()
