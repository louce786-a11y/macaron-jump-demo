extends Node

const MENU_SCENE := "res://scenes/Menu.tscn"


func go_to_menu() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(MENU_SCENE)


func start_game() -> void:
	GameState.reset_run()
	load_level(0)


func load_level(index: int) -> void:
	get_tree().paused = false
	GameState.current_level_index = clamp(index, 0, GameState.LEVELS.size() - 1)
	get_tree().change_scene_to_file(GameState.level_path())


func reload_current_level() -> void:
	load_level(GameState.current_level_index)


func load_next_level() -> void:
	if GameState.is_final_level():
		go_to_menu()
	else:
		load_level(GameState.current_level_index + 1)
