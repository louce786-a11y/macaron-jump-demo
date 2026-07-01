extends Node

var muted: bool = false


func play_sfx(_name: String) -> void:
	if muted:
		return
	# Placeholder-free audio hook: actual audio streams can be assigned later
	# without changing gameplay code.


func play_music(_name: String) -> void:
	if muted:
		return


func stop_music() -> void:
	pass
