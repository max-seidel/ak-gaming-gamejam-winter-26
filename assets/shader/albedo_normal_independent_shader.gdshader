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

uniform sampler2D texture_heightmap : hint_default_black, filter_linear_mipmap, repeat_enable;
uniform float heightmap_scale : hint_range(-16.0, 16.0, 0.001);
uniform int heightmap_min_layers : hint_range(1, 64);
uniform int heightmap_max_layers : hint_range(1, 64);
uniform vec2 heightmap_flip;
uniform bool height = false;


void fragment() {
	vec2 base_uv = UV;
	if (height) {
		// Height: Enabled
		vec3 view_dir = normalize(normalize(-VERTEX + EYE_OFFSET) * mat3(TANGENT * heightmap_flip.x, -BINORMAL * heightmap_flip.y, NORMAL));
		float depth = 1.0 - texture(texture_heightmap, base_uv * normal_uv_scale).r;
		vec2 ofs = base_uv - view_dir.xy * depth * heightmap_scale * 0.01;
		base_uv = ofs;
	}
	
	ALBEDO = texture(albedo_tex, base_uv * albedo_uv_scale).rgb;
	NORMAL_MAP = texture(normal_tex, base_uv * normal_uv_scale).rgb;
	NORMAL_MAP_DEPTH = normal_strength;
	ROUGHNESS = roughness;
	AO = texture(ao_tex, base_uv * normal_uv_scale).r * ao_light_affect;
	AO_LIGHT_AFFECT = ao_light_affect;
	
}
