class_name HitPointMarker extends Label

func _ready() -> void:
	reset_size()                    # shrink to fit the text set in set_amount()
	pivot_offset = size / 2.0
	position -= size / 2.0          # centre the label on the spawn point
	
	var tw := create_tween().set_parallel(true)
	tw.tween_property(self, "position:y", position.y - 60, .8) \
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_property(self, "modulate:a", 0.0, 0.8).set_delay(0.3)
	tw.chain().tween_callback(queue_free)
	
func set_amount(amount: int, is_crit: bool) -> void:
	text = str(amount)
	if is_crit:
		add_theme_font_size_override("font_size", 72)
		add_theme_color_override("font_color", Color.GOLD)
