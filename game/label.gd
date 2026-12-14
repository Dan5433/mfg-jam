extends Label


@export var fade_time := 1.0
var timer := 0.0


func _on_hud_wave_changed(wave: int) -> void:
	modulate.a = 1
	timer = fade_time
	text = "Wave " + str(wave)


func _process(delta: float) -> void:
	if timer > 0:
		modulate.a -= delta
		timer -= delta
		
