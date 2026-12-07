extends CharacterBody2D

@export var speed := 300.0;

@onready var visual: Node2D = $Visual;
@onready var base_scale := absf(visual.scale.x);

var facing := Vector2.DOWN;

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("left","right","up","down");
	velocity = direction * speed;
	move_and_slide();

	if direction != Vector2.ZERO:
		facing = direction;
	if velocity.x != 0.0:
		visual.scale.x = base_scale * signf(velocity.x);
