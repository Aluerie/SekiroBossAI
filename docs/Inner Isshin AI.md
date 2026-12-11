---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🧠 Inner Isshin: AI

Inner Isshin, the Reflection of Strength refight added in the 2020 update, is [[Sword Saint Isshin AI|Isshin, the Sword Saint's AI]] with changes. His scripts are copies of the Sword Saint's (`540300_battle.lua` for his first bar, `540310_battle.lua` for his spear bars), so this page only lists what differs. The move ids (A33, K7, SA46) are the scripts' numbers, as on the Sword Saint's page.

## 🗺️ The fight

- He is a second Isshin placed in the Sword Saint's arena (entity 1120890), with his own think rows (54030000, then 54030100) on the Sword Saint's NpcParam row: same base HP, posture and attacks.
- His own event script (`m11_02_54_01.emevd`) brings him in with the name Inner Isshin. It clears the NG+ scaling and sets the fight's own (SpEffects 7950–7961). Which one depends on the Bell Demon, flag 6911 and flags 2310–2350; it ranges from 1.5× HP and 1.165× damage up to 5× HP and 4.25× damage, stacked with a second 1.65–1.75× one.
- His phase change works like the Sword Saint's: at two bars, once his phase change (A40) sends SpEffect 200031, the event swaps him to his spear script.

## 🗡️ First bar

**New: double-wave horizontal iai (A33, a3042).** A strong horizontal iai that sends a wave out twice (2.37 s and 2.63 s), then a second, wider wave twice (3.73 s and 4.00 s). It is:

- **his first move**, wherever you stand: he runs up to 3.6 m and draws. Until he has started it once, it is the only thing in his roll.
- in the roll from 5 m out, with weight 130 against Tsubame-gaeshi's 100. The side dash (A8) drops from 100 to 50.
- on a 30 s cooldown.
- K30, his answer to the special weak-left deflect, which was the vertical iai with a wave (a3045).

**Changed:**

- **Three-hit combo (A1):** from over 6 m he opens it with the dash slash (a3024) instead of walking up.
- **Tsubame-gaeshi (A2):** 30 s cooldown instead of 15.
- **Gone:** the body slash (A9) from his close-range roll, and A15, the vertical iai with a wave after a backstep.

**In the files but never used:**

- **A vertical iai with trailing waves (a3043, A15/A34).** It has a cooldown but no weight anywhere.
- **A fast Tsubame-gaeshi from the strong iai stance (a3091).** While he holds the Tsubame-gaeshi stance (a3006, a3007, a3072) with you 10 m or more away, he cuts it short with a3091, whose two cuts come at 1.13 s and 1.43 s instead of 3.13 s and 3.43 s. Once per stance. Within 2.5 m he does the rising cut (a3077) instead, as Sword Saint Isshin does.
- **An unseen iai chain (a3080) and a double hit after a deflect (a3081), as K13 and K14.** They have cooldowns but no weight.

**Kengeki:**

- **He recoils right (you deflected him):** his first Kengeki is K2 or the perilous turning thrust K7, not K2 alone.
- **He recoils left:** his first Kengeki is now the sweep K1 or K2, where the Sword Saint did nothing.
- **He deflected you (weak, left), within 3 m:** besides K3, two new options:
    - **K27:** a sweep to his left (a3065, 0.80 s).
    - **K12:** a rising cut (0.37 s) with a perilous warning at 0.50 s, then a low sweep at 1.27 s (a3077).
- **K5** is only the body slash; the strong horizontal iai after it is gone.
- **K4 (Tsubame-gaeshi)** no longer resets his "in a row" count.

## 🔱 Spear bars

**New: aerial combo.** A perilous warning at 1.03 s, a low sword cut (1.77 s) and a spear upswing (2.27 s). Then one of two endings:

- **SA46 (a100_3039):** a spinning iai at 3.80 s.
- **SA48 (a100_3040):** a perilous spear thrust at 3.53 s. Half the time after it, if you are within 5 m, he pulls you in with the spear (a100_3015), as after his other perilous thrusts.

**When he uses it:**

- **Second bar:** SA46 is his first move.
- **Last bar:** the lightning move he always opens with comes first, then SA48.
- **After that,** both are in his roll from 5 m out: SA46 with weight 600, SA48 with 600, or 1200 at 7–10 m. From 10 m out, SA48 only comes on his last bar. They share a 25 s cooldown.

**Changed:**

- **10 m+:** the pistol volley (SA17) gets weight 200, and the jumping spear strike (SA4) drops from 200 to 100.
- **7–10 m:** the turning cuts into the perilous spear thrust (SA12) get 200, and SA4 drops to 100.
- **5–7 m:** the lightning-or-plain jumping strike (SA6) drops from 20 to 5.
- **Kengeki:** SK38 (spear blow → pistol shot) is gone from his answer to the special weak-right deflect from further away. SK36 is left, plus SK31 from the second time.

**In the files but never used:** ten more acts (SA7, SA18–20, SA29, SA35, SA37, SA38, SA47, SA49) are copies of his combos that end in the aerial combo. None of them is ever weighted.

Weights and cooldowns are the scripts' raw numbers. "Last bar" assumes the script's deathblow counter counts the deathblows he has left. Every quirk on the Sword Saint's page applies to him too.
