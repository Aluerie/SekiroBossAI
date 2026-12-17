# 🙈 c1260: Folding Screen Monkeys

Chart and per-move notes: [Folding Screen Monkeys](../../../docs/Folding%20Screen%20Monkeys.md). Extracted with `python -m bossai c1260`: the model's anibnd holds no TAE, so the animations come from c1250 (the ordinary monkey); the four play group `a400_` (200034). Model c1000, named after the health bar dummy, is the game's generic dummy, not these.

| File | What |
|---|---|
| `126000_battle.lua` | Their moves: `Goal.Activate`, `Interrupt`, and `Act17`, the flee table (L439–L1497) |
| `126000_logic.lua` | First-sight reactions, resting idles, and the senses-reset interrupt |
| `011000_*.lua` | "Do nothing" (`NanimoShinai`): think row 12600092, which nothing uses here |
| `attacks.csv`, `timeline.txt`, `speffects.txt`, `events.txt` | Attack data, animation timelines, SpEffect names, map events |

## 🧠 How their AI works

- **Four monkeys, one script, different senses.** All run `126000`; their think rows differ in senses (NpcThinkParam) and their NpcParam rows give each a marker SpEffect. Seeing (2000801, 12600000, 5020): sight 70 m at 100° either side, deaf. Hearing (2000802, 12600010, 5021): hearing 30 m, sight 45 m at 45°; map event 12005838 swaps it to 12600011 (deaf, sight 15° up and down) while it is in area 2002830. Speaking (2000803, 12600020, 5022): sight 50 m at 35°, deaf. Invisible (2000804, 12600030, 5023): sight 180 m all round and smell 200 m, so it always knows where you are; 3126040 hides it.
- **Logic first.** `126000_logic` runs before the battle goal: resting idles when not alerted (`a20013` for Hearing in 2002830, `a20006` for Seeing in 2002880, or 2002870 once flag 62000705 is set), then the first-sight reaction (`a20005`, `a20010`, `a20015`) when it enters battle or find state with "FirstSight" at 0, which goes back to 0 when it calms down. Seeing and Hearing turn toward you in caution state. Slots 0 and 1 (walk to 2002859/2002869/2002898) are only ever set to 0, so those branches are dead. The `5022` + `5025` branch (`a20016`) is dead too: no `a400_` animation sends 5025.
- **Activate.** The Invisible monkey in combat waits (A26) while you have 3126070, else stays near you (A16). For the others, everything at 1 m or more goes to A17; the ladder below it (distance tiers from 15 m down, attacks A1–A8) sits inside `distanceEnemy < 1` (L35) and can't run past the first branches, so their attacks are mostly unreachable. Within 1 m: your death and resurrection reactions, A7/A10–A15 at 80% right after you get up (`TorimakiAct(…, 0, 80)`), A7/A27 with no path to you, a back-off to 6 m in a crowd role (`doAdmirer` is 1 on all four), A21 if you are behind, else A24 1000, A17 100, A22 10, A23 1.
- **A17, the flee table.** It maps (its region, your region, its marker 5020/5021/5022) to a point and runs there (`SetEventMoveTarget`, timer 0 = 7 s). L444–L715 use regions 99028xx and 9902450–9902453, which no event here names (most likely an earlier layout); L716–L1466 use the m20 regions 2002551–2002881. The most common points are 2002898 (54 entries), 2002869 (37), 2002859 (29). At the point (within 0.7 m) it waits while you are within 60° in front, turns to you otherwise, and clears its targets once 7 s pass without seeing you (`timerRestart`).
- **Interrupt** (battle state only): 5026 (set by map events) and 3126000 clear its targets and re-plan; 3126070 on you plus 5023 re-plans the Invisible monkey; the observe area (25 m, 90°, set at first sight) re-plans. It calls `self.Damaged` on damage, which the script never defines, like the Armored Warrior's. The 5025 + 3125000 branch (`a3008`) is dead: nothing in `a400_` sends 5025, and 3125000 belongs to the Yasha ape's kin.

## 🗺️ Map events

From `events.txt` (`m20_00_00_00`; `m20_00_12_60` repeats them):

