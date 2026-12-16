extends Node2D

@onready var map: Sprite2D = $Map;
@onready var player: Player = get_tree().get_first_node_in_group("player")

func _ready() -> void:
	_lock_camera_to_level_bounds()

func _lock_camera_to_level_bounds() -> void:
	var camera: Camera2D = player.get_node("Camera")
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_bottom = map.texture.get_height()
	camera.limit_right = map.texture.get_width()
