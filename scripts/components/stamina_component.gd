extends Node
class_name StaminaComponent

signal changed(current: float, maximum: float)

@export var max_stamina: float = 120.0
@export var base_regen_per_second: float = 24.0
@export var exhausted_delay: float = 0.8
var current_stamina: float
var regen_scale: float = 1.0
var _regen_block_timer: float = 0.0

func _ready() -> void:
	current_stamina = max_stamina

func _physics_process(delta: float) -> void:
	if _regen_block_timer > 0.0:
		_regen_block_timer -= delta
		return
	current_stamina = minf(max_stamina, current_stamina + base_regen_per_second * regen_scale * delta)
	changed.emit(current_stamina, max_stamina)
	GameEvents.stamina_changed.emit(owner, current_stamina, max_stamina)

func spend(amount: float, regen_delay: float = 0.35) -> bool:
	if current_stamina < amount:
		_regen_block_timer = exhausted_delay
		return false
	current_stamina -= amount
	_regen_block_timer = regen_delay
	changed.emit(current_stamina, max_stamina)
	return true
