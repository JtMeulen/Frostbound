extends Interactable

@export var story_flag: Story.Flags
@export var brazier_lit_tex: Texture2D
@export var ignite_sfx: AudioStream
@onready var flame: AnimatedSprite2D = $Flame

var is_active := false

func _ready() -> void:
	super()
	
	is_active = Story.has_flag(story_flag)
	
	if is_active:
		_turn_on_brazier()

func _turn_on_brazier() -> void:
	sprite.texture = brazier_lit_tex
	flame.visible = true
	Audio.play_sfx(ignite_sfx)

func handle_interaction() -> void:
	disable_interaction()
	_turn_on_brazier()
	Story.set_flag(story_flag)
	is_active = true
