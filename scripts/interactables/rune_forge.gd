extends Interactable

func handle_interaction():
	var _is_forge_lit := Story.has_flag(Story.Flags.FORGE_LIT)

	if _is_forge_lit:
		print("Forge is already lit")
		return
	#if not _braziers_activated:
	#	print("Activate both braziers first")
	#	return
	if not _is_forge_lit:
		print("Lighting forge")
		Story.set_flag(Story.Flags.FORGE_LIT)
		return
