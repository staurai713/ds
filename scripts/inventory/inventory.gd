extends Resource
class_name Inventory

@export var owner_id: StringName
@export var equipment: Dictionary[StringName, StringName] = {}
@export var consumables: Dictionary[StringName, int] = {}
@export var quest_items: Array[StringName] = []
@export var materials: Dictionary[StringName, int] = {}
@export var quick_slots: Array[StringName] = []

func add_item(item_id: StringName, count: int = 1) -> void:
	consumables[item_id] = consumables.get(item_id, 0) + count
	GameEvents.inventory_changed.emit(owner_id)

func sort_ids(ids: Array[StringName]) -> Array[StringName]:
	ids.sort()
	return ids
