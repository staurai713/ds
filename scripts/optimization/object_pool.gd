extends Node
class_name ObjectPool

@export var pooled_scene: PackedScene
@export var initial_size: int = 16
var _available: Array[Node] = []

func _ready() -> void:
	for index in initial_size:
		var node := pooled_scene.instantiate()
		node.process_mode = Node.PROCESS_MODE_DISABLED
		add_child(node)
		_available.append(node)

func acquire() -> Node:
	var node := _available.pop_back() if not _available.is_empty() else pooled_scene.instantiate()
	node.process_mode = Node.PROCESS_MODE_INHERIT
	return node

func release(node: Node) -> void:
	node.process_mode = Node.PROCESS_MODE_DISABLED
	_available.append(node)
