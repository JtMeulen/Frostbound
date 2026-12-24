class_name NPC extends StaticBody2D

@export var dialog_id := ""
@export var idle_tex: Texture2D
@export var talk_tex: Texture2D

@onready var interaction_zone: Area2D = $InteractionZone
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var label: Label = $Label
@onready var sprite: Sprite2D = $Sprite2D
@onready var base_scale := sprite.scale

var _is_player_inside := false

func _ready() -> void:
	label.visible = false
	sprite.texture = idle_tex
	# only the player is registered through the "player" collider mask
	interaction_zone.body_entered.connect(_player_entered)
	interaction_zone.body_exited.connect(_player_exited)
	_start_breathing()

func _unhandled_input(event: InputEvent) -> void:
	# Making sure that interacting does not collide with dialog
	if Dialog.is_active: return
	await get_tree().process_frame

	if event.is_action_pressed("interact") and _is_player_inside:
		handle_interaction()

func _player_entered(_body) -> void:
	_is_player_inside = true
	label.visible = true

func _player_exited(_body) -> void:
	_is_player_inside = false
	label.visible = false
	
# Override this in a extension class to use different id's
func use_dialog_id() -> String:
	return dialog_id

func handle_interaction():
	sprite.texture = talk_tex
	Dialog.start(use_dialog_id())
	await Dialog.finished
	sprite.texture = idle_tex
	
func disable_interaction():
	interaction_zone.set_deferred("monitoring", false)

func _start_breathing() -> void:
	var speed := randf_range(0.85, 1.15)
	var inhale := 1.5 * speed
	var exhale := 1.1 * speed
	var pause := randf_range(0.25, 0.6)

	var t := create_tween().set_loops()
	# random start so a group doesn't breathe in sync
	t.tween_interval(randf_range(0.0, 1.5))
	# inhale: slow, chest up, body very slightly narrower
	t.tween_property(sprite, "scale", Vector2(base_scale.x * 0.98, base_scale.y * 1.04), inhale) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	# exhale: a bit faster, settles back
	t.tween_property(sprite, "scale", base_scale, exhale) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	# rest between breaths
	t.tween_interval(pause)
