class_name SerBrannoc extends NPC

var _has_talked := false

func use_dialog_id() -> String:
	if Story.has_flag(Story.Flags.FORGE_USED):
		return "ser_brannoc_done"
	if _has_talked:
		return "ser_brannoc_repeat"
	_has_talked = true
	return "ser_brannoc_intro"
