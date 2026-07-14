extends Node3D
class_name AnimatedCharacterRig
## Procedural placeholder 3D character with runtime mesh parts and gameplay animation states.
## Replace meshes with imported skinned characters later while keeping this animation API.

enum RigStyle { ASH_WARDEN, GLOAM_HUSK, BELL_WARDEN }
enum AnimState { IDLE, WALK, RUN, SPRINT, DODGE, ATTACK_LIGHT, ATTACK_HEAVY, BLOCK, PARRY, STAGGER, DEATH }

@export var rig_style: RigStyle = RigStyle.ASH_WARDEN
@export var scale_multiplier: float = 1.0
@export var weapon_length: float = 1.2
@export var cloak_enabled: bool = true

var state: AnimState = AnimState.IDLE
var locomotion_speed: float = 0.0
var _time: float = 0.0
var _state_time: float = 0.0
var _parts: Dictionary[StringName, Node3D] = {}

func _ready() -> void:
	_build_rig()
	_create_animation_player()
	play_state(AnimState.IDLE)

func _process(delta: float) -> void:
	_time += delta
	_state_time += delta
	_apply_procedural_pose(delta)

func set_locomotion(speed: float, is_sprinting: bool = false) -> void:
	locomotion_speed = speed
	if state in [AnimState.ATTACK_LIGHT, AnimState.ATTACK_HEAVY, AnimState.DODGE, AnimState.PARRY, AnimState.STAGGER, AnimState.DEATH]:
		return
	if speed < 0.1:
		play_state(AnimState.IDLE)
	elif is_sprinting:
		play_state(AnimState.SPRINT)
	elif speed > 4.0:
		play_state(AnimState.RUN)
	else:
		play_state(AnimState.WALK)

func play_state(next_state: AnimState) -> void:
	if state == AnimState.DEATH:
		return
	state = next_state
	_state_time = 0.0

func _build_rig() -> void:
	var palette := _palette_for_style()
	_parts[&"hips"] = _part(&"hips", Vector3(0.0, 0.95, 0.0), Vector3(0.46, 0.28, 0.28), palette[&"cloth"])
	_parts[&"torso"] = _part(&"torso", Vector3(0.0, 1.35, 0.0), Vector3(0.62, 0.72, 0.34), palette[&"armor"])
	_parts[&"head"] = _part(&"head", Vector3(0.0, 1.86, 0.0), Vector3(0.34, 0.34, 0.34), palette[&"skin"], true)
	_parts[&"left_arm"] = _part(&"left_arm", Vector3(-0.48, 1.36, 0.0), Vector3(0.18, 0.68, 0.18), palette[&"armor"])
	_parts[&"right_arm"] = _part(&"right_arm", Vector3(0.48, 1.36, 0.0), Vector3(0.18, 0.68, 0.18), palette[&"armor"])
	_parts[&"left_leg"] = _part(&"left_leg", Vector3(-0.18, 0.48, 0.0), Vector3(0.2, 0.82, 0.2), palette[&"cloth"])
	_parts[&"right_leg"] = _part(&"right_leg", Vector3(0.18, 0.48, 0.0), Vector3(0.2, 0.82, 0.2), palette[&"cloth"])
	_parts[&"weapon"] = _part(&"weapon", Vector3(0.68, 1.12, -0.18), Vector3(0.08, weapon_length, 0.08), palette[&"metal"])
	_parts[&"weapon"].rotation_degrees = Vector3(52.0, 0.0, -18.0)
	if cloak_enabled:
		_parts[&"cloak"] = _part(&"cloak", Vector3(0.0, 1.15, 0.22), Vector3(0.72, 0.96, 0.08), palette[&"cloak"])
	scale = Vector3.ONE * scale_multiplier

func _part(part_name: StringName, pos: Vector3, size: Vector3, color: Color, sphere: bool = false) -> Node3D:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = String(part_name)
	var mesh: Mesh
	if sphere:
		var sphere_mesh := SphereMesh.new()
		sphere_mesh.radius = size.x * 0.5
		sphere_mesh.height = size.y
		mesh = sphere_mesh
	else:
		var box := BoxMesh.new()
		box.size = size
		mesh = box
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.82
	material.metallic = 0.25 if part_name == &"weapon" else 0.0
	mesh.surface_set_material(0, material)
	mesh_instance.mesh = mesh
	mesh_instance.position = pos
	add_child(mesh_instance)
	return mesh_instance

