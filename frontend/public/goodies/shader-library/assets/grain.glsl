precision highp float;

/** @resolution */
uniform vec2 u_resolution;

/** @content */
uniform sampler2D u_content;

/**
 * @label Amount
 * @default 0.12
 * @range 0, 0.6
 */
uniform float u_amount;

/**
 * @label Grain Size
 * @default 1.5
 * @range 1, 6
 */
uniform float u_size;

/**
 * @label Tint
 * @color
 * @default #FFFFFF
 */
uniform vec3 u_tint;

float hash(vec2 p) {
  return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

void main() {
  vec4 src = texture2D(u_content, gl_FragCoord.xy / u_resolution);
  vec2 cell = floor(gl_FragCoord.xy / u_size);
  float n = (hash(cell) + hash(cell + 17.0)) * 0.5 - 0.5;
  vec3 color = src.rgb * u_tint + n * u_amount * src.a;
  gl_FragColor = vec4(color, src.a);
}
