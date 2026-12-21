extends Interactable

var _brazier_1_lit := false
var _brazier_2_lit := false
var _is_forge_lit := false

@onready var light_point: PointLight2D = $PointLight2D
@onready var player: Player = get_tree().get_first_node_in_group("player")

func _ready() -> void:
	super()

	Story.story_flags_update.connect(_handle_story_update)
	_is_forge_lit = Story.has_flag(Story.Flags.FORGE_USED)
	
	if _is_forge_lit:
		_light_forge()

func handle_interaction():
	if _is_forge_lit:
		Dialog.start(["Nothing happens."])
		return
	if not _brazier_1_lit or not _brazier_2_lit:
		Dialog.start(["Light both braziers first."])
		return

	_light_forge()
	_is_forge_lit = true
	Story.set_flag(Story.Flags.FORGE_USED)
	
	Dialog.start([
		"You've lit the forge, warrior of the night.", 
		"You will be rewarded with a sword worthy of collecting souls.",
		"Go forth through the gate, and find your next objective in [color=#e6a345]Emberhold[/color].",
		"Do not let the Night King wait."
	])
	await Dialog.finished
	player.equip_sword(1)

func _handle_story_update() -> void:
	_brazier_1_lit = Story.has_flag(Story.Flags.BRAZIER_1)
	_brazier_2_lit = Story.has_flag(Story.Flags.BRAZIER_2)

func _light_forge() -> void:
	light_point.enabled = true
