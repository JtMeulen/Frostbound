extends Node

@onready var dialog_scene: CanvasLayer = preload("res://scenes/hud/dialog.tscn").instantiate();

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS   # keeps working while paused
	add_child(dialog_scene);
	dialog_scene.visible = false;
