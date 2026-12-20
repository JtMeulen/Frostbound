extends Node

@onready var dialog_scene: CanvasLayer = preload("res://scenes/hud/dialog.tscn").instantiate()
@onready var text: RichTextLabel

signal finished

var is_active := false
var _lines := []
var _current_line := 0

func _ready() -> void:
	add_child(dialog_scene)
	dialog_scene.visible = false
	
	text = dialog_scene.get_node("DialogBox/Text")
	
func _unhandled_input(event: InputEvent) -> void:
	if not is_active or not event.is_action_pressed("interact"):
		return
	get_viewport().set_input_as_handled()

	if _current_line < _lines.size() - 1:
		_current_line += 1
		text.text = _lines[_current_line]
		return
	else:
		is_active = false
		dialog_scene.visible = false
		_current_line = 0
		_lines = []
		finished.emit()

# TODO improve lines type
func start(lines: Array) -> void:
	if is_active or lines.size() == 0: return

	_current_line = 0
	_lines = lines
	is_active = true
	dialog_scene.visible = true
	text.text = _lines[_current_line]
