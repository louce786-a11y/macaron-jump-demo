extends Node

const LEVELS: Array[String] = [
	"res://scenes/levels/Level01_CreamMeadow.tscn",
	"res://scenes/levels/Level02_FrostingIslands.tscn",
	"res://scenes/levels/Level03_MacaronGate.tscn",
]

var current_level_index: int = 0
var unlocked_level: int = 0
var total_stars: int = 0
var last_level_stars: int = 0


func _ready() -> void:
	_ensure_default_inputs()


func reset_run() -> void:
	current_level_index = 0
	total_stars = 0
	last_level_stars = 0


func level_path(index: int = current_level_index) -> String:
	return LEVELS[clamp(index, 0, LEVELS.size() - 1)]


func unlock_next_level() -> void:
	unlocked_level = max(unlocked_level, min(current_level_index + 1, LEVELS.size() - 1))


func is_final_level() -> bool:
	return current_level_index >= LEVELS.size() - 1


func _ensure_default_inputs() -> void:
	_add_keys("move_left", [KEY_A, KEY_LEFT])
	_add_keys("move_right", [KEY_D, KEY_RIGHT])
	_add_keys("jump", [KEY_SPACE, KEY_W, KEY_UP])
	_add_keys("pause", [KEY_ESCAPE, KEY_P])
	_add_keys("restart", [KEY_R])
	_add_keys("quit", [KEY_Q])


func _add_keys(action: StringName, keys: Array[int]) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	if not InputMap.action_get_events(action).is_empty():
		return
	for key in keys:
		var event := InputEventKey.new()
		event.keycode = key
		InputMap.action_add_event(action, event)
