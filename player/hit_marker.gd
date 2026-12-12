extends Label


@export var exist_time := 1.0
var time := exist_time


func _process(delta: float) -> void:
	time -= delta
	
	modulate.a = time / exist_time
	
	if time <= 0:
		queue_free()
