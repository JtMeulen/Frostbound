class_name Enemy extends CharacterBody2D;

enum State { IDLE, CHASE, WINDUP, ATTACK, HURT, DEAD };

@export var speed := 130.0;
@export var max_hp := 3;
@export var chase_range := 600;
@export var attack_range := 90;
@export var windup_time := 1;
@export var damage := 3;
@export var idle_tex: Texture2D; 
@export var hurt_tex: Texture2D; 
@export var attack_tex: Texture2D; 
@export var windup_tex: Texture2D; 

@onready var sprite: Sprite2D = $Sprite;
@onready var base_scale := absf(sprite.scale.x);
@onready var player := get_tree().get_first_node_in_group("player");

var hp := max_hp;
var state = State.IDLE;

func _ready() -> void:
	sprite.texture = idle_tex;

func _physics_process(_delta: float) -> void:
	if player == null: return
	if state in [State.WINDUP, State.ATTACK, State.HURT, State.DEAD]:
		return  # busy, don't decide anything new

	var to_player: Vector2 = player.global_position - global_position;
	var dist = to_player.length()

	if dist <= attack_range:
		_attack();
	elif dist < chase_range:
		_chase(to_player);
	else:
		state = State.IDLE;

#TODO: state HURT should cancel the attack
#TODO: add cooldown after attack
func _attack() -> void:
	state = State.WINDUP;
	sprite.texture = windup_tex;
	await get_tree().create_timer(windup_time).timeout;
	if state == State.DEAD: return;
	state = State.ATTACK; 
	sprite.texture = attack_tex;
	await get_tree().create_timer(0.2).timeout;
	if state == State.DEAD: return;
	sprite.texture = idle_tex;
	state = State.IDLE;
	
func _chase(to_player: Vector2) -> void:
	state = State.CHASE;
	velocity = to_player.normalized() * speed;
	move_and_slide();
	if velocity.x != 0.0:
		sprite.scale.x = base_scale * signf(velocity.x);

func take_damage(amount: int) -> void:
	state = State.HURT;
	sprite.texture = hurt_tex;
	hp -= amount;
	
	if hp <= 0:
		state = State.DEAD;
		queue_free()
		return;

	await get_tree().create_timer(0.4).timeout
	sprite.texture = idle_tex;
	state = State.IDLE;