- **12005810:** the health bar (dummy 2000800, name 901260) shows once any of the four reaches AI state 3. **12005800:** the fight is won when the dummy's HP is 0 or all four are dead; it also kills nine ordinary monkeys (c1250, think 12500099, entities 2000805–2000814).
- **12005870, the howl.** When Speaking has 5022 and 5027 (`a20015`, 0.80 s to 11.13 s), Seeing and Hearing are switched to think row 12600052 (sight 180 m all round, smell 200 m) for 1 s, then back; it waits for Speaking to drop to AI state 2 or 0 before it can fire again.
- **12005860, Hearing stunned.** When Hearing is in area 2002553, not mid-jump (3126060), and ObjAct 12000825 is used, 2.8 s later it plays `a20011`, then `a21000` for 8 s and `a20012` (the `a400_` versions keep its senses at 0). **12005865:** Hearing at rest in 2002830 plays `a20013`.
- **12005855 / 12005858, Seeing calms down.** After ObjAct 12000810 (and 10 s: a map sound stops, SFX change, lighting goes back), or at once with flag 62000705, whenever Seeing is alerted in area 2002870 for 2 s it gets 5026 and forgets you; area 2002880 does the same without the ObjAct. Its resting idle there then plays.
- **The Invisible monkey.** 12005874: while you look at it (100°), you have 3126070 and it holds still. 12005827: the same in areas 2002551–2002564. 12005828: within 15 m of an ordinary monkey, or in those areas, it gets 3126071 (no warping to you). 12005873: with you in area 2002805 more than 30 m from it (not mid-jump, no 3126071, you not shocked), it is warped next to you. 12005875: in areas 2002820 and 2002830 its footsteps show (3126041). 12005835: it becomes lockable when its HP is 0.
- **12005885, reset.** With 3990 (やりなおし鈴, the retry bell's fade) on you in area 2002805: fade out, you go back to 2002200, the three visible monkeys get 3126000 (senses off, forget you) and all four return to their start points (Seeing 2002869, Hearing 2002898, Speaking 2002827, Invisible 2002571), and the ordinary monkeys are reset.

<!-- bossai:generated -->

## 🧾 Reference

Generated by `python -m bossai` from the scripts and animations; it is rewritten on every run. Line numbers are the scripts' in this folder. The Meaning column comes from `bossai/glossary.csv`: add a line there to explain a SpEffect or slot for every boss. **Bold** marks something that can't work as written.

An animation marked like `a3001 (≤3.3 m, in front)` is an attack with more to come after it: it only goes on if it hit you or, as it ends, you are within that distance and in front of him. Otherwise the act ends there and he picks again. The distance is what the script writes with his collision radius (NpcParam `hitRadius`) already subtracted, the way it does (`3.8 - ai:GetMapHitRadius(TARGET_SELF)`); `r` stays where his rows disagree on it. See "Combos that stop early" in `bossai/README.md`.

### 📜 `126000_battle.lua`

Plays animation group `a000_`.

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Initialize` | 4–6 |
| `Activate` | 7–195 |
| `Interrupt` | 1647–1689 |
| `Parry` | 1690–1705 |
| `ActAfter_AdjustSpace` | 1706–1708 |
| `Update` | 1709–1712 |
| `Terminate` | 1713–1715 |
| `Activate`: weights start | 32 |
| `Activate`: cooldowns start | 154 |
| `Activate`: act table start | 168 |

#### 🎲 Acts picked in `Activate`

| # | Function | Lines | Animations | Weights | Cooldown | Notes |
|---|---|---|---|---|---|---|
| 1 | `Act01` | 196–211 | a3000 | 100 (L103), 100 (L110) | a3000, 7 s, soft (L154) |  |
| 2 | `Act02` | 212–227 | a3003 | 200 (L104), 200 (L111) | a3003, 8 s, soft (L155) |  |
| 3 | `Act03` | 228–250 | a3004 (≤3.1 m, in front), a3007, a3004 |  | a3004, 7 s, soft (L156) | never weighted, never called |
| 4 | `Act04` | 251–275 | a3005 (in front), a3010, a3010 (in front), a3001 | 100 (L105), 100 (L112) | a3001, 10 s, soft (L157) | set to 0 at L127, L131 |
| 5 | `Act05` | 276–300 | a3006 (in front), a3011, a3011 (in front), a3002 | 100 (L106), 100 (L113) | a3002, 10 s, soft (L158) | set to 0 at L135, L139 |
| 6 | `Act06` | 301–308 | a3020 |  | a3020, 20 s, soft (L159) | never weighted, never called |
| 7 | `Act07` | 309–324 | a3021 | 100 (L49), 100 (L59), 100 (L68), 100 (L72), 100 (L82), 100 (L96) | a3021, 20 s, soft (L160) |  |
| 8 | `Act08` | 325–343 | a5210 (≤4.3 m, in front), a3000 | 400 (L97) | a3022, 10 s, soft (L161) | cooldown is on a3022, which the script never plays |
| 10 | `Act10` | 344–351 | a3015 | 100 (L50), 100 (L60), 100 (L73), 100 (L83), 100 (L98) | a3015, 5 s, soft (L162) |  |
| 11 | `Act11` | 352–363 | a3016, a3015 | 100 (L51), 100 (L61), 100 (L74), 100 (L84), 100 (L99) | a3016, 5 s, soft (L163) |  |
| 12 | `Act12` | 364–375 | a3017, a3015 | 100 (L52), 100 (L62), 100 (L75), 100 (L85), 100 (L100) | a3017, 5 s, soft (L164) |  |
| 13 | `Act13` | 376–387 | a3018, a3015 | 100 (L53), 100 (L63), 100 (L76), 100 (L86), 100 (L101) | a3018, 5 s, soft (L165) |  |
| 14 | `Act14` | 388–403 | a3005 (in front), a3010 (in front), a3010 | 100 (L54), 100 (L64), 100 (L77), 100 (L87) | a3010, 5 s, soft (L166) | set to 0 at L128, L132 |
| 15 | `Act15` | 404–419 | a3006 (in front), a3011 (in front), a3011 | 100 (L55), 100 (L65), 100 (L78), 100 (L88) | a3011, 5 s, soft (L167) | set to 0 at L136, L140 |
| 16 | `Act16` | 420–438 |  | 100 (L34) |  |  |
| 17 | `Act17` | 439–1497 |  | 100 (L118), 100 (L124) |  |  |
| 21 | `Act21` | 1498–1505 |  | 100 (L41), 100 (L91) |  |  |
| 22 | `Act22` | 1506–1535 | a5212, a5202, a5213, a5203 | 1 (L92), 200 (L107), 200 (L114), 10 (L119) |  | set to 0 at L143 |
| 23 | `Act23` | 1536–1564 |  | 100 (L45), 300 (L108), 100 (L115), 1 (L120) |  | set to 0 at L146 |
| 24 | `Act24` | 1565–1581 | a5201, a5211 | 10000 (L44), 200 (L116), 1000 (L121) |  | set to 0 at L149 |
| 25 | `Act25` | 1582–1594 |  |  |  | never weighted, never called; set to 0 at L152 |
| 26 | `Act26` | 1595–1600 |  | 100 (L32), 100 (L39), 1 (L46), 100 (L94) |  |  |
| 27 | `Act27` | 1601–1628 |  | 100 (L69) |  |  |
| 28 | `Act28` | 1629–1646 |  |  |  | never weighted, never called |

#### 📡 Signals from animations

† this script never plays the animation (a common function or another script might).

| SpEffect | Sent by (animation @ s) | Read at | Meaning |
|---|---|---|---|
| 5025 | a100_3002 @2.57, a100_3003 @2.57, a100_3004 @2.57, a200_3003 @0.83 | interrupt L1673 |  |
| 5026 | a100_3007 @0.17 | interrupt L1664 |  |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 5020 | him | General Purpose for Logic |  | has Act17 L522, has Act17 L718, has Act17 L730, has Act17 L738, has Act17 L746, has Act17 L758, has Act17 L766, has Act17 L774, +72 more |
| 5021 | him | General Purpose for Logic |  | has Act17 L482, has Act17 L490, has Act17 L496, has Act17 L508, has Act17 L514, has Act17 L548, has Act17 L720, has Act17 L732, +77 more |
| 5022 | him | General Purpose for Logic |  | has Act17 L550, has Act17 L598, has Act17 L606, has Act17 L618, has Act17 L624 |
| 5023 | him | General Purpose for Logic |  | has Activate L30, has Interrupt L1669 |
| 5025 | ? | General Purpose for Logic |  | interrupt Interrupt L1673 |
| 5026 | him | General Purpose for Logic |  | interrupt Interrupt L1664 |
| 109012 | you | Crouching |  | has Parry L1696 |
| 109970 | you | Enemy AI reference_Push | Your attack is a thrust | has Parry L1698, has Parry L1700 |
| 110015 | you | Resurrection Technique_HP Half Recovery | You just resurrected | has Activate L43 |
| 110030 | you | Enemy AI reference_Shinobi | You are deathblowing someone | has Activate L57 |
| 110060 | you | Death judgment | You are dead | has Activate L37 |
| 200004 | him | AI State_Discovery / Combat | AI state: in combat | has Activate L30, has Interrupt L1652 |
| 3125000 | you | [NTC] Yasha Ape's genus _ for derivative attack judgment |  | has Interrupt L1673 |
| 3126000 | him | [NTC] Chigo monkey Visual hearing 0 [1 second] |  | interrupt Interrupt L1677 |
| 3126070 | you | [NTC] Chigo Monkey_Visible Monkey Do not approach the PC |  | has Activate L31, has Interrupt L1669 |

### 📜 `126000_logic.lua`

#### 🗺️ Landmarks

| Where | Lines |
|---|---|
| `Main` | 3–121 |
| `Interrupt` | 122–157 |

#### ✨ SpEffect checks

| SpEffect | On | Name in the game files | Meaning | Checked at |
|---|---|---|---|---|
| 5020 | him | General Purpose for Logic |  | has Main L39, has Main L42, has Main L46, has Main L79, has Main L83 |
| 5021 | him | General Purpose for Logic |  | has Main L36, has Main L68, has Main L79, has Main L86 |
| 5022 | him | General Purpose for Logic |  | has Main L18, has Main L101, has Main L105 |
| 5025 | him | General Purpose for Logic |  | has Main L18 |
| 5029 | him | General Purpose for Logic |  | has Main L36, has Main L39, has Main L42 |
| 107710 | him | Divine Abduction - AI Sound |  | observed only |
| 110015 | you | Resurrection Technique_HP Half Recovery | You just resurrected | interrupt Interrupt L138 |
| 110060 | you | Death judgment | You are dead | interrupt Interrupt L133 |
| 220010 | him | Enemy reaction playback _ blinding (blood smoke) | He is blinded (smoke) | interrupt Interrupt L130 |
| 220020 | him | Puppet Shinobi _ For judgment during effect |  | has Main L25 |
| 3126000 | you | [NTC] Chigo monkey Visual hearing 0 [1 second] |  | interrupt Interrupt L143 |

### 🔢 Slots: `126000_battle.lua`, `126000_logic.lua`

One table for these scripts: one enemy runs them all, and they share its AI's slots.

#### 🔢 Number slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 0 | 0 in 126000_logic Main L53, 0 in 126000_logic Main L63, 0 in 126000_logic Interrupt L144 | 126000_logic Main L46, 126000_logic Main L47, 126000_logic Main L57 |  |
| 1 | 0 in 126000_logic Main L74, 0 in 126000_logic Interrupt L145 | 126000_logic Main L68 |  |
| 10 | right in 126000_battle Act23 L1559, right in 126000_battle Act27 L1623 | never read |  |

#### ⏱️ Timers

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| 0 | 7 s in 126000_battle Act17 L1474, 7 s in 126000_battle Act17 L1484, 7 s in 126000_logic Main L84, 7 s in 126000_logic Main L87, 7 s in 126000_logic Main L106 | 126000_battle Act17 L1486 |  |
| 2 | 4 s in 126000_battle Act23 L1560 | never read |  |
| 15 (`AI_TIMER_TEKIMAWASHI_REACTION`) | **never set** | 126000_logic Main L29 |  |

#### 🏷️ Named slots

| Slot | Set to | Read in | Meaning |
|---|---|---|---|
| `FirstSight` | 1 in 126000_logic Main L93, 0 in 126000_logic Main L96, 0 in 126000_logic Main L99, 1 in 126000_logic Main L112, 0 in 126000_logic Main L115 | 126000_logic Main L81, 126000_logic Main L103 |  |
| `TargetDeadFlag` | 0 in 126000_logic Interrupt L139 | never read |  |
| `targetDeadFlag` | 1 in 126000_logic Interrupt L134, 1 in shared table_ai_common InterruptTableLogic_Common L164 | never read |  |
| `timerRestart` | 1 in 126000_battle Act17 L1476, 1 in 126000_battle Act17 L1481, 0 in 126000_battle Act17 L1485 | 126000_battle Act17 L1483 |  |

<!-- /bossai:generated -->
