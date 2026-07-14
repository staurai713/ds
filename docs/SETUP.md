# Setup Guide

1. Install Godot 4.7 or a compatible 4.x build.
2. Open this folder as a Godot project.
3. Run `res://scenes/levels/test_arena.tscn`.
4. Add production meshes, AnimationTree graphs, VFX, audio middleware bindings, navigation meshes, and authored arenas as content matures.

## Controls
- WASD: movement
- Shift: sprint
- Space: roll/backstep
- Mouse left/right: light/heavy attacks
- Q: block
- E: parry
- F: lock-on
- R: interact

## Extension Points
- Add attacks by creating `CombatAction` resources.
- Add archetypes by extending `AIBrain` or overriding state handlers.
- Add boss mechanics by extending `BossController` and listening for phase signals.
- Persist additional world state by adding keys to `SaveManager.save_slot` payloads.

## Animated Character Placeholders
- `scenes/characters/ash_warden_animated.tscn` provides the playable Ash-Warden visual rig.
- `scenes/characters/gloam_husk_animated.tscn` provides a hostile humanoid rig.
- `scenes/characters/bell_warden_animated.tscn` provides a large boss rig.
- All three use `AnimatedCharacterRig`, which creates runtime 3D body parts, weapons, cloaks, an `AnimationPlayer`, and procedural idle, walk, run, sprint, dodge, block, parry, attack, stagger, and death poses.
- Replace the generated mesh parts with imported skinned meshes later while keeping the same `set_locomotion()` and `play_state()` API.
