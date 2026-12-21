# ---------------------------------------------------------------
# BBCODE CHEAT SHEET (RichTextLabel needs bbcode_enabled = true)
#
# Style
#   [b]bold[/b]  [i]italic[/i]  [u]underline[/u]  [s]strike[/s]
#   [color=#ff5555]hex[/color]  [color=red]named[/color]
#   [font_size=36]big[/font_size]
#   [center]centered[/center]  [right]right aligned[/right]
#   [outline_size=4][outline_color=#000000]outlined[/outline_color][/outline_size]
#   [bgcolor=#40000080]highlight[/bgcolor]
#
# Effects
#   [shake rate=20 level=5]scared or angry[/shake]
#   [wave amp=30 freq=5]dreamy or ghostly[/wave]
#   [tornado radius=3 freq=2]chaotic[/tornado]
#   [pulse freq=1.0 color=#ffffff40]glowing[/pulse]
#   [rainbow freq=0.3 sat=0.8 val=1]magic[/rainbow]
#   [fade start=4 length=14]fading out[/fade]
# ---------------------------------------------------------------
extends Node

@onready var dialog_scene: CanvasLayer = preload("res://scenes/hud/dialog.tscn").instantiate()
var text: RichTextLabel
var name_label: Label
var portrait: TextureRect

signal finished
signal _unit_finished   # private: one unit (speaker block) is done

var is_active := false
var _lines := []
var _current_line := 0
var _is_typing := false
var _typing_tween: Tween

const PORTRAITS := {
	"skrit": preload("res://assets/portraits/skrit_portrait.png"),
	"wren": preload("res://assets/portraits/wren_portrait.png"),
	"vael": preload("res://assets/portraits/vael_portrait.png"),
}

func _ready() -> void:
	add_child(dialog_scene)
	dialog_scene.visible = false

	text = dialog_scene.get_node("DialogBox/Row/Col/Text")
	name_label = dialog_scene.get_node("DialogBox/Row/Col/Name")
	portrait = dialog_scene.get_node("DialogBox/Row/Portrait")
	
func _unhandled_input(event: InputEvent) -> void:
	if not is_active or not event.is_action_pressed("interact"):
		return
	get_viewport().set_input_as_handled()
	
	if _is_typing:
		_typing_tween.kill()
		text.visible_ratio = 1
		_is_typing = false
		return
	if _current_line < _lines.size() - 1:
		_current_line += 1
		_type_line()
		return
	else:
		_unit_finished.emit()

func start(id: String) -> void:
	if is_active: return
	if not Dialogs.CONVOS.has(id):
		push_error("Unknown dialog id: " + id)
		return

	is_active = true
	dialog_scene.visible = true
	for unit in Dialogs.CONVOS[id]:
		_show_unit(unit)
		await _unit_finished
	_close()
	finished.emit()

func _type_line() -> void:
	_is_typing = true
	text.visible_ratio = 0
	text.text = _lines[_current_line]
	_typing_tween = create_tween()
	_typing_tween.tween_property(
		text, 
		"visible_ratio", 
		1, 
		text.get_parsed_text().length() * 0.03
	)
	_typing_tween.finished.connect(func(): _is_typing = false)

func _show_unit(unit: Dictionary) -> void:
	_current_line = 0
	_lines = unit.get("lines", [])

	var name: String = unit.get("name", "")
	name_label.text = name
	name_label.visible = name != ""

	var tex: Texture2D = PORTRAITS.get(unit.get("portrait", ""))
	portrait.texture = tex
	portrait.visible = tex != null

	_type_line()

func _close() -> void:
	is_active = false
	dialog_scene.visible = false
	_lines = []
	_current_line = 0