func _palette_for_style() -> Dictionary[StringName, Color]:
	match rig_style:
		RigStyle.GLOAM_HUSK:
			return {&"armor": Color(0.18, 0.16, 0.20), &"cloth": Color(0.08, 0.07, 0.09), &"skin": Color(0.35, 0.38, 0.42), &"metal": Color(0.45, 0.42, 0.36), &"cloak": Color(0.05, 0.04, 0.06)}
		RigStyle.BELL_WARDEN:
			return {&"armor": Color(0.42, 0.30, 0.14), &"cloth": Color(0.16, 0.09, 0.05), &"skin": Color(0.52, 0.45, 0.34), &"metal": Color(0.80, 0.58, 0.24), &"cloak": Color(0.18, 0.05, 0.02)}
		_:
			return {&"armor": Color(0.24, 0.24, 0.28), &"cloth": Color(0.10, 0.08, 0.07), &"skin": Color(0.55, 0.48, 0.42), &"metal": Color(0.68, 0.66, 0.60), &"cloak": Color(0.09, 0.03, 0.02)}

func _create_animation_player() -> void:
	var player := AnimationPlayer.new()
	player.name = "AnimationPlayer"
	add_child(player)
	# Placeholder AnimationPlayer is present so imported AAA rigs can map the same state names.
	var library := AnimationLibrary.new()
	player.add_animation_library(StringName(), library)
	for name in [&"idle", &"walk", &"run", &"sprint", &"dodge", &"attack_light", &"attack_heavy", &"block", &"parry", &"stagger", &"death"]:
		var animation := Animation.new()
		animation.length = 1.0
		library.add_animation(name, animation)

func _apply_procedural_pose(_delta: float) -> void:
	var stride := _stride_amount()
	var swing := sin(_time * _stride_frequency()) * stride
	_parts[&"left_leg"].rotation_degrees.x = swing
	_parts[&"right_leg"].rotation_degrees.x = -swing
	_parts[&"left_arm"].rotation_degrees.x = -swing * 0.65
	_parts[&"right_arm"].rotation_degrees.x = swing * 0.65
	_parts[&"torso"].position.y = 1.35 + sin(_time * 2.0) * 0.025
	if cloak_enabled and _parts.has(&"cloak"):
		_parts[&"cloak"].rotation_degrees.x = -8.0 + absf(swing) * 0.08
	match state:
		AnimState.BLOCK:
			_parts[&"left_arm"].rotation_degrees = Vector3(-75.0, 0.0, -38.0)
			_parts[&"right_arm"].rotation_degrees = Vector3(-42.0, 0.0, 22.0)
		AnimState.PARRY:
			_parts[&"right_arm"].rotation_degrees = Vector3(-120.0 + _state_time * 380.0, 0.0, 52.0)
			_return_to_idle_after(0.28)
		AnimState.ATTACK_LIGHT:
			_parts[&"right_arm"].rotation_degrees = Vector3(-120.0 + _state_time * 360.0, -25.0, -35.0)
			_return_to_idle_after(0.42)
		AnimState.ATTACK_HEAVY:
			_parts[&"torso"].rotation_degrees.y = sin(_state_time * 8.0) * 18.0
			_parts[&"right_arm"].rotation_degrees = Vector3(-150.0 + _state_time * 300.0, -38.0, -48.0)
			_return_to_idle_after(0.68)
		AnimState.DODGE:
			rotation_degrees.x = -18.0 * maxf(0.0, 1.0 - _state_time * 3.0)
			_return_to_idle_after(0.36)
		AnimState.STAGGER:
			_parts[&"torso"].rotation_degrees.x = 18.0
			_return_to_idle_after(0.5)
		AnimState.DEATH:
			rotation_degrees.x = -82.0
		_:
			_parts[&"torso"].rotation_degrees.y = 0.0

func _stride_amount() -> float:
	match state:
		AnimState.WALK: return 18.0
		AnimState.RUN: return 32.0
		AnimState.SPRINT: return 44.0
		_: return 4.0

func _stride_frequency() -> float:
	match state:
		AnimState.WALK: return 4.0
		AnimState.RUN: return 7.0
		AnimState.SPRINT: return 9.5
		_: return 1.6

func _return_to_idle_after(seconds: float) -> void:
	if _state_time >= seconds:
		play_state(AnimState.IDLE)
