class_name SweetSlug
extends CharacterBody2D

@export var patrol_speed: float = 70.0
@export var patrol_distance: float = 160.0

const STOMP_TOP_TOLERANCE := 16.0
const STOMP_MIN_VERTICAL_SPEED := -20.0
const EDGE_PROBE_X := 34.0
const EDGE_PROBE_Y := 8.0
const EDGE_PROBE_DEPTH := 42.0

var start_x: float
var direction: float = -1.0
var defeated: bool = false
@onready var sprite: Sprite2D = $Sprite2D
@onready var body_shape: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	start_x = global_position.x


func _physics_process(delta: float) -> void:
	if defeated:
		return
	if is_on_floor() and _is_ledge_ahead():
		_turn_around()
	velocity.x = direction * patrol_speed
	velocity.y += ProjectSettings.get_setting("physics/2d/default_gravity") * delta
	move_and_slide()
	if abs(global_position.x - start_x) >= patrol_distance or is_on_wall():
		_turn_around()


func stomp() -> void:
	defeated = true
	velocity = Vector2.ZERO
	sprite.frame = 2
	_play_sfx("stomp")
	await get_tree().create_timer(0.18).timeout
	queue_free()


func _on_hurtbox_body_entered(body: Node) -> void:
	if defeated or not body is PlayerController:
		return
	var player := body as PlayerController
	if _is_stomp_contact(player):
		player.bounce_from_enemy()
		stomp()
	else:
		_damage_player(player)


func _is_stomp_contact(player: PlayerController) -> bool:
	if player.velocity.y < STOMP_MIN_VERTICAL_SPEED:
		return false
	var player_shape := player.get_node_or_null("CollisionShape2D") as CollisionShape2D
	if not player_shape or not body_shape:
		return player.global_position.y < global_position.y
	var player_bottom := player_shape.global_position.y + _shape_half_height(player_shape.shape)
	var enemy_top := body_shape.global_position.y - _shape_half_height(body_shape.shape)
	return player_bottom <= enemy_top + STOMP_TOP_TOLERANCE


func _shape_half_height(shape: Shape2D) -> float:
	if shape is RectangleShape2D:
		return (shape as RectangleShape2D).size.y * 0.5
	if shape is CapsuleShape2D:
		return (shape as CapsuleShape2D).height * 0.5
	return 0.0


func _damage_player(player: PlayerController) -> void:
	var controller := get_tree().get_first_node_in_group("level_controller")
	if controller and controller.has_method("damage_player"):
		controller.damage_player()
	else:
		player.take_damage()


func _is_ledge_ahead() -> bool:
	var origin := global_position + Vector2(direction * EDGE_PROBE_X, EDGE_PROBE_Y)
	var target := origin + Vector2(0, EDGE_PROBE_DEPTH)
	var query := PhysicsRayQueryParameters2D.create(origin, target)
	query.exclude = [get_rid()]
	var hit := get_world_2d().direct_space_state.intersect_ray(query)
	return hit.is_empty()


func _turn_around() -> void:
	direction *= -1.0
	sprite.flip_h = direction > 0.0


func _play_sfx(name: String) -> void:
	var audio := get_node_or_null("/root/AudioManager")
	if audio and audio.has_method("play_sfx"):
		audio.play_sfx(name)
