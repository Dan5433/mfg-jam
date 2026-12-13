extends ColorRect


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		toggle_pause()


func _on_unpause_pressed() -> void:
	toggle_pause()


func toggle_pause():
	var paused = get_tree().paused
	get_tree().paused = not paused
	visible = not paused
