extends CharacterBody2D

signal drain_rage
signal health_changed(health: float)
signal enemy_count_changed(change: int)

@onready var stamina_bar: ProgressBar = $"../HUD/Margin/BottomVBox/StaminaBar"

@export var speed := 300.0
@export var sprint_multiplier := 1.3
@export var dash_velocity := 1500.0

var health := 100.0
var in_storm := false
@export var storm_damage := 1.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var left_hand: Area2D = $LeftHand
@onready var right_hand: Area2D = $RightHand
@onready var body: Sprite2D = $Body

var attack_cooldown := 0.0
@export var attack := 10.0
@export var attacking := false
@export var hit_marker: PackedScene
var attacking_hand: Area2D
var hit_enemies: Array[Node2D]

@export var health_siphon := 7.5
var rage: float
@export var ult_damage := 90.0

@onready var hud: CanvasLayer = $"../HUD"

@onready var ground: Sprite2D = $"../Ground"


func _ready() -> void:
	var camera := $Camera2D
	camera.limit_left = ground.region_rect.size.x / -2.0
	camera.limit_top = ground.region_rect.size.y / -2.0
	camera.limit_right = ground.region_rect.size.x / 2.0
	camera.limit_bottom = ground.region_rect.size.y / 2.0


func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left", "right", "up", "down")
	var calculated_speed = calculate_speed()
	
	if input.x and abs(velocity.x) <= calculated_speed + rage:
		velocity.x = input.x * calculated_speed
	else:
		velocity.x = move_toward(velocity.x, 0, calculated_speed)
		
	if input.y:
		velocity.y = input.y * calculated_speed
	else:
		velocity.y = move_toward(velocity.y, 0, calculated_speed)

	if animation_player.is_playing():
		velocity = Vector2.ZERO
		
	move_and_slide()
	
	if attacking:
		try_damage()


func _process(delta: float) -> void:
	if in_storm:
		damage(delta)
	
	look_at(get_global_mouse_position())
	rotation_degrees += 90
	
	attack_cooldown -= delta
	if animation_player.is_playing() or attack_cooldown > 0:
		return
	
	var punch_left := Input.is_action_pressed("punch left")
	var punch_right := Input.is_action_pressed("punch right")
	if punch_left or punch_right:
		hit_enemies.clear()
		attacking = true
		attack_cooldown = 0.85 * pow(0.99, rage)
	if punch_left:
		punch_left()
	if punch_right:
		punch_right()


func _on_stamina_bar_dash(direction: int) -> void:
	velocity.x += dash_velocity * direction


func punch_left():
	attacking_hand = left_hand
	animation_player.play("punch_left")


func punch_right():
	attacking_hand = right_hand
	animation_player.play("punch_right")


func try_damage():
	for body in attacking_hand.get_overlapping_bodies():
		if hit_enemies.has(body):
			continue
		
		var damage = attack * pow(1.04, rage)
		if body.damage(damage):
			damage(-health_siphon)
			
		hit_enemies.append(body)
		spawn_hit_marker(damage, attacking_hand.global_position)


func damage(damage: float):
	var rage_damage = damage * pow(1.015, rage)
	health = clampf(health - rage_damage, 0, 100)
	health_changed.emit(health)
	
	if health <= 0:
		death()


func rage_ult():
	drain_rage.emit()
	
	for body: Node2D in $UltArea.get_overlapping_bodies():
		if body.damage(ult_damage):
			damage(-health_siphon)
		
		spawn_hit_marker(ult_damage, body.global_position)


func death():
	animation_player.stop()
	animation_player.play("RESET")
	get_tree().paused = true
	hud.play_death_animation()


func calculate_speed() -> float:
	var rage_speed = speed * pow(0.995, rage)
	return rage_speed * sprint_multiplier if stamina_bar.sprinting else rage_speed


func spawn_hit_marker(damage: float, position: Vector2):
	var instance: Label = hit_marker.instantiate()
	instance.text = str(roundf(damage * 10) / 10)
	instance.add_theme_color_override("font_color", body.modulate)
	instance.global_position = position
	add_sibling(instance)


func _on_safe_storm_area_body_entered(body: Node2D) -> void:
	if body != self:
		return
	
	in_storm = false


func _on_safe_storm_area_body_exited(body: Node2D) -> void:
	if body != self:
		return
	
	in_storm = true


func _on_hud_rage_changed(value: float) -> void:
	rage = value


func _on_hud_full_rage() -> void:
		animation_player.stop()
		animation_player.play("full_rage")


func _on_hud_retry() -> void:
	get_tree().paused = false
	
	global_position = Vector2.ZERO
	health = 100.0
	health_changed.emit(health)


func _on_enemy_area_body_entered(body: Node2D) -> void:
	enemy_count_changed.emit(1)


func _on_enemy_area_body_exited(body: Node2D) -> void:
	enemy_count_changed.emit(-1)
