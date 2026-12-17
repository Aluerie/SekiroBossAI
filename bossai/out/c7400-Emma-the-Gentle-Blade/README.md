# 🗡️ c7400: Emma, the Gentle Blade

Chart and per-move notes: [Emma, the Gentle Blade](../../../docs/Emma%2C%20the%20Gentle%20Blade.md).

| File | What |
|---|---|
| `740000_battle.lua` | Picks her moves as a boss: `Goal.Activate`, `Kengeki_Activate`, `Interrupt`, `Parry`, `Damaged`, `ShootReaction` |
| `740000_logic.lua` | Target and state handling |
| `011000_battle.lua`, `011001_logic.lua` | The "do nothing" scripts of her NPC placements |
| `attacks.csv`, `timeline.txt`, `speffects.txt`, `events.txt` | Attack data, animation timelines, SpEffect names, map events |

## 🧠 How her AI works

- **The boss.** m11_01 (Ashina Castle, the Shura ending), entity 1110900, NpcParam 74000010 on think row 74000000 (script 740000): one bar, 1595 HP, 750 posture, 60/s regeneration (×0.5, ×0.17, ×0.083 below 80/60/40% HP: the "posture elite" rows 300605–300607). The other placements (m11_00 1100722, m11_01 1110700/1110712/1110714/1110716/1110718) are NPC Emma on think rows 7400008x/74001080, which run 11000 (`NanimoShinai`, "does nothing"): a 5 s wait, over and over.
- **No phases.** One roll by distance; the only state is "hurt" (L22–L27): you or she below 60% HP or posture (`GetHpRate`/`GetSpRate` < 0.6), which brings in A42 (the iai) from 5 m and beyond.
- **The iai stance.** `a3004`, `a3020`, `a3024`, `a3060` and `a3080` (sheathe → two-hit iai) send 5026 for their first 1.67 s (2.17 s in `a3024`) and 5029 from 0.77 s (0.47 s in `a3060`) to 2.10 s. 5026 makes `Parry` answer every attack with `a3101` (200230, a special deflect). 5029 (L690): within 6.5 m she watches a 7 m circle (observe area 1) and does the quick draw (`a3018` → `a3019`) if you leave it while 5029 lasts (L719); from 6.5 m she does it at once.
- **Jumps.** 110120 (you start a jump) within 6 m gives A7 (`a3008`, anti-air) weight 1000 at a pick (L53). During an action, 110111 (you jump in front of her) opens observe area 0 (120°, 4 m); you inside it → `a3008` (L730).
- **You down.** 109031 or 110125 (knocked down, collapsing) and timer 2 done: A42 alone, and timer 2 is set to 10 s (L56). During an action they make her re-plan (L712).
- **Parry** (L739), at most every 0.1 s, in front (90°) within her parry reach, never against One Mind (110450) or sneak stabs (110500/110501). In order: a rushing attack → `a3100` (block); a thrust (109970) → nothing if she is guarding without a Kengeki, `a3101` in the stance, else by her parry rank, which is A (221000) → `a3102` (deflect: 200220) every time; in the stance → `a3101`; an unblockable attack (109980) → backstep `a5201`; else the shared rule with weight 50 (`a3102` deflect, `a3100` block). The backstep chance just outside reach is 0 (argument 0).
- **Kengeki** (L857). Slot 0 counts exchanges: +1 on each of your deflects (200200/200205, 200201/200206) and her deflects (200210/200211; +2 within 4 m, because L903/L917 add 1 again). At 5 she always answers with K3 (`a3061`, four slashes) and the count goes back to 0; nothing else resets it. From 4 m she doesn't counter (`NoAction`, or an empty roll after her deflects). Her blocks (200215/200216) don't count. K9 (backstep) adds `a3040` when her posture is below half, you are over 4 m away and timer 1 (30 s) is done; else it sets slot 5, which gives A23 (strafe) 10000 at the next pick when you are over 3 m away and there's room (L95); A23 sets slot 5 back to 0.
- **Damaged** (L821): 70% a sidestep, right (`a5203`) with 2 m of room, else left (`a5202`).
- **ShootReaction** (L840): a projectile from within 20° in front → `a3100` (after 0.3 s beyond 30 m).
- **Item use** (L675, timer 4, 10 s, you in front): `a3027` within 8 m, `a3013` within 11 m, else re-plan.
- **Throw.** K21's `a3025` grabs at 1.80 s (perilous); `a4100` (not in her scripts, so presumably what plays when it catches you) sends 5028 at 2.57 s → `a3026` (iai, L657).
- **a8704** (a reaction) sends 5025 at 1.07 s → `a3020` (sheathe → iai, L701).
- **Hard cooldown.** A8 (jumping thrust) uses `SetCoolTime(…, 0)`: weight 0 for 30 s after `a3013`.
- **Dead or unused:** 5027 (L705, → `a3010`) is sent by none of her `a000_` animations. Act02, 03, 05, 06, 09, 11–14, 17–20, 22, 24, 25, 26, 30, 31, 40, 41 are never weighted (A22, A24, A25 only get their space checks). K1, K8, K10, K11, K13, K14, K20, K22, K23, K30–K33 are never picked. 3740000 is observed but never read.

