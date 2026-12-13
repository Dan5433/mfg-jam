extends CharacterBody2D


@export var speed := 200.0
@export var stand_still_distance := 150.0
var player: CharacterBody2D

var health := 100.0


@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var left_hand: Area2D = $LeftHand
@onready var right_hand: Area2D = $RightHand

var attack_cooldown := 0.0
@export var attacking := false
var attacking_hand: Area2D
@export var start_attacking_distance := 500.0


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")


func _physics_process(delta: float) -> void:
	if health <= 0:
		return
	
	var direction_to_player := player.global_position - global_position
	velocity = direction_to_player.normalized() * speed
	
	var too_close := player.global_position.distance_squared_to(global_position) < pow(stand_still_distance, 2)
	if too_close or animation_player.is_playing():
		velocity = Vector2.ZERO
	move_and_slide()
	
	if attacking:
		try_damage()


func _process(delta: float) -> void:
	if health <= 0:
		return
	
	look_at(player.global_position)
	rotation_degrees += 90
	
	attack_cooldown -= delta
	
	var close_enough := player.global_position.distance_squared_to(global_position) < pow(start_attacking_distance, 2)
	if close_enough and not animation_player.is_playing() and attack_cooldown <= 0:
		start_punch()

func start_punch():
	attacking = true
	attack_cooldown = 0.9
	if animation_player.assigned_animation == "punch_left":
		attacking_hand = right_hand
		animation_player.play("punch_right")
	else:
		attacking_hand = left_hand
		animation_player.play("punch_left")


func try_damage():
	if attacking_hand.get_overlapping_bodies().has(player):
		player.damage(20)
		attacking = false



func damage(damage: float) -> bool:
	health -= damage
	
	if health <= 0:
		animation_player.play("death")
		return true
	
	return false
	
