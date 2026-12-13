extends ProgressBar


@export var rage_volume_threshold := 50.0
@export var rage_exponential_base := 1.1
var enemy_count := 0

@onready var rage_bar: ProgressBar = $"../RageBar"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(value < rage_volume_threshold):
		return
	
	var rage = delta * pow(rage_exponential_base, enemy_count)
	rage_bar.value += rage