## 🗺️ Map events

From `events.txt`:

- **Start** (`m11_01_00_00` 11115910). After the cutscene 11010060 (flag 71110020), her animations, AI and model are turned on with a re-plan; her health bar (907400) appears 2 s later.
- **End** (11115900). When her bars run out or she dies: 2.5 s later the boss defeat, flags 9315/6815.
- **Isshin next** (11115930). After her defeat (flag 11115900), stepping into area 1112811 or onto hits 1114801–1114804 plays cutscene 11010080 and starts Isshin Ashina (entity 1110920, see `c5430-Isshin-Ashina`).
- **Reflection of Strength** (`m11_01_74_00` 11115910/11115900): she starts at once with her health bar after a 3 s fade; when her bars run out, flag 9715 and a banner.

<!-- bossai:generated -->

## 🧾 Reference

Generated by `python -m bossai` from the scripts and animations; it is rewritten on every run. Line numbers are the scripts' in this folder. The Meaning column comes from `bossai/glossary.csv`: add a line there to explain a SpEffect or slot for every boss. **Bold** marks something that can't work as written.

An animation marked like `a3001 (≤3.3 m, in front)` is an attack with more to come after it: it only goes on if it hit you or, as it ends, you are within that distance and in front of him. Otherwise the act ends there and he picks again. The distance is what the script writes with his collision radius (NpcParam `hitRadius`) already subtracted, the way it does (`3.8 - ai:GetMapHitRadius(TARGET_SELF)`); `r` stays where his rows disagree on it. See "Combos that stop early" in `bossai/README.md`.

### 📜 `740000_battle.lua`

