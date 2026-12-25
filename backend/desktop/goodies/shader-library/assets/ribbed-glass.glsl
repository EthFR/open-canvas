precision highp float;

/** @resolution */
uniform vec2 u_resolution;

/** @backdrop */
uniform sampler2D u_backdrop;

/**
 * @label Rib Width
 * @default 28
 * @range 6, 120
 */
uniform float u_rib;

/**
 * @label Refraction
 * @default 0.6
 * @range 0, 1.5
 */
uniform float u_refraction;

/**
 * @label Tint
 * @color
 * @default #FFFFFF
 */
uniform vec3 u_tint;

/**
 * @label Tint Amount
 * @default 0.08
 * @range 0, 0.6
 */
uniform float u_tintAmount;

/**
 * @label Horizontal Ribs
 * @default 0
 * @range 0, 1
 */
uniform float u_horizontal;

void main() {
  vec2 uv = gl_FragCoord.xy / u_resolution;
  float horizontal = step(0.5, u_horizontal);
  float coord = mix(gl_FragCoord.x, gl_FragCoord.y, horizontal);
  float t = fract(coord / u_rib);
  float lens = (t - 0.5) * 2.0;
  float bend = lens * abs(lens) * u_rib * u_refraction;
  vec2 offset = mix(vec2(bend, 0.0), vec2(0.0, bend), horizontal) / u_resolution;
  vec3 color = texture2D(u_backdrop, uv - offset).rgb;
  float highlight = smoothstep(0.82, 1.0, 1.0 - abs(lens + 0.55)) * 0.12;
  float edge = smoothstep(0.9, 1.0, abs(lens)) * 0.1;
  color = mix(color, u_tint, u_tintAmount) + highlight - edge;
  gl_FragColor = vec4(color, 1.0);
}
