extends Sprite2D

func _ready() -> void:
	modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(self, "scale", Vector2(.5, .5), 0.1)
	tw.parallel().tween_property(self, "modulate:a", .5, 0.1)
	tw.tween_interval(0.2)
	tw.tween_property(self, "modulate:a", 0.0, 0.2)
	tw.tween_callback(queue_free)
