class_name Enemy extends CharacterBody2D;

@export var speed := 130.0;
@export var max_hp := 3;
@export var idle_tex: Texture2D; 
@export var hurt_tex: Texture2D; 
@export var attack_tex: Texture2D; 
@export var windup_tex: Texture2D; 

@onready var sprite: Sprite2D = $Sprite;

var hp := max_hp;

func _ready() -> void:
	sprite.texture = idle_tex;

func _physics_process(_delta: float) -> void:
	# TODO: handle chase and attack
	return;

func take_damage(damage: int):
	sprite.texture = hurt_tex;
	hp -= damage;
	if hp <= 0:
		queue_free()
	await get_tree().create_timer(0.4).timeout
	sprite.texture = idle_tex;
