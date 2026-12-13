extends Node2D


@onready var title: CanvasLayer = $Title
@onready var volume_check: CanvasLayer = $VolumeCheck


func _ready() -> void:
	get_tree().paused = false


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://game/game.tscn")


func _on_mic_check_pressed() -> void:
	title.visible = false
	volume_check.visible = true


func _on_back_pressed() -> void:
	volume_check.visible = false
	title.visible = true


func _on_quit_pressed() -> void:
	get_tree().quit()
