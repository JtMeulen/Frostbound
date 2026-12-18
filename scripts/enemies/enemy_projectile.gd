class_name Projectile extends Area2D

# These have to be set by the instantionator (e.g arrow.damage = damage)
# also set <projectile_scene>.global_position = global_position
var direction := Vector2.RIGHT
var speed := 800.0
var min_damage := 1
var max_damage := 2
var texture: Texture2D

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	if texture:
		sprite.texture = texture
	rotation = direction.angle()
	area_entered.connect(_on_area_hit)
	body_entered.connect(_on_body_hit)
	# Delete the node after three seconds for garbage collection
	await get_tree().create_timer(3.0).timeout
	queue_free()

func _process(delta: float) -> void:
	global_position += direction * speed * delta

func _on_area_hit(area: Area2D) -> void:
	var parent := area.get_parent()
	var damage := randi_range(min_damage, max_damage)
	if parent.has_method("take_damage"):
		parent.take_damage(damage)
	queue_free()
	
func _on_body_hit(_body: Node2D) -> void:
	queue_free()
