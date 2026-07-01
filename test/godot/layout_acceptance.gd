extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	if not _check(ProjectSettings.get_setting("display/window/stretch/mode", "") == "viewport", "window stretch scales the authored viewport"):
		return
	if not _check(ProjectSettings.get_setting("display/window/stretch/aspect", "") == "keep", "window stretch keeps aspect and enlarges content"):
		return

	var menu_scene: PackedScene = load("res://scenes/Menu.tscn")
	var menu := menu_scene.instantiate()
	root.add_child(menu)
	await process_frame
	if not _check(menu.has_node("Root/Panel"), "initial menu has panel"):
		return
	var menu_panel: Control = menu.get_node("Root/Panel")
	if not _check(menu_panel.anchor_left == 0.5 and menu_panel.anchor_top == 0.5, "initial menu panel is centered by anchors"):
		return
	var menu_background: TextureRect = menu.get_node("Root/Background")
	if not _check(menu_background.texture != null and menu_background.texture.resource_path == "res://assets/generated/start_menu_cn.png", "initial menu uses approved Chinese startup image"):
		return
	if not _check(menu.has_node("Root/Panel/StartButton") and menu.get_node("Root/Panel/StartButton").has_theme_stylebox_override("normal"), "initial menu start hotspot is interactive"):
		return
	if not _check(menu.has_node("Root/Panel/LevelsButton") and menu.has_node("Root/Panel/SettingsButton") and menu.has_node("Root/Panel/HelpButton") and menu.has_node("Root/Panel/QuitButton"), "initial menu exposes system entry hotspots"):
		return
	if not _check(menu.has_node("Root/Panel/AudioToggleButton") and menu.has_node("Root/Panel/FullscreenToggleButton"), "initial menu exposes gameplay configuration hotspots"):
		return
	menu.queue_free()
	await process_frame

	var scene: PackedScene = load("res://scenes/levels/Level01_CreamMeadow.tscn")
	var level := scene.instantiate()
	root.add_child(level)
	await process_frame
	await process_frame

	var platform := _find_first_platform(level)
	if not _check(platform != null, "platform exists"):
		return
	var platform_sprite := platform.get_node_or_null("Visual")
	if not _check(platform_sprite != null, "platform has named visual sprite"):
		return
	var platform_shape := platform.get_node_or_null("CollisionShape2D")
	if not _check(platform_shape != null, "platform has collision"):
		return
	if not _check(abs(platform_sprite.position.y) <= 2.0, "platform visual top aligns with collision top"):
		return
	var player: Node = level.player
	if not _check(player != null, "player exists"):
		return
	if not _check(level.hud != null and level.hud.get_node_or_null("Root/Panel") == null, "hud does not show raw ui atlas fragment"):
		return
	var health_label: Label = level.hud.get_node("Root/Health")
	var stars_label: Label = level.hud.get_node("Root/Stars")
	var star_icon: Label = level.hud.get_node_or_null("Root/StarIcon")
	var level_label: Label = level.hud.get_node("Root/Level")
	if not _check(health_label.get_theme_color("font_color").r > 0.8 and health_label.get_theme_color("font_color").g < 0.35, "hud hearts use strawberry red"):
		return
	if not _check(star_icon != null and star_icon.get_theme_color("font_color").r > 0.9 and star_icon.get_theme_color("font_color").g > 0.65, "hud star icon uses butter yellow"):
		return
	if not _check(_has_readable_text_treatment(health_label), "hud hearts have readable outline"):
		return
	if not _check(_has_readable_text_treatment(stars_label), "hud star counter has readable outline"):
		return
	if not _check(_has_readable_text_treatment(level_label), "hud level label has readable outline"):
		return
	if not _check(level.hud.has_node("Root/HealthSurface") and level.hud.has_node("Root/StarsSurface") and level.hud.has_node("Root/LevelSurface"), "hud uses dessert themed readable surfaces"):
		return
	var player_sprite: Sprite2D = player.get_node("Sprite2D")
	var player_shape: CollisionShape2D = player.get_node("CollisionShape2D")
	var capsule: CapsuleShape2D = player_shape.shape
	var sprite_bottom := player_sprite.position.y + player_sprite.texture.get_height() * player_sprite.scale.y * 0.5
	var collision_bottom := player_shape.position.y + capsule.height * 0.5
	if not _check(abs(sprite_bottom - collision_bottom) <= 4.0, "player visible footprint aligns with collision"):
		return
	if not _check(abs(player.global_position.y + collision_bottom - platform.global_position.y) <= 2.0, "player starts on first platform surface"):
		return
	var camera: Camera2D = player.get_node("Camera2D")
	if not _check(camera.limit_bottom <= level.background_texture.get_height(), "camera bottom stays inside background image"):
		return

	level._toggle_pause()
	await process_frame
	var pause: Node = level.pause_menu
	if not _check(pause != null and pause.visible, "pause menu visible after pause"):
		return
	if not _check(pause.has_node("Panel/Actions/ResumeButton"), "pause menu has resume button"):
		return
	if not _check(pause.has_node("Panel/Actions/RetryButton"), "pause menu has retry button"):
		return
	if not _check(pause.has_node("Panel/Actions/MenuButton"), "pause menu has menu button"):
		return
	if not _check(pause.get_node("Panel").anchor_left == 0.5 and pause.get_node("Panel").anchor_top == 0.5, "pause panel is centered by anchors"):
		return
	if not _check(pause.get_node("Panel/Actions/ResumeButton").has_theme_stylebox_override("normal"), "pause buttons have custom style"):
		return
	level._toggle_pause()
	await process_frame

	level.complete_level()
	await process_frame
	var result: Node = level.result_panel
	if not _check(result != null and result.visible, "result panel visible after completion"):
		return
	if not _check(result.process_mode == Node.PROCESS_MODE_ALWAYS, "result panel accepts input while paused"):
		return
	if not _check(result.has_node("Panel/Actions/NextButton"), "result panel has next button"):
		return
	if not _check(result.has_node("Panel/Actions/RetryButton"), "result panel has retry button"):
		return
	if not _check(result.has_node("Panel/Actions/MenuButton"), "result panel has menu button"):
		return
	if not _check(result.get_node("Panel").anchor_left == 0.5 and result.get_node("Panel").anchor_top == 0.5, "result panel is centered by anchors"):
		return
	if not _check(result.get_node("Panel/Actions/NextButton").has_theme_stylebox_override("normal"), "result buttons have custom style"):
		return
	var result_title: Label = result.get_node("Panel/Title")
	var result_detail: Label = result.get_node("Panel/Detail")
	if not _check(_uses_cocoa_text(result_title) and _uses_cocoa_text(result_detail), "result panel text uses readable cocoa color"):
		return

	level.queue_free()
	await process_frame
	print("LAYOUT ACCEPTANCE PASS")
	quit(0)


func _find_first_platform(node: Node) -> Node:
	for child in node.get_children():
		if child.name.begins_with("Platform"):
			return child
		var found := _find_first_platform(child)
		if found:
			return found
	return null


func _has_readable_text_treatment(label: Label) -> bool:
	return label.get_theme_constant("outline_size") >= 5 and label.get_theme_color("font_outline_color").a >= 0.8


func _uses_cocoa_text(label: Label) -> bool:
	var color := label.get_theme_color("font_color")
	return color.r < 0.55 and color.g < 0.4 and color.b < 0.35


func _check(condition: bool, message: String) -> bool:
	if condition:
		print("PASS: ", message)
		return true
	printerr("FAIL: ", message)
	quit(1)
	return false
