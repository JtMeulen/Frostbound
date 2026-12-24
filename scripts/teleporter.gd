extends Area2D

@onready var fade: CanvasLayer = preload("res://scenes/effects/fade.tscn").instantiate()

@export var scene_to_load: PackedScene
@export var spawn_point_name: String

var _used := false

func _ready() -> void:
	body_entered.connect(_teleport_player)

func _teleport_player(body: Node2D) -> void:
	if _used or not body.is_in_group("player"):
		return
	
	_used = true
	get_tree().current_scene.add_child(fade)
	await fade.fade_in()
	get_tree().change_scene_to_packed.call_deferred(scene_to_load)
