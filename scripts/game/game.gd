extends Node

@onready var game_over_screen: CanvasLayer = preload("res://scenes/hud/game_over.tscn").instantiate();
# TODO add pause screen here too

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS   # keeps working while paused
	add_child(game_over_screen);
	game_over_screen.visible = false;
	
func game_over() -> void:
	await get_tree().create_timer(.8).timeout;
	game_over_screen.visible = true;
	get_tree().paused = true;
	
func restart() -> void:
	get_tree().paused = false;
	game_over_screen.visible = false;
	get_tree().reload_current_scene();
	
func quit_game() -> void:
	get_tree().quit();
