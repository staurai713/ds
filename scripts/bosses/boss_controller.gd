extends AIBrain
class_name BossController

signal intro_started
signal defeated

@export var boss_id: StringName
@export var phase_thresholds: Array[float] = [0.65, 0.35]
@export var reward_item_id: StringName
@export var arena_gate: NodePath
var phase_index: int = 0
var intro_played: bool = false

func begin_encounter() -> void:
	intro_played = true
	intro_started.emit()
	state = State.CHASE

func _ready() -> void:
	%HealthComponent.changed.connect(_on_health_changed)
	%HealthComponent.depleted.connect(_on_defeated)

func _on_health_changed(current: float, maximum: float) -> void:
	var ratio := current / maximum
	if phase_index < phase_thresholds.size() and ratio <= phase_thresholds[phase_index]:
		phase_index += 1
		aggression = minf(1.0, aggression + 0.2)
		GameEvents.boss_phase_changed.emit(boss_id, phase_index)

func _on_defeated() -> void:
	state = State.DEAD
	defeated.emit()
