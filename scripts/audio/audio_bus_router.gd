extends Node

@export var event_to_bus: Dictionary[StringName, StringName] = {&"boss_phase": &"Music", &"footstep": &"SFX", &"ui_dialogue_open": &"UI"}

func _ready() -> void:
	GameEvents.audio_event_requested.connect(_on_audio_event)

func _on_audio_event(event_id: StringName, origin: Vector3) -> void:
	# Placeholder hook for Wwise/FMOD/native AudioStreamPlayer3D integration.
	print("Audio event %s at %s on %s" % [event_id, origin, event_to_bus.get(event_id, &"SFX")])
