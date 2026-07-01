extends SceneTree

const LEVELS := [
	"res://scenes/levels/Level01_CreamMeadow.tscn",
	"res://scenes/levels/Level02_FrostingIslands.tscn",
	"res://scenes/levels/Level03_MacaronGate.tscn",
]


func _initialize() -> void:
	for path in LEVELS:
		var packed: PackedScene = load(path)
		if packed == null:
			printerr("Failed to load level: ", path)
			quit(1)
			return
		var level: Node = packed.instantiate()
		root.add_child(level)
		await process_frame
		if root.get_child_count() == 0:
			printerr("Level did not instantiate: ", path)
			quit(1)
			return
		level.queue_free()
		await process_frame
	quit(0)
