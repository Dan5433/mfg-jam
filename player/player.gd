extends CharacterBody2D


signal punch(damage: float)

@onready var stamina_bar: ProgressBar = $"../HUD/Margin/BottomVBox/StaminaBar"

@export var speed := 300.0
@export var sprint_multiplier := 1.3
@export var dash_velocity := 1500.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var left_hand: StaticBody2D = $LeftHand
@onready var right_hand: StaticBody2D = $RightHand

@export var attacking := false
var attacking_hand: StaticBody2D


func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left", "right", "up", "down")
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
	
	if attacking:
		punch.emit(20)


func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	rotation_degrees += 90
	
	if Input.is_action_pressed("attack") and not animation_player.is_playing():
		start_punch()


func _on_stamina_bar_dash(direction: int) -> void:
	velocity.x += dash_velocity * direction


func start_punch():
	attacking = true
	if animation_player.assigned_animation == "punch_left":
		attacking_hand = right_hand
		animation_player.play("punch_right")
	else:
		attacking_hand = left_hand
		animation_player.play("punch_left")


func calculate_speed() -> float:
	return speed * sprint_multiplier if stamina_bar.sprinting else speed
