shader_type canvas_item;

uniform float speed = 1.0;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
    float angle = TIME * speed;

	float s = sin(angle);
	float horizontal_scale = sign(s) * max(abs(s), 0.001) * 0.8;
	float uv_x = ((UV.x - 0.5) / horizontal_scale) + 0.5;

	float depth_tilt = (uv_x - 0.5) * cos(angle) * 0.5;
	float vertical_scale = (1.0 + depth_tilt) * 0.8;

	float uv_y = ((UV.y - 0.5) / vertical_scale) + 0.5;

	vec2 scaled_uv = vec2(uv_x, uv_y);
	
    if (scaled_uv.x < 0.0 || scaled_uv.x > 1.0 || scaled_uv.y < 0.0 || scaled_uv.y > 1.0) {
		COLOR = vec4(0.0);
	} else {
		COLOR = texture(TEXTURE, scaled_uv);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
