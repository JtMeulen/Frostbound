extends CanvasLayer

@export var start_game_level: PackedScene

@onready var start_button: Button = $"Start Button"
@onready var quit_button: Button = $"Quit Button"

func _ready() -> void:
	start_button.pressed.connect(func(): Game.load_level(start_game_level))
	quit_button.pressed.connect(Game.quit_game)
	
	start_button.grab_focus()
