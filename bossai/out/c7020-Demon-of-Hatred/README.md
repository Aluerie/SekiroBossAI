# 😈 c7020: Demon of Hatred

Chart and per-move notes: [Demon of Hatred](../../../docs/Demon%20of%20Hatred.md).

| File | What |
|---|---|
| `702000_battle.lua` | Picks his moves: `Goal.Activate`, `Kengeki_Activate`, `Interrupt`, `Parry`, `Damaged` |
| `702000_logic.lua` | Target and state handling, the Finger Whistle |
| `attacks.csv`, `timeline.txt`, `speffects.txt`, `events.txt` | Attack data, animation timelines, SpEffect names, map events |

## 🧠 How his AI works

- **One placement.** m11 (Ashina Outskirts), entity 1100900, think and NpcParam 70200000: three bars, 3195 HP, 1050 posture, 30/s regeneration (×0.6, ×0.3, ×0.1 below 80/60/40% HP). The other NpcParam rows (70200001/2, 70209xxx) aren't placed; 70200001 starts with 3702002 (HU2) where 70200000 has 3702001 (HU1).
- **Bars as states.** Every phase is a permanent SpEffect (`effectEndurance` −1):
  - **First bar: 3702001** (HU1, a starting SpEffect). L65–L147.
  - **Transformation: A31** (`a20001`) at L57 when 3702001 is still on and `GetNinsatsuNum() == 2`. `a20001` sends 3702050 (HU後状態), refills his HP (300610) and makes him take no damage for 10 s. After it the script no longer sees 3702001 (it needs that, or A31 would repeat); what clears it isn't in these files.
  - **Second bar, opener: no 5020** (L149–L167). 5020 comes from `a3048` at 0.13 s (A34, the fire breath) or `a3008` (A4, never picked). Until then he picks only A10, A22, A24, A29 and A34, and the cut-through sweep's 5033 goes straight into `a3048`.
  - **Second bar: 5020** (L168–L253).
  - **Third bar, opener: 3702005 without 5021** (L254–L261). Event 11105912 sets 3702005 when one bar is left and swaps his HP/posture totals from 277020/277021 (HU1) to 277022/277023 (HU2). 5021 comes from `a3036` at 2.07 s, so his first pick is A12 (the fire ring).
  - **Third bar: 5021** (L262–L365).
- **Opener: 5022.** Without 5022 he picks A45 (`a3056`, L55 and again at L63), which sends 5022 at 0.03 s. On the first meeting event 11105923 sets 5022 itself, so A45 only opens later attempts.
- **Close-attack count: slot 4.** It starts at 0. A1, A2 and A8 add 1 (when their first animation starts), A19 adds 2; A10, A29 and A36 set it back to 1. It multiplies A10, A29, A36 and, on the second bar at 3–5 m, A22. So before his first close attack those are 0, and the longer he stays in close range the more he cuts through or leaps away.
- **15 s lock: timer 3.** Set by A7 (never picked), A10, A17, A29, A36 and by the interrupts that go into `a3025`. While it runs, his rushing attacks from 10–25 m (A1, A3, A5, A6, A8, A9) are left out of the roll, and `a3011`, `a3032` and `a3033` don't chain into `a3025`.
- **Fire-ring window: timer 5.** A12 sets it to 20 s when `a3036` succeeds. While it runs, A14, A29 and A34–A37 are 0 (L381), A9 and A3 come in at 25 m and beyond, and 5033 (`a3025` at 3.00 s) turns into `a3026` within 45 m. Only the third bar weights A12.
- **Timer 6** (20 s) limits the `a3019` follow-up of `a3001` and the second and third hits of A41. Timer 4 (50 s, A14/A37) is never read.
- **By his feet: 3702085** on you, a 0.3 s SpEffect (it comes from his starting 3702080/3702081, foot checks). It weights A19 (foot stomps).
- **Space checks** (L366–L380): A10 needs 15 m in front, A22 15 m to one front side, A23 1 m to a side, A29 15 m behind, A25 1 m behind.
- **Kengeki** answers 200300/200301 (`a8602`/`a8603`), 200205/200206 (`a8700`/`a8701`) and anything else with `NoAction` at 100: he never counters a deflect. Kengeki01/02/10/11 (`a3052`, `a3092`, `a3056`, `a3093`) are never picked. `Kengeki_Activate` also returns nothing, so `Activate` goes on into the normal roll after it.
- **Parry** (L1280) answers your attacks with `a3100`/`a3101`, which he doesn't have: he never blocks or deflects.
- **Damaged** (L1306): a backstep (`a5201`) whenever there are 15 m of room behind him.
- **Interrupts** (L1171, only while in combat, 200004, which he starts with): see the chart. `ai:Replanning()` ends the current action, which cuts the rest of a combo: on the first two bars A11 stops after its first sweep within 6 m (5028) and after its second within 10 m (5029); A5 stops after `a3010` within 3 m (5027).
- **Logic script.** Smoke (220010) clears his target; Divine Abduction (107710) re-plans; the Finger Whistle (230541, from his reaction `a20170`) counts in slot 9, and from the third time he cuts the reaction short with `a20003`. You dying (110060) makes him walk to you; you resurrecting (110015) makes him wait.
- **Dead or unused:** Act04, 07, 14, 15, 16, 18, 25, 27, 30, 33, 38, 39, 42 are never weighted. `a100_` animations exist but nothing gives him 200031. 5037/5038/3702040 are sent but nothing reacts to them. Act32's slot 10 is 0 or 1 (A23 sets it), never 2.

