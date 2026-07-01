extends SceneTree

const LEVEL_SPECS := [
	{
		"path": "res://scenes/levels/Level01_CreamMeadow.tscn",
		"min_stars": 8,
		"min_enemies": 2,
		"min_moving": 0,
	},
	{
		"path": "res://scenes/levels/Level02_FrostingIslands.tscn",
		"min_stars": 10,
		"min_enemies": 3,
		"min_moving": 2,
	},
	{
		"path": "res://scenes/levels/Level03_MacaronGate.tscn",
		"min_stars": 12,
		"min_enemies": 4,
		"min_moving": 3,
	},
]


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	for spec in LEVEL_SPECS:
		var scene: PackedScene = load(spec["path"])
		if not _check(scene != null, "level scene loads: %s" % spec["path"]):
			return
		var level := scene.instantiate()
		root.add_child(level)
		await process_frame
		await process_frame

		if not _check(level.player != null, "player exists in %s" % spec["path"]):
			return
		if not _check(level.hud != null, "HUD exists in %s" % spec["path"]):
			return
		if not _check(level.pause_menu != null, "pause menu exists in %s" % spec["path"]):
			return
		if not _check(level.result_panel != null, "result panel exists in %s" % spec["path"]):
			return
		if not _check(level.total_stars >= spec["min_stars"], "star count meets minimum in %s" % spec["path"]):
			return
		if not _check(_count_script(level, "res://scripts/enemies/SweetSlug.gd") >= spec["min_enemies"], "enemy count meets minimum in %s" % spec["path"]):
			return
		if not _check(_count_script(level, "res://scripts/levels/MovingPlatform.gd") >= spec["min_moving"], "moving platform count meets minimum in %s" % spec["path"]):
			return

		var previous_stars: int = level.stars_collected
		level.collect_star()
		if not _check(level.stars_collected == previous_stars + 1, "collect_star increments count in %s" % spec["path"]):
			return

		var previous_health: int = level.player.health
		level.damage_player()
		if not _check(level.player.health == previous_health - 1, "damage_player reduces health in %s" % spec["path"]):
			return
		if not _check(level.player.global_position == level.spawn_position, "damage respawns player in %s" % spec["path"]):
			return

		level._toggle_pause()
		if not _check(paused and level.pause_menu.visible, "pause opens pause menu in %s" % spec["path"]):
			return
		level.pause_menu.resume()
		if not _check(not paused and not level.pause_menu.visible, "pause menu resumes in %s" % spec["path"]):
			return

		level.complete_level()
		if not _check(paused and level.result_panel.visible, "complete_level shows result in %s" % spec["path"]):
			return
		paused = false

		level.queue_free()
		await process_frame

	print("ACCEPTANCE PASS: three-level macaron platformer core flow verified")
	quit(0)


func _count_script(node: Node, script_path: String) -> int:
	var total := 0
	var script: Resource = node.get_script()
	if script and script.resource_path == script_path:
		total += 1
	for child in node.get_children():
		total += _count_script(child, script_path)
	return total


func _check(condition: bool, message: String) -> bool:
	if condition:
		print("PASS: ", message)
		return true
	printerr("FAIL: ", message)
	quit(1)
	return false
