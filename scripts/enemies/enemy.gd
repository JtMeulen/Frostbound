class_name Enemy extends CharacterBody2D

enum State { IDLE, CHASE, WINDUP, ATTACK, PULLED, HURT, DEAD }

@export var speed := 130.0
@export var max_hp := 3
@export var chase_range := 600.0
@export var attack_range := 90.0
@export var windup_time := 1.0
@export var attack_cooldown := 1.5
@export var min_damage := 5
@export var max_damage := 10
@export var idle_tex: Texture2D
@export var hurt_tex: Texture2D
@export var attack_tex: Texture2D
@export var windup_tex: Texture2D
@export var hit_point_marker: PackedScene
@export var attack_sfx: AudioStream
@export var death_sfx: AudioStream

@onready var sprite: Sprite2D = $Visual/Sprite
@onready var visual: Node2D = $Visual
@onready var attack_hitbox: Area2D = $Visual/AttackHitBox
@onready var attack_hitbox_shape: CollisionShape2D = $Visual/AttackHitBox/CollisionShape2D
@onready var hitpoint_marker_aim: Marker2D = $HitPointMarker_Aim
@onready var health_bar: TextureProgressBar = $HealthBar

@onready var base_scale_x := absf(visual.scale.x)
@onready var sprite_scale := sprite.scale
@onready var player: Player = get_tree().get_first_node_in_group("player")

var hp: int
var state = State.IDLE
var cooldown_left := 0.0

func _ready() -> void:
	hp = max_hp
	health_bar.max_value = max_hp
	health_bar.value = hp
	sprite.texture = idle_tex
	attack_hitbox_shape.disabled = true
	attack_hitbox.area_entered.connect(_on_attack_hit)
	add_to_group("enemy")
	_start_breathing() 

func _physics_process(delta: float) -> void:
	if player == null: return
	if Dialog.is_active: 
		state = State.IDLE
		return

	cooldown_left = maxf(cooldown_left - delta, 0.0)

	if state in [State.WINDUP, State.ATTACK, State.HURT, State.DEAD, State.PULLED]:
		return  # busy, don't decide anything new

	var to_player: Vector2 = player.global_position - global_position
	var dist = to_player.length()

	if dist <= attack_range:
		_attack(to_player)
	elif dist < chase_range:
		_chase(to_player)
	else:
		state = State.IDLE
		
func _face_player(to_player: Vector2) -> void:
	if absf(to_player.x) > 1.0:
		visual.scale.x = base_scale_x * signf(to_player.x)

func _attack(to_player: Vector2) -> void:
	if cooldown_left > 0.0: return

	state = State.WINDUP
	_face_player(to_player)
	sprite.texture = windup_tex
	await get_tree().create_timer(windup_time).timeout
	if state != State.WINDUP: return
	
	Audio.play_sfx(attack_sfx)
	state = State.ATTACK
	_perform_attack()
	sprite.texture = attack_tex
	await get_tree().create_timer(0.2).timeout
	attack_hitbox_shape.set_deferred("disabled", true)
	if state != State.ATTACK: return

	state = State.IDLE
	sprite.texture = idle_tex
	cooldown_left = attack_cooldown
	
# A overrideable hook to have sub scripts override it with own attack logic 
# (like instantiate an arrow)
func _perform_attack() -> void:
	attack_hitbox_shape.set_deferred("disabled", false)

func _chase(to_player: Vector2) -> void:
	state = State.CHASE
	_face_player(to_player)
	velocity = to_player.normalized() * speed
	move_and_slide()

func take_damage(amount: int, is_crit := false) -> void:
	state = State.HURT
	sprite.texture = hurt_tex
	
	TimeManager.hit_freeze()

	var hpm := hit_point_marker.instantiate()
	hpm.position = hitpoint_marker_aim.global_position
	hpm.set_amount(amount, is_crit)
	get_tree().current_scene.add_child(hpm)
	
	hp -= amount
	health_bar.value = hp #TODO maybe tween this value
	
	if hp <= 0:
		Audio.play_sfx(death_sfx)
		state = State.DEAD
		# wait for the sound to finish
		await get_tree().create_timer(.2).timeout
		queue_free()
		return

	await get_tree().create_timer(0.4).timeout
	if state != State.HURT: return

	sprite.texture = idle_tex
	state = State.IDLE

func _on_attack_hit(area: Area2D) -> void:
	# Make sure the attack is only triggered once
	attack_hitbox_shape.set_deferred("disabled", true)

	var damage := randi_range(min_damage, max_damage)
	var parent := area.get_parent()

	if parent.has_method("take_damage"):
		parent.take_damage(damage)

func grip_to_player(destination: Vector2) -> void:
	state = State.PULLED
	var tw := create_tween()
	tw.tween_property(self, "global_position", destination, .25).set_ease(Tween.EASE_IN)
	await tw.finished
	await get_tree().create_timer(1).timeout # TODO: this is the stun time, make export
	if state != State.DEAD:
		state = State.IDLE

func _start_breathing() -> void:
	var breathe_speed := randf_range(0.85, 1.15)
	var inhale := 1.5 * breathe_speed
	var exhale := 1.1 * breathe_speed
	var pause := randf_range(0.25, 0.6)

	var t := create_tween().set_loops()
	# random start so a group doesn't breathe in sync
	t.tween_interval(randf_range(0.0, 1.5))
	# inhale: slow, chest up, body very slightly narrower
	t.tween_property(sprite, "scale", Vector2(sprite_scale.x * 0.98, sprite_scale.y * 1.04), inhale) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	# exhale: a bit faster, settles back
	t.tween_property(sprite, "scale", sprite_scale, exhale) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	# rest between breaths
	t.tween_interval(pause)
