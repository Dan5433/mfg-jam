extends Node2D


@export var storm_shrinkage := 50.0
@export var starting_storm_shrinkage := 150.0
@export var minimum_radius := 100.0

@onready var ground: Sprite2D = $"../Ground"
@onready var collision_shape: CollisionShape2D = $SafeStormArea/CollisionShape2D
@onready var particles: GPUParticles2D = $GPUParticles2D
@onready var color_rect: ColorRect = $ColorRect

var ground_radius: float


func _ready() -> void:
	var ground_bottom = pow(ground.region_rect.size.x / 2.0, 2)
	var ground_side = pow(ground.region_rect.size.y / 2.0, 2)
	ground_radius = sqrt(ground_bottom + ground_side)
	
	particles.amount = ground_radius / 10
	
	var particle_visiblity_start := ground.region_rect.size / -2.0
	particles.visibility_rect = Rect2(particle_visiblity_start, ground.region_rect.size)
	
	color_rect.size = Vector2(ground_radius,ground_radius) * 2
	color_rect.position = Vector2(-ground_radius,-ground_radius)


func _on_enemy_manager_wave_advanced(wave: int) -> void:
	var storm_shape: CircleShape2D = collision_shape.shape
	var storm_radius := ground_radius - starting_storm_shrinkage * (wave-1)
	storm_shape.radius = storm_radius


func _physics_process(delta: float) -> void:
	var storm_shape: CircleShape2D = collision_shape.shape
	if storm_shape.radius <= minimum_radius:
		return
		
	storm_shape.radius -= storm_shrinkage * delta
	if storm_shape.radius < minimum_radius:
		storm_shape.radius = minimum_radius
		
	var closed_ratio = storm_shape.radius / ground_radius
	particles.amount_ratio = closed_ratio
	var particle_material = particles.process_material as ParticleProcessMaterial
	particle_material.emission_ring_radius = storm_shape.radius
	particle_material.emission_ring_inner_radius = storm_shape.radius
	
	var tint_shader := color_rect.material as ShaderMaterial
	tint_shader.set_shader_parameter("circle_radius", closed_ratio)
	
