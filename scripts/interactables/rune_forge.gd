extends Interactable

var _brazier_1_lit := false
var _brazier_2_lit := false
var _is_forge_lit := false

@onready var light_point: PointLight2D = $PointLight2D

func _ready() -> void:
	super()

	Story.story_flags_update.connect(_handle_story_update)
	_is_forge_lit = Story.has_flag(Story.Flags.FORGE_USED)
	
	if _is_forge_lit:
		light_forge()

func handle_interaction():
	if _is_forge_lit:
		print("Forge is already lit")
		return
	if not _brazier_1_lit or not _brazier_2_lit:
		print("Activate both braziers first")
		return

	light_forge()
	_is_forge_lit = true
	Story.set_flag(Story.Flags.FORGE_USED)

func _handle_story_update() -> void:
	_brazier_1_lit = Story.has_flag(Story.Flags.BRAZIER_1)
	_brazier_2_lit = Story.has_flag(Story.Flags.BRAZIER_2)

func light_forge() -> void:
	light_point.enabled = true
