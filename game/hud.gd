extends CanvasLayer

signal rage_changed(value: float)
signal full_rage
signal retry

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var health_bar: ProgressBar = $Margin/BottomVBox/HealthBar
@onready var rage_bar: ProgressBar = $Margin/RageBar
@onready var volume_bar: ProgressBar = $Margin/VolumeBar

@onready var retry_button: Button = $DeathScreen/CenterContainer/VBoxContainer/Retry
@onready var title_screen_button: Button = $DeathScreen/CenterContainer/VBoxContainer/TitleScreen


func _ready() -> void:
	retry_button.pressed.connect(press_retry)
	title_screen_button.pressed.connect(back_to_title)


func play_death_animation():
	animation_player.play("game_over")


func _on_player_health_changed(health: float) -> void:
	health_bar.value = health


func press_retry():
	animation_player.play("RESET")
	retry.emit()


func back_to_title():
	get_tree().change_scene_to_file("res://title_screen/title_screen.tscn")


func _on_player_drain_rage() -> void:
	rage_bar.draining = true


func _on_rage_bar_value_changed(value: float) -> void:
	rage_changed.emit(value)
	
	if value == rage_bar.max_value:
		full_rage.emit()


func _on_player_enemy_count_changed(change: int) -> void:
	volume_bar.enemy_count += change
