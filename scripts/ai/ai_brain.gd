extends CharacterBody3D
class_name AIBrain

enum Archetype { MELEE, ARCHER, MAGE, ASSASSIN, TANK, BEAST, FLYING, GIANT }
enum State { PATROL, GUARD, SEARCH, CHASE, RETREAT, FLANK, DEFEND, ABILITY, STAGGERED, DEAD }

@export var archetype: Archetype = Archetype.MELEE
@export var patrol_points: Array[NodePath] = []
@export var aggro_radius: float = 14.0
@export var attack_range: float = 2.1
@export var speed: float = 3.4
@onready var agent: NavigationAgent3D = %NavigationAgent3D
@onready var combatant: Combatant = %Combatant
@onready var visual_rig: AnimatedCharacterRig = get_node_or_null("AnimatedCharacterRig") as AnimatedCharacterRig
var state: State = State.PATROL
var target: Node3D
var aggression: float = 0.5

func _physics_process(delta: float) -> void:
	match state:
		State.PATROL, State.GUARD: _scan_for_target()
		State.CHASE: _chase(delta)
		State.FLANK: _flank(delta)
		State.RETREAT: _retreat(delta)
		State.ABILITY: _use_ability()
	if visual_rig != null:
		visual_rig.set_locomotion(Vector2(velocity.x, velocity.z).length(), false)
	move_and_slide()

func _scan_for_target() -> void:
	var players := get_tree().get_nodes_in_group("player")
	for player in players:
		if player is Node3D and global_position.distance_to(player.global_position) <= aggro_radius:
			target = player
			state = State.CHASE

func _chase(_delta: float) -> void:
	if target == null:
		state = State.SEARCH
		return
	agent.target_position = target.global_position
	var next := agent.get_next_path_position()
	velocity = global_position.direction_to(next) * speed
	if global_position.distance_to(target.global_position) <= attack_range:
		state = State.ABILITY

func _flank(_delta: float) -> void:
	if target:
		velocity = global_position.direction_to(target.global_position).cross(Vector3.UP).normalized() * speed

func _retreat(_delta: float) -> void:
	if target:
		velocity = target.global_position.direction_to(global_position) * speed

func _use_ability() -> void:
	if combatant.weapon_actions.size() > 0:
		if combatant.start_action(combatant.weapon_actions.pick_random()) and visual_rig != null:
			visual_rig.play_state(AnimatedCharacterRig.AnimState.ATTACK_LIGHT)
	state = State.CHASE
