class_name Player extends CharacterBody2D

@export var speed := 400.0
@export var max_hp := 100
@export var hit_color := Color(6.17, 0.0, 0.0)
@export var grip_cooldown := 3.0
@export var grip_range := 800.0
@export var grip_cone_degrees := 160.0
@export var grip_rune: PackedScene;
@export var heal_burst: PackedScene
@export var hit_point_marker: PackedScene
@export var swords: Array[SwordData]
@export var sword_swing_sfx: AudioStream
@export var sword_hit_sfx: AudioStream
@export var hurt_sfx: AudioStream

@onready var visual: Node2D = $Visual
@onready var base_scale := absf(visual.scale.x)
@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var hp := max_hp
@onready var aim_point: Marker2D = $Visual/Aimpoint
@onready var grip_line: Line2D = $GripLine
@onready var grip_point: Marker2D = $Visual/Grippoint
@onready var grip_hand: Sprite2D = $GripHand;
@onready var sword_tex: Sprite2D = $Visual/Sword
@onready var sword_hitbox: Area2D = $Visual/SwordHitBox;
@onready var grip_raycast: RayCast2D = $GripRayCast
@onready var hitpoint_marker_aim: Marker2D = $HitPointMarker_Aim

signal hp_changed(new_value)
signal grip_cooldown_changed

var facing := Vector2.RIGHT
var isAttacking := false
var isInvulnerable := false
var grip_cooldown_left := 0.0
var grip_enemy: Node2D

# Sword data
var sword_level := 0
var min_damage := 5
var max_damage := 10
var crit_chance := 15

func _ready() -> void:
	sword_hitbox.area_entered.connect(_on_sword_hit)
	grip_line.visible = false
	# TODO perhaps this should come from saved data
	equip_sword(0)

func _physics_process(delta: float) -> void:
	if Dialog.is_active:
		velocity = Vector2.ZERO
		anim.play("idle")
		return
	
	if grip_cooldown_left > 0.0:
		grip_cooldown_left = maxf(grip_cooldown_left - delta, 0.0)
		grip_cooldown_changed.emit()
	var direction := Input.get_vector("left","right","up","down")
	velocity = direction * speed
	move_and_slide()

	if direction != Vector2.ZERO:
		facing = direction
	if velocity.x != 0.0:
		visual.scale.x = base_scale * signf(velocity.x)

	if Input.is_action_just_pressed("attack") && !isAttacking:
		isAttacking = true
		anim.play("attack")
		# TODO, maybe delay it a bit for the windup
		Audio.play_sfx(sword_swing_sfx)
		await anim.animation_finished
		isAttacking = false

	if Input.is_action_just_pressed("grip"):
		_grip_closest_enemy()
	
	if is_instance_valid(grip_enemy):
		_update_grip_visuals(aim_point.global_position, grip_enemy.global_position)
	
	if !isAttacking:
		anim.play("walk" if velocity != Vector2.ZERO else "idle")

func _on_sword_hit(area: Area2D):
	var damage := randi_range(min_damage, max_damage)
	var is_crit := randf() * 100 < crit_chance
	var parent := area.get_parent()
	Audio.play_sfx(sword_hit_sfx)
	if parent.has_method("take_damage"):
		parent.take_damage(damage * 2 if is_crit else damage, is_crit)

