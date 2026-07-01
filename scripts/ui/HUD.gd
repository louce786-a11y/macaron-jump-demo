class_name HUD
extends CanvasLayer

@onready var health_label: Label = $Root/Health
@onready var star_label: Label = $Root/Stars
@onready var level_label: Label = $Root/Level


func set_health(value: int) -> void:
	if health_label:
		health_label.text = "♥".repeat(max(value, 0))


func set_stars(value: int, total: int) -> void:
	if star_label:
		star_label.text = "%02d / %02d" % [value, total]


func set_level(number: int, title: String) -> void:
	if level_label:
		level_label.text = "Level %d  %s" % [number, title]
