extends CanvasLayer

@onready var health_bar = $HealthBar;
@onready var player: Player = get_tree().get_first_node_in_group("player")

func _ready() -> void:
	health_bar.max_value = player.max_hp;
	if not player.is_node_ready(): await player.ready;
	health_bar.value = player.hp;
	player.hp_changed.connect(_handle_healthbar_update);
	
func _handle_healthbar_update(new_value):
	var tw := create_tween();
	tw.tween_property(health_bar, "value", new_value, 0.2);
	
	# TODO: Add some effects when in critical range

func
