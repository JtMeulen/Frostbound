extends CanvasLayer

@onready var resume_button: Button = $"Resume Button";
@onready var quit_button: Button = $"Quit Button";

func _ready() -> void:
	resume_button.pressed.connect(Game.resume);
	quit_button.pressed.connect(Game.quit_game);
	
	resume_button.grab_focus();
