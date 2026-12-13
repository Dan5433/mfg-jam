extends CanvasLayer


signal retry

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var health_bar: ProgressBar = $Margin/BottomVBox/HealthBar

@onready var retry_button: Button = $DeathScreen/CenterContainer/VBoxContainer/Retry


func _ready() -> void:
	retry_button.pressed.connect(press_retry)


func play_death_animation():
	animation_player.play("game_over")


func _on_player_health_changed(health: float) -> void:
	health_bar.value = health


func press_retry():
	animation_player.play("RESET")
	retry.emit()
