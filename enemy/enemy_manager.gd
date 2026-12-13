extends Node2D

signal wave_advanced(wave: int)

@export var enemy: PackedScene
@export var base_enemy_amount := 5
@export var base_spawn_cooldown := 5.0
@export var spawn_range: Vector2

var wave := 0
var spawn_cooldown := 0.0
var enemies_left_to_spawn: int

@onready var wave_label: Label = $"../HUD/Margin/TopLeftVBox/Wave"
@onready var enemies_left_label: Label = $"../HUD/Margin/TopLeftVBox/EnemiesLeft"
@onready var player: CharacterBody2D = $"../Player"


func _ready() -> void:
	enemies_left_to_spawn = base_enemy_amount
	randomize()


func _process(delta: float) -> void:
	var enemies_left := get_child_count()
	if enemies_left <= 0:
		advance_wave()
	
	wave_label.text = "Wave: " + str(wave)
	enemies_left_label.text = "Enemies Left: " + str(enemies_left)
	
	if(spawn_cooldown <= 0 and enemies_left_to_spawn > 0):
		spawn_enemy()
	else:
		spawn_cooldown -= delta
	

func spawn_enemy():
	var instance: CharacterBody2D = enemy.instantiate()
	
	var x = randf_range(player.global_position.x + spawn_range.x, player.global_position.x + spawn_range.y)
	if(randf() > 0.5):
		x = -x
		
	var y = randf_range(player.global_position.y + spawn_range.x, player.global_position.y + spawn_range.y)
	if(randf() > 0.5):
		y = -y
		
	instance.global_position = Vector2(x, y)
	add_child(instance)
	
	enemies_left_to_spawn -= 1
	spawn_cooldown = base_spawn_cooldown


func advance_wave():
	wave += 1
	wave_advanced.emit(wave)
