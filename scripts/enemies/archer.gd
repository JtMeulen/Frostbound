class_name Archer extends Enemy

@export var projectile_scene: PackedScene
@export var arrow_tex: Texture2D
@export var arrow_speed: float;
@onready var arrow_spawn_point: Marker2D = $Visual/ArrowSpawnPoint

func _perform_attack() -> void:
	var p: Projectile = projectile_scene.instantiate()
	p.global_position = arrow_spawn_point.global_position
	p.direction = (player.get_aim_position() - arrow_spawn_point.global_position).normalized()
	p.min_damage = min_damage
	p.max_damage = max_damage
	p.texture = arrow_tex
	p.speed = arrow_speed
	get_parent().add_child(p)
