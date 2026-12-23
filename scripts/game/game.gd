extends Node

@onready var game_over_screen: CanvasLayer = preload("res://scenes/hud/game_over.tscn").instantiate()
@onready var pause_screen: CanvasLayer = preload("res://scenes/hud/pause.tscn").instantiate()

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS   # keeps working while paused
	add_child(game_over_screen)
	add_child(pause_screen)
	game_over_screen.visible = false
	pause_screen.visible = false

func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("pause") or game_over_screen.visible:
		return
	get_viewport().set_input_as_handled()
	if get_tree().paused:
		resume()
	else:
		pause()

func pause() -> void:
	get_tree().paused = true
	pause_screen.visible = true

func resume() -> void:
	pause_screen.visible = false
	get_tree().paused = false
	
func game_over() -> void:
	await get_tree().create_timer(.8).timeout
	game_over_screen.visible = true
	get_tree().paused = true
	
func restart() -> void:
	get_tree().paused = false
	game_over_screen.visible = false
	get_tree().reload_current_scene()
	
func quit_game() -> void:
	get_tree().quit()

func load_level(level: PackedScene) -> void:
	get_tree().change_scene_to_packed(level)
