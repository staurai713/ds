extends Node
class_name HealthComponent

signal depleted
signal changed(current: float, maximum: float)

@export var max_health: float = 100.0
@export var actor_id: StringName
var current_health: float

func _ready() -> void:
	current_health = max_health
	changed.emit(current_health, max_health)

func apply_damage(amount: float) -> void:
	current_health = clampf(current_health - amount, 0.0, max_health)
	changed.emit(current_health, max_health)
	GameEvents.health_changed.emit(owner, current_health, max_health)
	if is_zero_approx(current_health):
		depleted.emit()
		GameEvents.actor_died.emit(actor_id)

func heal(amount: float) -> void:
	current_health = clampf(current_health + amount, 0.0, max_health)
	changed.emit(current_health, max_health)
