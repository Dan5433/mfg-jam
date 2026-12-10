extends CharacterBody2D


@onready var stamina_bar: ProgressBar = $"../HUD/Margin/VBoxContainer/StaminaBar"

@export var speed := 300.0
@export var sprint_multiplier := 1.3


func _physics_process(delta: float) -> void:
	var horizontal_input := Input.get_axis("left", "right")
	var vertical_input := Input.get_axis("up", "down")
	
	var input = Vector2(horizontal_input,vertical_input).normalized()
	if horizontal_input:
		velocity.x = input.x * speed * sprint_multiplier if stamina_bar.sprinting else input.x * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		
	if vertical_input:
		velocity.y = input.y * speed * sprint_multiplier if stamina_bar.sprinting else input.y * speed
	else:
		velocity.y = move_toward(velocity.y, 0, speed)

	move_and_slide()

func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees += 90
