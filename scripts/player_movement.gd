extends CharacterBody2D

@export var speed := 300.0;

@onready var visual: Node2D = $Visual;
@onready var base_scale := absf(visual.scale.x);
@onready var anim: AnimationPlayer = $AnimationPlayer;

var facing := Vector2.DOWN;
var isAttacking := false;

func _ready() -> void:
	$Visual/SwordHitBox.area_entered.connect(_on_sword_hit);

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("left","right","up","down");
	velocity = direction * speed;
	move_and_slide();

	if direction != Vector2.ZERO:
		# TODO: do we need this?
		facing = direction;
	if velocity.x != 0.0:
		visual.scale.x = base_scale * signf(velocity.x);
		
	if Input.is_action_just_pressed("attack") and not isAttacking:
		isAttacking = true;
		anim.play("attack");
		await anim.animation_finished;
		isAttacking = false;
		
	if not isAttacking:
		anim.play("walk" if velocity != Vector2.ZERO else "idle");
		
func _on_sword_hit(area: Area2D):
	var parent := area.get_parent();

	if parent.has_method("take_damage"):
		# TODO: pass damage argument from sword stats
		parent.take_damage(1)

func take_damage(amount: int) -> void:
	print("hit")
