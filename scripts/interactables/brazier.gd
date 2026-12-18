extends Interactable

@export var story_flag: Story.Flags
@export var brazier_lit_tex: Texture2D
@onready var flame_sprite: AnimatedSprite2D = $Flame
@onready var flame_light: PointLight2D = $PointLight2D

var is_active := false

func _ready() -> void:
	super()
	
	var is_active = Story.has_flag(story_flag)
	
	if is_active:
		_turn_on_brazier()

func _turn_on_brazier() -> void:
	sprite.texture = brazier_lit_tex
	flame_sprite.visible = true
	flame_sprite.play()
	flame_light.enabled = true

func handle_interaction() -> void:
	if is_active:
		print("Brazier is already active")
		return

	_turn_on_brazier()
	Story.set_flag(story_flag)
	is_active = true
