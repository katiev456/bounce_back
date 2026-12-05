shader_type canvas_item;

uniform sampler2D noise_tex : repeat_enable, filter_linear;

uniform bool vertical = false;

uniform vec4 core_color : source_color = vec4(0.01, 0.0, 0.02, 1.0);
uniform vec4 swirl_color : source_color = vec4(0.12, 0.02, 0.22, 1.0);
uniform vec4 edge_color : source_color = vec4(0.35, 0.08, 0.50, 1.0);

uniform float speed = 0.2;
uniform float swirl_strength = 0.35;
uniform float wave_amplitude = 0.025;
uniform float wave_frequency = 65.0;

void fragment() {
    float axis = vertical ? 1.0 - UV.y : UV.x;
    float side = vertical ? UV.x : UV.y;

    vec2 flow_uv1 = UV * 3.0 + vec2(
        TIME * speed * 0.3,
        -TIME * speed * 0.2
    );

    vec2 flow_uv2 = UV * 3.0 - vec2(
        TIME * speed * 0.25,
        TIME * speed * 0.35
    );

    vec2 flow = vec2(
        texture(noise_tex, flow_uv1).r - 0.5,
        texture(noise_tex, flow_uv2).r - 0.5
    );

    vec2 warped_uv = UV + flow * swirl_strength;

    float churn = texture(
        noise_tex,
        warped_uv * 4.0 + TIME * speed * 0.1
    ).r;

    float wave = sin(side * wave_frequency + TIME * 2.5);
    wave += sin(side * 37.0 - TIME * 1.8) * 0.5;

    float edge = 0.96;
    edge += wave * wave_amplitude;
    edge += (churn - 0.5) * 0.035;

    float alpha = 1.0 - smoothstep(
        edge - 0.008, edge, axis
    );

    float rim = smoothstep(
        edge - 0.035, edge, axis
    );

    vec3 col = mix(
        core_color.rgb,
        swirl_color.rgb,
        churn
    );

    col = mix(col, edge_color.rgb, rim);

    COLOR = vec4(col, alpha);
}