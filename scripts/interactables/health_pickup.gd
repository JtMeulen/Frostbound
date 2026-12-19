extends Interactable

@export var used_tex: Texture2D
@export var heal_amount: int

@onready var player: Player = get_tree().get_first_node_in_group("player")
@onready var light_point: PointLight2D = $PointLight2D

# TODO do we want to save this?
var _used := false

func handle_interaction() -> void:
	_used = true
	disable_interaction()
	
	player.heal(heal_amount)
	sprite.texture = used_tex
	
	light_point.enabled = false
	 #TODO  FB-49 add animations and effects
