---
hide:
  - navigation
  - toc
---

# ⚡ Inner Genichiro

Inner Genichiro, the Reflection of Strength refight added in the 2020 update, is [[Genichiro Ashina|Genichiro's AI]] with changes. His scripts are copies of the rooftop fight's: `710300_battle.lua` for his first two phases (model c7103), `711300_battle.lua` for Way of Tomoe in the final phase (model c7113). This page only lists what differs. The move ids (A14, K12, SA35) are the scripts' numbers, as on Genichiro's page.

## 🗺️ The fight

- He is fought on the castle rooftops (entity 1110890, then 1110891 for Tomoe). He has no NpcParam rows of his own: he uses the rooftop rows (71001000, then 71100000), and his event script (`m11_01_71_01.emevd`) swaps in his AI. So he plays the rooftop versions of every move: arrows and lightning on, no Mortal Blade.
- That event script clears the NG+ scaling and sets the fight's own: SpEffects 7962–7965 (4.25–5.75× HP, 3.5–4.5× damage), stacked with one of 7966–7973 (1.5–1.75× HP, 1.165–1.3× damage). Which ones depends on flag 6911, the Bell Demon and flags 2310–2350.
- After his two bars, Tomoe fades in for the last one, as on the rooftops.
- His one new attack animation, the rising spin slash, deals only [[Game Mechanics#🗡️ Damage types|guard-piercing]] damage: it hurts you through a block.

## 🗡️ First two phases (Genichiro)

**New: rising spin slash (a3026).** Three spinning cuts as he rises, at 0.97 s, 1.33 s and 2.20 s (64, 96 and 160 dark damage). He uses it:

- **as his first attack (A14),** in place of the arrow into the dive slash.
- **in his roll from 3 m out (A14),** with weight 600 and a 15 s cooldown. Not while you dash.
- **at the end of most of his new combos,** below.
- **when his roundhouse kick (A31) lands on your guard or your deflect.**

**New combos:**

- **A7: arrow → slash** (a3014 → a3038, slash at 0.60 s), weight 600 from 5 m out.
- **A8: perilous low sweep → arrow → slash** (a3007 → a3011 → a3038), weight 100 at 5–7 m.
- **A30: arrow → slash** (a3009 → a3038), weight 100 at 5–7 m, 50 closer in.
- **A35: rush,** the same as Genichiro's A9 but from up to 9 m away. Weight 200 from 3 m out, before the final phase.
- **A38: rush → finisher,** the final phase only, weight 700 from 3 m out. After the rush, 30% a perilous low sweep (a3048, 1.10 s, can't be blocked or deflected), otherwise the rising spin slash.
- **A39: two Hasso slashes → finisher,** the final phase only, weight 700 from 3 m out. Then the low sweep a3048 if you are within 4 m, otherwise the rising spin slash.
- **A49: two arrows → slash → rising spin slash** (a3018 → a3038 → a3026), with a 5 s cooldown. From 7 m out it has its own check before "you behind him", weight 50, with nothing else in the roll, so its soft cooldown doesn't hold it back there. Closer in, it is in the roll with weight 50.

**Changed:**

- **The perilous down-thrust (A16)** gets weight 600 from 7 m out, whether or not you are on the ground.
- **The rush when his posture is low (A9)** is gone; A35, A38 and A39 replace it. After A35 or A38, neither comes back for 30 s.
- **When his rush reaches 3.27 s** with you 4.5 m+ away, in any phase, he follows with a five-hit rush (a3049, 0.80–2.50 s) instead of an arrow.
- **While you dash,** the two Hasso slashes (A10) drop to weight 5 instead of 30.

**Kengeki:**

- **"In a row" now counts up to 4.** His first Kengeki already rolls most of the big answers: after a recoil to the right, K3, K43, K15, K39 and K30, plus K1 or the quick slash K7 (a3060), or K4. Genichiro only answered his first with K1 or K4.
- **The leap-down slash now always ends in the perilous thrust (K41),** in place of K38 with its low sweep.
- **In the final phase, from his third Kengeki in a row** (except on a recoil to the left), K12 joins with weight 100: two arrows → slash → rising spin slash.
- **From his first weak deflect of you,** bigger answers join: K3, K43, and K30 or the body slash K13 (a3075) after a weak left one; K31, K43, K39, and K17 or K13 after a weak right one.
- **The seven-hit rush (K40) is broken:** its code reads a variable that doesn't exist (`targetDist`), so the script stops with an error right after the rush starts. K48, a copy with the bug fixed, sits next to it with the same weight 50: the rush, then the low sweep a3048 within 4.5 m, otherwise the five-hit rush a3049.

## 🌩️ Final phase (Way of Tomoe)

**Every third action is lightning.** He counts his moves, and lightning moves reset the count. When it reaches 3, his next pick is forced:

- **5 m+:** the forward lightning jump slash (SA18).
- **3–5 m:** the lightning jump slash (SA19).
- **Under 3 m:** the lightning arrow (SA17), or SA37, a rush into the forward lightning jump slash, 50/50.

Otherwise his normal roll has no lightning at all, except the jump slash when you dash within 4 m.

**New roll,** with the rising spin slash at the end of most combos:

- **10 m+:** two Hasso slashes → rising spin slash (SA32) 60, two Hasso slashes (SA10) 30, the dash thrust (SA20) 2.
- **7–10 m:** body slash → rising spin slash (SA29) 60, body slash (SA6) 30, SA20 2.
- **5–7 m:** 100 each for two body cuts → rising spin slash (SA14), SA29, SA32, slash → kick → rising spin slash (SA31), and SA35: a rush, then 30% a perilous low sweep (a3044), otherwise the rising spin slash. SA6 30, SA10 10, SA20 2.
- **3–5 m:** the combo (SA1), the rush (SA9) and two arrows → slash → rising spin slash (SA46), 100 each.
- **Under 3 m:** two body cuts (SA2), the drawing body slash (SA3) and SA46, 100 each.
- **Behind him:** he only side-steps or turns. The arrow into lightning (SA13) needs the count at 3, which is caught earlier.

**Lightning Reversal counter.** When you jump while charged with his lightning, he takes a stance (a3024, no hits). If you then reverse the lightning within 13 m, he answers with a3027 (雷返し返し, "reversing the reversal"): a lightning hit at 1.23 s that you have to reverse back.

**Changed:**

- **When his rush reaches 3.30 s** with you 4.5 m+ away, he follows with a five-hit rush (a3038 in his set).
- **Kengeki:** after his second Kengeki in a row, the quick slashes SK1 and SK4 stay in the roll. On a recoil to the left, SK12 (two arrows → slash → rising spin slash) joins, and SK32/SK33 drop from 500 to 50. His lightning answers from 2.5 m+ (SK45, SK46) start with a backstep when you are within 3 m.

## 🔍 Quirks in his scripts

- **A49's range check is reset by circling.** The script keeps a flag so that he doesn't open with A49 from range twice in a row, but circling (A23) writes its direction into the same slot: a circle one way re-arms A49, the other way blocks it.
- **His Genichiro script has an interrupt for signal 5358** (another five-hit rush), but never subscribes to it, so it can't fire.

Weights and cooldowns are the scripts' raw numbers. "Final phase" assumes the script's deathblow counter counts the deathblows he has left. Every quirk on Genichiro's page applies to him too.
