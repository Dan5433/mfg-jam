extends StaticBody2D


@onready var top: CollisionShape2D = $Top
@onready var right: CollisionShape2D = $Right
@onready var bottom: CollisionShape2D = $Bottom
@onready var left: CollisionShape2D = $Left

@onready var ground: Sprite2D = $"../Ground"


func _ready() -> void:
	(top.shape as WorldBoundaryShape2D).distance = ground.region_rect.size.y / -2.0
	(bottom.shape as WorldBoundaryShape2D).distance = ground.region_rect.size.y / -2.0
	(left.shape as WorldBoundaryShape2D).distance = ground.region_rect.size.x / -2.0
	(right.shape as WorldBoundaryShape2D).distance = ground.region_rect.size.x / -2.0
	
