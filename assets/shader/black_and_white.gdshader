shader_type spatial;
render_mode blend_mix, unshaded, fog_disabled;

uniform sampler2D screen_tex : source_color, filter_linear;
instance uniform bool color_enabled = true;

float random(vec3 p) {
    uvec3 v = floatBitsToUint(p + 0.0) * 1664525u + 1013904223u;
    v.x += v.y * v.z; v.y += v.z * v.x; v.z += v.x * v.y;
    return float((v.x ^ (v.x >> 16u)) + v.y * v.z) * (1.0 / 4294967296.0);
}


void fragment() {
	if (color_enabled) {
		ALBEDO = texture(screen_tex, UV).rgb;
	}
	else {
		vec2 pixelated_uv = vec2(float(int(600.0 * UV.x))/600.0, float(int(600.0 * UV.y))/600.0);
		vec3 bg = texture(screen_tex, pixelated_uv).rgb;
		bg = vec3((bg.r+bg.g+bg.b) / 3.0) + 0.1;
		bg += 0.075 * random(vec3(pixelated_uv, float(int(TIME*17.5))));
		bg *= bg;
		ALBEDO = bg;
	}
}