---
hide:
  - navigation
---

# 📚 Glossary

Words the boss pages use, in the game's sense or the game files'.

## ⚔️ Fighting

- **Deathblow**: the finishing blow that takes one of a boss's health bars. The scripts count the deathblows left (`GetNinsatsuNum`), which is how a boss knows he is on his second or last bar.
- **Dark damage**: the element the game files give combat arts that spend Spirit Emblems (Ashina Cross, One Mind, Sakura Dance...), Gouging Top and a few other tools. Without emblems, the same arts deal physical damage instead. Some bosses resist it (the Ashina generals, Genichiro: ×0.6) or are weak to it (the Headless, the Guardian Ape: ×1.35).
- **Deflect**: blocking just as a hit lands. A *perfect* deflect is what can make a boss *recoil*.
- **Kengeki**: the sword-clash exchange after you deflect a boss. In the scripts, a separate chart runs first after a deflect and picks his counter.
- **Recoil (↻)**: an attack that, when perfectly deflected, knocks the boss back into a recoil animation (`a8600`/`a8601`), which starts Kengeki. Other attacks only make him flinch, and he carries on.
- **Perilous attack**: an attack that shows the red kanji. It can't be blocked: a thrust, a sweep or a grab.
- **Posture**: the bar that, when full, opens a deathblow. It drains back over time (*posture regeneration*), more slowly at lower HP for most bosses.
- **Stagger**: the reaction animation when a hit interrupts the boss. Which sizes a boss can play is set by SpEffects he starts with or that map events swap.
- **Super armor**: a stretch of an animation where hits don't interrupt him.

## 🧠 The AI

- **Act**: one move in a boss's script (`Act37`, shown as `A37`). An act can be one attack, a combo, or movement.
- **Weight**: a move's number in a roll. The chance of a move is its weight divided by the sum of the roll's weights.
- **Roll**: a random pick among a set of moves, by weight.
- **Soft cooldown**: after a move, its weight drops to 1 for a while. Almost every cooldown in Sekiro is soft.
- **Hard cooldown**: the move's weight drops to 0: it can't be picked until the time runs out. Timer locks in the scripts work the same way.
- **Interrupt**: a branch that cuts into the current action, at a moment its animation marks or when you do something (use an item, throw a shuriken, step close).
- **Range check**: the distance (and sometimes angle) a combo checks before its next animation; out of range, the combo stops there.
- **Part group**: a set of the model's body parts. NpcParam can scale the damage or posture damage a hit on each group does: hits on Gyoubu himself do ×3 posture damage, hits on his horse ×0.7.
- **Think row**: the NpcThinkParam row that names which AI script an enemy runs. Two enemies on one model can run different scripts.

## 📂 The game files

- **NpcParam**: each enemy's stats: HP, posture, resistances, starting SpEffects and its scaling (see [[Scaling]]).
- **SpEffect**: a timed or permanent effect on a character: a state flag the AI reads, a stat change, a stagger rule. Bosses carry dozens.
- **TAE**: an animation's timeline of events: when a hitbox is active, when a SpEffect is added, when the next attack can start.
- **Map events** (EMEVD): the map's event scripts. They change a boss from outside his AI: health bars, immortality between bars, stagger sizes, getting unstuck.
- **Doping**: the game's own word for scaling SpEffects: *growth doping* by area and time of day, *cycle doping* on NG+. See [[Scaling]].
- **Reflection of Strength**: the Sculptor's Idol menu that refights bosses from memory. Reflections use their own NpcParam rows.
