extends CanvasLayer

@onready var health_bar: TextureProgressBar = $HealthBar
@onready var grip_cooldown: TextureProgressBar = $GripCooldown
@onready var objective_text: Label = $ObjectiveContainer/Text
@onready var joystick: VirtualJoystick = $VirtualJoystick
@onready var attack_button: TouchScreenButton = $AttackButton
@onready var grip_button: TouchScreenButton = $GripButton
@onready var pause_button: TouchScreenButton = $PauseButton
@onready var interact_button: TouchScreenButton = $InteractButton

const CRIT_RATIO := 0.25
const CRIT_TINT := Color(1.0, 0.35, 0.35)

var _hp_tween: Tween
var _pulse_tween: Tween

func _ready() -> void:
	SceneManager.player_changed.connect(_bind_player_to_hud)
	if SceneManager.player:
		_bind_player_to_hud(SceneManager.player)

	if DisplayServer.is_touchscreen_available():
		joystick.visible = true
		attack_button.visible = true
		grip_button.visible = true
		pause_button.visible = true
		interact_button.visible = true
	
	Story.objective_update.connect(_update_objective_text)
	
func _bind_player_to_hud(p: Player) -> void:
	health_bar.max_value = p.max_hp
	health_bar.value = p.hp
	p.hp_changed.connect(_handle_healthbar_update)
	_handle_healthbar_update(p.hp)
	
	grip_cooldown.max_value = p.grip_cooldown
	grip_cooldown.value = p.grip_cooldown_left
	p.grip_cooldown_changed.connect(func(): grip_cooldown.value = p.grip_cooldown_left)


func _handle_healthbar_update(new_value) -> void:
	if _hp_tween: _hp_tween.kill()
	_hp_tween = create_tween()
	_hp_tween.tween_property(health_bar, "value", new_value, 0.2)

	var critical: bool = new_value <= health_bar.max_value * CRIT_RATIO
	_set_critical(critical)

func _set_critical(is_critical: bool) -> void:
	if _pulse_tween: _pulse_tween.kill()
	if is_critical:
		_pulse_tween = create_tween().set_loops()
		_pulse_tween.tween_property(health_bar, "tint_progress", CRIT_TINT, 0.4)
		_pulse_tween.tween_property(health_bar, "tint_progress", Color.WHITE, 0.4)
	else:
		health_bar.tint_progress = Color.WHITE

func _update_objective_text(text: String) -> void:
	objective_text.text = text
