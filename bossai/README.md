# 🧠 Boss AI

Reads an enemy's AI straight from the game files: the decompiled Lua battle script, the attack params and the animation timelines (TAE). The result is a list of every move with its timings, and a flowchart of how the enemy picks them.

## 🧰 Setup

Everything is set in [`gamedata/paths.py`](../gamedata/paths.py). It needs:

| What | Used for |
|---|---|
| Sekiro install | `oo2core_6_win64.dll` (Oodle) |
| Files unpacked with [UXM Selective Unpack](https://github.com/Nordgaren/UXM-Selective-Unpack) into `C:\_GAMES\Modding\_SEKIRO` | `chr/cXXXX.anibnd.dcx` (animation timelines), `script/*.luabnd.dcx` (AI scripts), `param/gameparam/gameparam.parambnd.dcx` (params, vanilla), `map/mapstudio/*.msb.dcx` (enemy placements), `event/*.emevd.dcx` (map event scripts) |
| [Smithbox](https://github.com/vawser/Smithbox) | Param layouts, enums and community row names (English and Japanese) |
| [DSAnimStudio](https://github.com/Meowmaritus/DSAnimStudio) | `Res/TAE.Template.SDT.xml`: names and layouts of TAE events |
| [DSLuaDecompiler](https://github.com/katalash/DSLuaDecompiler) | Turns the compiled Lua into readable Lua |
| [DarkScript3](https://github.com/AinTunez/DarkScript3) | `Resources/sekiro-common.emedf.json`: names and layouts of event instructions |

Python reads the archives itself (zlib and Oodle), so WitchyBND isn't needed.

`gamedata/msb.py` finds where a model is placed in the maps, with each enemy's entity id, NpcParam and think row (`python -m bossai` prints them). `gamedata/emevd.py` reads the map event scripts with their template parameters filled in: `calls()` lists every instruction as it runs, so you can search for the events that touch an entity id or a SpEffect. The scripts often wait for a SpEffect the AI or an animation sets (a phase change, a whistle), and that's where to look when a script reacts to something it never causes itself.

`gamedata/fmg.py` reads the game's text (`msg/engus`). `gamedata/names.py` uses it for the output folder names: the name the game shows on the boss's health bar, or the words several bosses sharing one model have in common (`c1470-Lone-Shadow`), falling back to Smithbox's row names for models without a health bar.

## 🚀 Usage

```sh
uv run python -m bossai c5080
```

The character id is the `cXXXX` of the model (Gyoubu is `c5080`). It writes `bossai/out/c5080-Gyoubu-Oniwa/` (the id plus the model's name, so the folders are easy to tell apart):

| File | What |
|---|---|
| `NNNNNN_battle.lua` | Decompiled battle script: picks the moves |
| `NNNNNN_logic.lua` | Decompiled logic script: target and state handling |
| `attacks.csv` | Every BehaviorParam row: Japanese name, damage (physical, plus any magic, fire, lightning or dark: `32 + 128 magic`), posture damage, damage type, whether it can be blocked or deflected, what happens on a perfect deflect, grabs. A bullet that deals nothing itself takes the damage of the bullet it turns into or leaves behind, which the note names |
| `timeline.txt` | Every animation: hitboxes, bullets, SpEffects and event messages (`MSG`) with their timings. `*` marks the ones the scripts mention. A hit that only counts in a state says which of his SpEffects gives it: `(only with SpEffect 3137040 ...)`, the Blazing Bull's burning hits. An animation that copies another's events says so, e.g. `a3092 (events imported from a8603)`, and the events are listed under the source |
| `speffects.txt` | Every SpEffect the scripts, the animations or his NpcParam rows mention, with its name |
| `events.txt` | His HP, posture, posture regeneration (and how it slows at lower HP) and collision radius, the SpEffects he starts with (NpcParam), then every map event that names him, decoded: what the AI script can't see |

A model with no NpcParam rows of its own is found through its placements: the NpcParam and think rows its map entities use. Inner Genichiro (`c7103`, `c7113`) is placed with Genichiro's rooftop rows and his own think rows.

`uv run python -m bossai common` writes `out/common/`: the shared scripts (`aicommon.luabnd.dcx`) every enemy's script calls into, see "Shared helpers and event commands" below.

`out/` is committed, so the scripts can be read without the game. Rerunning the command overwrites the generated files but never deletes anything; delete a file yourself when a change means it is no longer extracted.

### 📖 The folder's README

Each folder has a `README.md` in two parts:

- **Hand-written, at the top:** how that boss's AI works and what is odd in it. Write it for every new boss; the command never touches it.
- **🧾 Reference, generated:** everything between `<!-- bossai:generated -->` and `<!-- /bossai:generated -->` is rewritten on every run (the command creates the README with a stub heading if there is none). It has, for each fight script and the logic script paired with it:
  - **Landmarks:** line ranges of `Activate`, `Interrupt`, `Kengeki_Activate`, `Parry` and the other non-act functions, and where the weights, cooldowns and act table start.
  - **Acts:** every act with its lines, the animations it plays (following calls to other functions; an animation kept in a local lists every value the branches above can leave in it, so `a3004, a3007` for a roll between two), the weights it gets and where, its cooldowns (animation, seconds, soft or hard), and what keeps it from happening: never weighted, not defined, a cooldown that also waits after another act's animation (or an interrupt's) or on one the script never plays, a cooldown that reads another act's weight, timers that lock it (with what sets them, for how long), places that zero it. "Alone in its roll" marks a weight no other act shares on any line that can run with it, so a soft cooldown doesn't hold it back there.
  - **Signals from animations:** each SpEffect the script reads that animations send (logic signals 5025 to 5039, Kengeki recoils, boss states). It lists which animations of the script's group send it and when, and where the script reads it. An attack animation the script never plays gets a `†`.
  - **SpEffect checks:** every SpEffect the script tests, on whom, its name in the game files, and where.

  - **Slots, once per enemy:** every `SetNumber`/`GetNumber` and `SetTimer`/`IsFinishTimer`/`GetTimer` slot, what sets it to what, and where it is read. Slots belong to the enemy's AI, so one table covers every script one placed enemy runs: its logic script and each phase's battle script (the think rows the map gives it and the ones its events switch it to). Two enemies that share a logic script, like the Ape Duo's apes, get a table each. A slot given by a constant shows its number from `ai_define.lua` (`14 (AI_TIMER_PARRY_INTERVAL)`); a name nothing defines is bold. Named slots (`SetStringIndexedNumber("Dist_SideStep", 5)`) get a table of their own, with the sets and reads in the shared scripts (`shared common_func_FDP Init_Pseudo_Global L165`) of the slots the boss's scripts use.

  **Bold** marks something that can't work as written: a signal nothing (or only animations the script never plays) sends, a weighted act that isn't defined, a slot read but never set or named by an undefined constant, a weight overwritten by another act's cooldown.

The Meaning columns come from `bossai/glossary.csv` (`key,meaning`). Write a meaning there once and it shows up for every boss after:

| Key | For |
|---|---|
| `speffect:110450` | A SpEffect, in every script |
| `speffect:540000_battle:5025` | A SpEffect in one script (logic signals mean something different in each boss) |
| `number:508000_battle:7` | Number slot 7 of one script (its table shows the line of each script that has one, labelled when they differ) |
| `timer:508000_battle:3` | Timer 3 of one script |
| `timer:AI_TIMER_PARRY_INTERVAL` | A slot given by a constant, in every script |
| `named:510000_battle:KengekiID` | A named slot of one script |
| `named:Dist_SideStep` | A named slot, in every script |

Fill in the slots and signals while working out a new boss, then rerun the command.

### 🔀 Bosses with phases or shared models

- **Shared animations.** A model without its own `anibnd` (Isshin Ashina, `c5430`) plays another one's. The command then reads the model its BehaviorParam rows point to (`c5400`), or the one given with `--anim c5400`.
- **Animation groups.** One TAE can hold several sets: `a000_` (ids 3000+) and `a100_` (ids 100003000+). A SpEffect with `animIdOffset` (200031 is `100000000`) moves the boss onto the second set, and from then on the scripts' numbers mean those animations. `timeline.txt` lists them as `a100_3007`.
- **AI swaps.** The map's event script can switch an enemy to another think row mid-fight, with `2004[19] (entity, NpcThinkParam id)` in its EMEVD. The command also decompiles every think row that starts with the character's number (Sword Saint: 54000000 for his first bar, 54000100 after the swap). `events.txt` shows what triggers the swap (`Set Character AI ID`).
- **Dead branches.** An interrupt that waits for a logic signal (`5025` to `5039`) only fires if one of the animations that script plays sends it: check `timeline.txt`. Watch for copy-paste slips such as `probabilities[31] = SetCoolTime(..., probabilities[22], ...)`.

## 🌳 Charts on the website

A boss's flowchart is data in `docs/assets/bossai/cXXXX.json`, drawn by `docs/assets/bossai/bossai.js` (styles in `sekiro.css`, under "Boss AI flowcharts"). Gyoubu's [`c5080.json`](../docs/assets/bossai/c5080.json) is the example to copy:

- `acts`: every move, keyed by the act number (`A37`, Kengeki `K36`) or the animation of an interrupt (`a3046`, or `a100_3012` from the second animation group). When one model runs several scripts, the second one's acts are `SA`/`SK` (Sword Saint's spear bars, the Headless Ape) a partner's are `BA`/`BK` (the Brown ape), and a third script's `LA`/`LK` (Shigenori Yamauchi, beside the generals and the Seven Spears on c1020), so all of them fit in one file. `n` name, `m` animations, `cd` cooldown (format under "Reading the battle script"), `d` description (what happens, in words: no hit times, damage numbers or block/deflect rules, which the hit strip shows), `pk` the kind of a perilous attack (`thrust`, `sweep`, `grab`, or another word like `lightning`; the build warns when a perilous act has none), `t` tags (`peril`, `p2` second bar only, `p3` third bar only, `k` Kengeki, `rc` recoils when deflected), `mv: 1` for movement. A boss whose phases aren't health bars renames the tags with a top-level `tags`, e.g. `"tags": {"p2": "Unchained"}`.
- `scripts`: the battle script each card prefix comes from, as `chr/script`: `{"": "c5400/540000", "S": "c5400/540010"}`, or another model's (`"S": "c7110/711000"`, Genichiro's Way of Tomoe cards). The cards then show each act's range checks after its animations, from `cXXXX.combos.json`, which `python -m bossai` writes: `a3001 ≤3.3 m · front` (see "Combos that stop early" below). Write `m` with bare ids (`a3001`, not `a100_3001`) so they line up.
- `prefixes`: for a chart with `SA`/`BA` cards, how the clip cutter tells from an animation log row which script chose the act, e.g. `[{"p": "S", "group": 100}]` (Sword Saint: his spear bars play group `a100_`) or `[{"p": "B", "npc": [51000010]}, {"p": "S", "npc": [51000100], "group": 100}]` (the Brown ape's NpcParam, then the Headless Ape). The first rule whose `npc` (NpcParam ids, not think rows) or `group` matches wins; no match is a plain `A`/`K` card.
- `charts`: named charts. A ladder (`start` plus `ladder`) is a column of checks, the first match wins. Other nodes are `{"if": question, "kids": [[label, node], ...]}` (add `"ken": true` for the Kengeki colour), `{"pick": [{"a": "A37", "w": 150, "only": "..."}]}` (a weighted roll; any act field can be overridden here; `"p": 30` instead of `w` is a fixed chance in percent, for a script's `random <= 30`, and its group reads "by chance") and `{"note": "html"}`.

The page goes in `docs/` (and in `docs/.nav.yml`): copy `Gyoubu Oniwa.md`. Each `<div class="bossai" data-boss="c5080" data-chart="choice"></div>` draws one chart. Add `data-tldr` to draw it at a glance instead: the same flowchart, with a chip per move (its share of the roll, `*` when it is only sometimes in it) in place of cards; a chip scrolls to its card. Each page shows its `choice` charts that way first, under `## 🔎 At a glance`. Under its `## 📝 My notes` heading, one `###` heading per move with the move id in it (`### 🖌️ A37 Combo 1`); on the website, whatever is written under it is shown inside that move's card, and the section itself is hidden.

Stats: `python -m bossai.stats` writes `docs/assets/bossai/cXXXX.stats.json` for every model a page's `<div class="bossai-stats" data-chr="...">` names (or the models given): each placed fight with a health bar, its HP, posture and regeneration, and those from NG to NG+7 for every time-of-day step, with and without Charmless. `docs/assets/bossai/stats.js` draws them; `docs/Scaling.md` explains the scaling, and `bossai/stats.py`'s docstring the fields it reads.

Cards can play a clip of their move: [`clips/README.md`](../clips/README.md) explains how they are recorded, cut and published.

Card text describes what the move looks like, not what the game files call it. Those names are one hover away instead: `python -m bossai` writes `docs/assets/bossai/cXXXX.names.json` (`{"a3007": "Thrust from the right position (右構えからの突き)"}`, every damaging hit of the animation), and any animation id on a card, in `m` or `d`, shows them on hover; a tap spells them out after the id. The English is the community's machine translation, so the Japanese comes along.

Cards also draw their hits over time: `python -m bossai` writes `docs/assets/bossai/cXXXX.hits.json`, one line per animation: `"a3009": [[0.5,0.6,"!"],[1.53,1.77,"fn"]]`, each hitbox's start and end (seconds into the animation, from the TAE) and marks from its AtkParam row: `r`/`l` recoils right/left when deflected, `f` only flinches, `x` can't be deflected, `n` can't be blocked, `g` grab, `b` a projectile fired, and `!` alone for the perilous warning (the dummy bullet whose name says 危険). The same hits as `names.json`: damaging, aimed at you. Each animation of a card's `m` that has hits gets a strip, on one scale per card with a tick every second; an interrupt or a partner's card reads the file of the model its script belongs to (`scripts`). Animations chain at times the TAE doesn't fix, so the strips stay one per animation rather than one timeline for the combo.

A card's id links to it: `gyoubu-oniwa/#A37` scrolls to that card and flashes it, so a guide can link to one move. The full charts' moves are also written into the page as a hidden list by `website/hooks/bossai.py`, so the site search finds a move by its name or description; that hook warns when a page's chart div names a missing `cXXXX.json` or chart.

Before publishing a chart, `uv run python -m bossai.tools check cXXXX` (every chart without an id) lists the cards its charts name that `acts` lacks, and the cards in `acts` no chart uses: both should be `-`. The build doesn't run `bossai.js`, so look at a changed chart in a browser too: `uv run --with playwright python -m bossai.tools shots gyoubu-oniwa --out <folder>` builds the site, screenshots every chart of the page in Edge, and prints the page's console errors.

## 📖 Reading the battle script

`Goal.Activate` runs each time the previous action ends. It fills `probabilities[n]` (weights) and `acts[n] = self.ActNN`, then `Common_Battle_Activate` picks one by weight. Inside it:

- `ai:GetDist(TARGET_ENE_0)` is the distance to the player in metres. `IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F/B/L/R, angle)` checks whether the player is inside a cone of that width in front of, behind, left of or right of the boss.
- `ai:HasSpecialEffectId(TARGET_SELF, id)` reads a state, usually set by the current animation's TAE.
- `ai:GetNinsatsuNum()` most likely counts the deathblows the boss has left, so `<= 1` means his last health bar. Most bosses' scripts compare it with `<= 1`.
- `SetCoolTime(ai, goal, anim, seconds, weight, cooldownWeight)` replaces the weight with `cooldownWeight` if that animation played within the last `seconds` (`common_func_FDP.lua` in `aicommon.luabnd.dcx`). The pick is a plain weighted roll, so the last argument matters:
  - **Soft cooldown** (`1`, almost every one in Sekiro): the act stays in the roll at weight 1. Next to weights of 100 or more it all but disappears, but when everything else in that roll is 0 it is the only choice and comes every time.
  - **Hard cooldown** (`0`): the act can't be picked. Only the headless Guardian Ape's screams (SA6, SK11), the Sword Saint's double light wave (SA45) and Isshin Ashina's unused A49 use one.
  - **Boost** (above 1, rare): the weight is *raised* to that number while the animation is recent. Lady Butterfly's A1, A10 and A18 get 400, 300 and 500 after `a3222`, probably the landing of her leap back.

  An act can have several cooldowns, one per animation; often one is on another act's animation, so the two share a wait. When the animation doesn't exist, that cooldown never applies. A cooldown on a walk, run or step animation (a5xxx) can apply even though no subgoal names it: movement goals play those.
- **Timer locks** are hard too: an act sets a timer (`ai:SetTimer(3, 10)` or `:TimingSetTimer(...)`), and `if ai:IsFinishTimer(3) == false then probabilities[24] = 0` (or a branch that needs the timer finished) keeps another act out of the roll until it runs out. Many "cooldowns" the scripts really enforce are these: Genichiro's seven-hit rush (50 s), Tomoe's Mortal Blades (15 s after any of them), the Lone Shadows' backsteps.
- A weight that is never set above zero makes the act unreachable. Many scripts define acts they never use.

On the cards, `cd` reads like `15 s; also after K9; hard 10 s after K30 or K31`: the plain seconds are the act's own soft cooldown, "also after" names acts whose animations start the same one, and the parts that say `hard` are hard cooldowns or timer locks. The card shows a soft part with ⏳ and a hard one with 🔒, in red.

`Goal.ActNN` functions queue animations with `goal:AddSubGoal(...)`. `ComboTunable`/`ComboRepeat` chain animations into a combo, `ApproachTarget`/`LeaveTarget` walk, `SidewayMove` circles, and `ai:SetNumber`/`SetTimer` keep state between decisions.

### ✂️ Combos that stop early

The attack goals' arguments are `(goal, life, animation, target, successDist, ...)`. The arguments after `successDist` differ by goal: the `Tunable`/`Spin` ones take turn time and turn angle next, and all of them end with up/down angles. Each goal also checks a fixed angle: `ComboRepeat`, `ComboAttackTunableSpin` and `GuardBreakAttack` need you in front of him, and the others check no angle. Sekiro's own goal scripts, in `aicommon.luabnd.dcx`, show these arguments and angles. They all hand the move to `CommonAttack`, which runs inside the game's exe.

What `CommonAttack` does with them comes from [ERAiAPI](https://eladidu.github.io/readable-ds-lua/), a reconstruction of Elden Ring's AI. A Sekiro animation log of the Sword Saint's forced Act01 (`a3000 (≤2.3 m) → a3001 (≤3.3 m) → a3002`, about 35 takes) confirms the range check and shows when it happens:

- **In range:** the next attack starts at the combo window, TAE JumpTable 23: a3001 1.10 s into a3000, a3002 0.90 s into a3001. That timing was the same in every take.
- **Out of range** (or outside the angle): no combo cancel. The attack plays on to its move-cancel window (JumpTable 86, 1.30 s into a3000, 0.97 s into a3001), the goal fails there, the act ends, and he picks again. In the log, the next pick started 1.34 s into a3000 (a walk, `a405000`) and 1.00 s into a3001 (a3000 again), every time. The rest of the combo never plays.
- **Behind him** (tested by warping behind him with the Mist Raven during a3000): the act ends too, but 2.63 s into a3000, not at the move-cancel window. Nothing in a3000's TAE starts there, so the reason is unknown. He then plays a405400/a405402 instead of the a405000 walk, probably turning to face you.
- `9999` means no range check. Scripts usually write `3.8 - ai:GetMapHitRadius(TARGET_SELF)`, his collision radius subtracted.
- **An attack that connects keeps the combo going, in range or not.** With the player at 5× speed and infinite poise, running away as a3000 hit, a3001 still came at the combo window (1.12 s) in four takes in a row. When a hit staggers you, he plays a9700 (after a3000) or a9999 (after a3001), and the next hit comes sooner, 0.37 to 0.47 s after that. With infinite poise there was no a9700, and the combo kept its usual timing.
- `:SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)` on a subgoal turns a failure into "go on to the next one".

SekiroTool's log writes a row only when the animation changes. When a failed a3000 is picked again it plays a3000 straight away, so the log shows `a3000 → a3001` 2.44 s apart (1.34 + 1.10) instead of two a3000 rows.

The reference's act table writes these checks after the animation: `a3001 (≤3.3 m, in front)`. It shows them only where a later subgoal can still play. The distance has his collision radius already subtracted: `ai:GetMapHitRadius(TARGET_SELF)` reads NpcParam `hitRadius` (対マップあたりの半径), taken from the rows of the enemies that run the script. A distance that reads a named slot the script only sets to plain numbers is one check per value, joined with ` / `. `≤? m` is a distance held in a global nothing sets (the Guardian Ape's `SuccessDist1`): the check gets nil.

The same site documents most `ai:`/`goal:` functions (`AiFunc`, `GoalFunc`) and the `INTERUPT_*` types `Goal.Interrupt` branches on. Sekiro-only functions such as `GetNinsatsuNum` and `GetSpRate` are not on it.

`Goal.Kengeki_Activate` runs first in `Activate` (and `Activate` stops there when it returns true: the Armored Warrior's forgets the `return`, so his normal choice runs too). `ReturnKengekiSpecialEffect` returns the deflect state the boss is in, and its acts are the counters after you perfectly deflect him:

| SpEffect | Meaning |
|---|---|
| 200200 / 200201 | Recoiled right / left (from `a8600` / `a8601`) |
| 200227 / 200228 | Strong special recoil right / left (`a8602` / `a8603`) |

### 🛡️ Blocking and deflecting your attacks

`Goal.Parry` (or `Common_Parry`, in `common_func_NTC.lua`) runs when you attack within his reach and in front of him (90°), at most every 0.1 s (`AI_TIMER_PARRY_INTERVAL`). It answers with one of two guard animations, which look the same: `a3100` blocks, and `a3101` deflects (it adds SpEffect 200220 for its first 0.4 s). Some bosses add their own (`a3102`, `a3103`) for special states. In order:

- One Mind, and the attacks named by 110450, 110500 and 110501: no guard at all.
- Your combo attacks (109990, `COMMON_SP_EFFECT_PC_ATTACK_RUSH`): blocked (`a3100`).
- A thrust (109970): deflected. The common version reads his guard type, a starting SpEffect: 221000 always deflects, 221001 half the time, 221002 never.
- Something he can't block (109980, fire): a backstep (`a5201`/`a5211`) if he has one.
- Otherwise he **deflects if `rand(1..100) ≤ count × weight`**, else he blocks. The weight is the script's own argument, usually 50 (`self.Parry(ai, goal, 50, 0)`). The count, `Get_ConsecutiveGuardCount`, is his blocks in a row: each block (`a8500`/`a8501`, which send 200250) adds 1 (`table_ai_common.lua`), a gap of over 1 s (timer 13) starts it again at 1, and his deflect (200210/200211) sets it to 0. So with weight 50, the second hit of a string has a 50% chance to be deflected and the third is always deflected.

The block animations also send 200215/200216, his weak deflect of you, and the deflects 200210/200211; both start Kengeki, so many bosses counter right after a block too.

### 🧩 Shared helpers and event commands

`python -m bossai common` decompiles the shared scripts into `out/common/` (`ai_define.lua` for the constants, `common_func_NTC.lua` for most helpers). Some that most scripts call:

- `Common_ActivateAct(ai, goal, a, b)`, in the `Activate` ladder: true (and it queues its own action) when you are dead (110060: wait or turn), have just resurrected (110015: a backstep, a sidestep or a wait, once), or are in the moments after it (110031, 110032, 110030: circling). It's why bosses back off when you resurrect.
- `Interupt_PC_Break`: you were posture-broken (110125). `Interupt_Use_Item`: you used an item; the two arguments are a timer and how long it locks the reaction.
- `ai:GetEventRequest()` returns the command a map event sent with `Request Character AI Command` (in `events.txt`), or -1 when there is none. Lady Butterfly's second bar can't end her illusion while command 10 is set.

`Goal.Interrupt` reacts during an action, mostly to SpEffects the TAE adds at a set moment: `5026` to `5039` are generic "logic judgment" signals. Find which animation adds one in `timeline.txt` to know when the branch can fire. `Goal.Damaged` runs when he takes damage.

### 🧪 Running a script

`bossai.sim` runs a battle script against a fake AI and prints what it does, so weights, cooldowns and follow-ups come from the script itself instead of being added up by hand. It loads the shared scripts in `out/common/` first (run `python -m bossai common` once), so helpers like `SpaceCheck` and `ReturnKengekiSpecialEffect` behave as in the game. `lupa` has no wheels for the project's Python yet, so it runs on 3.13 outside the project:

```sh
uv run --no-project --python 3.13 --with lupa --with click python -m bossai.sim weights c5080 --d 1.5,3,8 --ang 50
```

A script is given as a model (`c5080`, its first script), a script id (`540010`) or a path.

- `weights`: every act's weight at each distance, with its share. `--ken 200200` puts a deflect SpEffect on him, so `Activate` goes through `Kengeki_Activate` and prints Kengeki weights (`K3`).
- `act c5080 3,36 --d 2`: what each act queues, and the signals it watches for. With `--ken`, the Kengeki acts.
- `signal c5080 5026`: what `Interrupt` does when an animation sends that SpEffect, by distance band. `--off` for one that goes off (`INTERUPT_InactivateSpecialEffect`).
- `interrupt c5080 ParryTiming,ShootImpact`: the reactions to other interrupts, by distance band.

Every command takes the same state: `--me` SpEffects on him (phase flags, cooldown flags), `--you` on you, `--hp` his HP rate, `--ns`/`--nsmax` the deathblows he has taken and can take, `--sp` his posture left (0: broken), `--ang` your angle (0 in front, 90 his right, 180 behind), `--num 0=1` his numbered slots, `--timers 2=5` running timers, `--region` and `--flags` map regions you stand in and event flags that are on, `--role` and `--fd` for group fights. Random rolls are spread evenly over the runs (`--runs`, 1,000 by default), so the shares are exact to about 0.1%.

Script errors show up as `ERROR` with their message: a few scripts read globals nothing sets (`fata1` in the Guardian Ape's, `targetDist` in Inner Genichiro's): bugs in the script, not in the simulator. `weights` also lists undefined globals and the `ai:` methods the mock doesn't answer (they answer false).

## 🔎 Lookups

`uv run python -m bossai.tools` answers the questions that come up while reading a boss:

- `boss <part of a name>`: the model (`cXXXX`) and NpcParam rows of a boss, from health bar and Smithbox names, with each row's battle script.
- `stats <NpcParam ids>`: HP, posture and its regeneration, poise, damage cuts, resistances, and what his starting SpEffects change. The row's own numbers: `bossai.stats` gives the scaled ones.
- `speffect <ids>`: what a SpEffect does: its fields that differ from the most common value.
- `find cXXXX <ids>`: every param row and animation event that names an id. For "what gives him this SpEffect?" or "what fires this bullet?".
- `motion cXXXX [anims]`: how far he moves (forward/sideways metres) at each hit, at the end, and at the farthest, from the animation's root motion. Animations sampled at 60 fps are halved.
- `bullets <chr number>` (5080 for c5080): his Bullet rows, what each turns into and the SpEffects they apply. `throws <chr number>`: his ThrowParam rows and grab attacks. `player-anims <ids>`: the SpEffects and hits of your animations, such as the one his grab puts you in (ThrowParam's `defAnimId`).
- `squeeze <script> <first> <last>`: those lines of a script shortened (`SIG==5026`, `S3508000` for a SpEffect on him, `IN(R, 135)`, `A37=`), to read a long `Interrupt` at a glance.
- `check` and `shots`: see "Charts on the website" above.

## 🗺️ Reading the map events

The AI script only picks moves. The map's event script (`event/*.emevd.dcx`) changes the boss from outside, and a lot of a fight's mechanics live there: stagger sizes, HP thresholds, AI swaps, immortality between bars, getting stuck on terrain. Read `events.txt` for every boss, not only the scripts.

- **Starting SpEffects** at the top of the file: the `常駐ダメージアニメ変化` ones (5303 to 5306) decide which stagger animations he can play.
- **Event messages.** `IF Character Has Event Message` waits for an animation to send a message; `MSG` lines in `timeline.txt` show which animations send which message, and when. The Blazing Bull's stagger size steps up at 80% and 50% HP this way.
- **Check the starting state before trusting an event.** Gyoubu's map has the same kind of stagger swap, but it waits for a message only the short stagger sends, and he starts on long staggers only: it never fires.
- **Condition groups.** `IF` lines add to a group: negative groups are OR, positive are AND, and group 0 makes the event wait until it holds. `END Unconditionally` with end type 1 restarts the event.
- Each `common_func template` is shared by many enemies (health bars, drops, respawn); it is printed once with every start listed above it. The map's own events, first in the file, are the boss-specific ones.

## 🎯 Reading the attacks

- A perilous attack spawns an invisible "dummy bullet" named `危険な攻撃予兆` ("dangerous attack warning") at its start, which shows the kanji. `_近`/`_遠` are the near and far versions.
- `blockable = no` and `deflectable = yes` is a perilous thrust (Mikiri if the type is `Thrust`). `no` for both is a grab or a sweep, and `grab start` tells the grab apart.
- `on_deflect`: `recoil right/left` means a perfect deflect makes him recoil, which can start Kengeki. `flinch only` means he carries on.
- `hits = allies/objects only` hitboxes don't hurt the player (e.g. a horse trampling his own soldiers and props).
- `missing AtkParam row: never hits` usually marks cut content, together with animations the AI never gives a weight.
- Stagger (`dmgLevel`) 9 to 10 are the big knockdowns.
- Japanese row names are the developers' own names for the moves and are more reliable than the community English ones.
