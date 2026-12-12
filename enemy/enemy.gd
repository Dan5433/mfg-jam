extends CharacterBody2D


@export var speed := 200.0
var player: CharacterBody2D

var hurt_cooldown := 0.0
var health := 100.0


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	var punch: Signal = player.punch
	punch.connect(check_for_attack)


func _physics_process(delta: float) -> void:
	var direction_to_player := player.global_position - global_position
	velocity = direction_to_player.normalized() * speed
	
	move_and_slide()


func _process(delta: float) -> void:
	look_at(player.global_position)
	rotation_degrees += 90
	
	hurt_cooldown -= delta


func check_for_attack(damage: float):
	if hurt_cooldown > 0:
		return
	
	var attacked := false
	for i in get_slide_collision_count():
		var body: PhysicsBody2D = get_slide_collision(i).get_collider()
		if body == player.attacking_hand:
			attacked = true
			break
			
	if not attacked:
		return
	
	hurt_cooldown = 0.25
	health -= damage
	
	if health <= 0:
		queue_free()
