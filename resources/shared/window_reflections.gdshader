shader_type canvas_item;

varying vec4 tint;

void vertex() {
	tint = COLOR;
}

void fragment() {
	vec4 source = texture(TEXTURE, UV);
	// Move the highlight across the original mask without moving the glass edges.
	float phase = UV.x * 5.0 + UV.y * 1.5 - TIME * 2.0;
	float band = smoothstep(0.25, 0.95, sin(phase * TAU));
	COLOR = vec4(source.rgb, source.a * mix(0.68, 1.0, band)) * tint;
}
