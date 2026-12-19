extends Interactable

func _ready() -> void:
	super()
	
	if Story.has_flag(Story.Flags.CASTLE_GATE_OPEN):
		queue_free()

func handle_interaction() -> void:
	var _is_forge_used := Story.has_flag(Story.Flags.FORGE_USED)
	
	if not _is_forge_used:
		print("You need to use the forge to equip your frost sword first")
		return
	
	interaction_zone.set_deferred("monitoring", false)

	var tw := create_tween()
	tw.tween_property(
		sprite, 
		"position", 
		Vector2(sprite.position.x, sprite.position.y - sprite.texture.get_height()), 
		1.0
	)
	tw.set_parallel().tween_property(sprite, "modulate:a", 0.0, 0.4).set_delay(0.3)
	await tw.finished
	
	Story.set_flag(Story.Flags.CASTLE_GATE_OPEN)
	queue_free()
