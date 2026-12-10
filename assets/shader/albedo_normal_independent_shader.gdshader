// NOTE: Shader automatically converted from Godot Engine 4.7.2.stable's StandardMaterial3D.

shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_back, diffuse_burley, specular_schlick_ggx;

uniform sampler2D albedo_tex : source_color;
uniform sampler2D normal_tex : hint_normal;
uniform sampler2D ao_tex : hint_normal;
uniform vec2 albedo_uv_scale = vec2(1.0);
uniform vec2 normal_uv_scale = vec2(4.0);
uniform float normal_strength : hint_range(0.0, 2.0, 0.01) = 1.0;
uniform float roughness = 1.0;
uniform float ao_light_affect : hint_range(0.0, 1.0, 0.01) = 1.0;


void fragment() {
	ALBEDO = texture(albedo_tex, UV * albedo_uv_scale).rgb;
	NORMAL_MAP = texture(normal_tex, UV * normal_uv_scale).rgb;
	NORMAL_MAP_DEPTH = normal_strength;
	ROUGHNESS = roughness;
	AO = texture(ao_tex, UV * normal_uv_scale).r * ao_light_affect;
	AO_LIGHT_AFFECT = ao_light_affect;
	
}
