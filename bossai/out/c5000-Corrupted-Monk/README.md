# 👺 c5000: Corrupted Monk

Chart and per-move notes: [Corrupted Monk](../../../docs/Corrupted%20Monk.md). Her water-hide decoys are a model of their own: [c5005-Corrupted-Monk-Clone](../c5005-Corrupted-Monk-Clone/README.md).

| File | What |
|---|---|
| `500000_battle.lua` | Picks her moves: `Goal.Activate`, `Kengeki_Activate`, `Interrupt`, `Damaged` |
| `500000_logic.lua` | Target and state handling |
| `attacks.csv`, `timeline.txt`, `speffects.txt`, `events.txt` | Attack data, animation timelines, SpEffect names, map events |

## 🧠 How her AI works

- **Two fights, one script.** Think row 50000000 runs `500000` for both. The Illusion (m15, entity 1500800) is NpcParam 50001000: one bar (`ninsatuNum` 1), 3513 HP, 990 posture, 240/s regeneration, and 6023 (illusion-break reaction). The True Monk (m25, entity 2500850) is 50000000: three bars, 2555 HP, 840 posture, 30/s. The other rows (50000001 with 200031, 50008000, 50009xxx) aren't placed under her think row.
- **Third bar: the centipede form.** `a20015` adds 200031 (animation group `a100_`, permanent) and 275001 (HP and posture totals of the third phase: max HP ×1.0625, posture regeneration ×2). With 200031, L215–L230 swap her roll: A1, A5–A8, A10–A12 and A21 go to 0, and A4 (slam), A24 (running low sweep) and A26 (centipede spray) come in; A3/A30/A31 draw their ending from 3–6 instead of 1–2; A14 plays `a3038`; `Interrupt` stops calling `Common_Parry` (L1369), so the script never guards then. The `a100_` versions hit harder (128 instead of 112 on most).
- **Bars.** `GetNinsatsuNum() < GetNinsatsuMaxNum()` (a bar lost) gates the water hide (A16, L100), together with timer 0 (70 s, set when `a3032` succeeds) and no 200031: so only the True Monk's second bar. `GetNinsatsuNum() == 1` (last bar) with timer 2 (50 s, set by A22's first animation) gates the spinning slashes (A22, L102): the Illusion's only bar and the True Monk's third. Both timers start out finished, so each comes at the first pick that reaches its line.
- **Water hide.** `a3032` sends event message 50 and 5031 at 1.73 s; `a3033` (×10 in A16) keeps 5031 on; `a3034` sends message 60. The rest is map events (below). 5020 from the event makes `Interrupt` cut to `a3034` (L1387).
- **Opener.** Slot 3 is 0 until A27's walk-up succeeds (L1031), so A27 is her first pick after the higher branches. `IsHU2` in A27 (L1014) is an undefined global (the script stores it with `SetStringIndexedNumber` instead, L32), so the close opener always ends in `a3006`.
- **Regions.** L60, L83, L96 and L107 check where you are (areas 2502853/2502868/2512853/9622850, 1502810, 2502854/2512854/9622851, 2502869) and pick only jump and anti-air attacks there. What the areas cover isn't in these files.
- **No floor.** L110: no navmesh on the straight line to you (`IsExistMeshOnLine`) but a path → A30 (walk around, then the combo). L231: within 5 m without floor 2 m to one side → A42 (sidestep toward the floor) at 400.
- **Posture break.** L112 gives A4 alone 100 when you are broken, and L216 zeroes A4 before the third bar, so that branch leaves an empty roll there.
- **Kengeki** answers her recoils (200200/200201 from `a8600`/`a8601`, 200205/200206 from `a8700`/`a8701`), her deflects (200210/200211) and her blocks (200215/200216). Slot 0 is a switch shared by every "by turns" pair; slot 1 counts counters in a string and is reset by 5027, which most of her attacks send at their end (L1396), so a string only builds while she is still recoiling. On a block, the count is 0, 1, 2: K20/K24 twice, then K21/K25; each of these rolls also has `NoAction` at 100. A block gets no answer when timer 0 is done and a bar is lost (L1587), so that the water hide can start.
- **Illusion-break reaction** (Illusion only). Event 11505814 counts 3500050 (幻術解除_自傷ダメージ) and clears 6023 on the third. `a20150` sends 3500051 at 1.00 s; without 6023, `Interrupt` cuts to `a3028` (L1402). 6023 is what plays the reaction, so after the third there is none.
- **Item use** (L1415, timer 4, 10 s): `a3022` within 3.3 m, `a3023` within 10.3 m (third bar: `a3009` within 5.3 m, `a3038` within 13.8 m), else a re-plan.
- **Damaged** (L1445): a third of the time a backstep (`a5201`). It passes `StepLife` and `TurnTime`, globals nothing sets, and sets timer 3, which nothing reads.
- **Dead or unused:** the `GetEventRequest(1) == 10` branch (L58, A25) is for the decoys' command, which the events never send to her; 5021 (L1391, `a3038`) and 5035 (L1382) are sent by nothing; 107900 (Finger Whistle) only sets slot 12, which nothing reads, and re-plans; AI commands 1 and 2 (events at two and one bars left) are never read. Act09, Act10, Act12, Act15, Act23, Act28, Act40, Act44–Act49 and K3, K4, K7, K8, K19, K22, K23, K26 are never picked.

