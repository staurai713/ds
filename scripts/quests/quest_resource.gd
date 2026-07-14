extends Resource
class_name QuestResource

@export var id: StringName
@export var title: String
@export_multiline var premise: String
@export var stages: Array[StringName] = []
@export var timed_seconds: float = 0.0
@export var faction_id: StringName
@export var ending_flags: Array[StringName] = []
