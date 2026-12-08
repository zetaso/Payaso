shader_type canvas_item;

uniform vec3 overlay_color : source_color = vec3(1.0, 0.5, 0.0);
uniform float mix_amount : hint_range(0.0, 1.0) = 0.5;

vec3 blend_overlay(vec3 base, vec3 blend) {
	vec3 limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	vec3 overlaid = blend_overlay(tex.rgb, overlay_color);
	COLOR.rgb = mix(tex.rgb, overlaid, mix_amount);
	COLOR.a = tex.a;
}