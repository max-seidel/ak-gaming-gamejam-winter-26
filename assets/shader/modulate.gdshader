shader_type spatial;
render_mode blend_mix, unshaded, fog_disabled;

instance uniform vec3 self_modulate = vec3(1.0);
uniform sampler2D screen_tex : hint_screen_texture, filter_linear;

void fragment() {
	vec3 bg = texture(screen_tex, SCREEN_UV).rgb;
	ALBEDO = bg * self_modulate;
}