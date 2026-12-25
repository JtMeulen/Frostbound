extends Node

# NEVER CHANGE THE ORDER, AS IT BREAKS THE GAME. JUST ADD NEW ONES
enum Flags { 
	FORGE_USED,
	BRAZIER_1,
	BRAZIER_2,
	CASTLE_GATE_OPEN,
	MINE_OPEN
}

var story_flags := {}
var _objective: String

signal story_flags_update
signal objective_update

func set_flag(flag: Flags):
	story_flags[flag] = true
	story_flags_update.emit()
	_update_objective(flag)
	
func has_flag(flag: Flags) -> bool:
	return story_flags.get(flag, false)
	
func _update_objective(flag) -> void:
	match flag:
		Flags.FORGE_USED: _objective = "Go to Emberhold"
	objective_update.emit(_objective)
