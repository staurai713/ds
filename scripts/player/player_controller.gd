extends CharacterBody3D
class_name PlayerController

@export var walk_speed: float = 3.0
@export var run_speed: float = 5.2
@export var sprint_speed: float = 7.4
@export var roll_impulse: float = 8.0
@export var jump_velocity: float = 4.5
@export var gravity: float = 18.0
@onready var stamina: StaminaComponent = %StaminaComponent
@onready var combatant: Combatant = %Combatant
@onready var lock_on: LockOnController = %LockOnController
var movement_locked: bool = false
var crouching: bool = false
var swimming: bool = false

func _physics_process(delta: float) -> void:
	var input := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var speed := sprint_speed if Input.is_action_pressed("sprint") and stamina.spend(0.18, 0.15) else run_speed
	if movement_locked:
		speed = walk_speed
	var direction := (global_transform.basis * Vector3(input.x, 0.0, input.y)).normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if not is_on_floor() and not swimming:
		velocity.y -= gravity * delta
	if Input.is_action_just_pressed("dodge"):
		_roll_or_backstep(direction)
	if Input.is_action_just_pressed("lock_on"):
		lock_on.toggle_lock()
	_handle_combat_inputs()
	move_and_slide()

func _handle_combat_inputs() -> void:
	if Input.is_action_pressed("block"):
		combatant.blocking = true
	else:
		combatant.blocking = false
	if Input.is_action_just_pressed("parry"):
		combatant.parry_active = true
		get_tree().create_timer(0.18).timeout.connect(func() -> void: combatant.parry_active = false)
	if Input.is_action_just_pressed("light_attack") and combatant.weapon_actions.size() > 0:
		combatant.start_action(combatant.weapon_actions[0])
	if Input.is_action_just_pressed("heavy_attack") and combatant.weapon_actions.size() > 1:
		combatant.start_action(combatant.weapon_actions[1])

func _roll_or_backstep(direction: Vector3) -> void:
	if not stamina.spend(24.0):
		return
	var roll_direction := direction if direction.length() > 0.1 else global_transform.basis.z
	velocity += roll_direction.normalized() * roll_impulse

func mantle(ledge_position: Vector3) -> void:
	global_position = ledge_position

func climb_ladder(axis: Vector3, delta: float) -> void:
	velocity = axis * Input.get_axis("move_back", "move_forward") * walk_speed
