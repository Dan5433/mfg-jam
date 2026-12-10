extends ProgressBar


@export var rage_volume_threshold := 50.0

@onready var rage_bar: ProgressBar = $"../RageBar"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(value < rage_volume_threshold):
		return
	
	rage_bar.value += delta
