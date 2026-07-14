extends Node3D
class_name LockOnController

@export var search_radius: float = 22.0
@export var hard_lock: bool = false
var current_target: Node3D

func toggle_lock() -> void:
	if current_target:
		current_target = null
	else:
		current_target = _find_best_target()
	GameEvents.lock_target_changed.emit(current_target)

func switch_target(direction: float) -> void:
	current_target = _find_best_target(direction)
	GameEvents.lock_target_changed.emit(current_target)

func _find_best_target(horizontal_bias: float = 0.0) -> Node3D:
	var candidates := get_tree().get_nodes_in_group("lock_targets")
	var best: Node3D
	var best_score := INF
	for candidate in candidates:
		if candidate is Node3D:
			var distance := global_position.distance_to(candidate.global_position)
			if distance <= search_radius:
				var score := distance - absf(horizontal_bias) * 2.0
				if score < best_score:
					best_score = score
					best = candidate
	return best
