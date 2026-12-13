extends ProgressBar


@onready var body: Sprite2D = $"../../../Player/Body"
@onready var right_hand: Sprite2D = $"../../../Player/RightHand/Sprite2D"
@onready var left_hand: Sprite2D = $"../../../Player/LeftHand/Sprite2D"

@export_color_no_alpha var normal_player_color := Color.WHITE	
@export_color_no_alpha var raging_player_color: Color
@export var hands_color_fraction := 0.75

var draining := false
@export var drain_time := 5.0


func _process(delta: float) -> void:
	if draining:
		value -= max_value / drain_time * delta
		if value <= 0:
			draining = false
	
	var fill_amount := value / max_value
	body.modulate = normal_player_color.lerp(raging_player_color, fill_amount)
	
	var hands_color := normal_player_color.lerp(raging_player_color, fill_amount * hands_color_fraction)
	left_hand.modulate = hands_color
	right_hand.modulate = hands_color


func _on_hud_retry() -> void:
	value = 0
