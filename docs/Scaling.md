---
hide:
  - navigation
---

# 📈 Scaling: time of day, Demon Bell, Charmless and NG+

A boss's HP and posture in the game files are only a base. Three layers multiply them, and the stats tables on the boss pages show the result. Damage, posture damage and posture regeneration scale the same way.

## 🌅 Area scaling

Each enemy's NpcParam row names an area scaling SpEffect (`growthDopingSpEffectID`, the game's *growth doping*). Its last digit follows the story: 0 morning, 1 midday, 2 evening, 3 night, and **4 with the Demon Bell**. So the same fight is tougher later in the story, and the Bell moves every enemy to its strongest step.

The steps differ by area. Ashina Outskirts goes ×1, ×1.25, ×1.5, ×2 and ×3 with the Bell, so Gyoubu has 2552 HP in the morning and 7656 with the Bell. The endgame areas start high and the Bell adds little: ×4.25, ×4.5 with the Bell. A few fights have the offset off and never change: the tutorial Genichiro.

Which steps a fight can really be fought at depends on the story: the table shows every step its area has.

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

**Checked:** Gyoubu at NG+7 has 2552 × 4.35 × 1.5 = 16,651 HP and 660 × 4.35 × 1.5 = 4,306 posture, and 16,747 HP at midday (2552 × 1.25 × 3.5 × 1.5), all as players have recorded. The XP these layers give matches too: Gyoubu's 15,000 on NG+, the Demon of Hatred's 18,750 on NG+ and 28,125 on NG+2. The Demon Bell steps follow the same files but haven't been checked in game yet.

## 🪬 Charmless

Giving back Kuro's Charm adds one more SpEffect (`HardModeSpEffectID`), by enemy rank:

- **Bosses**: only +20% XP. On a first playthrough a boss has the same HP and posture with or without the charm.
- **Minibosses**: ×1.125 HP, posture and posture regeneration, and +20% XP.

On NG+ the Charmless rows of the table above replace the normal ones. Charmless's effects on you, like damage through your guard, aren't part of these params.

## 🪞 Reflections

Reflection of Strength fights use their own NpcParam rows, with none of these scaling fields: Gyoubu's Reflection rows have the same HP and posture as his story fight but regenerate posture at 20/s, not 30/s. How Reflections scale isn't covered here, so the stats tables show the story fights only.
