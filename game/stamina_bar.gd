extends ProgressBar


signal dash(direction: int)

@export var stamina_recharge_multiplier := 0.5
@export var exhausted_threshold := 0.0
@export var exhausted_recharge_threshold := 5.0
@export var dash_stamina_drain := 4.0

var sprinting := false
var exhausted := false


func _ready() -> void:
	var player = get_tree().get_first_node_in_group("player")
	dash.connect(player._on_stamina_bar_dash)
	value = max_value


func _process(delta: float) -> void:
	if(value >= dash_stamina_drain):
		if(Input.is_action_just_pressed("dash left")):
			dash.emit(-1)
			value -= dash_stamina_drain
		if(Input.is_action_just_pressed("dash right")):
			dash.emit(1)
			value -= dash_stamina_drain
	
	if(Input.is_action_pressed("sprint") and value > 0 and not exhausted):
		value -= delta
		sprinting = true
	else:
		value += delta * stamina_recharge_multiplier
		sprinting = false
	
	if(value <= exhausted_threshold):
		exhausted = true
		
	if(exhausted and value >= exhausted_recharge_threshold):
		exhausted = false


func _on_hud_retry() -> void:
	value = max_value
