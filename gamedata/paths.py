"""Where the game files and modding tools live on this PC. Edit these when something moves."""

from pathlib import Path

# Game install: holds the Oodle DLL and the original Lua archives.
GAME = Path(r"C:\_GAMES\Sekiro - Shadows Die Twice")
OODLE = GAME / "oo2core_6_win64.dll"
SCRIPTS = GAME / "script"

# Files unpacked from the game's data archives with UXM (chr/*.anibnd.dcx and friends).
UNPACKED = Path(r"C:\_GAMES\Modding\_SEKIRO")
CHR = UNPACKED / "chr"

# Params as loaded through ModEngine. They can contain mod edits.
GAMEPARAM = GAME / "mods" / "param" / "gameparam" / "gameparam.parambnd.dcx"

# Smithbox: param field layouts (Defs) and community row names (English and Japanese).
SMITHBOX = Path(r"C:\_GAMES\Modding\Smithbox_2_2_5_2026_08_29_a")
PARAM_DEFS = SMITHBOX / "Assets" / "PARAM" / "SDT" / "Defs"
ROW_NAMES = SMITHBOX / "Assets" / "PARAM" / "SDT" / "Param Row Names"

# DSAnimStudio's TAE event template for Sekiro, and the Lua decompiler.
TAE_TEMPLATE = Path(r"C:\_GAMES\Modding\DSAS_4.9.9_HOTFIX_b\Res\TAE.Template.SDT.xml")
LUA_DECOMPILER = Path(r"C:\_GAMES\Modding\DSLuaDecompiler\DSLuaDecompiler.exe")

# Boss clips: SekiroTool's animation logs (its "Log Animations" checkbox) and OBS recordings with the clips cut
# from them. The OBS WebSocket password is read from OBS_PASSWORD_FILE, never from the repo.
ANIMATION_LOGS = Path.home() / "AppData" / "Roaming" / "SekiroTool" / "AnimationLogs"
RECORDINGS = Path(r"D:\recordings")
CLIPS = RECORDINGS / "clips"
OBS_PASSWORD_FILE = Path.home() / ".obs-websocket-password"
# Local checkout of the SekiroClips repo: the published clips, served by its GitHub Pages site.
CLIPS_REPO = Path(r"D:\CODE\SekiroClips")
