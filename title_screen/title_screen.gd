extends Node2D


@onready var title: CanvasLayer = $Title
@onready var volume_check: CanvasLayer = $VolumeCheck
@onready var tutorial: CanvasLayer = $Tutorial


func _ready() -> void:
	get_tree().paused = false


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("fullscreen"):
		var mode := DisplayServer.window_get_mode()
		var is_window := mode != DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if is_window else DisplayServer.WINDOW_MODE_WINDOWED)


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://game/game.tscn")


func _on_mic_check_pressed() -> void:
	title.visible = false
	volume_check.visible = true


func _on_tutorial_pressed() -> void:
	title.visible = false
	tutorial.visible = true


func _on_back_pressed() -> void:
	tutorial.visible = false
	volume_check.visible = false
	title.visible = true


func _on_quit_pressed() -> void:
	get_tree().quit()
