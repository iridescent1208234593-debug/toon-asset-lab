shader_type spatial;
render_mode unshaded;
uniform vec4 base_color : source_color = vec4(1.0);
uniform vec3 light_dir = vec3(-0.45, 0.75, 0.48);
void fragment() {
    vec3 world_normal = normalize(mat3(INV_VIEW_MATRIX) * NORMAL);
    float lighting = dot(world_normal, normalize(light_dir));
    float band = lighting > 0.45 ? 1.0 : (lighting > 0.02 ? 0.76 : 0.51);
    ALBEDO = base_color.rgb * band;
}

