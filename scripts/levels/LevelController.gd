class_name LevelController
extends Node2D

@export var level_index: int = 0
@export var level_title: String = "Level"
@export var background_texture: Texture2D

const PLAYER_SCENE := preload("res://scenes/player/Player.tscn")
const HUD_SCENE := preload("res://scenes/ui/HUD.tscn")
const PAUSE_SCENE := preload("res://scenes/ui/PauseMenu.tscn")
const RESULT_SCENE := preload("res://scenes/ui/ResultPanel.tscn")
const STAR_SCENE := preload("res://scenes/pickups/StarCandy.tscn")
const ENEMY_SCENE := preload("res://scenes/enemies/SweetSlug.tscn")
const GOAL_SCENE := preload("res://scenes/levels/GoalDoor.tscn")
const HAZARD_SCRIPT := preload("res://scripts/levels/Hazard.gd")
const PLATFORM_SCRIPT := preload("res://scripts/levels/MovingPlatform.gd")
const PLATFORM_TEXTURE := preload("res://assets/generated/platform_segment.png")
const MOVING_PLATFORM_TEXTURE := preload("res://assets/generated/platform_small.png")
const FALL_DEATH_MARGIN := 64.0

var player: PlayerController
var hud: HUD
var pause_menu: PauseMenu
var result_panel: ResultPanel
var spawn_position := Vector2(120, 500)
var stars_collected: int = 0
var total_stars: int = 0
var platform_count: int = 0


func _ready() -> void:
	var state := _game_state()
	if state:
		state.current_level_index = level_index
	_play_music("level")
	_build_level()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart") or (event is InputEventKey and event.pressed and event.keycode == KEY_R):
		restart_level()
	if event.is_action_pressed("quit") or (event is InputEventKey and event.pressed and event.keycode == KEY_Q):
		_go_to_menu()
	if event.is_action_pressed("pause") or (event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE):
		_toggle_pause()


func _physics_process(_delta: float) -> void:
	if player and player.global_position.y > _fall_death_y():
		damage_player()


func collect_star() -> void:
	stars_collected += 1
	var state := _game_state()
	if state:
		state.last_level_stars = stars_collected
		state.total_stars += 1
	if hud:
		hud.set_stars(stars_collected, total_stars)


func complete_level() -> void:
	var state := _game_state()
	if state and state.has_method("unlock_next_level"):
		state.unlock_next_level()
	if player:
		player.win_pose()
	if result_panel:
		var demo_complete := level_index >= 2
		if state and state.has_method("is_final_level"):
			demo_complete = state.is_final_level()
		result_panel.show_result(true, level_title, stars_collected, total_stars, demo_complete)


func restart_level() -> void:
	var loader := _scene_loader()
	if loader and loader.has_method("reload_current_level"):
		loader.reload_current_level()


func _on_player_died() -> void:
	if result_panel:
		result_panel.show_result(false, level_title, stars_collected, total_stars, false)


func _on_player_health_changed(value: int) -> void:
	if hud:
		hud.set_health(value)


func _toggle_pause() -> void:
	get_tree().paused = not get_tree().paused
	if pause_menu:
		pause_menu.visible = get_tree().paused


func _game_state() -> Node:
	return get_node_or_null("/root/GameState")


func _scene_loader() -> Node:
	return get_node_or_null("/root/SceneLoader")


func _play_music(name: String) -> void:
	var audio := get_node_or_null("/root/AudioManager")
	if audio and audio.has_method("play_music"):
		audio.play_music(name)


func _go_to_menu() -> void:
	var loader := _scene_loader()
	if loader and loader.has_method("go_to_menu"):
		loader.go_to_menu()
	else:
		get_tree().quit()


func damage_player(amount: int = 1) -> void:
	if not player:
		return
	player.take_damage(amount)
	if player.health > 0:
		player.respawn(spawn_position)


func _fall_death_y() -> float:
	if background_texture:
		return background_texture.get_height() + FALL_DEATH_MARGIN
	return 720.0 + FALL_DEATH_MARGIN


func _build_level() -> void:
	_create_background()
	hud = HUD_SCENE.instantiate()
	add_child(hud)
	hud.set_level(level_index + 1, level_title)
	pause_menu = PAUSE_SCENE.instantiate()
	add_child(pause_menu)
	result_panel = RESULT_SCENE.instantiate()
	add_child(result_panel)

	_create_layout()
	player = PLAYER_SCENE.instantiate()
	player.global_position = spawn_position
	add_child(player)
	player.health_changed.connect(_on_player_health_changed)
	player.died.connect(_on_player_died)
	hud.set_health(player.health)
	hud.set_stars(0, total_stars)


func _create_background() -> void:
	if background_texture:
		var bg := Sprite2D.new()
		bg.texture = background_texture
		bg.centered = false
		bg.z_index = -100
		add_child(bg)


func _create_layout() -> void:
	var layouts := _layouts()
	var data: Dictionary = layouts[level_index]
	spawn_position = data["spawn"]
	for rect in data["platforms"]:
		_create_platform(rect)
	for rect in data.get("hazards", []):
		_create_hazard(rect)
	for pos in data["stars"]:
		_create_star(pos)
	for pos in data["enemies"]:
		_create_enemy(pos)
	for item in data.get("moving", []):
		_create_moving_platform(item)
	_create_goal(data["goal"])


