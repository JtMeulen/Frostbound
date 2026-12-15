class_name Player extends CharacterBody2D

@export var speed := 300.0;
@export var max_hp := 100;
@export var hit_color := Color(6.17, 0.0, 0.0);
@export var grip_cooldown := 3.0;
@export var grip_range := 800.0
@export var grip_cone_degrees := 160.0

@onready var visual: Node2D = $Visual;
@onready var base_scale := absf(visual.scale.x);
@onready var anim: AnimationPlayer = $AnimationPlayer;
@onready var hp := max_hp;
@onready var aim_point: Marker2D = $Visual/Aimpoint

signal hp_changed( new_value);

var facing := Vector2.DOWN;
var isAttacking := false;
var isInvulnerable := false;
var grip_cooldown_left := 0.0;

func _ready() -> void:
	$Visual/SwordHitBox.area_entered.connect(_on_sword_hit);

func _physics_process(delta: float) -> void:
	grip_cooldown_left = maxf(grip_cooldown_left - delta, 0.0);
	var direction := Input.get_vector("left","right","up","down");
	velocity = direction * speed;
	move_and_slide();

	if direction != Vector2.ZERO:
		facing = direction;
	if velocity.x != 0.0:
		visual.scale.x = base_scale * signf(velocity.x);

	if Input.is_action_just_pressed("attack") && !isAttacking:
		isAttacking = true;
		anim.play("attack");
		await anim.animation_finished;
		isAttacking = false;

	if Input.is_action_just_pressed("grip"):
		_grip_closest_enemy();

	if !isAttacking:
		anim.play("walk" if velocity != Vector2.ZERO else "idle");

func _on_sword_hit(area: Area2D):
	var parent := area.get_parent();

	if parent.has_method("take_damage"):
		# TODO: pass damage argument from sword stats
		parent.take_damage(1)

func _grip_closest_enemy() -> void:
	if grip_cooldown_left != 0.0: return
	# get enemies and filter only in front of player, and within distance
	var enemies := get_tree().get_nodes_in_group("enemy").filter(_filter_in_cone_range)
	if enemies.is_empty():
		# TODO: show message
		print("no enemies found");
	else:
		enemies.sort_custom(_sort_on_distance)
		grip_cooldown_left = grip_cooldown;
		# TODO: do the grip
		print("grip: ", enemies[0])
		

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

func take_damage(amount: int) -> void:
	if isInvulnerable: return;

	isInvulnerable = true;
	# flash to a set color and fade back
	var tw := create_tween();
	tw.tween_property(visual, "modulate", hit_color, 0.05);
	tw.tween_property(visual, "modulate", Color(1.0, 1.0, 1.0), 0.4)

	hp -= amount;
	hp_changed.emit(hp);
	
	if hp <= 0:
		Game.game_over();
		return;

	await get_tree().create_timer(1).timeout;
	isInvulnerable = false;

func get_aim_position() -> Vector2:
	return aim_point.global_position
