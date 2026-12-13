extends CanvasLayer

@onready var restart_button: Button = $"Restart Button";
@onready var quit_button: Button = $"Quit Button";

func _ready() -> void:
	restart_button.pressed.connect(Game.restart);
	quit_button.pressed.connect(Game.quit_game);
	
	restart_button.grab_focus();
