---
hide:
  - navigation
---

# 🧪 Game mechanics

How the game decides what your hits do to a boss, as far as the stats boxes on the boss pages use it. The numbers come from the game files: each attack's AtkParam row, each enemy's NpcParam row, the SpEffects he starts with, and his model. The names follow my (@irene) [SekiroNotes](https://aluerie.github.io/SekiroNotes/), whose [Attack Attributes](https://aluerie.github.io/SekiroNotes/learning/theory-data/attack-attributes/) page goes further into damage, posture, impact levels and motion values.

## 🗡️ Damage types

Every hit has a **damage type**, one for its damage and one for its posture damage (almost always the same). An enemy's NpcParam row multiplies what he takes from each, and on each boss page, the **More** fold of the boss's stats box lists the ones that aren't ×1. Hover a type there for its attacks.

| Type | In the files | Your attacks |
|---|---|---|
| Slash | Slash | Kusabimaru's swings and most combat arts |
| Thrust | Thrust | Kusabimaru's thrusts, Spiral Spear, Shadowrush's stab, the Loaded Spear's thrusts |
| Strike | Light Hit | kicks, Praying Strikes, the Loaded Spear's cleave, Ceramic Shard, Sen Throw |
| Axe Strike | Heavy Hit | the Loaded Axe, and all of Fang and Blade with it; breaks shields |
| Stomp | Anti Ground | the jump kick, Senpou Leaping Kicks' downward kick |
| Shockwave | Anti Air | Dragon Flash, Senpou Leaping Kicks' leap, Projected Force |
| Projectile | Light Shoot | the Loaded Shuriken, Gouging Top, Phantom Kunai |
| No attribute | Neutral | the Phantom Kunai's butterflies, the upgraded Axe's and Mist Raven's explosions |
| Firecracker | Attribute A | the Loaded Firecracker: no damage, and posture damage only to beasts |
| Deathblow | Ninsatsu | the damage of a deathblow |

Every boss takes the same from Strike as from Axe Strike.

## 🔥 Elements

A hit's damage (not its posture damage) is also split into elements: mostly physical, and on some attacks guard-piercing, magic, fire or lightning. Physical has no multiplier of its own: the damage type's applies to it; the other elements each have one in NpcParam.

| Element | Your attacks |
|---|---|
| Physical | almost everything: Kusabimaru, the arts with no emblems, the Axe, the Spear, shuriken, kicks |
| Guard-piercing | combat arts spending Spirit Emblems (Ashina Cross, One Mind, Floating Passage, Spiral Cloud Passage, Sakura Dance), Dragon Flash, Whirlwind Slash, Shadowfall's aerial hits, Gouging Top, Lazulite Shuriken, Spiral Spear, Piercing Sabimaru, Projected Force |
| Magic | Divine Confetti, Mortal Draw, Bestowal Ninjutsu, the Lazulite Axe, Sacred Flame and Shuriken, the Butterfly Phantom Kunai |
| Fire | Flame Vent, Sparking Axe, Leaping Flame, Great Feather Mist Raven, burning |
| Lightning | Lightning Reversal |

**Guard-piercing** damage goes through a block: the game's loading screen calls it a *Piercing Attack*, which "damages both Vitality and Posture, even if an enemy is guarding". In the files it is the element "dark". The Loaded Umbrellas block it fully. Bosses' attacks can carry it too, and then they hurt you through your guard.

**Spirit Emblems make arts guard-piercing.** An art that spends emblems deals only guard-piercing damage; the same art with no emblems deals physical damage instead, and less (Ashina Cross: 200 and 400 guard-piercing, 133 and 267 physical). So a boss's guard-piercing multiplier is how he takes your emblem arts: the Ashina generals and Genichiro ×0.6, the Headless, the Guardian Ape and the Bulls ×1.35.

## 🪽 Airborne and low stance

Some states make one damage type count for more, on any enemy (SpEffects 400200–400240):

- **Airborne**: Projectile ×2 damage and ×8 posture damage, Shockwave ×1.5. The Folding Screen Monkeys always count as airborne.
- **Low stance**, mostly after a sweep: Stomp ×8 posture damage, ×12 on the Long-arm Centipede.

## 👻 Apparition Defence

The Headless, the Shichimen Warrior and O'Rin start with a SpEffect that cuts every hit you land on them: ×0.1, ×0.33 and ×0.67, damage and posture damage alike. Two things pass it:

- **Deflects.** The posture damage a boss takes when you deflect him isn't a hit of yours: it is set on his own attack, so his defence doesn't touch it.
- **Divine Confetti.** A sword hit with Divine Confetti removes the defence for 0.3 s (SpEffect 230645), so other hits in that window (Sabimaru, the Axe) pass it too; a deathblow removes it for 3 s.

The underwater Headless don't have it.

## 🦴 Body parts

A model's body is split into **part groups**, and NpcParam can multiply what a hit on each group does. Few bosses use it, but where they do it's large: hits on Gyoubu's head, chest and upper arms do ×3 posture damage, his hips ×1, and his forearms, legs and his horse ×0.7; the Guardian Ape's head takes ×2 posture damage; the Bulls take ×1.2 on the head and neck and ×0.4 everywhere else. The stats box lists these under **More** as "Hits on"; hover a part for its bones.

The groups are in the model's `cXXXX.hkxpwv` file, one per ragdoll body (Smithbox documents its layout, but the group is the byte after the one it names `NPCPartGroupIndex`: a model viewer's damage groups match that one).
