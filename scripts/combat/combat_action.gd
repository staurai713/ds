extends Resource
class_name CombatAction

enum ActionKind { LIGHT, HEAVY, CHARGED, RUNNING, JUMPING, ROLLING, BACKSTEP, WEAPON_ART, SPELL, BOW, THROWABLE, RIPOSTE }

@export var id: StringName
@export var kind: ActionKind = ActionKind.LIGHT
@export var stamina_cost: float = 18.0
@export var damage_multiplier: float = 1.0
@export var poise_damage: float = 10.0
@export var startup_seconds: float = 0.18
@export var active_seconds: float = 0.22
@export var recovery_seconds: float = 0.35
@export var combo_next: Array[StringName] = []
@export var grants_hyper_armor: bool = false
@export var animation_name: StringName
@export var audio_event: StringName
