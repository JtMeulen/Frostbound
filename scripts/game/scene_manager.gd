extends Node

@onready var fade: CanvasLayer = preload("res://scenes/effects/fade.tscn").instantiate()

signal zone_ready
signal player_changed(player: Player)

const SCENES := {
	&"castle_intro": "res://scenes/levels/castle_intro.tscn",
	&"castle_trial": "res://scenes/levels/castle_trial.tscn",
	&"pine_road": "res://scenes/levels/pine_road.tscn",
	&"emberhold": "res://scenes/levels/emberhold.tscn",
}

const PLAYER := preload("res://scenes/player.tscn")

var next_spawn: StringName = &""
var player: Player
var _busy := false

func _ready() -> void:
	get_tree().root.add_child.call_deferred(fade)

func go_to(scene_id: StringName, spawn: StringName) -> void:
	if _busy: return
	_busy = true
	await fade.fade_out()

	var old := get_tree().current_scene
	var level: Node = load(SCENES[scene_id]).instantiate()

	if player == null:
		player = PLAYER.instantiate()
		player_changed.emit(player)
	elif player.get_parent():
		player.get_parent().remove_child(player)   # keeps it alive and out of the old scene
	level.add_child(player)                        # before the level enters the tree
	player.position = level.get_node("Teleporters/" + spawn).position

	get_tree().root.add_child(level)
	get_tree().current_scene = level
	old.queue_free()
	
	await get_tree().process_frame
	await fade.fade_in()
	
	zone_ready.emit()
	_busy = false
