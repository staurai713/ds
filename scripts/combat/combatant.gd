extends Node
class_name Combatant

signal action_started(action: CombatAction)
signal staggered
signal parried(attacker: Node)

@export var weapon_actions: Array[CombatAction] = []
@export var poise: float = 40.0
@export var guard_angle_degrees: float = 110.0
@export var perfect_block_window: float = 0.14
@onready var stamina: StaminaComponent = %StaminaComponent
@onready var health: HealthComponent = %HealthComponent
var current_poise: float
var blocking: bool = false
var parry_active: bool = false
var hyper_armor: bool = false

func _ready() -> void:
	current_poise = poise
	GameEvents.damage_requested.connect(_on_damage_requested)

func start_action(action: CombatAction) -> bool:
	if not stamina.spend(action.stamina_cost):
		return false
	hyper_armor = action.grants_hyper_armor
	action_started.emit(action)
	GameEvents.audio_event_requested.emit(action.audio_event, owner.global_position if owner is Node3D else Vector3.ZERO)
	return true

func _on_damage_requested(hit: HitData) -> void:
	if not owner is Node3D:
		return
	if parry_active and hit.can_be_parried:
		parried.emit(null)
		return
	var final_damage := hit.damage
	if blocking and _is_guarding(hit.direction):
		final_damage *= 0.22
		stamina.spend(hit.stamina_damage, 0.7)
	health.apply_damage(final_damage)
	current_poise -= hit.poise_damage
	if current_poise <= 0.0 and not hyper_armor:
		current_poise = poise
		staggered.emit()

func _is_guarding(incoming_direction: Vector3) -> bool:
	var forward := -owner.global_transform.basis.z.normalized()
	return rad_to_deg(forward.angle_to(-incoming_direction.normalized())) <= guard_angle_degrees * 0.5
