# 🐉 c5200: Divine Dragon

Chart and per-move notes: [Divine Dragon](../../../docs/Divine%20Dragon.md).

| File | What |
|---|---|
| `520000_battle.lua` | Picks his moves: `Goal.Activate`, `Interrupt` |
| `520000_logic.lua` | Waits until he is in battle, nothing else |
| `attacks.csv`, `timeline.txt`, `speffects.txt`, `events.txt` | Attack data, animation timelines, SpEffect names, map events |

## 🧠 How his AI works

- **One placement.** m25 (Fountainhead Palace, the Divine Realm), entity 2500800, think and NpcParam 52000000: 3600 HP, 600 posture that never regenerates, one deathblow bar (`ninsatuNum` 1), hit radius 0.01 m. He never moves: every act is an attack in place (`GetWellSpace_Odds` 100 does nothing, `ActAfter_AdjustSpace` is empty).
- **Phases** (L29–L35): 5021 → phase 3, else 5020 → phase 2, else phase 1.
  - **Phase 1 is unreachable.** Template 12505888 sets 5020 (permanent) as soon as his fight starts (flags 9318 and 12505881, both set by 12505885 in the same run that turns his AI on), and 12505889 sets it again 5 s later. So A1, A2 and A4, which only phase 1 weights, never come.
  - **Phase 2, the main phase.** L71: A5 (`a3006`, the gale) gets 10000 before the branches, and only the first pick's branch lowers it (to 100, L73). Every other branch adds its own moves to it, so whenever its 40 s cooldown (on `a3006`) is over he picks the gale almost surely. Branches: you charged with his lightning (9495) → A11/A12; ≥ 70 m → A3/A9; by your height above him (`GetDistYSigned`): ≥ 10.5 m → A3/A8, ≥ 7.5 m → A13/A11/A14/A35, ≥ 4.5 m → A13/A12/A14/A35; then ≤ 35 m → A6 at 1000; else A3/A9/A14.
  - **Phase 3.** Template 12505889 waits for his HP ratio to reach 0.3 (the check is written as `==`; in play it fires as he drops to 30%), then ends; 12505887 then forces `a20001` (a 43.7 s animation: wind at 5.40 s, storm, a storm slash at 12.23 s), which sends 5021. His first pick there is A5 and starts timer 1 (30 s); within 30 m A5/A6; when timer 1 is done A47 (and timer 1 restarts); else A40/A41 with A43 (≤ 36 m), A44 (≤ 50 m) or both.
- **Storm (3520012).** `a3020`, `a3034` and `a3038` send it; with it on at a pick, A18 (L37): `a3038` three times, then `a3039`. Only `a3034` (the end of A47) is reachable, so this is phase 3 only. While he has it after the phase-2 event, template 12505891 moves the Old Dragons' Tree Branches (c5310, entities 2500880–2500882) next to him, gives them command 30 and shoots bullets 252000660/252000665 from 2500880 after 3 s; command 20 when the storm ends.
- **A11 and A12** add `a3025`/`a3024` (slam and bite) when he has 5020 (L266, L277), so always in the fight.
- **Height, not distance.** Most of phase 2 is chosen by how high you are above him: on the trees or in the air.
- **Interrupts** (L474–L546, while in combat):
  - you in a Storm Jump, first stage (106110) → `a3039`; second stage (106111) → `a3032`.
  - otherwise: 5027 (`a3012`/`a3029`/`a3037` at 2.63 s) with you 15–35 m away → `a3017`; 5029 (`a3027` at 1.97 s) within 30 m, 40% → `a3018`.
  - you come within 15 m in front of him (observe area 0), or into area 2502301 (observe region 1) → re-plan.
- **Dead or unused:** 5500 (→ `a20003`, L486), 3520013 (→ `a3007`, L499) and 5028 with 5020 (→ `a3021`, L512) never fire: no animation of his sends 5500 or 3520013, and 5028 comes only from `a3002` (A7) and `a3028` (A24), which are never picked. The 106110 branch at L524 sits inside `not 106110` and also needs `DbgGetForceActIdx()`, a debug call. Act07, Act15–17, Act20–24, Act31–34, Act36 (not registered), Act42, Act45, Act46 are never weighted; A15/A23/A32 would play `a3005`/`a3022`/`a3023`, which he doesn't have. `Damaged` returns false. 5035/5036/5025/5039 are sent but never read.

