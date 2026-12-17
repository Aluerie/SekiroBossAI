# 🦋 c5090: Lady Butterfly

Chart and per-move notes: [Lady Butterfly](../../../docs/Lady%20Butterfly.md).

| File | What |
|---|---|
| `509000_battle.lua` | Picks her moves: `Goal.Activate`, `Kengeki_Activate`, `Interrupt`, `Parry`, `Damaged`, `ShootReaction` |
| `509000_logic.lua` | Target and state handling |
| `attacks.csv`, `timeline.txt`, `speffects.txt`, `events.txt` | Attack data, animation timelines, SpEffect names, map events |

## 🧠 How her AI works

- **Two enemies, one script.** Bar 1 is NpcParam 50900000 (SpEffect 200030, animation group `a000_`), bar 2 is 50900001 (200031: group `a100_`; 200051: second-bar branches). `a100_` holds only her entrance (`a100_21000`, `a100_3290`), deathblows and death; every attack falls back to `a000_`. 200030 also zeroes A1 (L228), so the needle rush is second-bar only.
- **Wires.** 5031 (`a3024`, `a3025`–`a3027`, `a3030`, `a3034`/`a3035`, `a3210`, `a3220`) means she is on the wires: L231 zeroes her ground moves and L246 keeps A30 for that state. 5030 marks her in the air: `Interrupt` doesn't call `Parry` then, `Damaged` makes her leap off (`a3220` within 3 m, else `a3250`), and `ShootReaction` blocks shuriken with `a3102`. 5900 alone (mid-air attack frames) gets no shuriken reaction, so the shuriken knocks her down.
- **5027** (late in `a3010`, `a3015`, `a3022`) picks the move that follows a wire leap (L1064): `a3240` if you are knocked down (109031) or collapsing (110125) within 10 m, else `a3200`, `a3230` or `a3220` by distance. 5033 (`a8502`/`a8503`) does the same without the throw, in `Interrupt` (L1049) and in `Activate` (L60).
- **Slot 1, attack points:** each act adds 3 to 10 when it starts; at 20, L100 picks A23 (a strafe), resets it and starts timer 4 (3 s). **Slot 3, combo count:** +1 from A1, A3, A4, A9 (the `a3014` branch), A10, A34; 0 from A2, A9 (`a3015`), A15, A37. At 3, L168 replaces her roll with A2, A5, A15, A37 (A20 beyond 10 m). **Slot 6** is 10 while you dash (109900), else 1: A9 and A19 get `100 * slot 6`.
- **Timer 10** (10 s after A43 succeeds, or after the observe-area dives) adds A3, A4, A18 (and A37 within 6 m) at weight 100 before the ladder (L80); the ladder below then adds its own weights, it isn't a branch.
- **Illusion (bar 2).** `a3018` adds 200060 (illusion on), 5020 and 3509060 (mist); `a3019`/`a3020` add 200061 (off) and 3509070 (the butterfly change). 200060, 200061 and 5020 never expire (`effectEndurance` -1). So L112 (needs no 5020) only casts her first illusion; later ones go through L118: HP ≤ 60% or `GetSpRate` ≤ 0.8, timer 0 done, illusion off. Timer 0 is set to 20 s when 200060 starts (`Interrupt` L1020), 40 s when 200061 starts (L1028), and 60 s when A8 or A14 succeeds; timer 6 (10 s) starts with A7/A11. L104 ends the illusion once timer 0 and timer 6 are done and `GetEventRequest() == -1`.
- **Nightjar Slash** (110623, 寄鷹斬り) within 3 m adds A6 (400) and A45 (600), L217.
- **Kengeki** answers only 200227/200228 (her strong special recoil, `a8602`/`a8603`) and 200210/200211 (she deflected you). The 200200/200201 branches set no weight, so a normal recoil gets nothing; the 200215/200216 ones are empty too (`and false`). Slot 2 counts special recoils (+1 each, +3 from K2/K3); at 5, K4 (right) or K5 (left), and it resets.
- **Parry** (L1123) is her own copy of the shared one without the guard-type check, weight 50. 5029 (`a3007`'s wind-up, and the first 1.5 s / 1.17 s of `a8602`/`a8603`) answers with `a3103`.
- **Boosts, not cooldowns:** A1, A10 and A18 also call `SetCoolTime` on `a3222` with weights 400, 300 and 500, which *raise* the weight for 5 s / 3 s after it. No act plays `a3222`; it imports `a3212`'s events, likely the landing of a leap (`a3220` → `a3222`), so the boost probably follows her leap back. Untested.
- **Oddities:** A20 checks `TAEGET_SELF` (a typo for `TARGET_SELF`, L644); what the game does with that nil target isn't known. `Act35`/`Act36` (commanding the phantoms with `a3028`/`a3029`, which send 3509020/3509030) are never weighted; the event flags 19952081/19952082 that `Interrupt` keeps for them are dead state.

## 🗺️ Map events

From `events.txt` (`m10_00_00_00`; `m10_00_50_90` repeats them):

- **11005812, the swap.** When entity 1000800 has no health bars left (or dies), it is disabled and 1000810 enabled, playing `a100_21000` (5028, 5450) on the Buddha. Her AI is off until you are in area 1002830 and she has 5028; then command 10 and AI on (her `Activate` answers 5028 with A38, `a100_3290`); once 5450 ends, command -1.
- **11005811 → 11005820, phantoms 1000820–1000827.** While she has 200060, each phantom that isn't alive is made to appear, warped to its point and given her as event target; 4 to 5 s after it dies, the event restarts and brings it back. 11005860 sets a flag per phantom when it sends event message 20, cleared when she loses 200060.
- **11005880, all phantoms dead.** When all eight are dead, AI command 10; when any is alive, -1. While it is 10, L104 can't end the illusion.
- **11005881** waits for the eight phantom flags (11005840–11005847) all off, then sets 200061 on her and restarts. Read literally, it re-adds 200061 every time it runs; how that squares with the illusion lasting isn't clear from the files.
- **11005870** kills the phantoms when her last bar is gone. **11005857:** bar 2 is immortal until 3509010 (her death animation `a100_13700`). **11005856:** bar 1's immortality is turned off by event message 10 and back on by 50 (deathblow animations `a12000`, `a12110`, `a13510`).

<!-- bossai:generated -->

## 🧾 Reference

Generated by `python -m bossai` from the scripts and animations; it is rewritten on every run. Line numbers are the scripts' in this folder. The Meaning column comes from `bossai/glossary.csv`: add a line there to explain a SpEffect or slot for every boss. **Bold** marks something that can't work as written.

An animation marked like `a3001 (≤3.3 m, in front)` is an attack with more to come after it: it only goes on if it hit you or, as it ends, you are within that distance and in front of him. Otherwise the act ends there and he picks again. The distance is what the script writes with his collision radius (NpcParam `hitRadius`) already subtracted, the way it does (`3.8 - ai:GetMapHitRadius(TARGET_SELF)`); `r` stays where his rows disagree on it. See "Combos that stop early" in `bossai/README.md`.

### 📜 `509000_battle.lua`

Plays animation group `a000_`.

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Initialize` | 4–6 |
| `Activate` | 7–346 |
| `Interrupt` | 987–1122 |
| `Parry` | 1123–1182 |
| `Damaged` | 1183–1205 |
| `ShootReaction` | 1206–1236 |
| `Kengeki_Activate` | 1237–1338 |
| `NoAction` | 1415–1418 |
| `ActAfter_AdjustSpace` | 1419–1421 |
| `Update` | 1422–1425 |
| `Terminate` | 1426–1428 |
| `Activate`: weights start | 59 |
| `Activate`: cooldowns start | 275 |
| `Activate`: act table start | 302 |
| `Kengeki_Activate`: weights start | 1251 |
| `Kengeki_Activate`: cooldowns start | 1310 |
| `Kengeki_Activate`: act table start | 1318 |

#### 🎲 Acts picked in `Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Act01` | 347–357 | a5201, a3021 | 150 (L97), 30 (L158), 150 (L185), 150 (L200), 150 (L210) | a3021, 15 s, soft (L275); a3222, 5 s, boost to weight 400 (L276) | boost after a3222, which the script never plays (the behaviour may); set to 0 at L229, L232 |
| 2 | `Act02` | 358–394 | a3022 (in front), a3026 (in front), a3027 (in front), a3025 (in front), a3200 | 100 (L172) | a3022, 10 s, soft (L277) |  |
| 3 | `Act03` | 395–416 | a3000 (≤1.6 m, in front), a3001 (≤2.6 m, in front), a3002 (in front), a3003 | 100 (L81), 50 (L159), 100 (L178), 150 (L186), 150 (L201), 200 (L211) | a3000, 13 s, soft (L278) | set to 0 at L233 |
| 4 | `Act04` | 417–439 | a3004 (≤2.6 m, in front), a3005 (≤2.6 m, in front), a3006 (≤2.6 m, in front), a3007 | 100 (L82), 200 (L98), 50 (L160), 150 (L187), 150 (L202), 200 (L212) | a3004, 13 s, soft (L279) | set to 0 at L234 |
| 5 | `Act05` | 440–455 | a3011 (≤5 m, in front), a3012, a3024 (in front), a3230 (in front) | 200 (L92), 100 (L125), 100 (L173), 150 (L188), 1 (L203), 1 (L213) | a3024, 13 s, soft (L280) |  |
| 6 | `Act06` | 456–465 | a3017 | 400 (L218) |  |  |
| 7 | `Act07` | 466–475 | a3018 | 100 (L114), 100 (L120) | a3018, 10 s, soft (L281) |  |
| 8 | `Act08` | 476–488 | a3020, a3210, a3019 | 100 (L106), 100 (L108) | a3019, 10 s, soft (L282) |  |
| 9 | `Act09` | 489–512 | a3013 (≤2.1 m, in front), a3015 (in front), a3200, a3014 | 100 * ai:GetNumber(6) (L179), 500 (L197), 300 (L207) | a3013, 10 s, soft (L283) | set to 0 at L235 |
| 10 | `Act10` | 513–532 | a3008 (≤2.6 m, in front), a3009 (≤2.1 m, in front), a3010 | 50 (L161), 200 (L214) | a3008, 10 s, soft (L284); a3222, 3 s, boost to weight 300 (L285) | boost after a3222, which the script never plays (the behaviour may); set to 0 at L236 |
| 11 | `Act11` | 533–547 | a5201, a3018 | 100 (L116), 100 (L122) |  |  |
| 12 | `Act12` | 548–555 | a3016 | 100 (L147), 100 (L180), 100 (L189) | a3016, 10 s, soft (L286) | set to 0 at L237 |
| 13 | `Act13` | 556–566 | a5201, a3016 |  | a3016, 5 s, soft (L287) | never weighted, never called; set to 0 at L238 |
| 14 | `Act14` | 567–577 | a5201, a3019 | 100 (L110) |  |  |
| 15 | `Act15` | 578–594 | a3024 (in front), a3025 (in front), a3026 (in front), a3027 (in front), a3200 | 100 (L174) | a3024, 10 s, soft (L292) |  |
| 16 | `Act16` | 595–603 | a3024 (in front), a3240 | 100 (L95), 150 (L190), 150 (L204), 100 (L215) | a3240, `ai:GetRandam_Int(15, 20)` s, soft (L288) | hard while timer 7 runs (L268; 0.8 s in Damaged); set to 0 at L269, L272 |
| 17 | `Act17` | 604–613 | a3030 (in front), a3220 |  | a3024, 10 s, soft (L293) | never weighted, never called; also cools down after a3024 (`Act05`, `Act15`, `Act16`) |
| 18 | `Act18` | 614–622 | a3033 | 100 (L83), 100 (L181) | a3033, 10 s, soft (L289); a3222, 3 s, boost to weight 500 (L290) | boost after a3222, which the script never plays (the behaviour may) |
| 19 | `Act19` | 623–631 | a3032 | 100 (L90), 100 (L155), 100 * ai:GetNumber(6) (L182), 100 * ai:GetNumber(6) (L191) | a3032, 10 s, soft (L291) |  |
| 20 | `Act20` | 632–652 |  | 100 (L128), 100 (L170) |  | set to 0 at L239 |
| 21 | `Act21` | 653–663 |  | 100 (L72), 1 (L76), 1 (L133), 1 (L136), 1 (L152), 1 (L162) |  | set to 0 at L240 |
| 22 | `Act22` | 664–689 | a5202, a5203 | 1 (L130), 1 (L148) | a5202, 5 s, soft (L294); a5203, 5 s, soft (L295) | set to 0 at L241, L257 |
| 23 | `Act23` | 690–719 |  | 100 (L101), 100 (L131), 100 (L149), 100 (L153), 450 (L183), 150 (L192), 1 (L205), 1 (L216), +2 more |  | set to 0 at L242, L260 |
| 24 | `Act24` | 720–735 | a5201 | 100 (L77), 1 (L137), 200 (L163), 100 (L194) |  | set to 0 at L224, L243, L263 |
| 25 | `Act25` | 736–748 |  | 100 (L134), 10 (L138), 1 (L154), 100 (L164) |  | set to 0 at L266 |
| 26 | `Act26` | 749–754 |  |  |  | never weighted, never called |
| 27 | `Act27` | 755–782 |  |  |  | never weighted, never called |
| 28 | `Act28` | 783–800 |  | 100 (L70) |  |  |
| 29 | `Act29` | 801–813 | a5202, a5203 |  |  | never weighted, never called; set to 0 at L78 |
| 30 | `Act30` | 814–860 | a3035, a3034, a3026, a3027 | 100 (L142) |  | set to 0 at L247 |
| 32 | `Act32` | 861–866 | a3030 | 300 (L150), 500 (L156), 300 (L165) |  | hard while timer 3 runs (L253; 15 s in Act32); set to 0 at L244, L254 |
| 34 | `Act34` | 867–882 | a3010 |  | a3010, 5 s, soft (L296) | never weighted, never called |
| 35 | `Act35` | 883–904 | a5201, a3028, a3029 |  | a3028, 15 s, soft (L297); a3029, 15 s, soft (L298) | never weighted, never called |
| 36 | `Act36` | 905–913 | a3028 (in front), a3028 |  |  | never weighted, never called |
| 37 | `Act37` | 914–921 | a3023 | 100 (L85), 100 (L93), 100 (L175) | a3023, 20 s, soft (L299) | set to 0 at L273 |
| 38 | `Act38` | 922–929 | a3290 | 100 (L59) |  |  |
| 40 | `Act40` | 930–958 | a5201 |  |  | never weighted, never called |
| 41 | `Act41` | 959–964 | a3210 | 100 (L62), 100 (L66) |  |  |
| 42 | `Act42` | 965–970 | a3220 | 100 (L64) |  |  |
| 43 | `Act43` | 971–976 | a3200 | 200 (L144) | a3200, 20 s, soft (L300); a3030, 5 s, soft (L301) | also cools down after a3030 (`Act17`, `Act32`, `Kengeki06`) |
| 45 | `Act45` | 977–986 | a3061 | 600 (L219) |  |  |

#### 🎲 Acts picked in `Kengeki_Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Kengeki01` | 1339–1344 | a3017 | 15 (L1289), 40 (L1300) | a3017, 5 s, soft (L1310) |  |
| 2 | `Kengeki02` | 1345–1350 | a3061 | 100 (L1258) |  |  |
| 3 | `Kengeki03` | 1351–1356 | a3066 | 100 (L1269), 100 (L1271) |  |  |
| 4 | `Kengeki04` | 1357–1362 | a3060 | 100 (L1251) | a3060, 5 s, soft (L1311) | alone in its roll at L1251, so its soft cooldown can't hold it back there |
| 5 | `Kengeki05` | 1363–1368 | a3065 | 100 (L1264) | a3065, 5 s, soft (L1312) | alone in its roll at L1264, so its soft cooldown can't hold it back there |
| 6 | `Kengeki06` | 1369–1376 | a3030 (in front), a3220 (in front), a3033 | 20 (L1286), 40 (L1297) | a3220, 3 s, soft (L1313) |  |
| 7 | `Kengeki07` | 1377–1383 | a5201 (in front), a3021 |  | a3021, 5 s, soft (L1314) | never weighted, never called |
| 8 | `Kengeki08` | 1384–1390 | a5201 (in front), a3033 |  | a3033, 8 s, soft (L1315) | never weighted, never called |
| 9 | `Kengeki09` | 1391–1397 | a5201 (in front), a3023 | 15 (L1290), 20 (L1301) | a3023, 8 s, soft (L1316) |  |
| 10 | `Kengeki10` | 1398–1406 | a3066 (in front), a3005 (≤2.6 m, in front), a3006 (≤6.6 m, in front), a3007 | 80 (L1287), 100 (L1291), 60 (L1298), 60 (L1302) | a3005, 10 s, soft (L1317) |  |
| 11 | `Kengeki11` | 1407–1414 | a3061 (in front), a3009 (in front), a3010 |  |  | never weighted, never called |
| 21 | `Act21` | 653–663 |  |  |  | never weighted, never called |
| 22 | `Act22` | 664–689 | a5202, a5203 |  |  | never weighted, never called |
| 23 | `Act23` | 690–719 |  |  |  | never weighted, never called |
| 24 | `Act24` | 720–735 | a5201 |  |  | never weighted, never called |
| 25 | `Act25` | 736–748 |  |  |  | never weighted, never called |
| 50 | `NoAction` | 1415–1418 |  | 100 (L1254), 100 (L1256), 100 (L1259), 100 (L1267), 100 (L1272), 100 (L1284), 100 (L1295) |  |  |

#### 📡 Signals from animations

† this script never plays the animation (a common function or another script might).

| SpEffect | Sent by (animation @ s) | Read at | Meaning |
|---|---|---|---|
| 5020 | a3018 @0.60 | has L112 |  |
| 5027 | a3010 @2.00, a3015 @1.73, a3022 @2.07 | interrupt L1064 |  |
| 5028 | a100_3290 @0.00, a100_21000 @0.00 | has L58 |  |
| 5029 | a3007 @0.00, a8602 @0.00, a8603 @0.00 | has L1157 |  |
| 5030 | a3010 @1.57, a3015 @1.40, a3020 @0.00, a3022 @1.87, a3024 @1.27, a3025 @0.00, a3026 @0.00, a3027 @0.00, +10 more | has L1000, has L1161, has L1193, has L1209, has L1222 |  |
| 5031 | a3024 @1.27, a3025 @0.00, a3026 @0.00, a3027 @0.00, a3030 @0.00, a3034 @0.00, a3035 @0.00, a3036† @0.00, +6 more | has L105, has L141, has L231, has L246, has L479, has L1014, has L1161, has L1209, +1 more |  |
| 5032 | **a3232† @0.00** | has L124, has L443 |  |
| 5033 | a8502 @0.00, a8503 @0.00 | has L60, interrupt L1049 |  |
| 5900 | a3001 @0.43, a3002 @0.87, a3003 @0.00, a3008 @0.77, a3010 @0.70, a3014 @0.57, a3015 @0.50, a3022 @0.83, +11 more | has L1209 |  |
| 200060 | a3018 @0.60 | has L104, has L118, has L140, interrupt L1019 |  |
| 200061 | a3019 @1.27, a3020 @0.93 | interrupt L1027 |  |
| 200200 | a8600 @0.00 | kengeki L1274 | Kengeki: you deflected him, strong, he recoils to his right |
| 200201 | a8601 @0.00 | kengeki L1278 | Kengeki: you deflected him, strong, he recoils to his left |
| 200210 | a8401 @0.00 | kengeki L1282 | Kengeki: he deflected you, strong, right |
| 200211 | a8400 @0.00 | kengeki L1293 | Kengeki: he deflected you, strong, left |
| 200215 | a8501 @0.00 | kengeki L1304 | Kengeki: he blocked you (a weak deflect), right |
| 200216 | a8500 @0.00 | kengeki L1307 | Kengeki: he blocked you (a weak deflect), left |
| 200227 | a8602 @0.00 | kengeki L1248 | Kengeki: you deflected him, strong special, right |
| 200228 | a8603 @0.00 | kengeki L1261 | Kengeki: you deflected him, strong special, left |
| 200231 | a8504 @0.00 | observed only |  |
| 3509020 | a3028 @0.70 | interrupt L1032 |  |
| 3509030 | a3029 @0.77 | interrupt L1040 |  |
| 3509070 | a3019 @1.27, a3020 @0.93 | has L126, has L641, has L656, has L682, has L711, has L728, has L741 |  |
| 3509100 | a100_20200 @5.40 | observed only |  |
| 3509110 | a100_20200 @0.00 | observed only |  |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 3531 | you | Release illusion |  | has Interrupt L1014 |
| 5020 | him | General Purpose for Logic |  | has Activate L112 |
| 5027 | him | General Purpose for Logic |  | interrupt Interrupt L1064 |
| 5028 | him | General Purpose for Logic |  | has Activate L58 |
| 5029 | him | General Purpose for Logic |  | has Parry L1157 |
| 5030 | him | General Purpose for Logic |  | has Interrupt L1000, has Parry L1161, has Damaged L1193, has ShootReaction L1209, has ShootReaction L1222 |
| 5031 | him | General Purpose for Logic |  | has Activate L105, has Activate L141, has Activate L231, has Activate L246, has Act08 L479, has Interrupt L1014, has Parry L1161, has ShootReaction L1209, +1 more |
| 5032 | him | General Purpose for Logic |  | has Activate L124, has Act05 L443 |
| 5033 | ?, him | General Purpose for Logic |  | has Activate L60, interrupt Interrupt L1049 |
| 5900 | him | [Behavior] Play aerial damage / collapse / death animation |  | has ShootReaction L1209 |
| 109031 | you | Player Down / Revenge Reception | You are knocked down | has Interrupt L1065 |
| 109900 | you | Dashing_Refer to Enemy AI | You are dashing | has Activate L53, has Activate L196, has Activate L206, has Activate L271 |
| 109970 | you | Enemy AI reference_Push | Your attack is a thrust | has Parry L1129 |
| 109980 | you | Enemy AI reference_Guard / Jasuga non-attack | Your attack can't be blocked | has Parry L1165 |
| 110010 | you | Resurrection Technique_Pretending Dead Effect | You are dead and can resurrect | has Activate L68 |
| 110060 | you | Death judgment | You are dead | has Activate L68 |
| 110125 | you | Judgment during PC collapse | You are collapsing | has Interrupt L1065 |
| 110450 | you | Enemy AI reference_Invisible Iai continuous attack 1 | You are using One Mind | has Parry L1134 |
| 110500 | you | Enemy AI reference _ Accumulation sneak stab |  | has Parry L1134 |
| 110501 | you | Enemy AI reference_Sneak stab |  | has Parry L1134 |
| 110623 | you | Enemy AI reference_Dedicated response command for Yoritaka slash |  | has Activate L217 |
| 200004 | him | AI State_Discovery / Combat | AI state: in combat | has Interrupt L997 |
| 200030 | him | Anime ID offset [0] 00_000000 |  | has Activate L228 |
| 200051 | him | Behavior pattern change 1 | Behaviour pattern 1: a state flag set by an NpcParam row, an animation or an event; it and 200050 replace each other | has Activate L104, has Activate L112, has Activate L118 |
| 200060 | him | Behavior pattern change / weapon on |  | has Activate L104, has Activate L118, has Activate L140, interrupt Interrupt L1019 |
| 200061 | him | Behavior pattern change / weapon off |  | interrupt Interrupt L1027 |
| 200200 | him | AI interrupt judgment_played to the right_strong | Kengeki: you deflected him, strong, he recoils to his right | kengeki Kengeki_Activate L1274 |
| 200201 | him | AI interrupt judgment_played to the left_strong | Kengeki: you deflected him, strong, he recoils to his left | kengeki Kengeki_Activate L1278 |
| 200205 | him | AI interrupt judgment_played to the right_weak | Kengeki: you deflected him, weak, right | observed only |
| 200206 | him | AI interrupt judgment_played to the left_weak | Kengeki: you deflected him, weak, left | observed only |
| 200210 | him | AI interrupt judgment_played to the right_strong | Kengeki: he deflected you, strong, right | kengeki Kengeki_Activate L1282 |
| 200211 | him | AI interrupt judgment_played to the left_strong | Kengeki: he deflected you, strong, left | kengeki Kengeki_Activate L1293 |
| 200215 | him | AI interrupt judgment_played to the right_weak | Kengeki: he blocked you (a weak deflect), right | kengeki Kengeki_Activate L1304 |
| 200216 | him | AI interrupt judgment_played to the left_weak | Kengeki: he blocked you (a weak deflect), left | kengeki Kengeki_Activate L1307 |
| 200225 | him | AI interrupt judgment_played to the right_weak_special | Kengeki: weak special, right | observed only |
| 200226 | him | AI interrupt judgment_played to the left_weak_special | Kengeki: weak special, left | observed only |
| 200227 | him | AI interrupt judgment_played to the right_strong_special | Kengeki: you deflected him, strong special, right | kengeki Kengeki_Activate L1248 |
| 200228 | him | AI interrupt judgment_played to the left_strong_special | Kengeki: you deflected him, strong special, left | kengeki Kengeki_Activate L1261 |
| 200231 | him | Special playing animation 2 playback |  | observed only |
| 3509020 | him | [NTC] Butterfly_command to hallucinations |  | interrupt Interrupt L1032 |
| 3509030 | him | [NTC] Butterflies _ Release orders for hallucinations |  | interrupt Interrupt L1040 |
| 3509070 | him | Lady Butterfly - Release Illusion |  | has Activate L126, has Act20 L641, has Act21 L656, has Act22 L682, has Act23 L711, has Act24 L728, has Act25 L741 |
| 3509100 | him | [NTC] Butterflies _ HU After Todome Shinobi |  | observed only |
| 3509110 | him | [NTC] At the time of reception of Todome Shinobi after Butterfly_HU |  | observed only |

### 📜 `509000_logic.lua`

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Main` | 3–13 |
| `Interrupt` | 14–37 |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 107710 | him | Divine Abduction - AI Sound |  | interrupt Interrupt L20 |
| 110015 | you | Resurrection Technique_HP Half Recovery | You just resurrected | interrupt Interrupt L28 |
| 110060 | you | Death judgment | You are dead | interrupt Interrupt L23 |
| 220010 | him | Enemy reaction playback _ blinding (blood smoke) | He is blinded (smoke) | interrupt Interrupt L17 |

### 🔢 Slots: `509000_battle.lua`, `509000_logic.lua`

One table for these scripts: one enemy runs them all, and they share its AI's slots.

#### 🔢 Number slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 1 | 0 in 509000_battle Activate L103, ai:GetNumber(1) + 10 in 509000_battle Act01 L353, ai:GetNumber(1) + 4 in 509000_battle Act02 L390, ai:GetNumber(1) + 7 in 509000_battle Act03 L412, ai:GetNumber(1) + 5 in 509000_battle Act04 L435, ai:GetNumber(1) + 7 in 509000_battle Act05 L445, ai:GetNumber(1) + 7 in 509000_battle Act05 L450, ai:GetNumber(1) + 3 in 509000_battle Act07 L471, +19 more | 509000_battle Activate L100, 509000_battle Act01 L353, 509000_battle Act02 L390, 509000_battle Act03 L412, 509000_battle Act04 L435, 509000_battle Act05 L445, 509000_battle Act05 L450, 509000_battle Act07 L471, +19 more |  |
| 2 | ai:GetNumber(2) + 1 in 509000_battle Kengeki_Activate L1249, 0 in 509000_battle Kengeki_Activate L1252, ai:GetNumber(2) + 1 in 509000_battle Kengeki_Activate L1262, 0 in 509000_battle Kengeki_Activate L1265, ai:GetNumber(2) + 3 in 509000_battle Kengeki02 L1347, ai:GetNumber(2) + 3 in 509000_battle Kengeki03 L1353 | 509000_battle Kengeki_Activate L1249, 509000_battle Kengeki_Activate L1250, 509000_battle Kengeki_Activate L1262, 509000_battle Kengeki_Activate L1263, 509000_battle Kengeki02 L1347, 509000_battle Kengeki03 L1353 |  |
| 3 | ai:GetNumber(3) + 1 in 509000_battle Act01 L353, 0 in 509000_battle Act02 L370, ai:GetNumber(3) + 1 in 509000_battle Act03 L410, ai:GetNumber(3) + 1 in 509000_battle Act04 L434, 0 in 509000_battle Act09 L504, ai:GetNumber(3) + 1 in 509000_battle Act09 L507, ai:GetNumber(3) + 1 in 509000_battle Act10 L526, 0 in 509000_battle Act15 L582, +2 more | 509000_battle Activate L168, 509000_battle Act01 L353, 509000_battle Act03 L410, 509000_battle Act04 L434, 509000_battle Act09 L507, 509000_battle Act10 L526, 509000_battle Act34 L878 |  |
| 4 | 1 in 509000_battle Act30 L838, 0 in 509000_battle Act30 L855 | 509000_battle Act30 L821 |  |
| 6 | 10 in 509000_battle Activate L54, 1 in 509000_battle Activate L56 | 509000_battle Activate L179, 509000_battle Activate L182, 509000_battle Activate L191 |  |
| 10 | right in 509000_battle Act23 L710, right in 509000_battle Act27 L777, f32_local2 in 509000_battle Act30 L836 | never read |  |

#### ⏱️ Timers

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 0 | 60 s in 509000_battle Act08 L481, 60 s in 509000_battle Act08 L483, 60 s in 509000_battle Act14 L573, 20 s in 509000_battle Interrupt L1020, 40 s in 509000_battle Interrupt L1028 | 509000_battle Activate L104, 509000_battle Activate L118 |  |
| 1 | 3 s in 509000_battle Act11 L539, 3 s in 509000_battle Act11 L542 | never read |  |
| 2 | 5 s in 509000_battle Act23 L715 | 509000_battle Activate L250 |  |
| 3 | 15 s in 509000_battle Act32 L862 | 509000_battle Activate L193, 509000_battle Activate L253 |  |
| 4 | 3 s in 509000_battle Activate L102, 0 s in 509000_battle Interrupt L1086, 0 s in 509000_battle Interrupt L1091, 0 s in 509000_battle Interrupt L1098 | 509000_battle Interrupt L1021 |  |
| 6 | 10 s in 509000_battle Act07 L471, 10 s in 509000_battle Act11 L539, 10 s in 509000_battle Act11 L542 | 509000_battle Activate L104, 509000_battle Activate L112, 509000_battle Activate L118 |  |
| 7 | 0.8 s in 509000_battle Damaged L1192 | 509000_battle Activate L268 |  |
| 10 | 10 s in 509000_battle Act43 L972, 10 s in 509000_battle Interrupt L1108, 10 s in 509000_battle Interrupt L1115 | 509000_battle Activate L80 |  |
| 14 (`AI_TIMER_PARRY_INTERVAL`) | 0.1 s in 509000_battle Parry L1137 | 509000_battle Parry L1131 | Shared by every enemy: at least 0.1 s between two deflect decisions (his Parry gives up while it runs) |

#### 🏷️ Named slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| `TargetDeadFlag` | 0 in 509000_logic Interrupt L29 | never read |  |
| `targetDeadFlag` | 1 in 509000_logic Interrupt L24, 1 in shared table_ai_common InterruptTableLogic_Common L164 | never read |  |

<!-- /bossai:generated -->
