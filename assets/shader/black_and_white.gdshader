shader_type spatial;
render_mode blend_mix, unshaded, fog_disabled;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear;

void fragment() {
	vec3 bg = texture(screen_tex, SCREEN_UV).rgb;
	ALBEDO = vec3((bg.r+bg.g+bg.b) / 3.0);
}