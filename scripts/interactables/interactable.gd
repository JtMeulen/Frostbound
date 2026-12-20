class_name Interactable extends StaticBody2D

@onready var interaction_zone: Area2D = $InteractionZone
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var label: Label = $Label
@onready var sprite: Sprite2D = $Sprite2D

var _is_player_inside := false

func _ready() -> void:
	label.visible = false
	# only the player is registered through the "player" collider mask
	interaction_zone.body_entered.connect(_player_entered)
	interaction_zone.body_exited.connect(_player_exited)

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

func handle_interaction():
	print("Override 'handle_interaction' function in own script")
	
func disable_interaction():
	interaction_zone.set_deferred("monitoring", false)
