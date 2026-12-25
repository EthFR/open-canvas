/** @resolution */
uniform vec2 u_resolution;

/** @backdrop */
uniform sampler2D u_backdrop;

/**
 * @label Red row
 * @default 1, 0, 0, 0
 */
uniform vec4 u_red;

/**
 * @label Green row
 * @default 0, 1, 0, 0
 */
uniform vec4 u_green;

/**
 * @label Blue row
 * @default 0, 0, 1, 0
 */
uniform vec4 u_blue;

void main() {
  vec3 c = texture2D(u_backdrop, gl_FragCoord.xy / u_resolution).rgb;
  vec3 v = vec3(dot(u_red.xyz, c), dot(u_green.xyz, c), dot(u_blue.xyz, c)) + vec3(u_red.w, u_green.w, u_blue.w);
  gl_FragColor = vec4(clamp(v, 0.0, 1.0), 1.0);
}
