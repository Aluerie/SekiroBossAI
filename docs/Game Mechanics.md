---
hide:
  - navigation
---

# 🧪 Game mechanics

How the game decides what your hits do to a boss, as far as the stats boxes on the boss pages use it. The numbers come from the game files: each attack's AtkParam row, each enemy's NpcParam row and his model.

## 🗡️ Damage types

Every hit has a **physical type** for its damage and one for its posture damage (usually the same), and it can also carry **elemental damage**. An enemy's NpcParam row multiplies what he takes from each, and the **More** fold of a boss's stats box lists the ones that aren't ×1. Hover a type there for its attacks.

| Type | Your attacks |
|---|---|
| Slash | Kusabimaru's swings and most combat arts |
| Thrust | Kusabimaru's thrusts, Spiral Spear, Shadowrush's stab, the Loaded Spear's thrusts |
| Blunt | kicks, Praying Strikes, Senpou Leaping Kicks, Ceramic Shard, Sen Throw |
| Loaded Axe | the Loaded Axe and Fang and Blade's axe: a type of its own |
| Jump kick | the jump kick |
| Anti-air | Dragon Flash, Projected Force |
| Shuriken | the Loaded Shuriken, Gouging Top, Phantom Kunai |
| Firecracker | the Loaded Firecracker: no damage, and posture damage only to beasts |
| Deathblow | the damage of a deathblow |

The elements are a share of the hit on top of, or instead of, its physical damage:

| Element | Your attacks |
|---|---|
| Dark | combat arts that spend Spirit Emblems (Ashina Cross, One Mind, Floating Passage, Spiral Cloud Passage, Sakura Dance), Dragon Flash, Whirlwind Slash, Shadowfall's aerial hits, Gouging Top, Lazulite Shuriken, Spiral Spear, Piercing Sabimaru, Projected Force |
| Magic | Divine Confetti, Mortal Draw, Bestowal Ninjutsu, the Lazulite Axe, Sacred Flame and Shuriken, the Butterfly Phantom Kunai |
| Fire | Flame Vent, Sparking Axe, Leaping Flame, Great Feather Mist Raven, burning |
| Lightning | Lightning Reversal |

**Spirit Emblems turn arts dark.** An art that spends emblems deals only dark damage; the same art with no emblems deals physical damage instead, and less (Ashina Cross: 200 and 400 dark, 133 and 267 physical). So a boss's dark multiplier is how he takes your emblem arts: the Ashina generals and Genichiro ×0.6, the Headless, the Guardian Ape and the Bulls ×1.35.

## 🦴 Body parts

A model's body is split into **part groups**, and NpcParam can multiply what a hit on each group does. Few bosses use it, but where they do it's large: hits on Gyoubu himself do ×3 posture damage and hits on his horse ×0.7; the Guardian Ape's head takes ×2 posture damage; the Bulls take ×1.2 on the head, neck and chest and ×0.4 on the middle of the body. The stats box lists these under **More** as "Hits on"; hover a part for its bones.

The groups are in the model's `cXXXX.hkxpwv` file, one per ragdoll body (Smithbox documents its layout).