## 🗺️ Map events

From `events.txt` (`m11_00_00_00`; `m11_00_70_10` repeats them):

- **First meeting.** 11105910: until both you and he are in area 1102910, he is immortal, takes no HP or posture damage (300320/300330) and has a short sight (3702006), on team 28, with AI command 10 (A40/A41/A43/A44 by distance) and another character (entity 1105405, `c1700_0007` in the map: the Interior Ministry soldiers he fights before you reach him) set to target him. 11105923: once that character is drawn, command 20 (A32, `a20010`); when you come within 20 m or hit him, the protections and the command are cleared, his team becomes 6 (enemy), and, on the first meeting only (flag 11100901 still off), he gets 5022. Entering area 1102910 sets 11100901 and 11105901 and shows his health bar; 11105924 then clears the protections too.
- **Bars.** 11105912: two bars left sets flag 11105902; one bar left sets 3702005 and the HU2 HP/posture totals. 11105920: event message 10 from him (`a13700`) turns his immortality off. 11105921: after the transformation (3702050), at zero bars with message 10 from you, EzState commands 20200 on him and 710207 on you (the final deathblow). 11105922: his message 20 → EzState 21000. 11105900: defeat when he dies or sends message 30.
- **Camera.** 11105970–11105972 switch the camera while he is in a big jump (3702070), a jumping low attack (3702071), or rearing up (3702072) with you within 7.5 m.

<!-- bossai:generated -->

## 🧾 Reference

Generated by `python -m bossai` from the scripts and animations; it is rewritten on every run. Line numbers are the scripts' in this folder. The Meaning column comes from `bossai/glossary.csv`: add a line there to explain a SpEffect or slot for every boss. **Bold** marks something that can't work as written.

An animation marked like `a3001 (≤3.3 m, in front)` is an attack with more to come after it: it only goes on if it hit you or, as it ends, you are within that distance and in front of him. Otherwise the act ends there and he picks again. The distance is what the script writes with his collision radius (NpcParam `hitRadius`) already subtracted, the way it does (`3.8 - ai:GetMapHitRadius(TARGET_SELF)`); `r` stays where his rows disagree on it. See "Combos that stop early" in `bossai/README.md`.

### 📜 `702000_battle.lua`

