shader_type canvas_item;

const vec2 circle_center = vec2(0.5, 0.5);
uniform float circle_radius : hint_range(0, 1, 0.05) = 0.0;


void fragment() {
	float distance_to_pixel = length(UV - circle_center);
	
	if (distance_to_pixel < circle_radius / 2.0){
		COLOR.a = 0.0;
	}
}