Plays animation group `a000_`.

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Initialize` | 4–6 |
| `Activate` | 7–161 |
| `Interrupt` | 648–738 |
| `Parry` | 739–820 |
| `Damaged` | 821–839 |
| `ShootReaction` | 840–856 |
| `Kengeki_Activate` | 857–978 |
| `NoAction` | 1129–1132 |
| `ActAfter_AdjustSpace` | 1133–1135 |
| `Update` | 1136–1139 |
| `Terminate` | 1140–1142 |
| `Activate`: weights start | 43 |
| `Activate`: cooldowns start | 103 |
| `Activate`: act table start | 122 |
| `Kengeki_Activate`: weights start | 871 |
| `Kengeki_Activate`: cooldowns start | 940 |
| `Kengeki_Activate`: act table start | 949 |

#### 🎲 Acts picked in `Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Act01` | 162–181 | a3000 (≤10 m, in front), a3001 (≤10 m, in front), a3002 | 200 (L70), 150 (L77), 150 (L83) | a3000, 15 s, soft (L103) |  |
| 2 | `Act02` | 182–204 | a3003 (in front), a3005, a3006 |  | a3003, 6 s, soft (L104) | never weighted, never called |
| 3 | `Act03` | 205–222 | a3016 (≤7 m, in front), a3004 |  | a3016, 7 s, soft (L105) | never weighted, never called |
| 4 | `Act04` | 223–240 | a3016 (≤5 m, in front), a3006 | 100 (L71), 100 (L78), 100 (L84) | a3006, 15 s, soft (L106) |  |
| 5 | `Act05` | 241–258 | a3015 (≤5 m, in front), a3016 |  | a3015, 7 s, soft (L107) | never weighted, never called |
| 6 | `Act06` | 259–276 | a3015 (≤5 m, in front), a3017 |  | a3015, 7 s, soft (L108) | never weighted, never called |
| 7 | `Act07` | 277–282 | a3008 | 1000 (L54) |  |  |
| 8 | `Act08` | 283–296 | a3013 | 100 (L64) | a3013, 30 s, hard (L109) | set to 0 at L72 |
| 9 | `Act09` | 297–310 | a3010 |  |  | never weighted, never called |
| 10 | `Act10` | 311–317 | a3011 (≤10 m, in front), a3005 | 100 (L79), 100 (L85) | a3005, 15 s, soft (L110) | set to 0 at L73 |
| 11 | `Act11` | 318–326 | a3011 (≤10 m, in front), a3010 (in front), a3023 (in front), a3004 |  | a3011, 10 s, soft (L111) | never weighted, never called |
| 12 | `Act12` | 327–333 | a3010 (≤5 m, in front), a3005 |  | a3010, 7 s, soft (L112) | never weighted, never called |
| 13 | `Act13` | 334–340 | a3010 (≤10 m, in front), a3011 |  | a3015, 7 s, soft (L113) | never weighted, never called; also cools down after a3015 (`Act05`, `Act06`) |
| 14 | `Act14` | 341–350 | a3012 (≤10 m, in front), a3005 |  | a3012, 7 s, soft (L114) | never weighted, never called |
| 15 | `Act15` | 351–357 | a5201 (in front), a3027 | 150 (L80), 150 (L86) | a3027, 5 s, soft (L115) | set to 0 at L74 |
| 16 | `Act16` | 358–371 | a3027 | 100 (L65), 100 (L75), 100 (L81), 100 (L87) | a3027, 5 s, soft (L116) |  |
| 17 | `Act17` | 372–378 | a5202 (≤7 m), a3025 |  | a3025, 5 s, soft (L117) | never weighted, never called |
| 18 | `Act18` | 379–386 | a3000 (≤10 m, in front), a3003 (in front), a3004 |  | a3000, 10 s, soft (L118) | never weighted, never called |
| 19 | `Act19` | 387–394 | a3010 (≤10 m, in front), a5201 (in front), a3024 |  | a3010, 10 s, soft (L119) | never weighted, never called |
| 20 | `Act20` | 395–400 | a3002 |  |  | never weighted, never called |
| 21 | `Act21` | 401–408 |  | 1 (L43), 100 (L46), 100 (L52) |  |  |
| 22 | `Act22` | 409–431 | a5202, a5203 |  |  | never weighted, never called; set to 0 at L90 |
| 23 | `Act23` | 432–459 |  | 10000 (L95) |  | set to 0 at L93 |
| 24 | `Act24` | 460–476 | a5201, a5211 |  |  | never weighted, never called; set to 0 at L98 |
| 25 | `Act25` | 477–486 |  |  |  | never weighted, never called; set to 0 at L101 |
| 26 | `Act26` | 487–492 |  |  |  | never weighted, never called |
| 27 | `Act27` | 493–524 |  | 100 (L50) |  |  |
| 28 | `Act28` | 525–542 |  | 100 (L44) |  |  |
| 29 | `Act29` | 543–549 |  | 100 (L59) |  |  |
| 30 | `Act30` | 550–576 |  |  |  | never weighted, never called |
| 31 | `Act31` | 577–603 | a5201 |  |  | never weighted, never called |
| 35 | `Act35` |  |  |  |  | `Act35` is not defined, never weighted |
| 36 | `Act36` |  |  |  |  | `Act36` is not defined, never weighted |
| 40 | `Act40` | 604–622 | a5202 (≤10 m, in front), a3027 |  |  | never weighted, never called |
| 41 | `Act41` | 623–641 | a5203 (≤10 m, in front), a3027 |  |  | never weighted, never called |
| 42 | `Act42` | 642–647 | a3004 | 100 (L57), 500 (L61), 150 (L67) | a3004, 15 s, soft (L120); a3019, 15 s, soft (L121) | also cools down after a3019 (`Interrupt`) |

#### 🎲 Acts picked in `Kengeki_Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Kengeki01` | 979–984 | a3062 (in front), a3002 |  |  | never weighted, never called |
| 2 | `Kengeki02` | 985–991 | a3067 (in front), a3001 (in front), a3002 | 150 (L918) | a3067, 8 s, soft (L940) |  |
| 3 | `Kengeki03` | 992–996 | a3061 | 100 (L871), 100 (L885), 100 (L899), 100 (L913) |  |  |
| 4 | `Kengeki04` | 997–1001 | a3066 | 100 (L890), 100 (L919) | a3066, 15 s, soft (L941) |  |
| 5 | `Kengeki05` | 1002–1006 | a3001 | 100 (L936) |  |  |
| 6 | `Kengeki06` | 1007–1011 | a3002 | 100 (L928) |  |  |
| 7 | `Kengeki07` | 1012–1018 | a3070 (in front), a3023 (in front), a3020 | 150 (L904), 100 (L937) | a3070, 8 s, soft (L942) |  |
| 8 | `Kengeki08` | 1019–1023 | a3075 |  |  | never weighted, never called |
| 9 | `Kengeki09` | 1024–1034 | a5201 (in front), a3040 | 100 (L878), 100 (L894), 150 (L907), 150 (L922) | a5201, 15 s, soft (L943) |  |
| 10 | `Kengeki10` | 1035–1039 | a3068 |  |  | never weighted, never called |
| 11 | `Kengeki11` | 1040–1044 | a3060 |  |  | never weighted, never called |
| 12 | `Kengeki12` | 1045–1050 | a5201 (in front), a3027 | 200 (L876), 200 (L891), 200 (L905), 200 (L920), 100 (L929) | a3027, 15 s, soft (L944) |  |
| 13 | `Kengeki13` | 1051–1055 | a3013 |  |  | never weighted, never called |
| 14 | `Kengeki14` | 1056–1060 | a3080 |  |  | never weighted, never called |
| 20 | `Kengeki20` | 1061–1066 | a5202 (in front), a3010 |  |  | never weighted, never called |
| 21 | `Kengeki21` | 1067–1071 | a3025 | 100 (L879), 150 (L892), 150 (L908) | a3025, 20 s, soft (L945) |  |
| 22 | `Kengeki22` | 1072–1077 | a5202 (in front), a3012 |  |  | never weighted, never called |
| 23 | `Kengeki23` | 1078–1083 | a5202 (in front), a3027 |  |  | never weighted, never called |
| 30 | `Kengeki30` | 1084–1089 | a5203 (in front), a3010 |  |  | never weighted, never called |
| 31 | `Kengeki31` | 1090–1095 | a5203 (in front), a3011 |  |  | never weighted, never called |
| 32 | `Kengeki32` | 1096–1101 | a5203 (in front), a3012 |  |  | never weighted, never called |
| 33 | `Kengeki33` | 1102–1108 | a5203 (in front), a3027 |  |  | never weighted, never called |
| 40 | `Kengeki40` | 1109–1115 | a3021 (in front), a3005 | 100 (L877), 150 (L906) | a3005, 15 s, soft (L946) |  |
| 41 | `Kengeki41` | 1116–1122 | a3022 (in front), a3003 (in front), a3024 | 100 (L893) | a3024, 15 s, soft (L947) |  |
| 42 | `Kengeki42` | 1123–1128 | a3003 (in front), a3024 | 200 (L880), 200 (L921), 200 (L930) | a3003, 15 s, soft (L948) |  |
| 50 | `NoAction` | 1129–1132 |  | 100 (L874), 100 (L888), 100 (L926), 100 (L934) |  |  |

#### 📡 Signals from animations

† this script never plays the animation (a common function or another script might).

| SpEffect | Sent by (animation @ s) | Read at | Meaning |
|---|---|---|---|
| 5025 | a8704 @1.07 | interrupt L701 |  |
| 5026 | a3004 @0.00, a3020 @0.00, a3024 @0.00, a3060 @0.00, a3080 @0.00, a8604 @0.00 | has L774, has L791 |  |
| 5027 | **no a000_ animation** | interrupt L705 |  |
| 5028 | a4100 @2.57 | interrupt L657 |  |
| 5029 | a3004 @0.77, a3020 @0.77, a3024 @0.77, a3060 @0.47 | has L719, interrupt L690 |  |
| 200200 | a8600 @0.00 | kengeki L868 | Kengeki: you deflected him, strong, he recoils to his right |
| 200201 | a8601 @0.00 | kengeki L882 | Kengeki: you deflected him, strong, he recoils to his left |
| 200210 | a8401 @0.00 | kengeki L896 | Kengeki: he deflected you, strong, right |
| 200211 | a8400 @0.00 | kengeki L910 | Kengeki: he deflected you, strong, left |
| 200215 | a8501 @0.00 | kengeki L924 | Kengeki: he blocked you (a weak deflect), right |
| 200216 | a8500 @0.00 | kengeki L932 | Kengeki: he blocked you (a weak deflect), left |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 5025 | him | General Purpose for Logic |  | interrupt Interrupt L701 |
| 5026 | him | General Purpose for Logic |  | has Parry L774, has Parry L791 |
| 5027 | him | General Purpose for Logic |  | interrupt Interrupt L705 |
| 5028 | him | General Purpose for Logic |  | interrupt Interrupt L657 |
| 5029 | him | General Purpose for Logic |  | has Interrupt L719, interrupt Interrupt L690 |
| 109031 | you | Player Down / Revenge Reception | You are knocked down | has Activate L17, interrupt Interrupt L712 |
| 109970 | you | Enemy AI reference_Push | Your attack is a thrust | has Parry L745 |
| 109980 | you | Enemy AI reference_Guard / Jasuga non-attack | Your attack can't be blocked | has Parry L795 |
| 110010 | you | Resurrection Technique_Pretending Dead Effect | You are dead and can resurrect | has Activate L41 |
| 110060 | you | Death judgment | You are dead | has Activate L41 |
| 110111 | you | PC jump start_positioning_before | You jumped, in front of him | interrupt Interrupt L709 |
| 110120 | you | PC jump start_vertical | You started a jump | has Activate L53 |
| 110125 | you | Judgment during PC collapse | You are collapsing | has Activate L17, interrupt Interrupt L712 |
| 110450 | you | Enemy AI reference_Invisible Iai continuous attack 1 | You are using One Mind | has Parry L756 |
| 110500 | you | Enemy AI reference _ Accumulation sneak stab |  | has Parry L756 |
| 110501 | you | Enemy AI reference_Sneak stab |  | has Parry L756 |
| 200004 | him | AI State_Discovery / Combat | AI state: in combat | has Interrupt L654 |
| 200200 | him | AI interrupt judgment_played to the right_strong | Kengeki: you deflected him, strong, he recoils to his right | kengeki Kengeki_Activate L868 |
| 200201 | him | AI interrupt judgment_played to the left_strong | Kengeki: you deflected him, strong, he recoils to his left | kengeki Kengeki_Activate L882 |
| 200205 | him | AI interrupt judgment_played to the right_weak | Kengeki: you deflected him, weak, right | kengeki Kengeki_Activate L868 |
| 200206 | him | AI interrupt judgment_played to the left_weak | Kengeki: you deflected him, weak, left | kengeki Kengeki_Activate L882 |
| 200210 | him | AI interrupt judgment_played to the right_strong | Kengeki: he deflected you, strong, right | kengeki Kengeki_Activate L896 |
| 200211 | him | AI interrupt judgment_played to the left_strong | Kengeki: he deflected you, strong, left | kengeki Kengeki_Activate L910 |
| 200215 | him | AI interrupt judgment_played to the right_weak | Kengeki: he blocked you (a weak deflect), right | kengeki Kengeki_Activate L924 |
| 200216 | him | AI interrupt judgment_played to the left_weak | Kengeki: he blocked you (a weak deflect), left | kengeki Kengeki_Activate L932 |
| 221000 | him | Parry interrupt rank A |  | has Parry L748 |
| 221001 | him | Parry interrupt rank B |  | has Parry L750 |
| 3740000 | him | [NTC] Isei's daughter_for pushing and playing judgment |  | observed only |

### 📜 `740000_logic.lua`

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Main` | 3–13 |
| `Interrupt` | 14–34 |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 110015 | you | Resurrection Technique_HP Half Recovery | You just resurrected | interrupt Interrupt L25 |
| 110060 | you | Death judgment | You are dead | interrupt Interrupt L20 |
| 220010 | him | Enemy reaction playback _ blinding (blood smoke) | He is blinded (smoke) | interrupt Interrupt L17 |