## 🗺️ Map events

From `events.txt` (`m15_00_00_00` and `m25_00_00_00`; the `_50_` and `_52_` maps repeat them):

- **Illusion (m15).** 11505810: she waits (`a21000`, AI off, immortal) until you are within 20 m, then `a20005` and AI on. 11505812: event message 10 from you → EzState command 20000 on her (what it does isn't in these files). 11505814: the illusion-break count above. 11505800: boss defeat when her bars run out.
- **True Monk (m25).** 12505990 sets her waiting (`a21000`, AI off, immortal) with the decoys and 2500852 disabled. 12505960: you enter area 2502850 → `a20006` (her opening blow-away), AI on. 12505961, two bars left: AI command 1, decoys 2500851/2500853/2500854 enabled. 12505962, one bar left (outside her deathblow animations, 3500010): AI command 2, `a20010` (no damage or posture damage, no reactions) and EzState 20010. 12505963/12505964: the final deathblow when her bars run out. 12505965: message 10 (from `a100_13700`) turns her immortality off, and message 40 warps 2500852 (NpcParam 50010000, no think row) to her and plays its `a20000`.
- **Water hide (m25).** 12505980: while 5031 is on and you are outside area 2502854, she is made invisible (3500000) and her animation state is turned off. 12505981: 1.2 s after message 50 she is warped to point 2502888. 12505982: map SFX while hidden. 12505983: once she has 5031, it waits for decoy 2500854's message 70 together with either 20 elapsed seconds or you in area 2502854; then it sets 5020 on her and command 0 on the decoys, and message 60 (`a3034`) clears 5020. If 5031 ends first, it only restarts. Template 12505970, once per decoy: while she has 5031, it warps the decoy to one of six points (2502860–2502862 or 2502863–2502865 by the area you are in), waits 1 s (after message 50) plus 1 s, 2 s or 3.5 s (the decoy's argument), and sends command 10, 20 or 30; when the decoy sends message 70 or 5031 ends, command 0. It then waits for 2500854's message 70, reshuffles the points and restarts, so the decoys keep coming in waves while she is hidden. The decoys' `a200_` attacks send message 70 at their hit.

<!-- bossai:generated -->

## 🧾 Reference

Generated by `python -m bossai` from the scripts and animations; it is rewritten on every run. Line numbers are the scripts' in this folder. The Meaning column comes from `bossai/glossary.csv`: add a line there to explain a SpEffect or slot for every boss. **Bold** marks something that can't work as written.

An animation marked like `a3001 (≤3.3 m, in front)` is an attack with more to come after it: it only goes on if it hit you or, as it ends, you are within that distance and in front of him. Otherwise the act ends there and he picks again. The distance is what the script writes with his collision radius (NpcParam `hitRadius`) already subtracted, the way it does (`3.8 - ai:GetMapHitRadius(TARGET_SELF)`); `r` stays where his rows disagree on it. See "Combos that stop early" in `bossai/README.md`.

### 📜 `500000_battle.lua`

