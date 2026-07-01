class_name HUD
extends CanvasLayer

@onready var heart_icons: Array[TextureRect] = [$Root/Heart1, $Root/Heart2, $Root/Heart3]
@onready var star_label: Label = $Root/Stars
@onready var level_label: Label = $Root/Level


func set_health(value: int) -> void:
	var visible_count: int = clamp(value, 0, heart_icons.size())
	for index in heart_icons.size():
		heart_icons[index].visible = index < visible_count


func set_stars(value: int, total: int) -> void:
	if star_label:
		star_label.text = "%02d / %02d" % [value, total]


func set_level(number: int, title: String) -> void:
	if level_label:
		level_label.text = "Level %d  %s" % [number, title]
