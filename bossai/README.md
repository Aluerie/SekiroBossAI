# 🧠 Boss AI

Reads an enemy's AI straight from the game files: the decompiled Lua battle script, the attack params and the animation timelines (TAE). The result is a list of every move with its timings, and a flowchart of how the enemy picks them.

## 🧰 Setup

Everything is set in [`gamedata/paths.py`](../gamedata/paths.py). It needs:

| What | Used for |
|---|---|
| Sekiro install | `oo2core_6_win64.dll` (Oodle) and `script/*.luabnd.dcx` (AI scripts) |
| Files unpacked with UXM | `chr/cXXXX.anibnd.dcx` (animation timelines) |
| `mods/param/gameparam/gameparam.parambnd.dcx` | Params. These are the ModEngine ones, so they can contain mod edits |
| [Smithbox](https://github.com/vawser/Smithbox) | Param layouts, enums and community row names (English and Japanese) |
| [DSAnimStudio](https://github.com/Meowmaritus/DSAnimStudio) | `Res/TAE.Template.SDT.xml`: names and layouts of TAE events |
| [DSLuaDecompiler](https://github.com/katalash/DSLuaDecompiler) | Turns the compiled Lua into readable Lua |

Python reads the archives itself (zlib and Oodle), so WitchyBND isn't needed.

## 🚀 Usage

```sh
uv run python -m bossai c5080
```

The character id is the `cXXXX` of the model (Gyoubu is `c5080`). It writes `bossai/out/c5080/`:

| File | What |
|---|---|
| `NNNNNN_battle.lua` | Decompiled battle script: picks the moves |
| `NNNNNN_logic.lua` | Decompiled logic script: target and state handling |
| `attacks.csv` | Every BehaviorParam row: Japanese name, damage, posture damage, damage type, whether it can be blocked or deflected, what happens on a perfect deflect, grabs |
| `timeline.txt` | Every animation: hitboxes, bullets and SpEffects with their timings. `*` marks the ones the scripts mention |
| `speffects.txt` | Every SpEffect the scripts or the animations mention, with its name |

`out/` is committed, so the scripts can be read without the game. Rerunning the command overwrites the generated files but never deletes anything; delete a file yourself when a change means it is no longer extracted.

### 📖 The folder's README

Each folder has a `README.md` in two parts:

- **Hand-written, at the top:** how that boss's AI works and what is odd in it. Write it for every new boss; the command never touches it.
- **🧾 Reference, generated:** everything between `<!-- bossai:generated -->` and `<!-- /bossai:generated -->` is rewritten on every run (the command creates the README with a stub heading if there is none). It has, for each fight script and the logic script paired with it:
  - **Landmarks:** line ranges of `Activate`, `Interrupt`, `Kengeki_Activate`, `Parry` and the other non-act functions, and where the weights, cooldowns and act table start.
  - **Acts:** every act with its lines, the animations it plays (following calls to other functions), the weights it gets and where, its cooldown, and what keeps it from happening: never weighted, not defined, a cooldown on an animation it doesn't play, a cooldown that reads another act's weight, places that zero it.
  - **Signals from animations:** each SpEffect the script reads that animations send (logic signals 5025 to 5039, Kengeki recoils, boss states). It lists which animations of the script's group send it and when, and where the script reads it. An attack animation the script never plays gets a `†`.
  - **Number slots and timers:** every `SetNumber`/`GetNumber` and `SetTimer`/`IsFinishTimer`/`GetTimer` slot, what sets it to what, and where it is read.
  - **SpEffect checks:** every SpEffect the script tests, on whom, its name in the game files, and where.

  **Bold** marks something that can't work as written: a signal nothing (or only animations the script never plays) sends, a weighted act that isn't defined, a slot read but never set, a weight overwritten by another act's cooldown.

The Meaning columns come from `bossai/glossary.csv` (`key,meaning`). Write a meaning there once and it shows up for every boss after:

| Key | For |
|---|---|
| `speffect:110450` | A SpEffect, in every script |
| `speffect:540000_battle:5025` | A SpEffect in one script (logic signals mean something different in each boss) |
| `number:508000_battle:7` | Number slot 7 of one script |
| `timer:508000_battle:3` | Timer 3 of one script |

Fill in the slots and signals while working out a new boss, then rerun the command.

### 🔀 Bosses with phases or shared models

- **Shared animations.** A model without its own `anibnd` (Fire Isshin, `c5430`) plays another one's. The command then reads the model its BehaviorParam rows point to (`c5400`), or the one given with `--anim c5400`.
- **Animation groups.** One TAE can hold several sets: `a000_` (ids 3000+) and `a100_` (ids 100003000+). A SpEffect with `animIdOffset` (200031 is `100000000`) moves the boss onto the second set, and from then on the scripts' numbers mean those animations. `timeline.txt` lists them as `a100_3007`.
- **AI swaps.** The map's event script can switch an enemy to another think row mid-fight, with `2004[19] (entity, NpcThinkParam id)` in its EMEVD. The command also decompiles every think row that starts with the character's number (Sword Saint: 54000000 for his first bar, 54000100 after the swap). Search `event/*.emevd.dcx` for the think id to see what triggers the swap.
- **Dead branches.** An interrupt that waits for a logic signal (`5025` to `5039`) only fires if one of the animations that script plays sends it: check `timeline.txt`. Watch for copy-paste slips such as `probabilities[31] = SetCoolTime(..., probabilities[22], ...)`.

## 🌳 Charts on the website

A boss's flowchart is data in `docs/assets/bossai/cXXXX.json`, drawn by `docs/assets/bossai/bossai.js` (styles in `sekiro.css`, under "Boss AI flowcharts"). Gyoubu's [`c5080.json`](../docs/assets/bossai/c5080.json) is the example to copy:

- `acts`: every move, keyed by the act number (`A37`, Kengeki `K36`) or the animation of an interrupt (`a3046`). `n` name, `m` animations, `cd` cooldown, `d` description, `t` tags (`peril`, `p2` second bar only, `k` Kengeki, `rc` recoils when deflected), `mv: 1` for movement.
- `charts`: named charts. A ladder (`start` plus `ladder`) is a column of checks, the first match wins. Other nodes are `{"if": question, "kids": [[label, node], ...]}` (add `"ken": true` for the Kengeki colour), `{"pick": [{"a": "A37", "w": 150, "only": "..."}]}` (a weighted roll; any act field can be overridden here) and `{"note": "html"}`.

The page goes in `docs/Boss AI/`: copy `Gyoubu Oniwa AI.md`. Each `<div class="bossai" data-boss="c5080" data-chart="choice"></div>` draws one chart. Under its `## 📝 My notes` heading, one `###` heading per move with the move id in it (`### 🖌️ A37 Combo 1`); on the website, whatever is written under it is shown inside that move's card, and the section itself is hidden.

Cards can play a clip of their move: [`clips/README.md`](../clips/README.md) explains how they are recorded, cut and published.

## 📖 Reading the battle script

`Goal.Activate` runs each time the previous action ends. It fills `probabilities[n]` (weights) and `acts[n] = self.ActNN`, then `Common_Battle_Activate` picks one by weight. Inside it:

- `ai:GetDist(TARGET_ENE_0)` is the distance to the player in metres. `IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F/B/L/R, angle)` checks whether the player is inside a cone of that width in front of, behind, left of or right of the boss.
- `ai:HasSpecialEffectId(TARGET_SELF, id)` reads a state, usually set by the current animation's TAE.
- `ai:GetNinsatsuNum()` most likely counts the deathblows the boss has left, so `<= 1` means his last health bar. Most bosses' scripts compare it with `<= 1`.
- `SetCoolTime(ai, goal, anim, seconds, weight, 1)` zeroes the weight if that animation played within the last `seconds`. When the animation doesn't exist, the cooldown never applies.
- A weight that is never set above zero makes the act unreachable. Many scripts define acts they never use.

`Goal.ActNN` functions queue animations with `goal:AddSubGoal(...)`. `ComboTunable`/`ComboRepeat` chain animations into a combo, `ApproachTarget`/`LeaveTarget` walk, `SidewayMove` circles, and `ai:SetNumber`/`SetTimer` keep state between decisions.

`Goal.Kengeki_Activate` runs first in `Activate`. `ReturnKengekiSpecialEffect` returns the deflect state the boss is in, and its acts are the counters after you perfectly deflect him:

| SpEffect | Meaning |
|---|---|
| 200200 / 200201 | Recoiled right / left (from `a8600` / `a8601`) |
| 200227 / 200228 | Strong special recoil right / left (`a8602` / `a8603`) |

`Goal.Interrupt` reacts during an action, mostly to SpEffects the TAE adds at a set moment: `5026` to `5039` are generic "logic judgment" signals. Find which animation adds one in `timeline.txt` to know when the branch can fire. `Goal.Damaged` runs when he takes damage.

## 🎯 Reading the attacks

- A perilous attack spawns an invisible "dummy bullet" named `危険な攻撃予兆` ("dangerous attack warning") at its start, which shows the kanji. `_近`/`_遠` are the near and far versions.
- `blockable = no` and `deflectable = yes` is a perilous thrust (Mikiri if the type is `Thrust`). `no` for both is a grab or a sweep, and `grab start` tells the grab apart.
- `on_deflect`: `recoil right/left` means a perfect deflect makes him recoil, which can start Kengeki. `flinch only` means he carries on.
- `hits = allies/objects only` hitboxes don't hurt the player (e.g. a horse trampling his own soldiers and props).
- `missing AtkParam row: never hits` usually marks cut content, together with animations the AI never gives a weight.
- Stagger (`dmgLevel`) 9 to 10 are the big knockdowns.
- Japanese row names are the developers' own names for the moves and are more reliable than the community English ones.