func _grip_closest_enemy() -> void:
	if grip_cooldown_left != 0.0 || is_instance_valid(grip_enemy): return
	# get enemies and filter only in front of player, and within distance
	var enemies := get_tree().get_nodes_in_group("enemy").filter(_filter_in_cone_range)
	if enemies.is_empty():
		# TODO: show message
		print("no enemies found")
		return
	
	# sort and find if one is reachable without world collision
	enemies.sort_custom(_sort_on_distance)
	grip_enemy = _first_grip_reachable(enemies)

	if grip_enemy == null:
		print("no reachable enemies")
		return
	# Draw the lines, then let the _physics_process handle the updates
	grip_line.add_point(to_local(aim_point.global_position), 0)
	grip_line.add_point(to_local(grip_enemy.global_position), 1)
	grip_line.visible = true
	grip_hand.visible = true
	
	# The enemy script is in control of actually moving the asset
	# TODO: if player moves, it is not in front anymore, 
	# it is only in this initial global_position
	grip_enemy.grip_to_player(grip_point.global_position)
	_spawn_rune(grip_enemy.global_position)
	
	# The line is visible for .3 seconds and the last .1 it fades out
	await get_tree().create_timer(0.2).timeout
	var tw := create_tween()
	tw.tween_property(grip_line, "modulate:a", 0, .1)
	tw.tween_property(grip_hand, "modulate:a", 0, .1)
	await tw.finished

	# reset the grip state
	grip_enemy = null
	grip_hand.visible = false
	grip_line.visible = false
	grip_hand.modulate.a = 1
	grip_line.modulate.a = 1
	grip_line.clear_points()
	grip_cooldown_left = grip_cooldown

func _update_grip_visuals(start_pos: Vector2, end_pos: Vector2) -> void:
	grip_line.set_point_position(0, to_local(start_pos))
	grip_line.set_point_position(1, to_local(end_pos))
	grip_hand.global_position = end_pos
	grip_hand.rotation = (end_pos - start_pos).angle()
		
func _spawn_rune(pos: Vector2) -> void:
	var rune := grip_rune.instantiate()
	rune.global_position = pos
	get_parent().add_child(rune) 

# AI function, too complex math
func _sort_on_distance(a: Node2D, b: Node2D) -> bool:
	var dist_a := global_position.distance_squared_to(a.global_position)
	var dist_b := global_position.distance_squared_to(b.global_position)
	return dist_a < dist_b

# AI function, too complex math
func _filter_in_cone_range(enemy: Node2D) -> bool:
	var to_enemy := enemy.global_position - global_position
	# 1. too far (squared, so no square root needed)
	if to_enemy.length_squared() > grip_range * grip_range:
		return false
	# 2. too close to have a direction
	if to_enemy.length_squared() < 1.0:
		return true
	# 3. outside the cone
	var cos_half := cos(deg_to_rad(grip_cone_degrees / 2.0))
	return facing.dot(to_enemy.normalized()) >= cos_half
	
func _first_grip_reachable(enemies: Array) -> Node2D:
	for enemy in enemies:
		if _has_line_of_sight(enemy):
			return enemy
	return null

func _has_line_of_sight(enemy: Node2D) -> bool:
	grip_raycast.global_position = aim_point.global_position
	# target_position is relative to the ray's own position
	grip_raycast.target_position = grip_raycast.to_local(enemy.global_position)
	grip_raycast.force_raycast_update()    # check right now, not next physics frame
	return not grip_raycast.is_colliding()

func take_damage(amount: int) -> void:
	if isInvulnerable: return

	Audio.play_sfx(hurt_sfx)
	var hpm := hit_point_marker.instantiate()
	hpm.position = hitpoint_marker_aim.global_position
	hpm.set_amount(amount, false)
	get_tree().current_scene.add_child(hpm)

	isInvulnerable = true
	# flash to a set color and fade back
	var tw := create_tween()
	tw.tween_property(visual, "modulate", hit_color, 0.05)
	tw.tween_property(visual, "modulate", Color(1.0, 1.0, 1.0), 0.4)

	hp -= amount
	hp_changed.emit(hp)
	
	if hp <= 0:
		Game.game_over()
		return

	await get_tree().create_timer(1).timeout
	isInvulnerable = false

func heal(amount: int) -> void:
	var new_hp = hp + amount
	hp = clampi(new_hp, 0, max_hp)
	hp_changed.emit(hp)
	add_child(heal_burst.instantiate())

func get_aim_position() -> Vector2:
	return aim_point.global_position

func equip_sword(level: int) -> void:
	# TODO: This should show an animation. 
	# Maybe player holds up sword, and it changes with a flash. 
	# Some elements from the forge flow into the sword
	sword_level = level
	var data = swords[level]
	min_damage = data.min_damage
	max_damage = data.max_damage
	crit_chance = data.crit_chance
	sword_tex.texture = data.texture
	sword_hitbox.scale = Vector2.ONE * data.reach
