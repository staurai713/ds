extends CharacterBody3D
class_name NPCActor

@export var npc_id: StringName
@export var dialogue_root: StringName
@export var shop_inventory: Inventory
@export var daily_routine: Dictionary[int, NodePath] = {}
@export var relationship: int = 0

func interact(player: Node) -> void:
	GameEvents.audio_event_requested.emit(&"ui_dialogue_open", global_position)
	print("Dialogue root: %s with %s" % [dialogue_root, player.name])
