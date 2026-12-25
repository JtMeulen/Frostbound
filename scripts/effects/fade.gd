extends CanvasLayer

@onready var fade_color: ColorRect = $ColorRect

func _ready() -> void:
	fade_color.modulate.a = 0.0

func fade_out() -> Signal:
	fade_color.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(fade_color, "modulate:a", 1.0, .5)
	return tw.finished

func fade_in() -> Signal:
	fade_color.modulate.a = 1.0
	var tw := create_tween()
	tw.tween_property(fade_color, "modulate:a", 0.0, .5)
	return tw.finished
