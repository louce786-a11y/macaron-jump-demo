extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	root.size = Vector2i(1280, 720)
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://e2e/screenshots"))

	var menu_scene: PackedScene = load("res://scenes/Menu.tscn")
	var menu := menu_scene.instantiate()
	root.add_child(menu)
	await process_frame
	await process_frame
	_save_viewport("res://e2e/screenshots/start_menu_live.png")
	menu.queue_free()
	await process_frame

	var scene: PackedScene = load("res://scenes/levels/Level01_CreamMeadow.tscn")
	var level: LevelController = scene.instantiate()
	root.add_child(level)
	await process_frame
	await process_frame
	await process_frame
	_save_viewport("res://e2e/screenshots/level01_live.png")

	level.complete_level()
	await process_frame
	await process_frame
	_save_viewport("res://e2e/screenshots/level01_result.png")

	level.queue_free()
	await process_frame

	var level3_scene: PackedScene = load("res://scenes/levels/Level03_MacaronGate.tscn")
	var level3: LevelController = level3_scene.instantiate()
	root.add_child(level3)
	await process_frame
	level3.player.global_position = Vector2(2580, 416)
	var camera: Camera2D = level3.player.get_node("Camera2D")
	camera.position_smoothing_enabled = false
	camera.reset_smoothing()
	for _index in 20:
		await process_frame
	_save_viewport("res://e2e/screenshots/level03_goal_live.png")
	level3.queue_free()
	await process_frame
	print("SCREENSHOTS CAPTURED")
	quit(0)


func _save_viewport(path: String) -> void:
	var texture := root.get_texture()
	if texture == null:
		printerr("Viewport texture unavailable for ", path)
		quit(1)
		return
	var image := texture.get_image()
	if image == null:
		printerr("Viewport image unavailable for ", path)
		quit(1)
		return
	image.save_png(path)
