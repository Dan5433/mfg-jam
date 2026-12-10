extends ProgressBar


@export var stamina_recharge_multiplier := 0.5
@export var exhausted_threshold := 0.0
@export var exhausted_recharge_threshold := 5.0

var sprinting := false
var exhausted := false


func _ready() -> void:
	value = max_value


func _process(delta: float) -> void:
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
