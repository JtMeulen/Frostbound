class_name Interactable extends StaticBody2D

@onready var interaction_zone: Area2D = $InteractionZone
@onready var label: Label = $Label

var _is_player_inside := false

func _ready() -> void:
	label.visible = false
	# only the player is registered through the "player" collider mask
	interaction_zone.body_entered.connect(_player_entered)
	interaction_zone.body_exited.connect(_player_exited)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and _is_player_inside:
		

func _player_entered(_body) -> void:
	_is_player_inside = true
	label.visible = true

func _player_exited(_body) -> void:
	_is_player_inside = false
	label.visible = false

func handle_interaction():
	print("Override 'handle_interaction' function in own script")
	var _is_forge_lit := Story.has_flag(Story.Flags.FORGE_LIT)

	if _is_forge_lit:
		print("Forge is already lit")
		return
	#if not _braziers_activated:
	#	print("Activate both braziers first")
	#	return
	if not _is_forge_lit:
		print("Lighting forge")
		Story.set_flag(Story.Flags.FORGE_LIT)
		return
