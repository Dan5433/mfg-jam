extends ProgressBar


func _on_player_health_changed(health: float) -> void:
	value = health
