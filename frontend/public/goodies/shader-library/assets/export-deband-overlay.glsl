precision highp float;

/**
 * @label Base deband (8-bit steps)
 * @default 2
 * @range 0, 4
 */
uniform float u_strength;

/**
 * @label Extra noise (8-bit steps)
 * @default 0
 * @range 0, 24
 */
uniform float u_extraNoise;

/**
 * @label Noise pattern (0 fine, 1 random)
 * @default 1
 * @range 0, 1
 */
uniform int u_pattern;

float interleavedNoise(vec2 p) {
    return fract(52.9829189 * fract(dot(p, vec2(0.06711056, 0.00583715))));
}
float hashNoise(vec2 p) {
    vec3 q = fract(vec3(p.xyx) * 0.1031);
    q += dot(q, q.yzx + 33.33);
    return fract((q.x + q.y) * q.z);
}
void main() {
    float n = u_pattern == 0 ? interleavedNoise(gl_FragCoord.xy)
                             : hashNoise(gl_FragCoord.xy);
    float alpha = (clamp(u_strength, 0.0, 4.0)
                 + clamp(u_extraNoise, 0.0, 24.0)) / 255.0;
    gl_FragColor = vec4(vec3(n * alpha), alpha);
}
