extends Node2D

@onready var sparks: GPUParticles2D = $Sparks
@onready var ring: Sprite2D = $Ring
@onready var flash: PointLight2D = $Flash

func _ready() -> void:
	ring.scale = Vector2(.2, .2)
	flash.energy = 3.0

	var tw := create_tween().set_parallel(true)
	tw.tween_property(ring, "scale", Vector2(1.2, 0.6), .5)\
		.set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tw.tween_property(ring, "modulate:a", 0, .5)
	tw.tween_property(flash, "energy", 0, .45)
	sparks.restart()
	sparks.finished.connect(queue_free)