Plays animation group `a000_`.

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Initialize` | 4–6 |
| `Activate` | 7–299 |
| `Interrupt` | 1347–1444 |
| `Damaged` | 1445–1459 |
| `Kengeki_Activate` | 1460–1665 |
| `NoAction` | 1801–1804 |
| `ActAfter_AdjustSpace` | 1805–1807 |
| `Update` | 1808–1817 |
| `Terminate` | 1818–1820 |
| `Activate`: weights start | 56 |
| `Activate`: cooldowns start | 242 |
| `Activate`: act table start | 255 |
| `Kengeki_Activate`: weights start | 1482 |
| `Kengeki_Activate`: cooldowns start | 1625 |
| `Kengeki_Activate`: act table start | 1629 |

#### 🎲 Acts picked in `Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Act01` | 317–342 | a3000 | 100 (L115), 150 (L131), 50 (L147), probabilities[1] * 1.5 (L235) | a3000, 8 s, soft (L242) | set to 0 at L162, L178, L195, L221 |
| 2 | `Act02` | 343–371 | a3001 | 200 (L116) | a3001, 8 s, soft (L243) | set to 0 at L132, L148, L163, L179, L196 |
| 3 | `Act03` | 372–450 | a3003, a3004, a3007, a3006, a3005, a3008, a3040 | 100 (L98), 200 (L149), 150 (L164), 100 (L180), 50 (L197), probabilities[3] * 0.5 (L236) | a3003, 10 s, soft (L244) | set to 0 at L117, L133 |
| 4 | `Act04` | 451–476 | a3009 | 100 (L113), 200 (L150), 150 (L165), 100 (L181), 50 (L198) | a3009, 8 s, soft (L245) | set to 0 at L118, L134, L216 |
| 5 | `Act05` | 477–504 | a3010, a3011 | 100 (L151), 100 (L166), 150 (L182), 20 (L199), probabilities[5] * 10 (L213), probabilities[5] * 1.5 (L237) | a3010, 8 s, soft (L246) | set to 0 at L119, L135, L222 |
| 6 | `Act06` | 505–530 | a3012 | 150 (L200) | a3012, 8 s, soft (L247) | set to 0 at L120, L136, L152, L167, L183, L223 |
| 7 | `Act07` | 531–558 | a3013, a3014 | 150 (L201) | a3013, 8 s, soft (L248) | set to 0 at L121, L137, L153, L168, L184, L224 |
| 8 | `Act08` | 559–583 | a3015 | 100 (L138), 100 (L154) | a3015, 8 s, soft (L249) | set to 0 at L122, L169, L185, L202, L225 |
| 9 | `Act09` | 584–605 | a3016 |  |  | never weighted, never called; set to 0 at L123, L139, L155, L170, L186, L203 |
| 10 | `Act10` | 606–630 | a3017 |  |  | never weighted, never called; set to 0 at L124, L140, L156, L171, L187, L204, L226 |
| 11 | `Act11` | 631–652 | a3018 | 100 (L74), 300 (L92) |  | set to 0 at L62, L68, L81, L125, L141, L157, L172, L188, +2 more |
| 12 | `Act12` | 653–677 | a3019 (≤5.1 m, in front), a3020 |  |  | never weighted, never called; set to 0 at L126, L142, L158, L173, L189, L206, L228 |
| 13 | `Act13` | 678–703 | a3022 | 100 (L174), 100 (L190) | a3022, 8 s, soft (L250) | set to 0 at L127, L143, L159, L207 |
| 14 | `Act14` | 704–740 | a3023, a3038 | 200 (L128), 300 (L144) | a3023, 8 s, soft (L251); a3038, 8 s, soft (L252) | set to 0 at L160, L175, L191, L208 |
| 15 | `Act15` | 741–758 | a3030 |  |  | never weighted, never called |
| 16 | `Act16` | 759–799 | a5210, a5201, a3032, a3033, a3034 | 100 (L101) |  |  |
| 17 | `Act17` | 800–821 | a3024 | 100 (L63), 300 (L75), 300 (L88), 100 (L93), 300 (L108) |  | set to 0 at L69 |
| 18 | `Act18` | 822–843 | a3025 | 300 (L76), 300 (L89) |  | set to 0 at L64, L70 |
| 19 | `Act19` | 844–865 | a3026 | 100 (L65), 300 (L71), 300 (L85) |  | set to 0 at L77 |
| 20 | `Act20` | 866–883 | a3027 | 200 (L97) |  |  |
| 21 | `Act21` | 884–902 | a3028 | 50 (L192), 100 (L209) |  | set to 0 at L229 |
| 22 | `Act22` | 903–933 | a3035, a3036, a3037 | 100 (L103) |  |  |
| 23 | `Act23` | 934–959 | a3038 |  |  | never weighted, never called |
| 24 | `Act24` | 960–981 | a3039 | 300 (L129), 200 (L145), probabilities[24] * 1.5 (L238) | a3039, 8 s, soft (L253) | set to 0 at L217 |
| 25 | `Act25` | 982–992 | a3034 | 100 (L59) |  |  |
| 26 | `Act26` | 993–1002 | a3040 | 50 (L176), 100 (L193), 100 (L210) | a3040, 10 s, soft (L254) | set to 0 at L218 |
| 27 | `Act27` | 1003–1042 | a3001 (in front), a3023 (in front), a3003 (in front), a3004, a3006, a3005 | 100 (L106) |  |  |
| 28 | `Act28` | 1043–1064 | a3024 |  |  | never weighted, never called |
| 30 | `Act30` | 1065–1138 | a3003, a3004, a3007, a3006, a3005, a3008, a3040 | 100 (L111) |  |  |
| 31 | `Act31` | 1139–1217 | a3003, a3004, a3007, a3006, a3005, a3008, a3040 | 100 (L109) |  |  |
| 39 | `Act39` | 1218–1239 |  | 100 (L56) |  |  |
| 40 | `Act40` | 1240–1260 | a5210, a5201, a3030 |  |  | never weighted, never called |
| 41 | `Act41` | 1261–1268 |  |  |  | never weighted, never called |
| 42 | `Act42` | 1269–1281 | a5202, a5203 | 400 (L232) |  |  |
| 43 | `Act43` | 1282–1293 |  | 200 (L66), 300 (L72), 600 (L78), 300 (L86), 600 (L90), 400 (L94), 150 (L99), 150 (L239) |  |  |
| 44 | `Act44` | 1294–1302 | a5201 |  |  | never weighted, never called |
| 45 | `Act45` | 1303–1310 |  |  |  | never weighted, never called |
| 46 | `Act46` | 1311–1322 | a3003 |  |  | never weighted, never called |
| 47 | `Act47` | 1323–1334 | a3004 |  |  | never weighted, never called |
| 48 | `Act48` | 1335–1346 | a3069 |  |  | never weighted, never called |
| 49 | `Act49` | 300–316 | a3012 |  |  | never weighted, never called |

#### 🎲 Acts picked in `Kengeki_Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Kengeki01` | 1666–1670 | a3050 | 100 (L1539), 100 (L1581) | a3050, 12 s, soft (L1627) |  |
| 2 | `Kengeki02` | 1671–1675 | a3051 | 100 (L1542) |  |  |
| 3 | `Kengeki03` | 1676–1680 | a3052 |  |  | never weighted, never called |
| 4 | `Kengeki04` | 1681–1685 | a3053 |  |  | never weighted, never called |
| 5 | `Kengeki05` | 1686–1690 | a3055 | 100 (L1556) |  |  |
| 6 | `Kengeki06` | 1691–1695 | a3056 | 100 (L1559) |  |  |
| 7 | `Kengeki07` | 1696–1700 | a3057 |  |  | never weighted, never called |
| 8 | `Kengeki08` | 1701–1705 | a3058 |  |  | never weighted, never called |
| 9 | `Kengeki09` | 1706–1710 | a3060 | 100 (L1514) |  |  |
| 10 | `Kengeki10` | 1711–1715 | a3061 | 100 (L1517) |  |  |
| 11 | `Kengeki11` | 1716–1720 | a3062 | 100 (L1528) |  |  |
| 12 | `Kengeki12` | 1721–1725 | a3063 | 100 (L1523) |  |  |
| 13 | `Kengeki13` | 1726–1730 | a3064 | 100 (L1527), 150 (L1570) | a3064, 12 s, soft (L1625) |  |
| 14 | `Kengeki14` | 1731–1735 | a3065 | 100 (L1490) |  |  |
| 15 | `Kengeki15` | 1736–1740 | a3066 | 100 (L1493) |  |  |
| 16 | `Kengeki16` | 1741–1745 | a3067 | 100 (L1501) |  |  |
| 17 | `Kengeki17` | 1746–1750 | a3068 | 100 (L1499) |  |  |
| 18 | `Kengeki18` | 1751–1755 | a3069 | 100 (L1503) |  |  |
| 19 | `Kengeki19` | 1756–1760 | a3070 |  |  | never weighted, never called |
| 20 | `Kengeki20` | 1761–1765 | a3071 | 200 (L1596) |  |  |
| 21 | `Kengeki21` | 1766–1770 | a3072 | 100 (L1571), 200 (L1600) | a3072, 12 s, soft (L1626) |  |
| 22 | `Kengeki22` | 1771–1775 | a3073 |  |  | never weighted, never called |
| 23 | `Kengeki23` | 1776–1780 | a3075 |  |  | never weighted, never called |
| 24 | `Kengeki24` | 1781–1785 | a3076 | 200 (L1615) |  |  |
| 25 | `Kengeki25` | 1786–1790 | a3077 | 100 (L1580), 200 (L1619) | a3077, 12 s, soft (L1628) |  |
| 26 | `Kengeki26` | 1791–1795 | a3078 |  |  | never weighted, never called |
| 30 | `Kengeki30` | 1796–1800 | a3040 | 100 (L1525), 100 (L1546), 100 (L1563), 50 (L1573), 50 (L1583) |  |  |
| 41 | `Act41` | 1261–1268 |  |  |  | never weighted, never called |
| 42 | `Act42` | 1269–1281 | a5202, a5203 |  |  | never weighted, never called |
| 43 | `Act43` | 1282–1293 |  |  |  | never weighted, never called |
| 44 | `Act44` | 1294–1302 | a5201 |  |  | never weighted, never called |
| 45 | `Act45` | 1303–1310 |  |  |  | never weighted, never called |
| 46 | `NoAction` | 1801–1804 |  | 100 (L1482), 100 (L1485), 100 (L1487), 100 (L1509), 100 (L1511), 100 (L1534), 100 (L1536), 100 (L1551), +11 more |  |  |

#### 📡 Signals from animations

† this script never plays the animation (a common function or another script might).

| SpEffect | Sent by (animation @ s) | Read at | Meaning |
|---|---|---|---|
| 5020 | **no a000_ animation** | interrupt L1387 |  |
| 5021 | **no a000_ animation** | interrupt L1391 |  |
| 5026 | no a000_ animation | observed only |  |
| 5027 | a3001 @3.77, a3002 @2.87, a3009 @1.07, a3021 @0.80, a3022 @1.43, a3023 @1.50, a3024 @1.50, a3025 @2.23, +24 more | interrupt L1396 |  |
| 5028 | a3032 @0.00, a20010 @0.00 | observed only |  |
| 5029 | a3007 @0.03, a3008 @0.03 | observed only |  |
| 5035 | **no a000_ animation** | interrupt L1382 |  |
| 5038 | a8120 @0.00 | observed only |  |
| 200031 | a20015 @0.53 | has L31, has L32, has L384, has L716, has L772, has L1013, has L1077, has L1151, +4 more |  |
| 200200 | a8600 @0.00 | kengeki L1483 | Kengeki: you deflected him, strong, he recoils to his right |
| 200201 | a8601 @0.00 | kengeki L1507 | Kengeki: you deflected him, strong, he recoils to his left |
| 200205 | a8700 @0.00 | kengeki L1532 | Kengeki: you deflected him, weak, right |
| 200206 | a8701 @0.00 | kengeki L1549 | Kengeki: you deflected him, weak, left |
| 200210 | a8401 @0.00 | kengeki L1566 | Kengeki: he deflected you, strong, right |
| 200211 | a8400 @0.00 | kengeki L1576 | Kengeki: he deflected you, strong, left |
| 200215 | a8501 @0.00 | kengeki L1586 | Kengeki: he blocked you (a weak deflect), right |
| 200216 | a8500 @0.00 | kengeki L1605 | Kengeki: he blocked you (a weak deflect), left |
| 3500051 | a20150 @1.00 | interrupt L1402 |  |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 5020 | him | General Purpose for Logic |  | interrupt Interrupt L1387 |
| 5021 | him | General Purpose for Logic |  | interrupt Interrupt L1391 |
| 5026 | him | General Purpose for Logic |  | observed only |
| 5027 | him | General Purpose for Logic |  | interrupt Interrupt L1396 |
| 5028 | him | General Purpose for Logic |  | observed only |
| 5029 | him | General Purpose for Logic |  | observed only |
| 5035 | him | General Purpose for Logic |  | interrupt Interrupt L1382 |
| 5038 | him | General Purpose for Logic |  | observed only |
| 6023 | him | [Behavior] Play the illusion release reaction animation |  | has Interrupt L1402 |
| 107900 | him | Prosthetic hand ninja _ finger whistle _ provocation effect |  | interrupt Interrupt L1407 |
| 109900 | you | Dashing_Refer to Enemy AI | You are dashing | has Activate L234 |
| 110010 | you | Resurrection Technique_Pretending Dead Effect | You are dead and can resurrect | has Activate L55 |
| 110060 | you | Death judgment | You are dead | has Activate L55 |
| 110125 | you | Judgment during PC collapse | You are collapsing | interrupt Interrupt L1400 |
| 200031 | him | Anime ID offset [1] 00_000000 |  | has Activate L31, has Activate L32, has Act03 L384, has Act14 L716, has Act16 L772, has Act27 L1013, has Act30 L1077, has Act31 L1151, +4 more |
| 200200 | him | AI interrupt judgment_played to the right_strong | Kengeki: you deflected him, strong, he recoils to his right | kengeki Kengeki_Activate L1483 |
| 200201 | him | AI interrupt judgment_played to the left_strong | Kengeki: you deflected him, strong, he recoils to his left | kengeki Kengeki_Activate L1507 |
| 200205 | him | AI interrupt judgment_played to the right_weak | Kengeki: you deflected him, weak, right | kengeki Kengeki_Activate L1532 |
| 200206 | him | AI interrupt judgment_played to the left_weak | Kengeki: you deflected him, weak, left | kengeki Kengeki_Activate L1549 |
| 200210 | him | AI interrupt judgment_played to the right_strong | Kengeki: he deflected you, strong, right | kengeki Kengeki_Activate L1566 |
| 200211 | him | AI interrupt judgment_played to the left_strong | Kengeki: he deflected you, strong, left | kengeki Kengeki_Activate L1576 |
| 200215 | him | AI interrupt judgment_played to the right_weak | Kengeki: he blocked you (a weak deflect), right | kengeki Kengeki_Activate L1586 |
| 200216 | him | AI interrupt judgment_played to the left_weak | Kengeki: he blocked you (a weak deflect), left | kengeki Kengeki_Activate L1605 |
| 3500051 | him | [NTC] Haunting Monk_Phantom Release_Interrupt Attack Timing |  | interrupt Interrupt L1402 |

### 📜 `500000_logic.lua`

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Main` | 3–27 |
| `Interrupt` | 28–53 |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 110015 | you | Resurrection Technique_HP Half Recovery | You just resurrected | interrupt Interrupt L36, interrupt Interrupt L45 |
| 110060 | you | Death judgment | You are dead | interrupt Interrupt L31, interrupt Interrupt L41 |
| 200002 | him | AI status_combat alert | AI state: alerted | has Main L12, has Main L16, has Main L20 |
| 200004 | him | AI State_Discovery / Combat | AI state: in combat | has Main L11, has Main L15, has Main L19 |

