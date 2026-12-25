extends Node2D

@onready var map: Sprite2D = $Map;

func _ready() -> void:
	_add_debug_player()
	_bind_player()

func _bind_player() -> void:
	var camera: Camera2D = SceneManager.player.get_node("Camera")
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_bottom = map.texture.get_height()
	camera.limit_right = map.texture.get_width()

func _add_debug_player() -> void:
	# Only add a player if it's not spawned already by the scenemanager
	# And only in debug. This is to test levels standalone
	if not OS.is_debug_build() or get_tree().get_first_node_in_group("player") != null:
		return
	var p := SceneManager.PLAYER.instantiate()
	add_child(p)
	p.position = $Teleporters.get_node(NodePath(&"debug_player_spawn")).position
	SceneManager.player = p
