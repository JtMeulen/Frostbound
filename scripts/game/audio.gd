extends Node

func play_sfx(sound: AudioStream, pitch_variation := 0.0) -> void:
	var p := AudioStreamPlayer.new()
	p.stream = sound
	p.bus = "Effects"
	p.pitch_scale = randf_range(1.0 - pitch_variation, 1.0 + pitch_variation)
	add_child(p)
	p.finished.connect(p.queue_free)
	p.play()