### 🔢 Slots: `500000_battle.lua`, `500000_logic.lua`

One table for these scripts: one enemy runs them all, and they share its AI's slots.

#### 🔢 Number slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 0 | 1 in 500000_battle Kengeki_Activate L1491, 0 in 500000_battle Kengeki_Activate L1494, 1 in 500000_battle Kengeki_Activate L1515, 0 in 500000_battle Kengeki_Activate L1518, 1 in 500000_battle Kengeki_Activate L1540, 0 in 500000_battle Kengeki_Activate L1543, 1 in 500000_battle Kengeki_Activate L1557, 0 in 500000_battle Kengeki_Activate L1560, +4 more | 500000_battle Kengeki_Activate L1489, 500000_battle Kengeki_Activate L1513, 500000_battle Kengeki_Activate L1538, 500000_battle Kengeki_Activate L1555 |  |
| 1 | 0 in 500000_battle Interrupt L1397, ai:GetNumber(1) + 1 in 500000_battle Kengeki_Activate L1496, 0 in 500000_battle Kengeki_Activate L1505, ai:GetNumber(1) + 1 in 500000_battle Kengeki_Activate L1520, 0 in 500000_battle Kengeki_Activate L1530, ai:GetNumber(1) + 1 in 500000_battle Kengeki_Activate L1598, 0 in 500000_battle Kengeki_Activate L1602, ai:GetNumber(1) + 1 in 500000_battle Kengeki_Activate L1617, +1 more | 500000_battle Kengeki_Activate L1488, 500000_battle Kengeki_Activate L1496, 500000_battle Kengeki_Activate L1512, 500000_battle Kengeki_Activate L1520, 500000_battle Kengeki_Activate L1595, 500000_battle Kengeki_Activate L1598, 500000_battle Kengeki_Activate L1614, 500000_battle Kengeki_Activate L1617 |  |
| 2 | 1 in 500000_battle Act01 L337, 2 in 500000_battle Act02 L366, 3 in 500000_battle Act03 L446, 4 in 500000_battle Act04 L471, 5 in 500000_battle Act05 L500, 6 in 500000_battle Act06 L525, 7 in 500000_battle Act07 L554, 8 in 500000_battle Act08 L579, +24 more | 500000_battle Activate L33, 500000_battle Act01 L322, 500000_battle Act02 L348, 500000_battle Act03 L385, 500000_battle Act04 L456, 500000_battle Act05 L482, 500000_battle Act06 L510, 500000_battle Act07 L536, +15 more |  |
| 3 | 1 in 500000_battle Act27 L1031 | 500000_battle Activate L105 |  |
| 5 | 1 in 500000_battle Act01 L338, 1 in 500000_battle Act02 L367, 1 in 500000_battle Act04 L472, 1 in 500000_battle Act06 L526, 1 in 500000_battle Act13 L699, 1 in 500000_battle Act14 L736, 1 in 500000_battle Act23 L955, 1 in 500000_battle Act24 L977, +1 more | never read |  |
| 11 | 0 in 500000_battle Activate L35, 1 in 500000_battle Act46 L1318, 1 in 500000_battle Act47 L1330, 1 in 500000_battle Act48 L1342 | never read |  |
| 12 | 1 in 500000_battle Interrupt L1408 | never read |  |