## 🗺️ Map events

From `events.txt` (`m25_00_00_00`; `m25_00_52_00` repeats them):

- **Before him.** 12505801: praying at 2500806 plays cutscene 25000000 and shows a health bar for entity 2500810 (c5300, "Old Dragons of the Tree"). 12505885: when that bar's HP reaches 0 (or flags 12505803–12505827 are all off, or 12505882), cutscene 25000020 plays, then his AI and animations are turned on, his health bar (Divine Dragon) shown, and he is warped to 2502849. That sets 12505881, which starts the templates below.
- **Phases.** 12505888 and 12505889 give him 5020; 12505889 ends at 30% HP, and 12505887 then forces `a20001`. 12505890 then withers two branches (3520062 on 2500883/2500884), gives 2500880–2500882 command 20, and waits for a Lightning Reversal hit on his head (3520081 with 3520085); 12505887 then forces `a20002`, the collapse (you can grapple onto his hands, 3520050/3520051), and the final deathblow follows. Before the 30% mark, a Lightning Reversal hit on his right hand or body (3520080) forces `a20003`, and on his head (3520081) `a20004` (12505927); both are recoils.
- **Lightning.** 12505939 shoots bullet 252000540 at you 5 s plus 5–10 s after the fight starts, again and again. 12505894 strikes you with lightning (253100650/253100620) when you touch a lightning warning (3531070). 12505896 shoots the wide attack (252000640) at 3520014 (`a3039` at 2.23 s) unless you are in a Storm Jump. 12505897 shoots 252000610 and 252000611 0.8 s and 1.55 s into your second-stage Storm Jump.
- **Storm Jump.** 12505929 moves you to his dummy poly 0 or to point 2502843 when you start a first-stage Storm Jump.
- **End.** 12505880: when his HP reaches 0, 9.7 s later the defeat banner, then you are warped to Ashina Outskirts (m11).

<!-- bossai:generated -->

## 🧾 Reference

Generated by `python -m bossai` from the scripts and animations; it is rewritten on every run. Line numbers are the scripts' in this folder. The Meaning column comes from `bossai/glossary.csv`: add a line there to explain a SpEffect or slot for every boss. **Bold** marks something that can't work as written.

An animation marked like `a3001 (≤3.3 m, in front)` is an attack with more to come after it: it only goes on if it hit you or, as it ends, you are within that distance and in front of him. Otherwise the act ends there and he picks again. The distance is what the script writes with his collision radius (NpcParam `hitRadius`) already subtracted, the way it does (`3.8 - ai:GetMapHitRadius(TARGET_SELF)`); `r` stays where his rows disagree on it. See "Combos that stop early" in `bossai/README.md`.

### 📜 `520000_battle.lua`

