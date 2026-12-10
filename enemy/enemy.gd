extends CharacterBody2D


@export var speed := 200.0
var player: CharacterBody2D


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")


func _physics_process(delta: float) -> void:
	var direction_to_player := player.global_position - global_position
	velocity = direction_to_player.normalized() * speed
	
	move_and_slide()


func _process(delta: float) -> void:
	look_at(player.global_position)
	rotation_degrees += 90
