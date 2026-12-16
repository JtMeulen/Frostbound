extends StaticBody2D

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
		print("activate forge")
		# TODO: check if story flag "forge_lit" is not yet set
		# - forge_lit -> dialog with "nothing happens"
		# - 2x braziers -> dialog "received sword"
		# - nothing -> dialog with "light the braziers to activate"

func _player_entered(_body) -> void:
	_is_player_inside = true
	label.visible = true

func _player_exited(_body) -> void:
	_is_player_inside = false
	label.visible = false
