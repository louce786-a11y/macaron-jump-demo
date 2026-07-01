class_name Hazard
extends Area2D

@export var damage: int = 1


func _ready() -> void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node) -> void:
	if not body is PlayerController:
		return
	var controller := get_tree().get_first_node_in_group("level_controller")
	if controller and controller.has_method("damage_player"):
		controller.damage_player(damage)
	else:
		(body as PlayerController).take_damage(damage)
