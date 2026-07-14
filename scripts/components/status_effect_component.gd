extends Node
class_name StatusEffectComponent

signal status_applied(effect_id: StringName)
signal status_removed(effect_id: StringName)

var _timers: Dictionary[StringName, float] = {}
var _rates: Dictionary[StringName, float] = {}

func apply(effect_id: StringName, duration: float, tick_rate: float = 1.0) -> void:
	_timers[effect_id] = duration
	_rates[effect_id] = tick_rate
	status_applied.emit(effect_id)

func _process(delta: float) -> void:
	for effect_id: StringName in _timers.keys():
		_timers[effect_id] -= delta
		if _timers[effect_id] <= 0.0:
			_timers.erase(effect_id)
			_rates.erase(effect_id)
			status_removed.emit(effect_id)
