precision highp float;
/** @resolution */
uniform vec2 u_resolution;
/** @content */
uniform sampler2D u_content;
/**
 * @label Columns
 * @default 24
 * @range 4, 80
 */
uniform float u_columns;
/**
 * @label Vertical blur
 * @default 90
 * @range 0, 300
 */
uniform float u_blur;
/**
 * @label Strip stagger
 * @default 130
 * @range 0, 400
 */
uniform float u_stagger;
/**
 * @label Cross softness
 * @default 5
 * @range 0, 80
 */
uniform float u_cross;
/**
 * @label White wash
 * @default 0.10
 * @range 0, 0.8
 */
uniform float u_wash;
/**
 * @label Glass depth
 * @default 0.8
 * @range 0, 1.5
 */
uniform float u_glass;
/**
 * @label Strength
 * @default 1
 * @range 0, 1
 */
uniform float u_strength;
/**
 * @label Pattern seed
 * @default 4
 * @range 0, 30
 */
uniform float u_seed;
float hash(float x) { return fract(sin(x * 127.1 + u_seed * 43.7) * 43758.5453); }
void main() {
    vec2 uv = gl_FragCoord.xy / u_resolution;
    float col = floor(uv.x * u_columns);
    float phase = fract(uv.x * u_columns);
    float nx = (phase - 0.5) * 1.94;
    float bend = nx / sqrt(max(0.06, 1.0 - nx * nx));
    vec2 p = uv;
    p.x = (col + 0.5 + (phase - 0.5) * 0.40 - bend * 0.27 * u_glass) / u_columns;
    p.y += ((hash(col) - 0.5) * 2.0 * u_stagger + bend * 12.0 * u_glass) / u_resolution.y;
    vec4 sum = vec4(0.0);
    float total = 0.0;
    for (int j = -40; j <= 40; j++) {
        float y = float(j) * 0.075;
        float wy = exp(-0.5 * y * y);
        for (int i = -2; i <= 2; i++) {
            float x = float(i);
            float w = wy * exp(-0.5 * x * x);
            vec2 q = p + vec2(x * u_cross, y * u_blur) / u_resolution;
            sum += texture2D(u_content, clamp(q, vec2(0.001), vec2(0.999))) * w;
            total += w;
        }
    }
    vec4 glass = sum / total;
    glass.rgb = mix(glass.rgb, vec3(glass.a), u_wash);
    float seam = exp(-pow((phase - 0.965) / 0.033, 2.0));
    float shoulder = exp(-pow((phase - 0.78) / 0.17, 2.0));
    float rim = exp(-pow((phase - 0.075) / 0.025, 2.0));
    float reflection = exp(-pow((phase - 0.25) / 0.13, 2.0));
    float lighting = 0.70 + 0.30 * sin(uv.y * 2.4 + 0.4);
    glass.rgb *= 1.0 - u_glass * (0.17 * seam + 0.055 * shoulder);
    glass.rgb = mix(glass.rgb, vec3(glass.a), clamp(u_glass * lighting * (0.66 * rim + 0.17 * reflection), 0.0, 0.85));
    vec4 original = texture2D(u_content, uv);
    gl_FragColor = mix(original, glass, u_strength);
}
