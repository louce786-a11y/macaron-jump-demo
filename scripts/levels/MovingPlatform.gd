class_name MovingPlatform
extends AnimatableBody2D

@export var target_offset: Vector2 = Vector2(180, 0)
@export var duration: float = 2.4

var start_position: Vector2
var elapsed: float = 0.0


func _ready() -> void:
	start_position = position


func _physics_process(delta: float) -> void:
	elapsed += delta
	var t := (sin((elapsed / duration) * TAU - PI / 2.0) + 1.0) * 0.5
	position = start_position.lerp(start_position + target_offset, t)
