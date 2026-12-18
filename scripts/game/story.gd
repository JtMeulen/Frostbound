extends Node

enum Flags { 
	FORGE_LIT,
	BRAZIER_1,
	BRAZIER_2,
}

var story_flags := {}

func set_flag(flag: Flags):
	story_flags[flag] = true
	
func has_flag(flag: Flags) -> bool:
	return story_flags.get(flag, false)
