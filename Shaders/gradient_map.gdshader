shader_type canvas_item;

uniform sampler2D pal0 : hint_default_black;
uniform sampler2D pal1 : hint_default_black;
uniform sampler2D pal2 : hint_default_black;
uniform sampler2D pal3 : hint_default_black;

uniform float lerper : hint_range(0.0, 3.0);

void fragment() {
	vec4 _tex_read = textureLod(TEXTURE, UV, 0.0);
	vec3 color_input = _tex_read.rgb;
	
	float grey_value = max(max(color_input.r, color_input.g), color_input.b);
	
	vec3 colorP0 = textureLod(pal0, vec2(grey_value, 0.0), 0.0).rgb;
	vec3 colorP1 = textureLod(pal1, vec2(grey_value, 0.0), 0.0).rgb;
	vec3 colorP2 = textureLod(pal2, vec2(grey_value, 0.0), 0.0).rgb;
	vec3 colorP3 = textureLod(pal3, vec2(grey_value, 0.0), 0.0).rgb;
	
	vec3 blended = mix(colorP0, colorP1, clamp(lerper, 0.0, 1.0));
	blended = mix(blended, colorP2, clamp(lerper - 1.0, 0.0, 1.0));
	blended = mix(blended, colorP3, clamp(lerper - 2.0, 0.0, 1.0));
	
	COLOR = vec4(blended, COLOR.a);
}