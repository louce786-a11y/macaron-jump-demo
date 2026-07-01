class_name GoalDoor
extends Area2D

var triggered: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node) -> void:
	if triggered or not body is PlayerController:
		return
	triggered = true
	_play_sfx("win")
	var controller := get_tree().get_first_node_in_group("level_controller")
	if controller and controller.has_method("complete_level"):
		controller.complete_level()


func _play_sfx(name: String) -> void:
	var audio := get_node_or_null("/root/AudioManager")
	if audio and audio.has_method("play_sfx"):
		audio.play_sfx(name)