### 🔢 Slots: `740000_battle.lua`, `740000_logic.lua`

One table for these scripts: one enemy runs them all, and they share its AI's slots.

#### 🔢 Number slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 0 | ai:GetNumber(0) + 1 in 740000_battle Kengeki_Activate L869, 0 in 740000_battle Kengeki_Activate L872, ai:GetNumber(0) + 1 in 740000_battle Kengeki_Activate L883, 0 in 740000_battle Kengeki_Activate L886, ai:GetNumber(0) + 1 in 740000_battle Kengeki_Activate L897, 0 in 740000_battle Kengeki_Activate L900, ai:GetNumber(0) + 1 in 740000_battle Kengeki_Activate L903, ai:GetNumber(0) + 1 in 740000_battle Kengeki_Activate L911, +2 more | 740000_battle Kengeki_Activate L869, 740000_battle Kengeki_Activate L870, 740000_battle Kengeki_Activate L883, 740000_battle Kengeki_Activate L884, 740000_battle Kengeki_Activate L897, 740000_battle Kengeki_Activate L898, 740000_battle Kengeki_Activate L903, 740000_battle Kengeki_Activate L911, +2 more |  |
| 5 | 0 in 740000_battle Act23 L433, 1 in 740000_battle Kengeki09 L1031 | 740000_battle Activate L94 |  |
| 10 | right in 740000_battle Act23 L454, right in 740000_battle Act27 L509, right in 740000_battle Act27 L519, right in 740000_battle Act30 L571 | never read |  |

#### ⏱️ Timers

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 1 | 30 s in 740000_battle Kengeki09 L1028 | 740000_battle Kengeki09 L1027 |  |
| 2 | 10 s in 740000_battle Activate L56 | 740000_battle Activate L55 |  |
| 14 (`AI_TIMER_PARRY_INTERVAL`) | 0.1 s in 740000_battle Parry L759 | 740000_battle Parry L753 | Shared by every enemy: at least 0.1 s between two deflect decisions (his Parry gives up while it runs) |

#### 🏷️ Named slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| `TargetDeadFlag` | 0 in 740000_logic Interrupt L26 | never read |  |
| `targetDeadFlag` | 1 in 740000_logic Interrupt L21, 1 in shared table_ai_common InterruptTableLogic_Common L164 | never read |  |

<!-- /bossai:generated -->
