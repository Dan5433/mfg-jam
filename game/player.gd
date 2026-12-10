extends CharacterBody2D


@export var speed = 300.0


func _physics_process(delta: float) -> void:
	var horizontal_input := Input.get_axis("left", "right")
	var vertical_input := Input.get_axis("up", "down")
	
	var input = Vector2(horizontal_input,vertical_input).normalized()
	if horizontal_input:
		velocity.x = input.x * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		
		
	if vertical_input:
		velocity.y = input.y * speed
	else:
		velocity.y = move_toward(velocity.y, 0, speed)

	move_and_slide()
