extends Resource
class_name CharacterProfile

@export var character_name: String = "Ash-Warden"
@export var origin_class: StringName = &"cinder_vagrant"
@export var level: int = 1
@export var attributes: Dictionary[StringName, int] = {&"vigor": 10, &"endurance": 10, &"might": 10, &"finesse": 10, &"will": 10, &"resolve": 10}
@export var skill_tree_unlocks: Array[StringName] = []
@export var reputation: Dictionary[StringName, int] = {}

func attribute(name: StringName) -> int:
	return attributes.get(name, 0)
