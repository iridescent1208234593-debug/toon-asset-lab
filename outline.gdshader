shader_type spatial;
render_mode unshaded, cull_front;
uniform float width = 0.025;
void vertex() {
    VERTEX += NORMAL * width;
}
void fragment() {
    ALBEDO = vec3(0.075, 0.061, 0.094);
}

