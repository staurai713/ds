extends Node
## Global signal hub. Keep systems decoupled through typed events.

signal damage_requested(hit: HitData)
signal actor_died(actor_id: StringName)
signal stamina_changed(actor: Node, current: float, maximum: float)
signal health_changed(actor: Node, current: float, maximum: float)
signal lock_target_changed(target: Node3D)
signal boss_phase_changed(boss_id: StringName, phase_index: int)
signal quest_advanced(quest_id: StringName, stage_id: StringName)
signal inventory_changed(owner_id: StringName)
signal audio_event_requested(event_id: StringName, origin: Vector3)