Plays animation group `a000_`.

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Initialize` | 4–6 |
| `Activate` | 7–479 |
| `Interrupt` | 1171–1279 |
| `Parry` | 1280–1305 |
| `Damaged` | 1306–1315 |
| `Kengeki_Activate` | 1316–1362 |
| `NoAction` | 1385–1388 |
| `ActAfter_AdjustSpace` | 1389–1391 |
| `Update` | 1392–1395 |
| `Terminate` | 1396–1398 |
| `Activate`: weights start | 35 |
| `Activate`: cooldowns start | 389 |
| `Activate`: act table start | 432 |
| `Kengeki_Activate`: weights start | 1329 |
| `Kengeki_Activate`: act table start | 1354 |

#### 🎲 Acts picked in `Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Act01` | 480–502 | a3000 (in front), a3001 (in front), a3002 (in front), a3092 | 30 (L82), 20 (L91), 20 (L100), 150 (L109), 30 (L118), 20 (L188), 20 (L197), 20 (L206), +6 more | a3000, 20 s, soft (L389) |  |
| 2 | `Act02` | 503–520 | a3005 (≤5.2 m, in front), a3006 | 310 (L119), 70 (L130), 330 (L225), 70 (L236), 180 (L336), 50 (L348) | a3005, 15 s, soft (L390) |  |
| 3 | `Act03` | 521–536 | a3007 | 300 (L68), 300 (L75), 300 (L83), 210 (L92), 260 (L101), 500 (L265), 500 (L275), 500 (L285), +1 more | a3007, 20 s, soft (L391) |  |
| 4 | `Act04` | 537–555 | a3008 |  | a3008, 15 s, soft (L392) | never weighted, never called |
| 5 | `Act05` | 556–574 | a3010 (≤8.2 m, in front), a3011 | 20 (L84), 20 (L93), 20 (L102), 450 (L110), 30 (L120), 20 (L189), 20 (L198), 20 (L207), +6 more | a3010, 20 s, soft (L393) |  |
| 6 | `Act06` | 575–593 | a3015 (≤7.3 m, in front), a3016 | 150 (L85), 150 (L94), 120 (L103), 50 (L111), 180 (L190), 180 (L199), 120 (L208), 50 (L217), +3 more | a3015, 20 s, soft (L394) |  |
| 7 | `Act07` | 594–610 | a3018 |  | a3018, 10 s, soft (L395) | never weighted, never called |
| 8 | `Act08` | 611–626 | a3019 | 130 (L104), 350 (L112), 30 (L121), 130 (L131), 150 (L141), 130 (L209), 400 (L218), 30 (L227), +7 more | a3019, 25 s, soft (L396) |  |
| 9 | `Act09` | 627–642 | a3023 | 350 (L191), 230 (L200), 260 (L210), 300 (L264), 500 (L274), 500 (L284), 250 (L294), 500 (L296), +2 more | a3023, 20 s, soft (L397) |  |
| 10 | `Act10` | 643–650 | a3025 | 200 * ai:GetNumber(4) (L122), 200 * ai:GetNumber(4) (L132), 250 * ai:GetNumber(4) (L142), 499 (L156), 499 (L162), 200 * ai:GetNumber(4) (L228), 150 * ai:GetNumber(4) (L238), 200 * ai:GetNumber(4) (L248), +3 more | a3025, 20 s, soft (L398); a3026, 10 s, soft (L399) | also cools down after a3026 (`Interrupt`); set to 0 at L367 |
| 11 | `Act11` | 651–668 | a3032 (in front), a3033 (in front), a3034 | 10 (L70), 100 (L77), 300 (L87), 300 (L96), 300 (L106), 5 (L169), 5 (L175), 10 (L181), +9 more | a3032, 20 s, soft (L400) |  |
| 12 | `Act12` | 669–692 | a5201, a3036 | 100 (L256), 50 (L258), 150 (L310), 180 (L321), 200 (L328) | a3036, 40 s, soft (L401) | alone in its roll at L256, so its soft cooldown can't hold it back there |
| 13 | `Act13` | 693–708 | a3037 | 10 (L71), 50 (L78), 200 (L88), 200 (L97), 150 (L107), 5 (L170), 5 (L176), 10 (L182), +9 more | a3037, 15 s, soft (L402) |  |
| 14 | `Act14` | 709–723 | a3038 |  | a3038, 50 s, soft (L403); a3042, 50 s, soft (L404) | never weighted, never called; also cools down after a3042 (`Act37`); hard while timer 5 runs (L381; 20 s in Act12); set to 0 at L382 |
| 15 | `Act15` | 724–729 | a3040 |  | a3040, 10 s, soft (L405) | never weighted, never called |
| 16 | `Act16` | 730–735 | a3041 |  | a3041, 10 s, soft (L406) | never weighted, never called |
| 17 | `Act17` | 736–742 | a3047 | 200 (L133), 150 (L143), 150 (L239), 150 (L249) | a3047, 15 s, soft (L407) |  |
| 18 | `Act18` | 743–748 | a3045 |  | a3045, 10 s, soft (L408) | never weighted, never called |
| 19 | `Act19` | 749–754 | a3046 | 200 (L116), 200 (L128), 300 (L139), 200 (L222), 200 (L234), 200 (L245), 100 (L333), 100 (L346), +1 more | a3046, 30 s, soft (L409) |  |
| 21 | `Act21` | 755–762 |  | 1 (L49), 100 (L52), 1 (L60) |  |  |
| 22 | `Act22` | 763–785 | a5202, a5203 | 500 (L61), 50 (L123), 100 (L134), 150 (L144), 400 (L157), 400 (L163), 30 * ai:GetNumber(4) (L229), 50 (L240), +5 more | a5202, 10 s, soft (L410); a5203, 10 s, soft (L411) | set to 0 at L370 |
| 23 | `Act23` | 786–814 |  | 50 (L35) |  | set to 0 at L373 |
| 24 | `Act24` | 815–824 | a5201 | 1 (L62), 150 (L113), 150 (L124), 200 (L135), 150 (L145), 999 (L153), 100 (L158), 100 (L164), +9 more | a5201, 20 s, soft (L412); a5211, 10 s, soft (L413); a5202, 5 s, soft (L414); a5203, 5 s, soft (L415) | also cools down after a5211 (`Act29`); also cools down after a5202 (`Act22`); also cools down after a5203 (`Act22`) |
| 25 | `Act25` | 825–834 |  |  |  | never weighted, never called; set to 0 at L379 |
| 26 | `Act26` | 835–840 |  | 100 (L36) |  |  |
| 27 | `Act27` | 841–872 |  |  |  | never weighted, never called |
| 28 | `Act28` | 873–903 |  | 100 (L50) |  |  |
| 29 | `Act29` | 904–915 | a5211 | 150 * ai:GetNumber(4) (L125), 150 * ai:GetNumber(4) (L136), 150 * ai:GetNumber(4) (L146), 500 (L159), 500 (L165), 150 * ai:GetNumber(4) (L231), 150 * ai:GetNumber(4) (L242), 150 * ai:GetNumber(4) (L252), +3 more | a5201, 10 s, soft (L416); a5211, 20 s, soft (L417); a5202, 5 s, soft (L418); a5203, 5 s, soft (L419) | also cools down after a5201 (`Act12`, `Act24`, `Act30`, `Act37`, `Act45`, `Damaged`); also cools down after a5202 (`Act22`); also cools down after a5203 (`Act22`); hard while timer 5 runs (L381; 20 s in Act12); set to 0 at L376, L383 |
| 30 | `Act30` | 916–944 | a5201 |  |  | never weighted, never called |
| 31 | `Act31` | 945–950 | a20001 | 100 (L58) |  |  |
| 32 | `Act32` | 951–973 | a20010 | 100 (L46) |  |  |
| 33 | `Act33` | 974–982 | a3036, a3037 |  | a3036, 25 s, soft (L420) | never weighted, never called |
| 34 | `Act34` | 983–991 | a3048 | 100 (L151), 1 (L154), 1 (L160), 1 (L166), 490 (L171), 240 (L177), 200 (L183), 240 (L269), +2 more | a3048, 20 s, soft (L421) | hard while timer 5 runs (L381; 20 s in Act12); alone in its roll at L151, so its soft cooldown can't hold it back there; set to 0 at L384 |
| 35 | `Act35` | 992–1010 | a3049 | 680 (L72), 550 (L79), 100 (L172), 100 (L178), 450 (L184), 250 (L270), 350 (L280), 430 (L290), +1 more | a3049, 15 s, soft (L422) | hard while timer 5 runs (L381; 20 s in Act12); set to 0 at L385 |
| 36 | `Act36` | 1011–1027 | a3044 | 200 (L329), 150 * ai:GetNumber(4) (L341), 150 * ai:GetNumber(4) (L352), 300 * ai:GetNumber(4) (L362) | a3044, 30 s, soft (L423); a3036, 30 s, soft (L424) | also cools down after a3036 (`Act12`, `Act33`); hard while timer 5 runs (L381; 20 s in Act12); set to 0 at L386 |
| 37 | `Act37` | 1028–1043 | a5201, a3042 | 400 (L173), 650 (L179), 80 (L185), 500 (L271), 400 (L281), 200 (L291) | a3038, 30 s, soft (L425); a3042, 30 s, soft (L426) | also cools down after a3038 (`Act14`); hard while timer 5 runs (L381; 20 s in Act12); set to 0 at L387 |
| 38 | `Act38` | 1044–1062 | a3044 (≤5 m, in front), a3005 (≤8 m, in front), a3006 |  |  | never weighted, never called |
| 39 | `Act39` | 1063–1080 | a3044 (≤5 m, in front), a3046 |  |  | never weighted, never called |
| 40 | `Act40` | 1081–1096 | a3019 | 100 (L42) | a3019, 5 s, soft (L427) |  |
| 41 | `Act41` | 1097–1114 | a3032 (in front), a3033 (in front), a3034 | 100 (L39) | a3032, 5 s, soft (L428) |  |
| 42 | `Act42` | 1115–1128 | a3037 |  | a3037, 5 s, soft (L429) | never weighted, never called |
| 43 | `Act43` | 1129–1147 | a3010 (≤8.2 m, in front), a3011 | 100 (L40) | a3010, 5 s, soft (L430) |  |
| 44 | `Act44` | 1148–1155 | a3046 | 100 (L43) | a3046, 5 s, soft (L431) |  |
| 45 | `Act45` | 1156–1170 | a5201, a3056 | 100 (L56), 100 (L64) |  |  |

#### 🎲 Acts picked in `Kengeki_Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Kengeki01` | 1363–1368 | a3052 |  |  | never weighted, never called |
| 2 | `Kengeki02` | 1369–1374 | a3092 |  |  | never weighted, never called |
| 10 | `Kengeki10` | 1375–1379 | a3056 |  |  | never weighted, never called |
| 11 | `Kengeki11` | 1380–1384 | a3093 |  |  | never weighted, never called |
| 50 | `NoAction` | 1385–1388 |  | 100 (L1329), 100 (L1331), 100 (L1335), 100 (L1337), 100 (L1341), 100 (L1343), 100 (L1347), 100 (L1349), +1 more |  |  |

#### 📡 Signals from animations

† this script never plays the animation (a common function or another script might).

| SpEffect | Sent by (animation @ s) | Read at | Meaning |
|---|---|---|---|
| 5020 | a3008 @0.43, a3048 @0.13 | has L149, has L1256 |  |
| 5021 | a3036 @2.07 | has L254 |  |
| 5022 | a3056 @0.03 | has L55, has L63 |  |
| 5025 | a3000 @1.40, a20010 @0.00, a21001 @0.00 | has L962, interrupt L1182 |  |
| 5026 | a3001 @2.50 | interrupt L1189 |  |
| 5027 | a3010 @3.63 | interrupt L1196 |  |
| 5028 | a3032 @1.87 | interrupt L1205 |  |
| 5029 | a3033 @1.17 | interrupt L1212 |  |
| 5032 | a3005 @1.30 | interrupt L1219 |  |
| 5033 | a3025 @3.00 | interrupt L1239 |  |
| 5034 | a3049 @2.80 | interrupt L1221 |  |
| 5035 | a3039 @0.67 | interrupt L1230 |  |
| 5036 | a3011 @2.00 | interrupt L1198 |  |
| 200205 | a8700 @0.00 | kengeki L1339 | Kengeki: you deflected him, weak, right |
| 200206 | a8701 @0.00 | kengeki L1345 | Kengeki: you deflected him, weak, left |
| 200300 | a8602 @0.00 | kengeki L1327 |  |
| 200301 | a8603 @0.00 | kengeki L1333 |  |
| 3702040 | a8020 @1.03 | observed only |  |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 5020 | him | General Purpose for Logic |  | has Activate L149, has Interrupt L1256 |
| 5021 | him | General Purpose for Logic |  | has Activate L254 |
| 5022 | him | General Purpose for Logic |  | has Activate L55, has Activate L63 |
| 5025 | him | General Purpose for Logic |  | has Act32 L962, interrupt Interrupt L1182 |
| 5026 | him | General Purpose for Logic |  | interrupt Interrupt L1189 |
| 5027 | ? | General Purpose for Logic |  | interrupt Interrupt L1196 |
| 5028 | him | General Purpose for Logic |  | interrupt Interrupt L1205 |
| 5029 | him | General Purpose for Logic |  | interrupt Interrupt L1212 |
| 5032 | him | General Purpose for Logic |  | interrupt Interrupt L1219 |
| 5033 | him | General Purpose for Logic |  | interrupt Interrupt L1239 |
| 5034 | him | General Purpose for Logic |  | interrupt Interrupt L1221 |
| 5035 | him | General Purpose for Logic |  | interrupt Interrupt L1230 |
| 5036 | him | General Purpose for Logic |  | interrupt Interrupt L1198 |
| 107900 | him | Prosthetic hand ninja _ finger whistle _ provocation effect |  | observed only |
| 109012 | you | Crouching |  | has Parry L1286 |
| 109250 | you | Wire stealth |  | has Activate L34 |
| 109970 | you | Enemy AI reference_Push | Your attack is a thrust | has Parry L1288, has Parry L1294 |
| 110010 | you | Resurrection Technique_Pretending Dead Effect | You are dead and can resurrect | has Activate L47 |
| 110060 | you | Death judgment | You are dead | has Activate L47 |
| 200004 | him | AI State_Discovery / Combat | AI state: in combat | has Interrupt L1178 |
| 200205 | him | AI interrupt judgment_played to the right_weak | Kengeki: you deflected him, weak, right | kengeki Kengeki_Activate L1339 |
| 200206 | him | AI interrupt judgment_played to the left_weak | Kengeki: you deflected him, weak, left | kengeki Kengeki_Activate L1345 |
| 200300 | him | AI interrupt judgment_played to the right_special_strong |  | kengeki Kengeki_Activate L1327 |
| 200301 | him | AI interrupt judgment_played to the left_special_strong |  | kengeki Kengeki_Activate L1333 |
| 3702001 | him | [NTC] Buddhist demon HU1 for state |  | has Activate L57, has Activate L65, has Act01 L496, has Interrupt L1199, has Interrupt L1247 |
| 3702002 | him | [NTC] Buddhist demon HU2 for state |  | observed only |
| 3702005 | him | [NTC] For judgment after the second killing of the Buddhist demon Shinobi |  | has Activate L148, has Interrupt L1206, has Interrupt L1213, has Interrupt L1230, has Interrupt L1260 |
| 3702040 | him | [NTC] For attack judgment from Buddhist demon reaction |  | observed only |
| 3702085 | you | [NTC] Buddhist demon _For determining the vicinity of your feet _ PC side |  | has Activate L115, has Activate L127, has Activate L138, has Activate L221, has Activate L233, has Activate L244, has Activate L332, has Activate L345, +1 more |

### 📜 `702000_logic.lua`

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Main` | 3–19 |
| `Interrupt` | 20–45 |
| `YubibueInterruptTiming` | 46–54 |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 107710 | him | Divine Abduction - AI Sound |  | interrupt Interrupt L26 |
| 107900 | him | Prosthetic hand ninja _ finger whistle _ provocation effect |  | observed only |
| 110015 | you | Resurrection Technique_HP Half Recovery | You just resurrected | interrupt Interrupt L36 |
| 110060 | you | Death judgment | You are dead | interrupt Interrupt L31 |
| 220010 | him | Enemy reaction playback _ blinding (blood smoke) | He is blinded (smoke) | interrupt Interrupt L23 |
| 230541 | him | Malcontent - Apparition Madness Cancel |  | interrupt Interrupt L29 |

