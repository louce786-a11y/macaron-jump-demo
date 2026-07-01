class_name PlayerController
extends CharacterBody2D

signal health_changed(value: int)
signal died
signal reached_goal

@export var speed: float = 280.0
@export var acceleration: float = 1800.0
@export var friction: float = 2200.0
@export var jump_velocity: float = -560.0
@export var bounce_velocity: float = -420.0
@export var max_health: int = 3

var health: int = max_health
var invulnerable_time: float = 0.0
var locked: bool = false
var spawn_position: Vector2
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	spawn_position = global_position
	health = max_health
	health_changed.emit(health)


func _physics_process(delta: float) -> void:
	if locked:
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)
		velocity.y += gravity * delta
		move_and_slide()
		return

	if invulnerable_time > 0.0:
		invulnerable_time -= delta
		sprite.modulate.a = 0.45 if int(invulnerable_time * 16.0) % 2 == 0 else 1.0
	else:
		sprite.modulate.a = 1.0

	var direction := _axis()
	var target_speed := direction * speed
	var rate := acceleration if direction != 0.0 else friction
	velocity.x = move_toward(velocity.x, target_speed, rate * delta)

	if not is_on_floor():
		velocity.y += gravity * delta
	elif _jump_pressed():
		velocity.y = jump_velocity
		_play_sfx("jump")

	if direction != 0.0:
		sprite.flip_h = direction < 0.0

	move_and_slide()


func _axis() -> float:
	var value := Input.get_axis("move_left", "move_right")
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		value -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		value += 1.0
	return clamp(value, -1.0, 1.0)


func _jump_pressed() -> bool:
	return Input.is_action_just_pressed("jump") or Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP)


func take_damage(amount: int = 1) -> void:
	if invulnerable_time > 0.0 or locked:
		return
	health = max(health - amount, 0)
	invulnerable_time = 1.25
	health_changed.emit(health)
	_play_sfx("hurt")
	if health <= 0:
		locked = true
		died.emit()


func respawn(at_position: Vector2) -> void:
	global_position = at_position
	velocity = Vector2.ZERO
	invulnerable_time = 1.0


func bounce_from_enemy() -> void:
	velocity.y = bounce_velocity
	_play_sfx("stomp")


func win_pose() -> void:
	locked = true
	velocity = Vector2.ZERO
	reached_goal.emit()


func _play_sfx(name: String) -> void:
	var audio := get_node_or_null("/root/AudioManager")
	if audio and audio.has_method("play_sfx"):
		audio.play_sfx(name)
