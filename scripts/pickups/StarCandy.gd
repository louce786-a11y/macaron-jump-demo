class_name StarCandy
extends Area2D

var collected: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	rotation += delta * 1.8
	position.y += sin(Time.get_ticks_msec() * 0.004) * 0.08


func _on_body_entered(body: Node) -> void:
	if collected or not body is PlayerController:
		return
	collected = true
	_play_sfx("collect")
	var controller := get_tree().get_first_node_in_group("level_controller")
	if controller and controller.has_method("collect_star"):
		controller.collect_star()
	queue_free()


func _play_sfx(name: String) -> void:
	var audio := get_node_or_null("/root/AudioManager")
	if audio and audio.has_method("play_sfx"):
		audio.play_sfx(name)
