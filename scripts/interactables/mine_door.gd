extends Interactable

func _ready() -> void:
	super()
	
	if Story.has_flag(Story.Flags.MINE_OPEN):
		queue_free()

func handle_interaction() -> void:
	print("eyo")
	Dialog.start("mine_door_closed")