Plays animation group `a000_`.

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Initialize` | 4–6 |
| `Activate` | 7–203 |
| `Interrupt` | 474–546 |
| `Damaged` | 547–550 |
| `ActAfter_AdjustSpace` | 551–553 |
| `Update` | 554–557 |
| `Terminate` | 558–560 |
| `Activate`: weights start | 38 |
| `Activate`: cooldowns start | 129 |
| `Activate`: act table start | 164 |

#### 🎲 Acts picked in `Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Act01` | 204–210 | a3000 (in front), a3019 | 150 (L53), 100 (L61) | a3000, 30 s, soft (L129); a3040, 30 s, soft (L130) | also cools down after a3040 (`Act40`) |
| 2 | `Act02` | 211–217 | a3000 (in front), a3016 | 150 (L54), 100 (L62) | a3000, 30 s, soft (L131); a3040, 30 s, soft (L132) | also cools down after a3040 (`Act40`) |
| 3 | `Act03` | 218–225 | a3000 (in front), a3029 (in front), a3029 | 100 (L46), 150 (L48), 100 (L55), 100 (L79), 100 (L82), 100 (L97) | a3000, 15 s, soft (L133) |  |
| 4 | `Act04` | 226–231 | a3001 | 400 (L63) | a3001, 30 s, soft (L134) |  |
| 5 | `Act05` | 232–237 | a3006 | 300 (L43), 300 (L45), 100 (L67), 10000 (L71), 100 (L73), 100 (L103), 100 (L107) | a3006, 40 s, soft (L135) | alone in its roll at L43, L73, L103, so its soft cooldown can't hold it back there |
| 6 | `Act06` | 238–244 | a3007 (in front), a3008 | 100 (L64), 100 (L68), 1000 (L95), 100 (L108) | a3007, 30 s, soft (L136) |  |
| 7 | `Act07` | 245–250 | a3002 |  | a3002, 15 s, soft (L137) | never weighted, never called |
| 8 | `Act08` | 251–257 | a3035 | 100 (L56), 100 (L65), 200 (L83) | a3035, 30 s, soft (L138) |  |
| 9 | `Act09` | 258–264 | a3036 (in front), a3037 | 200 (L49), 100 (L57), 100 (L80), 100 (L98) | a3036, 30 s, soft (L139) |  |
| 11 | `Act11` | 265–275 | a3014 (in front), a3025, a3014 | 150 (L50), 100 (L76), 100 (L86) | a3014, 30 s, soft (L144) |  |
| 12 | `Act12` | 276–286 | a3013 (in front), a3024, a3013 | 100 (L58), 100 (L77), 100 (L91) |  |  |
| 13 | `Act13` | 287–293 | a3011 (in front), a3012 | 100 (L85), 100 (L90) |  |  |
| 14 | `Act14` | 294–299 | a3003 | 100 (L51), 100 (L59), 50 (L87), 50 (L92), 100 (L99) | a3003, 15 s, soft (L146) |  |
| 15 | `Act15` | 300–305 | a3005 |  | a3005, 30 s, soft (L147) | never weighted, never called |
| 16 | `Act16` | 306–311 | a3020 |  | a3020, 30 s, soft (L148) | never weighted, never called |
| 17 | `Act17` | 312–318 | a3014 (in front), a3025 |  |  | never weighted, never called |
| 18 | `Act18` | 319–327 | a3038, a3039 | 100 (L38) |  |  |
| 20 | `Act20` | 328–333 | a3020 |  | a3020, 30 s, soft (L140) | never weighted, never called |
| 21 | `Act21` | 334–340 | a3012 (in front), a3027 |  |  | never weighted, never called |
| 22 | `Act22` | 341–347 | a3012 (in front), a3017 |  |  | never weighted, never called |
| 23 | `Act23` | 348–354 | a20001 (in front), a3043 |  |  | never weighted, never called |
| 24 | `Act24` | 355–362 | a3015 (in front), a3028 |  |  | never weighted, never called |
| 26 | `Act26` | 363–368 |  | 100 (L40), 100 (L127) |  |  |
| 30 | | | |  | | a cooldown for a number no act has |
| 31 | `Act31` | 369–376 | a3022 (in front), a3013 (in front), a3014 |  | a3011, 30 s, soft (L141); a3013, 30 s, soft (L149); a3014, 30 s, soft (L150) | never weighted, never called; also cools down after a3011 (`Act13`, `Act34`, `Act35`) |
| 32 | `Act32` | 377–384 | a3023 (in front), a3014 (in front), a3013 |  | a3013, 30 s, soft (L143); a3013, 30 s, soft (L151); a3014, 30 s, soft (L152) | never weighted, never called |
| 33 | `Act33` | 385–392 | a3015 (in front), a3002 |  | a3015, 15 s, soft (L145); a3013, 15 s, soft (L153); a3014, 15 s, soft (L154) | never weighted, never called; also cools down after a3013 (`Act12`, `Act31`, `Act32`); also cools down after a3014 (`Act11`, `Act17`, `Act31`, `Act32`) |
| 34 | `Act34` | 393–400 | a3011 (in front), a3018 |  | a3011, 30 s, soft (L155) | never weighted, never called |
| 35 | `Act35` | 410–418 | a3011 (in front), a3012 (in front), a3027 | 50 (L88), 50 (L93) | a3011, 30 s, soft (L156) |  |
| 40 | `Act40` | 419–427 | a3040 (in front), a3049 (in front), a3049 | 100 (L113), 100 (L117), 100 (L121) | a3040, 10 s, soft (L157) |  |
| 41 | `Act41` | 428–434 | a3041 (in front), a3042 | 100 (L114), 100 (L118), 100 (L122) | a3041, 10 s, soft (L158) |  |
| 42 | `Act42` | 435–440 | a3043 |  | a3043, 10 s, soft (L159) | never weighted, never called |
| 43 | `Act43` | 441–446 | a3044 | 100 (L115), 100 (L123) | a3044, 10 s, soft (L160) |  |
| 44 | `Act44` | 447–452 | a3045 | 100 (L119), 100 (L124) | a3045, 10 s, soft (L161) |  |
| 45 | `Act45` | 453–459 | a3041 (in front), a3045 |  | a3044, 10 s, soft (L162) | never weighted, never called; also cools down after a3044 (`Act43`) |
| 46 | `Act46` | 460–465 | a3043 |  | a3045, 10 s, soft (L163) | never weighted, never called; also cools down after a3045 (`Act44`, `Act45`) |
| 47 | `Act47` | 466–473 | a3046 (in front), a3047 (in front), a3034 | 100 (L110) |  |  |

#### 📡 Signals from animations

† this script never plays the animation (a common function or another script might).

| SpEffect | Sent by (animation @ s) | Read at | Meaning |
|---|---|---|---|
| 5021 | a20001 @0.00 | has L30 |  |
| 5027 | a3012 @2.63, a3029 @2.63, a3037 @2.63 | interrupt L506 |  |
| 5028 | a3002 @6.63, a3028 @5.70 | interrupt L512 |  |
| 5029 | a3027 @1.97 | interrupt L518 |  |
| 5035 | a3012 @1.97, a3029 @1.97, a3037 @1.97, a3042 @2.03, a3045 @1.70 | observed only |  |
| 5036 | a3000 @1.13, a3027 @1.13, a3040 @2.03, a3041 @2.10, a3043 @2.93, a3044 @1.60 | observed only |  |
| 3520012 | a3020 @2.17, a3034 @1.90, a3038 @0.00 | has L37 |  |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 5020 | him | General Purpose for Logic |  | has Activate L32, has Act11 L266, has Act12 L277, has Interrupt L513 |
| 5021 | him | General Purpose for Logic |  | has Activate L30 |
| 5027 | him | General Purpose for Logic |  | interrupt Interrupt L506 |
| 5028 | him | General Purpose for Logic |  | interrupt Interrupt L512 |
| 5029 | him | General Purpose for Logic |  | interrupt Interrupt L518 |
| 5035 | him | General Purpose for Logic |  | observed only |
| 5036 | him | General Purpose for Logic |  | observed only |
| 5500 | him | * Old specification [NTC] Critical expression VFX_ general purpose |  | interrupt Interrupt L486 |
| 9495 | you | Electric shock_charged enchantment [strong thunder_mermaid dragon] |  | has Activate L75 |
| 106110 | you | In the first stage of Storm Jump |  | has Interrupt L505, interrupt Interrupt L491, interrupt Interrupt L524 |
| 106111 | you | In the second stage of Storm Jump |  | interrupt Interrupt L495 |
| 110010 | you | Resurrection Technique_Pretending Dead Effect | You are dead and can resurrect | has Activate L39 |
| 110060 | you | Death judgment | You are dead | has Activate L39 |
| 200004 | him | AI State_Discovery / Combat | AI state: in combat | has Interrupt L482 |
| 3520010 | him | [NTC] Mermaid Dragon_Continuous attack interruption |  | observed only |
| 3520012 | him | [NTC] Mermaid Dragon_Storm Enchantment |  | has Activate L37 |
| 3520013 | him | [NTC] Mermaid Dragon_PC Blow-off interrupt timing |  | interrupt Interrupt L499 |

### 📜 `520000_logic.lua`

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Main` | 3–10 |
| `Interrupt` | 11–14 |

### 🔢 Slots: `520000_battle.lua`, `520000_logic.lua`

One table for these scripts: one enemy runs them all, and they share its AI's slots.

#### 🔢 Number slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 0 | 1 in 520000_battle Act05 L233 | 520000_battle Activate L42 |  |
| 1 | 1 in 520000_battle Activate L74 | 520000_battle Activate L72 |  |
| 2 | 1 in 520000_battle Activate L104 | 520000_battle Activate L102 |  |

#### ⏱️ Timers

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 1 | 30 s in 520000_battle Activate L105, 30 s in 520000_battle Activate L111 | 520000_battle Activate L109 |  |

#### 🏷️ Named slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| `targetDist` | ai:GetDist(TARGET_ENE_0) in 520000_battle Activate L15 | never read |  |
| `targetDistY` | ai:GetDistYSigned(TARGET_ENE_0) in 520000_battle Activate L16 | never read |  |

<!-- /bossai:generated -->