func _create_platform(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	platform_count += 1
	body.name = "Platform%d" % platform_count
	body.position = rect.position
	var shape := CollisionShape2D.new()
	shape.name = "CollisionShape2D"
	var rectangle := RectangleShape2D.new()
	rectangle.size = rect.size
	shape.shape = rectangle
	shape.position = rect.size * 0.5
	body.add_child(shape)
	var sprite := Sprite2D.new()
	sprite.name = "Visual"
	sprite.texture = PLATFORM_TEXTURE
	sprite.centered = false
	sprite.scale = Vector2(rect.size.x / PLATFORM_TEXTURE.get_width(), rect.size.y / PLATFORM_TEXTURE.get_height())
	body.add_child(sprite)
	add_child(body)


func _create_hazard(rect: Rect2) -> void:
	var hazard := Area2D.new()
	hazard.set_script(HAZARD_SCRIPT)
	hazard.position = rect.position
	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = rect.size
	shape.shape = rectangle
	shape.position = rect.size * 0.5
	hazard.add_child(shape)
	hazard.body_entered.connect(hazard._on_body_entered)
	add_child(hazard)


func _create_star(pos: Vector2) -> void:
	var star := STAR_SCENE.instantiate()
	star.global_position = pos
	add_child(star)
	total_stars += 1


func _create_enemy(pos: Vector2) -> void:
	var enemy := ENEMY_SCENE.instantiate()
	enemy.global_position = pos
	add_child(enemy)


func _create_moving_platform(item: Dictionary) -> void:
	var body := AnimatableBody2D.new()
	body.set_script(PLATFORM_SCRIPT)
	body.name = "MovingPlatform"
	body.position = item["from"]
	body.target_offset = item["to"] - item["from"]
	var shape := CollisionShape2D.new()
	shape.name = "CollisionShape2D"
	var rectangle := RectangleShape2D.new()
	rectangle.size = Vector2(160, 28)
	shape.shape = rectangle
	shape.position = Vector2(80, 14)
	body.add_child(shape)
	var sprite := Sprite2D.new()
	sprite.name = "Visual"
	sprite.texture = MOVING_PLATFORM_TEXTURE
	sprite.centered = false
	sprite.scale = Vector2(160.0 / MOVING_PLATFORM_TEXTURE.get_width(), 28.0 / MOVING_PLATFORM_TEXTURE.get_height())
	body.add_child(sprite)
	add_child(body)


func _create_goal(pos: Vector2) -> void:
	var goal := GOAL_SCENE.instantiate()
	goal.global_position = pos
	add_child(goal)


func _layouts() -> Array[Dictionary]:
	return [
		{
			"spawn": Vector2(120, 591),
			"goal": Vector2(2200, 486),
			"platforms": [
				Rect2(0, 620, 700, 80), Rect2(820, 560, 360, 64), Rect2(1280, 500, 340, 64),
				Rect2(1720, 560, 650, 80), Rect2(420, 470, 180, 44), Rect2(1060, 400, 160, 44)
			],
			"hazards": [Rect2(700, 660, 120, 60), Rect2(1620, 660, 100, 60)],
			"stars": [Vector2(330, 540), Vector2(500, 390), Vector2(940, 490), Vector2(1120, 320), Vector2(1420, 420), Vector2(1830, 490), Vector2(2020, 490), Vector2(2240, 410)],
			"enemies": [Vector2(980, 510), Vector2(1880, 510)]
		},
		{
			"spawn": Vector2(100, 561),
			"goal": Vector2(2460, 356),
			"platforms": [
				Rect2(0, 590, 420, 80), Rect2(540, 520, 280, 58), Rect2(980, 455, 260, 58),
				Rect2(1420, 520, 280, 58), Rect2(1840, 455, 280, 58), Rect2(2280, 430, 420, 70)
			],
			"hazards": [Rect2(420, 660, 120, 60), Rect2(830, 660, 150, 60), Rect2(1710, 660, 120, 60)],
			"stars": [Vector2(250, 510), Vector2(620, 440), Vector2(760, 440), Vector2(1070, 380), Vector2(1180, 380), Vector2(1510, 440), Vector2(1930, 375), Vector2(2040, 375), Vector2(2350, 350), Vector2(2520, 350)],
			"enemies": [Vector2(680, 470), Vector2(1500, 470), Vector2(1960, 405)],
			"moving": [{"from": Vector2(1260, 380), "to": Vector2(1500, 380)}, {"from": Vector2(1720, 360), "to": Vector2(1720, 500)}]
		},
		{
			"spawn": Vector2(100, 591),
			"goal": Vector2(2860, 381),
			"platforms": [
				Rect2(0, 620, 380, 80), Rect2(480, 540, 260, 58), Rect2(860, 470, 230, 58),
				Rect2(1240, 560, 300, 58), Rect2(1660, 470, 240, 58), Rect2(2060, 400, 240, 58),
				Rect2(2460, 470, 260, 58), Rect2(2780, 455, 360, 70)
			],
			"hazards": [Rect2(380, 660, 100, 60), Rect2(740, 660, 120, 60), Rect2(1540, 660, 120, 60), Rect2(2300, 660, 160, 60)],
			"stars": [Vector2(230, 540), Vector2(570, 460), Vector2(660, 460), Vector2(940, 390), Vector2(1030, 390), Vector2(1330, 485), Vector2(1470, 485), Vector2(1750, 390), Vector2(2150, 320), Vector2(2550, 390), Vector2(2660, 390), Vector2(2890, 375)],
			"enemies": [Vector2(590, 490), Vector2(1320, 510), Vector2(1750, 420), Vector2(2570, 420)],
			"moving": [{"from": Vector2(1110, 390), "to": Vector2(1280, 330)}, {"from": Vector2(1900, 360), "to": Vector2(2100, 360)}, {"from": Vector2(2320, 330), "to": Vector2(2320, 500)}]
		}
	]