### 🔢 Slots: `702000_battle.lua`, `702000_logic.lua`

One table for these scripts: one enemy runs them all, and they share its AI's slots.

#### 🔢 Number slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 1 | 1 in 702000_battle Act15 L725, 0 in 702000_battle Act16 L731 | never read |  |
| 2 | ai:GetNumber(2) + 1 in 702000_battle Kengeki01 L1366, ai:GetNumber(2) + 1 in 702000_battle Kengeki02 L1372 | 702000_battle Kengeki01 L1366, 702000_battle Kengeki02 L1372 |  |
| 4 | ai:GetNumber(4) + 1 in 702000_battle Act01 L493, ai:GetNumber(4) + 1 in 702000_battle Act02 L515, ai:GetNumber(4) + 1 in 702000_battle Act08 L622, 1 in 702000_battle Act10 L645, ai:GetNumber(4) + 2 in 702000_battle Act19 L750, 1 in 702000_battle Act29 L910, 1 in 702000_battle Act36 L1022 | 702000_battle Activate L122, 702000_battle Activate L125, 702000_battle Activate L132, 702000_battle Activate L136, 702000_battle Activate L142, 702000_battle Activate L146, 702000_battle Activate L228, 702000_battle Activate L229, +18 more |  |
| 9 | ai:GetNumber(9) + 1 in 702000_logic YubibueInterruptTiming L52 | 702000_logic YubibueInterruptTiming L47, 702000_logic YubibueInterruptTiming L52 |  |
| 10 | right in 702000_battle Act23 L809, right in 702000_battle Act27 L857, right in 702000_battle Act27 L867 | 702000_battle Act32 L961, 702000_battle Act32 L967 |  |

