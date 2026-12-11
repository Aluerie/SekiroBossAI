---
hide:
  - navigation
---

# 📈 Scaling: time of day, Demon Bell, Charmless and NG+

A boss's HP and posture in the game files are only a base. Three layers multiply them, and the stats tables on the boss pages show the result. Damage, posture damage and posture regeneration scale the same way; poise only on NG+.

## 🌅 Area scaling

Each enemy's NpcParam row names an area scaling SpEffect (`growthDopingSpEffectID`, the game's *growth doping*). Its last digit moves with story progress, in five steps the game names morning, midday, evening, night, and night with the Demon Bell. So the same fight is tougher later in the story.

| Step | Starts |
|---|---|
| Morning | waking in the Dilapidated Temple, after the tutorial Genichiro |
| Midday | after the first of Genichiro (castle roof), the Corrupted Monk, the Guardian Ape and the Folding Screen Monkeys; only the first two can come first without glitches |
| Evening | after three of those four |
| Night | entering Fountainhead Palace |

(From the author's [Global Debuffs](https://aluerie.github.io/SekiroNotes/learning/theory-data/global-debuffs/) notes, which also cover what else each time of day changes.)

The steps differ by area. Ashina Outskirts goes ×1, ×1.25, ×1.5, ×2 and ×3, so Gyoubu has 2552 HP on the first step and 3190 on the second. The endgame areas start high and change little: ×4.25, then ×4.5. A few fights have the offset off and never change: the tutorial Genichiro.

**The Demon Bell** raises the step by one: Gyoubu at dawn has 2552 HP, and 3190 with the Bell, his second step. So a night fight with the Bell is the last step, which the game names "night with the Demon Bell".

## 🔁 NG+

On NG+ two more layers multiply on top of the area step:

- **Cycle scaling** (`GameClearSpEffectID`, *cycle doping*), with the same last digit. It is large where area scaling is small, so on NG+ early and late areas end up close: Ashina Outskirts in the morning ×4.35 (×1 × 4.35), at night ×5 (×2 × 2.5).
- **The cycle's row** of `ClearCountCorrectParam`:

| | NG+1 | NG+2 | NG+3 | NG+4 | NG+5 | NG+6 | NG+7 |
|---|---|---|---|---|---|---|---|
| HP, posture | ×1 | ×1.2 | ×1.25 | ×1.3 | ×1.325 | ×1.35 | ×1.5 |
| Damage | ×1 | ×1 | ×1.05 | ×1.05 | ×1.05 | ×1.05 | ×1.1 |
| HP, posture, Charmless | ×1.2 | ×1.45 | ×1.5 | ×1.65 | ×1.7 | ×1.75 | ×1.9 |
| Damage, Charmless | ×1.25 | ×1.275 | ×1.3 | ×1.4 | ×1.425 | ×1.45 | ×1.6 |

NG+7 is the last step: later cycles stay there. The game drops the fraction of the result.

**Poise** doesn't take area or cycle scaling. Instead the row's `SuperArmorDamageRate` cuts the poise damage a boss takes, from ×0.95 on NG+2 to ×0.65 on NG+7 (Charmless: ×0.95 on NG+1 to ×0.6), so his poise is effectively divided by it: Gyoubu's 360 becomes 553 on NG+7. The tables also show it divided by an R1's poise damage, 40.

**Checked:** Gyoubu at NG+7 has 2552 × 4.35 × 1.5 = 16,651 HP and 660 × 4.35 × 1.5 = 4,306 posture, and 16,747 HP on the second step (2552 × 1.25 × 3.5 × 1.5), all as players have recorded. The XP these layers give matches too: Gyoubu's 15,000 on NG+, the Demon of Hatred's 18,750 on NG+ and 28,125 on NG+2.

## 🪬 Charmless

Without Kuro's Charm, a first playthrough uses its own area scaling, 700 higher in the SpEffect ids (Ashina Outskirts 7710 for 7010), with bigger steps: ×1.2, ×1.6, ×2, ×2.6 and ×4 HP in Ashina Outskirts, and more damage. **Checked:** Gyoubu Charmless with the Demon Bell measured 4083 HP, 1056 posture, 48/s regeneration and ×1.5 damage: exactly 7711's ×1.6 and ×1.5.

Charmless also adds a SpEffect by enemy rank (`HardModeSpEffectID`): +20% XP for bosses; minibosses also get ×1.125 HP, posture and regeneration. On NG+, Charmless goes back to the normal area scaling, and the Charmless rows of the table above replace the normal ones: Gyoubu Charmless on NG+1 has 2552 × 4.35 × 1.2 = 13,321 HP. Charmless's effects on you, like damage through your guard, aren't part of these params.

## 🪞 Reflections

Reflection of Strength fights don't use area or cycle scaling. Instead the map events give the boss two SpEffects of their own, picked by Demon Bell and Charmless, and a bigger second one in the Mortal Journey. Most bosses share one set:

| | Normal | Bell | Charmless | Charmless + Bell |
|---|---|---|---|---|
| HP, posture (7950–7953) | ×3.5 | ×3.75 | ×4.4 | ×5 |
| Reflection (7954–7957) | ×1.5 | ×1.65 | ×1.5 | ×1.65 |
| Mortal Journey (7958–7961) | ×1.65 | ×1.75 | ×1.65 | ×1.75 |

**Checked:** Gyoubu's Reflection has 2552 × 3.5 × 1.5 = 13,398 HP, and 22,330 in a Charmless Mortal Journey with the Bell (× 5 × 1.75). The Guardian Ape, the Demon of Hatred, Inner Genichiro, and the story's back-to-back fights (Emma and Isshin Ashina) have sets of their own, which the stats tables don't show yet.
