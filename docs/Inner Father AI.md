---
banner: "[[doc-image46.webp]]"
banner_y: 50
hide:
  - navigation
  - toc
---

# 🧠 Inner Father: AI

Inner Father, the Reflection of Strength refight, is [[Owl Father AI|Owl (Father)'s AI]] with additions. His script (`506300_battle.lua`) is a copy of Father's, and so is his bird's (`507300_battle.lua`), so this page only lists what differs. The move ids (A35, K12, BA20) are the scripts' numbers, as on Father's page. His Kengeki and his interrupts are unchanged, except for how he answers your attacks and your shuriken.

## 🗺️ The fight

- He is a second Owl placed in Father's arena (entity 1000990), with Father's NpcParam row (50601010) and his own think row (50630000). His owl is entity 1000991 (think row 50709300).
- His map events (`m10_00_50_61`) are copies of Father's: the same phase change at your first deathblow, and the same rules for when the owl attacks in his place and swaps with him.

## 🪶 New: Mist Raven attacks

The developers' names for these are 霧がらす ("mist raven").

| Move | What | When |
|---|---|---|
| **A35** (a3092) | A jumping forward-roll slash: 1.13 s, 144. | From 10 m out, weight 500. 10 s cooldown. |
| **A45** (a3039 / a3092) | Runs to 4 m. Half the time two quick cuts (0.97 s and 1.23 s, 80 each), otherwise the jumping slash above. | From 10 m out, weight 300. No cooldown. |
| **A34** (a3093) | Runs to 4 m. A rush slash curving left (1.63 s, 112), a shuriken thrown back at you (2.47 s, 48), then a falling slash (3.50 s, 176, recoils). | Second bar (below). 25 s cooldown. |
| **A46** (a3044) | Runs to 4 m. Two quick cuts (1.07 s, 1.33 s, 80 each), two spinning slashes (2.27 s, 3.00 s, 96 each), then a low falling slash (4.33 s, 128, recoils). | Second bar (below). 25 s cooldown. |

**A34 and A46 on his second bar:**

- **After every call of the owl (A20)**, his next move is A34 or A46 (100 each).
- **Within 7 m**, once he has done two actions since his last A34 or A46, they're also in his roll, with tiny weights: A34 7, A46 5, against a total of about 1000. His sidesteps (A31) also write to the counter this uses, so the "two actions" is approximate.

## 🌀 New: two spinning slashes (a3048)

Two spinning slashes, 0.53 s and 1.23 s, 96 each. They have a shared 10 s cooldown:

- **A32**, two zigzag dashes then the spins: weight 200 at 3–10 m.
- **A43**, a run to 4 m then the spins: weight 100 anywhere within 10 m.

## ✏️ Changed

- **A6 (two shuriken → jump slash)** ends with the two spinning slashes.
- **A9 (curving rush → explosion slash)** adds two quick cuts (a3016) after the explosion slash.
- **A20 (calls the owl → perilous thrust)** can't come within 25 s of any firecracker. His firecrackers open A7, A10, A17 within 10 m, and A20 itself within 5 m.
- **The owl's answer to A20 (BA20).** The first time, it dives from above (a3012: 1.50–2.17 s, 128). This dive can be blocked and deflected. After that it's 50/50 between that dive and the perilous low rush (a3004).
- **When your attack is about to land in front of him**, except a thrust, 30% of the time he answers with the Mist Raven cuts (a3039) instead of deflecting, guarding or backstepping. That includes your rushing attacks. The script checks for his second bar here, but does the same either way.
- **When a shuriken hits him**, half the time he answers with the Mist Raven jumping slash (a3092) instead of guarding.

## 🗑️ In the files but never used

- **Copies of his combos ending in the two spinning slashes**: A2 (low sweep), A14 (firecracker), A29 (rush slash → low sweep), A33 (slash combo), A47 (rush slash combo) and A48 (the owl's call). None is weighted.
- **A19 and A44: a3049 (no hits in its timeline) into the perilous thrust.** They have cooldowns, but no weight.
- **A top branch that calls the owl again** after his first falling slash from a swap, while he is invisible and begging. He never begs, so it never fires.

Weights and cooldowns are the scripts' raw numbers. "Second bar" assumes the script's deathblow counter counts the deathblows he has left. Every quirk on Father's page applies to him too.