#### ⏱️ Timers

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 0 | 70 s in 500000_battle Act16 L783 | 500000_battle Activate L100, 500000_battle Kengeki_Activate L1587, 500000_battle Kengeki_Activate L1606 |  |
| 2 | 50 s in 500000_battle Act22 L925 | 500000_battle Activate L102 |  |
| 3 | 6 s in 500000_battle Damaged L1453 | never read |  |

#### 🏷️ Named slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| `Dist_BackStep` | 0 in 500000_battle Activate L10, 5 in shared common_func_FDP Init_Pseudo_Global L166 | shared after_attack_act Activate L37, shared after_attack_act Activate L43, shared after_attack_act Activate L46 |  |
| `Dist_SideStep` | 0 in 500000_battle Activate L9, 5 in shared common_func_FDP Init_Pseudo_Global L165 | shared after_attack_act Activate L39, shared after_attack_act Activate L47 |  |
| `IsHU2` | ai:HasSpecialEffectId(TARGET_SELF, 200031) in 500000_battle Activate L32 | never read |  |
| `TargetDeadFlag` | 0 in 500000_logic Main L23, 1 in 500000_logic Interrupt L32, 0 in 500000_logic Interrupt L37 | never read |  |
| `targetDeadFlag` | 1 in 500000_logic Interrupt L42, 0 in 500000_logic Interrupt L46, 1 in shared table_ai_common InterruptTableLogic_Common L164 | never read |  |

<!-- /bossai:generated -->