#### ⏱️ Timers

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 3 | 15 s in 702000_battle Act07 L605, 15 s in 702000_battle Act10 L646, 15 s in 702000_battle Act17 L738, 15 s in 702000_battle Act29 L911, 15 s in 702000_battle Act36 L1023, 15 s in 702000_battle Interrupt L1203, 15 s in 702000_battle Interrupt L1208, 15 s in 702000_battle Interrupt L1215 | 702000_battle Activate L67, 702000_battle Activate L74, 702000_battle Activate L81, 702000_battle Activate L90, 702000_battle Activate L99, 702000_battle Activate L187, 702000_battle Activate L196, 702000_battle Activate L205, +6 more |  |
| 4 | 50 s in 702000_battle Act14 L719, 50 s in 702000_battle Act37 L1039 | never read |  |
| 5 | 20 s in 702000_battle Act12 L688 | 702000_battle Activate L263, 702000_battle Activate L273, 702000_battle Activate L283, 702000_battle Activate L295, 702000_battle Activate L381, 702000_battle Interrupt L1240 |  |
| 6 | 20 s in 702000_battle Act08 L622, 20 s in 702000_battle Act41 L1108, 20 s in 702000_battle Interrupt L1192 | 702000_battle Act41 L1107, 702000_battle Interrupt L1190 |  |

#### 🏷️ Named slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| `TargetDeadFlag` | 0 in 702000_logic Interrupt L37 | never read |  |
| `firstSpRead` | 1 in 702000_logic Main L15 | 702000_logic Main L13 |  |
| `maxSp` | ai:GetSp(TARGET_SELF) in 702000_logic Main L14 | never read |  |
| `targetDeadFlag` | 1 in 702000_logic Interrupt L32, 1 in shared table_ai_common InterruptTableLogic_Common L164 | never read |  |

<!-- /bossai:generated -->
