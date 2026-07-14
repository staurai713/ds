# Ebon Ashes: Veil of the Starless Crown

An original dark fantasy action RPG framework for Godot 4.7. The realm of Vhal-Korr is trapped beneath an eclipsing relic called the Starless Crown. Players are Ash-Wardens: condemned oath-bearers who trade memory for strength while deciding which faction inherits the first dawn.

## Pillars
- Methodical, stamina-driven melee combat with light, heavy, charged, running, jumping, rolling, backstep, riposte, spell, bow, throwable, block, perfect block, parry, poise, stagger, hyper armor, and knockback hooks.
- Non-linear world structure spanning Mournfall ruins, the Glassroot Swamp, Caldera of Hymns, frostbound Ardent Peaks, drowned undercities, and optional secret dungeons.
- Persistent RPG simulation: classes, attributes, skill unlocks, equipment, upgrades, enchantments, crafting, merchants, factions, reputation, branching NPCs, and multiple endings.
- Boss framework with intros, phase thresholds, arena hooks, weak-point/mechanic extension points, cinematic defeat signals, and reward IDs.

## Architecture
- Component-based actors use `HealthComponent`, `StaminaComponent`, `StatusEffectComponent`, and `Combatant`.
- Data is authored in `Resource` files such as `CombatAction`, `CharacterProfile`, `QuestResource`, and `Inventory`.
- Autoloads provide global events, save/load, and audio event routing.
- AI uses NavigationAgent3D and a typed state machine for patrol, guard, search, chase, retreat, flank, defend, ability, staggered, and dead states.
