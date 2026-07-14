extends Resource
class_name HitData

@export var attacker_id: StringName
@export var damage: float = 10.0
@export var poise_damage: float = 8.0
@export var stamina_damage: float = 12.0
@export var knockback: float = 2.0
@export var element: StringName = &"physical"
@export var can_be_parried: bool = true
@export var hyper_armor_break: bool = false
var origin: Vector3 = Vector3.ZERO
var direction: Vector3 = Vector3.FORWARD
