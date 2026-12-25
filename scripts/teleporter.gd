extends Area2D

@export var scene_to_load: String
@export var spawn_point_name: String

func _ready() -> void:
	body_entered.connect(_teleport_player)

func _teleport_player(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	SceneManager.go_to(scene_to_load, spawn_point_name)
