extends CanvasLayer

@onready var levels_panel: Panel = $Root/LevelsPanel
@onready var settings_panel: Panel = $Root/SettingsPanel
@onready var help_panel: Panel = $Root/HelpPanel

var audio_enabled := true
var fullscreen_enabled := false


func _ready() -> void:
	_close_panels()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:
			_start_game()
		elif event.keycode == KEY_Q or event.keycode == KEY_ESCAPE:
			if levels_panel.visible or settings_panel.visible or help_panel.visible:
				_close_panels()
			else:
				get_tree().quit()


func _on_start_pressed() -> void:
	_start_game()


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_levels_pressed() -> void:
	_show_panel(levels_panel)


func _on_settings_pressed() -> void:
	_show_panel(settings_panel)


func _on_help_pressed() -> void:
	_show_panel(help_panel)


func _on_audio_toggle_pressed() -> void:
	audio_enabled = not audio_enabled
	AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), not audio_enabled)


func _on_fullscreen_toggle_pressed() -> void:
	fullscreen_enabled = not fullscreen_enabled
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen_enabled else DisplayServer.WINDOW_MODE_WINDOWED)


func _on_level_1_pressed() -> void:
	_load_level(0)


func _on_level_2_pressed() -> void:
	_load_level(1)


func _on_level_3_pressed() -> void:
	_load_level(2)


func _on_close_overlay_pressed() -> void:
	_close_panels()


func _start_game() -> void:
	var loader := get_node_or_null("/root/SceneLoader")
	if loader and loader.has_method("start_game"):
		loader.start_game()


func _load_level(index: int) -> void:
	var loader := get_node_or_null("/root/SceneLoader")
	if loader and loader.has_method("load_level"):
		loader.load_level(index)


func _show_panel(panel: Panel) -> void:
	_close_panels()
	panel.visible = true


func _close_panels() -> void:
	if levels_panel:
		levels_panel.hide()
	if settings_panel:
		settings_panel.hide()
	if help_panel:
		help_panel.hide()
