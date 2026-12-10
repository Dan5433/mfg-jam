extends CharacterBody2D


@onready var stamina_bar: ProgressBar = $"../HUD/Margin/VBoxContainer/StaminaBar"

@export var speed := 300.0
@export var sprint_multiplier := 1.3
@export var dash_velocity := 1500.0


func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left", "right","up", "down")
	var calculated_speed = calculate_speed()
	
	if input.x and abs(velocity.x) <= calculated_speed:
		velocity.x = input.x * calculated_speed
	else:
		velocity.x = move_toward(velocity.x, 0, calculated_speed)
		
	if input.y:
		velocity.y = input.y * calculated_speed
	else:
		velocity.y = move_toward(velocity.y, 0, calculated_speed)

	move_and_slide()


func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees += 90


func _on_stamina_bar_dash(direction: int) -> void:
	velocity.x += dash_velocity * direction


func calculate_speed() -> float:
	return speed * sprint_multiplier if stamina_bar.sprinting else speed
