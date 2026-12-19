extends Node

# NEVER CHANGE THE ORDER, AS IT BREAKS THE GAME. JUST ADD NEW ONES
enum Flags { 
	FORGE_USED,
	BRAZIER_1,
	BRAZIER_2,
	CASTLE_GATE_OPEN
}

var story_flags := {}

signal story_flags_update

func set_flag(flag: Flags):
	story_flags[flag] = true
	story_flags_update.emit()
	
func has_flag(flag: Flags) -> bool:
	return story_flags.get(flag, false)
