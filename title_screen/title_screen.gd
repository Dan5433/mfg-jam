extends Node2D


@onready var title: CanvasLayer = $Title
@onready var volume_check: CanvasLayer = $VolumeCheck

@onready var play: Button = $Title/MarginContainer/VBoxContainer/Play
@onready var mic_check: Button = $Title/MarginContainer/VBoxContainer/MicCheck

@onready var back_to_title: Button = $VolumeCheck/MarginContainer/Back

func _ready() -> void:
	play.pressed.connect(load_game)
	mic_check.pressed.connect(change_to_volume_check)
	back_to_title.pressed.connect(change_to_title)
	

func load_game():
	get_tree().change_scene_to_file("res://game/game.tscn")


func change_to_volume_check():
	title.visible = false
	volume_check.visible = true


func change_to_title():
	volume_check.visible = false
	title.visible = true
