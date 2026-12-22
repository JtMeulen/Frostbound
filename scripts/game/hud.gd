extends CanvasLayer

@onready var health_bar: TextureProgressBar = $HealthBar;
@onready var grip_cooldown: TextureProgressBar = $GripCooldown;
@onready var player: Player = get_tree().get_first_node_in_group("player")

func _ready() -> void:
	if not player.is_node_ready(): await player.ready;
	health_bar.max_value = player.max_hp;
	health_bar.value = player.hp;
	player.hp_changed.connect(_handle_healthbar_update);
	
	grip_cooldown.max_value = player.grip_cooldown
	grip_cooldown.value = player.grip_cooldown_left
	player.grip_cooldown_changed.connect(func(): grip_cooldown.value = player.grip_cooldown_left);
	
func _handle_healthbar_update(new_value):
	var tw := create_tween();
	tw.tween_property(health_bar, "value", new_value, 0.2);
	
	# TODO: Add some effects when in critical range
