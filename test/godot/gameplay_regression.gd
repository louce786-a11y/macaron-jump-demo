extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var scene: PackedScene = load("res://scenes/levels/Level01_CreamMeadow.tscn")
	var level: LevelController = scene.instantiate()
	root.add_child(level)
	await process_frame
	await physics_frame

	var previous_health: int = level.player.health
	level.player.invulnerable_time = 0.0
	level.player.global_position = Vector2(level.spawn_position.x, level.background_texture.get_height() + 160.0)
	await physics_frame
	await process_frame
	if not _check(level.player.health == previous_health - 1, "falling below the screen damages player"):
		return
	if not _check(level.player.global_position == level.spawn_position, "falling below the screen respawns player"):
		return

	var enemy: SweetSlug = _find_first_script(level, "res://scripts/enemies/SweetSlug.gd") as SweetSlug
	if not _check(enemy != null, "enemy exists for stomp regression"):
		return
	level.player.invulnerable_time = 0.0
	level.player.health = level.player.max_health
	level.player.velocity = Vector2.ZERO
	level.player.global_position = enemy.global_position + Vector2(0, -20)
	enemy._on_hurtbox_body_entered(level.player)
	await process_frame
	if not _check(level.player.health == level.player.max_health, "top contact on SweetSlug does not damage player"):
		return
	if not _check(enemy.defeated, "top contact on SweetSlug defeats enemy"):
		return
	var defeated_sprite: Sprite2D = enemy.get_node("Sprite2D")
	if not _check(defeated_sprite.frame == 2, "stomped SweetSlug uses dedicated defeated frame"):
		return
	if not _check(abs(defeated_sprite.scale.y - defeated_sprite.scale.x) <= 0.01, "stomped SweetSlug keeps authored sprite proportions"):
		return
	await create_timer(0.22).timeout

	level.queue_free()
	await process_frame

	var level_paths := [
		"res://scenes/levels/Level01_CreamMeadow.tscn",
		"res://scenes/levels/Level02_FrostingIslands.tscn",
		"res://scenes/levels/Level03_MacaronGate.tscn",
	]
	for path in level_paths:
		var packed: PackedScene = load(path)
		var item: LevelController = packed.instantiate()
		root.add_child(item)
		await process_frame
		var goal: GoalDoor = _find_first_script(item, "res://scripts/levels/GoalDoor.gd") as GoalDoor
		if not _check(goal != null, "goal exists in %s" % path):
			return
		var support_top := _supporting_platform_top(item, goal.global_position.x)
		var visual_bottom := _sprite_visual_bottom(goal.get_node("Sprite2D"))
		if not _check(abs(visual_bottom - support_top) <= 3.0, "goal visual bottom sits on platform in %s" % path):
			return
		for enemy_node in _find_nodes_with_script(item, "res://scripts/enemies/SweetSlug.gd"):
			var slug := enemy_node as SweetSlug
			for _index in 45:
				await physics_frame
			var enemy_support_top := _supporting_platform_top(item, slug.global_position.x)
			var collision_bottom := _collision_visual_bottom(slug.get_node("CollisionShape2D"))
			var enemy_visual_bottom := _sprite_visual_bottom(slug.get_node("Sprite2D"))
			if not _check(abs(collision_bottom - enemy_support_top) <= 3.0, "SweetSlug collision rests on platform in %s" % path):
				return
			if not _check(abs(enemy_visual_bottom - enemy_support_top) <= 3.0, "SweetSlug visual footprint sits on platform in %s" % path):
				return
		item.queue_free()
		await process_frame

	print("GAMEPLAY REGRESSION PASS")
	quit(0)


func _find_first_script(node: Node, script_path: String) -> Node:
	var script: Resource = node.get_script()
	if script and script.resource_path == script_path:
		return node
	for child in node.get_children():
		var found := _find_first_script(child, script_path)
		if found:
			return found
	return null


func _find_nodes_with_script(node: Node, script_path: String) -> Array[Node]:
	var matches: Array[Node] = []
	var script: Resource = node.get_script()
	if script and script.resource_path == script_path:
		matches.append(node)
	for child in node.get_children():
		matches.append_array(_find_nodes_with_script(child, script_path))
	return matches


func _supporting_platform_top(level: Node, x: float) -> float:
	for child in level.get_children():
		if not child.name.begins_with("Platform"):
			continue
		var shape_node: CollisionShape2D = child.get_node("CollisionShape2D")
		var rect: RectangleShape2D = shape_node.shape
		var left: float = child.global_position.x
		var right: float = child.global_position.x + rect.size.x
		if x >= left and x <= right:
			return child.global_position.y
	return INF


func _collision_visual_bottom(shape_node: CollisionShape2D) -> float:
	return shape_node.global_position.y + _shape_half_height(shape_node.shape)


func _sprite_visual_bottom(sprite: Sprite2D) -> float:
	var image := sprite.texture.get_image()
	var hframes: int = max(sprite.hframes, 1)
	var vframes: int = max(sprite.vframes, 1)
	var frame_size := Vector2i(image.get_width() / hframes, image.get_height() / vframes)
	var frame_x: int = sprite.frame % hframes
	var frame_y: int = sprite.frame / hframes
	var left: int = frame_x * frame_size.x
	var right: int = left + frame_size.x
	var top: int = frame_y * frame_size.y
	var bottom: int = top + frame_size.y - 1
	while bottom > 0:
		for x in range(left, right):
			if image.get_pixel(x, bottom).a > 0.05:
				var frame_local_y := float(bottom - top)
				var local_bottom := (frame_local_y - frame_size.y * 0.5) * sprite.scale.y
				return sprite.global_position.y + local_bottom
		bottom -= 1
	return sprite.global_position.y


func _shape_half_height(shape: Shape2D) -> float:
	if shape is RectangleShape2D:
		return (shape as RectangleShape2D).size.y * 0.5
	if shape is CapsuleShape2D:
		return (shape as CapsuleShape2D).height * 0.5
	return 0.0


func _check(condition: bool, message: String) -> bool:
	if condition:
		print("PASS: ", message)
		return true
	printerr("FAIL: ", message)
	quit(1)
	return false
