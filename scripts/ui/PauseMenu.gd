class_name PauseMenu
extends CanvasLayer

@onready var resume_button: Button = $Panel/Actions/ResumeButton
@onready var retry_button: Button = $Panel/Actions/RetryButton
@onready var menu_button: Button = $Panel/Actions/MenuButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	resume_button.pressed.connect(resume)
	retry_button.pressed.connect(restart)
	menu_button.pressed.connect(quit_to_menu)
	hide()


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ESCAPE or event.keycode == KEY_ENTER:
			resume()
		elif event.keycode == KEY_R:
			restart()
		elif event.keycode == KEY_Q:
			quit_to_menu()


func resume() -> void:
	get_tree().paused = false
	hide()


func restart() -> void:
	get_tree().paused = false
	var loader := get_node_or_null("/root/SceneLoader")
	if loader and loader.has_method("reload_current_level"):
		loader.reload_current_level()


func quit_to_menu() -> void:
	var loader := get_node_or_null("/root/SceneLoader")
	if loader and loader.has_method("go_to_menu"):
		loader.go_to_menu()
	else:
		get_tree().quit()
