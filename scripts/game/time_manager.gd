extends Node

const NORMAL_TIME_SCALE := 1.0

const HIT_FREEZE_DURATION := 0.05
const HIT_FREEZE_TIME_SCALE := 0.05

var _is_time_scale_active := false

func hit_freeze() -> void:
	if _is_time_scale_active: return
	
	_is_time_scale_active = true
	Engine.time_scale = HIT_FREEZE_TIME_SCALE
	
	# create_timer(time, process_always, process_in_physics, ignore_time_scale)
	# The important one is ignore_time_scale = true. 
	# This means the 0.05-second timer continues counting in real time even while the game is slowed down.
	await get_tree().create_timer(
		HIT_FREEZE_DURATION, true, false, true
	).timeout

	Engine.time_scale = NORMAL_TIME_SCALE
	_is_time_scale_active = false
