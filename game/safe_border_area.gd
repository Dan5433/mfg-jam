extends Area2D


@export var storm_shrinkage := 50.0
@export var starting_storm_shrinkage := 100.0

@onready var ground: Sprite2D = $"../Ground"
@onready var collision_shape: CollisionShape2D = $CollisionShape2D


func _on_enemy_manager_wave_advanced(wave: int) -> void:
	var ground_radius := ground.region_rect.size.x / 2.0
	var storm_shape: CircleShape2D = collision_shape.shape
	storm_shape.radius = ground_radius - starting_storm_shrinkage * (wave-1)
	

func _physics_process(delta: float) -> void:
	var storm_shape: CircleShape2D = collision_shape.shape
	storm_shape.radius -= storm_shrinkage * delta
	
