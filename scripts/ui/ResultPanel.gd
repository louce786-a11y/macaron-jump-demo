class_name ResultPanel
extends CanvasLayer

@onready var panel: TextureRect = $Panel
@onready var title_label: Label = $Panel/Title
@onready var detail_label: Label = $Panel/Detail
@onready var next_button: Button = $Panel/Actions/NextButton
@onready var retry_button: Button = $Panel/Actions/RetryButton
@onready var menu_button: Button = $Panel/Actions/MenuButton

var result_won := false
var result_demo_complete := false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	next_button.pressed.connect(_on_next_pressed)
	retry_button.pressed.connect(_on_retry_pressed)
	menu_button.pressed.connect(_on_menu_pressed)
	hide()


func show_result(won: bool, level_title: String, stars: int, total: int, demo_complete: bool) -> void:
	result_won = won
	result_demo_complete = demo_complete
	show()
	get_tree().paused = true
	if won:
		title_label.text = "Demo Complete!" if demo_complete else "Stage Clear!"
		detail_label.text = "%s\nStars %02d / %02d" % [level_title, stars, total]
		next_button.text = "Menu" if demo_complete else "Next"
		next_button.visible = true
		next_button.disabled = false
	else:
		title_label.text = "Try Again"
		detail_label.text = level_title
		next_button.visible = false
		next_button.disabled = true


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ENTER and result_won:
			_activate_next()
		elif event.keycode == KEY_R:
			_on_retry_pressed()
		elif event.keycode == KEY_Q:
			_on_menu_pressed()


func _on_next_pressed() -> void:
	if result_won:
		_activate_next()


func _on_retry_pressed() -> void:
	get_tree().paused = false
	_call_loader("reload_current_level")


func _on_menu_pressed() -> void:
	get_tree().paused = false
	_call_loader("go_to_menu")


func _activate_next() -> void:
	get_tree().paused = false
	if result_demo_complete:
		_call_loader("go_to_menu")
	else:
		_call_loader("load_next_level")


func _call_loader(method: String) -> void:
	var loader := get_node_or_null("/root/SceneLoader")
	if loader and loader.has_method(method):
		loader.call(method)
	elif method == "go_to_menu":
		get_tree().quit()
