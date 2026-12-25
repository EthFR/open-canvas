// (c) Anthropic PBC. All rights reserved. Use is subject to the Legal Agreements outlined here: https://code.claude.com/docs/en/legal-and-compliance.

// Version: 0.3.354

//! symbol-dispose-prelude: defines Symbol.dispose and Symbol.asyncDispose if missing, for this bundle's `using`.
if (typeof Symbol.dispose !== "symbol") {
  try {
    Symbol.dispose = Symbol.for("Symbol.dispose");
  } catch {}
}
if (typeof Symbol.asyncDispose !== "symbol") {
  try {
    Symbol.asyncDispose = Symbol.for("Symbol.asyncDispose");
  } catch {}
}
import {
  R,
  Ms,
  I,
  v,
  u,
  ie,
  p,
  he,
  Ne,
  Oe,
  c,
  Zo,
  A,
  fn,
  St,
  ot,
  o,
  y,
  P,
  Ae,
  Me,
  g,
  es,
  C,
  n,
  Ue,
  _,
  i,
  Fe,
  gn,
  w,
  N,
  xe,
  L,
  Et,
  yt,
  k,
  j,
  $r,
  He,
  Be,
  st,
  ss,
  le,
  zr,
  Se,
  _n,
  je,
  Ct,
  Ie,
  Sn,
  En,
  O,
  Xr,
  Wt,
  rr,
  Zr,
  T,
  de,
  is,
  h,
  bt,
  E,
  d,
  x,
  as,
  ls,
  ir,
  Te,
  Cn,
  B,
  ne,
  us,
  cs,
  ps,
  fs,
  gs,
  bn,
  S,
  lr,
  On,
  ms,
  hs,
  it,
  pr,
  e,
  D,
  Kt,
  Ot,
  Ke,
  _s,
  zt,
  Ee,
  to,
  ve,
  $e,
  Rn,
  Tn,
  Vt,
  fr,
  Ss,
  Es,
  gr,
  ys,
  G,
  mr,
  U,
  s,
  b,
  oe,
  ro,
  we,
  Rt,
  wn,
  _r,
  se,
  Yt,
  a,
  Os,
  Sr,
  ce,
  As,
  J,
  Jt,
  ze,
  Xt,
  Dn,
  t,
  H,
  wt,
  X,
  kt,
  ao,
  vn,
  Ve,
  xs,
  z,
  at,
  yr,
  Cr,
  pe,
  _o,
  Pe,
  Ps,
  Ls,
  So,
} from "./core-8et0tpj6.mjs";
import { jo, Go, nt, Zn, Ut, l } from "./core-58bhf36n.mjs";
import { r } from "./core-j7zpwb3c.mjs";
import { Ho, Mt, un, m } from "./core-nq7qyrq6.mjs";
import { cn } from "./core-9q4mamz4.mjs";
import { Je, Oo, Xe, kr, en, Ao, Ro, To, wo } from "./core-64bde750.mjs";
import "./core-77wh0s0b.mjs";
import { Uo, tt, ke, Fo, Yn, Hr, ht, te, ln, Jn, Xn } from "./core-edyrpd8a.mjs";
import { It, vt, Qt } from "./core-hfnmxx5f.mjs";
import "./core-ayx7fzcv.mjs";
import { Q } from "./core-71mfk7xy.mjs";
import { bo } from "./core-agx2z01r.mjs";
import { Hn, ct, tn, fe, pt, Pt, Bn, ft, xr, Ir, Wn, qe, vr, Ze, ge, Z, Pr } from "./core-wnzg7nkg.mjs";
function Ci(f) {
  return f.toUpperCase().replaceAll("-", "_");
}
function er(f) {
  return [...f].map((M) => (M.toLowerCase() === M ? M : `[${M}${M.toLowerCase()}]`)).join("");
}
var vb,
  xb,
  Ez,
  Sz,
  Mb,
  hz,
  yz,
  Ub,
  Hb,
  Fb,
  zb,
  Oz,
  Bb,
  Rz,
  vg,
  jb = "(?:[A-Za-z0-9]+(?:___[A-Za-z0-9]+)*__)+[A-Za-z]{2,}",
  Az,
  Cz,
  xg,
  dc,
  bz,
  Tz,
  Pz;
var cc = R(() => {
  ((vb = [
    "ANTHROPIC_API_KEY",
    "CLAUDE_CODE_OAUTH_TOKEN",
    "CLAUDE_CODE_SESSIONS_OAUTH_TOKEN",
    "CLAUDE_CODE_MARL_SORREL",
    "CLAUDE_CODE_RUNNER_MODEL_SOCKET",
    "CLAUDE_CODE_ARTIFACTS_API_TOKEN",
    "CLAUDE_CODE_MEMORY_API_TOKEN",
    "CLAUDE_CODE_SLACK_TAG_TOKEN",
    "ANTHROPIC_AUTH_TOKEN",
    "ANTHROPIC_FOUNDRY_API_KEY",
    "ANTHROPIC_FOUNDRY_AUTH_TOKEN",
    "ANTHROPIC_AWS_API_KEY",
    "ANTHROPIC_CUSTOM_HEADERS",
    "AWS_SECRET_ACCESS_KEY",
    "AWS_SESSION_TOKEN",
    "AWS_BEARER_TOKEN_BEDROCK",
    "GOOGLE_APPLICATION_CREDENTIALS",
    "GOOGLE_GHA_CREDS_PATH",
    "AZURE_CLIENT_SECRET",
    "IDENTITY_HEADER",
    "MSI_SECRET",
    "AZURE_CLIENT_CERTIFICATE_PATH",
    "AZURE_CLIENT_CERTIFICATE_PASSWORD",
    "AZURE_PASSWORD",
    "AZURE_FEDERATED_TOKEN_FILE",
    "AWS_WEB_IDENTITY_TOKEN_FILE",
    "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI",
    "AWS_CONTAINER_CREDENTIALS_FULL_URI",
    "AWS_CONTAINER_AUTHORIZATION_TOKEN",
    "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE",
    "CLOUDSDK_AUTH_ACCESS_TOKEN",
    "GOOGLE_OAUTH_ACCESS_TOKEN",
    "CLAUDE_CODE_OAUTH_REFRESH_TOKEN",
    "HF_TOKEN",
    "HUGGING_FACE_HUB_TOKEN",
    "HUGGINGFACEHUB_API_TOKEN",
    "NODE_AUTH_TOKEN",
    "NUGET_AUTH_TOKEN",
    "CARGO_REGISTRY_TOKEN",
    "TWINE_PASSWORD",
    "TWINE_USERNAME",
    "PYPI_TOKEN",
    "PYPI_API_TOKEN",
    "UV_PUBLISH_TOKEN",
    "UV_PUBLISH_PASSWORD",
    "UV_PUBLISH_USERNAME",
    "FLIT_PASSWORD",
    "FLIT_USERNAME",
    "HATCH_INDEX_AUTH",
    "HATCH_INDEX_USER",
    "GEM_HOST_API_KEY",
    "MATURIN_PYPI_TOKEN",
    "MATURIN_PASSWORD",
    "MATURIN_USERNAME",
    "CONAN_LOGIN_USERNAME",
    "CONAN_PASSWORD",
    "ANACONDA_API_TOKEN",
    "BINSTAR_API_TOKEN",
    "VAULT_TOKEN",
    "VAULT_AUTH_TOKEN",
    "VAULT_ROLE_ID",
    "VAULT_SECRET_ID",
    "CONSUL_HTTP_TOKEN",
    "CONSUL_HTTP_AUTH",
    "NOMAD_TOKEN",
    "NOMAD_HTTP_AUTH",
    "CI_REGISTRY_USER",
    "CI_DEPLOY_USER",
    "JF_USER",
    "FASTLANE_SESSION",
    "MATCH_GIT_BASIC_AUTHORIZATION",
    "SONAR_TOKEN",
    "SONARQUBE_SCANNER_PARAMS",
    "SONAR_SCANNER_JSON_PARAMS",
    "SLACK_WEBHOOK_URL",
    "SLACK_WEBHOOK",
    "DISCORD_WEBHOOK",
    "DISCORD_WEBHOOK_URL",
    "TEAMS_WEBHOOK_URL",
    "MS_TEAMS_WEBHOOK_URI",
    "ANTHROPIC_IDENTITY_TOKEN",
    "ANTHROPIC_IDENTITY_TOKEN_FILE",
    "CLOUDSDK_AUTH_ACCESS_TOKEN_FILE",
    "CLOUDSDK_AUTH_AUTHORIZATION_TOKEN_FILE",
    "AZURE_AUTH_LOCATION",
    "ACTIONS_ID_TOKEN_REQUEST_TOKEN",
    "ACTIONS_ID_TOKEN_REQUEST_URL",
    "ACTIONS_RUNTIME_TOKEN",
    "ACTIONS_RUNTIME_URL",
    "ALL_INPUTS",
    "VSS_NUGET_EXTERNAL_FEED_ENDPOINTS",
    "ARTIFACTS_CREDENTIALPROVIDER_EXTERNAL_FEED_ENDPOINTS",
    "VSS_NUGET_ACCESSTOKEN",
    "ARTIFACTS_CREDENTIALPROVIDER_ACCESSTOKEN",
    "COMPOSER_AUTH",
    "OVERRIDE_GITHUB_TOKEN",
    "DEFAULT_WORKFLOW_TOKEN",
    "SSH_SIGNING_KEY",
  ]),
    (xb = [
      "PIP_INDEX_URL",
      "PIP_EXTRA_INDEX_URL",
      "PIP_FIND_LINKS",
      "UV_INDEX_URL",
      "UV_EXTRA_INDEX_URL",
      "UV_DEFAULT_INDEX",
      "UV_INDEX",
      "UV_FIND_LINKS",
      "UV_PUBLISH_URL",
      "TWINE_REPOSITORY_URL",
      "FLIT_INDEX_URL",
      "HATCH_INDEX_REPO",
      "NPM_CONFIG_REGISTRY",
      "YARN_REGISTRY",
      "YARN_NPM_REGISTRY_SERVER",
      "YARN_NPM_PUBLISH_REGISTRY",
      "COREPACK_NPM_REGISTRY",
      "BUN_CONFIG_REGISTRY",
      "GOPROXY",
    ]),
    (Ez = new Set(xb)),
    (Sz = vb.flatMap((f) => [f, `INPUT_${f}`])),
    (Mb = [
      "ANTHROPIC_API_KEY",
      "ANTHROPIC_AUTH_TOKEN",
      "ANTHROPIC_CUSTOM_HEADERS",
      "CLAUDE_CODE_OAUTH_TOKEN",
      "CLAUDE_CODE_SESSIONS_OAUTH_TOKEN",
      "CLAUDE_CODE_MARL_SORREL",
      "CLAUDE_CODE_RUNNER_MODEL_SOCKET",
      "CLAUDE_CODE_OAUTH_REFRESH_TOKEN",
      "CLAUDE_CODE_ARTIFACTS_API_TOKEN",
      "CLAUDE_CODE_MEMORY_API_TOKEN",
      "CLAUDE_CODE_SLACK_TAG_TOKEN",
      "ANTHROPIC_FOUNDRY_API_KEY",
      "ANTHROPIC_FOUNDRY_AUTH_TOKEN",
      "ANTHROPIC_AWS_API_KEY",
      "ANTHROPIC_IDENTITY_TOKEN",
      "ANTHROPIC_IDENTITY_TOKEN_FILE",
      "ALL_INPUTS",
    ]),
    (hz = Mb.flatMap((f) => [f, `INPUT_${f}`])));
  ((yz = ["CONN", "CONNECT", "CONNECTION"].flatMap((f) =>
    ["", "_"].flatMap((M) =>
      ["STR", "STRING", "STRS", "STRINGS"].flatMap((F) => {
        let W = `*${er(`${f}${M}${F}`)}`;
        return [W, `${W}_*`, `${W}[0-9]*`];
      }),
    ),
  )),
    (Ub = [
      "TOKEN",
      "SECRET",
      "PASSWORD",
      "PASSWD",
      "PASSPHRASE",
      "KEY",
      "AUTH",
      "COOKIE",
      "PAT",
      "DSN",
      "WEBHOOK",
      "CREDENTIAL",
      "CREDENTIALS",
      "CREDS",
      "APIKEY",
      "ACCESSKEY",
      "SECRETKEY",
      "ACCOUNTKEY",
      "PRIVATEKEY",
      "AUTHKEY",
      "SSHKEY",
      "SIGNINGKEY",
      "MASTERKEY",
      "DEPLOYKEY",
      "ENCRYPTIONKEY",
      "PGPASSWORD",
      "SSHPASS",
    ]),
    (Hb = ["PWD", "PASS", "JWT"]),
    (Fb = ["TOKEN", "SECRET", "PASSWORD", "PASSWD", "PASSPHRASE"]),
    (zb = ["KEY", "SECRET", "PASSWORD", "CREDENTIAL"]),
    (Oz = new RegExp(
      `((^|_)(${Ub.join("|")}|(${zb.join("|")})S)|_(${Hb.join("|")})|(${Fb.join("|")}))(?=$|[_0-9])`,
      "i",
    )),
    (Bb = [
      "JAVA_TOOL_OPTIONS",
      "JDK_JAVA_OPTIONS",
      "_JAVA_OPTIONS",
      "IBM_JAVA_OPTIONS",
      "OPENJ9_JAVA_OPTIONS",
      "MAVEN_OPTS",
      "GRADLE_OPTS",
      "MAVEN_ARGS",
      "MAVEN_CONFIG",
      "ANT_OPTS",
      "ANT_ARGS",
      "JAVA_OPTS",
      "SBT_OPTS",
      "JVM_OPTS",
      "LEIN_JVM_OPTS",
      "ES_JAVA_OPTS",
      "SONAR_SCANNER_OPTS",
      "SONAR_SCANNER_JAVA_OPTS",
    ]),
    (Rz = new Set(Bb)),
    (vg = ["BUILD", "LOCAL", "MIRROR", "PATH", "WITH", "WITHOUT", "CACHE", "DISABLE", "IGNORE", "ONLY"]),
    (Az = new RegExp(`^(?:INPUT_)?BUNDLE_(?!(?:${vg.join("|")})__(?!${jb}$))\\w*__`, "i")),
    (Cz = vg
      .flatMap((f) => [
        `[Bb][Uu][Nn][Dd][Ll][Ee]_${er(f)}__*`,
        `[Ii][Nn][Pp][Uu][Tt]_[Bb][Uu][Nn][Dd][Ll][Ee]_${er(f)}__*`,
      ])
      .join("|")),
    (xg = [
      "INPUT_",
      "ORG_GRADLE_PROJECT_",
      "POETRY_PYPI_TOKEN_",
      "POETRY_HTTP_BASIC_",
      "CARGO_REGISTRIES_",
      "CONAN_LOGIN_USERNAME_",
      "CONAN_PASSWORD_",
    ]),
    (dc = ["POETRY_HTTP_BASIC_", "CONAN_LOGIN_USERNAME_"]),
    (bz = new RegExp(`^(?:${xg.join("|")})`, "i")),
    (Tz = new RegExp(`^(?:INPUT_)?(?:${dc.join("|")})`, "i")),
    (Pz = dc
      .flatMap((f) => [
        `${er(f)}*`,
        `${er(`INPUT_${f}`)}*`,
        `${er(`INPUT_${f.replace(/_/g, "-")}`).replace(/^INPUT-/, "INPUT_")}*`,
      ])
      .concat(
        xg
          .filter((f) => !dc.includes(f))
          .flatMap((f) =>
            ["USER", "USERNAME", "USER_NAME", "USER-NAME"].flatMap((M) =>
              ["", "[0-9]", "[0-9][0-9]", "[_-][0-9]", "[_-][0-9][0-9]"].map(
                (F) => `${er(f)}*${er(M)}${F}`,
              ),
            ),
          ),
      )
      .join("|")));
});
var Gb, $b, Mg, Ug;
var Hg = R(() => {
  ((Gb = [
    "SSL_CERT_FILE",
    "NODE_EXTRA_CA_CERTS",
    "REQUESTS_CA_BUNDLE",
    "CURL_CA_BUNDLE",
    "CLOUDSDK_CORE_CUSTOM_CA_CERTS_FILE",
    "HTTPLIB2_CA_CERTS",
  ]),
    ($b = [
      "AWS_CA_BUNDLE",
      "DENO_CERT",
      "CARGO_HTTP_CAINFO",
      "PIP_CERT",
      "GIT_SSL_CAINFO",
      "GRPC_DEFAULT_SSL_ROOTS_FILE_PATH",
      "NIX_SSL_CERT_FILE",
      "HEX_CACERTS_PATH",
    ]),
    (Mg = [...Gb, ...$b]),
    (Ug = { UV_NATIVE_TLS: "true", DENO_TLS_CA_STORE: "system,mozilla" }));
});
var Wb, Nz, Kb, Vb, Yb, kz, Dz, Lz, vz, uc, pc, Jb, Xb, xz;
var Fg = R(() => {
  ((Wb = Object.freeze(["-c", "core.hooksPath=/dev/null", "-c", "core.fsmonitor="])),
    (Nz = Object.freeze([
      "--no-optional-locks",
      "status",
      "--porcelain",
      "--untracked-files=normal",
      "--ignore-submodules=dirty",
    ])),
    (Kb = Object.freeze({ GIT_LFS_SKIP_SMUDGE: "1" })),
    (Vb = [
      "'alias.remote-none=version'",
      "'alias.remote-none.command=version'",
      "'alias.remote-/.command=version'",
      "'fetch.bundleURI='",
      "'help.autocorrect=0'",
    ]),
    (Yb = Vb.join(" ")),
    (kz = Object.freeze({
      GIT_ALLOW_PROTOCOL: "/",
      GIT_CONFIG_PARAMETERS: Yb,
      GIT_NO_LAZY_FETCH: "1",
      GIT_NO_REPLACE_OBJECTS: "1",
      GIT_TERMINAL_PROMPT: "0",
      ...Kb,
    })),
    (Dz = Object.freeze({ LC_ALL: "C", LANGUAGE: "C" })),
    (Lz = Object.freeze({ GIT_SSH_COMMAND: "false" })),
    (vz = Object.freeze([
      ...Wb,
      "-c",
      "safe.bareRepository=explicit",
      "-c",
      "protocol.file.allow=never",
    ])),
    (uc = [
      "GIT_DIR",
      "GIT_WORK_TREE",
      "GIT_COMMON_DIR",
      "GIT_INDEX_FILE",
      "GIT_CEILING_DIRECTORIES",
      "GIT_DISCOVERY_ACROSS_FILESYSTEM",
      "GIT_OBJECT_DIRECTORY",
      "GIT_ALTERNATE_OBJECT_DIRECTORIES",
      "GIT_SHALLOW_FILE",
      "GIT_NAMESPACE",
      "GIT_IMPLICIT_WORK_TREE",
      "GIT_REFERENCE_BACKEND",
    ]),
    (pc = [
      ...uc,
      "GIT_CONFIG_COUNT",
      "GIT_CONFIG_PARAMETERS",
      "GIT_CONFIG_GLOBAL",
      "GIT_CONFIG_SYSTEM",
      "GIT_CONFIG",
    ]),
    (Jb = /^GIT_CONFIG_(KEY|VALUE)_\d+$/),
    (Xb = new RegExp(Jb.source, "i")),
    (xz = new Set(pc)));
});
function Bg(f) {
  let M = 0,
    F = f.length;
  while (M < F && zg(f.charCodeAt(M))) M++;
  while (F > M && zg(f.charCodeAt(F - 1))) F--;
  let W = Zb(f.slice(M, F));
  if (W !== -1) return { kind: "line_break", index: fc(f, M + W) };
  for (let K = M; K < F; K++) {
    let V = f.charCodeAt(K);
    if (V === 0) return { kind: "nul", index: fc(f, K) };
    if (V > 255) return { kind: "non_ascii", index: fc(f, K), codePoint: qb(f, K) };
  }
  return null;
}
function Zb(f) {
  let M = f.indexOf(`
`),
    F = f.indexOf("\r");
  if (M === -1) return F;
  return F === -1 ? M : Math.min(M, F);
}
function zg(f) {
  return f === 9 || f === 32 || f === 10 || f === 13;
}
function qb(f, M) {
  return f.codePointAt(M) ?? f.charCodeAt(M);
}
function fc(f, M) {
  let F = 0;
  for (let W = 0; W < M; W++) {
    let K = f.charCodeAt(W);
    if (K >= 55296 && K <= 56319 && W + 1 < f.length && (f.charCodeAt(W + 1) & 64512) === 56320) W++;
    F++;
  }
  return F;
}
var jg = () => {};
var Gg = () => {};
var gc;
var $g = R(() => {
  gc = ["NODE_TLS_REJECT_UNAUTHORIZED", "BUN_TLS_REFUSE_DISTRUSTED_KEYS"];
});
var Wg;
var Kg = R(() => {
  Wg = [
    "YARN_HTTP_PROXY",
    "YARN_HTTPS_PROXY",
    "npm_config_proxy",
    "npm_config_https_proxy",
    "npm_config_noproxy",
    "GLOBAL_AGENT_HTTP_PROXY",
    "GLOBAL_AGENT_HTTPS_PROXY",
    "GLOBAL_AGENT_NO_PROXY",
    "DOCKER_HTTP_PROXY",
    "DOCKER_HTTPS_PROXY",
    "ELECTRON_GET_USE_PROXY",
    "CLOUDSDK_PROXY_TYPE",
    "CLOUDSDK_PROXY_ADDRESS",
    "CLOUDSDK_PROXY_PORT",
    "CLOUDSDK_PROXY_USERNAME",
    "CLOUDSDK_PROXY_PASSWORD",
    "FSSPEC_GCS",
    "JAVA_TOOL_OPTIONS",
  ];
});
function Jg(f, M) {
  return (
    (f === "CLAUDE_CONFIG_DIR" ||
      f === "CLAUDE_SECURESTORAGE_CONFIG_DIR" ||
      f === "ANTHROPIC_CONFIG_DIR") &&
    M.trim() === ""
  );
}
function om(f) {
  let M = f.CLAUDE_CODE_HOST_AUTH_ENV_VAR;
  if (!M || cT.includes(M) || bi.includes(M)) return;
  return M;
}
function mT(f) {
  if (/\r(?!\n)/.test(f)) return !0;
  return f.split(/\n|\r\n/).some((M) => {
    let F = M.indexOf(":");
    if (F === -1) return !1;
    let W = M.slice(0, F).trim();
    return !am.test(W) || Bg(M.slice(F + 1)) !== null || gT.test(W.toLowerCase());
  });
}
function lm(f, M) {
  let F = f.toUpperCase();
  return uT.has(F) || _T(F, M) || (F === "ANTHROPIC_CUSTOM_HEADERS" && !mT(M));
}
function _T(f, M) {
  return (pT.has(f) && u(M)) || (fT.has(f) && ie(M));
}
var bi,
  Zz,
  Vg,
  Yg = "OTEL_EXPORTER_OTLP_",
  mc,
  Xg,
  Zg,
  za,
  qg,
  Qg,
  _c,
  eT,
  tT,
  qz,
  Ba,
  em,
  Ec,
  ja,
  nT,
  Sc,
  oT,
  Qz,
  e0,
  rT,
  hc,
  ks,
  yc,
  t0,
  tm,
  sT,
  iT,
  aT,
  lT,
  n0,
  nm = "CLAUDE_CODE_AUTO_MODE_MODEL",
  o0,
  dT,
  Ga,
  cT,
  rm,
  Oc,
  sm,
  im,
  uT,
  pT,
  fT,
  gT,
  am;
var tr = R(() => {
  Hg();
  A();
  h();
  Fg();
  jg();
  Gg();
  $g();
  Kg();
  ((bi = [
    "CLAUDE_CODE_USE_BEDROCK",
    "CLAUDE_CODE_USE_VERTEX",
    "CLAUDE_CODE_USE_FOUNDRY",
    "CLAUDE_CODE_USE_ANTHROPIC_AWS",
    "CLAUDE_CODE_USE_ANTHROPIC_GOOGLE_CLOUD",
    "CLAUDE_CODE_USE_MANTLE",
    "CLAUDE_CODE_USE_GATEWAY",
    "CLAUDE_CODE_USE_GATEWAY_AUTH",
    "ANTHROPIC_FOUNDRY_RESOURCE",
    "ANTHROPIC_VERTEX_PROJECT_ID",
    "ANTHROPIC_AWS_WORKSPACE_ID",
    "ANTHROPIC_GOOGLE_CLOUD_PROJECT",
    "ANTHROPIC_GOOGLE_CLOUD_LOCATION",
    "ANTHROPIC_GOOGLE_CLOUD_WORKSPACE_ID",
    "CLOUD_ML_REGION",
  ]),
    (Zz = new Set(bi.filter((f) => f.startsWith("CLAUDE_CODE_USE_")))),
    (Vg = ["CLAUDE_CODE_USE_BEDROCK", "CLAUDE_CODE_USE_ANTHROPIC_AWS", "CLAUDE_CODE_USE_MANTLE"]));
  ((mc = [
    "OTEL_LOG_RAW_API_BODIES",
    "OTEL_LOG_SYSTEM_PROMPTS",
    "OTEL_LOG_USER_PROMPTS",
    "OTEL_LOG_ASSISTANT_RESPONSES",
    "OTEL_LOG_TOOL_CONTENT",
    "OTEL_LOG_TOOL_DETAILS",
    "OTEL_LOG_MANAGED_SETTINGS",
    "OTEL_LOGS_EXPORTER",
    "ENABLE_BETA_TRACING_DETAILED",
    "BETA_TRACING_ENDPOINT",
    "ANT_OTEL_LOGS_EXPORTER",
  ]),
    (Xg = [Yg, `ANT_${Yg}`]),
    (Zg = [
      "OTEL_EXPORTER_OTLP_ENDPOINT",
      "OTEL_EXPORTER_OTLP_HEADERS",
      "OTEL_EXPORTER_OTLP_PROTOCOL",
      "OTEL_EXPORTER_OTLP_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_CLIENT_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_CLIENT_KEY",
      "OTEL_EXPORTER_OTLP_INSECURE",
      "OTEL_EXPORTER_OTLP_TRACES_ENDPOINT",
      "OTEL_EXPORTER_OTLP_TRACES_HEADERS",
      "OTEL_EXPORTER_OTLP_TRACES_PROTOCOL",
      "OTEL_EXPORTER_OTLP_TRACES_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_TRACES_CLIENT_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_TRACES_CLIENT_KEY",
      "OTEL_EXPORTER_OTLP_TRACES_INSECURE",
      "OTEL_EXPORTER_OTLP_METRICS_ENDPOINT",
      "OTEL_EXPORTER_OTLP_METRICS_HEADERS",
      "OTEL_EXPORTER_OTLP_METRICS_PROTOCOL",
      "OTEL_EXPORTER_OTLP_METRICS_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_METRICS_CLIENT_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_METRICS_CLIENT_KEY",
      "OTEL_EXPORTER_OTLP_METRICS_INSECURE",
      "OTEL_EXPORTER_OTLP_LOGS_ENDPOINT",
      "OTEL_EXPORTER_OTLP_LOGS_HEADERS",
      "OTEL_EXPORTER_OTLP_LOGS_PROTOCOL",
      "OTEL_EXPORTER_OTLP_LOGS_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_LOGS_CLIENT_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_LOGS_CLIENT_KEY",
      "OTEL_EXPORTER_OTLP_LOGS_INSECURE",
      "OTEL_EXPORTER_OTLP_PROFILES_ENDPOINT",
      "OTEL_EXPORTER_OTLP_PROFILES_HEADERS",
      "OTEL_EXPORTER_OTLP_PROFILES_PROTOCOL",
      "OTEL_EXPORTER_OTLP_PROFILES_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_PROFILES_CLIENT_CERTIFICATE",
      "OTEL_EXPORTER_OTLP_PROFILES_CLIENT_KEY",
      "OTEL_EXPORTER_OTLP_PROFILES_INSECURE",
      "OTEL_EXPORTER_PROMETHEUS_HOST",
      "OTEL_EXPORTER_PROMETHEUS_PORT",
      "CLAUDE_CODE_ENABLE_TELEMETRY",
      "OTEL_LOGS_EXPORTER",
      "OTEL_METRICS_EXPORTER",
      "OTEL_TRACES_EXPORTER",
      "CLAUDE_CODE_ENHANCED_TELEMETRY_BETA",
      "ENABLE_ENHANCED_TELEMETRY_BETA",
      "OTEL_LOG_SYSTEM_PROMPTS",
      "OTEL_LOG_USER_PROMPTS",
      "OTEL_LOG_ASSISTANT_RESPONSES",
      "OTEL_LOG_TOOL_CONTENT",
      "OTEL_LOG_TOOL_DETAILS",
      "OTEL_LOG_TOOL_NAMES",
      "OTEL_LOG_MANAGED_SETTINGS",
      "OTEL_RESOURCE_INCLUDE_HOST",
    ]),
    (za = {
      apiKeyHelper: ["ANTHROPIC_BASE_URL", "_CLAUDE_CODE_ASSUME_FIRST_PARTY_BASE_URL"],
      awsAuthRefresh: [
        ...Vg,
        "ANTHROPIC_BEDROCK_BASE_URL",
        "ANTHROPIC_AWS_BASE_URL",
        "ANTHROPIC_BEDROCK_MANTLE_BASE_URL",
      ],
      awsCredentialExport: [
        ...Vg,
        "ANTHROPIC_BEDROCK_BASE_URL",
        "ANTHROPIC_AWS_BASE_URL",
        "ANTHROPIC_BEDROCK_MANTLE_BASE_URL",
      ],
      gcpAuthRefresh: [
        "CLAUDE_CODE_USE_VERTEX",
        "CLAUDE_CODE_USE_ANTHROPIC_GOOGLE_CLOUD",
        "ANTHROPIC_VERTEX_BASE_URL",
        "ANTHROPIC_GOOGLE_CLOUD_BASE_URL",
      ],
    }),
    (qg = ["CLAUDE_CODE_MEMORY_API_BASE_URL", "CLAUDE_CODE_MEMORY_API_TOKEN"]),
    (Qg = [
      "CLAUDE_CODE_ARTIFACTS_API_BASE_URL",
      "CLAUDE_CODE_ARTIFACTS_API_TOKEN",
      "CLAUDE_CODE_ARTIFACT_ASSET_BASE_URL",
      "CLAUDE_CODE_ARTIFACT_LIVE_BASE_URL",
      "CLAUDE_CODE_ARTIFACT_SYNC_BASE_URL",
      "CLAUDE_CODE_ARTIFACT_VIEWER_BASE_URL",
    ]),
    (_c = [
      "ANTHROPIC_BASE_URL",
      "_CLAUDE_CODE_ASSUME_FIRST_PARTY_BASE_URL",
      "ANTHROPIC_BEDROCK_BASE_URL",
      "ANTHROPIC_VERTEX_BASE_URL",
      "ANTHROPIC_FOUNDRY_BASE_URL",
      "ANTHROPIC_AWS_BASE_URL",
      "ANTHROPIC_GOOGLE_CLOUD_BASE_URL",
      "ANTHROPIC_BEDROCK_MANTLE_BASE_URL",
      ...Qg,
      ...qg,
    ]),
    (eT = ["CLAUDE_CODE_HOST_GATEWAY", "CLAUDE_CODE_HOST_GATEWAY_KEY_HELPER"]),
    (tT = [
      {
        endpoint: "ANTHROPIC_BASE_URL",
        companions: ["_CLAUDE_CODE_ASSUME_FIRST_PARTY_BASE_URL", ...eT, "ANTHROPIC_CUSTOM_HEADERS"],
      },
      {
        endpoint: "ANTHROPIC_BEDROCK_BASE_URL",
        selection: "CLAUDE_CODE_USE_BEDROCK",
        companions: ["CLAUDE_CODE_SKIP_BEDROCK_AUTH", "ANTHROPIC_CUSTOM_HEADERS"],
      },
      {
        endpoint: "ANTHROPIC_VERTEX_BASE_URL",
        selection: "CLAUDE_CODE_USE_VERTEX",
        companions: ["CLAUDE_CODE_SKIP_VERTEX_AUTH", "ANTHROPIC_CUSTOM_HEADERS"],
      },
      {
        endpoint: "ANTHROPIC_FOUNDRY_BASE_URL",
        selection: "CLAUDE_CODE_USE_FOUNDRY",
        companions: ["CLAUDE_CODE_SKIP_FOUNDRY_AUTH", "ANTHROPIC_CUSTOM_HEADERS"],
      },
      {
        endpoint: "ANTHROPIC_AWS_BASE_URL",
        selection: "CLAUDE_CODE_USE_ANTHROPIC_AWS",
        companions: ["CLAUDE_CODE_SKIP_ANTHROPIC_AWS_AUTH", "ANTHROPIC_CUSTOM_HEADERS"],
      },
      {
        endpoint: "ANTHROPIC_GOOGLE_CLOUD_BASE_URL",
        selection: "CLAUDE_CODE_USE_ANTHROPIC_GOOGLE_CLOUD",
        companions: ["CLAUDE_CODE_SKIP_ANTHROPIC_GOOGLE_CLOUD_AUTH", "ANTHROPIC_CUSTOM_HEADERS"],
      },
      {
        endpoint: "ANTHROPIC_BEDROCK_MANTLE_BASE_URL",
        selection: "CLAUDE_CODE_USE_MANTLE",
        companions: ["CLAUDE_CODE_SKIP_MANTLE_AUTH", "ANTHROPIC_CUSTOM_HEADERS"],
      },
    ]),
    (qz = c(tT.flatMap((f) => [f.endpoint, ...f.companions]))),
    (Ba = [
      "ANTHROPIC_API_KEY",
      "ANTHROPIC_AUTH_TOKEN",
      "CLAUDE_CODE_OAUTH_TOKEN",
      "AWS_BEARER_TOKEN_BEDROCK",
      "ANTHROPIC_FOUNDRY_API_KEY",
      "ANTHROPIC_FOUNDRY_AUTH_TOKEN",
      "ANTHROPIC_AWS_API_KEY",
    ]),
    (em = [...Ba, "ANTHROPIC_CUSTOM_HEADERS"]),
    (Ec = [
      "CLAUDE_CODE_SKIP_BEDROCK_AUTH",
      "CLAUDE_CODE_SKIP_VERTEX_AUTH",
      "CLAUDE_CODE_SKIP_FOUNDRY_AUTH",
      "CLAUDE_CODE_SKIP_ANTHROPIC_AWS_AUTH",
      "CLAUDE_CODE_SKIP_ANTHROPIC_GOOGLE_CLOUD_AUTH",
      "CLAUDE_CODE_SKIP_MANTLE_AUTH",
    ]),
    (ja = [
      "ANTHROPIC_MODEL",
      "ANTHROPIC_DEFAULT_MODEL",
      "ANTHROPIC_DEFAULT_FABLE_MODEL",
      "ANTHROPIC_DEFAULT_FABLE_MODEL_DESCRIPTION",
      "ANTHROPIC_DEFAULT_FABLE_MODEL_NAME",
      "ANTHROPIC_DEFAULT_FABLE_MODEL_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL_DESCRIPTION",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL_NAME",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_DEFAULT_OPUS_MODEL",
      "ANTHROPIC_DEFAULT_OPUS_MODEL_DESCRIPTION",
      "ANTHROPIC_DEFAULT_OPUS_MODEL_NAME",
      "ANTHROPIC_DEFAULT_OPUS_MODEL_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_DEFAULT_SONNET_MODEL",
      "ANTHROPIC_DEFAULT_SONNET_MODEL_DESCRIPTION",
      "ANTHROPIC_DEFAULT_SONNET_MODEL_NAME",
      "ANTHROPIC_DEFAULT_SONNET_MODEL_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_SMALL_FAST_MODEL",
      "ANTHROPIC_SMALL_FAST_MODEL_AWS_REGION",
      "CLAUDE_CODE_SUBAGENT_MODEL",
      "CLAUDE_CODE_WEB_SEARCH_MODEL",
      "CLAUDE_CODE_WORKFLOW_SUBAGENT_MODEL",
      "CLAUDE_CODE_3P_PROBE_WROTE_SONNET_DEFAULT",
      "CLAUDE_CODE_3P_PROBE_WROTE_OPUS_DEFAULT",
      "CLAUDE_CODE_3P_PROBE_WROTE_HAIKU_DEFAULT",
      "CLAUDE_CODE_3P_SEEDED_SONNET_DEFAULT",
      "CLAUDE_CODE_3P_SEEDED_OPUS_DEFAULT",
    ]),
    (nT = ja.filter((f) => /^ANTHROPIC_DEFAULT_[A-Z]+_MODEL$/.test(f))),
    (Sc = [
      "ANTHROPIC_CUSTOM_MODEL_OPTION",
      "ANTHROPIC_CUSTOM_MODEL_OPTION_DESCRIPTION",
      "ANTHROPIC_CUSTOM_MODEL_OPTION_NAME",
      "ANTHROPIC_CUSTOM_MODEL_OPTION_SUPPORTED_CAPABILITIES",
    ]),
    (oT = [
      "CLAUDE_CODE_OAUTH_TOKEN_FILE_DESCRIPTOR",
      "CLAUDE_CODE_GATEWAY_TOKEN_FILE_DESCRIPTOR",
      "CLAUDE_CODE_API_KEY_FILE_DESCRIPTOR",
      "CLAUDE_CODE_WEBSOCKET_AUTH_FILE_DESCRIPTOR",
      "CCR_AGENT_PROXY_TOKEN_FILE_DESCRIPTOR",
    ]),
    (Qz = [
      ...Qg,
      ...qg,
      "CLAUDE_CODE_API_BASE_URL",
      "CLAUDE_BRIDGE_BASE_URL",
      "CLAUDE_BRIDGE_SESSION_INGRESS_URL",
      "CLAUDE_REMOTE_TOOLS_BRIDGE_URL",
      "CLAUDE_CODE_GB_BASE_URL",
      "VOICE_STREAM_BASE_URL",
    ]),
    (e0 = [
      "CLAUDE_CODE_OAUTH_TOKEN",
      "CLAUDE_CODE_SESSIONS_OAUTH_TOKEN",
      "CLAUDE_CODE_MARL_SORREL",
      ...oT,
      "CLAUDE_CODE_ARTIFACTS_API_TOKEN",
      "CLAUDE_CODE_SLACK_TAG_TOKEN",
      "CLAUDE_CODE_HFI_BEARER_TOKEN",
      "CLAUDE_BRIDGE_OAUTH_TOKEN",
      "CLAUDE_TRUSTED_DEVICE_TOKEN",
      "AGENT_PROXY_AUTH_TOKEN",
      "CLAUDE_CODE_MCP_SERVE_AUTH_TOKEN",
      "CLAUDE_BG_AUTH_SNAPSHOT_PATH",
      "CLAUDE_BG_SOCKET_TOKENS_PATH",
      "CLAUDE_BG_RV_AUTH",
      "CLAUDE_BG_PTY_AUTH",
      "CLAUDE_BG_CLAIM_AUTH",
    ]),
    (rT = ["AWS_ACCESS_KEY_ID", "AWS_SECRET_ACCESS_KEY", "AWS_SESSION_TOKEN"]),
    (hc = [
      ...rT,
      "AWS_PROFILE",
      "AWS_CONFIG_FILE",
      "AWS_SHARED_CREDENTIALS_FILE",
      "GOOGLE_APPLICATION_CREDENTIALS",
      "GOOGLE_CLOUD_PROJECT",
    ]),
    (ks = [
      "AWS_CONTAINER_CREDENTIALS_FULL_URI",
      "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI",
      "AWS_CONTAINER_AUTHORIZATION_TOKEN",
      "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE",
      "AWS_EC2_METADATA_SERVICE_ENDPOINT",
      "AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE",
      "AWS_WEB_IDENTITY_TOKEN_FILE",
      "AWS_ROLE_ARN",
    ]),
    (yc = ["GCE_METADATA_HOST", "GCE_METADATA_ROOT", "GCE_METADATA_IP", "METADATA_SERVER_DETECTION"]),
    (t0 = new Set([
      "CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST",
      ...bi,
      ..._c,
      ...Ba,
      ...Ec,
      "CLAUDE_CODE_HOST_AUTH_ENV_VAR",
      "CLAUDE_CODE_SDK_HAS_HOST_AUTH_REFRESH",
      "CLAUDE_CODE_HOST_AUTH_ASK_AT_START",
      "CLAUDE_CODE_HOST_AUTH_REFRESH_TIMEOUT_MS",
      "CLAUDE_CODE_HOST_AUTH_WAIT",
      "CLAUDE_CODE_HOST_CREDS_FILE",
      ...hc,
      "GCLOUD_PROJECT",
      "GOOGLE_CLOUD_QUOTA_PROJECT",
      ...yc,
      ...ks,
      "AWS_REGION",
      "AWS_DEFAULT_REGION",
      ...ja,
      "ANTHROPIC_BEDROCK_SERVICE_TIER",
      "ANTHROPIC_BEDROCK_REGION_PREFIX",
      "CLAUDE_CODE_CERT_STORE",
      "CLAUDE_CODE_DISABLE_FEATURE_FLAGS",
      "DISABLE_GROWTHBOOK",
      "CLAUDE_CODE_AUTO_MODE_MODEL",
      "CLAUDE_CODE_BG_CLASSIFIER_MODEL",
      "CLAUDE_CODE_SUBAGENT_MODEL_FORCE",
      ...Sc,
    ])),
    (tm = ["SSL_CERT_FILE", "SSL_CERT_DIR", "ALL_PROXY"]),
    (sT = ["NPM_CONFIG_HTTPS_PROXY", "NPM_CONFIG_HTTP_PROXY", "NPM_CONFIG_PROXY"]),
    (iT = new Set(uc)),
    (aT = new Set([
      "HTTP_PROXY",
      "HTTPS_PROXY",
      "ALL_PROXY",
      "NO_PROXY",
      "CLAUDE_CODE_PROXY_RESOLVES_HOSTS",
      "CLAUDE_CODE_HTTP_PROXY",
      "CLAUDE_CODE_HTTPS_PROXY",
      "NPM_CONFIG_PROXY",
      "NPM_CONFIG_HTTP_PROXY",
      "NPM_CONFIG_HTTPS_PROXY",
    ])),
    (lT = c([
      ...Mg,
      ...Object.keys(Ug),
      ...Wg.map((f) => f.toUpperCase()),
      ...tm,
      ...pc.filter((f) => !iT.has(f)),
    ]).filter((f) => f !== "NODE_EXTRA_CA_CERTS" && f !== "JAVA_TOOL_OPTIONS" && !aT.has(f))),
    (n0 = new Set([
      "CLAUDE_CODE_CLIENT_CERT",
      "CLAUDE_CODE_CLIENT_KEY",
      "CLAUDE_CODE_CLIENT_KEY_PASSPHRASE",
      "NODE_EXTRA_CA_CERTS",
      "CLAUDE_CODE_DISABLE_LOOPED_CROSS_CERT_DROP",
      "CLAUDE_CODE_DISABLE_SELF_NAMED_CERT_DROP",
      ...gc,
      "CLAUDE_CODE_OAUTH_SCOPES",
      ...lT,
    ])),
    (o0 = new Set([
      ...nT,
      "ANTHROPIC_DEFAULT_MODEL",
      "ANTHROPIC_SMALL_FAST_MODEL",
      "CLAUDE_CODE_SUBAGENT_MODEL",
      "CLAUDE_CODE_WEB_SEARCH_MODEL",
      "CLAUDE_CODE_WORKFLOW_SUBAGENT_MODEL",
    ])),
    (dT = [
      "HTTPS_PROXY",
      "HTTP_PROXY",
      "NO_PROXY",
      ...tm,
      ...sT,
      "NODE_EXTRA_CA_CERTS",
      "CLAUDE_CODE_CERT_STORE",
      "CLAUDE_CODE_DISABLE_LOOPED_CROSS_CERT_DROP",
      "CLAUDE_CODE_DISABLE_SELF_NAMED_CERT_DROP",
      "CLAUDE_CODE_CLIENT_CERT",
      "CLAUDE_CODE_CLIENT_KEY",
      "CLAUDE_CODE_CLIENT_KEY_PASSPHRASE",
      ...gc,
    ]),
    (Ga = [
      ...dT,
      "CLAUDE_CODE_PROXY_RESOLVES_HOSTS",
      "CLAUDE_CODE_ENABLE_PROXY_AUTH_HELPER",
      "CLAUDE_CODE_PROXY_AUTH_HELPER_TTL_MS",
      "CLAUDE_CODE_DISABLE_PROXY_SCHEME_REPAIR",
      "API_FORCE_IDLE_TIMEOUT",
      "ANTHROPIC_UNIX_SOCKET",
      "CLAUDE_CODE_RUNNER_MODEL_SOCKET",
      "CLAUDE_CODE_DISABLE_HTTPS_AGENT_KEEPING",
      "NODE_OPTIONS",
    ]),
    (cT = [
      "ANTHROPIC_UNIX_SOCKET",
      "CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST",
      "CLAUDE_CODE_HOST_AUTH_ENV_VAR",
    ]));
  ((rm = [
    "apiKeyHelper",
    "awsAuthRefresh",
    "awsCredentialExport",
    "customHeadersHelper",
    "fileSuggestion",
    "gcpAuthRefresh",
    "otelHeadersHelper",
    "processWrapper",
    "policyHelpers",
    "proxyAuthHelper",
    "statusLine",
    "subagentStatusLine",
  ]),
    (Oc = ["bwrapPath", "ripgrep", "socatPath"]),
    (sm = [
      "allowAppleEvents",
      "allowNestedUserNamespaces",
      "allowNewRepositories",
      "credentials",
      "enableWeakerNestedSandbox",
      "enableWeakerNetworkIsolation",
      "filesystem.disabled",
      "limits",
      "network.allowAllUnixSockets",
      "network.allowMachLookup",
      "network.allowUnixSockets",
      "network.httpProxyPort",
      "network.socksProxyPort",
      "network.tlsTerminate",
    ]),
    (im = ["required", "egress"]),
    (uT = new Set([
      "ANTHROPIC_BEDROCK_REGION_PREFIX",
      "ANTHROPIC_BEDROCK_SERVICE_TIER",
      "ANTHROPIC_CUSTOM_MODEL_OPTION",
      "ANTHROPIC_CUSTOM_MODEL_OPTION_DESCRIPTION",
      "ANTHROPIC_CUSTOM_MODEL_OPTION_NAME",
      "ANTHROPIC_CUSTOM_MODEL_OPTION_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_DEFAULT_FABLE_MODEL",
      "ANTHROPIC_DEFAULT_FABLE_MODEL_DESCRIPTION",
      "ANTHROPIC_DEFAULT_FABLE_MODEL_NAME",
      "ANTHROPIC_DEFAULT_FABLE_MODEL_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_DEFAULT_MODEL",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL_DESCRIPTION",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL_NAME",
      "ANTHROPIC_DEFAULT_HAIKU_MODEL_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_DEFAULT_OPUS_MODEL",
      "ANTHROPIC_DEFAULT_OPUS_MODEL_DESCRIPTION",
      "ANTHROPIC_DEFAULT_OPUS_MODEL_NAME",
      "ANTHROPIC_DEFAULT_OPUS_MODEL_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_DEFAULT_SONNET_MODEL",
      "ANTHROPIC_DEFAULT_SONNET_MODEL_DESCRIPTION",
      "ANTHROPIC_DEFAULT_SONNET_MODEL_NAME",
      "ANTHROPIC_DEFAULT_SONNET_MODEL_SUPPORTED_CAPABILITIES",
      "ANTHROPIC_FOUNDRY_API_KEY",
      "ANTHROPIC_MODEL",
      "ANTHROPIC_SMALL_FAST_MODEL_AWS_REGION",
      "ANTHROPIC_SMALL_FAST_MODEL",
      "AWS_DEFAULT_REGION",
      "AWS_PROFILE",
      "AWS_REGION",
      "BASH_DEFAULT_BACKGROUND_TIMEOUT_MS",
      "BASH_DEFAULT_TIMEOUT_MS",
      "BASH_MAX_OUTPUT_LENGTH",
      "BASH_MAX_TIMEOUT_MS",
      "CLAUDE_BASH_MAINTAIN_PROJECT_WORKING_DIR",
      "CLAUDE_CODE_API_KEY_HELPER_TTL_MS",
      "CLAUDE_CODE_CUSTOM_HEADERS_HELPER_TTL_MS",
      "CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS",
      "CLAUDE_CODE_DISABLE_FEATURE_FLAGS",
      "CLAUDE_CODE_DISABLE_TERMINAL_TITLE",
      "CLAUDE_CODE_ENABLE_AUTO_MODE",
      "CLAUDE_CODE_ENABLE_DESIGN_SYNC",
      "CLAUDE_CODE_ENABLE_FEEDBACK_SURVEY_FOR_OTEL",
      "CLAUDE_CODE_ENABLE_TELEMETRY",
      "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS",
      "CLAUDE_CODE_IDE_SKIP_AUTO_INSTALL",
      "CLAUDE_CODE_MAX_MCP_DESCRIPTION_LENGTH",
      "CLAUDE_CODE_MAX_OUTPUT_TOKENS",
      "CLAUDE_CODE_SKIP_BEDROCK_AUTH",
      "CLAUDE_CODE_SKIP_FOUNDRY_AUTH",
      "CLAUDE_CODE_SKIP_ANTHROPIC_AWS_AUTH",
      "CLAUDE_CODE_SKIP_ANTHROPIC_GOOGLE_CLOUD_AUTH",
      "CLAUDE_CODE_SKIP_MANTLE_AUTH",
      "CLAUDE_CODE_SKIP_VERTEX_AUTH",
      "CLAUDE_CODE_SUBAGENT_MODEL",
      "CLAUDE_CODE_USE_BEDROCK",
      "CLAUDE_CODE_USE_FOUNDRY",
      "CLAUDE_CODE_USE_ANTHROPIC_AWS",
      "CLAUDE_CODE_USE_ANTHROPIC_GOOGLE_CLOUD",
      "CLAUDE_CODE_USE_GATEWAY",
      "CLAUDE_CODE_USE_MANTLE",
      "CLAUDE_CODE_USE_POWERSHELL_TOOL",
      "CLAUDE_CODE_USE_VERTEX",
      "CLAUDE_CODE_WORKFLOW_SUBAGENT_MODEL",
      "DISABLE_AUTOUPDATER",
      "DISABLE_BUG_COMMAND",
      "DISABLE_COST_WARNINGS",
      "DISABLE_FEEDBACK_COMMAND",
      "DISABLE_GROWTHBOOK",
      "DISABLE_INSTALLATION_CHECKS",
      "DISABLE_UPDATES",
      "ENABLE_TOOL_SEARCH",
      "MAX_MCP_OUTPUT_TOKENS",
      "MAX_THINKING_TOKENS",
      "MCP_CONNECT_TIMEOUT_MS",
      "MCP_TIMEOUT",
      "MCP_TOOL_TIMEOUT",
      "OTEL_EXPORTER_OTLP_COMPRESSION",
      "OTEL_EXPORTER_OTLP_HEADERS",
      "OTEL_EXPORTER_OTLP_LOGS_COMPRESSION",
      "OTEL_EXPORTER_OTLP_LOGS_HEADERS",
      "OTEL_EXPORTER_OTLP_LOGS_PROTOCOL",
      "OTEL_EXPORTER_OTLP_METRICS_COMPRESSION",
      "OTEL_EXPORTER_OTLP_METRICS_HEADERS",
      "OTEL_EXPORTER_OTLP_METRICS_PROTOCOL",
      "OTEL_EXPORTER_OTLP_METRICS_TEMPORALITY_PREFERENCE",
      "OTEL_EXPORTER_OTLP_PROTOCOL",
      "OTEL_EXPORTER_OTLP_TRACES_COMPRESSION",
      "OTEL_EXPORTER_OTLP_TRACES_HEADERS",
      "OTEL_EXPORTER_OTLP_TRACES_PROTOCOL",
      "OTEL_LOG_ASSISTANT_RESPONSES",
      "OTEL_LOG_SYSTEM_PROMPTS",
      "OTEL_LOG_TOOL_CONTENT",
      "OTEL_LOG_TOOL_DETAILS",
      "OTEL_LOG_TOOL_NAMES",
      "OTEL_LOG_USER_PROMPTS",
      "OTEL_LOGS_EXPORT_INTERVAL",
      "OTEL_LOGS_EXPORTER",
      "OTEL_METRIC_EXPORT_INTERVAL",
      "OTEL_METRICS_EXPORTER",
      "OTEL_METRICS_INCLUDE_ACCOUNT_UUID",
      "OTEL_METRICS_INCLUDE_ENTRYPOINT",
      "OTEL_METRICS_INCLUDE_REPOSITORY",
      "OTEL_METRICS_INCLUDE_RESOURCE_ATTRIBUTES",
      "OTEL_METRICS_INCLUDE_SESSION_ID",
      "OTEL_METRICS_INCLUDE_VERSION",
      "OTEL_RESOURCE_ATTRIBUTES",
      "OTEL_RESOURCE_INCLUDE_HOST",
      "OTEL_SERVICE_NAME",
      "OTEL_TRACES_EXPORT_INTERVAL",
      "OTEL_TRACES_EXPORTER",
      "USE_BUILTIN_RIPGREP",
      "VERTEX_REGION_CLAUDE_3_5_HAIKU",
      "VERTEX_REGION_CLAUDE_3_5_SONNET",
      "VERTEX_REGION_CLAUDE_3_7_SONNET",
      "VERTEX_REGION_CLAUDE_4_0_OPUS",
      "VERTEX_REGION_CLAUDE_4_0_SONNET",
      "VERTEX_REGION_CLAUDE_4_1_OPUS",
      "VERTEX_REGION_CLAUDE_4_5_OPUS",
      "VERTEX_REGION_CLAUDE_4_6_OPUS",
      "VERTEX_REGION_CLAUDE_4_7_OPUS",
      "VERTEX_REGION_CLAUDE_4_8_OPUS",
      "VERTEX_REGION_CLAUDE_5_OPUS",
      "VERTEX_REGION_CLAUDE_5_5_OPUS",
      "VERTEX_REGION_CLAUDE_5_6_OPUS",
      "VERTEX_REGION_CLAUDE_FABLE_5",
      "VERTEX_REGION_CLAUDE_FABLE_5_1",
      "VERTEX_REGION_CLAUDE_FABLE_5_2",
      "VERTEX_REGION_CLAUDE_4_5_SONNET",
      "VERTEX_REGION_CLAUDE_4_6_SONNET",
      "VERTEX_REGION_CLAUDE_5_SONNET",
      "VERTEX_REGION_CLAUDE_5_5_SONNET",
      "VERTEX_REGION_CLAUDE_5_6_SONNET",
      "VERTEX_REGION_CLAUDE_HAIKU_4_5",
      "VERTEX_REGION_CLAUDE_HAIKU_5_5",
      "CLAUDE_AUTOCOMPACT_PCT_OVERRIDE",
      "CLAUDE_CODE_AUTO_COMPACT_WINDOW",
      "CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT",
      "CLAUDE_CODE_IDLE_COMPACT_MIN_TOKENS",
      "CLAUDE_CODE_MAX_CONTEXT_TOKENS",
      "DISABLE_AUTO_COMPACT",
      "DISABLE_COMPACT",
      "CLAUDE_CODE_ALWAYS_ENABLE_EFFORT",
      "CLAUDE_CODE_DISABLE_ADAPTIVE_THINKING",
      "CLAUDE_CODE_DISABLE_FAST_MODE",
      "CLAUDE_CODE_DISABLE_LEGACY_MODEL_REMAP",
      "CLAUDE_CODE_DISABLE_NONSTREAMING_FALLBACK",
      "CLAUDE_CODE_DISABLE_THINKING",
      "CLAUDE_CODE_EFFORT_LEVEL",
      "CLAUDE_CODE_MAX_EFFORT_REMINDER",
      "CLAUDE_CODE_SUBAGENT_EFFORT",
      "CLAUDE_CODE_MESSAGES_PROMPT_CACHE_TTL",
      "CLAUDE_CODE_PROMPT_CACHE_TTL",
      "CLAUDE_CODE_SUBAGENT_PROMPT_CACHE_TTL",
      "DISABLE_INTERLEAVED_THINKING",
      "DISABLE_PROMPT_CACHING",
      "DISABLE_PROMPT_CACHING_FABLE",
      "DISABLE_PROMPT_CACHING_HAIKU",
      "DISABLE_PROMPT_CACHING_OPUS",
      "DISABLE_PROMPT_CACHING_SONNET",
      "ENABLE_PROMPT_CACHING_1H",
      "ENABLE_PROMPT_CACHING_1H_BEDROCK",
      "FALLBACK_FOR_ALL_PRIMARY_MODELS",
      "FORCE_PROMPT_CACHING_5M",
      "CLAUDE_AUTO_BACKGROUND_TASKS",
      "CLAUDE_CODE_DISABLE_ADVISOR_TOOL",
      "CLAUDE_CODE_DISABLE_AGENT_VIEW",
      "CLAUDE_CODE_DISABLE_ARTIFACT",
      "CLAUDE_CODE_DISABLE_BACKGROUND_TASKS",
      "CLAUDE_CODE_DISABLE_BUNDLED_SKILLS",
      "CLAUDE_CODE_DISABLE_EXPLORE_PLAN_AGENTS",
      "CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY",
      "CLAUDE_CODE_DISABLE_FILE_CHECKPOINTING",
      "CLAUDE_CODE_DISABLE_MCP_TASK_BACKGROUND",
      "CLAUDE_CODE_DISABLE_MEMORY_RO_UNSAVED_NOTICE",
      "CLAUDE_CODE_DISABLE_WORKFLOWS",
      "CLAUDE_CODE_ENABLE_AWAY_SUMMARY",
      "CLAUDE_CODE_ENABLE_FINE_GRAINED_TOOL_STREAMING",
      "CLAUDE_CODE_ENABLE_FUNCTION_HOOKS",
      "CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION",
      "CLAUDE_CODE_ENABLE_TASKS",
      "CLAUDE_CODE_FORK_SUBAGENT",
      "CLAUDE_CODE_PLAN_MODE_REQUIRED",
      "CLAUDE_CODE_WORKFLOW_RESEND_STALLED",
      "DISABLE_DOCTOR_COMMAND",
      "DISABLE_EXTRA_USAGE_COMMAND",
      "DISABLE_INSTALL_GITHUB_APP_COMMAND",
      "DISABLE_LOGIN_COMMAND",
      "DISABLE_LOGOUT_COMMAND",
      "DISABLE_UPGRADE_COMMAND",
      "CLAUDE_AX_SCREEN_READER",
      "CLAUDE_CODE_ACCESSIBILITY",
      "CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN",
      "CLAUDE_CODE_DISABLE_MOUSE",
      "CLAUDE_CODE_DISABLE_MOUSE_CLICKS",
      "CLAUDE_CODE_DISABLE_VIRTUAL_SCROLL",
      "CLAUDE_CODE_FORCE_STRIKETHROUGH",
      "CLAUDE_CODE_FORCE_TERMINAL_IMAGES",
      "CLAUDE_CODE_HIDE_CWD",
      "CLAUDE_CODE_NATIVE_CURSOR",
      "CLAUDE_CODE_NO_FLICKER",
      "CLAUDE_CODE_SCROLL_SPEED",
      "CLAUDE_CODE_SYNTAX_HIGHLIGHT",
      "API_TIMEOUT_MS",
      "CLAUDE_ASYNC_AGENT_STALL_TIMEOUT_MS",
      "CLAUDE_CODE_FILE_READ_MAX_OUTPUT_TOKENS",
      "CLAUDE_CODE_GLOB_TIMEOUT_SECONDS",
      "CLAUDE_CODE_MAX_RETRIES",
      "CLAUDE_CODE_MAX_SUBAGENTS_PER_SESSION",
      "CLAUDE_CODE_MAX_TOOL_USE_CONCURRENCY",
      "CLAUDE_CODE_MAX_WEB_SEARCHES_PER_SESSION",
      "CLAUDE_CODE_MCP_AUTO_BACKGROUND_MS",
      "CLAUDE_CODE_MCP_TOOL_IDLE_TIMEOUT",
      "CLAUDE_CODE_TEAM_TEARDOWN_PARK_TIMEOUT_MS",
      "CLAUDE_CODE_WEB_SEARCH_REFILLS_PER_HOUR",
      "CLAUDE_STREAM_FIRST_BYTE_TIMEOUT_MS",
      "CLAUDE_STREAM_IDLE_TIMEOUT_MS",
      "MAX_STRUCTURED_OUTPUT_RETRIES",
      "MCP_REMOTE_SERVER_CONNECTION_BATCH_SIZE",
      "MCP_SERVER_CONNECTION_BATCH_SIZE",
      "SLASH_COMMAND_TOOL_CHAR_BUDGET",
      "TASK_MAX_OUTPUT_LENGTH",
      "MCP_CONNECTION_NONBLOCKING",
      "CLAUDE_ENABLE_BYTE_WATCHDOG",
      "CLAUDE_ENABLE_BYTE_WATCHDOG_BEDROCK",
      "CLAUDE_ENABLE_STREAM_WATCHDOG",
    ])),
    (pT = new Set([
      "API_FORCE_IDLE_TIMEOUT",
      "CLAUDE_CODE_DISABLE_AGENT_PROGRESS_SUMMARIES",
      "CLAUDE_CODE_DISABLE_ALT_HOSTS",
      "CLAUDE_CODE_DISABLE_CRON",
      "CLAUDE_CODE_DISABLE_DESKTOP_SHIP",
      "CLAUDE_CODE_DISABLE_IN_PROCESS_SHELL_READS",
      "CLAUDE_CODE_DISABLE_MCP_TASKS",
      "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC",
      "CLAUDE_CODE_DISABLE_RESPONSE_COMPARISON",
      "CLAUDE_CODE_DISABLE_SHIP",
      "CLAUDE_CODE_DISABLE_ULTRATHINK",
      "CLAUDE_CODE_DISABLE_WEB_FETCH",
      "DISABLE_ERROR_REPORTING",
      "DISABLE_TELEMETRY",
      "DO_NOT_TRACK",
    ])),
    (fT = new Set([...[], ...[], "ENABLE_BETA_TRACING_DETAILED", "OTEL_LOG_RAW_API_BODIES"])),
    (gT =
      /auth|key|token|cookie|secret|credential|session|signature|passw|jwt|assertion|cert|oidc|org|tenant|account|project|workspace|user|email|identity|principal|consumer|client|host|url|base|target|upstream|endpoint|proxy|forward|route|fallback|override|apigw|x-goog-|l5d-|bypass|guardrail|amz|x-ms-|azureml|extra-parameters|envoy|helicone|litellm|cf-aig|cf-access|beta|version|^anthropic-routing-/));
  am = /^[!#$%&'*+.^_`|~0-9A-Za-z-]+$/;
});
function dm(f, M) {
  let F = u(f.CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST),
    W = f.CLAUDE_CODE_HOST_AUTH_ENV_VAR,
    K = om({ CLAUDE_CODE_HOST_AUTH_ENV_VAR: W && Ci(W) });
  return new Set(
    [
      ...(F ? em : []),
      ...(F && K !== void 0 ? [K] : []),
      ...(M ? ["CLAUDE_CODE_OAUTH_TOKEN"] : []),
      ...(F && M ? Zg.filter((V) => V.endsWith("_HEADERS")) : []),
    ].map(Ci),
  );
}
var cm = R(() => {
  cc();
  h();
  tr();
});
import { resolve as vM } from "path";
import { isDeepStrictEqual as Eh } from "util";
A();
A();
y();
var HM = o({ accepted: !1 }, (f) => {
  f.accepted = !1;
});
i();
var xd =
    /[\p{Pi}\p{Pf}\u201a\u201e\u201f\u2e32\u2e34\u2e41\u2e49\u2e42\u3003\u300c-\u300f\ufe41-\ufe44\u301d-\u301f\u275b-\u2760\u276e\u276f\u{1f676}-\u{1f678}\u2032-\u2037\u2057\u02b9\u02ba\u0374\u02bd-\u02bf\u02c8\u02d2\u02d3\u02ca\u02ce\u02cf\u02dd\u02f4-\u02f6\u02ee\u00b4\u0384\u0385\u1fbd\u1fbf\u1fcd-\u1fcf\u1fdd-\u1fdf\u1ffd\u1ffe\u05f3\u05f4\u0559-\u055b\u07f4\u07f5\ua67f\ua78b\ua78c\uff02\uff07\uff62\uff63]/gu,
  Md = /(?<![^\s\p{P}])\p{M}+/gu,
  VA =
    /[\p{Quotation_Mark}\u02BA\u02DD\u02EE\u02F5\u02F6\u05F2\u05F4\u1425\u1CD3\u2033\u2034\u2036\u2037\u2057\u275B-\u2760\u3003\u309B\uFF9E\u{1F676}-\u{1F678}]/gu,
  zM = new RegExp(`${xd.source}|${VA.source}`, "gu");
function YA(f) {
  return As(ZA(Tn(f)))
    .replace(/ {2,}/g, " ")
    .trim();
}
var JA = /\x1b\[[\x30-\x3f]*[\x20-\x2f]*[\x40-\x7e]|\x1b[\]PX^_][^\x1b\x07]*(?:\x07|\x1b\\)/g,
  XA = 4;
function ZA(f) {
  let M = f;
  for (let F = 0; F < XA; F++) {
    let W = M.replace(JA, "");
    if (W === M) break;
    M = W;
  }
  return M;
}
function Ud(f, M = 160) {
  return qA(
    YA(QA(f, M))
      .normalize("NFC")
      .replace(/[`\uff40\u02cb\u1fef\u2035]/g, "'")
      .replace(Md, ""),
    M,
  );
}
var XM = new RegExp(`[^\\S ]|[${ce}]`, "u");
function qA(f, M = 2000) {
  return f.length > M ? `${ve(f, M)}…` : f;
}
function mi(f, M = 300) {
  return Ud(f ?? "", M)
    .replace(xd, "")
    .replace(/[\u02bb\u02bc]/g, "’")
    .replace(/"/g, "”")
    .replace(/'/g, "’")
    .replace(Md, "");
}
function QA(f, M) {
  let F = ve(f, M * 8);
  if (F.length === f.length) return F;
  let W = /\x1b(?:[\]PX^_][^\x1b\x07]*\x1b?|\[[\x30-\x3f]*[\x20-\x2f]*)$/.exec(F);
  if (W === null) return F;
  let K = f.slice(W.index);
  return (
    K[1] === "["
      ? /^\x1b\[[\x30-\x3f]*[\x20-\x2f]*[\x40-\x7e]/.test(K)
      : /^\x1b[\]PX^_][^\x1b\x07]*(?:\x07|\x1b\\)/.test(K)
  )
    ? F.slice(0, W.index)
    : F;
}
function _i(f) {
  return f.includes("*");
}
function Ei(f) {
  let M = sC();
  return Object.hasOwn(M, f) ? M[f] : f;
}
var Lf = "workspace",
  aU = `mcp__${Lf}__bash`,
  lU = `mcp__${Lf}__web_fetch`;
function eC(f) {
  return f.replaceAll("\\", "\\\\").replaceAll("(", "\\(").replaceAll(")", "\\)");
}
function tC(f) {
  return nC(f).replaceAll("\\\\", "\\");
}
function nC(f) {
  return f.replaceAll("\\(", "(").replaceAll("\\)", ")");
}
function Si(f) {
  if (typeof f === "string" && !f.includes("(") && !f.includes(")")) return { kind: "bare" };
  let M = oC(f, "("),
    F = rC(f, ")");
  if (M === -1 && F === -1) return { kind: "bare" };
  let W = f.substring(0, M);
  if (M === -1 || F <= M || F !== f.length - 1 || /[()]/.test(W)) return { kind: "malformed" };
  return { kind: "call", toolName: W, rawContent: f.substring(M + 1, F) };
}
function Ta(f) {
  let M = Si(f);
  if (M.kind !== "call" || !M.toolName) return { toolName: Ei(f) };
  if (M.rawContent === "" || M.rawContent === "*") return { toolName: Ei(M.toolName) };
  let F = tC(M.rawContent);
  return { toolName: Ei(M.toolName), ruleContent: F };
}
function zn(f) {
  if (!f.ruleContent) return f.toolName;
  let M = eC(f.ruleContent);
  return `${f.toolName}(${M})`;
}
function oC(f, M) {
  for (let F = 0; F < f.length; F++)
    if (f[F] === M) {
      let W = 0,
        K = F - 1;
      while (K >= 0 && f[K] === "\\") (W++, K--);
      if (W % 2 === 0) return F;
    }
  return -1;
}
function rC(f, M) {
  for (let F = f.length - 1; F >= 0; F--)
    if (f[F] === M) {
      let W = 0,
        K = F - 1;
      while (K >= 0 && f[K] === "\\") (W++, K--);
      if (W % 2 === 0) return F;
    }
  return -1;
}
function sC() {
  return Cr;
}
var Xo = [
  { alias: "additionalMarketplaces", canonical: "extraKnownMarketplaces" },
  { alias: "allowedMarketplaces", canonical: "strictKnownMarketplaces" },
];
function vf(f, M, F) {
  if (!e(f)) return [];
  let W = [];
  for (let { alias: K, canonical: V } of Xo) {
    if (!(K in f)) continue;
    if (f[K] === null) {
      if (!(V in f) && F?.loneNullAlias === "rename") f[V] = null;
      delete f[K];
      continue;
    }
    if (V in f && f[V] !== null)
      W.push({
        file: M,
        path: K,
        message: `"${K}" is an alias for "${V}" and this file sets both; the "${K}" value was ignored. Use only "${V}".`,
        severity: "warning",
        alias: K,
        canonical: V,
      });
    else f[V] = f[K];
    delete f[K];
  }
  return W;
}
function Ia(f) {
  return typeof f === "object" && f !== null && !Array.isArray(f);
}
function Uf(f) {
  let M = [f].flat();
  return M.length > 0 && M.every((F) => typeof F === "string") ? M : void 0;
}
function Pa(f, M, F) {
  f[M] = [...new Set([f[M] ?? [], F].flat())];
}
var iC = /^(?:\*|(?:\*[.:])?[\w.:[\]-]*[\w.\]-])$/;
function xf(f) {
  let M =
    typeof f === "string" ? [f] : Ia(f) && Object.keys(f).join() === "domain" ? Uf(f.domain) : void 0;
  return M?.every((F) => iC.test(F)) ? M : void 0;
}
function Mf(f) {
  let { path: M, access: F, ...W } = Ia(f) ? f : { path: f },
    K = Uf(M);
  return K && { paths: K, access: F, isPlain: Object.keys(W).length === 0 };
}
function Hd(f, M, F) {
  if (F.length > 0) f[M] = F;
  else delete f[M];
}
function hi(f) {
  let M = { ...f };
  if (Ia(f.network)) {
    let F = (M.network = { ...f.network });
    if (Array.isArray(F.deny)) {
      let W = F.deny.flatMap((K) => xf(K) ?? []);
      if (W.length > 0 || F.deny.length === 0)
        (Pa(F, "deniedDomains", W),
          Hd(
            F,
            "deny",
            F.deny.filter((K) => !xf(K)),
          ));
    }
  }
  if (Ia(f.filesystem)) {
    let F = (M.filesystem = { ...f.filesystem });
    if (Array.isArray(F.allow)) {
      let W = F.allow.filter((K) => {
        let V = Mf(K);
        if (!V?.isPlain || V.access !== void 0) return !0;
        return (Pa(F, "allowWrite", V.paths), !1);
      });
      Hd(F, "allow", W);
    }
    if (Array.isArray(F.deny)) {
      let W = F.deny.filter((K) => {
        let V = Mf(K);
        if (!V) return !0;
        if (!V.isPlain || V.access !== "write") Pa(F, "denyRead", V.paths);
        return (Pa(F, "denyWrite", V.paths), !1);
      });
      Hd(F, "deny", W);
    }
  }
  return M;
}
var aC = { Cache: Map };
function lC(f) {
  return typeof f === "string" ? Object.keys({ [f]: 0 })[0] : f;
}
function Hf(f, M) {
  function F(...W) {
    let K = M ? M.apply(this, W) : W[0],
      { cache: V } = F,
      Y = V.has(K),
      q = Y ? V.get(K) : f.apply(this, W);
    if (!Y) F.cache = V.set(lC(K), q) ?? V;
    return q;
  }
  return ((F.cache = new aC.Cache()), F);
}
var Ff = /\[(-?\d+\.\d+)\]/y,
  dC = `
\r\u2028\u2029`;
function cC(f, M, F) {
  let W = Pt(f) ? wa(M, f) : [],
    K = Object(f);
  for (let V = 0; V < W.length && !fe(K); V++) {
    let Y = W[V];
    if (Pr(Y)) break;
    if (V + 1 === W.length) vr(K, Y, F);
    else (vr(K, Y, pC(K[Y], W[V + 1])), (K = Object(K)[Y]));
  }
  return f;
}
function Fd(f, M) {
  if (fe(f)) return !0;
  let F = [...wa(M, f)],
    W = F.pop();
  if (W === void 0) return !0;
  if (
    F.includes("constructor") ||
    F.includes("prototype") ||
    ((W === "__proto__" || F.includes("__proto__")) && !Object.hasOwn(f, "__proto__"))
  )
    return !1;
  let K = f;
  for (let V of F) {
    if (fe(K)) return !0;
    if (V === "__proto__" && !Object.hasOwn(K, V)) return !1;
    K = Object(K)[V];
  }
  return fe(K) || delete Object(K)[W];
}
function Pn(f, ...M) {
  let F = {};
  for (let W of fe(f) ? [] : M.flat()) fC(f, F, wa(W, f));
  return F;
}
function Zt(f, ...M) {
  if (fe(f)) return {};
  let F = M.flat().map((K) => wa(K, f)),
    W = Bf(Object(f));
  if (F.some((K) => K.length > 1)) W = jf(W, new Map());
  for (let K of F.reverse()) Fd(W, K);
  return W;
}
function uC(f) {
  if (f && !/[[\]]/.test(f)) return f.split(".");
  let M = f.startsWith(".") ? [""] : [],
    F = 0;
  while (F < f.length) {
    let W = F;
    while (W < f.length && !gC(f.charCodeAt(W))) W++;
    if (W > F) {
      (M.push(f.slice(F, W)), (F = W));
      continue;
    }
    Ff.lastIndex = F;
    let K = f[F] === "[" && Ff.exec(f),
      V = mC(f, F);
    if (K) (M.push(K[1]), (F += K[0].length));
    else if (V >= 0) (M.push(f.slice(F + 2, V).replace(/\\(.)/g, "$1")), (F = V + 2));
    else {
      let Y = F + zf(f, F);
      if (Y > F && (Y === f.length || zf(f, Y))) M.push("");
      F++;
    }
  }
  return M;
}
function pC(f, M) {
  let F = /^(?:0|[1-9]\d*)$/.test(String(M)) && Number(M) < Number.MAX_SAFE_INTEGER;
  return Pt(f) ? f : F ? [] : {};
}
function fC(f, M, F) {
  let W = _C(f, F);
  if (EC(f, F)) cC(M, F, W);
}
function gC(f) {
  return f === 46 || f === 91 || f === 93;
}
function zf(f, M) {
  return f[M] === "." ? 1 : f.startsWith("[]", M) ? 2 : 0;
}
function mC(f, M) {
  let F = f[M + 1];
  if (f[M] !== "[" || (F !== '"' && F !== "'")) return -1;
  let W = M + 2;
  while (W < f.length && f[W] !== F) {
    if (f[W] === "\\" && dC.includes(f[++W] ?? "")) return -1;
    W++;
  }
  return f[W + 1] === "]" ? W : -1;
}
function wa(f, M) {
  if (typeof f === "object" && f !== null) return f.map((F) => (typeof F === "object" ? String(F) : F));
  return typeof f !== "string" || !(f.includes(".") || /\[[^[\]]*\]/.test(f)) || f in Object(M)
    ? [f]
    : uC(f);
}
function _C(f, M) {
  let F = M.length > 0 ? f : void 0;
  for (let W of M) {
    if (fe(F)) return;
    F = Object(F)[W];
  }
  return F;
}
function EC(f, M) {
  let F = f;
  for (let W of M) {
    if (fe(F) || !(W in Object(F))) return !1;
    F = Object(F)[W];
  }
  return M.length > 0;
}
function Bf(f, M) {
  let F = {};
  M?.set(f, F);
  for (let W of Wn(f)) qe(F, W, M ? jf(f[W], M) : f[W]);
  return F;
}
function jf(f, M) {
  return Hn(f) ? (M.get(f) ?? Bf(Object(f), M)) : f;
}
i();
import { isAbsolute as Gf } from "path";
import * as Le from "zod/v4";
var Bd =
    "When managed settings or a --settings file set allowUnsandboxedCommands: false, or managed settings set network.allowManagedDomainsOnly: true",
  SC =
    "When managed settings or a --settings file set allowUnsandboxedCommands: false, network.deniedDomains, a network request rule " +
    "or a WebFetch(domain:…) deny rule, when managed settings set network.allowManagedDomainsOnly: true, " +
    "or when managed, --settings or user settings set network.strictAllowlist: true",
  hC =
    "When managed settings or a --settings file set allowUnsandboxedCommands: false, filesystem.denyRead, " +
    "a Read(…) deny rule or a credentials.files entry (deny or mask), or managed settings set network.allowManagedDomainsOnly: true",
  yC =
    "When managed settings or a --settings file set filesystem.denyRead, a Read(…) deny rule " +
    "or a credentials.files entry (deny or mask)",
  br = "project settings (.claude/settings.json and .claude/settings.local.json)",
  RU = `A value in ${br} counts only on macOS where those files set enabled to true and network.covers to everything, from the next start in a trusted folder whose hooks may run, and not where managed, --settings or user settings set up or lock the sandbox.`,
  OC = `${Bd}, values from ${br} are ignored.`,
  AU = `${Bd}, true from ${br} is ignored (false there still applies).`,
  CU = `${Bd}, and managed, --settings or user settings set true, false from ${br} is ignored (true there still applies).`,
  bU = `${SC}, values from ${br} are ignored. With network.allowManagedDomainsOnly, only managed settings may set it. With network.covers "everything" on macOS, a project value is ignored, and a value that would otherwise be used makes the sandbox deny every host instead.`,
  TU = `${hC}, a value from ${br} that would re-open a path managed, --settings or user settings deny reading is ignored, as is one spelled as a glob or a network path (UNC or automount); one carving out of the project's own denyRead still applies. A value inside a directory sandboxed commands can write is re-checked before every command and dropped once it has been re-pointed into a denied path.`,
  PU = `${OC} ${yC}, a value from ${br} under or equal to a denied path, or spelled as a glob or a network path (UNC or automount), is ignored. A value inside a directory sandboxed commands can already write is re-checked before every command and dropped once it has been re-pointed into a denied read path.`,
  Na = ["allow"],
  co = ["ask", "deny"];
function qo(f) {
  return Le.union([f, Le.array(f).min(1)]);
}
function yi() {
  return Le.string().regex(/^[\w.*:[\]-]*[\w.*\]-]$/);
}
function Kf() {
  return Le.string().regex(/^\/[^?#]*$/);
}
function zd() {
  return { path: qo(Kf()).optional(), when: Le.string().min(1).optional() };
}
var RC = "One domain or several, each written as in allowedDomains.",
  jd = r(() =>
    Le.union([
      yi(),
      Le.strictObject({
        domain: qo(yi()),
        access: Le.literal("write").optional(),
        ...zd(),
        unless: Le.array(
          Le.union([
            Kf(),
            Le.strictObject({
              domain: qo(yi()).optional(),
              ...zd(),
              mutations: Le.array(Le.string()).optional(),
            }),
          ]),
        ).optional(),
        reason: Le.string().optional(),
        yesLasts: Le.enum(["request", "session"]).optional(),
        yesCovers: qo(Le.string().regex(/^(\/(\*|[^/?#*[]*))+$/)).optional(),
      }).refine((f) => !f.yesCovers || f.access || f.path),
    ]),
  ),
  $f = r(() =>
    Le.union([
      yi(),
      Le.strictObject({ domain: qo(yi()).describe(RC), access: Le.literal("read").optional(), ...zd() }),
    ]),
  );
function Gd(f) {
  let M = [D(f) ? f.domain : f].flat();
  return (M.length > 0 ? M : ["*"]).map(
    (F) =>
      (typeof F === "string" && /^(?:[\w+]+:\/\/)?([\w.*:[\]-]*[\w.*\]-])(?:[/?#]|$)/.exec(F)?.[1]) ||
      "*",
  );
}
function $d(f) {
  if (jd().safeParse(f).success) return f;
  return {
    domain: Gd(f),
    reason: "A network rule in settings can't be read, so it holds the whole site",
    yesLasts: "request",
  };
}
var ka = r(() =>
  Le.union([
    Le.string(),
    Le.strictObject({
      path: qo(Le.string()),
      access: Le.literal("write").optional(),
      reason: Le.string().optional(),
      yesLasts: Le.literal("session").optional(),
    }),
  ]),
);
function Vf(f, M) {
  let F = Gd(f);
  if (F.includes("**"))
    return "A leading ** makes the sandbox apply this rule to every site. Write * if you mean that. File paths go under sandbox.filesystem.";
  if (jd().safeParse(f).success) return;
  return F.includes("*")
    ? "This rule can't be read, so the sandbox applies it to every site. File paths go under sandbox.filesystem."
    : `This rule can't be read, so the sandbox applies it to the whole site. ${M ? 'Write it like { "domain": "example.com", "path": "/api/**" }.' : 'To keep the site closed, write "example.com". A rule on part of a site works only on macOS.'}`;
}
function Wf(f) {
  return Le.array(Le.preprocess($d, jd())).optional();
}
var AC = r(() =>
    Le.object({
      covers: Le.enum(["commands", "everything"]).optional().catch("everything"),
      allowedDomains: Le.array(Le.string()).optional(),
      deniedDomains: Le.array(Le.string()).optional(),
      allow: Le.array(
        Le.preprocess((f) => ($f().safeParse(f).success ? f : { domain: Gd(f), when: "false" }), $f()),
      ).optional(),
      ask: Wf(
        'What is refused until you allow it on a prompt. With network.covers "everything", an app on the Agent SDK is asked through canUseTool about a domain that is listed here only as a whole. With strictAllowlist or allowManagedDomainsOnly, or where nobody can be asked, it stays refused. On macOS, the rules in a .claude/settings.json that sets network.covers to "everything" count only while it or another source with that value is in effect, and under another source they hold commands only if HTTPS inspection is set or the session started with it. One on a whole domain always counts.',
      ),
      deny: Wf("What is always refused. A domain alone is the same as one in deniedDomains."),
      trustGitOverSsh: Le.array(Le.string()).optional(),
      strictAllowlist: Le.boolean().optional(),
      allowManagedDomainsOnly: Le.boolean().optional(),
      allowUnixSockets: Le.array(Le.string()).optional(),
      allowAllUnixSockets: Le.boolean().optional(),
      allowLocalBinding: Le.boolean().optional(),
      allowLocalPorts: Le.array(Le.number().int().min(1).max(65535)).optional(),
      allowMachLookup: Le.array(
        Le.string().refine((f) => !(f.endsWith("*") ? f.slice(0, -1) : f).includes("*"), {
          message:
            'Wildcards are only allowed as a single trailing "*" (e.g., "com.example.*" or "*" for all services).',
        }),
      ).optional(),
      httpProxyPort: Le.number().optional(),
      socksProxyPort: Le.number().optional(),
      tlsTerminate: Le.object({
        caCertPath: Le.string().min(1).optional(),
        caKeyPath: Le.string().min(1).optional(),
        excludeDomains: Le.array(Le.string()).optional(),
        onlyWhereNeeded: Le.boolean().optional(),
        extraCaCertPaths: Le.array(Le.string().min(1)).optional(),
      }).optional(),
    }).optional(),
  ),
  CC = r(() =>
    Le.object({
      allowWrite: Le.array(Le.string()).optional(),
      denyWrite: Le.array(Le.string()).optional(),
      denyRead: Le.array(Le.string()).optional(),
      allowRead: Le.array(Le.string()).optional(),
      allowManagedReadPathsOnly: Le.boolean().optional(),
      allow: Le.array(Le.union([Le.string(), Le.strictObject({ path: qo(Le.string()) })])).optional(),
      deny: Le.array(
        Le.union([
          Le.string(),
          Le.strictObject({ path: qo(Le.string()), access: Le.literal("write").optional() }),
        ]),
      ).optional(),
      ask: Le.array(ka()).optional(),
      disabled: Le.boolean().optional(),
    }).optional(),
  );
function Yf(f, M, F) {
  if (f.length === 0 || f.some((W) => W.length === 0))
    F.addIssue({
      code: Le.ZodIssueCode.custom,
      path: ["maskClaims"],
      message:
        "maskClaims must name at least one non-empty claim — omit maskClaims for whole-token masking.",
    });
  if (M === void 0)
    F.addIssue({
      code: Le.ZodIssueCode.custom,
      path: ["maskClaims"],
      message:
        "maskClaims requires decode — without a decode format there is no token to read claims from. Set decode, or omit maskClaims.",
    });
}
function Jf(f, M) {
  let F;
  try {
    F = new RegExp(f);
  } catch (K) {
    M.addIssue({
      code: Le.ZodIssueCode.custom,
      path: ["extract"],
      message: `extract is not a valid regular expression: ${C(K)}`,
    });
    return;
  }
  if (new RegExp(F.source + "|").exec("").length - 1 < 1)
    M.addIssue({
      code: Le.ZodIssueCode.custom,
      path: ["extract"],
      message:
        "extract must contain at least one capturing group — " +
        'group 1 is the credential value to mask (e.g. "token:\\s*(\\S+)").',
    });
}
function Xf(f) {
  if (!D(f)) return f;
  if (f.mode !== "deny") return f;
  let M = { ...f };
  if ("extract" in M && typeof M.extract !== "string") delete M.extract;
  if (
    "onExtractNoMatch" in M &&
    M.onExtractNoMatch !== "warn" &&
    M.onExtractNoMatch !== "deny" &&
    M.onExtractNoMatch !== "error"
  )
    delete M.onExtractNoMatch;
  if ("decode" in M && M.decode !== "jwt") delete M.decode;
  if (
    "maskClaims" in M &&
    !(Array.isArray(M.maskClaims) && M.maskClaims.every((F) => typeof F === "string"))
  )
    delete M.maskClaims;
  if ("maskDuplicates" in M && typeof M.maskDuplicates !== "boolean") delete M.maskDuplicates;
  if (
    "injectHosts" in M &&
    !(Array.isArray(M.injectHosts) && M.injectHosts.every((F) => typeof F === "string"))
  )
    delete M.injectHosts;
  return M;
}
var Da = r(() =>
    Le.preprocess(
      Xf,
      Le.object({
        path: Le.string().min(1),
        mode: Le.enum(["deny", "mask"]),
        extract: Le.string().optional(),
        onExtractNoMatch: Le.enum(["warn", "deny", "error"]).optional(),
        decode: Le.enum(["jwt"]).optional(),
        maskClaims: Le.array(Le.string()).optional(),
        maskDuplicates: Le.boolean().optional(),
        injectHosts: Le.array(Le.string()).optional(),
      }).superRefine((f, M) => {
        if (f.mode === "mask" && f.path.endsWith("/"))
          M.addIssue({
            code: Le.ZodIssueCode.custom,
            path: ["path"],
            message:
              'Credential mode "mask" applies to a single file, not a directory. List the specific credential file(s), or use "deny" for the directory.',
          });
        if (f.mode === "mask" && f.extract !== void 0) Jf(f.extract, M);
        if (f.mode === "mask" && f.maskClaims !== void 0) Yf(f.maskClaims, f.decode, M);
      }),
    ),
  ),
  Is = () =>
    Le.string().regex(
      /^[A-Za-z_][A-Za-z0-9_]*$/,
      "Environment variable name must start with a letter or underscore and contain only letters, digits, and underscores",
    ),
  La = r(() =>
    Le.preprocess(
      Xf,
      Le.object({
        name: Is(),
        mode: Le.enum(["deny", "mask"]),
        extract: Le.string().optional(),
        onExtractNoMatch: Le.enum(["warn", "deny", "error"]).optional(),
        decode: Le.enum(["jwt"]).optional(),
        maskClaims: Le.array(Le.string()).optional(),
        injectHosts: Le.array(Le.string()).optional(),
      }).superRefine((f, M) => {
        if (f.mode === "mask" && f.extract !== void 0) Jf(f.extract, M);
        if (f.mode === "mask" && f.maskClaims !== void 0) Yf(f.maskClaims, f.decode, M);
        if (f.mode === "mask" && f.decode !== void 0 && f.extract !== void 0)
          M.addIssue({
            code: Le.ZodIssueCode.custom,
            path: ["extract"],
            message:
              "extract cannot be combined with decode on an env entry — the runtime takes the decode path (whole-value JWT verification) and never consults extract, silently disabling the structured masking. Remove one of the two.",
          });
        if (
          f.mode === "mask" &&
          f.decode !== void 0 &&
          (f.onExtractNoMatch === "deny" || f.onExtractNoMatch === "error")
        )
          M.addIssue({
            code: Le.ZodIssueCode.custom,
            path: ["onExtractNoMatch"],
            message:
              "onExtractNoMatch cannot be honored on an env entry with decode — the runtime takes the decode path (which is unconditionally fail-open on verify failure) and never consults extract or onExtractNoMatch. Remove onExtractNoMatch, or drop decode to use extract-based masking (whose no-match handling does honor it).",
          });
      }),
    ),
  ),
  Qo = ["AWS_ACCESS_KEY_ID", "AWS_SECRET_ACCESS_KEY", "AWS_SESSION_TOKEN"];
var Wd = "_INVALID_PAIR_",
  va = "_PARENT_PAIR_SUPPRESSOR_";
var xa = r(() =>
    Le.object({
      accessKeyIdVar: Is(),
      secretAccessKeyVar: Is(),
      sessionTokenVar: Is().optional(),
    }).superRefine((f, M) => {
      let F = new Map();
      for (let [W, K] of [
        ["accessKeyIdVar", f.accessKeyIdVar],
        ["secretAccessKeyVar", f.secretAccessKeyVar],
        ["sessionTokenVar", f.sessionTokenVar],
      ]) {
        if (K === void 0) continue;
        let V = F.get(K);
        if (V !== void 0)
          M.addIssue({
            code: Le.ZodIssueCode.custom,
            path: [W],
            message: `${W} names the same env var ('${K}') as ${V} — each pair member must be a distinct variable.`,
          });
        else F.set(K, W);
      }
    }),
  ),
  bC = r(() => {
    let f = Le.enum(["deny", "passthrough"]);
    return Le.object({ streaming: f.optional(), presigned: f.optional(), sigv4a: f.optional() });
  }),
  TC = r(() =>
    Le.object({
      preset: Le.enum(["standard", "none"]).optional(),
      files: Le.array(Da()).optional(),
      envVars: Le.array(La()).optional(),
      allowPlaintextInject: Le.boolean().optional(),
      awsPairs: Le.array(xa()).optional(),
      sigv4: bC().optional(),
    })
      .superRefine((f, M) => {
        let F = new Set();
        for (let [W, K] of (f?.awsPairs ?? []).entries()) {
          let V = [
              ["accessKeyIdVar", K.accessKeyIdVar],
              ["secretAccessKeyVar", K.secretAccessKeyVar],
              ["sessionTokenVar", K.sessionTokenVar],
            ],
            Y = new Set();
          for (let [q, ee] of V) {
            if (ee === void 0) continue;
            if (F.has(ee))
              M.addIssue({
                code: Le.ZodIssueCode.custom,
                path: ["awsPairs", W, q],
                message: `"${ee}" appears in more than one awsPairs slot (within or across pairs) — each variable can fill exactly one slot.`,
              });
            Y.add(ee);
          }
          for (let q of Y) F.add(q);
        }
      })
      .optional(),
  ),
  Ma = r(() =>
    Le.object({
      enabled: Le.boolean().optional(),
      failIfUnavailable: Le.boolean().optional(),
      autoAllowBashIfSandboxed: Le.boolean().optional(),
      allowUnsandboxedCommands: Le.boolean().optional(),
      network: AC(),
      filesystem: CC(),
      credentials: TC(),
      windows: Le.object({ backend: Le.enum(["sandboxuser", "mxc"]).optional() }).optional(),
      ignoreViolations: Le.record(Le.string(), Le.array(Le.string())).optional(),
      enableWeakerNestedSandbox: Le.boolean().optional(),
      allowNestedUserNamespaces: Le.boolean().optional(),
      allowNewRepositories: Le.boolean().optional(),
      enableWeakerNetworkIsolation: Le.boolean().optional(),
      allowAppleEvents: Le.boolean().optional(),
      limits: Le.enum(["all", "network"]).optional().catch("all"),
      excludedCommands: Le.array(Le.string()).optional(),
      allowManagedExcludedCommandsOnly: Le.boolean().optional(),
      ripgrep: Le.object({ command: Le.string(), args: Le.array(Le.string()).optional() }).optional(),
      bwrapPath: Le.preprocess((f) => (typeof f === "string" && Gf(f) ? f : void 0), Le.string())
        .optional()
        .catch(void 0),
      socatPath: Le.preprocess((f) => (typeof f === "string" && Gf(f) ? f : void 0), Le.string())
        .optional()
        .catch(void 0),
    }).passthrough(),
  ),
  IU = r(() => Ma().omit({ windows: !0 }));
function Qf(f) {
  let { network: M, filesystem: F } = hi(f);
  return [
    ...(e(F) && F.allow !== void 0 ? ["filesystem.allow"] : []),
    ...(e(M) && !Array.isArray(M.allow ?? []) ? ["network.allow"] : []),
  ];
}
function Kd(f) {
  let M = PC(f),
    F = hi(M);
  if (e(F.filesystem)) {
    let { deny: W } = Object(M.filesystem),
      K = Object(hi({ filesystem: { deny: W } }).filesystem).denyRead;
    F.filesystem = {
      ...Zt(F.filesystem, "allow"),
      ...(K && { deny: [...K, ...(Object(F.filesystem).deny ?? [])] }),
    };
  }
  if (e(F.network) && !Array.isArray(F.network.allow)) F.network = Zt(F.network, "allow");
  return F;
}
function Vd(f) {
  return [f].flat(1 / 0).filter((M) => typeof M === "string");
}
function Ua(f) {
  return [f ?? []].flat().filter((M) => !ka().safeParse(M).success);
}
function Zf(f) {
  let M = (F) =>
    e(F)
      ? Object.entries(Zt(F, ["access", "reason", "yesLasts"])).flatMap(([W, K]) => [
          ...(/[/~]/.test(W) ? [W] : []),
          ...M(K),
        ])
      : Array.isArray(F)
        ? F.flatMap(M)
        : Vd(F);
  return Ua(f).flatMap(M);
}
function PC(f) {
  let { filesystem: M } = f;
  if (!e(M) || M.ask === void 0) return f;
  let F = [M.ask].flat(),
    W = Zf(F),
    K = Object(hi({ filesystem: M }).filesystem),
    V = new Set([...W, ...Vd(K.denyRead), ...Vd(K.denyWrite)]),
    Y = Yd(F.flatMap((ee) => ka().safeParse(ee).data ?? [])),
    q = Ua(F).some((ee) => Zf([ee]).length === 0);
  return {
    ...f,
    filesystem: {
      ...Zt(M, q ? ["allow", "allowRead", "allowWrite"] : []),
      ask: Y.filter(({ path: ee }) => !V.has(ee)),
      deny: [
        M.deny ?? [],
        W,
        Y.map(({ path: ee, access: ae }) => (ae ? { path: ee, access: ae } : ee)),
      ].flat(),
    },
  };
}
function Yd(f) {
  return (f ?? []).flatMap((M) =>
    typeof M === "string" ? [{ path: M }] : [M.path].flat().map((F) => ({ ...M, path: F })),
  );
}
function IC(f) {
  let M = new Set(Yd(f?.ask).map((F) => F.path));
  return [...(f?.denyRead ?? []), ...(f?.denyWrite ?? [])].filter((F) => !M.has(F));
}
function Oi(f, M = f) {
  let F = new Set(f.flatMap(IC));
  return M.flatMap((W) => Yd(W?.ask)).filter(({ path: W }) => !F.has(W));
}
function eg(f) {
  return e(f) && e(f.sandbox) ? { ...f, sandbox: Kd(f.sandbox) } : f;
}
var qf = ["allow", "ask", "deny"],
  wC = Hf((f) =>
    t(
      `[sandbox] sandbox.network.allow, ask and deny work only on macOS, so on ${f} settings' rules there are ignored, except a deny of a whole domain. Use allowedDomains here.`,
      { level: "error" },
    ),
  );
function Jd(f) {
  let M = f.replace(/(?<=^[^:]*|\]):\*$/, "").replace(/[.:]+$/, "");
  if (/\*[^.]*:(?!\d+$)|:.*\*|\*[.\d]*\d(?::\d+)?$/.test(M)) return ["*"];
  let F = M.replace(/^.*\*[^.:]*/, "*") || "*",
    W = /^\.+(.+)/.exec(F)?.[1];
  return W ? [W, `*.${W}`] : [F];
}
function Xd(f) {
  let M = $d(f);
  if (!e(M)) return [String(M)];
  let { domain: F, path: W = "/", unless: K = [], access: V, when: Y } = M;
  return V === void 0 &&
    Y === void 0 &&
    Array.isArray(K) &&
    K.length === 0 &&
    [W].flat().some((q) => q === "/" || q === "/**")
    ? [F].flat().map(String)
    : [];
}
function Ha(f, M = l()) {
  if (!e(f) || !e(f.sandbox)) return;
  let { network: F } = f.sandbox;
  if (M === "macos" || !e(F) || !qf.some((V) => F[V] !== void 0)) {
    f.sandbox = Kd(f.sandbox);
    return;
  }
  let W = [F.deny ?? []].flat().flatMap(Xd).flatMap(Jd);
  if (F.covers !== "everything") wC(M);
  let K = Kd({ ...f.sandbox, network: { ...Zt(F, qf), ...(W.length > 0 && { deny: W }) } });
  f.sandbox = { ...K, network: Zt(Object(K.network), "deny") };
}
var tg = "anthropic-skills";
var oH = Object.freeze([]);
A();
var Ri = ["remote_cowork", "remote_cowork_trigger"];
var Tr = [],
  Zd = {
    cli: { stampedMemory: !0, ccrHostExempt: !1 },
    mcp: { stampedMemory: !0, ccrHostExempt: !1 },
    "sdk-cli": { stampedMemory: !0, ccrHostExempt: !1 },
    "sdk-ts": { stampedMemory: !0, ccrHostExempt: !1 },
    "sdk-py": { stampedMemory: !0, ccrHostExempt: !1 },
    bench: { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-vscode": { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-code-github-action": { stampedMemory: !0, ccrHostExempt: !1 },
    "local-agent": { stampedMemory: !0, ccrHostExempt: !1 },
    local_agent: { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-desktop": { stampedMemory: !0, ccrHostExempt: !1 },
    remote: { stampedMemory: !0, ccrHostExempt: !1 },
    remote_baku: { stampedMemory: !0, ccrHostExempt: !1 },
    remote_cowork: { stampedMemory: !0, ccrHostExempt: !0 },
    remote_trigger: { stampedMemory: !0, ccrHostExempt: !0 },
    remote_cowork_trigger: { stampedMemory: !0, ccrHostExempt: !0 },
    remote_aibo: { stampedMemory: !0, ccrHostExempt: !1 },
    remote_aibo_trigger: { stampedMemory: !0, ccrHostExempt: !0 },
    remote_desktop: { stampedMemory: !0, ccrHostExempt: !1 },
    remote_mobile: { stampedMemory: !0, ccrHostExempt: !1 },
    remote_projects: { stampedMemory: !0, ccrHostExempt: !1 },
    claude_in_slack: { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-in-slack": { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-in-teams": { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-desktop-3p": { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-security": { stampedMemory: !0, ccrHostExempt: !1 },
    "ssh-remote": { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-coworker": { stampedMemory: !0, ccrHostExempt: !1 },
    "claude-coworker-terminal": { stampedMemory: !0, ccrHostExempt: !1 },
    ...Object.fromEntries(Tr.map((f) => [f, { stampedMemory: !1, ccrHostExempt: !1 }])),
  },
  PH = new Map(Object.entries(Zd));
var LC = new Set([
    "remote",
    "remote_baku",
    "remote_cowork",
    "remote_trigger",
    "remote_cowork_trigger",
    "remote_aibo",
    "remote_aibo_trigger",
    ...Tr,
    "remote_desktop",
    "remote_mobile",
    "remote_projects",
    "claude_in_slack",
    "claude-in-slack",
    "claude-in-teams",
  ]),
  vC = new Set(["remote_trigger", "remote_cowork_trigger", "remote_aibo_trigger", ...Tr]);
var IH = new Map([
  ["remote_aibo", "remote"],
  ["remote_aibo_trigger", "remote_trigger"],
  ...Tr.map((f) => [f, "remote_trigger"]),
]);
h();
var pF = new Set(Object.keys(Zd));
var rg = [];
var fF = new Set(["claude-desktop", "claude-desktop-3p", "local-agent", ...rg]);
function MC() {
  let f = m.CLAUDE_CODE_ENTRYPOINT;
  return (
    m.CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST &&
    (f === "claude-desktop-3p" || (f === "local-agent" && m.CLAUDE_CODE_DESKTOP_APP_VERSION === ""))
  );
}
function sg() {
  return MC() && !m.CLAUDE_CODE_REMOTE && !Ho();
}
var UC = new Set(["claude-desktop-3p", "local-agent"]);
function Fa() {
  let f = m.CLAUDE_CODE_ENTRYPOINT;
  return f !== void 0 && UC.has(f);
}
var ig = new Set(["claude-desktop", "claude-desktop-3p", ...rg]);
function Ai() {
  return !1;
}
function ag() {
  return Ai() && HC();
}
function HC() {
  return m.CLAUDE_CODE_HOST_GATEWAY_LINEAGE && !!m.CLAUDE_CODE_HOST_CREDS_FILE;
}
var qd = new Set(Ri);
function lg() {
  let f = m.CLAUDE_CODE_ENTRYPOINT;
  return f !== void 0 && qd.has(f);
}
function dg() {
  let f = Qd();
  return f !== void 0 && qd.has(f);
}
function cg() {
  let f = lr() ? hs() : void 0;
  return f !== void 0 && qd.has(f);
}
function FC(f) {
  return f?.startsWith("remote") === !0;
}
var gF = new Set([
  "remote",
  "remote_aibo",
  "remote_desktop",
  "remote_mobile",
  "remote_projects",
  "remote_trigger",
  "remote_aibo_trigger",
  ...Tr,
]);
var mF = new Set([
  "claude_in_slack",
  "claude-in-slack",
  "claude-in-teams",
  "remote_trigger",
  "remote_cowork_trigger",
  "remote_aibo_trigger",
  ...Tr,
  "remote_cowork",
  "remote_baku",
]);
class ug {
  entrypoint = void 0;
  interactive = !1;
  spawnedByAttendedSession = void 0;
  childSession = !1;
  starterReadsFolderSettings = void 0;
  hasRemoteSessionOrContainerId = !1;
  claudecode = !1;
  launchListStartedWithComma = !1;
  hostManagedRunnerChild = !1;
  selfHostedRunnerChild = !1;
  permissionAsksReachPerson = !1;
  coworkFrameArtifacts = !1;
  hostScheduledRun = !1;
  desktopSkillSwitches = !1;
  hostAllowsCloudPlatformFlags = !1;
  desktopConnectorNames = !1;
  desktopWorkflowLimitWait = !1;
  desktopCloudRead = !1;
  desktopSwitchModels = void 0;
  desktopModeFromRecord = !1;
  desktopMessageCard = !1;
  desktopRequestCard = !1;
  hostStartedToSignIn = !1;
  hostGuardsSetupTerminal = !1;
  hostReadsNoBashEditDiff = !1;
  hostDrawsBashEditDiff = !1;
  desktopResultFirst = !1;
  desktopPluginInstallFrames = !1;
  hostUnattendedGrant = void 0;
  sdkMcpToolIdleTimeoutMs = void 0;
  desktopAppHostMark = !1;
  linkedMachineMark = !1;
  sendsViaSessionService = void 0;
  chromeTabGroupKey = void 0;
  hostAssignedGroup = void 0;
  hostGuest = void 0;
  hostTestVm = void 0;
  attendedHost = !1;
  drawnByRemoteCodeApp = !1;
  hostSkillCatalog = void 0;
  shownPluginsDir = void 0;
  areConnectorLimitsSent = !1;
  thirdPartyHostSendsConnectorLimits = !1;
  desktopSkillsPluginDir = void 0;
  remoteControlOwnerDeclared = !1;
  codeTabsOwnSession = !1;
  remoteRelayMark = void 0;
  offPersonsMachine = !1;
  setEntrypoint(f) {
    this.entrypoint = f;
  }
  setInteractive(f) {
    this.interactive = f;
  }
  setSpawnedByAttendedSession(f) {
    this.spawnedByAttendedSession = f;
  }
  setChildSession(f) {
    this.childSession = f;
  }
  setStarterReadsFolderSettings(f) {
    this.starterReadsFolderSettings = f;
  }
  setHasRemoteSessionOrContainerId(f) {
    this.hasRemoteSessionOrContainerId = f;
  }
  setClaudecode(f) {
    this.claudecode = f;
  }
  setHostManagedRunnerChild(f) {
    this.hostManagedRunnerChild = f;
  }
  setSelfHostedRunnerChild(f) {
    this.selfHostedRunnerChild = f;
  }
  setPermissionAsksReachPerson(f) {
    this.permissionAsksReachPerson = f;
  }
  setDesktopAppHostMark(f) {
    this.desktopAppHostMark = f;
  }
  setLinkedMachineMark(f) {
    this.linkedMachineMark = f;
  }
  setCoworkFrameArtifacts(f) {
    this.coworkFrameArtifacts = f;
  }
  setSendsViaSessionService(f) {
    this.sendsViaSessionService = f;
  }
  setHostScheduledRun(f) {
    this.hostScheduledRun = f;
  }
  setDesktopSkillSwitches(f) {
    this.desktopSkillSwitches = f;
  }
  setHostAllowsCloudPlatformFlags(f) {
    this.hostAllowsCloudPlatformFlags = f;
  }
  setDesktopConnectorNames(f) {
    this.desktopConnectorNames = f;
  }
  setDesktopWorkflowLimitWait(f) {
    this.desktopWorkflowLimitWait = f;
  }
  setDesktopSwitchModels(f) {
    this.desktopSwitchModels = f;
  }
  setDesktopCloudRead(f) {
    this.desktopCloudRead = f;
  }
  setHostStartedToSignIn(f) {
    this.hostStartedToSignIn = f;
  }
  setHostGuardsSetupTerminal(f) {
    this.hostGuardsSetupTerminal = f;
  }
  setHostReadsNoBashEditDiff(f) {
    this.hostReadsNoBashEditDiff = f;
  }
  setHostDrawsBashEditDiff(f) {
    this.hostDrawsBashEditDiff = f;
  }
  setDesktopModeFromRecord(f) {
    this.desktopModeFromRecord = f;
  }
  setDesktopMessageCard(f) {
    this.desktopMessageCard = f;
  }
  setDesktopRequestCard(f) {
    this.desktopRequestCard = f;
  }
  setDesktopResultFirst(f) {
    this.desktopResultFirst = f;
  }
  setDesktopPluginInstallFrames(f) {
    this.desktopPluginInstallFrames = f;
  }
  setHostUnattendedGrant(f) {
    this.hostUnattendedGrant = f;
  }
  setSdkMcpToolIdleTimeoutMs(f) {
    this.sdkMcpToolIdleTimeoutMs = f;
  }
  setLaunchListStartedWithComma(f) {
    this.launchListStartedWithComma = f;
  }
  setChromeTabGroupKey(f) {
    this.chromeTabGroupKey = f;
  }
  setHostSkillCatalog(f) {
    this.hostSkillCatalog = f;
  }
  setShownPluginsDir(f) {
    this.shownPluginsDir = f;
  }
  setConnectorLimitsSent(f) {
    this.areConnectorLimitsSent = f;
  }
  setThirdPartyHostSendsConnectorLimits(f) {
    this.thirdPartyHostSendsConnectorLimits = f;
  }
  setDesktopSkillsPluginDir(f) {
    this.desktopSkillsPluginDir = f;
  }
  setRemoteControlOwnerDeclared(f) {
    this.remoteControlOwnerDeclared = f;
  }
  setCodeTabsOwnSession(f) {
    this.codeTabsOwnSession = f;
  }
  setRemoteRelayMark(f) {
    this.remoteRelayMark = this.remoteRelayMark === !0 || f;
  }
  setOffPersonsMachine(f) {
    this.offPersonsMachine ||= f;
  }
  setHostGuest(f) {
    this.hostGuest = f;
  }
  setHostTestVm(f) {
    this.hostTestVm = f;
  }
  setDrawnByRemoteCodeApp(f) {
    this.drawnByRemoteCodeApp = f;
  }
  setAttendedHost(f) {
    this.attendedHost = f;
  }
  setHostAssignedGroup(f) {
    this.hostAssignedGroup = f;
  }
}
var zC = new d(() => new ug());
function BC() {
  return zC.of(B().host);
}
function Qd() {
  return BC().entrypoint;
}
var jC = new Set([
    "claude-vscode",
    "claude-desktop",
    "claude-desktop-3p",
    "local-agent",
    "local_agent",
    "remote",
    "remote_aibo",
    "remote_desktop",
    "remote_mobile",
    "remote_projects",
    "remote_cowork",
    "ssh-remote",
    "claude-in-slack",
    "claude_in_slack",
    "claude-in-teams",
    "claude-coworker",
    "claude-coworker-terminal",
  ]),
  GC = new Set([...jC].filter(FC)),
  _F = new Set([...GC].filter((f) => f !== "remote_cowork" && f !== "remote_mobile"));
var EF = new Set([
  ...Ri,
  "remote",
  "remote_aibo",
  "remote_desktop",
  "remote_mobile",
  "remote_projects",
  "remote_trigger",
  "remote_aibo_trigger",
]);
var $C =
    /[\u093b\u093e-\u0940\u0949-\u094c\u0982\u09be-\u09c0\u09c7\u09c8\u09cb\u09cc\u09d7\u0a3e-\u0a40\u0abe-\u0ac0\u0ac9\u0acb\u0acc\u0b02\u0b3e\u0b40\u0b47\u0b48\u0b4b\u0b4c\u0b57\u0bbe\u0bbf\u0bc1\u0bc2\u0bc6-\u0bc8\u0bca-\u0bcc\u0bd7\u0c01\u0c02\u0c41-\u0c44\u0c82\u0cbe\u0cc0-\u0cc4\u0cc7\u0cc8\u0cca\u0ccb\u0cd5\u0cd6\u0d02\u0d3e-\u0d40\u0d46-\u0d48\u0d4a-\u0d4c]/,
  WC =
    /[\u17a4\u17d8\u261d\u26f9\u270c\u270d\u2e3a\u2e3b\u3248-\u324f\u{1f1e6}-\u{1f1ff}\u{1f3cb}\u{1f3cc}\u{1f574}\u{1f575}\u{1f590}\u{1f93b}\u{1f946}]/u,
  IF = new RegExp($C.source.slice(0, -1) + WC.source.slice(1), "u");
import {
  closeSync as tP,
  lstatSync as e_,
  openSync as nP,
  readdirSync as oP,
  readSync as rP,
  realpath as sP,
  realpathSync as t_,
  statSync as iP,
} from "node:fs";
import {
  basename as aP,
  dirname as n_,
  isAbsolute as lP,
  join as Ya,
  parse as kc,
  posix as Pi,
  relative as Za,
  resolve as vc,
  sep as Ni,
} from "node:path";
import { promisify as dP } from "node:util";
import { posix as KC } from "path";
var pg = String.raw`(?![${Sr}])[\p{L}\p{M}\p{N}._-]`;
var { dirname: ws, isAbsolute: FF, join: Ns, normalize: zF, relative: BF, sep: jF } = KC,
  wr = "/mnt/user-data/uploads",
  VC = "/uploads",
  fg = "/uploads/cowork-folders/",
  GF = `${wr}${fg.slice(VC.length)}`;
var $F = new RegExp(`^(${fg}[a-z0-9-]+/)(?:CLAUDE\\.md|\\.cowork-folder)$`);
var WF = Ns(ws(wr), "outputs");
var KF = Ns(ws(wr), "attachments"),
  VF = Ns(ws(wr), "project-docs"),
  YC = "/connector-downloads",
  gg = String.raw`download-[0-9a-f]{8}\.[a-z0-9]{2,5}`,
  mg = String.raw`(?!(?:(?<![\p{L}\p{N}\p{M}])|(?<=\p{M}{8}))\p{M})${pg}`,
  JC = String.raw`[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}/(?:${gg}|(?![.-])(?:${mg}){1,80}\.[a-z0-9]{2,5})`,
  YF = new RegExp(`/${gg}$`),
  JF = new RegExp(`^${JC}$`, "u");
var XC = Ns(ws(wr), YC),
  _g = "/browser-downloads",
  ZC = /^download-\d{4}-\d{2}-\d{2}T\d{2}-\d{2}-\d{2}-\d{3}Z(?:\.[a-z0-9]{1,5})?$/,
  Eg = Ns(ws(wr), _g),
  Sg = "/desktop-browser-downloads",
  qC = "(web ",
  QC = new RegExp(
    String.raw`^(?![.\- ])(?:(?! -[^ ])(?:${mg}|[ (),])){1,160} ${_s(qC)}[0-9a-f]{8}\)\.[A-Za-z0-9]{1,8}$`,
    "u",
  ),
  eb = {
    test(f) {
      return Buffer.byteLength(f) <= 200 && QC.test(f);
    },
  },
  hg = Ns(ws(wr), Sg);
var yg = "[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}",
  XF = new RegExp(`^hearth/${yg}$`),
  ZF = new RegExp(`^hearth/(${yg})/\\1(?:\\.[0-9a-z]{1,16})?$`);
function Og() {
  return XC;
}
function tb() {
  return Eg;
}
function nb() {
  return hg;
}
var Rg = [
  { savedBy: "cloud_browser", prefix: _g, fixedRoot: Eg, root: tb, shape: ZC },
  { savedBy: "desktop_browser", prefix: Sg, fixedRoot: hg, root: nb, shape: eb },
];
var ob = "/mnt/project-files",
  qF = Object.freeze({ product: ob, attach: "/mnt/attach/project-files" });
y();
O();
import { readdirSync as YT, realpathSync as JT, statSync as Wa } from "node:fs";
import { basename as Hm, join as XT, win32 as ZT } from "node:path";
import bb from "child_process";
class Cg {
  count = 0;
  emitted = { afterExit: !1, exit: !1 };
  listeners = { afterExit: [], exit: [] };
  on(f, M) {
    this.listeners[f].push(M);
  }
  removeListener(f, M) {
    let F = this.listeners[f].indexOf(M);
    if (F >= 0) this.listeners[f].splice(F, 1);
  }
  emit(f, M, F) {
    let W = f === "exit" ? [f, "afterExit"] : [f],
      K = 0,
      V;
    for (let Y of this.emitted[f] ? [] : W) {
      let q = this.emitted[Y] ? [] : this.listeners[Y];
      this.emitted[Y] = !0;
      for (let ee = 0; ee < q.length; ee++)
        try {
          K += Number(q[ee](M, F) === !0);
        } catch (ae) {
          V ??= { error: ae };
        }
    }
    if (V !== void 0) throw V.error;
    return K > 0;
  }
}
var ec = Symbol.for("signal-exit emitter"),
  tc =
    Reflect.get(globalThis, ec) ??
    Reflect.get(Object.defineProperty(globalThis, ec, { value: new Cg() }), ec),
  Nr = process,
  nc = Object(Nr),
  { emit: rb, reallyExit: sb } = nc,
  { platform: oc } = Nr,
  ib = ["SIGHUP", "SIGINT", "SIGTERM"],
  ab = [
    "SIGALRM",
    "SIGABRT",
    "SIGVTALRM",
    "SIGXCPU",
    "SIGXFSZ",
    "SIGUSR2",
    "SIGSYS",
    "SIGQUIT",
    "SIGIOT",
  ],
  lb = ["SIGIO", "SIGPOLL", "SIGPWR", "SIGSTKFLT"],
  db = [...ib, ...(oc === "win32" ? [] : ab), ...(oc === "linux" ? lb : [])].map((f) => ({
    signal: f,
    listener: pb.bind(null, f),
  })),
  Ag = !1;
function cb() {
  if (Ag) ((Ag = !1), ub("removeListener"), (nc.emit = rb), (nc.reallyExit = sb), tc.count--);
}
function ub(f) {
  for (let { signal: M, listener: F } of db)
    try {
      Nr[f](M, F);
    } catch {}
}
function pb(f) {
  let M = Reflect.get(Nr, "__signal_exit_emitter__")?.count;
  if (Nr.listeners(f).length !== tc.count + (typeof M === "number" ? M : 0)) return;
  if ((cb(), !tc.emit("exit", null, f)))
    Nr.kill(Nr.pid, f === "SIGHUP" && oc === "win32" ? "SIGINT" : f);
}
var fb = {
  SIGABRT: "Aborted",
  SIGALRM: "Timer",
  SIGBREAK: "Ctrl+Break",
  SIGBUS: "Bad memory access",
  SIGEMT: "Emulator trap",
  SIGFPE: "Arithmetic error",
  SIGHUP: "Hangup",
  SIGILL: "Illegal instruction",
  SIGINT: "Ctrl+C",
  SIGIO: "I/O ready",
  SIGIOT: "Aborted",
  SIGKILL: "Killed",
  SIGPIPE: "Broken pipe",
  SIGPOLL: "I/O ready",
  SIGPROF: "Timer",
  SIGPWR: "Power failure",
  SIGQUIT: "Quit",
  SIGSEGV: "Segmentation fault",
  SIGSTKFLT: "Stack fault",
  SIGSYS: "Bad system call",
  SIGTERM: "Termination",
  SIGTRAP: "Breakpoint",
  SIGUSR1: "User-defined signal",
  SIGUSR2: "User-defined signal",
  SIGVTALRM: "Timer",
  SIGXCPU: "CPU time limit",
  SIGXFSZ: "File size limit",
};
function bg(f, M) {
  let F = [f, ...M];
  return {
    get command() {
      return F.join(" ");
    },
    get escapedCommand() {
      return F.map((W) =>
        typeof W !== "string" || /^[\w.-]+$/.test(W) ? W : `"${W.replaceAll('"', '\\"')}"`,
      ).join(" ");
    },
  };
}
function rc({ printed: f, options: { timeout: M, cwd: F = process.cwd() } }, W, K, V, Y, q) {
  let { error: ee, timedOut: ae } = W,
    ue = W.exitCode ?? void 0,
    me = W.signal ?? void 0,
    _e = me && fb[me],
    Ce = Object(ee).code,
    We = ae
      ? `timed out after ${M} milliseconds`
      : Y
        ? "was canceled"
        : Ce !== void 0
          ? `failed with ${Ce}`
          : me !== void 0
            ? `was killed with ${me} (${_e})`
            : ue !== void 0
              ? `failed with exit code ${ue}`
              : "failed",
    rt = Object.prototype.toString.call(ee) === "[object Error]" ? Object(ee) : void 0,
    Ge = `Command ${We}: ${f.command}`,
    ye = rt
      ? `${Ge}
${rt.message}`
      : Ge,
    Re = [ye, V, K].filter(Boolean).join(`
`);
  return Object.assign(rt ? gb(rt, Re) : Error(Re), {
    shortMessage: ye,
    ...f,
    exitCode: ue,
    signal: me,
    signalDescription: _e,
    stdout: K,
    stderr: V,
    cwd: F,
    failed: !0,
    timedOut: Boolean(ae),
    isCanceled: Y,
    killed: q && !ae,
  });
}
function gb(f, M) {
  let F = Object.defineProperties(
    Object.setPrototypeOf(Error(), Object.getPrototypeOf(f)),
    Object.getOwnPropertyDescriptors(f),
  );
  return (
    (F.stack = f.stack?.replace(f.message, () => M)),
    Object.assign(F, { message: M, originalMessage: f.message })
  );
}
import { closeSync as mb, openSync as _b, readSync as Eb, statSync as wg } from "fs";
import { basename as Sb, join as hb, resolve as sc, win32 as Tg } from "path";
var Pg = 150;
function Ng(f, M, F) {
  let W = F.shell ? { file: f, args: [...M] } : yb(f, M, F);
  if (Sb(W.file, ".exe") === "cmd") W.args.unshift("/q");
  return W;
}
function yb(f, M, F) {
  let W = Ig(f, F),
    K = W && Ab(W),
    V = K || f,
    Y = K ? [W, ...M] : [...M],
    q = (K ? Ig(K, F) : W) ?? "";
  if (/\.(?:com|exe)$/i.test(q)) return { file: V, args: Y };
  let ee = /node_modules[\\/].bin[\\/][^\\/]+\.cmd$/i.test(q),
    [, ae, ue] = /^"((?:[a-z]:|[\\/])[\\/][^"]*"?[^ \t]*)(.*)$/is.exec(V) ?? [],
    me = [
      ic(ae === void 0 ? Tg.normalize(V).replace(/^\.\\(?!$)/, "") : `"${Tg.normalize(ae)}${ue}`),
      ...Y.map((_e) => {
        let Ce = String(_e).replace(/(\\+)(?="|$)|\\+|"/g, (rt, Ge = "") =>
            rt === '"' ? '\\"' : rt + Ge,
          ),
          We = ic(`"${Ce}"`);
        return ee ? ic(We) : We;
      }),
    ].join(" ");
  return { file: process.env.comspec || "cmd.exe", args: ["/d", "/s", "/c", `"${me}"`], isVerbatim: !0 };
}
function ic(f) {
  return f.replace(/[ !"%&()*,;<>?[\]^`|]/g, "^$&").replace(/%(?=[^^\r\n\x1a])/g, "%^");
}
function Ig(f, M) {
  let F = process.env,
    { cwd: W, env: K = F } = M,
    V = process.cwd(),
    Y = W !== void 0 && Ob(W) ? sc(String(W)) : V,
    q = Object.keys(K).findLast((ae) => ae.toUpperCase() === "PATH"),
    ee = /[\\/]/.test(f) ? [""] : [Y, ...(K[q ?? "Path"] || F.PATH || "").split(";")];
  for (let ae of [F.PATHEXT || ".EXE;.CMD;.BAT;.COM", ""]) {
    let ue = ae.split(";"),
      me = f.includes(".") && ue[0] !== "" ? ["", ...ue] : ue;
    for (let _e of ee)
      for (let Ce of me) {
        let We = hb(_e.replace(/^"(.*)"$/, "$1"), f) + Ce;
        if (Rb(sc(Y, We)) && ue.some((rt) => We.toLowerCase().endsWith(rt.toLowerCase())))
          return sc(String(W ?? ""), We);
      }
  }
  return;
}
function Ob(f) {
  try {
    return typeof f === "string" && wg(f).isDirectory();
  } catch {
    return !1;
  }
}
function Rb(f) {
  try {
    return wg(f).isFile();
  } catch {
    return !1;
  }
}
function Ab(f) {
  let M = Buffer.alloc(Pg);
  try {
    let Y = _b(f, "r");
    (Eb(Y, M, 0, Pg, 0), mb(Y));
  } catch {}
  let F = /^#! ?(.*)/.exec(M.toString())?.[1];
  if (F === void 0) return;
  let [W = "", K] = F.split(" "),
    V = W.slice(W.lastIndexOf("/") + 1);
  return V === "env" ? K : K ? `${V} ${K}` : V;
}
var Tb = -4071;
function ac(f, M, F) {
  let W = Pb(f, M, F),
    { options: K } = W,
    V;
  try {
    let ue = Ib(W);
    V = ue ? Object({ error: ue, status: null, signal: null }) : bb.spawnSync(W.file, W.args, K);
  } catch (ue) {
    throw wb(ue, W);
  }
  let { error: Y, status: q, signal: ee } = V,
    ae = Y === void 0 ? void 0 : "";
  return Nb(
    W,
    { error: Y, exitCode: q, signal: ee, timedOut: Object(Y).code === "ETIMEDOUT" },
    V.stdout ?? ae,
    V.stderr ?? ae,
    !1,
    ee !== null,
  );
}
function Pb(f, M, F) {
  let W = kg(M) ? M : [],
    K = (kg(M) ? F : (M ?? F)) ?? {},
    V = process.platform === "win32" ? Ng(f, W, K) : { file: f, args: [...W] };
  if (!K.cwd) process.cwd();
  let { stdio: Y = [K.stdin, K.stdout, K.stderr] } = K;
  if (K.stdio !== void 0 && [K.stdin, K.stdout, K.stderr].some((ee) => ee !== void 0))
    throw Error(
      "It's not possible to provide `stdio` in combination with one of `stdin`, `stdout`, `stderr`",
    );
  let q = {
    buffer: !0,
    cleanup: !0,
    encoding: "utf8",
    extendEnv: !0,
    maxBuffer: 1e8,
    reject: !0,
    stripFinalNewline: !0,
    windowsHide: !0,
    ...K,
    ...(V.isVerbatim && { windowsVerbatimArguments: !0 }),
  };
  return {
    ...V,
    printed: bg(f, W),
    options: {
      ...q,
      env: q.extendEnv ? { ...process.env, ...K.env } : K.env,
      stdio:
        typeof Y === "string" ? Y : Array.from({ length: Math.max(Y.length, 3) }, (ee, ae) => Y[ae]),
    },
  };
}
function kg(f) {
  return Array.isArray(f);
}
function Ib({ file: f, args: M, isVerbatim: F }) {
  return F && M.some((W) => /[\r\n\x1a]/.test(W))
    ? Object.assign(Error("a line end or Ctrl-Z cannot go through cmd.exe"), {
        code: "EINVAL",
        errno: Tb,
        syscall: `spawn ${f}`,
      })
    : void 0;
}
function wb(f, M) {
  return rc(M, { error: f }, "", "", !1, !1);
}
function Nb(f, M, F, W, K, V) {
  let { reject: Y, stripFinalNewline: q } = f.options,
    ee = q ? Dg(F) : F,
    ae = q ? Dg(W) : W;
  if (!M.error && M.exitCode === 0 && M.signal === null)
    return Object.assign(f.printed, {
      exitCode: 0,
      stdout: ee,
      stderr: ae,
      failed: !1,
      timedOut: !1,
      isCanceled: !1,
      killed: !1,
    });
  let ue = rc(f, M, ee, ae, K, V);
  if (Y) throw ue;
  return ue;
}
function Dg(f) {
  if (f === void 0) return f;
  let M = (W) => (typeof f === "string" ? f.charCodeAt(W) : f[W]),
    F = f.length;
  if (M(F - 1) === 10) F--;
  if (M(F - 1) === 13) F--;
  return typeof f === "string" ? f.slice(0, F) : f.subarray(0, F);
}
y();
O();
i();
i();
var kb = "Programs are unavailable in this session; the command was not run.";
function Db() {
  return S();
}
function lc() {
  if (Db()) throw new g(kb, "a program start was refused in a diskless session");
}
y();
var Lb = o({ outcome: void 0 }, (f) => {
  f.outcome = void 0;
});
function Lg() {
  return Lb.outcome;
}
cc();
cm();
function um(f, M = !1) {
  let F = ET(),
    W = { extendEnv: !0, ...f }.extendEnv || f.env === void 0,
    K = dm(F, Lg() !== void 0);
  if (!W || K.size === 0) return f;
  let V = (M && f.env) || { ...F, ...f.env };
  for (let Y of Object.keys(V)) if (K.has(Ci(Y)) && V[Y] === F[Y]) delete V[Y];
  return { ...f, env: V, extendEnv: !1 };
}
function ET() {
  return process.env;
}
import {
  mkdirSync as mm,
  readFileSync as _m,
  rmdirSync as Em,
  statSync as ST,
  writeFileSync as Sm,
} from "fs";
import { totalmem as hT } from "os";
import { posix as Ti } from "path";
Me();
h();
i();
gn();
function pm(f) {
  let M;
  for (let F of f.split(`
`)) {
    let [W, K, ...V] = F.split(":");
    if (K === void 0 || V.length === 0) continue;
    let Y = V.join(":");
    if (K.split(",").includes("memory")) return { mountRoot: "/sys/fs/cgroup/memory", path: Y, v2: !1 };
    if (W === "0" && K === "") M = Y;
  }
  return M === void 0 ? void 0 : { mountRoot: "/sys/fs/cgroup", path: M, v2: !0 };
}
var fm = "claude-code-bash";
var hm = 1073741824,
  yT = hm,
  Rc = ["mcp", "lsp", "hooks", "plugin", "tmux", "helper", "agent"];
class ym {
  subscribe = null;
}
var F0 = new ym();
class Om {
  dir = void 0;
  layout = void 0;
  limit = 0;
  activatedClasses = new Set();
  pendingPids = new Map();
  pendingUnsubscribe = void 0;
  oomKillsSeen = void 0;
}
var Ac = new d(() => new Om());
function OT() {
  let f = ne(Ac);
  if (f.dir !== void 0) return f.dir ?? void 0;
  if (On()) {
    f.dir = null;
    return;
  }
  let M = l();
  if (M !== "linux" && M !== "wsl") {
    f.dir = null;
    return;
  }
  let F = m.CLAUDE_CODE_TOOL_MEMORY_LIMIT?.trim().toLowerCase();
  if (F && (ie(F) || F === "none")) {
    f.dir = null;
    return;
  }
  let W = MT(F);
  if (W === void 0 && Fe()?.cached("tengu_tool_memory_cgroup", !1) !== !0) return;
  try {
    let K = DT(_m("/proc/self/cgroup", "utf8"));
    if (!K) throw Error("no memory cgroup hierarchy");
    let V = xT(W, hT());
    if (V === void 0) {
      ((f.dir = null),
        t("tool cgroup: disabled (host too small for the default cap)"),
        X("tengu_tool_cgroup", { status: P("host_too_small") }));
      return;
    }
    (Cm(K, V),
      (f.dir = K.dir),
      (f.layout = K),
      (f.limit = V),
      t(`tool cgroup: ${K.dir} ${K.reuse ? "(nested: already capped, reusing our own)" : `limit=${V}`}`),
      kt("shell_memory_cgroup"),
      X(
        "tengu_tool_cgroup",
        K.reuse ? { status: P("nested") } : { status: P("enabled"), limit_bytes: V },
      ));
  } catch (K) {
    ((f.dir = null),
      t(`tool cgroup: disabled (${n(K) ?? K})`),
      ao("shell_memory_cgroup", Ue(K) ?? "no_hierarchy"),
      X("tengu_tool_cgroup", { status: P("disabled") }));
  }
  return f.dir ?? void 0;
}
function RT(f) {
  if (OT() === void 0) return;
  if (f !== "shell" && bT().has(f)) return;
  let M = ne(Ac),
    F = AT(M);
  if (F === void 0) return;
  if ((kT(M), !M.activatedClasses.has(f)))
    (M.activatedClasses.add(f), X("tengu_tool_cgroup", { status: P("class_enabled"), class: Ae(f) }));
  return F;
}
function AT(f, M = { exists: CT, mkdirSync: mm, writeFileSync: Sm, rmdirSync: Em }) {
  if (f.dir === void 0 || f.dir === null) return;
  try {
    if (M.exists(f.dir)) return f.dir;
    if (f.layout === void 0 || f.layout.reuse) throw Error("enclosing tool cgroup is gone");
    return (
      Cm(f.layout, f.limit, M),
      t(`tool cgroup: ${f.dir} vanished; re-created`),
      X("tengu_tool_cgroup", { status: P("recreated") }),
      f.dir
    );
  } catch (F) {
    ((f.dir = null),
      t(`tool cgroup: disabled (dir vanished: ${n(F) ?? F})`),
      X("tengu_tool_cgroup", { status: P("vanished") }));
    return;
  }
}
function CT(f) {
  return ST(f, { throwIfNoEntry: !1 }) !== void 0;
}
function bT() {
  let f = m.CLAUDE_CODE_TOOL_MEMORY_CGROUP_EXCLUDE?.trim(),
    M = TT(f);
  if (M.has("mcp") || !PT(!f)) return M;
  return new Set([...M, "mcp"]);
}
function TT(f) {
  if (f) return gm(f.split(","));
  let M = Fe()?.cached("tengu_tool_cgroup_exclude_classes", null);
  if (Array.isArray(M)) return gm(M);
  return new Set(Rc);
}
function PT(f) {
  let M = m.CLAUDE_CODE_MCP_MEMORY_CGROUP?.trim().toLowerCase();
  if (M && (ie(M) || M === "none")) return !0;
  return f && Fe()?.cached("tengu_mcp_memory_cgroup", null) === !1;
}
function gm(f) {
  let M = new Set();
  for (let F of f) {
    let W = typeof F === "string" ? F.trim().toLowerCase() : "";
    if (W === "all-new") {
      Rc.forEach((V) => M.add(V));
      continue;
    }
    let K = Rc.find((V) => V === W);
    if (K !== void 0) M.add(K);
  }
  return M;
}
function Rm(f) {
  let M = RT(typeof f === "string" ? f : f.toolCgroupClass);
  return M === void 0 || ne(Ac).layout?.reuse ? {} : { cgroup: M };
}
function IT(f) {
  let M = /^oom_kill (\d+)$/m.exec(f);
  return M?.[1] !== void 0 ? Number.parseInt(M[1], 10) : void 0;
}
function wT(f) {
  return Ti.join(f.dir, f.v2 ? "memory.events" : "memory.oom_control");
}
function Am(f) {
  return _m(f, "utf8");
}
function NT(f, M = Am) {
  try {
    return IT(M(f));
  } catch {
    return;
  }
}
function kT(f, M = Am, F) {
  try {
    let W = f.layout;
    if (!f.dir || W === void 0 || W.reuse) return;
    let K = F ?? NT(wT(W), M);
    if (K === void 0) return;
    let V = f.oomKillsSeen;
    if (((f.oomKillsSeen = K), V === void 0 || K <= V)) return;
    (t(`tool cgroup: OOM killer fired ${K - V} time(s) in ${W.dir} since last check`),
      X("tengu_tool_cgroup", { status: P("oom_kill"), oom_kills: K - V, cgroup_v2: W.v2 }));
  } catch (W) {
    t(`tool cgroup: oom_kill check skipped (${W})`);
  }
}
function Cm(f, M, F = { mkdirSync: mm, writeFileSync: Sm, rmdirSync: Em }) {
  if (f.reuse) return;
  let W = !0;
  try {
    F.mkdirSync(f.dir);
  } catch (K) {
    if (n(K) !== "EEXIST") throw K;
    W = !1;
  }
  try {
    F.writeFileSync(Ti.join(f.dir, f.v2 ? "memory.max" : "memory.limit_in_bytes"), String(M));
  } catch (K) {
    if (W)
      try {
        F.rmdirSync?.(f.dir);
      } catch {}
    throw K;
  }
}
function DT(f) {
  let M = pm(f);
  if (!M) return;
  return LT(M.mountRoot, M.path, M.v2 ? Ti.dirname(M.path) : M.path, M.v2);
}
function LT(f, M, F, W) {
  let K = M.split("/").includes(fm),
    V = Ti.join(f, M, ".");
  return K
    ? { dir: V, v2: W, reuse: !0, selfDir: V }
    : { dir: Ti.join(f, F, fm), v2: W, reuse: !1, selfDir: V };
}
function vT(f) {
  return Math.floor(f - Math.max(2 * hm, f * 0.15));
}
function xT(f, M) {
  if (f !== void 0) return f;
  let F = vT(M);
  return F >= yT ? F : void 0;
}
function MT(f) {
  let M = /^(\d+(?:\.\d+)?)\s*([kmgt]?)(?:i?b)?$/i.exec(f?.trim() ?? "");
  if (!M) return;
  let F = Math.floor(Number(M[1]) * 1024 ** " kmgt".indexOf((M[2] || " ").toLowerCase()));
  return F >= 1 ? F : void 0;
}
import { win32 as Cc } from "path";
var UT = "C:\\Windows";
function bc(f) {
  if (f === void 0) return !1;
  if (/^[A-Za-z]:[\\/](?![\\/])/.test(f)) return !0;
  return process.platform !== "win32" && f.startsWith("/") && !f.startsWith("//");
}
function Dr(f) {
  return bc(f) ? f : UT;
}
var bm = Cc.join("WindowsPowerShell", "v1.0", "powershell.exe");
function Tm(f, M) {
  let F = Dr(M),
    W = Cc.join(F, "System32");
  return {
    file: Cc.join(W, f),
    options: {
      cwd: F,
      env: { PATH: W, SystemRoot: F, USER_TYPE: "external", NODE_ENV: "production" },
      extendEnv: !1,
      stdin: "ignore",
      timeout: 5000,
    },
  };
}
var HT =
  "trap{exit 1};$env:PSModulePath=$PSHOME+'/Modules';$env:PATH=$PSHOME;$ErrorActionPreference='SilentlyContinue';";
function Pm(f) {
  return [
    "-NoProfile",
    "-NonInteractive",
    "-Command",
    `${HT}try{${f}}catch{if($_.FullyQualifiedErrorId -like 'PathNotFound,*'){'absent';exit 0};exit 1};if($null -eq $found){'absent'}else{'found';foreach($text in $found){'='+(([int[]][char[]][string]$text) -join ',')}}`,
  ];
}
function Im(f, M) {
  let [F, ...W] = f === 0 ? M.trimEnd().split(/\r?\n/) : [];
  if (F === "absent" && W.length === 0) return { status: "absent" };
  if (F === "found" && W.every((K) => /^=[\d,]*$/.test(K)))
    return {
      status: "found",
      value: W.map((K) => (K.match(/\d+/g) ?? []).map((V) => String.fromCharCode(Number(V))).join("")),
    };
  return { status: "unreadable" };
}
function FT({ useToolMemoryCgroup: f = !0, toolCgroupClass: M = "helper", program: F }) {
  return f ? Rm(F ?? M) : {};
}
function zT() {
  return process.platform === "win32";
}
function Tc(f, M = [], F = {}) {
  lc();
  let { useToolMemoryCgroup: W, toolCgroupClass: K, ...V } = F,
    Y = { ...FT({ useToolMemoryCgroup: W, toolCgroupClass: K }), ...um(V) };
  if (zT()) {
    let q = cn(f);
    if (q === null)
      throw Error(`Command '${f}' not found or is in an unsafe location (current directory)`);
    return ac(q, M, Y);
  }
  return ac(at(f), M, Y);
}
var wm = "HKCU\\Software\\Microsoft\\Windows\\CurrentVersion",
  BT = 60000,
  Ds = o({ names: void 0, queriedAt: -1 / 0 }, (f) => {
    ((f.names = void 0), (f.queriedAt = 1 / 0));
  });
function Nm(...f) {
  let { exitCode: M, stdout: F } = km("reg.exe", ["query", ...f]);
  return M === 0 && /\\CurrentVersion\\/i.test(F) ? F : void 0;
}
function km(f, M) {
  let { file: F, options: W } = Tm(f, m.SYSTEMROOT || m.SystemRoot);
  try {
    return Tc(F, M, { ...W, reject: !1 });
  } catch {
    return { stdout: "" };
  }
}
function jT(f) {
  if (Date.now() - Ds.queriedAt >= BT) {
    Ds.queriedAt = Date.now();
    let M = Nm(`${wm}\\Lxss`, "/s");
    if (M === void 0) {
      let F = Nm(wm);
      if (F !== void 0 && !/\\Lxss\s*$/im.test(F)) M = "";
    }
    if (M !== void 0)
      Ds.names = new Set(
        Array.from(M.matchAll(/^\s+DistributionName\s+REG_SZ\s+(.*\S)/gm), ([, F = ""]) => st(F)),
      );
    else {
      let { exitCode: F, stdout: W } = km(
          bm,
          Pm(
            "$entries=@(Microsoft.PowerShell.Management\\Get-ChildItem -LiteralPath 'Registry::HKEY_CURRENT_USER\\Software\\Microsoft\\Windows\\CurrentVersion\\Lxss' -ErrorAction Stop);try{$found=@(($entries|Microsoft.PowerShell.Management\\Get-ItemProperty -ErrorAction Stop).DistributionName)}catch{exit 1}",
          ),
        ),
        K = Im(F, W);
      switch (K.status) {
        case "found":
          Ds.names = new Set(K.value.filter(Boolean).map(st));
          break;
        case "absent":
          Ds.names = new Set();
          break;
        case "unreadable":
          break;
      }
    }
  }
  return Ds.names?.has(f) === !1;
}
zr.isMissing = jT;
h();
import { join as $T, resolve as WT, sep as KT } from "node:path";
var Dm = /[\u200c-\u200f\u202a-\u202e\u206a-\u206f\ufeff]/,
  Pc = new RegExp(Dm, "g");
function Lm(f) {
  return f.toLowerCase().toUpperCase().toLowerCase();
}
function nr(f) {
  return Lm(xm(f, !0));
}
function vm(f) {
  return Lm(xm(f, !1));
}
function xm(f, M) {
  let F = f.replace(Pc, ""),
    W = M ? Ss(F) : F;
  return fr(W, ". ") || f;
}
N();
var GT = "bot_protected_tengu_elegant_truffle";
function Lr() {
  return w(GT, !0);
}
var Ic = /\.[0-9a-f]{16}$/;
function Mm(f) {
  let M = vs();
  if (M === null) return !1;
  let F = VT(M),
    W = Um(f).map((K) => K.slice(0, 255));
  return W.length === F.length + 2 && F.every((K, V) => K === nr(W[V])) && Ic.test(nr(W.at(-2)));
}
function vs() {
  let f = de();
  return f === null ? null : WT($T(f, "projects"));
}
function VT(f) {
  return Um(f).map(nr);
}
function Um(f) {
  return f.split(KT === "/" && Lr() ? "/" : /[\\/]/);
}
var $a = o(new Map(), (f) => f.clear());
function wc() {
  let f = vs();
  if (f === null) return !1;
  try {
    if (!$a.has(f)) {
      let M = Ie(JT.native(f));
      $a.set(f, j(M) ? void 0 : M);
    }
    return $a.get(f) !== void 0 && YT(f).some((M) => Ic.test(M));
  } catch {
    return !1;
  }
}
function zm(f) {
  let M = $a.get(vs() ?? "");
  if (M === void 0) return;
  try {
    let F = Wa(f, { bigint: !0 }),
      W = Wa(M, { bigint: !0 });
    if (BigInt.asUintN(32, F.dev) !== BigInt.asUintN(32, W.dev)) return f;
    let K = Fm(M, W.ino),
      V = K.lastIndexOf(Hm(M)) + Hm(M).length,
      Y = Fm(M, F.ino);
    return Y.endsWith(K.slice(V))
      ? Bm(Y.slice(0, Y.length - (K.length - V)), K.slice(0, V), F.ino)
      : void 0;
  } catch {
    return;
  }
}
function Bm(f, M, F) {
  if (f.toLowerCase().startsWith(M.toLowerCase() + "\\")) return XT(vs() ?? M, f.slice(M.length));
  return Wa(f, { bigint: !0 }).ino === F ? f : void 0;
}
function Fm(f, M) {
  let F = Gm("fsutil.exe", ["file", "queryFileNameById", f, `0x${BigInt.asUintN(64, M).toString(16)}`]);
  return F.slice(F.indexOf("\\\\?\\") + 4);
}
function jm(f) {
  try {
    let M = Gm("subst.exe", [])
      .split(/\r?\n/)
      .find((F) => F.toLowerCase().startsWith(f.toLowerCase() + ": => "));
    return M === void 0 ? void 0 : Bm(M.slice(f.length + 5), vs() ?? M, Wa(f, { bigint: !0 }).ino);
  } catch {
    return;
  }
}
function Gm(f, M) {
  let F = Dr(m.SYSTEMROOT || m.SystemRoot),
    { stdout: W } = Tc(ZT.join(F, "System32", f), M, {
      cwd: F,
      encoding: "latin1",
      stdin: "ignore",
      timeout: 5000,
    });
  return W.replace(/[\\/]\.\.(?=[\\/\s]|$)/g, "\\__");
}
A();
y();
i();
L();
import { constants as Nc } from "fs";
function $m() {
  return Nc.O_RDONLY | QT();
}
function QT() {
  if (l() === "windows") return 0;
  return Nc.O_NOFOLLOW | Nc.O_NONBLOCK;
}
N();
var eP = "tengu_zazzy_music";
function Wm() {
  return w(eP, !0);
}
class Km {
  read = null;
}
var Vm = new Km();
function Ym() {
  return Vm.read !== null;
}
function Jm(f) {
  return Vm.read?.(f) ?? null;
}
O();
ot();
var rj = dP(sP.native),
  qa = "connector-downloads";
function cP(f) {
  if (typeof f !== "string") return !1;
  return f.split(/[\\/]/).slice(0, -1).some(xc);
}
function o_(f) {
  return uP(f) !== void 0;
}
function uP(f) {
  if (typeof f !== "string") return;
  let M = Pi.normalize(f.split("/").slice(0, -1).join("/"));
  return Rg.find(({ fixedRoot: F }) => M === F || M.startsWith(`${F}/`))?.savedBy;
}
var r_ = ["claude-science-work", "claude-science-jobs", ".claude-science"];
function Dc(f) {
  let M = s_() || /^([a-z]:|\\\\)/i.test(f),
    F = f.split(M ? /[\\/]/ : "/").slice(0, -1),
    W = M ? nr : vm;
  return F.some((K, V) => r_.includes(W(K)) && (M || F[V + 1] !== ".claude" || F.includes("..")));
}
function s_() {
  return ["windows", "wsl"].includes(l());
}
function i_(f) {
  let { resolvedPath: M } = se(a(), f),
    F = [f, M].flatMap((K) => K.split(/[\\/]/).map(nr)),
    W = [...r_, qa].find((K) => F.includes(K));
  return W === void 0 ? "a folder of unchecked files" : `a ${W} folder`;
}
function or(f) {
  return f !== void 0 && (cP(`${f}/.`) || o_(`${f}/.`) || Dc(`${f}/.`));
}
var pP = new RegExp(`^${qa}[. ]*(?::.*)?$`);
function xc(f) {
  return f.length >= qa.length && pP.test(f.toLowerCase().replaceAll("ſ", "s").replace(Pc, ""));
}
var fP = 1000;
var Va = o(new Map(), (f) => f.clear()),
  gP = 256,
  Ii = /^([^~./\\]{1,6})~\d+(\.[^./\\]{0,3})?$/;
function mP(f) {
  let M = l();
  return (M === "windows" || M === "wsl") && f.split(/[\\/]/).some((F) => Ii.test(F));
}
function _P(f, M, F) {
  if (Va.size >= gP) Va.clear();
  Va.set(f, { expanded: M, dev: F.dev, ino: F.ino });
}
function EP(f) {
  if (process.platform !== "linux" || !f.startsWith("/")) return;
  let M = f.split("/").filter((W) => W !== "");
  if (!M.some((W) => Ii.test(W)) || l() !== "wsl") return;
  let F = "/";
  try {
    for (let W of M) {
      let K = Ii.exec(W);
      if (K?.[1] === void 0) {
        F = Pi.join(F, W);
        continue;
      }
      let V = Pi.join(F, W),
        Y = iP(V, { bigint: !0 }),
        q = Va.get(V);
      if (q !== void 0 && q.dev === Y.dev && q.ino === Y.ino) {
        F = q.expanded;
        continue;
      }
      let ee;
      if (!Ke(Y.ino)) {
        let ue = oP(F);
        for (let me of SP(ue, W, K[1])) {
          let _e;
          try {
            _e = e_(Pi.join(F, me), { bigint: !0 });
          } catch {
            continue;
          }
          if (_e !== void 0 && _e.dev === Y.dev && _e.ino === Y.ino) {
            ee = me;
            break;
          }
        }
      }
      let ae = Pi.join(F, ee ?? W);
      (_P(V, ae, Y), (F = ae));
    }
  } catch {
    return;
  }
  return F;
}
function a_(f) {
  if (process.platform !== "win32" || _n(f)) return;
  try {
    return t_.native(f);
  } catch {
    return;
  }
}
function SP(f, M, F) {
  let W = F.toLowerCase(),
    K = f.filter((ee) => ee !== M),
    V = K.filter((ee) => !Ii.test(ee)),
    Y = V.filter(xc),
    q = V.filter((ee) => !Y.includes(ee) && ee.replace(/[ .]/g, "").toLowerCase().startsWith(W));
  return [
    ...Y,
    ...q,
    ...V.filter((ee) => !Y.includes(ee) && !q.includes(ee)),
    ...K.filter((ee) => Ii.test(ee)),
  ].slice(0, fP);
}
function Xm(f) {
  return f.replace(/[\\/][^\\/]*$/, "");
}
var Ka = o(new Map(), (f) => f.clear());
function Ja(f) {
  let M = s_() ? m_(f).some((ee) => Dc(`${ee}/.`)) : Dc(f);
  if (o_(`${f}/.`) || M) return !0;
  let F = [Lr(), ...f_(f)].join("\x00"),
    W = Ka.get(F);
  if (W !== void 0) return W;
  let K = g_(f),
    V = [...p_(f).flatMap(__), ...K.filter(({ isTold: ee }) => ee).map(({ lies: ee }) => ee)].map(Xa),
    Y = V.flatMap((ee) => ee.map((ae, ue) => ee.slice(0, ue + 1).join("/")).filter(Boolean)),
    q = [
      ...V.flatMap((ee) =>
        ee.flatMap((ae, ue) => {
          if (!xc(ae)) return [];
          let me = ee.slice(0, ue + 1).join("/");
          return [{ named: me, lies: me }];
        }),
      ),
      ...K.filter(({ isTold: ee }) => !ee).map(({ given: ee, lies: ae }) => ({
        named: Xa(ee).join("/"),
        lies: ae,
      })),
    ].some(
      ({ named: ee, lies: ae }) =>
        ae === Og() || Mm(ae) || (OP(`${ee}/.gitignore`) && !Y.some((ue) => l_(ue, ee))),
    );
  if (Ka.size >= 64) Ka.clear();
  if (Ym() && (q || !f.includes("~"))) Ka.set(F, q);
  return q;
}
var hP =
  /^(download-[0-9a-f]{8}(-\d+)?(\.[^./\\]*)?|\..+\.from\.json|\.download-[0-9a-f]{8}(-\d+)?(\.[^./\\]*)?\.part)$/;
function yP(f) {
  let M = e_(f);
  if (!M.isFile() || M.size > 3) return "";
  let F = nP(f, $m());
  try {
    let W = Buffer.alloc(4),
      K = rP(F, W, 0, W.length, 0);
    return W.subarray(0, K).toString("utf8");
  } finally {
    tP(F);
  }
}
function l_(f, M) {
  if (!Lr()) return !1;
  try {
    if (f !== M && (!Sn(M, f) || Sn(f, M))) return !1;
    let F = a();
    if (Yt(F, `${f}/.git`).absentAt !== void 0) return !1;
    let W = Jm(f);
    return W !== null && !Us(W) && !Sn(M, W, { foldCase: !0 }) && (f === M || !mP(W));
  } catch {
    return !1;
  }
}
function OP(f) {
  let M = a(),
    F = Xm(f);
  if (l_(F, F)) return !1;
  try {
    let W = Yt(M, f);
    if (M.readdirSync(Xm(f)).some((V) => hP.test(V.name))) return !0;
    if (W.absentAt !== void 0) return !1;
    return [
      "*",
      `*
`,
      `*\r
`,
    ].includes(yP(f));
  } catch {
    return !0;
  }
}
function Us(f) {
  return m_(f).some(or);
}
function Mc(f, M) {
  if (Us(f) && Ja(f)) return !0;
  if (!Wm()) return !1;
  let { resolvedPath: F, isCanonical: W } = se(a(), f);
  if (!W) return !Sn(k(f), k(M), { alreadyComparable: !0 });
  return Us(F) && Ja(F);
}
function Xa(f) {
  return vc(f).split(Lr() ? Ni : /[\\/]/);
}
var Zm = o(new Map(), (f) => f.clear());
function RP(f, M) {
  let F = wi(f),
    { root: W } = kc(F),
    K = kc(Dr(m.SYSTEMROOT || m.SystemRoot)).root;
  if (W.toLowerCase() === K.toLowerCase()) return [];
  let V = St(),
    Y = V !== null && [V, fn].includes(f),
    q = Zm.get(F);
  if ((q !== void 0 || !Y) && Za(W, kc(M).root) !== "") return [];
  let { first: ee, lies: ae } = AP(W),
    ue = c([ee, ae]).flatMap((_e) => (_e === void 0 ? [] : [{ given: W, lies: _e }]));
  if (!Y) return ue;
  if (q === void 0) {
    ((q = { rootLay: ae, places: [] }), Zm.set(F, q));
    for (let _e = F; _e !== W; ) {
      let Ce = c_(_e),
        We = or(Ce);
      if (Ce !== void 0 && (We || Lc.test(aP(_e)))) q.places.push({ given: _e, lies: Ce });
      let rt = n_(_e);
      _e = We || rt.split(Ni).some((Ge) => Lc.test(Ge)) ? rt : W;
    }
  }
  let me = q.rootLay === ae;
  return [...q.places.filter(({ lies: _e }) => me || or(_e)), ...ue];
}
var qm = o(new Map(), (f) => f.clear());
function AP(f) {
  let { epoch: M } = pe(),
    F = performance.now(),
    W = qm.get(f);
  if (W?.epoch !== M || (!W.isInUse && F >= W.holdsUntil)) {
    let K = W !== void 0 && Qm(W.named ?? f) && !wc(),
      V = K ? W?.named : c_(f),
      Y = Qm(V ?? f) && !K && wc() ? zm(f) : V === void 0 && !K ? jm(f) : void 0,
      q = Y === void 0 && (V === void 0 || V === W?.named) ? W?.lies : void 0,
      ee = [Y, V, q].find(or) ?? V ?? Y ?? q,
      ae = performance.now();
    ((W = {
      named: V ?? W?.named,
      lies: ee,
      first: W === void 0 ? [ee].find(or) : W.first,
      epoch: M,
      holdsUntil: ae + (ae - F) * 20,
      isInUse: !1,
    }),
      qm.set(f, W));
  }
  if (!W.isInUse) {
    let K = W;
    ((K.isInUse = !0),
      queueMicrotask(() => {
        K.isInUse = !1;
      }));
  }
  return W;
}
function Qm(f) {
  return f !== void 0 && j(f) && !u_.test(f);
}
function d_(f) {
  return [St(), us()].flatMap((M) => (M === null ? [] : RP(M, f)));
}
function c_(f) {
  try {
    return wi(t_.native(f));
  } catch {
    return;
  }
}
var u_ = /^\\\\[?.]\\/;
function wi(f) {
  return Ie(f)
    .replace(/^\\\\[?.]\\UNC\\/i, "\\\\")
    .replace(u_, "\\\\?\\");
}
function p_(f) {
  if (l() !== "windows") return [f];
  let M = wi(vc(f));
  return c([
    f,
    ...d_(M).flatMap(({ given: F, lies: W }) => {
      let K = Za(F, M);
      return K.split(Ni)[0] !== ".." && !lP(K) && or(Ya(W, K)) ? [Ya(W, K)] : [];
    }),
  ]);
}
function f_(f) {
  return [...p_(f), ...g_(f).map(({ given: M, lies: F }) => Ya(F, Za(M, vc(f))))];
}
var Lc = /^co(?:nnec~\d|0f89~\d|0f8~\d\d)[. ]*(?::.*)?$/i;
function g_(f) {
  if (!f.includes("~") || l() !== "windows") return [];
  let M = Xa(f);
  return M.flatMap((F, W) => {
    if (!Lc.test(F)) return [];
    let K = M.slice(0, W + 1).join(Ni),
      { resolvedPath: V, isCanonical: Y } = se(a(), Ie(K)),
      q = (Y ? a_(V) : void 0) ?? d_(wi(K)).find((ae) => Za(ae.given, wi(K)) === "")?.lies,
      ee = q ?? Ya(n_(K), qa);
    return or(ee) ? [{ given: K, lies: ee, isTold: q !== void 0 }] : [];
  });
}
function m_(f) {
  return f_(f).flatMap(__);
}
function __(f) {
  let M = l();
  if (!f.includes("~") || (M !== "windows" && M !== "wsl")) return [f];
  let F = Xa(f);
  return [
    f,
    ...F.flatMap((W, K) => {
      if (!W.includes("~") && K < F.length - 1) return [];
      let { resolvedPath: V, isCanonical: Y } = se(a(), Ie(F.slice(0, K + 1).join(Ni)));
      return Y ? [a_(V) ?? EP(V) ?? V] : [];
    }),
  ];
}
N();
var CP = [/^agent-a[0-9a-f]{16}$/, /^agent-a[0-9a-f]{7}$/, /^wf_[0-9a-f]{8}-[0-9a-f]{3}-\d+$/],
  uj = [
    ...CP,
    /^wf-\d+$/,
    /^bridge-[A-Za-z0-9_]+(-[A-Za-z0-9_]+)*$/,
    /^job-[a-zA-Z0-9._-]{1,55}-[0-9a-f]{8}$/,
    /^bg-[a-zA-Z0-9._-]{1,55}-[0-9a-f]{8}$/,
  ];
var E_ = new Set(["http", "https", "ws", "wss", "ftp"]);
function Mr(f) {
  f = f.replace(/^[\x00-\x20]+/, "").replace(/[\t\n\r]/g, "");
  let M = f.indexOf("://");
  if (M === -1) return !1;
  let F = f.slice(M + 3),
    W = f.slice(0, M).toLowerCase();
  if (E_.has(W)) {
    let Y = F.match(/^[/\\]+/)?.[0] ?? "";
    if (Y.includes("\\")) return !0;
    F = F.slice(Y.length);
  }
  let K = F.search(/[/?#]/);
  return (K === -1 ? F : F.slice(0, K)).includes("\\");
}
var qn = "github.com",
  bj = [`git@${qn}:`, `ssh://git@${qn}/`],
  Tj = [`https://${qn}`, `https://${qn}/`, qn],
  Pj = `users.noreply.${qn}`;
var bP = /[:/\\?#@\s]/;
function ki(f) {
  let M = h_(f.replace(/[\t\n\r]/g, "").toLowerCase());
  if (M === "" || bP.test(M)) return M;
  try {
    let F = new URL(`https://${M}`);
    if (
      F.username !== "" ||
      F.password !== "" ||
      F.port !== "" ||
      F.pathname !== "/" ||
      F.search !== "" ||
      F.hash !== ""
    )
      return M;
    return h_(F.hostname);
  } catch {
    return M;
  }
}
var Uc = en(
  function (M) {
    let F = ki(M);
    while (F.startsWith("www.")) F = F.slice(4);
    return F;
  },
  (f) => f,
  50,
);
function y_(f, M) {
  return Uc(f) === M;
}
function Bo(f) {
  return y_(f, qn);
}
function S_(f) {
  return /[%\x00-\x1f\x7f-\u{10FFFF}]/u.test(f);
}
function Hc(f) {
  if (Jt(f)) return !0;
  if (f.includes("://")) {
    if (Mr(f)) return !0;
    try {
      let K = new URL(f);
      if (K.protocol === "http:" || K.protocol === "https:") return !1;
      return S_(K.hostname);
    } catch {
      return !0;
    }
  }
  let M = f.indexOf(":"),
    F = f.indexOf("@");
  if (M >= 0 && F > M) return !0;
  let W = f.match(/^(?:[^@]+@)?([^:]+):/)?.[1];
  return W ? S_(W) : !1;
}
function h_(f) {
  let M = f.length;
  while (M > 0 && f[M - 1] === ".") M--;
  return f.slice(0, M);
}
function Fc(f) {
  let M = ki(f);
  return Bo(M) ? qn : M;
}
function O_(f) {
  let M = f.trimStart(),
    F = /^([A-Za-z][A-Za-z0-9+.-]*):\/\//.exec(M);
  if (F === null || /^https?$/i.test(F[1] ?? "")) return ze(M);
  return ze(F[0] + Dn(M.slice(F[0].length)));
}
function PP(f) {
  return f.replace(/:\d+$/, "");
}
var R_ = "gitlab.com",
  A_ = "bitbucket.org",
  IP = { github: qn, gitlab: R_, bitbucket: A_ },
  wP = "ssh.bitbucket.org",
  NP = new Map([
    ["ssh.github.com", "github"],
    ["altssh.gitlab.com", "gitlab"],
    ["altssh.bitbucket.org", "bitbucket"],
    [wP, "bitbucket"],
  ]);
function Qa(f) {
  if (((f = PP(f)), Bo(f))) return "github";
  let M = Uc(f),
    F = NP.get(M);
  if (F) return F;
  if (M === R_) return "gitlab";
  if (M === A_) return "bitbucket";
  return "other";
}
function zc(f) {
  let M = Qa(f);
  return M === "other" ? f : IP[M];
}
function C_(f) {
  let M = /^([^@:/[\]]+)@([^@:/[\]]+):(.*)$/s.exec(f);
  return M?.[1] !== void 0 && M[2] !== void 0 && M[3] !== void 0 && !Jt(f)
    ? { user: M[1], host: M[2], path: M[3] }
    : null;
}
yt();
var b_ = String.raw`[A-Za-z0-9_-]+(?:\.[A-Za-z0-9_-]+)*\.?`,
  el = "[A-Za-z0-9._-]+",
  Bc = "[A-Za-z0-9._~-]",
  DP = `${Bc}+(?::${Bc}*)?@`,
  LP = ":[1-9][0-9]{0,4}",
  vP = `(?:/(?:${Bc}|%[0-9A-Fa-f]{2})*)*`,
  Jj = new RegExp(`^${el}/${el}$`),
  Xj = new RegExp(`^git@(${b_}):(${el}(?:/${el})*)/?$`),
  T_ = `(?:${DP})?(${b_})(?:${LP})?(${vP})$`,
  Zj = new RegExp(`^https://${T_}`),
  qj = new RegExp(`^https?://${T_}`),
  Qj = `ssh.${qn}`;
yt();
import * as lt from "zod/v4";
import { isIPv4 as HP, isIPv6 as FP } from "net";
var xP = /^(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)$/,
  MP = /^[0-9a-f]{1,4}$/i,
  UP = /%[0-9a-z.:-]+$/i;
function tl(f) {
  if (!f.includes(":")) {
    let ae = f.split(".");
    return ae.length === 4 && ae.every((ue) => xP.test(ue)) ? ae.map(Number) : void 0;
  }
  let M = f.replace(UP, ""),
    F = M.lastIndexOf(":") + 1,
    W = tl(M.slice(F)),
    K = (W ? M.slice(0, F) + "0:0" : M).split("::").map((ae) => (ae ? ae.split(":") : [])),
    [V = [], Y] = K,
    q = 8 - K.flat().length;
  if (K.length > 2 || (Y ? q < 1 : q !== 0) || !K.flat().every((ae) => MP.test(ae))) return;
  let ee = [...V, ...Array(q).fill("0"), ...(Y ?? [])].flatMap((ae) => [
    parseInt(ae, 16) >> 8,
    parseInt(ae, 16) & 255,
  ]);
  return W ? [...ee.slice(0, 12), ...W] : ee;
}
var zP = new Set([
    "metadata.google.internal",
    "metadata.goog",
    "metadata",
    "instance-data",
    "instance-data.ec2.internal",
    "ip6-localhost",
    "ip6-loopback",
    "localhost.localdomain",
    "localhost4",
    "localhost4.localdomain4",
    "localhost6",
    "localhost6.localdomain6",
  ]),
  P_ = new Set(["100.100.100.200", "168.63.129.16", "192.0.0.192"]),
  BP = new Set(
    ["fd00:ec2::254", "fd00:ec2::23", "fd20:ce::254", "fd00:c1::a9fe:a9fe", "fd00:a9fe:a9fe::1"].map(
      (f) => String(tl(f)),
    ),
  );
function I_(f, M, F, W) {
  return f === 127 || (f === 169 && M === 254) || f === 0;
}
function jP(f) {
  return w_(f) && f[4] === 0 && f[5] === 1;
}
function w_(f) {
  return f[0] === 0 && f[1] === 100 && f[2] === 255 && f[3] === 155;
}
function GP(f) {
  let M = [];
  if (f[0] === 32 && f[1] === 2) M.push(f.slice(2, 6));
  let F = f.slice(0, 10).every((q) => q === 0),
    W = F && f[10] === 255 && f[11] === 255,
    K = F && f[10] === 0 && f[11] === 0,
    V = w_(f) && f.slice(4, 12).every((q) => q === 0),
    Y = (f[8] === 0 || f[8] === 2) && f[9] === 0 && f[10] === 94 && f[11] === 254;
  if (W || K || V || Y) M.push(f.slice(12, 16));
  return M;
}
function N_(f) {
  let M = f.toLowerCase().replace(/^\[|\]$/g, "");
  if (M.endsWith(".")) M = M.slice(0, -1);
  if (M === "" || M === "localhost" || M.endsWith(".localhost")) return !0;
  if (zP.has(M)) return !0;
  if (M.startsWith("instance-data.") && M.endsWith(".compute.internal")) return !0;
  if (HP(M)) {
    if (P_.has(M)) return !0;
    let [W = 0, K = 0, V = 0, Y = 0] = M.split(".").map(Number);
    return I_(W, K, V, Y);
  }
  if (!FP(M)) return !1;
  let F = tl(M);
  if (F === void 0) return !0;
  if (jP(F)) return !0;
  if (F.every((W) => W === 0)) return !0;
  if (F.slice(0, 15).every((W) => W === 0) && F[15] === 1) return !0;
  if (BP.has(String(F))) return !0;
  if (F[0] === 254 && (F[1] ?? 0) >= 128 && (F[1] ?? 0) <= 191) return !0;
  return GP(F).some((W) => {
    let [K = 0, V = 0, Y = 0, q = 0] = W;
    return I_(K, V, Y, q) || P_.has(`${K}.${V}.${Y}.${q}`);
  });
}
var k_ = 600;
var Gc = 500;
function D_(f) {
  if (!/^https?:\/\/[^/\\]/i.test(f)) return !1;
  try {
    let { protocol: M } = new URL(f);
    return M === "https:" || M === "http:";
  } catch {
    return !1;
  }
}
var L_ = /[^\x20-\x7E]| {4,}/;
function $c() {
  return lt
    .string()
    .max(Gc, { message: "headersHelper must not be longer than the install consent UI can display" })
    .refine((f) => !L_.test(f), {
      message:
        "headersHelper must be printable ASCII (letters, digits, punctuation, single spaces) with no runs of 4 or more spaces",
    });
}
var WP = "anthropic-plugin-directory",
  v_ = ["healthcare"],
  x_ = new Set(["claude-community", "claude-plugins-community", ...v_]),
  Wc = new Set([
    "claude-code-marketplace",
    "claude-code-plugins",
    "claude-plugins-official",
    "anthropic-marketplace",
    "anthropic-plugins",
    "agent-skills",
    "anthropic-agent-skills",
    "life-sciences",
    "knowledge-work-plugins",
    "claude-for-legal",
    "claude-for-financial-services",
    "financial-services-plugins",
    "first-party-plugins",
    "claude-tag-plugins",
  ]),
  KP = new Set([WP, "claude-plugin-directory"]),
  nl = new Set([...Wc, ...x_, ...KP]),
  M_ = ["marketplace", "plugins", "official"];
function VP() {
  return M_;
}
var Kc = "official[^a-z0-9]*(anthropic|claude)|(?:anthropic|claude)[^a-z0-9]*official";
function U_(f) {
  return new RegExp(`(?:${Kc}|^(?:anthropic|claude)[^a-z0-9]*(${f.join("|")}))`, "i");
}
var YP = U_(VP()),
  JP = U_(M_),
  H_ = /[^\u0020-\u007E]/;
function F_(f) {
  if (nl.has(f.toLowerCase())) return !1;
  if (XP(f)) return !0;
  if (YP.test(f)) return !0;
  return !1;
}
function XP(f) {
  return !nl.has(f.toLowerCase()) && (H_.test(f) || JP.test(f));
}
var z_ = r(() => lt.string().startsWith("./"));
var B_ = {
  inline: "--plugin-dir session plugins",
  builtin: "built-in plugins",
  "skills-dir": "plugins auto-loaded from .claude/skills/",
  synced: "plugins synced from your claude.ai account",
  "claude-plugin-test": "plugins loaded by claude plugin test",
};
function Vc(f) {
  return Object.hasOwn(B_, f);
}
var ZP = "Marketplace name impersonates an official Anthropic/Claude marketplace",
  Yc = (f) =>
    lt
      .string()
      .min(1, "Marketplace must have a name")
      .refine((M) => !M.includes(" "), {
        message: 'Marketplace name cannot contain spaces. Use kebab-case (e.g., "my-marketplace")',
      })
      .refine((M) => !J_.test(M), {
        message: "Marketplace name cannot contain control or bidirectional-formatting characters",
      })
      .refine((M) => !M.includes("/") && !M.includes("\\") && !M.includes("..") && M !== ".", {
        message: 'Marketplace name cannot contain path separators (/ or \\), ".." sequences, or be "."',
      })
      .refine((M) => !f(M), { message: ZP })
      .superRefine((M, F) => {
        let W = M.toLowerCase();
        if (!Vc(W)) return;
        F.addIssue({ code: "custom", message: `Marketplace name "${W}" is reserved for ${B_[W]}` });
      }),
  qP = r(() => Yc(F_)),
  QP = r(() => Yc(() => !1)),
  j_ = r(() =>
    lt
      .string()
      .min(1, "Plugin name cannot be empty")
      .refine((f) => !f.includes(" "), {
        message: 'Plugin name cannot contain spaces. Use kebab-case (e.g., "my-plugin")',
      })
      .refine((f) => !J_.test(f), {
        message: "Plugin name cannot contain control or bidirectional-formatting characters",
      }),
  ),
  G_ = r(() =>
    lt.object({
      name: lt.string().min(1, "Author name cannot be empty"),
      email: lt.string().optional(),
      url: lt.string().optional(),
    }),
  ),
  $_ = r(() =>
    lt
      .preprocess((f) => (e(f) ? f : void 0), lt.record(lt.string(), lt.unknown()).optional())
      .optional(),
  );
var eI = /^@[a-z0-9][a-z0-9-._]*\/[a-z0-9][a-z0-9-._]*$/,
  tI = /^[a-z0-9][a-z0-9-._]*$/,
  nI = /^@[a-z0-9][a-z0-9-._]*\/\*$/;
function Jc(f) {
  return !f.includes("..") && !f.includes("//") && (eI.test(f) || tI.test(f));
}
var W_ = r(() =>
  lt
    .string()
    .refine(
      (f) => !f.includes("..") && !f.includes("//"),
      "Package name cannot contain path traversal patterns",
    )
    .refine((f) => Jc(f), "Invalid npm package name format"),
);
function K_(f) {
  return lt.discriminatedUnion("source", [
    lt.object({
      source: lt.literal("url"),
      url: lt.string().url(),
      headers: lt.record(lt.string(), lt.string()).optional(),
      headersHelper: $c().optional(),
    }),
    lt.object({
      source: lt.literal("github"),
      repo: lt.string(),
      ref: lt.string().optional(),
      path: lt.string().optional(),
      sparsePaths: lt.array(lt.string()).optional(),
      skipLfs: lt.boolean().optional(),
    }),
    lt.object({
      source: lt.literal("git"),
      url: lt.string(),
      ref: lt.string().optional(),
      path: lt.string().optional(),
      sparsePaths: lt.array(lt.string()).optional(),
      skipLfs: lt.boolean().optional(),
    }),
    lt.object({
      source: lt.literal("npm"),
      package: W_().or(lt.string().regex(nI, "Invalid npm package name format")),
      version: lt.string().optional(),
      registry: lt.string().url().refine(D_, "Registry must be an http(s) URL").optional(),
    }),
    lt.object({ source: lt.literal("file"), path: lt.string() }),
    lt.object({ source: lt.literal("directory"), path: lt.string() }),
    lt.object({ source: lt.literal("skills-dir") }),
    lt.object({ source: lt.literal("hostPattern"), hostPattern: lt.string() }),
    lt.object({ source: lt.literal("pathPattern"), pathPattern: lt.string() }),
    lt.object({
      source: lt.literal("settings"),
      name: f
        ? QP()
        : qP().refine((M) => !nl.has(M.toLowerCase()), {
            message:
              "Reserved marketplace names cannot be used with settings sources. validateOfficialNameSource only accepts github/git sources from anthropics/* for these names; a settings source would be rejected after loadAndCacheMarketplace has already written to disk with cleanupNeeded=false.",
          }),
      plugins: lt.array(iI()),
      owner: G_().optional(),
    }),
  ]);
}
var Hs = r(() => K_(!1)),
  jc = r(() =>
    lt
      .string()
      .length(40)
      .regex(/^[a-f0-9]{40}$/, "Must be a full 40-character lowercase git commit SHA"),
  ),
  V_ = r(() => lt.string().regex(/^[0-9a-fA-F]{64}$/, "Must be a 64-character hex SHA-256 digest")),
  oI =
    "Archive URLs must use https:// and must not point at a loopback, link-local, or cloud-metadata host";
function rI(f) {
  try {
    let M = new URL(f);
    return M.protocol === "https:" && !N_(M.hostname);
  } catch {
    return !1;
  }
}
var sI = r(() =>
    lt.object({
      source: lt.literal("archive"),
      url: lt.string().url().refine(rI, { message: oI }),
      sha256: V_().optional(),
    }),
  ),
  Y_ = r(() =>
    lt.union([
      lt.preprocess((f) => (f === "." ? "./" : f), z_()),
      lt.object({
        source: lt.literal("npm"),
        package: W_().or(
          lt
            .string()
            .refine(
              (f) =>
                /^(?:file|https?|git(?:\+https?|\+ssh)?|ssh|github|gitlab|bitbucket):/i.test(f) ||
                !f.includes(".."),
              'Package reference cannot contain ".." path segments',
            ),
        ),
        version: lt.string().optional(),
        registry: lt.string().url().refine(D_, "Registry must be an http(s) URL").optional(),
      }),
      lt.object({
        source: lt.literal("url"),
        url: lt.string(),
        ref: lt.string().optional(),
        sha: jc().optional(),
      }),
      lt.object({
        source: lt.literal("github"),
        repo: lt.string(),
        ref: lt.string().optional(),
        sha: jc().optional(),
      }),
      lt.object({
        source: lt.literal("git-subdir"),
        url: lt.string(),
        path: lt.string().min(1),
        ref: lt.string().optional(),
        sha: jc().optional(),
      }),
      sI(),
      lt.object({
        source: lt.literal("command"),
        command: lt
          .string()
          .min(1)
          .max(Gc, { message: "command must not be longer than the install consent UI can display" })
          .refine((f) => !L_.test(f), {
            message:
              "command must be printable ASCII (letters, digits, punctuation, single spaces) with no runs of 4 or more spaces",
          }),
        timeout: lt.number().int().positive().max(k_).optional(),
        mode: lt.enum(["copy", "link"]).optional(),
      }),
      lt.object({ source: lt.literal("unsupported"), error: lt.string().optional() }),
    ]),
  ),
  iI = r(() =>
    lt
      .object({
        name: j_(),
        source: Y_(),
        description: lt.string().optional(),
        version: lt.string().optional(),
        strict: lt.boolean().optional(),
        engines: $_(),
        headers: lt.record(lt.string(), lt.string()).optional(),
        headersHelper: $c().optional(),
      })
      .refine((f) => typeof f.source !== "string", {
        message:
          'Plugins in a settings-sourced marketplace must use remote sources (github, git-subdir, npm, url, archive, command). Relative-path sources like "./foo" have no marketplace repository to resolve against.',
      })
      .refine((f) => typeof f.source === "string" || f.source.source !== "unsupported", {
        message:
          "source.source: 'unsupported' is a parse-time placeholder and cannot be authored. Use a remote source (github, git-subdir, npm, url, archive, command).",
      }),
  ),
  J_ = /[\p{Cc}\u200E\u200F\u202A-\u202E\u2066-\u2069]/u;
import * as Kn from "zod/v4";
var X_ = {
  ".ts": "ts",
  ".tsx": "tsx",
  ".jsx": "jsx",
  ".js": "js",
  ".mjs": "js",
  ".cjs": "js",
  ".mts": "ts",
  ".cts": "ts",
};
var Xc = Object.keys(X_);
var EG = `${Xc.slice(0, -1).join(", ")} or ` + String(Xc.at(-1));
gn();
import * as mt from "zod/v4";
function q_(f, M) {
  let F = f.slice(0, 20).map((W) => M(W));
  return f.length > 20 ? [...F, `and ${f.length - 20} more`] : F;
}
var sr = 64;
function Q_(f, M) {
  if (typeof f !== "object" || f === null) return !1;
  let F = [{ container: f, depth: 1 }];
  for (let W = F.pop(); W; W = F.pop()) {
    if (W.depth > M) return !0;
    let K = Array.isArray(W.container) ? W.container : Object.values(W.container);
    for (let V of K)
      if (typeof V === "object" && V !== null) F.push({ container: V, depth: W.depth + 1 });
  }
  return !1;
}
var dI = 2000000;
function Ur(f, M = sr) {
  if (!Zc(f)) return { copy: oe(f), cut: 0, dropped: [] };
  let F = Array.isArray(f) ? [] : {},
    W = 0,
    K = new Map(),
    V = [{ from: f, into: F, depth: 1 }],
    Y = 0;
  for (let ee = V.pop(); ee; ee = V.pop()) {
    if (((Y += 1), Y > dI)) throw RangeError("settings document has too many objects to copy");
    let ae = Array.isArray(ee.from) ? ee.from.entries() : Object.entries(ee.from);
    for (let [ue, me] of ae) {
      let _e = ee.top ?? String(ue),
        Ce = me;
      if (Zc(me))
        if (ee.depth >= M) {
          W += 1;
          let We = K.get(_e);
          if (We) We.count += 1;
          else {
            let rt = [String(ue)];
            for (let Ge = ee; Ge; Ge = Ge.up) if (Ge.key !== void 0) rt.unshift(String(Ge.key));
            K.set(_e, { key: _e, count: 1, path: rt.join(".") });
          }
          if (!Array.isArray(ee.into) && cI(me)) continue;
          Ce = null;
        } else {
          let We = Array.isArray(me) ? [] : {};
          (V.push({ from: me, into: We, depth: ee.depth + 1, key: ue, up: ee, top: _e }), (Ce = We));
        }
      else if ((typeof me === "object" && me !== null) || typeof me === "function") Ce = oe(me);
      if (Array.isArray(ee.into)) ee.into.push(Ce);
      else
        Object.defineProperty(ee.into, ue, {
          value: Ce,
          enumerable: !0,
          writable: !0,
          configurable: !0,
        });
    }
  }
  let q = new Map(Object.keys(f).map((ee, ae) => [ee, ae]));
  return {
    copy: F,
    cut: W,
    dropped: [...K.values()].sort((ee, ae) => (q.get(ee.key) ?? 0) - (q.get(ae.key) ?? 0)),
  };
}
function cI(f) {
  let M = new Set(),
    F = [f];
  for (let W = F.pop(); W; W = F.pop()) {
    if (Array.isArray(W)) return !1;
    if (M.has(W)) continue;
    M.add(W);
    for (let K of Object.values(W)) {
      if (!Zc(K)) return !1;
      F.push(K);
    }
  }
  return !0;
}
function Zc(f) {
  if (typeof f !== "object" || f === null) return !1;
  let M = Object.getPrototypeOf(f);
  return Array.isArray(f) || M === Object.prototype || M === null;
}
var eE = ["bash", "powershell"];
import * as tE from "zod/v4";
var nE = r(() => tE.enum(["continue", "block"]).optional());
var uI = 256,
  pI = "claude-code/input-too-deep";
var Di = r(() => mt.string().optional()),
  oE = r(() => nE());
function fI() {
  let f = mt.object({
      type: mt.literal("command"),
      command: mt.string(),
      args: mt.array(mt.string()).optional(),
      if: Di(),
      shell: mt.enum(eE).optional(),
      timeout: mt.number().positive().optional(),
      onFailure: oE(),
      statusMessage: mt.string().optional(),
      once: mt.boolean().optional(),
      async: mt.boolean().optional(),
      asyncRewake: mt.boolean().optional(),
      holdsTools: mt.boolean().optional(),
      rewakeMessage: mt.string().min(1).optional(),
      rewakeSummary: mt.string().min(1).optional(),
      cloud: mt.enum(["device", "skip"]).optional().catch("skip"),
      startsIn: mt
        .literal("checkout")
        .optional()
        .catch(void 0),
    }),
    M = mt.object({
      type: mt.literal("prompt"),
      prompt: mt.string(),
      if: Di(),
      timeout: mt.number().positive().optional(),
      model: mt.string().optional(),
      continueOnBlock: mt.boolean().optional(),
      statusMessage: mt.string().optional(),
      once: mt.boolean().optional(),
    }),
    F = mt.object({
      type: mt.literal("mcp_tool"),
      server: mt.string(),
      tool: mt.string(),
      input: mt
        .preprocess((V) => (Q_(V, uI) ? { [pI]: !0 } : V), mt.record(mt.string(), mt.unknown()))
        .optional(),
      if: Di(),
      timeout: mt.number().positive().optional(),
      onFailure: mt
        .preprocess((V) => (V === "continue" ? V : "block"), mt.enum(["continue", "block"]))
        .optional(),
      statusMessage: mt.string().optional(),
      once: mt.boolean().optional(),
    }),
    W = mt.object({
      type: mt.literal("http"),
      url: mt.string().url(),
      if: Di(),
      timeout: mt.number().positive().optional(),
      onFailure: oE(),
      headers: mt.record(mt.string(), mt.string()).optional(),
      allowedEnvVars: mt.array(mt.string()).optional(),
      statusMessage: mt.string().optional(),
      once: mt.boolean().optional(),
      cloud: mt.enum(["device", "skip"]).optional().catch("skip"),
    }),
    K = mt.object({
      type: mt.literal("agent"),
      prompt: mt.string(),
      if: Di(),
      timeout: mt.number().positive().optional(),
      model: mt.string().optional(),
      statusMessage: mt.string().optional(),
      once: mt.boolean().optional(),
    });
  return {
    BashCommandHookSchema: f,
    PromptHookSchema: M,
    HttpHookSchema: W,
    AgentHookSchema: K,
    McpToolHookSchema: F,
  };
}
var qc = r(() => {
    let {
      BashCommandHookSchema: f,
      PromptHookSchema: M,
      AgentHookSchema: F,
      HttpHookSchema: W,
      McpToolHookSchema: K,
    } = fI();
    return mt.discriminatedUnion("type", [...[f, M, F, W, K]]);
  }),
  rE = r(() => mt.object({ matcher: mt.string().optional(), hooks: mt.array(qc()) })),
  Qc = r(() => mt.partialRecord(mt.enum(Pe), mt.array(rE())));
function ol() {
  return new Set(qc().options.map((f) => f.shape.type.value));
}
function gI(f, M) {
  if (!f || typeof f !== "object" || Array.isArray(f)) {
    let K = Fr(f);
    return { problem: `Hook entry must be an object; received ${K}`, received: K, aboutType: !1 };
  }
  let F = f.type;
  if (typeof F !== "string") {
    let K = Fr(F);
    return {
      problem:
        F === void 0 ? 'Hook entry has no "type"' : `Hook entry "type" must be a string; received ${K}`,
      received: K,
      aboutType: !0,
    };
  }
  if (!M.has(F)) {
    let K = gr(F);
    return { problem: `Unknown hook type "${K}"`, received: K, aboutType: !0 };
  }
  let W = qc().safeParse(f);
  if (!W.success) return { problem: `Invalid ${F} hook (${sE(W.error)})`, received: F, aboutType: !1 };
  return;
}
function sE(f) {
  return q_(f.issues, (M) => (M.path.length > 0 ? `${M.path.join(".")}: ${M.message}` : M.message)).join(
    "; ",
  );
}
function rl(f) {
  if (!f || typeof f !== "object" || Array.isArray(f)) return !1;
  if (!("matcher" in f) && Object.keys(f).some((F) => Pe.includes(F))) return !1;
  let M = f.hooks;
  if (Array.isArray(M)) return M.length > 0;
  return !!M && typeof M === "object" && ("matcher" in f || typeof M.type === "string");
}
function Br(f, M = 3, { matchersCount: F = !0, unscannedKeys: W = mI, inHooksList: K = !1 } = {}) {
  if (iE(f)) return !0;
  if (F && rl(f)) return !0;
  if (M === 0 || !f || typeof f !== "object") return !1;
  if (Array.isArray(f))
    return f.some((V) => Br(V, M - 1, { matchersCount: F, unscannedKeys: W, inHooksList: K }));
  if (K && typeof f.type === "string") return !1;
  return Object.entries(f).some(
    ([V, Y]) =>
      !W.has(V) &&
      Br(Y, M - 1, {
        unscannedKeys: W,
        matchersCount: F && !Pe.includes(V),
        inHooksList: V === "hooks" && Array.isArray(Y),
      }),
  );
}
function eu(f, M) {
  if (!f || typeof f !== "object" || Array.isArray(f)) return !1;
  return (
    iE(f) ||
    Object.entries(f).some(
      ([F, W]) =>
        F !== "hooks" && !M.has(F) && Br(W, 3, { unscannedKeys: M, matchersCount: !Pe.includes(F) }),
    )
  );
}
var mI = new Set(),
  tu = new Set([
    "mcpServers",
    "managedMcpServers",
    "lspServers",
    "pluginConfigs",
    "enabledPlugins",
    "extraKnownMarketplaces",
    "env",
    "skillOverrides",
    "modelSettings",
  ]),
  _I = new Set(["metadata", "mcpServers", "lspServers"]),
  vG = new Set([..._I, "experimental"]);
function iE(f) {
  if (!f || typeof f !== "object" || Array.isArray(f)) return !1;
  return Object.entries(f).some(
    ([M, F]) => Li.has(M) && F !== null && F !== void 0 && !(Array.isArray(F) && F.length === 0),
  );
}
function sl(f) {
  if (rl(f)) return !0;
  if (Array.isArray(f)) return f.some(sl);
  if (!f || typeof f !== "object") return !1;
  return Object.entries(f).some(
    ([M, F]) => Li.has(M) && F !== null && F !== void 0 && !(Array.isArray(F) && F.length === 0),
  );
}
var Li = new Set(["PreToolUse", "PermissionRequest", "PreSkillShellCommand"]);
function aE(f, M) {
  if (!Array.isArray(f)) return { stripped: [], unloadableGuards: [] };
  let F = Li.has(M),
    W = ol(),
    K = rE(),
    V = [],
    Y = [];
  for (let q = f.length - 1; q >= 0; q--) {
    let ee = f[q],
      ae = (Ce, We) => {
        if (!F) f.splice(q, 1);
        V.push({ hookIndex: void 0, path: `${q}`, problem: Ce, received: We, aboutType: !1 });
      };
    if (Br(ee, 3, { matchersCount: !1 })) {
      (F ? V : Y).push({
        hookIndex: void 0,
        path: `${q}`,
        problem: "holds PreToolUse/PermissionRequest hooks where a matcher was expected",
        received: Fr(ee),
        aboutType: !1,
      });
      continue;
    }
    if (!ee || typeof ee !== "object" || Array.isArray(ee)) {
      ae(`Hook matcher must be an object; received ${Fr(ee)}`, Fr(ee));
      continue;
    }
    let ue = ee.hooks;
    if (!Array.isArray(ue)) {
      ae(`Hook matcher "hooks" must be an array of hook entries; received ${Fr(ue)}`, Fr(ue));
      continue;
    }
    let me = [];
    for (let Ce = ue.length - 1; Ce >= 0; Ce--) {
      let We = gI(ue[Ce], W);
      if (We !== void 0) {
        if (!F) ue.splice(Ce, 1);
        me.push({ hookIndex: Ce, path: `${q}.hooks.${Ce}`, ...We });
      }
    }
    let _e = K.safeParse(F ? { ...ee, hooks: [] } : ee);
    if (!_e.success) {
      ae(`Invalid hook matcher (${sE(_e.error)})`, "matcher");
      continue;
    }
    V.push(...me);
  }
  return (
    V.reverse(),
    Y.reverse(),
    F ? { stripped: [], unloadableGuards: V } : { stripped: V, unloadableGuards: Y }
  );
}
var Lo =
  "a PreToolUse/PermissionRequest hook that cannot be loaded may be what guards the permissions declared beside it, so nothing it sits in is applied until the entry is fixed or removed";
function Fr(f) {
  if (f === null || f === void 0) return String(f);
  if (Array.isArray(f)) return "an array";
  let M = typeof f;
  return `${M === "object" ? "an" : "a"} ${M}`;
}
import * as ut from "zod/v4";
var EI = String.raw`\$\{([A-Za-z_][A-Za-z0-9_]*)(?::-[^}]*)?\}`;
function SI(f) {
  return f.lastIndexOf("}") + 1;
}
function lE(f) {
  return new RegExp(EI).test(f.slice(0, SI(f)));
}
var dE = /^[A-Za-z0-9_-]+$/;
var cE = 300000;
var il = `"managedMcpServers" must be an object keyed by server name (the .mcp.json mcpServers shape; Claude Desktop's array form of its same-named key is not accepted here: use the server name as the key and "type" instead of "transport"). No managed MCP servers are installed from it until it is fixed.`;
var pE = r(() =>
    ut
      .literal("comms")
      .optional()
      .catch(void 0),
  ),
  nu = r(() => ut.number().int().positive()),
  fE = r(() =>
    ut
      .number()
      .int()
      .positive()
      .optional()
      .catch(void 0)
      .describe("@internal CCR backend wire hint; folded into timeout at parse."),
  );
function gE({ request_timeout_ms: f, ...M }) {
  return { ...M, ...(M.timeout === void 0 && f !== void 0 && { timeout: Math.min(f, cE) }) };
}
var hI = 65536,
  ou = () => ut.string().refine((f) => f.length <= hI, { abort: !0, message: "url is too long" }),
  yI = 4096,
  mE = r(() =>
    ut.object({
      clientId: ut.string().optional(),
      callbackPort: ut.number().int().positive().optional(),
      authServerMetadataUrl: ut
        .string()
        .refine((f) => f.length <= yI, { abort: !0, message: "authServerMetadataUrl is too long" })
        .url()
        .startsWith("https://", { message: "authServerMetadataUrl must use https://" })
        .optional(),
      scopes: ut.string().min(1).optional(),
    }),
  ),
  _E = r(() =>
    ut.object({
      name: ut.string(),
      permission_policy: ut.enum(["always_allow", "always_ask", "always_deny"]).optional(),
      app_only: ut
        .boolean()
        .optional()
        .catch(void 0),
    }),
  );
function EE() {
  return {};
}
function SE() {
  return {};
}
var OI = r(() =>
  ut
    .object({
      type: ut.literal("sse"),
      url: ou(),
      headers: ut.record(ut.string(), ut.string()).optional(),
      headersHelper: ut.string().optional(),
      oauth: mE().optional(),
      timeout: nu().optional(),
      request_timeout_ms: fE(),
      tools: ut.array(_E()).optional(),
      alwaysLoad: ut.boolean().optional(),
      displayName: ut
        .string()
        .optional()
        .catch(void 0),
      bareElicitationCapability: ut.boolean().optional(),
      discoveryCache: ut.boolean().optional(),
      role: pE(),
      toolPermissions: ut.record(ut.string(), ru()).optional(),
      ...EE(),
      ...SE(),
    })
    .transform(gE),
);
var RI = r(() =>
    ut
      .object({
        type: ut.enum(["http", "streamable-http"]).transform(() => "http"),
        url: ou(),
        headers: ut.record(ut.string(), ut.string()).optional(),
        headersHelper: ut.string().optional(),
        oauth: mE().optional(),
        timeout: nu().optional(),
        request_timeout_ms: fE(),
        tools: ut.array(_E()).optional(),
        alwaysLoad: ut.boolean().optional(),
        displayName: ut
          .string()
          .optional()
          .catch(void 0),
        bareElicitationCapability: ut.boolean().optional(),
        discoveryCache: ut.boolean().optional(),
        role: pE(),
        toolPermissions: ut.record(ut.string(), ru()).optional(),
        ...EE(),
        ...SE(),
      })
      .transform(gE),
  ),
  AI = ["command", "args", "env", "headersHelper"],
  CI = new Set(["http", "streamable-http", "sse"]),
  bI = /[\p{Cc}\p{Cf}\u2028\u2029]/u,
  TI = /[\p{Cc}\p{Cf}\u2028\u2029]/gu;
function PI(f) {
  try {
    let M = new URL(f);
    return M.protocol === "https:" && M.hostname !== "";
  } catch {
    return !1;
  }
}
function hE(f, M = "", F = 0) {
  if (typeof f === "string") return [[M, f, !1]];
  if (F > 4 || f === null || typeof f !== "object") return [];
  return Object.entries(f).flatMap(([W, K]) => {
    let V = W.replace(TI, (q) => `\\u${q.codePointAt(0).toString(16).padStart(4, "0")}`),
      Y = M ? `${M}.${V}` : V;
    return [[Y, W, !0], ...hE(K, Y, F + 1)];
  });
}
var al = r(() =>
  ut
    .record(ut.string(), ut.unknown())
    .check((f) => {
      let M = (W, K) => {
        f.issues.push({ code: "custom", path: W, message: K, input: f.value });
      };
      for (let W of AI)
        if (Object.hasOwn(f.value, W))
          M(
            [W],
            `"${W}" is not allowed in managed settings: only http/sse URL servers can be delivered this way, and a managed settings document must not name a program to run`,
          );
      if (!CI.has(f.value.type))
        M(["type"], 'managed settings can only deliver "http" or "sse" servers');
      let F = f.value.url;
      if (typeof F === "string" && !PI(F))
        M(["url"], "managed settings servers must use a valid https:// url");
      for (let [W, K, V] of hE(f.value))
        if (bI.test(K))
          M(
            W.split("."),
            "contains control or invisible format characters (in a key or a value); a managed settings document must not be able to print escape sequences",
          );
        else if (!V && lE(K))
          M(
            W.split("."),
            "${VAR} references are not expanded in managed settings; use a literal value (a managed settings document must not read the user's environment)",
          );
    })
    .pipe(ut.union([RI(), OI()])),
);
var GG = r(() =>
    ut.union([
      ut.object({ type: ut.literal("anthropic"), id: ut.string().min(1) }),
      ut.object({
        type: ut.literal("claude_ai_connector"),
        id: ut.string().min(1),
        directory_id: ut.string().min(1).nullable(),
      }),
      ut.object({
        type: ut.literal("client_configured"),
        transport: ut.enum(["stdio", "http", "in_process"]),
        plugin_id_hash: ut.string().min(1).optional(),
      }),
    ]),
  ),
  ru = r(() => ut.enum(["allow", "ask", "blocked"])),
  $G = r(() =>
    ut.object({
      type: ut.literal("claudeai-proxy"),
      url: ou(),
      id: ut.string().regex(dE),
      displayName: ut.string().optional(),
      connectorId: ut
        .string()
        .optional()
        .catch(void 0),
      urlReportable: ut.boolean().optional(),
      noDirectoryEntry: ut.boolean().optional(),
      iconUrl: ut.string().optional(),
      timeout: nu().optional(),
      alwaysLoad: ut.boolean().optional(),
      toolPermissions: ut.record(ut.string(), ru()).optional(),
      unlistedToolsAsk: ut.boolean().optional(),
      stateless: ut.boolean().optional(),
      cachedInitResponse: ut.record(ut.string(), ut.unknown()).nullish(),
      discoverSupport: ut
        .enum(["supported", "legacy", "unknown"])
        .optional()
        .catch(void 0),
      cachedDiscoverResponse: ut.record(ut.string(), ut.unknown()).nullish(),
      eligible: ut.boolean().nullish(),
      ineligibleReason: ut.string().nullish(),
      enterpriseManaged: ut.boolean().optional(),
    }),
  );
ot();
i();
O();
import * as Fs from "zod/v4";
var II = 64;
class vi {
  fields;
  activeWhenAbsent;
  keys;
  built = new Map();
  byPresentKeys = new Map();
  wholeSchema;
  constructor(f, M = new Set()) {
    this.fields = f;
    this.activeWhenAbsent = M;
    this.keys = Object.keys(f).filter((F) => f[F] !== void 0);
  }
  has(f) {
    return Object.hasOwn(this.fields, f) && this.fields[f] !== void 0;
  }
  field(f) {
    let M = this.built.get(f);
    if (M) return M;
    let F = this.has(f) ? this.fields[f] : void 0;
    if (!F) return;
    let W = F();
    return (this.built.set(f, W), W);
  }
  carries(f, M) {
    return this.activeWhenAbsent.has(M) || (typeof f === "object" && f !== null && M in f);
  }
  whole() {
    return ((this.wholeSchema ??= Fs.object(this.shapeOf(this.keys)).passthrough()), this.wholeSchema);
  }
  forDocument(f, M = "passthrough") {
    let F = this.keys.filter((q) => this.carries(f, q));
    if (F.length === this.keys.length && M === "passthrough") return this.whole();
    let W = `${M}
${F.join(`
`)}`,
      K = this.byPresentKeys.get(W);
    if (K) return (this.byPresentKeys.delete(W), this.byPresentKeys.set(W, K), K);
    let V = this.shapeOf(F),
      Y =
        M === "strip"
          ? Fs.preprocess((q, ee) => {
              for (let ae of this.wrongDocumentIssues(q, V)) ee.addIssue(ae);
              return q;
            }, Fs.object(V))
          : Fs.object(V)
              .passthrough()
              .check((q) => {
                q.issues.push(...this.wrongDocumentIssues(q.value, V));
              });
    if (this.byPresentKeys.size >= II)
      for (let q of this.byPresentKeys.keys()) {
        this.byPresentKeys.delete(q);
        break;
      }
    return (this.byPresentKeys.set(W, Y), Y);
  }
  wrongDocumentIssues(f, M) {
    if (!D(f)) return [];
    let F = [];
    for (let W of Object.keys(f))
      if (!Object.hasOwn(M, W) && this.has(W))
        F.push({
          code: "custom",
          input: f[W],
          path: [W],
          message: "This settings schema was built for a document without this key",
        });
    return F;
  }
  shapeOf(f) {
    let M = {};
    for (let F of f) {
      let W = this.field(F);
      if (W) M[F] = W;
    }
    return M;
  }
}
var M$ = new RegExp(Kc, "i");
var OE = new Set([
  "url",
  "github",
  "git",
  "npm",
  "file",
  "directory",
  "skills-dir",
  "hostPattern",
  "pathPattern",
  "settings",
]);
function RE(f) {
  try {
    return (new RegExp(f), !0);
  } catch {
    return !1;
  }
}
function NI(f) {
  return Mr(f) || Jt(f);
}
var kI = "ssh.github.com";
function su(f) {
  return Bo(f) || ki(f) === kI;
}
var DI = /^[A-Za-z0-9._-]+$/;
function LI(f) {
  return DI.test(f) && !f.startsWith("-") && f !== "." && f !== "..";
}
function AE(f) {
  if (!f.endsWith("/*")) return null;
  let M = f.slice(0, -2);
  return LI(M) ? M : null;
}
function vI(f) {
  let M = f;
  try {
    M = decodeURIComponent(f);
  } catch {}
  let F = CE(M);
  return iu(F.toLowerCase());
}
function CE(f) {
  let M = [];
  for (let F of f.split("/")) {
    if (F === ".") continue;
    if (F === "..") {
      M.pop();
      continue;
    }
    M.push(F);
  }
  return M.filter((F) => F !== "").join("/");
}
function iu(f) {
  let M = f.length;
  for (;;) {
    let F = M;
    while (F > 0 && f.charCodeAt(F - 1) === 47) F--;
    if (F >= 4 && f.startsWith(".git", F - 4)) F -= 4;
    if (F === M) return M === f.length ? f : f.slice(0, M);
    M = F;
  }
}
function yE(f) {
  return zc(Fc(f));
}
function xI(f, M) {
  if (f.includes("://"))
    try {
      let K = O_(f);
      if (K === null) return f;
      ((K.hostname = yE(K.hostname)),
        (K.username = ""),
        (K.password = ""),
        (K.search = ""),
        (K.hash = ""));
      try {
        K.pathname = decodeURIComponent(K.pathname);
      } catch {}
      let V = CE(K.pathname);
      if (Qa(K.hostname) !== "other") return `${K.hostname}/${iu(V.toLowerCase())}`;
      return ((K.pathname = M?.stripDotGit ? iu(V) : V), K.toString());
    } catch {
      return f;
    }
  let F = Xt(f);
  if (!F) return f;
  let W = yE(F.host);
  if (Qa(W) === "other") return `${W}:${F.path}`;
  return `${W}/${vI(F.path)}`;
}
var MI = new Set(["http:", "https:", "git:", "git+http:", "git+https:"]);
function UI(f) {
  if (Hc(f)) return f;
  if (f.includes("://"))
    try {
      let W = new URL(f);
      if (((W.hostname = Fc(W.hostname)), MI.has(W.protocol) || Bo(W.hostname)))
        ((W.username = ""), (W.password = ""));
      return W.toString();
    } catch {
      return f;
    }
  let M = C_(f);
  if (!M) return f;
  let F = M.host.toLowerCase().replace(/\.+$/, "");
  return Bo(F) ? `${qn}:${M.path}` : `${M.user}@${F}:${M.path}`;
}
function bE(f) {
  if (f.includes("://")) {
    if (NI(f)) return !1;
    let V = Xt(f)?.host;
    if (V !== void 0 && su(V) && xI(f, { stripDotGit: !0 }).includes("*")) return !0;
    let Y = ze(f)?.hostname;
    if (!Y || !su(Y)) return !1;
    let q = UI(f);
    try {
      let ee = new URL(q);
      return ee.hostname.includes("*") || ee.pathname.includes("*");
    } catch {
      return q.includes("*");
    }
  }
  let M = Xt(f),
    F = M?.host,
    W = M?.path;
  if (!F || W === void 0 || !su(F)) return !1;
  let K = W;
  try {
    K = decodeURIComponent(W);
  } catch {}
  return K.includes("*");
}
var lu = String.raw`[\w./+-]`,
  U$ = new RegExp(`^(?:#${lu}*)?$`),
  H$ = new RegExp(String.raw`^(?:(?:git\+)?ssh:\/\/)?[^@:/\\?#%]+@[^@:/\\?#]+:[^@?#]*(?:#${lu}*)?$`),
  F$ = new RegExp(
    String.raw`^(?:(?:github|gitlab|bitbucket):)?[^@:/\\?#%]+(?:\/[^@:/\\?#%]+)+(?:#${lu}*)?$`,
  );
function TE() {
  return Hs();
}
var du = r(() => {
    let f = TE();
    return f;
  }),
  ll = r(() => {
    let f = TE();
    return f;
  });
var HI = new Set(["npm", "url", "github", "git-subdir", "archive", "command", "unsupported"]);
function PE(f) {
  if (!D(f)) return !1;
  let M = f.source;
  if (!D(M)) return !1;
  let F = M.source;
  return typeof F === "string" && !HI.has(F);
}
var FI = /^[A-Za-z0-9_$.-]{1,40}$/;
function no(f) {
  return FI.test(f) ? f : "<key>";
}
var zI = 3,
  BI = 160;
function IE(f) {
  let M = f.slice(0, zI).map((W) => {
      let K = W.path
          .map(String)
          .map((Y) => no(Y))
          .join("."),
        V =
          W.code === "unrecognized_keys"
            ? `Unrecognized ${W.keys.length === 1 ? "field" : "fields"}: ${W.keys.map(no).join(", ")}`
            : Ud(W.message, BI);
      return K ? `${K}: ${V}` : V;
    }),
    F = f.length - M.length;
  return F > 0 ? `${M.join(", ")} (+${F} more)` : M.join(", ");
}
var au = "[A-Za-z0-9][-A-Za-z0-9._]*",
  z$ = new RegExp(`^${au}$`);
var dl = r(() =>
    Kn.string().regex(new RegExp(`^${au}@${au}$`), "Plugin ID must be in format: plugin@marketplace"),
  ),
  B$ = new RegExp(`[@:\\s/\\\\${ce}]`, "u"),
  j$ = new RegExp(`[${ce}]`, "u");
var jI = "inline",
  oW = `${tg}@${jI}`;
var jr = "builtin";
function cu(f) {
  let M = f.toLowerCase();
  return Vc(M) ? M : f;
}
function xi(f) {
  if (f.startsWith("@") && Jc(f)) return { name: f };
  if (f.includes("@")) {
    let M = f.split("@");
    return { name: M[0] || "", marketplace: M[1] };
  }
  return { name: f };
}
function jn(f) {
  return Et(f).toLowerCase();
}
tr();
h();
function cl(f) {
  return f >= 48 && f <= 57;
}
function wE(f) {
  if (cl(f)) return f - 48;
  let M = (f | 32) - 97;
  return M >= 0 && M < 6 ? M + 10 : -1;
}
function NE(f) {
  switch (f) {
    case 34:
      return '"';
    case 92:
      return "\\";
    case 47:
      return "/";
    case 98:
      return "\b";
    case 102:
      return "\f";
    case 110:
      return `
`;
    case 114:
      return "\r";
    case 116:
      return "\t";
    default:
      return;
  }
}
class Mi {
  text;
  position = 0;
  token = 14;
  offset = 0;
  error = 0;
  line = 0;
  lineStart = 0;
  tokenLine = 0;
  tokenLineStart = 0;
  valueStart = 0;
  valueEnd = 0;
  hasEscape = !1;
  constructor(f) {
    this.text = f;
  }
  value() {
    let { text: f, valueEnd: M } = this;
    if (!this.hasEscape) return f.slice(this.valueStart, M);
    let F = "",
      W = this.valueStart;
    for (;;) {
      let K = f.indexOf("\\", W);
      if (K < 0 || K >= M) return F + f.slice(W, M);
      ((F += f.slice(W, K)), (W = K + 2));
      let V = f.charCodeAt(K + 1);
      if (V !== 117) {
        F += NE(V) ?? "";
        continue;
      }
      let Y = 0;
      for (let q = W + 4; W < q; W++) {
        let ee = wE(f.charCodeAt(W));
        if (ee < 0) {
          Y = -1;
          break;
        }
        Y = Y * 16 + ee;
      }
      if (Y >= 0) F += String.fromCharCode(Y);
    }
  }
  skipWhitespace() {
    let { text: f } = this,
      { position: M } = this;
    for (;;) {
      let F = f.charCodeAt(M);
      if (F === 32 || F === 9) M++;
      else if (F === 10 || F === 13) M = this.passLineBreak(M);
      else {
        this.position = M;
        return;
      }
    }
  }
  scan() {
    let { text: f, position: M } = this;
    if (
      ((this.error = 0),
      (this.hasEscape = !1),
      (this.tokenLine = this.line),
      (this.tokenLineStart = this.lineStart),
      M >= f.length)
    )
      return ((this.offset = f.length), (this.token = 15));
    ((this.offset = this.valueStart = M), (this.position = M + 1));
    let F = f.charCodeAt(M);
    switch (F) {
      case 34:
        return (this.scanString(), (this.token = 10));
      case 44:
        return (this.token = 5);
      case 58:
        return (this.token = 6);
      case 123:
        return (this.token = 1);
      case 125:
        return (this.token = 2);
      case 91:
        return (this.token = 3);
      case 93:
        return (this.token = 4);
      case 47:
        return (this.token = this.scanComment());
    }
    if (cl(F)) return (this.scanNumber(M), (this.token = 11));
    if (F !== 45) return (this.token = this.scanWord());
    if (cl(f.charCodeAt(M + 1))) return (this.scanNumber(M + 1), (this.token = 11));
    return (this.token = 14);
  }
  passLineBreak(f) {
    let { text: M } = this,
      F = M.charCodeAt(f) === 13 && M.charCodeAt(f + 1) === 10;
    return (this.line++, (this.lineStart = f + (F ? 2 : 1)));
  }
  scanString() {
    let { text: f } = this,
      { length: M } = f,
      F = (this.valueStart = this.position);
    for (; F < M; F++) {
      let W = f.charCodeAt(F);
      if (W === 34) {
        ((this.valueEnd = F), (this.position = F + 1));
        return;
      }
      if (W === 92) {
        this.hasEscape = !0;
        let K = f.charCodeAt(++F);
        if (K === 117) {
          let V = F + 4;
          while (F < V && wE(f.charCodeAt(F + 1)) >= 0) F++;
          if (F < V) this.error = 4;
        } else if (NE(K) === void 0) this.error = 5;
      } else if (W < 32) {
        if (W === 10 || W === 13) break;
        this.error = 6;
      }
    }
    ((this.error = 2), (this.position = this.valueEnd = Math.min(F, M)));
  }
  passDigits(f) {
    let { text: M } = this,
      F = f;
    while (cl(M.charCodeAt(F))) F++;
    return F;
  }
  scanNumber(f) {
    let { text: M } = this,
      F = M.charCodeAt(f) === 48 ? f + 1 : this.passDigits(f);
    if (M.charCodeAt(F) === 46) {
      let W = F + 1;
      if (((F = this.passDigits(W)), F === W)) {
        ((this.error = 3), (this.position = this.valueEnd = F));
        return;
      }
    }
    if (((this.position = this.valueEnd = F), (M.charCodeAt(F) | 32) === 101)) {
      let W = M.charCodeAt(F + 1),
        K = F + (W === 43 || W === 45 ? 2 : 1);
      if (((this.position = this.passDigits(K)), this.position === K)) this.error = 3;
      else this.valueEnd = this.position;
    }
  }
  scanComment() {
    let { text: f } = this,
      { length: M } = f,
      F = f.charCodeAt(this.position),
      W = this.position + 1;
    if (F === 47) {
      for (; W < M; W++) {
        let Y = f.charCodeAt(W);
        if (Y === 10 || Y === 13) break;
      }
      return ((this.position = W), 12);
    }
    if (F !== 42) return 14;
    let K = f.indexOf("*/", W),
      V = K < 0 ? M - 1 : K + 2;
    while (W < V) {
      let Y = f.charCodeAt(W);
      W = Y === 10 || Y === 13 ? this.passLineBreak(W) : W + 1;
    }
    if (K < 0) ((this.error = 1), W++);
    return ((this.position = W), 13);
  }
  scanWord() {
    let { text: f, offset: M } = this,
      { length: F } = f,
      W = this.position;
    e: for (; W < F; W++)
      switch (f.charCodeAt(W)) {
        case 32:
        case 9:
        case 10:
        case 13:
        case 34:
        case 44:
        case 58:
        case 47:
        case 123:
        case 125:
        case 91:
        case 93:
          break e;
      }
    if (((this.position = W), W - M === 4)) {
      if (f.startsWith("true", M)) return 8;
      if (f.startsWith("null", M)) return 7;
    }
    return W - M === 5 && f.startsWith("false", M) ? 9 : 14;
  }
}
function Ui(f) {
  return f === 12 || f === 13;
}
class Hi {
  listener;
  options;
  scanner;
  constructor(f, M, F = {}) {
    this.listener = M;
    this.options = F;
    this.scanner = new Mi(f);
  }
  walk() {
    if ((this.next(), !this.walkValue())) this.listener.fault(4, this.scanner);
    else if (this.scanner.token !== 15) this.listener.fault(9, this.scanner);
  }
  next() {
    for (;;) {
      this.scanner.skipWhitespace();
      let f = this.scanner.scan();
      if (Ui(f) && this.options.disallowComments) {
        this.listener.fault(10, this.scanner);
        continue;
      }
      if (this.scanner.error !== 0) this.listener.fault(this.scanner.error + 10, this.scanner);
      if (f === 14) this.listener.fault(1, this.scanner);
      else if (!Ui(f)) return f;
    }
  }
  skipToCommaOr(f) {
    let { token: M } = this.scanner;
    while (M !== f && M !== 5 && M !== 15) M = this.next();
  }
  walkValue() {
    let { token: f } = this.scanner;
    if (f >= 7 && f <= 11) return (this.listener.literal(this.scanner), this.next(), !0);
    let M = f === 1;
    if (M) this.listener.objectBegin(this.scanner);
    else if (f === 3) this.listener.arrayBegin(this.scanner);
    else return !1;
    let F = M ? 2 : 4;
    this.next();
    for (let W = !0; this.scanner.token !== F && this.scanner.token !== 15; W = !1) {
      if (this.scanner.token === 5) {
        if (W) this.listener.fault(4, this.scanner);
        if ((this.listener.comma(this.scanner), this.next() === F && this.options.allowTrailingComma))
          break;
      } else if (!W) this.listener.fault(6, this.scanner);
      if (!(M ? this.walkProperty() : this.walkValue()))
        (this.listener.fault(4, this.scanner), this.skipToCommaOr(F));
    }
    if (M) this.listener.objectEnd(this.scanner);
    else this.listener.arrayEnd(this.scanner);
    if (this.scanner.token === F) this.next();
    else this.listener.fault(M ? 7 : 8, this.scanner);
    return !0;
  }
  walkProperty() {
    if (this.scanner.token !== 10)
      return (this.listener.fault(3, this.scanner), this.skipToCommaOr(2), !1);
    if ((this.listener.property(this.scanner), this.next() !== 6))
      return (this.listener.fault(5, this.scanner), this.skipToCommaOr(2), !0);
    if ((this.next(), !this.walkValue())) (this.listener.fault(4, this.scanner), this.skipToCommaOr(2));
    return !0;
  }
}
class DE {
  visitor;
  constructor(f) {
    this.visitor = f;
  }
  objectBegin() {
    this.visitor.onObjectBegin?.();
  }
  property(f) {
    this.visitor.onObjectProperty?.(f.value());
  }
  objectEnd() {
    this.visitor.onObjectEnd?.();
  }
  arrayBegin() {}
  arrayEnd() {}
  literal() {}
  comma() {}
  fault(f, M) {
    this.visitor.onError?.(f, M.offset, M.position - M.offset, M.tokenLine, M.offset - M.tokenLineStart);
  }
}
function pu(f, M, F) {
  new Hi(f, new DE(M), F).walk();
}
i();
var ZI = Array(8192).fill(0),
  qI = Array(4096).fill(0);
function LE() {
  return arguments.length;
}
function Fi() {
  Reflect.apply(LE, void 0, ZI);
}
function ul() {
  Reflect.apply(LE, void 0, qI);
}
var QI = 8192;
function xE(f, M) {
  try {
    return { ok: !0, value: JSON.parse(Ve(f)) };
  } catch (F) {
    if ((ul(), M))
      nt(
        es(
          F,
          `safeParseJSON: invalid JSON (${F instanceof Error ? F.constructor.name : typeof F}, ${f.length} bytes)`,
        ),
      );
    return { ok: !1 };
  }
}
class ME {
  cached = en(xE, (f) => f, 50);
  cache = this.cached.cache;
  parse(f, M) {
    return this.cached(f, M);
  }
}
var vE = new ME();
var $o = Object.assign(
  function (M, F = !0) {
    if (!M) return null;
    let W = M.length > QI ? xE(M, F) : vE.parse(M, F);
    return W.ok ? W.value : null;
  },
  { cache: vE.cache },
);
function UE(f) {
  let M;
  try {
    pu(
      Ve(f),
      {
        onError: (F, W, K, V, Y) => {
          M ??= { line: V + 1, column: Y + 1 };
        },
      },
      { disallowComments: !0 },
    );
  } catch {}
  return M;
}
import { posix as hS, win32 as yS } from "path";
import * as re from "zod/v4";
import * as zi from "zod/v4";
var Bi = ["acceptEdits", "auto", "bypassPermissions", "default", "dontAsk", "plan"];
var tK = [...Bi];
function fu(f) {
  return f === "manual" ? "default" : f;
}
var nK = `Cannot set permission mode: must be one of ${Bi.join(", ")}`;
var oK = {
  dangerousRemoval: {
    bypassImmune: !0,
    waivableInBypass: !0,
    classifierRouted: !0,
    autoModeDeny: !0,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  removalCheckedWhenRun: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !0,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  backgroundOperator: {
    bypassImmune: !1,
    waivableInBypass: !1,
    classifierRouted: !0,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  suspiciousWindowsPath: {
    bypassImmune: !1,
    waivableInBypass: !1,
    classifierRouted: !0,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  isolatePeerMachines: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  privilegedSend: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  restrictedMode: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  outsideReadsBlocked: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  claudeSettingsFile: {
    bypassImmune: !1,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !0,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  internalHardDeny: {
    bypassImmune: !1,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !0,
  },
  connectorFileSend: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  claudeChatsRead: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !1,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  memoryAfterChatsRead: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !0,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  unfinishedCheck: {
    bypassImmune: !0,
    waivableInBypass: !1,
    classifierRouted: !1,
    autoModeDeny: !1,
    hostPersonOnly: !0,
    localProjectionOnly: !1,
    servedUnplaceable: !1,
  },
  ...{},
  ...{},
};
var tw = [
  "auto_mode_no_check_in_session",
  "auto_mode_stop_no_check_in_session",
  "auto_mode_stop_no_result_for_calls",
  "auto_mode_stop_no_verdict",
  "auto_mode_reissue_asked",
];
var nw = ["workflow_first_run"],
  rK = [
    "classifier_transcript_too_long",
    "outside_reads_blocked",
    "memory_paused",
    "call_got_no_result",
    "not_connected",
    "save_held_by_check",
    "no_check_on_route",
    ...tw,
    ...nw,
  ];
var HE = [
  "auto",
  "iterm2",
  "terminal_bell",
  "iterm2_with_bell",
  "kitty",
  "ghostty",
  "notifications_disabled",
];
var FE = ["normal", "vim"];
var pl = ["claudeai", "console", "gateway"],
  zE = ["auto", "12-hour", "24-hour", "24-hour-utc"],
  ji = ["auto", "tmux", "iterm2", "in-process"],
  ow = ["dark", "light", "light-daltonized", "dark-daltonized", "light-ansi", "dark-ansi"],
  BE = ["auto", ...ow],
  jE = ["auto", "alwaysAsk", "disabled"],
  GE = 1e5,
  $E = 1e4;
import * as WE from "zod/v4";
import * as mo from "zod/v4/core";
var rw = mo.$ZodType,
  sw = WE.ZodType,
  gu = mo.$constructor("ZodDeferredOptional", (f, M) => {
    (rw.init(f, M),
      sw.init(f, M),
      (f._zod.optin = "optional"),
      (f._zod.optout = "optional"),
      Object.defineProperty(f._zod, "innerType", { get: M.built, configurable: !0 }),
      (f._zod.processJSONSchema = (F, W, K) => {
        let V = M.getter();
        (mo.process(V, F, K), (F.seen.get(f).ref = V));
      }),
      mo.util.defineLazy(f._zod, "values", () => {
        let F = M.getter()._zod.values;
        return F ? new Set([...F, void 0]) : void 0;
      }),
      mo.util.defineLazy(f._zod, "pattern", () => {
        let F = M.getter()._zod.pattern;
        return F ? new RegExp(`^(${mo.util.cleanRegex(F.source)})?$`) : void 0;
      }),
      mo.util.defineLazy(f._zod, "propValues", () => M.getter()._zod.propValues),
      (f._zod.parse = (F, W) => {
        if (F.value === void 0) return F;
        return M.getter()._zod.run(F, W);
      }),
      (f.unwrap = M.getter));
  });
function oo(f) {
  let M;
  return new gu({
    type: "lazy",
    getter: () => {
      if (M === void 0) {
        let W = f();
        if (W._zod.optin !== void 0)
          throw Error(
            "deferredOptional(): the schema the build callback returned already handles a missing key itself (.optional(), .catch(), .default(), .prefault(), z.preprocess(), or a union or wrapper holding one). Return the plain schema and let deferredOptional() make it optional, or use that schema with .optional() without deferring it.",
          );
        M = W;
      }
      return M;
    },
    built: () => M,
  });
}
function KE(f) {
  let M = f.replace(/[^a-zA-Z0-9_-]/g, "_");
  if (f.startsWith("claude.ai ")) M = M.replace(/_+/g, "_").replace(/^_|_$/g, "");
  return M;
}
var zs = "mcp__";
function Gi(f) {
  if (!f.startsWith(zs)) return null;
  let M = f.indexOf("__", zs.length);
  if (M === -1) {
    let F = f.slice(zs.length);
    return F ? { serverName: F, toolName: void 0 } : null;
  }
  if (M === zs.length) return null;
  return { serverName: f.slice(zs.length, M), toolName: f.slice(M + 2) };
}
function VE(f) {
  return `${zs}${KE(f)}__`;
}
function YE(f) {
  return Gi(`${VE(f)}t`) === null;
}
function JE(f) {
  return f in Object.prototype && YE(f);
}
var fl =
  "server names may only contain letters, numbers, hyphens and underscores, and may not be constructor, prototype, __proto__, __defineGetter__, __defineSetter__, __lookupGetter__ or __lookupSetter__";
function gl(f) {
  return /^[A-Za-z0-9_-]+$/.test(f) && !JE(f) && f !== "constructor" && f !== "prototype";
}
function ml(f, M) {
  if (f === void 0) return;
  if (f === null || typeof f !== "object" || Array.isArray(f)) {
    M("", il);
    return;
  }
  let F = Object.create(null);
  for (let [W, K] of Object.entries(f)) {
    if (!gl(W)) {
      M("<invalid name>", fl);
      continue;
    }
    let V = al().safeParse(K);
    if (V.success) {
      F[W] = V.data;
      continue;
    }
    let Y = V.error.issues[0];
    M(W, Y ? [Y.path.join("."), Y.message].filter(Boolean).join(": ") : "failed validation");
  }
  return F;
}
var Gr = ["low", "medium", "high", "xhigh", "max"];
var Eo = /^(?:Read|Edit)\((?:\.\/)?!/;
var Mn = r(() => [
    { path: ["allowManagedPermissionRulesOnly"], restrictive: !0 },
    { path: ["allowManagedHooksOnly"], restrictive: !0 },
    { path: ["allowManagedMcpServersOnly"], restrictive: !0 },
    { path: ["enforceAvailableModels"], restrictive: !0 },
    { path: ["disableAllHooks"], restrictive: !0 },
    { path: ["disableClaudeAiConnectors"], restrictive: !0 },
    { path: ["disableLocalMcpServers"], restrictive: !0 },
    { path: ["disableCommandPluginSources"], restrictive: !0 },
    { path: ["disableSideloadFlags"], restrictive: !0 },
    { path: ["disableSkillShellExecution"], restrictive: !0 },
    { path: ["disableWindowsBashCommandSplit"], restrictive: !0 },
    { path: ["disableRemoteControl"], restrictive: !0 },
    { path: ["disableAgentView"], restrictive: !0 },
    { path: ["disableWorkflows"], restrictive: !0 },
    { path: ["disableArtifact"], restrictive: !0 },
    { path: ["disableBundledSkills"], restrictive: !0 },
    ...[],
    ...[],
    { path: ["fastModePerSessionOptIn"], restrictive: !0 },
    { path: ["isolatePeerMachines"], restrictive: !0 },
    { path: ["strictPluginOnlyCustomization"], restrictive: !0 },
    { path: ["disableAutoMode"], restrictive: "disable" },
    { path: ["disableDeepLinkRegistration"], restrictive: "disable" },
    { path: ["permissions", "disableBypassPermissionsMode"], restrictive: "disable" },
    { path: ["permissions", "disableAutoMode"], restrictive: "disable" },
    { path: ["permissions", "blockReadsOutsideWorkingDirectories"], restrictive: !0 },
    { path: ["permissions", "blockWritesOutsideWorkingDirectories"], restrictive: !0 },
    { path: ["permissions", "denyInsteadOfPrompting"], restrictive: !0 },
    { path: ["autoMode", "classifyAllShell"], restrictive: !0 },
    ...[],
    { path: ["worktree", "bgIsolation"], restrictive: "worktree" },
    { path: ["enableArtifact"], restrictive: !1 },
    { path: ["enableWorkflows"], restrictive: !1 },
    { path: ["syncClaudeAiSkills"], restrictive: !1 },
    { path: ["syncClaudeAiPlugins"], restrictive: !1 },
    { path: ["useAutoModeDuringPlan"], restrictive: !1 },
    { path: ["skipDangerousModePermissionPrompt"], restrictive: !1 },
    { path: ["skipAutoPermissionPrompt"], restrictive: !1 },
    { path: ["enableAllProjectMcpServers"], restrictive: !1 },
    { path: ["channelsEnabled"], restrictive: !1 },
    ...[],
    { path: ["skipWebFetchPreflight"], restrictive: !1 },
    { path: ["permissions", "webFetchAllowRulesSkipAsk"], restrictive: !1 },
    { path: ["skipWorkflowUsageWarning"], restrictive: !1 },
    { path: ["autoUploadSessions"], restrictive: !1 },
    { path: ["fileCheckpointingEnabled"], restrictive: !1 },
    { path: ["remoteControlAtStartup"], restrictive: !1 },
    { path: ["remoteMessageReceipts"], restrictive: ["off", "on"] },
    { path: ["remoteTools", "allowUnattendedServing"], restrictive: !1 },
    { path: ["remoteTools", "allowWithoutSandbox"], restrictive: !1 },
    { path: ["autoContinueAtUsageLimit"], restrictive: !1 },
    { path: ["responseComparisonEnabled"], restrictive: !1 },
    ...[],
    ...[],
    { path: ["attribution", "sessionUrl"], restrictive: !1 },
    { path: ["crossSessionInbound"], restrictive: ["refuse", "hold"] },
    { path: ["remoteControl", "shareHostProfile"], restrictive: ["off", "basic"] },
    { path: ["modelProposedGoals"], restrictive: ["disabled", "alwaysAsk"] },
    { path: ["maxEffortLevel"], restrictive: Gr },
    { path: ["feedbackDrafts"], restrictive: "off" },
    { path: ["availableModelsMatch"], restrictive: "exact" },
    { path: ["askUserQuestionTimeout"], restrictive: "never" },
    { path: ["dialogExpiry"], restrictive: "never" },
    { path: ["sandbox", "enabled"], restrictive: !0 },
    { path: ["sandbox", "failIfUnavailable"], restrictive: !0 },
    { path: ["sandbox", "autoAllowBashIfSandboxed"], restrictive: !1 },
    { path: ["sandbox", "allowUnsandboxedCommands"], restrictive: !1 },
    { path: ["sandbox", "enableWeakerNestedSandbox"], restrictive: !1 },
    { path: ["sandbox", "enableWeakerNetworkIsolation"], restrictive: !1 },
    { path: ["sandbox", "allowAppleEvents"], restrictive: !1 },
    { path: ["sandbox", "limits"], restrictive: "all" },
    { path: ["sandbox", "allowNestedUserNamespaces"], restrictive: !1 },
    { path: ["sandbox", "allowNewRepositories"], restrictive: !1 },
    { path: ["sandbox", "allowManagedExcludedCommandsOnly"], restrictive: !0 },
    { path: ["sandbox", "network", "allowManagedDomainsOnly"], restrictive: !0 },
    { path: ["sandbox", "network", "strictAllowlist"], restrictive: !0 },
    { path: ["sandbox", "network", "allowAllUnixSockets"], restrictive: !1 },
    { path: ["sandbox", "network", "allowLocalBinding"], restrictive: !1 },
    { path: ["sandbox", "windows", "backend"], restrictive: "sandboxuser" },
    { path: ["sandbox", "filesystem", "allowManagedReadPathsOnly"], restrictive: !0 },
    { path: ["sandbox", "network", "covers"], restrictive: "everything" },
    { path: ["sandbox", "filesystem", "disabled"], restrictive: !1 },
    { path: ["sandbox", "credentials", "preset"], restrictive: "standard" },
    { path: ["sandbox", "credentials", "allowPlaintextInject"], restrictive: !1 },
    { path: ["sandbox", "credentials", "sigv4", "streaming"], restrictive: "deny" },
    { path: ["sandbox", "credentials", "sigv4", "presigned"], restrictive: "deny" },
    { path: ["sandbox", "credentials", "sigv4", "sigv4a"], restrictive: "deny" },
    { path: ["isolation", "required"], restrictive: !0 },
    { path: ["isolation", "persistHome"], restrictive: !1 },
  ]),
  vK = r(() => new Set([]));
function so(f) {
  return Array.isArray(f) ? f : [f];
}
function Tt(f, M) {
  let F = f;
  for (let W of M) {
    if (!D(F)) return;
    F = F[W];
  }
  return F;
}
function nn(f, M, F) {
  let W = [f],
    K = f;
  for (let Y of M.slice(0, -1)) {
    let q = { ...K[Y] };
    ((K[Y] = q), (K = q), W.push(K));
  }
  let V = M.at(-1);
  if (F !== void 0) {
    K[V] = F;
    return;
  }
  delete K[V];
  for (let Y = W.length - 1; Y > 0; Y--) {
    if (Object.keys(J(W, Y)).length > 0) break;
    delete W[Y - 1][M[Y - 1]];
  }
}
function vo(f, M) {
  let F = Tt(M, f.path);
  return f.normalize === void 0 ? F : f.normalize(F);
}
import * as Wi from "zod/v4";
import * as XE from "zod/v4";
function ar(f) {
  return f === "true" ? !0 : f === "false" ? !1 : f;
}
var _l = ["aspell", "hunspell", "ispell"];
import * as yn from "zod/v4";
var iw = ["autoMode", "deepLink", "voice", "briefView", "screenReader"],
  aw = {},
  _u = {
    autoMode: {
      buildGate: () => !0,
      shape: () => ({
        skipAutoPermissionPrompt: yn.boolean().optional(),
        useAutoModeDuringPlan: yn.boolean().optional(),
        autoMode: yn
          .object({
            allow: yn.array(yn.string()).optional(),
            soft_deny: yn.array(yn.string()).optional(),
            hard_deny: yn.array(yn.string()).optional(),
            ...!1,
            ...{},
            environment: yn.array(yn.string()).optional(),
            classifyAllShell: yn.boolean().optional(),
            holdsAdministratorDenyRules: yn
              .boolean()
              .optional()
              .catch(void 0),
          })
          .optional(),
      }),
      permissionModes: () => [],
    },
    deepLink: {
      buildGate: () => !0,
      shape: () => ({ disableDeepLinkRegistration: yn.enum(["disable"]).optional() }),
    },
    voice: { buildGate: () => !0, shape: () => ({ voiceEnabled: yn.boolean().optional() }) },
    briefView: {
      buildGate: () => !0,
      shape: () => ({ defaultView: yn.enum(["chat", "transcript"]).optional() }),
    },
    screenReader: { buildGate: () => !1, shape: () => aw },
  };
function Bs() {
  return iw.filter((f) => _u[f].buildGate());
}
function ZE(f) {
  let M = {};
  for (let F of f) M = { ...M, ..._u[F].shape() };
  return M;
}
function Eu(f) {
  let M = [];
  for (let F of f) M.push(...(_u[F].permissionModes?.() ?? []));
  return M;
}
import * as hl from "zod/v4";
var GK = new RegExp("\x00ESCAPED_STAR\x00|\x00ESCAPED_BACKSLASH\x00", "g");
function qE(f) {
  return f.match(/^(.+):\*$/)?.[1] ?? null;
}
function QE(f) {
  let M = f.trimEnd();
  if (!M.endsWith("*")) return !1;
  let F = 0,
    W = M.length - 2;
  while (W >= 0 && M[W] === "\\") (F++, W--);
  return F % 2 === 0;
}
var El = {
  filePatternTools: ["Read", "Write", "Edit", "Glob", "NotebookRead", "NotebookEdit", "Cd"],
  bashPrefixTools: ["Bash"],
  customValidation: {
    WebSearch: (f) => {
      if (f.includes("*") || f.includes("?"))
        return {
          valid: !1,
          error: "WebSearch does not support wildcards",
          suggestion: "Use exact search terms without * or ?",
          examples: ["WebSearch(claude ai)", "WebSearch(typescript tutorial)"],
        };
      return { valid: !0 };
    },
    WebFetch: (f) => {
      if (f.includes("://") || f.startsWith("http"))
        return {
          valid: !1,
          error: "WebFetch permissions use domain format, not URLs",
          suggestion: 'Use "domain:hostname" format',
          examples: ["WebFetch(domain:example.com)", "WebFetch(domain:github.com)"],
        };
      if (!f.startsWith("domain:"))
        return {
          valid: !1,
          error: 'WebFetch permissions must use "domain:" prefix',
          suggestion: 'Use "domain:hostname" format',
          examples: ["WebFetch(domain:example.com)", "WebFetch(domain:*.google.com)"],
        };
      return { valid: !0 };
    },
  },
};
function Su(f) {
  return El.filePatternTools.includes(f);
}
function eS(f) {
  return El.bashPrefixTools.includes(f);
}
function tS(f) {
  return Object.hasOwn(El.customValidation, f) ? El.customValidation[f] : void 0;
}
function rS(f, M) {
  let F = 0,
    W = M - 1;
  while (W >= 0 && f[W] === "\\") (F++, W--);
  return F % 2 !== 0;
}
function nS(f, M) {
  let F = 0;
  for (let W = 0; W < f.length; W++) if (f[W] === M && !rS(f, W)) F++;
  return F;
}
var lw = /(?:^|[^\\])\\[()]/,
  dw = /^\s*(?!https?:\/\/|[a-z]:\\)[\w.-]+\s*:\s*\S/i;
function cw(f) {
  return lw.test(f) && nS(f, "(") !== nS(f, ")");
}
var uw = /^(?:[|&;<>]|\d+[<>])/;
function sS(f) {
  return uw.test(f);
}
function Sl(f) {
  for (let M = 0; M < f.length; M++) if (f[M] === "*" && !rS(f, M)) return !0;
  return !1;
}
function pw(f) {
  if (f.endsWith(":*")) return;
  let M = f.trim().split(/\s+/).filter(Boolean),
    F = M[0];
  if (M.length < 3 || F === void 0 || Sl(F)) return;
  let W = !1;
  for (let K of M.slice(1)) {
    if (sS(K)) return;
    if (Sl(K)) {
      W = !0;
      continue;
    }
    if (K.startsWith("-")) continue;
    return W ? F : void 0;
  }
  return;
}
function fw(f) {
  if (f.endsWith(":*")) return;
  let M = f.trim().split(/\s+/).filter(Boolean),
    F = M.findIndex((K) => !/^[A-Za-z_]\w*\+?=/.test(K)),
    W = M[F] ?? "";
  return !sS(W) && M.slice(0, F).some(Sl) ? /^[^*]+/.exec(W)?.[0] : void 0;
}
function oS(f) {
  if (!_i(f)) return null;
  let M = Gi(f);
  if (M && !_i(M.serverName)) return null;
  return {
    valid: !1,
    error: `Wildcard tool name "${f}" is not supported in allow rules`,
    suggestion:
      "An allow pattern must name the scope it widens — globs are permitted only in the tool position after a literal mcp__<server>__ prefix. Deny and ask rules accept wildcards anywhere",
    examples: ["mcp__puppeteer__*", "mcp__github__get_*"],
  };
}
function hu(f, M) {
  if (!f || f.trim() === "") return { valid: !1, error: "Permission rule cannot be empty" };
  let F = Si(f);
  if (F.kind === "malformed")
    return {
      valid: !1,
      error: "Malformed Tool(content) rule",
      suggestion:
        'Rules take the form Tool or Tool(content) and must end at the closing ")"; parentheses inside the content are literal',
    };
  if (F.kind === "call" && F.rawContent === "") {
    if (!F.toolName)
      return {
        valid: !1,
        error: "Empty parentheses with no tool name",
        suggestion: "Specify a tool name before the parentheses",
      };
    return {
      valid: !1,
      error: "Empty parentheses",
      suggestion: `Either specify a pattern or use just "${F.toolName}" without parentheses`,
      examples: [`${F.toolName}`, `${F.toolName}(some-pattern)`],
    };
  }
  let W = Ta(f),
    K = Gi(W.toolName);
  if (K) {
    let q = M !== "allow" && Boolean(K.toolName) && !_i(W.toolName),
      ee = q && dw.test(W.ruleContent ?? "");
    if (F.kind === "call" && !ee) {
      if (q)
        return {
          valid: !1,
          error: "The parentheses need a parameter and a value, as in mcp__server__tool(param:value)",
          suggestion: "To match every call, remove the parentheses",
        };
      let ae = K.toolName && !_i(K.toolName) ? `${W.toolName}__*` : void 0;
      return {
        valid: !1,
        error:
          "Parentheses in an MCP rule work only in deny and ask rules on one tool, as in mcp__server__tool(param:value)",
        suggestion:
          ae === void 0
            ? `Use "${W.toolName}" without parentheses, or use "mcp__${K.serverName}__*" for all tools`
            : `Use "${W.toolName}" without parentheses. For all tools of a server, use "mcp__${K.serverName}__*" for the server "${K.serverName}", or "${ae}" for a server named "${K.serverName}__${K.toolName}"`,
        examples: [
          `mcp__${K.serverName}`,
          `mcp__${K.serverName}__*`,
          K.toolName && K.toolName !== "*" ? `mcp__${K.serverName}__${K.toolName}` : void 0,
          ae,
        ].filter(Boolean),
      };
    }
    if (M === "allow") {
      let ae = oS(W.toolName);
      if (ae) return ae;
    }
    if (!ee) return { valid: !0 };
  }
  if (!W.toolName || W.toolName.length === 0) return { valid: !1, error: "Tool name cannot be empty" };
  if (M === "allow") {
    let q = oS(W.toolName);
    if (q) return q;
  }
  if (!W.toolName.includes("_") && W.toolName[0] !== W.toolName[0]?.toUpperCase())
    return {
      valid: !1,
      error: "Tool names must start with uppercase",
      suggestion: yr.some((q) => q === zt(f))
        ? `Use "${zt(f)}"`
        : "Use a rule like Bash(ls *) or Edit(src/**)",
    };
  if (F.kind === "call" && cw(F.rawContent)) {
    let q = Su(W.toolName);
    return {
      valid: !1,
      error: 'Ambiguous "\\(" or "\\)" beside an unescaped parenthesis',
      suggestion: q
        ? "Write a Windows path with forward slashes, or spell a literal parenthesis as [(] or [)]"
        : 'Double a backslash that is a path separator ("\\\\("), and escape literal parentheses in pairs',
      examples: q
        ? [`${W.toolName}(C:/Projects/(drafts)/**)`, `${W.toolName}(C:\\Projects\\[(]drafts)\\**)`]
        : [`${W.toolName}(${K ? "path:" : ""}C:\\tools\\\\(x86)\\run.exe *)`],
    };
  }
  let V = /^\s*([a-z]):\//i.exec(W.ruleContent ?? "")?.[1];
  if (K && V) {
    let q = `${zn(W)} reads ${V} as a parameter name, not a drive`;
    return {
      valid: !0,
      warning: `${q}. For a Windows path, put the parameter name first, as in (path:C:...). If ${V} is the parameter, add a space after the colon to clear this warning.`,
      securityNotice: `${q} · for a Windows path, put the parameter name first`,
    };
  }
  let Y = tS(W.toolName);
  if (Y && W.ruleContent !== void 0) {
    let q = Y(W.ruleContent);
    if (!q.valid) return q;
  }
  if (eS(W.toolName) && W.ruleContent !== void 0) {
    let q = W.ruleContent;
    if (q === ":*")
      return {
        valid: !1,
        error: "Prefix cannot be empty before :*",
        suggestion: "Specify a command prefix before :*",
        examples: ["Bash(npm *)", "Bash(git *)"],
      };
    if (M === "allow") {
      let ae = fw(q);
      if (ae !== void 0)
        return {
          valid: !0,
          warning: `${zn(W)} has a * in a variable's value. A * also matches spaces, so this rule can also approve a different command that has ${ae} later in the line, without a prompt. Give the variable an exact value instead.`,
          securityNotice: `${zn(W)} allows any command at the * in its value · use an exact value`,
        };
      let ue = pw(q);
      if (ue !== void 0) {
        let me = ue === "git",
          _e = me ? " For git, options such as -c and --exec-path can run arbitrary commands." : "",
          Ce = me ? " (for example Bash(git status *))" : "";
        return {
          valid: !0,
          warning: `${zn(W)} has a wildcard before the rest of the command, so it also matches any options inserted at that position and approves them without a prompt.${_e} Replace that * with the exact value you mean, or only use * after the subcommand${Ce}.`,
          securityNotice: `${zn(W)} allows any option at its * · use an exact value`,
        };
      }
    }
    let ee = qE(q)?.trimEnd();
    if (ee !== void 0) {
      if (Sl(ee)) {
        let ae = QE(ee),
          ue = ae
            ? "matches only commands containing a literal * at that position"
            : "will likely never match",
          me = ae ? ee : `${ee}*`,
          _e =
            M === "allow"
              ? " Replace that * with the exact value you mean."
              : me.endsWith(":*")
                ? ""
                : ` Use ${zn({ toolName: W.toolName, ruleContent: me })} for wildcard matching.`;
        return {
          valid: !0,
          warning: `${zn(W)} mixes * with the trailing :* prefix syntax, so it is matched as a literal prefix (the * is not expanded) and ${ue}.${_e}`,
          ...(M !== "allow" && {
            securityNotice: `${zn(W)} reads its * literally${me.endsWith(":*") ? "" : ` · use ${zn({ toolName: W.toolName, ruleContent: me })}`}`,
          }),
        };
      }
    } else if (q.includes(":*") && !q.endsWith(":*")) {
      let ae =
        M === "allow"
          ? "Replace that :* with the exact value you mean."
          : "It already matches as a * wildcard; moving :* to the end would make it a literal prefix and change which commands match.";
      return {
        valid: !0,
        warning: `${zn(W)} has a :* that is not at the end, so it is matched as a * wildcard (the : is literal), not as the trailing :* prefix syntax. ${ae}`,
        ...(M === "allow" && {
          securityNotice: `${zn(W)} reads its :* as a wildcard · use an exact value`,
        }),
      };
    }
  }
  if (Su(W.toolName) && W.ruleContent !== void 0) {
    if (W.ruleContent.includes(":*"))
      return {
        valid: !1,
        error: 'The ":*" syntax is only for Bash prefix rules',
        suggestion: 'Use glob patterns like "*" or "**" for file matching',
        examples: [
          `${W.toolName}(*.ts) - matches .ts files`,
          `${W.toolName}(src/**) - matches all files in src`,
          `${W.toolName}(**/*.test.ts) - matches test files`,
        ],
      };
  }
  if (W.ruleContent !== void 0) {
    let q =
      W.toolName === "Write" || W.toolName === "NotebookEdit" || W.toolName === "MultiEdit"
        ? "Edit"
        : W.toolName === "Glob"
          ? "Read"
          : void 0;
    if (q !== void 0 && !W.ruleContent.includes(":*"))
      return {
        valid: !0,
        warning: `${zn(W)} is not matched by file permission checks — only ${q}(path) rules are. Use ${zn({ toolName: q, ruleContent: W.ruleContent })} instead (${q} rules cover all file-${q === "Edit" ? "editing" : "reading"} tools).`,
        ...(M !== "allow" && {
          securityNotice: `${zn(W)} never matches · use ${zn({ toolName: q, ruleContent: W.ruleContent })}`,
        }),
      };
  }
  if (
    (M === "deny" || M === "ask") &&
    (W.toolName === "Read" || W.toolName === "Edit") &&
    _w(W.ruleContent ?? "")
  ) {
    let q = zn(W);
    return { valid: !0, warning: `${q} ${gw}`, securityNotice: `${q} ${mw}` };
  }
  return { valid: !0 };
}
var gw =
    "reads its braces as part of one name, not as a list. If you meant a list, those paths are not covered: write one entry for each name.",
  mw = "reads its braces as one name, not a list · write one entry per name";
function _w(f) {
  return /\{[^{},]*,(?:[^{}]*[^{}\\])?\}/.test(f);
}
var yu = r(() => aS()),
  iS = r(() => aS("allow"));
function aS(f) {
  return hl.string().superRefine((M, F) => {
    let W = hu(M, f);
    if (!W.valid) {
      let K = W.error;
      if (W.suggestion) K += `. ${W.suggestion}`;
      if (W.examples && W.examples.length > 0) K += `. Examples: ${W.examples.join(", ")}`;
      F.addIssue({ code: hl.ZodIssueCode.custom, message: K, params: { received: M } });
    }
  });
}
A();
O();
var Yi = ["accept", "hold", "refuse"],
  Cl = ["off", "basic", "full"],
  bu = r(() => re.record(re.string(), re.coerce.string()));
function Ew(f) {
  return Ne(f)?.toLowerCase() ?? f;
}
function lS() {
  return re.string().transform(Ew).pipe(re.string());
}
function OS(f) {
  return re
    .object({
      allow: re.array(iS()).optional(),
      deny: re.array(yu()).optional(),
      ask: re.array(yu()).optional(),
      defaultMode: re.preprocess(fu, re.enum([...Bi, ...Eu(f)])).optional(),
      disableBypassPermissionsMode: re.enum(["disable"]).optional(),
      blockReadsOutsideWorkingDirectories: re.boolean().optional(),
      blockFileToolReadsOutsideWorkingDirectories: re.boolean().optional(),
      blockWritesOutsideWorkingDirectories: re.boolean().optional(),
      blockReadsExemptPaths: re
        .array(re.string().catch(""))
        .optional()
        .catch(void 0),
      workingDirectoriesAsGiven: re
        .array(re.string().catch(""))
        .optional()
        .catch(void 0),
      workingDirectoriesExclude: re
        .array(re.string().catch(""))
        .optional()
        .catch(void 0),
      disableAutoMode: re.enum(["disable"]).optional(),
      denyInsteadOfPrompting: re.boolean().optional(),
      webFetchAllowRulesSkipAsk: re.boolean().optional(),
      additionalDirectories: re.array(re.string()).optional(),
    })
    .passthrough();
}
var FV = r(() => OS(Bs())),
  Sw = r(() => re.union([re.string(), re.object({}).passthrough()])),
  hw = r(() =>
    re.preprocess(
      (f) =>
        Array.isArray(f)
          ? f.filter((M) => typeof M === "string" || (!!M && typeof M === "object" && !Array.isArray(M)))
          : [],
      re.array(Sw()),
    ),
  ),
  Tu = r(() =>
    re.object({
      source: Hs(),
      installLocation: re.string().optional(),
      autoUpdate: re.boolean().optional(),
      pluginDigests: re
        .record(re.string(), re.array(re.string()).catch([]))
        .optional()
        .catch(void 0)
        .meta({ deprecated: !0 }),
    }),
  ),
  Pu = r(() => {
    let f = () => re.number().min(0).max($E),
      M = re.object({ input: f(), output: f(), cacheRead: f() });
    return M.extend({
      cacheWrite5m: f().optional(),
      cacheWrite1h: f().optional(),
      cacheWrite: f().optional(),
      longPrompt: M.extend({
        abovePromptTokens: re.number().int().positive(),
        cacheWrite5m: f(),
        cacheWrite1h: f(),
      }).optional(),
    }).refine((F) => yw(F) !== void 0, {
      message:
        "set cacheWrite5m and cacheWrite1h, or cacheWrite as the price for whichever of them is not set",
    });
  });
function yw(f) {
  let M = f.cacheWrite5m ?? f.cacheWrite,
    F = f.cacheWrite1h ?? f.cacheWrite;
  return M === void 0 || F === void 0 ? void 0 : { cache_write_5m: M, cache_write_1h: F };
}
var Iu = r(() => re.number().gt(0).lte(10).optional()),
  wu = r(() =>
    re.object({
      model: re.string(),
      label: re.string().optional(),
      description: re.string().optional(),
      behavesAs: re.string().optional(),
    }),
  ),
  bl = r(() =>
    re
      .object({
        serverName: re
          .string()
          .regex(
            /^[a-zA-Z0-9_-]+$/,
            "Server name can only contain letters, numbers, hyphens, and underscores",
          )
          .optional(),
        serverCommand: re
          .array(re.string())
          .min(1, "Server command must have at least one element (the command)")
          .optional(),
        serverUrl: re.string().optional(),
      })
      .refine(
        (f) =>
          Oe([f.serverName !== void 0, f.serverCommand !== void 0, f.serverUrl !== void 0], Boolean) ===
          1,
        { message: 'Entry must have exactly one of "serverName", "serverCommand", or "serverUrl"' },
      ),
  ),
  Tl = r(() =>
    re
      .object({
        serverName: re
          .string()
          .min(1, "Server name must be non-empty")
          .refine((f) => f.trim().length > 0, { message: "Server name must not be whitespace-only" })
          .refine((f) => f === f.trim(), {
            message:
              "Server name has leading or trailing whitespace and will never match (names are compared verbatim)",
          })
          .optional(),
        serverCommand: re
          .array(re.string())
          .min(1, "Server command must have at least one element (the command)")
          .optional(),
        serverUrl: re.string().optional(),
      })
      .refine(
        (f) =>
          Oe([f.serverName !== void 0, f.serverCommand !== void 0, f.serverUrl !== void 0], Boolean) ===
          1,
        { message: 'Entry must have exactly one of "serverName", "serverCommand", or "serverUrl"' },
      ),
  ),
  RS = r(() => re.object({ marketplace: re.string(), plugin: re.string() })),
  Ow = r(() =>
    re.preprocess((f) => {
      if (typeof f !== "string" || !dl().safeParse(f).success) return f;
      let M = f.indexOf("@");
      return { marketplace: f.slice(M + 1), plugin: f.slice(0, M) };
    }, RS()),
  ),
  Rw = /[\x00-\x1f\x7f-\x9f\u2028\u2029]|\p{DI}/u;
function Aw(f) {
  let M = f.replaceAll("/", "\\");
  if (He(M)) return !1;
  return /^\\{2}[^\\]/.test(M);
}
function Cw(f) {
  return le(f) || /^\/network\/servers(\/|$)/i.test(f) || Be(f);
}
function bw(f) {
  return /^\/(proc|dev\/(fd|stdin|stdout|stderr))(\/|$)/i.test(f);
}
function Tw(f, M, F = {}) {
  if (M === "win32") {
    let W = f.replaceAll("/", "\\");
    if (He(W)) return !1;
    let K = Aw(W);
    if (F.rejectUnc && K) return !1;
    if (F.rejectDriveRelative) {
      if (!/^[A-Za-z]:\\/.test(W) && !K && /^(\\|[A-Za-z]:)/.test(W)) return !1;
    }
    if (yS.normalize(W) !== W) return !1;
    let V = W.split("\\");
    if (V.some((q) => q === "." || q === "..")) return !1;
    if (V.some((q, ee) => /[. ]$/.test(q) || (q.includes(":") && !(ee === 0 && /^[A-Za-z]:$/.test(q)))))
      return !1;
    let Y = W.startsWith("\\\\") ? W.slice(2) : W;
    if (/\\{2}/.test(Y)) return !1;
    return !W.endsWith("\\") || /^([A-Za-z]:)?\\$/.test(W);
  }
  if (F.rejectNetworkRoot && Cw(f)) return !1;
  if (F.rejectMagicLinkRoot && bw(f)) return !1;
  if (hS.normalize(f) !== f) return !1;
  if (f.split("/").some((W) => W === "." || W === "..")) return !1;
  if (/\/{2}/.test(f)) return !1;
  return !f.endsWith("/") || f === "/";
}
var Pw = /\.(exe|ps1)$/i;
function Iw(f) {
  return /\.ps1$/i.test(f);
}
function ww(f) {
  return Iw(f) && /[[\]`*?]/.test(f);
}
var Nw =
    'a .ps1 path must not contain "[", "]", "`", "*", or "?" on Windows (PowerShell resolves them as wildcard syntax)',
  kw = () => re.string(),
  dr = (f) => re.preprocess((M) => (M === null ? void 0 : M), f.optional()).optional(),
  Dw = wt,
  dS = (f) =>
    re
      .number()
      .int()
      .min(f)
      .transform((M) => Math.min(M, Dw)),
  cS = ["path", "script", "defaultSettings"];
function AS(f) {
  if (!f || typeof f !== "object" || Array.isArray(f)) return !1;
  let M = f;
  return cS.some((F) => M[F] === null) && cS.every((F) => M[F] === null || M[F] === void 0);
}
var uS = 64,
  Rl = r(() =>
    re.object({
      path: kw(),
      timeoutMs: dr(dS(1000)),
      refreshIntervalMs: dr(re.union([re.literal(0), dS(60000)])),
    }),
  ),
  CS = () => re.enum(["replace", "merge"]);
function bS(f) {
  return f === "continue" || f === "refuse";
}
var Lw = () =>
    re.preprocess((f) => (f === void 0 || bS(f) ? f : "refuse"), re.enum(["continue", "refuse"])),
  vw = 5,
  xw = () =>
    re
      .number()
      .int()
      .min(0)
      .transform((f) => Math.min(f, vw)),
  Mw = (f) =>
    f === "windows"
      ? re.literal("pwsh", {
          message: "interpreter must be 'pwsh' on windows ('sh' is not supported there)",
        })
      : re.literal("sh", { message: "interpreter must be 'sh' on macos/linux/wsl" }),
  Uw = "exactly one of path/script must be configured",
  Hw = '"script" and "interpreter" must be configured together',
  Fw =
    "script must be ASCII-only on Windows (PowerShell decodes stdin with the console OEM code page); spell non-ASCII characters as escapes, e.g. [char]0x00E9",
  zw = (f) =>
    re
      .string({ message: "script must be a string" })
      .min(1, { message: "script must not be empty" })
      .max(65536, { message: "script must be at most 65536 characters" })
      .refine((M) => !M.includes("\x00"), { message: "script must not contain NUL bytes" })
      .refine((M) => $e(M), { message: "script must be valid UTF-8 (no lone surrogates)" })
      .refine((M) => f !== "windows" || !/[\u0080-\uffff]/.test(M), { message: Fw });
var In = ["macos", "linux", "windows", "wsl"];
function Nu(f) {
  return f === "wsl" ? ["wsl", "linux"] : [f];
}
function Bw(f) {
  return f === "windows" ? "win32" : "posix";
}
function jw(f) {
  return {
    rejectDriveRelative: f === "windows",
    rejectUnc: f === "windows",
    rejectNetworkRoot: f !== "windows",
    rejectMagicLinkRoot: f !== "windows",
    requireWin32ExecutableSuffix: f === "windows",
  };
}
function Gw(f) {
  let M = Bw(f),
    F = jw(f);
  return re
    .string()
    .max(1024, { message: "path must be at most 1024 characters" })
    .refine((W) => !Rw.test(W), {
      message:
        "path must not contain control, line/paragraph-separator, or invisible (default-ignorable) characters",
    })
    .refine((W) => (M === "win32" ? yS : hS).isAbsolute(W), { message: "path must be absolute" })
    .refine((W) => !(M === "win32" && F.requireWin32ExecutableSuffix) || Pw.test(W), {
      message: "path must end in .exe or .ps1 on Windows",
    })
    .refine((W) => M !== "win32" || !ww(W), { message: Nw })
    .refine((W) => Tw(W, M, F), {
      message:
        M === "win32"
          ? 'path must be in normalized form: no "." or ".." segments, no doubled or trailing separators, no component ending in "." or a space, no ":" outside the drive letter, no device-namespace (\\\\?\\) prefix, no drive-relative (\\dir or C:name) or UNC (\\\\server\\share) form'
          : 'path must be in normalized form: no "." or ".." segments, no doubled or trailing separators, and not under a network automount root (/net/<host>, /Network/Servers, or macOS /.vol /.file /.nofollow /.resolve) or a kernel magic-link root (/proc, /dev/fd)',
    });
}
var ku = [...In, "default"],
  Ou = [
    "path",
    "script",
    "interpreter",
    "outputBehavior",
    "onFailure",
    "retries",
    "timeoutMs",
    "refreshIntervalMs",
    "defaultSettings",
  ],
  Ol = ["managedSettings", "appendSystemPrompt"],
  Wo = r(() =>
    re.record(re.string(), re.unknown()).superRefine((f, M) => {
      for (let F of ["policyHelper", "policyHelpers"])
        if (f[F] !== void 0 && f[F] !== null)
          M.addIssue({
            code: "custom",
            message: `must not contain "${F}" — the default payload is applied as managed settings and cannot configure further policy helpers`,
          });
      for (let F of Ou)
        if (f[F] !== void 0 && f[F] !== null)
          M.addIssue({
            code: "custom",
            message: `must not contain "${F}" — a static payload is a managed-settings object, not a policyHelpers entry; entry fields (${Ou.join("/")}) belong on the per-OS entries (policyHelpers.${In.join("/")})`,
          });
      for (let F of Ol)
        if (f[F] !== void 0 && f[F] !== null)
          M.addIssue({
            code: "custom",
            message: `must not contain "${F}" — a static payload is the managedSettings SUBTREE, not the helper's stdout envelope; paste the object your helper emits UNDER "managedSettings", not the envelope around it`,
          });
      for (let F of ku)
        if (f[F] !== void 0 && f[F] !== null)
          M.addIssue({
            code: "custom",
            message: `must not contain "${F}" — a static payload is the VALUE of a policyHelpers key (a managed-settings object), never another policyHelpers map; don't paste the map or its "${F}" line inside the slot`,
          });
    }),
  ),
  $w =
    'Entry must carry "path" (a helper executable) or "script" + "interpreter" (an inline helper), and/or "defaultSettings" (a static settings payload)';
function Ww(f) {
  let { path: M, script: F, interpreter: W, defaultSettings: K } = f;
  if (M !== void 0 && F !== void 0) return Uw;
  if ((F === void 0) !== (W === void 0)) return Hw;
  if (M === void 0 && F === void 0 && K === void 0) return $w;
  return null;
}
function TS(f, M) {
  return Rl()
    .omit({ path: !0 })
    .extend({
      path: dr(Gw(f)),
      script: dr(zw(f)),
      interpreter: dr(Mw(f)),
      outputBehavior: dr(CS()),
      onFailure: dr(Lw()),
      retries: dr(xw()),
      defaultSettings: re.preprocess((F) => (F === null ? void 0 : F), M.optional()).optional(),
    })
    .check((F) => {
      if (F.issues.length > 0) return;
      let W = Ww(F.value);
      if (W !== null) F.issues.push({ code: "custom", message: W, input: F.value });
    });
}
var zV = r(() => TS("linux", Wo()));
function Ru(f, M = Wo()) {
  return f === "default" ? Wo() : TS(f, M);
}
var Du = r(() =>
    re.object(
      Object.fromEntries(
        ku.map((f) => [
          f,
          re
            .preprocess((M) => {
              if (M === null) return;
              if (f !== "default" && AS(M)) return;
              return M;
            }, Ru(f).optional())
            .optional(),
        ]),
      ),
    ),
  ),
  Gs = ["skills", "agents", "hooks", "mcp"];
function PS(f) {
  return re.preprocess(
    (M) => {
      if (!Array.isArray(M)) return M;
      let F = M.filter((W) => Gs.includes(W));
      if (F.length < M.length) f?.(M.length - F.length);
      return F;
    },
    re.union([re.boolean(), re.array(re.enum(Gs))]),
  );
}
function IS() {
  return re.union([re.array(re.string()), re.boolean(), re.undefined()]);
}
var pS = Object.freeze({ type: "invalid-entry-stripped" }),
  Kw = r(() =>
    re.union([
      re
        .object({
          type: re.literal("regex"),
          pattern: re.string(),
          url: re.string(),
          label: re.string().optional(),
        })
        .passthrough(),
      re.object({ type: re.string() }).passthrough(),
    ]),
  ),
  fS = () =>
    re
      .number()
      .int()
      .min(GE)
      .optional()
      .catch(void 0);
function wS(f, { strictPolicyHelperKeys: M = !1 } = {}) {
  function F(K) {
    return re.record(re.string(), Tu()).check((V) => {
      for (let [Y, q] of Object.entries(V.value))
        if (q.source.source === "settings" && q.source.name !== Y)
          V.issues.push({
            code: "custom",
            input: q.source.name,
            path: [Y, "source", "name"],
            message: `Settings-sourced marketplace name must match its ${K} key (got key "${Y}" but source.name "${q.source.name}")`,
          });
    });
  }
  let W = (K, V) =>
    M
      ? re.preprocess((Y) => {
          if (Y === null) return;
          return V ? V(Y) : Y;
        }, K)
      : K.catch(void 0);
  return {
    $schema: () => re.string().optional(),
    apiKeyHelper: () => re.string().optional(),
    customHeadersHelper: () => re.string().optional(),
    proxyAuthHelper: () => re.string().optional(),
    awsCredentialExport: () => re.string().optional(),
    awsAuthRefresh: () => re.string().optional(),
    gcpAuthRefresh: () => re.string().optional(),
    processWrapper: () => re.string().optional(),
    ...!1,
    policyHelper: () =>
      W(Rl().optional(), (K) =>
        K && typeof K === "object" && !Array.isArray(K) && K.path === null ? void 0 : K,
      ),
    policyHelpers: () => W(Du().optional()),
    fileSuggestion: () => re.object({ type: re.literal("command"), command: re.string() }).optional(),
    respectGitignore: () => re.boolean().optional(),
    breakReminder: () =>
      re
        .object({
          enabled: re.boolean().optional(),
          intervalMinutes: re.number().int().positive().optional(),
          breakThresholdMinutes: re.number().int().positive().optional(),
          message: re.string().optional(),
        })
        .optional(),
    quietHours: () =>
      re
        .object({
          enabled: re.boolean().optional(),
          start: re
            .string()
            .regex(/^([01]?\d|2[0-3]):[0-5]\d$/, 'Expected 24-hour local time "HH:MM" (e.g. "22:00")')
            .optional(),
          end: re
            .string()
            .regex(/^([01]?\d|2[0-3]):[0-5]\d$/, 'Expected 24-hour local time "HH:MM" (e.g. "07:00")')
            .optional(),
        })
        .optional(),
    cleanupPeriodDays: () => re.number().int().positive().optional(),
    desktopSessionCleanupPeriodDays: () => re.number().int().nonnegative().optional(),
    syncClaudeAiSkills: () => re.boolean().optional(),
    syncClaudeAiPlugins: () => re.boolean().optional(),
    skillListingMaxDescChars: () => re.number().int().positive().optional(),
    skillListingBudgetFraction: () => re.number().gt(0).lte(1).optional(),
    wslInheritsWindowsSettings: () => re.boolean().optional(),
    env: () => oo(() => bu()),
    attribution: () => {
      let K = re
        .object({
          commit: re.string().optional(),
          pr: re.string().optional(),
          sessionUrl: re.boolean().optional(),
          ...!1,
        })
        .passthrough();
      return re
        .union([re.boolean(), K], {
          error: (V) => {
            let Y = (V.errors ?? []).flat().filter((ee) => ee.path.length > 0);
            if (Y.length > 0)
              return Y.map(
                (ee) => `${ee.path.join(".")}: ${ee.message.replace(/^Invalid input: /, "")}`,
              ).join("; ");
            return `Expected false, true, or an object such as { "commit": "", "pr": "" }, but received ${Array.isArray(V.input) ? "array" : V.input === null ? "null" : typeof V.input}`;
          },
        })
        .transform((V) => {
          if (typeof V !== "boolean") return V;
          return V ? {} : { commit: "", pr: "", sessionUrl: !1 };
        })
        .pipe(K)
        .optional();
    },
    attributionProject: () => re.string().optional(),
    attributionProjectPolicy: () => re.object({ default: re.string().optional() }).optional(),
    includeCoAuthoredBy: () => re.boolean().optional().meta({ deprecated: !0 }),
    ...!1,
    ...!1,
    includeGitInstructions: () => re.boolean().optional(),
    permissions: () => oo(() => OS(f)),
    additionalDirectoryConfigRoots: () =>
      re
        .record(re.string(), re.string().catch(""))
        .optional()
        .catch(void 0),
    model: () => re.string().optional(),
    fallbackModel: () => re.array(re.string()).optional(),
    availableModels: () => re.array(re.string()).optional(),
    enforceAvailableModels: () => re.boolean().optional(),
    availableModelsMatch: () => re.enum(["prefix", "exact"]).optional(),
    deniedModels: () => re.array(re.string()).optional(),
    modelOverrides: () => re.record(re.string(), re.string()).optional(),
    modelPicker: () =>
      re.object({ options: re.array(wu()), replaceBuiltInOptions: re.boolean().optional() }).optional(),
    modelPricing: () =>
      re.object({ multiplier: Iu(), overrides: re.record(re.string(), Pu()).optional() }).optional(),
    modelCatalogUrl: () => re.string().optional(),
    modelCatalogPublicKey: () => re.string().optional(),
    enableAllProjectMcpServers: () => re.boolean().optional(),
    enabledMcpjsonServers: () => re.array(re.string()).optional(),
    disabledMcpjsonServers: () => re.array(re.string()).optional(),
    disableClaudeAiConnectors: () => re.boolean().optional(),
    skillOverrides: () =>
      re.record(re.string(), re.enum(["on", "name-only", "user-invocable-only", "off"])).optional(),
    disableBundledSkills: () => re.boolean().optional(),
    ...{},
    ...{},
    managedMcpServers: () =>
      oo(() => re.record(re.string().refine(gl, { error: fl }), al(), { error: il })),
    allowedMcpServers: () => oo(() => re.array(bl())),
    deniedMcpServers: () => oo(() => re.array(Tl())),
    hooks: () => oo(() => Qc()),
    worktree: () =>
      re
        .object({
          symlinkDirectories: re.array(re.string()).optional(),
          sparsePaths: re.array(re.string()).optional(),
          baseRef: re.enum(["fresh", "head"]).optional(),
          bgIsolation: re
            .enum(["worktree", "none"])
            .optional()
            .catch(void 0),
          location: re
            .string()
            .optional()
            .catch(void 0),
        })
        .optional(),
    disableAllHooks: () => re.boolean().optional(),
    disableReplyCheck: () => re.boolean().optional(),
    disableAgentView: () => re.boolean().optional(),
    ...{},
    disableRemoteControl: () => re.boolean().optional(),
    disableWorkflows: () => re.boolean().optional(),
    disableArtifact: () => re.boolean().optional().meta({ deprecated: !0 }),
    enableArtifact: () => re.boolean().optional(),
    enableWorkflows: () => re.boolean().optional(),
    workflowSizeGuideline: () => re.enum(["unrestricted", "small", "medium", "large"]).optional(),
    workflowKeywordTriggerEnabled: () => re.boolean().optional(),
    disableSkillShellExecution: () => re.boolean().optional(),
    disableWindowsBashCommandSplit: () => re.boolean().optional(),
    defaultShell: () => re.enum(["bash", "powershell"]).optional(),
    bashEditDiffEnabled: () => re.boolean().optional(),
    bashOutputMaxChars: () =>
      re
        .number()
        .int()
        .positive()
        .optional()
        .catch(void 0),
    taskOutputMaxChars: () =>
      re
        .number()
        .int()
        .positive()
        .optional()
        .catch(void 0)
        .meta({ deprecated: !0 }),
    respondToBashCommands: () => re.boolean().optional(),
    allowManagedHooksOnly: () => re.boolean().optional(),
    allowedHttpHookUrls: () => re.array(re.string()).optional(),
    httpHookAllowedEnvVars: () => re.array(re.string()).optional(),
    allowManagedPermissionRulesOnly: () => re.boolean().optional(),
    allowManagedMcpServersOnly: () => re.boolean().optional(),
    disableLocalMcpServers: () => re.boolean().optional(),
    desktopMcpServersListScope: () =>
      re
        .string()
        .optional()
        .catch("all")
        .meta({ default: void 0 }),
    allowAllClaudeAiMcps: () => re.boolean().optional(),
    allowClaudeInChromeWithManagedMcp: () => re.boolean().optional(),
    strictPluginOnlyCustomization: () =>
      PS()
        .optional()
        .catch(void 0),
    statusLine: () =>
      re
        .object({
          type: re.literal("command"),
          command: re.string(),
          padding: re.number().optional(),
          refreshInterval: re
            .number()
            .min(1)
            .optional()
            .catch(void 0),
          hideVimModeIndicator: re.boolean().optional(),
        })
        .optional(),
    prUrlTemplate: () => re.string().optional(),
    footerLinksRegexes: () =>
      re
        .array(Kw().catch(pS))
        .transform((K) => K.filter((V) => V !== pS))
        .optional()
        .catch(void 0),
    subagentStatusLine: () =>
      re
        .object({ type: re.literal("command"), command: re.string() })
        .optional()
        .catch(void 0)
        .meta({ deprecated: !0 }),
    enabledPlugins: () => re.record(re.string(), IS()).optional(),
    prependPlugins: () =>
      re
        .array(re.string())
        .optional()
        .catch(void 0),
    appendPlugins: () =>
      re
        .array(re.string())
        .optional()
        .catch(void 0),
    extraKnownMarketplaces: () => oo(() => F("extraKnownMarketplaces")),
    additionalMarketplaces: () => oo(() => F("additionalMarketplaces")),
    strictKnownMarketplaces: () => oo(() => re.array(ll())),
    allowedMarketplaces: () => oo(() => re.array(ll())),
    blockedMarketplaces: () => oo(() => re.array(du())),
    disableCommandPluginSources: () => re.boolean().optional(),
    ...!1,
    disableSideloadFlags: () => re.boolean().optional(),
    pluginSuggestionMarketplaces: () => re.array(re.string()).optional(),
    pluginRedirects: () =>
      re
        .record(re.string(), re.string())
        .optional()
        .catch(void 0),
    forceLoginMethod: () =>
      re
        .enum(pl)
        .optional()
        .catch(void 0),
    forceLoginGatewayUrl: () =>
      re
        .string()
        .min(1)
        .optional()
        .catch(void 0),
    gatewayInternalNetworks: () =>
      re
        .array(re.string())
        .optional()
        .catch([DS])
        .meta({ default: void 0 }),
    inferenceIdpOidc: () => re.unknown().optional(),
    parentSettingsBehavior: () => re.enum(["first-wins", "merge"]).optional(),
    managedSourcesBehavior: () => re.enum(["first-wins", "merge"]).optional(),
    forceLoginOrgUUID: () => re.union([lS(), re.array(lS())]).optional(),
    allowNestedModelAccessUnderForceLogin: () => re.boolean().optional(),
    allowedProviders: () =>
      re
        .preprocess((K) => (Array.isArray(K) ? K.filter(vt) : K), re.array(re.enum(It)))
        .optional()
        .catch(void 0),
    ...!1,
    ...{},
    forceRemoteSettingsRefresh: () => re.boolean().optional(),
    otelHeadersHelper: () => re.string().optional(),
    outputStyle: () => re.string().optional(),
    viewMode: () =>
      re
        .enum(["default", "verbose", "focus"])
        .optional()
        .catch(void 0),
    language: () => re.string().optional(),
    skipWebFetchPreflight: () => re.boolean().optional(),
    sandbox: () => oo(() => Ma()),
    ...!1,
    feedbackSurveyRate: () => re.number().min(0).max(1).optional(),
    feedbackDrafts: () => re.enum(["notify", "quiet", "off"]).optional().meta({ deprecated: !0 }),
    spinnerTipsEnabled: () => re.boolean().optional(),
    clawdFileProgressEnabled: () => re.boolean().optional(),
    keepAwakeWhileWorking: () => re.boolean().optional(),
    spinnerVerbs: () =>
      re.object({ mode: re.enum(["append", "replace"]), verbs: re.array(re.string()) }).optional(),
    spinnerTipsOverride: () =>
      re
        .object({
          excludeDefault: re
            .boolean()
            .optional()
            .catch(void 0),
          tips: hw().optional(),
          tipsFile: re
            .string()
            .optional()
            .catch(void 0),
          label: re
            .string()
            .optional()
            .catch(void 0),
        })
        .passthrough()
        .optional()
        .catch(void 0),
    syntaxHighlightingDisabled: () => re.boolean().optional(),
    maxProseWidth: () =>
      re
        .number()
        .int()
        .min(40)
        .optional()
        .catch(void 0),
    spellcheck: () =>
      re
        .object({
          enabled: re
            .boolean()
            .optional()
            .catch(void 0),
          checker: re
            .string()
            .optional()
            .catch(void 0)
            .describe(
              `Which spell checker to run: ${_l.map((K) => `"${K}"`).join(", ")}, or "auto" (default) for the first of those found on PATH`,
            ),
          language: re
            .string()
            .optional()
            .catch(void 0),
          color: re
            .string()
            .optional()
            .catch(void 0),
        })
        .passthrough()
        .optional()
        .catch(void 0)
        .describe(
          `Underline misspelled words in the prompt input as you type, using an installed ${_l.slice(0, -1).join(", ")} or ${_l.at(-1)} (off unless "enabled" is true; does nothing if none is installed). Read from user, flag and managed settings only (the whole block from the highest-precedence of those applies); ignored in project .claude/settings.json and .claude/settings.local.json.`,
        ),
    sessionTitleUpdatesEnabled: () => re.boolean().optional(),
    terminalTitleFromRename: () => re.boolean().optional(),
    promptCacheTtl: () =>
      re
        .enum(Mt)
        .optional()
        .catch(void 0),
    subagentPromptCacheTtl: () =>
      re
        .enum(Mt)
        .optional()
        .catch(void 0),
    alwaysThinkingEnabled: () => re.boolean().optional(),
    effortLevel: () =>
      re
        .enum(["low", "medium", "high", "xhigh"])
        .optional()
        .catch(void 0),
    lockedEffortLevel: () => re.enum(["low", "medium", "high", "xhigh"]).optional(),
    maxEffortLevel: () =>
      re
        .enum(Gr)
        .optional()
        .catch(void 0),
    modelSettings: () =>
      re
        .preprocess(
          (K) =>
            typeof K === "object" && K !== null && !Array.isArray(K)
              ? Z(K, (V, Y) => Object.hasOwn(Object.prototype, Y))
              : K,
          re.record(
            re.string(),
            re
              .object({
                effortLevel: re
                  .enum(["low", "medium", "high", "xhigh"])
                  .optional()
                  .catch(void 0),
                maxEffortLevel: re
                  .enum(Gr)
                  .optional()
                  .catch(void 0),
                autoCompactWindow: re.union([re.literal("auto"), fS()]),
              })
              .passthrough()
              .optional()
              .catch(void 0),
          ),
        )
        .optional()
        .catch(void 0),
    ...{},
    ultracode: () =>
      re
        .boolean()
        .optional()
        .catch(void 0),
    autoCompactWindow: () => fS(),
    ...!1,
    advisorModel: () => re.string().optional(),
    fastMode: () => re.boolean().optional(),
    fastModePerSessionOptIn: () => re.boolean().optional(),
    promptSuggestionEnabled: () => re.boolean().optional(),
    emojiCompletionEnabled: () => re.boolean().optional(),
    awaySummaryEnabled: () => re.boolean().optional(),
    responseComparisonEnabled: () => re.boolean().optional(),
    showClearContextOnPlanAccept: () => re.boolean().optional(),
    askUserQuestionTimeout: () =>
      re
        .enum(["60s", "5m", "10m", "never"])
        .optional()
        .catch(void 0),
    dialogExpiry: () =>
      re
        .enum(["60s", "5m", "10m", "never"])
        .optional()
        .catch(void 0),
    agent: () => re.string().optional(),
    modelProposedGoals: () =>
      re
        .enum(jE)
        .optional()
        .catch(void 0),
    companyAnnouncements: () => re.array(re.string()).optional(),
    pluginConfigs: () =>
      re
        .record(
          re.string(),
          re
            .object({
              mcpServers: re
                .record(
                  re.string(),
                  re.record(
                    re.string(),
                    re.union([re.string(), re.number(), re.boolean(), re.array(re.string())]),
                  ),
                )
                .optional(),
              options: re
                .record(
                  re.string(),
                  re.union([re.string(), re.number(), re.boolean(), re.array(re.string())]),
                )
                .optional(),
            })
            .or(re.undefined()),
        )
        .optional(),
    remote: () => re.object({ defaultEnvironmentId: re.string().optional() }).optional(),
    autoUpdatesChannel: () => re.enum(["latest", "stable", "rc"]).optional(),
    minimumVersion: () => re.string().optional(),
    requiredMinimumVersion: () => re.string().optional(),
    requiredMaximumVersion: () => re.string().optional(),
    downloadsMirrorUrl: () => re.string().optional(),
    plansDirectory: () => re.string().optional(),
    tui: () => re.enum(["default", "fullscreen"]).optional(),
    ...!1,
    voice: () =>
      re
        .object({
          enabled: re.boolean().optional(),
          mode: re.enum(["hold", "tap"]).optional(),
          autoSubmit: re.boolean().optional(),
        })
        .optional(),
    channelsEnabled: () => re.boolean().optional(),
    allowedChannelPlugins: () => re.array(RS()).optional(),
    prefersReducedMotion: () => re.boolean().optional(),
    timeFormat: () => re.union([re.enum(zE), re.string()]).optional(),
    timeZone: () => re.string().optional(),
    doneMeansMerged: () => re.boolean().optional(),
    totalTokensReminder: () =>
      re.enum(["off", "infinite", "fixed", "countdown", "padded-countdown"]).optional(),
    totalTokensReminderBudget: () => re.number().int().positive().optional(),
    totalTokensReminderAfterUserTurn: () => re.boolean().optional(),
    autoMemoryEnabled: () => re.boolean().optional(),
    autoMemoryDirectory: () => re.string().optional(),
    ...!1,
    autoDreamEnabled: () =>
      re
        .boolean()
        .optional()
        .describe(
          "Enable background memory consolidation (auto-dream). When set, overrides the server-side default.",
        ),
    showThinkingSummaries: () => re.boolean().optional(),
    skipDangerousModePermissionPrompt: () => re.boolean().optional(),
    skipWorkflowUsageWarning: () => re.boolean().optional(),
    disableAutoMode: () => re.enum(["disable"]).optional(),
    remoteTools: () =>
      re
        .object({
          allowUnattendedServing: re.boolean().optional(),
          chatTools: re.array(re.string()).optional(),
          allowWithoutSandbox: re.boolean().optional(),
        })
        .optional(),
    sshConfigs: () =>
      re
        .array(
          re.object({
            id: re.string(),
            name: re.string(),
            sshHost: re.string(),
            sshPort: re.number().int().optional(),
            sshIdentityFile: re.string().optional(),
            startDirectory: re.string().optional(),
          }),
        )
        .optional(),
    sshHostCommands: () => re.unknown().meta({ type: "array" }).optional(),
    claudeMd: () => re.string().optional(),
    claudeMdExcludes: () => re.array(re.string()).optional(),
    pluginTrustMessage: () => re.string().optional(),
    theme: () =>
      re
        .union([
          re.enum(BE),
          re
            .string()
            .startsWith("custom:")
            .transform((K) => K),
        ])
        .optional()
        .catch(void 0),
    editorMode: () =>
      re
        .enum(FE)
        .optional()
        .catch(void 0),
    keybindingFlavor: () =>
      re
        .enum(["classic", "readline"])
        .optional()
        .catch(void 0)
        .meta({ deprecated: !0 }),
    vimInsertModeRemaps: () =>
      re
        .record(re.string(), re.unknown())
        .optional()
        .catch(void 0),
    verbose: () => re.boolean().optional(),
    preferredNotifChannel: () =>
      re
        .enum(HE)
        .optional()
        .catch(void 0),
    autoCompactEnabled: () => re.boolean().optional(),
    precomputeCompactionEnabled: () => re.boolean().optional(),
    precomputeArmTokens: () =>
      re
        .number()
        .int()
        .positive()
        .optional()
        .catch(void 0),
    fiveHourStopPercent: () =>
      re
        .number()
        .int()
        .min(0)
        .max(100)
        .optional()
        .catch(void 0),
    autoCompactRaisedForLoad: () =>
      re
        .boolean()
        .optional()
        .catch(void 0),
    autoCompactOfferAnswer: () =>
      re
        .object({
          model: re.string().min(1).max(200),
          choice: re.enum(["accept", "keep", "undo"]),
          tokens: re.number().int().positive(),
          at: re.number().int().positive(),
        })
        .optional()
        .catch(void 0),
    idleCompaction: () => re.boolean().optional(),
    switchModelsOnFlag: () => re.boolean().optional(),
    autoContinueAtUsageLimit: () => re.boolean().optional(),
    autoScrollEnabled: () => re.boolean().optional(),
    wheelScrollAccelerationEnabled: () => re.boolean().optional(),
    fileCheckpointingEnabled: () => re.boolean().optional(),
    showTurnDuration: () => re.boolean().optional(),
    showMessageTimestamps: () => re.boolean().optional(),
    terminalProgressBarEnabled: () => re.boolean().optional(),
    todoFeatureEnabled: () => re.boolean().optional(),
    teammateMode: () =>
      re
        .enum(ji)
        .optional()
        .catch(void 0),
    remoteControlAtStartup: () => re.boolean().optional(),
    remoteControl: () =>
      re
        .object({
          shareHostProfile: re
            .enum(Cl)
            .optional()
            .catch(void 0),
        })
        .optional(),
    isolatePeerMachines: () => re.boolean().optional(),
    daemonColdStart: () => re.enum(["transient", "ask"]).optional(),
    crossSessionInbound: () =>
      re
        .enum(Yi)
        .optional()
        .catch(void 0),
    remoteMessageReceipts: () =>
      re
        .enum(["on", "always", "off"])
        .optional()
        .catch(void 0),
    autoUploadSessions: () => re.boolean().optional(),
    inputNeededNotifEnabled: () => re.boolean().optional(),
    agentPushNotifEnabled: () => re.boolean().optional(),
    ...Ze(ZE(f), (K) => () => K),
  };
}
function NS(f, M = {}) {
  let F = wS(f, M);
  return new vi(F).whole();
}
var Vw = new Set(),
  Yw = new Set(),
  Ji = r(() => new vi(wS(Bs()), Vw)),
  BV = r(() => Ji().whole());
function Xi(f) {
  return Ji().forDocument(f);
}
function Lu(f) {
  return Ji().has(f);
}
var gS = Object.freeze({ serverName: "invalid-entry-stripped" });
function kS(f) {
  for (let M of f) {
    let F = M.path.length > 0 ? `${M.path.map(String).join(".")}: ` : "";
    if (M.code === "invalid_union") {
      for (let W of M.errors) {
        let K = kS(W);
        if (K !== null) return `${F}${K}`;
      }
      if ("note" in M && typeof M.note === "string" && M.note !== "") return `${F}${M.note}`;
    }
    if (M.message !== "") return `${F}${M.message}`;
  }
  return null;
}
var vu = r(() => {
    let f = Ji();
    return Mn().flatMap(({ path: M, restrictive: F }) => {
      if (
        M.length !== 1 ||
        M[0] === "strictPluginOnlyCustomization" ||
        M[0] === "disableAllHooks" ||
        (typeof F !== "boolean" && typeof F !== "string")
      )
        return [];
      let W = M[0],
        K = f.field(W);
      if (K === void 0 || K instanceof re.ZodCatch) return [];
      return [{ key: W, restrictive: F, field: K }];
    });
  }),
  Pl = r(() => [
    "strictKnownMarketplaces",
    "blockedMarketplaces",
    "strictPluginOnlyCustomization",
    ...vu().map((f) => f.key),
  ]),
  xo = ["managedSourcesBehavior", "wslInheritsWindowsSettings"];
function Wr(f) {
  return e(f) && Object.values(f).every(Wr);
}
function xu(f) {
  let M = f.wslInheritsWindowsSettings;
  if (M === void 0 || M === null) return "disarmed";
  let F = ar(M);
  return F === !0 ? "armed" : F === !1 ? "disarmed" : "unreadable";
}
function Mu(f) {
  let M = f.source === "hostPattern" ? f.hostPattern : f.source === "pathPattern" ? f.pathPattern : null;
  if (M !== null && !RE(M)) return `${f.source}: regex does not compile; the entry cannot be enforced`;
  if (f.source === "github" && f.repo.includes("*") && AE(f.repo) === null)
    return 'github: an owner wildcard must be exactly "<owner>/*"; the entry cannot be enforced';
  if (f.source === "git" && bE(f.url))
    return 'git: wildcards are only supported in github-form entries, as "<owner>/*"; the entry cannot be enforced';
  if ((f.source === "github" || f.source === "git") && f.ref !== void 0 && f.ref.includes("*"))
    return `${f.source}: ref contains "*", which git does not allow in ref names; the entry cannot be enforced`;
  return null;
}
function mS(f, M) {
  return re
    .union([
      re.null().transform(() => {
        return;
      }),
      re.array(re.unknown()).transform((F) => {
        let W = [];
        for (let [K, V] of F.entries()) {
          let Y = (f === "blockedMarketplaces" ? du() : ll()).safeParse(V);
          if (Y.success) {
            let q = Mu(Y.data);
            if (q !== null) {
              if (f === "blockedMarketplaces")
                (M({
                  path: `${f}[${K}]`,
                  message: `Unenforceable entry was kept: ${q}; it can never match a marketplace source, but marketplace restrictions stay active`,
                }),
                  W.push(Y.data));
              else M({ path: `${f}[${K}]`, message: `Invalid entry was ignored: ${q}` });
              continue;
            }
            W.push(Y.data);
          } else
            M({
              path: `${f}[${K}]`,
              message: `Invalid entry was ignored: ${kS(Y.error.issues) ?? "failed validation"}`,
            });
        }
        if (f === "blockedMarketplaces" && F.length > 0 && W.length === 0)
          M({
            path: f,
            message:
              'Every entry of "blockedMarketplaces" was invalid; none of them can be enforced until it is fixed.',
          });
        return W;
      }),
    ])
    .optional();
}
function _S(f, M, F) {
  return re
    .array(
      M.catch(
        (W) => (
          F({
            path: `${f}[]`,
            message: `Invalid entry was ignored: ${W.issues[0]?.message ?? "failed validation"}`,
          }),
          gS
        ),
      ),
    )
    .transform((W) => W.filter((K) => K !== gS))
    .optional();
}
var DS = "(unreadable)";
function yl(f, M, F, W, K, V) {
  return re
    .array(re.unknown())
    .transform((Y) => {
      let q = [];
      for (let [ee, ae] of Y.entries()) {
        let ue = M.safeParse(ae);
        if (ue.success) {
          q.push(ue.data);
          let me = K?.(ae, ue.data);
          if (me !== void 0) F({ path: `${f}[${ee}]`, message: me, statusOnly: !0, accepted: !0 });
        } else {
          let me = ue.error.issues[0],
            _e =
              me === void 0
                ? "failed validation"
                : me.path.length
                  ? `${me.path.join(".")}: ${me.message}`
                  : me.message;
          F({
            path: `${f}[${ee}]`,
            message: `Invalid entry was ignored: ${_e}`,
            ...(V?.invalidEntryIsStatusOnly && { statusOnly: !0 }),
          });
        }
      }
      if (Y.length > 0 && q.length === 0)
        F({
          path: f,
          message: `Every entry of "${f}" was invalid; enforcing an empty allowlist (${W}) until it is fixed.`,
        });
      return q;
    })
    .optional()
    .catch(
      () => (
        F({
          path: f,
          message: `"${f}" was present but invalid; enforcing an empty allowlist (${W}) until it is fixed.`,
        }),
        []
      ),
    );
}
var $s = r(
    () =>
      new Map(
        Mn().flatMap(({ path: f, restrictive: M }) => (f.length > 1 ? [[f.join("."), so(M)[0]]] : [])),
      ),
  ),
  cr = ["soft_deny", "hard_deny", "deny"],
  LS = ["environment", "allow"],
  Jw = new Map([
    [
      "permissions",
      { restrictions: ["deny", "ask"], grants: ["allow", "additionalDirectories", "defaultMode"] },
    ],
    ["autoMode", { restrictions: cr, grants: ["allow", "environment"], withholdOnEntryDrop: !0 }],
    [
      "sandbox.network",
      {
        restrictions: ["deniedDomains", ...co],
        grants: ["allowedDomains", "allowLocalPorts", "trustGitOverSsh", ...Na],
        withholdOnEntryDrop: !0,
      },
    ],
    [
      "sandbox.filesystem",
      {
        restrictions: ["denyWrite", "denyRead", "ask", "deny"],
        grants: ["allowWrite", "allowRead", "allow"],
        withholdOnEntryDrop: !0,
      },
    ],
  ]),
  Il = new Map([
    [
      "permissions.defaultMode",
      {
        read: (f) => {
          let M = fu(f);
          return [...Bi, ...Eu(Bs())].find((F) => F === M);
        },
        inert: new Set(["default", "dontAsk", "plan"]),
        floor: "default",
      },
    ],
  ]);
function Uu(f, M, F, W) {
  let K = [],
    V = Jw.get(f);
  if (V === void 0) return K;
  let Y = V.restrictions.flatMap((ee) => {
    switch (F(ee)) {
      case "unreadable":
        return [`"${ee}"`];
      case "trimmed":
        return V.withholdOnEntryDrop ? [`an entry of "${ee}"`] : [];
      case void 0:
        return [];
    }
  });
  if (Y.length === 0) return K;
  let q = Y.join(" and ");
  for (let ee of V.grants) {
    let ae = Il.get(`${f}.${ee}`),
      ue = ae === void 0 ? M[ee] : ae.read(M[ee]);
    if (ue === void 0 || ae?.inert.has(ue) === !0) continue;
    if (ae === void 0) delete M[ee];
    else ((M[ee] = ae.floor), K.push(ee));
    W({
      path: `${f}.${ee}`,
      message:
        ae === void 0
          ? `"${ee}" was withheld because ${q} in the same block could not be read; it takes effect again once that is fixed.`
          : `"${ee}" was withheld because ${q} in the same block could not be read; treating it as ${Vi(ae.floor)} until that is fixed.`,
      ...(ae !== void 0 && { substituted: !0 }),
    });
  }
  return K;
}
function Al(f) {
  for (let M of $s().keys()) if (M.startsWith(`${f}.`)) return !0;
  return !1;
}
function wl(f) {
  return f !== "sandbox.credentials" && !f.startsWith("sandbox.credentials.") && Al(f);
}
function Hu(f) {
  let M = f;
  while (M instanceof re.ZodOptional || M instanceof gu || M instanceof re.ZodPipe)
    M = M instanceof re.ZodPipe ? M.out : M.unwrap();
  return M instanceof re.ZodObject ? M : void 0;
}
var ES = new Set(["remoteTools", "remoteControl"]);
function vS(f, M) {
  return typeof M === "object" && M !== null && f.has(M);
}
function xS(f, M, F) {
  let W = {};
  for (let [K, V] of Object.entries(M.shape)) {
    let Y = `${f}.${K}`;
    if (F?.has(Y)) continue;
    let q = $s().get(Y),
      ee = Hu(V);
    if (q !== void 0) W[K] = q;
    else if (ee !== void 0 && Al(Y)) W[K] = xS(Y, ee, F);
  }
  return W;
}
function SS(f, M) {
  return {
    path: f,
    message: `"${M}" was null, which is read as key removal; this source does not set it.`,
    statusOnly: !0,
    removal: !0,
  };
}
function Vi(f) {
  return typeof f === "string" ? `"${f}"` : String(f);
}
function Ki(f, M = 0) {
  let F =
      f === void 0 || f.input === void 0
        ? "failed validation"
        : f.code === "custom" && f.message !== void 0
          ? f.message
          : "expected" in f && typeof f.expected === "string"
            ? `expected ${f.expected}`
            : "values" in f && Array.isArray(f.values)
              ? `expected ${f.values.map(Vi).join(" or ")}`
              : "failed validation",
    W = (f?.path ?? []).slice(M);
  if (W.length === 0) return F;
  return W.every((K) => typeof K === "number") ? `${W.join(".")}: ${F}` : `nested value: ${F}`;
}
function MS(f) {
  return f === !1 || f === "false";
}
function Fu(f, M) {
  if (M === null) return !0;
  return (
    (f.includes(".") ? $s().get(f) : vu().find((W) => W.key === f)?.restrictive) === "disable" && MS(M)
  );
}
function Au(f, M, F, W) {
  let K = f.slice(f.lastIndexOf(".") + 1);
  if (typeof M === "boolean")
    return re.preprocess((V) => {
      let Y = ar(V);
      if (Y !== V)
        W({
          path: f,
          message: `"${K}" holds the string "${String(Y)}" where a boolean belongs; reading it as ${String(Y)}. Write it without quotes.`,
          statusOnly: !0,
          accepted: !0,
        });
      return Y;
    }, F);
  if (M === "disable")
    return re.preprocess((V) => {
      if (MS(V)) {
        W({
          path: f,
          message: `"${K}" was set to false; reading it as absent (the key's only value is "disable"). Remove the key instead.`,
          statusOnly: !0,
          removal: !0,
        });
        return;
      }
      return V;
    }, F);
  return F;
}
function Xw(f, M, F, W, K, V, Y) {
  let q = f.slice(f.lastIndexOf(".") + 1),
    ee = $s().get(f),
    ae = Y ? void 0 : ee,
    ue = Il.get(f),
    me = M instanceof re.ZodCatch ? M.unwrap() : void 0,
    _e = me instanceof re.ZodType ? me : M;
  return Au(f, ee, _e, F).catch((We) => {
    if (ae !== void 0)
      return (
        F({
          path: f,
          message: `"${q}" was present but invalid (${Ki(We.issues[0])}); treating it as ${Vi(ae)}, its restrictive value, until it is fixed.`,
          substituted: !0,
        }),
        W.add(q),
        ae
      );
    if (ue !== void 0)
      return (
        F({
          path: f,
          message: `"${q}" was present but invalid (${Ki(We.issues[0])}); treating it as ${Vi(ue.floor)} until it is fixed.`,
          substituted: !0,
        }),
        W.add(q),
        ue.floor
      );
    if (_e.safeParse([]).success) {
      let rt = We.value;
      if (Array.isArray(rt)) {
        let Ge = new Map();
        for (let Re of We.issues) {
          let Ye = Re.path?.[0];
          if (typeof Ye === "number" && !Ge.has(Ye)) Ge.set(Ye, Ki(Re, 1));
        }
        let ye = _e.safeParse(rt.filter((Re, Ye) => !Ge.has(Ye)));
        if (Ge.size > 0 && Ge.size < rt.length && ye.success) {
          for (let [Re, Ye] of Ge)
            F({
              path: `${f}[${Re}]`,
              message: `Invalid entry was ignored (${Ye}); it cannot take effect until it is fixed.`,
            });
          return (V.add(q), ye.data);
        }
      }
    }
    (F({
      path: f,
      message:
        ee === void 0
          ? `"${q}" was present but invalid (${Ki(We.issues[0])}) and was ignored; it cannot take effect until it is fixed.`
          : `"${q}" was present but invalid (${Ki(We.issues[0])}) and was ignored, not treated as ${Vi(ee)}; it cannot take effect until it is fixed.`,
    }),
      K.add(q));
    return;
  });
}
function Cu(f, M, F, W = {}) {
  let K = f.slice(f.lastIndexOf(".") + 1),
    V = new Set(),
    Y = new Set(),
    q = new Set(),
    ee = {};
  for (let [me, _e] of Object.entries(M.shape)) {
    let Ce = `${f}.${me}`,
      We = Hu(_e);
    ee[me] =
      W.override?.[Ce] ??
      (We !== void 0 && Al(Ce)
        ? Cu(Ce, We, F, { ...W, strictField: _e })
        : Xw(Ce, _e, F, V, Y, q, W.neverSubstitute?.has(Ce) === !0));
  }
  let ae = new Set([...(W.skeletonExclude ?? []), ...(W.neverSubstitute ?? [])]),
    ue = M.safeExtend(ee);
  return re
    .unknown()
    .transform((me) => {
      if (me === null) {
        F(SS(f, K));
        return;
      }
      (V.clear(), Y.clear(), q.clear());
      let _e = e(me) || W.strictField === void 0 ? void 0 : W.strictField.safeParse(me),
        Ce = _e?.success === !0 && e(_e.data) ? _e.data : me,
        We = e(Ce) ? ue.safeParse(Z(Ce, (Re) => Re === null || Re === void 0)) : void 0;
      if (!e(Ce) || We?.success !== !0) {
        let Re = (W.skeletonOnlyIfNamed ?? []).filter(
            (Ht) => !s([me]).includes(Ht.slice(Ht.lastIndexOf(".") + 1)),
          ),
          Ye = xS(f, M, new Set([...ae, ...Re])),
          et = Object.keys(Ye);
        if (
          (F({
            path: f,
            message:
              et.length > 0
                ? `"${K}" was present but not an object; treating its locks as their restrictive values (${et.join(", ")}) until it is fixed.`
                : `"${K}" was present but not an object and was ignored; it cannot take effect until it is fixed.`,
            ...(et.length > 0 && { substituted: !0 }),
          }),
          et.length === 0)
        )
          return;
        if (!ES.has(f)) W.synthesized?.add(Ye);
        return Ye;
      }
      for (let [Re, Ye] of Object.entries(Ce)) {
        let et = `${f}.${Re}`;
        if (Ye === null && ($s().has(et) || Al(et))) F(SS(et, Re));
      }
      let rt = { ...We.data };
      for (let Re of Uu(f, rt, (Ye) => (Y.has(Ye) ? "unreadable" : q.has(Ye) ? "trimmed" : void 0), F))
        V.add(Re);
      let Ge = Z(rt, (Re) => Re === void 0);
      if (Object.keys(Ge).length === 0)
        return Object.entries(Ce).some(([Re, Ye]) => Ye !== void 0 && Object.hasOwn(M.shape, Re))
          ? void 0
          : Ge;
      let ye = W.synthesized;
      if (
        ye !== void 0 &&
        !ES.has(f) &&
        Object.entries(Ge).every(([Re, Ye]) => V.has(Re) || vS(ye, Ye) || Wr(Ye))
      )
        ye.add(Ge);
      return Ge;
    })
    .optional();
}
function zu(f, M, F) {
  let W = Ji(),
    K = (De) => Yw.has(De) || W.carries(F, De),
    V = (De) => {
      let be = W.field(De);
      if (!be) throw Error("policyTolerantSettingsSchema: not a settings field of this build");
      return be;
    },
    Y = new Map(),
    q = (De, be) => {
      Y.set(De, be);
    };
  for (let De of ["prependPlugins", "appendPlugins"])
    if (W.has(De))
      q(De, () =>
        re
          .array(re.string())
          .optional()
          .catch((be) => {
            f({
              path: De,
              message: `${be.issues[0]?.message ?? "Failed schema validation"}. This field was ignored; read as unset.`,
            });
            return;
          }),
      );
  (q("wslInheritsWindowsSettings", () =>
    re
      .union([
        re.null().transform(() => {
          return;
        }),
        re.preprocess((De) => {
          let be = ar(De);
          if (be !== De)
            f({
              path: "wslInheritsWindowsSettings",
              message: `"wslInheritsWindowsSettings" holds the string "${String(be)}" where a boolean belongs; reading it as ${String(be)}. Write it without quotes.`,
              statusOnly: !0,
              accepted: !0,
            });
          return be;
        }, V("wslInheritsWindowsSettings")),
      ])
      .optional()
      .catch(() => {
        f({
          path: "wslInheritsWindowsSettings",
          message: `"wslInheritsWindowsSettings" was present but invalid (it takes true or false), so this source's WSL opt-in cannot be read until it is fixed. WSL fails it closed: in an administrator source it arms the Windows policy chain with no user-writable source (/etc/claude-code, HKCU) read beneath it; in HKCU it leaves HKCU unapplied.`,
        });
        return;
      }),
  ),
    q("strictKnownMarketplaces", () =>
      mS("strictKnownMarketplaces", f).catch(
        () => (
          f({
            path: "strictKnownMarketplaces",
            message:
              '"strictKnownMarketplaces" was present but invalid; enforcing an empty allowlist (no marketplaces admitted) until it is fixed.',
          }),
          []
        ),
      ),
    ),
    q("blockedMarketplaces", () =>
      mS("blockedMarketplaces", f).catch(() => {
        f({
          path: "blockedMarketplaces",
          message:
            '"blockedMarketplaces" was present but invalid and was dropped; its entries cannot be enforced until it is fixed.',
        });
        return;
      }),
    ),
    q("allowedMcpServers", () =>
      _S("allowedMcpServers", bl(), f).catch(
        () => (
          f({
            path: "allowedMcpServers",
            message:
              '"allowedMcpServers" was present but invalid; enforcing an empty allowlist (no MCP servers admitted) until it is fixed.',
          }),
          []
        ),
      ),
    ),
    q("deniedMcpServers", () =>
      _S("deniedMcpServers", Tl(), f).catch(() => {
        f({
          path: "deniedMcpServers",
          message:
            '"deniedMcpServers" was present but invalid and was dropped; its entries cannot be enforced until it is fixed.',
        });
        return;
      }),
    ),
    q("managedMcpServers", () =>
      re
        .unknown()
        .transform((De) =>
          ml(De, (be, Qe) =>
            f({
              path: be ? `managedMcpServers.${be}` : "managedMcpServers",
              message: be ? `Managed MCP server "${be}" was ignored: ${Qe}` : Qe,
              statusOnly: !0,
            }),
          ),
        )
        .optional(),
    ));
  let ee = new Set();
  for (let { key: De, restrictive: be, field: Qe } of vu()) {
    let gt = typeof be === "string" ? `"${be}"` : String(be);
    q(De, () =>
      re
        .union([
          re.null().transform(() => {
            return;
          }),
          Au(De, be, Qe, f),
        ])
        .optional()
        .catch(
          () => (
            f({
              path: De,
              message: `"${De}" was present but invalid; treating it as ${gt} (its restrictive value) until it is fixed.`,
              substituted: !0,
            }),
            ee.add(De),
            be
          ),
        ),
    );
  }
  (q("strictPluginOnlyCustomization", () =>
    re
      .union([
        re.null().transform(() => {
          return;
        }),
        PS((De) =>
          f({
            path: "strictPluginOnlyCustomization",
            message: `"strictPluginOnlyCustomization" lists ${De} ${Ee(De, "entry", "entries")} this version does not recognize as a surface (known: ${Gs.join(", ")}); an unrecognized entry locks nothing, so check it for a typo.`,
            statusOnly: !0,
          }),
        ),
      ])
      .optional()
      .catch(
        () => (
          f({
            path: "strictPluginOnlyCustomization",
            message:
              '"strictPluginOnlyCustomization" was present but invalid; treating it as true (skills, agents, hooks and MCP servers load from managed settings and plugins only) until it is fixed.',
            substituted: !0,
          }),
          ee.add("strictPluginOnlyCustomization"),
          !0
        ),
      ),
  ),
    q("enabledPlugins", () => {
      let De = IS();
      return re
        .record(re.string(), re.unknown())
        .transform((be) => {
          let Qe = [],
            gt = 0;
          for (let [xt, dt] of Object.entries(be)) {
            let Nt = De.safeParse(dt);
            if (Nt.success) {
              Qe.push([xt, Nt.data]);
              continue;
            }
            (gt++,
              f({
                path: dl().safeParse(xt).success
                  ? `enabledPlugins.${xt}`
                  : "enabledPlugins.<invalid id>",
                message:
                  "Invalid entry was ignored: the value must be true, false, or a list of version constraints. This plugin is neither force-enabled nor blocked until it is fixed.",
              }));
          }
          if (gt > 0 && Qe.length === 0) {
            f({
              path: "enabledPlugins",
              message:
                'Every entry of "enabledPlugins" was invalid; no plugin is force-enabled or blocked by it until it is fixed.',
            });
            return;
          }
          return Object.fromEntries(Qe);
        })
        .optional()
        .catch(() => {
          f({
            path: "enabledPlugins",
            message:
              '"enabledPlugins" was present but invalid (not a map of plugin ids) and was ignored; no plugin is force-enabled or blocked by it until it is fixed.',
          });
          return;
        });
    }),
    q("availableModels", () =>
      re
        .array(re.unknown())
        .transform((De) => {
          let be = [];
          for (let Qe of De)
            if (typeof Qe === "string") be.push(Qe);
            else
              f({
                path: "availableModels",
                message: `"availableModels" contained a non-string entry (${JSON.stringify(Qe)}); the entry was ignored.`,
              });
          return be;
        })
        .optional()
        .catch(
          () => (
            f({
              path: "availableModels",
              message:
                '"availableModels" was present but invalid; enforcing an empty allowlist (only the default model is available) until it is fixed.',
            }),
            []
          ),
        ),
    ),
    q("deniedModels", () =>
      re
        .array(re.unknown())
        .transform((De) => {
          let { entries: be, notes: Qe } = Xn(De);
          for (let gt of Qe) f({ path: "deniedModels", message: gt });
          return be;
        })
        .optional()
        .catch(() => {
          f({ path: "deniedModels", message: Jn });
          return;
        }),
    ),
    q("allowedHttpHookUrls", () => yl("allowedHttpHookUrls", re.string(), f, "no HTTP hooks may run")),
    q("httpHookAllowedEnvVars", () =>
      yl(
        "httpHookAllowedEnvVars",
        re.string(),
        f,
        "no environment variables may be interpolated into HTTP hook headers",
      ),
    ),
    q("allowedChannelPlugins", () =>
      yl("allowedChannelPlugins", Ow(), f, "no channel plugins admitted", (De, be) =>
        typeof De === "string"
          ? `"allowedChannelPlugins" entry "${De}" was accepted; prefer the documented object form {"plugin": "${be.plugin}", "marketplace": "${be.marketplace}"}.`
          : void 0,
      ),
    ),
    q("gatewayInternalNetworks", () =>
      re
        .array(re.string())
        .optional()
        .catch(
          () => (
            f({
              path: "gatewayInternalNetworks",
              message:
                '"gatewayInternalNetworks" was present but invalid; gateway sign-in governed by this source is refused until it is fixed.',
            }),
            [DS]
          ),
        ),
    ),
    q("forceLoginOrgUUID", () =>
      V("forceLoginOrgUUID").catch(
        () => (
          f({
            path: "forceLoginOrgUUID",
            message:
              '"forceLoginOrgUUID" was present but invalid; no organization is permitted to log in until it is fixed.',
          }),
          []
        ),
      ),
    ),
    q("allowedProviders", () =>
      yl(
        "allowedProviders",
        re.custom(Qt, { message: `not a known provider name (${It.join(", ")})` }),
        f,
        "no API provider may be used, so Claude Code will not start on this machine",
        void 0,
        { invalidEntryIsStatusOnly: !0 },
      ),
    ));
  let ae = !1,
    ue = (De, be) => {
      let Qe = De.safeParse(be);
      if (Qe.success) return;
      return Qe.error.issues
        .slice(0, 3)
        .map((gt) => (gt.path.length ? `${gt.path.join(".")}: ${gt.message}` : gt.message))
        .join("; ");
    },
    me;
  q("policyHelper", () =>
    re
      .preprocess((De) => {
        if (((ae = !1), (me = De), De && typeof De === "object" && !Array.isArray(De))) {
          let be = De;
          for (let Qe of ["defaultSettings", "default", ...Ol])
            if (be[Qe] !== void 0 && be[Qe] !== null)
              f({
                path: "policyHelper",
                message: `"${Qe}" on the singular policyHelper is ignored — static fallback payloads belong on the policyHelpers per-OS entries ("defaultSettings") or the map's "default" key. The intended fallback will NOT apply from here.`,
                statusOnly: !0,
              });
          for (let Qe of ["policyHelper", "policyHelpers"])
            if (be[Qe] !== void 0 && be[Qe] !== null)
              f({
                path: "policyHelper",
                message: `"${Qe}" inside the singular policyHelper is ignored — "policyHelper" and "policyHelpers" are TOP-LEVEL settings keys; nothing nests inside the singular entry. The nested config will NOT apply from here.`,
                statusOnly: !0,
              });
          for (let Qe of In)
            if (be[Qe] !== void 0 && be[Qe] !== null)
              f({
                path: "policyHelper",
                message: `"${Qe}" on the singular policyHelper is ignored — per-OS entries live on the policyHelpers MAP ("policyHelpers": {"${Qe}": ...}), not inside the singular key. The intended per-OS config will NOT apply from here.`,
                statusOnly: !0,
              });
          if (be.claudeMd !== void 0 && be.claudeMd !== null)
            f({
              path: "policyHelper",
              message: `"claudeMd" on the singular policyHelper is ignored — "claudeMd" is a managed-settings key: put it at the settings top level or inside a static payload, or emit it from the helper's stdout envelope. The intended instructions will NOT apply from here.`,
              statusOnly: !0,
            });
          if (be.outputBehavior !== void 0 && be.outputBehavior !== null)
            f({
              path: "policyHelper",
              message: `"outputBehavior" on the singular policyHelper is ignored — it is only honored on the policyHelpers per-OS entries (policyHelpers.${In.join("/")}); this helper's output REPLACES the policy tier whatever the value says.`,
              statusOnly: !0,
            });
          if (be.onFailure !== void 0 && be.onFailure !== null)
            f({
              path: "policyHelper",
              message: `"onFailure" on the singular policyHelper is ignored — it is only honored on the policyHelpers per-OS entries (policyHelpers.${In.join("/")}); a failure of this helper REFUSES to start Claude Code whatever the value says.`,
              statusOnly: !0,
            });
          if (be.retries !== void 0 && be.retries !== null)
            f({
              path: "policyHelper",
              message: `"retries" on the singular policyHelper is ignored — it is only honored on the policyHelpers per-OS entries (policyHelpers.${In.join("/")}); this helper is run ONCE per start or refresh, never re-run, whatever the value says.`,
              statusOnly: !0,
            });
          if (be.path === null || be.path === void 0) ae = !0;
        }
        return De === null ? void 0 : De;
      }, Rl().optional())
      .catch((De) => {
        f({
          path: "policyHelper",
          message: `${De.issues[0]?.message ?? ue(Rl(), me) ?? "Failed schema validation"}. This field was ignored.`,
          ...(ae && { statusOnly: !0 }),
        });
        return;
      }),
  );
  let _e = (De, be) => {
      f({
        path: De,
        message: `"${De}" is not a valid static settings payload: ${be ?? "failed validation"}. When delivered from an OS-admin policy source (MDM or the managed settings file), Claude Code will not start until this is fixed.`,
        startupFatal: !0,
      });
    },
    Ce = [],
    We = (De) => {
      let be = !1,
        Qe,
        gt = Ru(
          De,
          Wo()
            .optional()
            .catch((xt) => {
              ((be = !0),
                _e(
                  `policyHelpers.${De}.defaultSettings`,
                  xt.issues[0]?.message ??
                    ue(
                      Wo(),
                      Qe && typeof Qe === "object" && !Array.isArray(Qe) ? Qe.defaultSettings : void 0,
                    ),
                ));
              return;
            }),
        );
      return re
        .preprocess((xt) => {
          if (
            ((be = !1),
            (Qe = xt),
            De !== "default" && xt && typeof xt === "object" && !Array.isArray(xt))
          ) {
            let dt = xt;
            for (let Bt of [...Ol, "claudeMd"])
              if (dt[Bt] !== void 0 && dt[Bt] !== null)
                f({
                  path: `policyHelpers.${De}`,
                  message: `"${Bt}" on the policyHelpers.${De} entry is ignored — helper output cannot be pre-seeded on an entry; a static fallback payload goes under this entry's "defaultSettings" (a managed-settings object). The intended content will NOT apply from here.`,
                  statusOnly: !0,
                });
            for (let Bt of ["policyHelper", "policyHelpers"])
              if (dt[Bt] !== void 0 && dt[Bt] !== null)
                f({
                  path: `policyHelpers.${De}`,
                  message: `"${Bt}" on the policyHelpers.${De} entry is ignored — "policyHelper" and "policyHelpers" are TOP-LEVEL settings keys; nothing nests inside an entry. The nested config will NOT apply from here.`,
                  statusOnly: !0,
                });
            for (let Bt of In)
              if (dt[Bt] !== void 0 && dt[Bt] !== null)
                f({
                  path: `policyHelpers.${De}`,
                  message: `"${Bt}" on the policyHelpers.${De} entry is ignored — per-OS entries are SIBLINGS on the policyHelpers map, not nested inside each other. The intended ${Bt} config will NOT apply from here.`,
                  statusOnly: !0,
                });
            if (dt.default !== void 0 && dt.default !== null)
              f({
                path: `policyHelpers.${De}`,
                message: `"default" on the policyHelpers.${De} entry is ignored — the per-entry static payload field is spelled "defaultSettings"; "default" is the MAP's any-platform catch-all key (a sibling of the OS entries). The intended fallback will NOT apply from here.`,
                statusOnly: !0,
              });
            let Nt = dt.onFailure;
            if (Nt !== void 0 && Nt !== null && !bS(Nt)) {
              let Bt;
              if (typeof Nt === "string") {
                let qt = Nt.replace(/[^\x20-\x7e]/gu, "?");
                Bt = JSON.stringify(qt.length > uS ? `${qt.slice(0, uS - 1)}…` : qt);
              } else if (typeof Nt === "number" || typeof Nt === "boolean") Bt = String(Nt);
              else Bt = `a non-string value (${Array.isArray(Nt) ? "array" : typeof Nt})`;
              f({
                path: `policyHelpers.${De}.onFailure`,
                message: `"onFailure": ${Bt} on the policyHelpers.${De} entry is not a recognized value ("continue" or "refuse"); it is treated as "refuse" — a startup failure of this entry's helper with no static payload in its place will not start Claude Code.`,
                statusOnly: !0,
              });
            }
            if (AS(xt)) return;
          }
          return xt === null ? void 0 : xt;
        }, gt.optional())
        .catch((xt) => {
          if (De === "default") {
            _e("policyHelpers.default", xt.issues[0]?.message ?? ue(Wo(), Qe));
            return;
          }
          if (be) return;
          let dt = ue(Ru(De), Qe) ?? "failed validation",
            Nt = Qe,
            Bt = Nt && typeof Nt === "object" && !Array.isArray(Nt) ? Nt : null,
            qt = Bt?.onFailure,
            sn = qt !== void 0 && qt !== null && qt !== "continue",
            an = (dn) => {
              let kn = `policyHelpers.${De}`;
              if (sn) Ce.push({ entryKey: De, message: dn });
              else f({ path: kn, message: dn, statusOnly: !0 });
            };
          if (Bt) {
            let dn = Bt.defaultSettings;
            if (dn !== void 0 && dn !== null) {
              let kn = Wo().safeParse(dn);
              if (kn.success) {
                let hn = Bt.outputBehavior,
                  Ft = hn === void 0 || hn === null ? null : CS().safeParse(hn);
                if (Ft && !Ft.success) {
                  an(
                    `Invalid entry was ignored: ${dt}. Its "defaultSettings" static payload was NOT kept: "outputBehavior" is unrecognized, so whether the payload replaces or merges over this source's settings is unknown. No policy helper runs on ${De} from this entry.`,
                  );
                  return;
                }
                return (
                  f({
                    path: `policyHelpers.${De}`,
                    message: `Invalid entry: its helper fields were ignored (${dt}), but its "defaultSettings" static payload was kept. No policy helper runs on ${De} from this entry.`,
                    statusOnly: !0,
                  }),
                  { defaultSettings: kn.data, ...(Ft && { outputBehavior: Ft.data }) }
                );
              }
            }
          }
          an(`Invalid entry was ignored: ${dt}. No policy helper runs on ${De} from this entry.`);
          return;
        });
    };
  q("policyHelpers", () =>
    re.preprocess(
      (De) => {
        if (((Ce = []), De && typeof De === "object" && !Array.isArray(De))) {
          let be = De;
          for (let Qe of ["defaultSettings", ...Ol, "claudeMd"])
            if (be[Qe] !== void 0 && be[Qe] !== null)
              f({
                path: "policyHelpers",
                message: `"${Qe}" directly on the policyHelpers map is ignored — static fallback payloads go on a per-OS entry's "defaultSettings" or the map's "default" key (a managed-settings object), and helper-output keys come from the helper's stdout. The intended content will NOT apply from here.`,
                statusOnly: !0,
              });
          for (let Qe of ["policyHelper", "policyHelpers"])
            if (be[Qe] !== void 0 && be[Qe] !== null)
              f({
                path: "policyHelpers",
                message: `"${Qe}" inside the policyHelpers map is ignored — "policyHelper" and "policyHelpers" are TOP-LEVEL settings keys; the map's keys are the per-OS entries and "default". The nested config will NOT apply from here.`,
                statusOnly: !0,
              });
          for (let Qe of Ou.filter((gt) => gt !== "defaultSettings"))
            if (be[Qe] !== void 0 && be[Qe] !== null) {
              let gt =
                Qe === "script" || Qe === "interpreter"
                  ? "; inline scripts are per-OS only (the singular policyHelper key takes a path)"
                  : Qe === "outputBehavior" || Qe === "onFailure" || Qe === "retries"
                    ? ""
                    : ", or on the singular policyHelper key";
              f({
                path: "policyHelpers",
                message: `"${Qe}" directly on the policyHelpers map is ignored — helper configs go on a per-OS entry (policyHelpers.${In.join("/")})${gt}. No helper runs from this field here.`,
                statusOnly: !0,
              });
            }
        }
        return De === null ? void 0 : De;
      },
      re
        .object(Object.fromEntries(ku.map((De) => [De, We(De)])))
        .transform((De) => {
          for (let be of Object.keys(De)) if (De[be] === void 0) delete De[be];
          for (let { entryKey: be, message: Qe } of Ce) {
            let gt = `policyHelpers.${be}`,
              xt = Nu(be).find(
                (Nt) => De[Nt]?.defaultSettings !== void 0 && De[Nt]?.defaultSettings !== null,
              ),
              dt = xt !== void 0 ? `${xt}.defaultSettings` : De.default !== void 0 ? "default" : null;
            f(
              dt !== null
                ? {
                    path: gt,
                    message: `${Qe} Its "onFailure" requires the helper; the "policyHelpers.${dt}" static payload serves in its place.`,
                    statusOnly: !0,
                  }
                : {
                    path: gt,
                    message: `${Qe} Its "onFailure" requires the helper, so when delivered from an OS-admin policy source (MDM or the managed settings file), Claude Code will not start until this is fixed.`,
                    startupFatal: !0,
                  },
            );
          }
          return ((Ce = []), De);
        })
        .optional()
        .catch(
          (De) => (
            f({
              path: "policyHelpers",
              message: `"policyHelpers" could not be parsed: expected an object mapping OS keys (${In.join(", ")}) to helper entries, plus an optional "default" settings payload (${De.issues[0]?.message ?? "failed schema validation"}). When delivered from an OS-admin policy source (MDM or the managed settings file), Claude Code will not start until this is fixed.`,
              startupFatal: !0,
            }),
            {}
          ),
        ),
    ),
  );
  let rt = new WeakSet();
  for (let De of W.keys) {
    if (De === "sandbox" || De === "threads" || !wl(De)) continue;
    q(De, () => {
      let be = V(De),
        Qe = Hu(be);
      if (Qe === void 0)
        return be.catch((gt) => {
          f({
            path: De,
            message: `${gt.issues[0]?.message ?? "Failed schema validation"}. This field was ignored.`,
          });
          return;
        });
      return Cu(De, Qe, f, { synthesized: rt, strictField: be });
    });
  }
  let Ge = Object.freeze({ mode: "deny" }),
    ye = Object.freeze({ accessKeyIdVar: "_STRIPPED_", secretAccessKeyVar: "_STRIPPED_2_" }),
    Re = 0,
    Ye = [],
    et = new Set(),
    Ht = new Set(),
    _t =
      M === void 0
        ? ""
        : `${[...M]
            .reduce((De, be) => Math.imul(De ^ be.charCodeAt(0), 16777619) >>> 0, 2166136261)
            .toString(16)
            .toUpperCase()
            .padStart(8, "0")}_`,
    Lt = (De, be) => {
      if (typeof De !== "object" || De === null) return;
      let Qe = (on) => be.some((Dt) => Dt.path?.includes(on)),
        gt = (on) => {
          let Dt = De[on];
          if (typeof Dt === "string") return Dt;
          return Qe(on) ? "" : void 0;
        },
        xt = gt("accessKeyIdVar"),
        dt = gt("secretAccessKeyVar"),
        Nt = gt("sessionTokenVar"),
        Bt = Qo;
      if (![xt, dt, Nt].some((on) => on !== void 0 && Bt.includes(on))) return;
      let qt = (on) => on !== void 0 && Is().safeParse(on).success;
      Re += 1;
      let sn = (on) => `${Wd}${on}_${_t}${Re}_`,
        an = qt(xt) ? xt : sn("ACCESS_KEY_ID"),
        dn = qt(dt) && dt !== an ? dt : sn("SECRET_ACCESS_KEY"),
        kn = Nt === void 0 ? void 0 : qt(Nt) && Nt !== an && Nt !== dn ? Nt : sn("SESSION_TOKEN"),
        hn = (on) => on.startsWith(Wd);
      if (!hn(an) && !hn(dn)) {
        let on = Bt.includes(dn) ? dn : void 0;
        if (((dn = sn("SECRET_ACCESS_KEY")), on !== void 0)) {
          let Dt = Lt({ accessKeyIdVar: on }, []);
          if (Dt !== void 0) Ye.push(Dt);
        }
      }
      let Ft = xa().safeParse({
        accessKeyIdVar: an,
        secretAccessKeyVar: dn,
        ...(kn !== void 0 && { sessionTokenVar: kn }),
      });
      return Ft.success ? Ft.data : void 0;
    },
    Gt = (De, be, Qe) =>
      re
        .array(
          be.catch((gt) => {
            let xt = Qe(gt.value);
            if (xt !== void 0)
              return (
                f({
                  path: `sandbox.credentials.${De}[]`,
                  message: `Invalid entry was degraded to mode "deny": ${gt.issues[0]?.message ?? "failed validation"}. The credential stays blocked (not masked) until the entry is fixed.${De === "files" ? " Under sandbox.filesystem.disabled, file read-denies are not enforced." : ""}`,
                  substituted: !0,
                }),
                xt
              );
            return (
              f({
                path: `sandbox.credentials.${De}[]`,
                message: `Invalid entry was ignored: ${gt.issues[0]?.message ?? "failed validation"}. This credential is NOT protected until the entry is fixed.`,
              }),
              Ge
            );
          }),
        )
        .transform((gt) => {
          let xt = gt.filter((dt) => dt !== Ge);
          if (gt.length > 0 && xt.length === 0) et.add(De);
          return xt;
        })
        .optional()
        .catch((gt) => {
          if (typeof gt.value === "object" && gt.value !== null && !Array.isArray(gt.value)) {
            let xt = be.safeParse(gt.value);
            if (xt.success)
              return (
                f({
                  path: `sandbox.credentials.${De}`,
                  message: `"${De}" must be an array; a lone entry object was accepted as a one-element list. Wrap it in [ ] to silence this warning.`,
                  accepted: !0,
                }),
                [xt.data]
              );
            let dt = Qe(gt.value);
            if (dt !== void 0)
              return (
                f({
                  path: `sandbox.credentials.${De}`,
                  message: `"${De}" must be an array; its lone entry object was invalid and was degraded to mode "deny". The credential stays blocked (not masked) until it is fixed.`,
                  substituted: !0,
                }),
                [dt]
              );
          }
          return (
            f({
              path: `sandbox.credentials.${De}`,
              message: `${gt.issues[0]?.message ?? "Invalid value"}. "${De}" was ignored; these credential entries are NOT protected until it is fixed.`,
            }),
            et.add(De),
            []
          );
        });
  q("sandbox", () => {
    let De = re
      .object({
        files: Gt("files", Da(), (be) => {
          if (
            typeof be !== "object" ||
            be === null ||
            !("mode" in be) ||
            (be.mode !== "mask" && be.mode !== "deny") ||
            !("path" in be) ||
            typeof be.path !== "string"
          )
            return;
          let Qe = Da().safeParse({ path: be.path, mode: "deny" });
          return Qe.success ? Qe.data : void 0;
        }),
        envVars: Gt("envVars", La(), (be) => {
          if (
            typeof be !== "object" ||
            be === null ||
            !("mode" in be) ||
            (be.mode !== "mask" && be.mode !== "deny") ||
            !("name" in be) ||
            typeof be.name !== "string"
          )
            return;
          let Qe = La().safeParse({ name: be.name, mode: "deny" });
          return Qe.success ? Qe.data : void 0;
        }),
        preset: re
          .enum(["standard", "none"])
          .optional()
          .catch(
            (be) => (
              f({
                path: "sandbox.credentials.preset",
                message: `${be.issues[0]?.message ?? "Invalid value"}. "preset" was read as "standard". Sandboxed commands cannot read the known credential stores until it is fixed.`,
                substituted: !0,
              }),
              et.add("preset"),
              "standard"
            ),
          ),
        allowPlaintextInject: Au(
          "sandbox.credentials.allowPlaintextInject",
          $s().get("sandbox.credentials.allowPlaintextInject"),
          re.boolean().optional(),
          f,
        ).catch(
          (be) => (
            f({
              path: "sandbox.credentials.allowPlaintextInject",
              message: `${be.issues[0]?.message ?? "Invalid value"}. "allowPlaintextInject" was degraded to an explicit false; plaintext credential injection stays disabled (lower-precedence values cannot enable it) until it is fixed.`,
              substituted: !0,
            }),
            et.add("allowPlaintextInject"),
            !1
          ),
        ),
        awsPairs: re
          .array(
            xa().catch((be) => {
              let Qe = Lt(be.value, be.issues);
              if (Qe !== void 0)
                return (
                  f({
                    path: "sandbox.credentials.awsPairs[]",
                    message: `Invalid pair was degraded to a non-functional suppressor: ${be.issues[0]?.message ?? "failed validation"}. It keeps implicit AWS auto-pairing suppressed but re-signs nothing until it is fixed.`,
                    substituted: !0,
                  }),
                  Qe
                );
              return (
                f({
                  path: "sandbox.credentials.awsPairs[]",
                  message: `Invalid pair was ignored: ${be.issues[0]?.message ?? "failed validation"}. SigV4 re-signing stays unconfigured for this pair until it is fixed.`,
                }),
                ye
              );
            }),
          )
          .transform((be) => {
            let Qe = be.filter((gt) => gt !== ye);
            if (Ye.length > 0) (Qe.push(...Ye), (Ye.length = 0));
            if (be.length > 0 && Qe.length === 0) et.add("awsPairs");
            return Qe;
          })
          .optional()
          .catch((be) => {
            let Qe = typeof be.value === "object" && be.value !== null ? Lt(be.value, []) : void 0,
              gt =
                typeof be.value === "object" &&
                be.value !== null &&
                ("accessKeyIdVar" in be.value ||
                  "secretAccessKeyVar" in be.value ||
                  "sessionTokenVar" in be.value);
            if (Qe === void 0 && gt)
              return (
                (Ye.length = 0),
                f({
                  path: "sandbox.credentials.awsPairs",
                  message: `${be.issues[0]?.message ?? "Invalid value"}. "awsPairs" must be an array; its lone pair-shaped entry claimed no conventional AWS name and was ignored. SigV4 re-signing stays unconfigured until it is fixed.`,
                }),
                et.add("awsPairs"),
                []
              );
            let xt =
              Qe !== void 0
                ? [Qe]
                : Qo.flatMap((dt) => {
                    let Nt = Lt({ accessKeyIdVar: dt }, []);
                    return Nt !== void 0 ? [Nt] : [];
                  });
            if (Ye.length > 0) (xt.push(...Ye), (Ye.length = 0));
            if (Qe === void 0) et.add("awsPairs");
            return (
              f({
                path: "sandbox.credentials.awsPairs",
                message: `${be.issues[0]?.message ?? "Invalid value"}. "awsPairs" was degraded to non-functional suppressor pair(s); implicit AWS auto-pairing stays suppressed but nothing re-signs until it is fixed.`,
                substituted: !0,
              }),
              xt
            );
          }),
        sigv4: re
          .object(
            Object.fromEntries(
              ["streaming", "presigned", "sigv4a"].map((be) => [
                be,
                re
                  .enum(["deny", "passthrough"])
                  .optional()
                  .catch(
                    (Qe) => (
                      f({
                        path: `sandbox.credentials.sigv4.${be}`,
                        message: `${Qe.issues[0]?.message ?? "Invalid value"}. "${be}" was degraded to an explicit deny; this SigV4 request shape stays denied until it is fixed.`,
                        substituted: !0,
                      }),
                      Ht.add(be),
                      "deny"
                    ),
                  ),
              ]),
            ),
          )
          .transform((be) => {
            let Qe = Object.entries(be).filter(([, gt]) => gt !== void 0);
            if (Qe.length > 0 && Qe.every(([gt]) => Ht.has(gt))) et.add("sigv4");
            return (Ht.clear(), be);
          })
          .optional()
          .catch(
            (be) => (
              f({
                path: "sandbox.credentials.sigv4",
                message: `${be.issues[0]?.message ?? "Invalid value"}. "sigv4" was degraded to an all-deny block (all shapes stay denied, and lower-precedence sigv4 values cannot take effect) until it is fixed.`,
                substituted: !0,
              }),
              Ht.clear(),
              et.add("sigv4"),
              { streaming: "deny", presigned: "deny", sigv4a: "deny" }
            ),
          ),
      })
      .transform((be) => {
        let Qe = Object.entries(be).filter(([, gt]) => gt !== void 0);
        if (Qe.length > 0 && Qe.every(([gt]) => et.has(gt))) rt.add(be);
        return (et.clear(), be);
      })
      .optional()
      .catch((be) => {
        f({
          path: "sandbox.credentials",
          message: `${be.issues[0]?.message ?? "Failed schema validation"}. The credentials block was degraded to a fail-closed skeleton (all-deny sigv4, implicit AWS auto-pairing suppressed, no masking, preset "standard") until it is fixed.`,
          substituted: !0,
        });
        let Qe = Qo.flatMap((xt) => {
          let dt = Lt({ accessKeyIdVar: xt }, []);
          return dt !== void 0 ? [dt] : [];
        });
        ((Ye.length = 0), et.clear(), Ht.clear());
        let gt = {
          preset: "standard",
          allowPlaintextInject: !1,
          awsPairs: Qe,
          sigv4: { streaming: "deny", presigned: "deny", sigv4a: "deny" },
        };
        return (rt.add(gt), gt);
      });
    return Cu("sandbox", Ma(), f, {
      override: { "sandbox.credentials": De },
      skeletonExclude: new Set(["sandbox.enabled"]),
      skeletonOnlyIfNamed: ["sandbox.network.covers"],
      neverSubstitute: new Set(["sandbox.failIfUnavailable"]),
      synthesized: rt,
    });
  });
  let $t = {};
  for (let De of W.keys) {
    if (!K(De)) continue;
    let be = Y.get(De);
    $t[De] = be
      ? be()
      : V(De).catch((Qe) => {
          f({
            path: De,
            message: `${Qe.issues[0]?.message ?? "Failed schema validation"}. This field was ignored.`,
            ...(De === "lockedEffortLevel" && { statusOnly: !0 }),
          });
          return;
        });
  }
  for (let [De, be] of Y) if (!(De in $t) && K(De)) $t[De] = be();
  let jt = re
    .object($t)
    .passthrough()
    .check((De) => {
      De.issues.push(...W.wrongDocumentIssues(De.value, $t));
    })
    .transform((De) => {
      for (let gt of Object.keys(De)) if (De[gt] === void 0) delete De[gt];
      let be = Object.keys(De).filter((gt) => !xo.some((xt) => xt === gt) && !Wr(De[gt])),
        Qe = be.length > 0 && be.every((gt) => ee.has(gt) || vS(rt, De[gt]));
      if ((ee.clear(), Qe))
        for (let gt of be)
          f({
            path: gt,
            message: `"${gt}" holds nothing that could be applied as written and is this source's only policy content; its fail-closed reading binds (beside a lower managed settings source's policy, when one supplies it) until it is fixed.`,
            statusOnly: !0,
            onlySubstitutes: !0,
          });
      return De;
    });
  return jt;
}
import { createHash as Zw } from "crypto";
function Zi(f) {
  if (Array.isArray(f)) return f.map(Zi);
  if (f !== null && typeof f === "object") {
    let M = {};
    for (let F of Object.keys(f).sort()) M[F] = Zi(Ot(f, F));
    return M;
  }
  return f;
}
function Nl(f) {
  if (typeof f === "number") return !Number.isFinite(f) || Object.is(f, -0);
  if (Array.isArray(f)) return f.some(Nl);
  if (f === null || typeof f !== "object") return !1;
  return Object.hasOwn(f, "__proto__") || Object.values(f).some(Nl);
}
function US(f) {
  let M = Zi(f),
    F = s(M);
  return `sha256:${Zw("sha256").update(F).digest("hex")}`;
}
h();
tr();
var Kr = [
  "CLAUDE_CODE_USE_BEDROCK",
  "CLAUDE_CODE_USE_FOUNDRY",
  "CLAUDE_CODE_USE_ANTHROPIC_AWS",
  "CLAUDE_CODE_USE_ANTHROPIC_GOOGLE_CLOUD",
  "CLAUDE_CODE_USE_MANTLE",
  "CLAUDE_CODE_USE_VERTEX",
];
Zr();
var qw = {
    opus: "ANTHROPIC_DEFAULT_OPUS_MODEL",
    sonnet: "ANTHROPIC_DEFAULT_SONNET_MODEL",
    haiku: "ANTHROPIC_DEFAULT_HAIKU_MODEL",
    fable: "ANTHROPIC_DEFAULT_FABLE_MODEL",
  },
  FS = [
    "ANTHROPIC_BEDROCK_BASE_URL",
    "ANTHROPIC_BEDROCK_MANTLE_BASE_URL",
    "ANTHROPIC_VERTEX_BASE_URL",
    "ANTHROPIC_FOUNDRY_BASE_URL",
  ],
  Bu = ["ANTHROPIC_FOUNDRY_API_KEY", "ANTHROPIC_FOUNDRY_AUTH_TOKEN"],
  zS = [
    ...Kr,
    "ANTHROPIC_BASE_URL",
    "CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS",
    "CLAUDE_CODE_DISABLE_LEGACY_MODEL_REMAP",
    "AWS_REGION",
    "AWS_PROFILE",
    ...FS,
    "AWS_BEARER_TOKEN_BEDROCK",
    ...Bu,
    ...Ec,
    "ANTHROPIC_VERTEX_PROJECT_ID",
    "CLOUD_ML_REGION",
    "ANTHROPIC_FOUNDRY_RESOURCE",
  ],
  eY = [
    ...Kr,
    ...FS,
    "ANTHROPIC_BASE_URL",
    "AWS_REGION",
    "AWS_DEFAULT_REGION",
    "AWS_PROFILE",
    "CLOUD_ML_REGION",
    "ANTHROPIC_VERTEX_PROJECT_ID",
    "ANTHROPIC_FOUNDRY_RESOURCE",
    "ANTHROPIC_SMALL_FAST_MODEL_AWS_REGION",
    ...rr.map(([, f]) => f),
  ],
  tY = [
    ...zS,
    "AWS_ENDPOINT_URL_BEDROCK_RUNTIME",
    "AWS_ENDPOINT_URL_BEDROCK",
    "AWS_ENDPOINT_URL",
    "AWS_ENDPOINT_URL_STS",
    "AWS_ENDPOINT_URL_SSO",
    "AWS_ENDPOINT_URL_SSO_OIDC",
    "AWS_ENDPOINT_URL_SIGNIN",
    "ANTHROPIC_BEDROCK_REGION_PREFIX",
    "AWS_CONFIG_FILE",
    "AWS_SHARED_CREDENTIALS_FILE",
    "GOOGLE_APPLICATION_CREDENTIALS",
    "AWS_ACCESS_KEY_ID",
    "AWS_SECRET_ACCESS_KEY",
    "AWS_SESSION_TOKEN",
    ...ks,
  ],
  BS = [
    "AWS_BEARER_TOKEN_BEDROCK",
    "AWS_CONFIG_FILE",
    "AWS_SHARED_CREDENTIALS_FILE",
    "AWS_ACCESS_KEY_ID",
    "AWS_SECRET_ACCESS_KEY",
    "AWS_SESSION_TOKEN",
    "GOOGLE_APPLICATION_CREDENTIALS",
    ...Bu,
    "ANTHROPIC_BEDROCK_SERVICE_TIER",
  ],
  Qw = ["ANTHROPIC_BEDROCK_BASE_URL", "ANTHROPIC_BEDROCK_MANTLE_BASE_URL"];
function eN(f, M, F) {
  return;
}
function jS(f, M) {
  let F = new Map(Object.entries(f).map(([ue, me]) => [ue.toUpperCase(), me])),
    W = new Set(
      Object.entries(M ?? {})
        .filter(([, ue]) => ue.trim() !== "")
        .map(([ue]) => ue.toUpperCase()),
    ),
    K = Qw.map((ue) => F.get(ue)).find((ue) => ue !== void 0),
    V = K !== void 0 && eN(M, F.get("AWS_REGION"), K) !== void 0 ? ["AWS_BEARER_TOKEN_BEDROCK"] : [],
    Y = Boolean(F.get("AWS_CONFIG_FILE")) && F.get("AWS_ACCESS_KEY_ID") === "",
    q = W.has("AWS_PROFILE") || W.has("AWS_ACCESS_KEY_ID"),
    ee = W.has("AWS_CONFIG_FILE") || W.has("AWS_SHARED_CREDENTIALS_FILE"),
    ae = W.has("AWS_ACCESS_KEY_ID");
  if (!(ee || ae)) return { dropped: [], cleared: V };
  return {
    dropped: [
      "AWS_CONFIG_FILE",
      "AWS_SHARED_CREDENTIALS_FILE",
      ...(Y || ae || W.has("AWS_PROFILE") ? ["AWS_PROFILE"] : []),
      ...(Y && !q
        ? ["AWS_ACCESS_KEY_ID", "AWS_SECRET_ACCESS_KEY", "AWS_SESSION_TOKEN", "AWS_BEARER_TOKEN_BEDROCK"]
        : []),
    ],
    cleared: [
      ...V,
      ...(ae && !F.has("AWS_SESSION_TOKEN") && !W.has("AWS_SESSION_TOKEN") ? ["AWS_SESSION_TOKEN"] : []),
    ],
  };
}
var nY = [
    ...zS,
    "AWS_CONFIG_FILE",
    "AWS_SHARED_CREDENTIALS_FILE",
    "GOOGLE_APPLICATION_CREDENTIALS",
    "AWS_ACCESS_KEY_ID",
    "AWS_SECRET_ACCESS_KEY",
    "AWS_SESSION_TOKEN",
    "ANTHROPIC_BEDROCK_SERVICE_TIER",
    ...Object.values(qw),
    "ANTHROPIC_DEFAULT_MODEL",
    "ANTHROPIC_SMALL_FAST_MODEL",
    "ANTHROPIC_SMALL_FAST_MODEL_AWS_REGION",
    ...rr.map(([, f]) => f),
    "ANTHROPIC_CUSTOM_HEADERS",
    "CLAUDE_CODE_AUTO_MODE_SERVER",
  ],
  GS = ["availableModels", "availableModelsMatch", "modelPicker"];
var HS = ["AWS_PROFILE", "AWS_ACCESS_KEY_ID", "AWS_CONFIG_FILE", "AWS_SHARED_CREDENTIALS_FILE", ...ks],
  oY = {
    bedrock: ["AWS_BEARER_TOKEN_BEDROCK", ...HS],
    mantle: ["AWS_BEARER_TOKEN_BEDROCK", ...HS],
    vertex: ["GOOGLE_APPLICATION_CREDENTIALS", "GCE_METADATA_HOST", "GCE_METADATA_IP"],
    foundry: [
      ...Bu,
      "AZURE_CLIENT_SECRET",
      "AZURE_CLIENT_CERTIFICATE_PATH",
      "AZURE_FEDERATED_TOKEN_FILE",
      "AZURE_PASSWORD",
      "AZURE_CONFIG_DIR",
      "AZD_CONFIG_DIR",
      "IDENTITY_ENDPOINT",
      "MSI_ENDPOINT",
      "AZURE_POD_IDENTITY_AUTHORITY_HOST",
    ],
  };
var tN = ["enabled", "enabledPlatforms", "network.covers"],
  Ws = "network.allowedDomains",
  nN = "WebFetch",
  oN = ["autoAllowBashIfSandboxed"],
  rN = new Set(["OTEL_LOG_MANAGED_SETTINGS", "CLAUDE_CODE_GATEWAY_HINT_HEADERS"]);
function $u(f, M = "enabling", F = !1) {
  if (!f)
    return {
      shellSettings: {},
      envVars: {},
      sandboxSettings: {},
      isolationSettings: {},
      hasHooks: !1,
      payloadSlots: {},
    };
  let W = [
      ["top", f],
      ...Ks(f),
      ...Ks(f).map(([ue]) => [ue, { slotPresent: !0 }]),
      ...In.map((ue) => [
        `policyHelpers.${ue}`,
        { outputBehavior: ho(f, `policyHelpers.${ue}.outputBehavior`) },
      ]),
    ],
    K = (F ? W : []).flatMap(([ue, me]) =>
      (Ku(ho(me, "permissions.allow")) ?? [])
        .filter((_e) => {
          let Ce = Ta(_e);
          return Ce.toolName === nN && Ce.ruleContent?.startsWith("domain:");
        })
        .map((_e) => [ue, _e]),
    ),
    V = VS(f, W, M, K),
    Y = sN(f, W, M, K);
  iN([V, ...Y.map(([, ue]) => ue)]);
  let q = {};
  for (let [ue, me] of Y) {
    let _e = {
      shellSettings: me.hasHooks ? { ...me.shellSettings, hooks: Ko(me.hooks) } : me.shellSettings,
      envVars: me.envVars,
      sandboxSettings: me.sandboxSettings,
      isolationSettings: me.isolationSettings,
    };
    if (XS(_e)) q[ue] = _e;
  }
  let { sandboxSwitches: ee, ...ae } = V;
  return { ...ae, payloadSlots: q };
}
function VS(f, M, F, W) {
  let K = {},
    V;
  for (let We of rm) {
    let rt = f[We];
    if (We === "policyHelpers") {
      if (rt !== null && typeof rt === "object")
        for (let ye of In) {
          let Re = eh(Ot(rt, ye));
          if (Re) {
            if (((K[`policyHelpers.${ye}`] = Re.command), Re.scriptSize))
              ((V ??= {}), (V[`policyHelpers.${ye}`] = Re.scriptSize));
          }
        }
      continue;
    }
    let Ge;
    if (typeof rt === "string") Ge = rt;
    else if (rt !== null && typeof rt === "object" && "command" in rt && typeof rt.command === "string")
      Ge = rt.command;
    if (Ge !== void 0 && Ge.length > 0) K[We] = Ge;
  }
  let Y = ih(f);
  for (let [We, rt] of SN(f, Y, M, F))
    K[`extraKnownMarketplaces[${s(We)}].listedMods`] = Ko({
      source: Object.hasOwn(Y ?? {}, We) ? (Y?.[We]?.source ?? null) : null,
      arming: yN(M, rt),
    });
  if (Y && typeof Y === "object")
    for (let [We, rt] of Object.entries(Y)) {
      let Ge = rt?.source;
      if (!Ge || typeof Ge !== "object") continue;
      if (Ge.source === "url" && typeof Ge.headersHelper === "string" && Ge.headersHelper.length > 0)
        K[`extraKnownMarketplaces[${s(We)}].source.headersHelper`] = KS(Ge.headersHelper, "url", Ge.url);
      if (Ge.source === "settings" && Array.isArray(Ge.plugins)) {
        let ye = new Map();
        for (let Re of Ge.plugins) {
          let Ye = s(Re?.name),
            et = ye.get(Ye) ?? 0;
          ye.set(Ye, et + 1);
          let Ht = Re?.source;
          if (
            Ht !== null &&
            typeof Ht === "object" &&
            "source" in Ht &&
            Ht.source === "command" &&
            "command" in Ht &&
            typeof Ht.command === "string" &&
            Ht.command.length > 0
          )
            K[`extraKnownMarketplaces[${s(We)}].plugins[${s(Re.name)}][${et}].source.command`] =
              Ht.command;
          if (typeof Re?.headersHelper === "string" && Re.headersHelper.length > 0) {
            let _t = Re.source,
              Lt = _t !== null && typeof _t === "object";
            K[`extraKnownMarketplaces[${s(We)}].plugins[${s(Re.name)}][${et}].headersHelper`] = KS(
              Re.headersHelper,
              Lt && "source" in _t ? _t.source : void 0,
              Lt && "url" in _t ? _t.url : void 0,
            );
          }
        }
      }
    }
  let q = eg(f).sandbox,
    ee = {},
    ae = {
      enabled: ho(q, "enabled"),
      enabledPlatforms: ho(q, "enabledPlatforms"),
      "network.covers": ho(q, "network.covers"),
      [Ws]: ho(q, Ws),
    };
  if (D(q)) {
    let { [Ws]: We, ...rt } = ae;
    for (let Ge of Oc) {
      let ye = _N(q[Ge]);
      if (ye) K[`sandbox.${Ge}`] = Ko({ value: ye, ...rt });
    }
    for (let Ge of [...sm, ...(bn() ? oN : [])]) {
      let ye = ho(q, Ge);
      if (aN(Ge, ye))
        ee[`sandbox.${Ge}`] = Ko({
          value: ye,
          ...rt,
          ...(ZS.has(Ge) && { allowedDomains: Ku(ae[Ws]), ...(W.length > 0 && { webFetchRules: W }) }),
        });
    }
  }
  let ue = f.isolation,
    me = {};
  for (let We of im) {
    let rt = ho(ue, We);
    if (lN(We, rt)) me[`isolation.${We}`] = Ko({ value: rt });
  }
  let _e = {};
  if (f.env && typeof f.env === "object")
    for (let [We, rt] of Object.entries(f.env)) {
      if (rt === void 0) continue;
      let Ge = String(rt);
      if (Ge.length > 0 && !rN.has(We.toUpperCase()) && !lm(We, Ge)) _e[We] = Ge;
    }
  let Ce =
    f.hooks !== void 0 &&
    f.hooks !== null &&
    typeof f.hooks === "object" &&
    Object.keys(f.hooks).length > 0;
  return {
    shellSettings: K,
    inlineHelperScriptSizes: V,
    envVars: _e,
    sandboxSettings: ee,
    isolationSettings: me,
    hasHooks: Ce,
    hooks: Ce ? f.hooks : void 0,
    sandboxSwitches: ae,
  };
}
function sN(f, M, F, W) {
  return Ks(f).map(([K, V]) => [K, VS(V, M, F, W)]);
}
function Ks(f) {
  let M = [];
  for (let F of JS) {
    let W = `policyHelpers.${F}`,
      K = ho(f, W);
    if (!H(K)) continue;
    let { policyHelper: V, policyHelpers: Y, ...q } = K;
    M.push([W, q]);
  }
  return M;
}
function Wu(f) {
  return In.find((M) => f === `policyHelpers.${M}.defaultSettings`);
}
function YS(f, M) {
  let F = Wu(M);
  return F !== void 0 && ho(f, `policyHelpers.${F}.outputBehavior`) === "merge";
}
function iN(f) {
  let M = f.map(
      (W) =>
        Object.keys(W.sandboxSettings).length > 0 ||
        Oc.some((K) => W.shellSettings[`sandbox.${K}`] !== void 0),
    ),
    F = f.map((W) => [...ZS].some((K) => W.sandboxSettings[`sandbox.${K}`] !== void 0));
  f.forEach((W, K) => {
    if (M.some((V, Y) => V && Y !== K))
      for (let V of tN) {
        let Y = W.sandboxSwitches[V];
        if (Y !== void 0) W.sandboxSettings[`sandbox.${V}`] = Ko({ value: Y });
      }
    if (F.some((V, Y) => V && Y !== K)) {
      let V = W.sandboxSwitches[Ws];
      if (V !== void 0) W.sandboxSettings[`sandbox.${Ws}`] = Ko({ value: Ku(V) ?? V });
    }
  });
}
var JS = [...In.map((f) => `${f}.defaultSettings`), "default"];
function ju(f) {
  let M = [];
  for (let F of JS) {
    let W = `policyHelpers.${F}`,
      K = f.payloadSlots[W];
    if (K !== void 0 && XS(K)) M.push([W, K]);
  }
  return M;
}
function XS(f) {
  return (
    Object.keys(f.shellSettings).length > 0 ||
    Object.keys(f.envVars).length > 0 ||
    Object.keys(f.sandboxSettings).length > 0 ||
    Object.keys(f.isolationSettings).length > 0
  );
}
var ZS = new Set(["credentials", "network.tlsTerminate"]);
function Ku(f) {
  return Array.isArray(f) ? c(f.filter((M) => typeof M === "string")).sort() : void 0;
}
function ho(f, M) {
  let F = f;
  for (let W of M.split(".")) {
    if (!D(F)) return;
    F = F[W];
  }
  return F;
}
function aN(f, M) {
  if (M === void 0 || M === null || M === !1) return !1;
  if (Array.isArray(M) && M.length === 0) return !1;
  if (f === "limits") return M !== "all";
  return !(f === "credentials" && cN(M));
}
function lN(f, M) {
  if (M === void 0 || M === null) return !1;
  switch (f) {
    case "required":
      return M !== !1;
    case "egress":
      return (
        !H(M) ||
        Object.entries(M).some(([F, W]) =>
          dN.has(F) ? W !== void 0 && W !== null && !(Array.isArray(W) && W.length === 0) : W !== void 0,
        )
      );
  }
}
var dN = new Set(["allowedHosts", "deniedHosts"]);
function cN(f) {
  if (typeof f !== "object" || f === null) return !1;
  return Object.entries(f).every(([M, F]) => {
    if (F === void 0) return !0;
    if (M === "files" || M === "envVars")
      return Array.isArray(F) && F.every((W) => D(W) && W.mode === "deny");
    if (M === "sigv4")
      return (
        typeof F === "object" &&
        F !== null &&
        Object.values(F).every((W) => W === void 0 || W === "deny")
      );
    if (M === "preset") return F === "standard";
    return M === "allowPlaintextInject" && F === !1;
  });
}
function uN(f) {
  return Object.keys(f.shellSettings).some(pN);
}
function pN(f) {
  return In.some((M) => f === `policyHelpers.${M}`);
}
function qS(f) {
  return (
    uN(f) ||
    Object.keys(f.shellSettings).some((M) => M.startsWith("extraKnownMarketplaces[")) ||
    ju(f).length > 0
  );
}
function fN(f) {
  return f === "sh" || f === "pwsh";
}
function QS(f) {
  return eh(f)?.command;
}
function eh(f) {
  if (!D(f)) return;
  let { path: M, script: F, interpreter: W, timeoutMs: K, refreshIntervalMs: V } = f,
    Y,
    q;
  if (typeof M === "string" && M) Y = M;
  else if (typeof F === "string" && F && fN(W)) ((Y = { interpreter: W, script: mN(F) }), (q = gN(F)));
  else return;
  return { command: s([Y, K ?? null, V ?? null]), scriptSize: q };
}
function gN(f) {
  return {
    bytes: Buffer.byteLength(f, "utf8"),
    lines:
      Es(
        f,
        `
`,
      ) +
      (f.endsWith(`
`)
        ? 0
        : 1),
  };
}
function mN(f) {
  return Je(s(f));
}
function _N(f) {
  if (typeof f === "string") return f || void 0;
  if (
    f === null ||
    typeof f !== "object" ||
    !("command" in f) ||
    typeof f.command !== "string" ||
    !f.command
  )
    return;
  let M = "args" in f && Array.isArray(f.args) ? f.args.map(String) : [];
  return s([f.command, ...M]);
}
function EN(f) {
  return Ko(th(f));
}
function th(f) {
  return {
    shellSettings: f.shellSettings,
    envVars: f.envVars,
    sandboxSettings: Object.keys(f.sandboxSettings).length > 0 ? f.sandboxSettings : void 0,
    ...$S(f),
    hooks: f.hooks,
    payloadSlots:
      ju(f).length > 0
        ? Object.fromEntries(
            ju(f).map(([M, F]) => {
              let { isolationSettings: W, ...K } = F;
              return [M, { ...K, ...$S(F) }];
            }),
          )
        : void 0,
  };
}
function $S(f) {
  return Object.keys(f.isolationSettings).length > 0 ? { isolationSettings: f.isolationSettings } : {};
}
function Gu(f) {
  return [f.prependPlugins, f.appendPlugins]
    .flatMap((M) => (Array.isArray(M) ? M : []))
    .filter((M) => typeof M === "string");
}
function nh(f) {
  return H(f.enabledPlugins)
    ? Object.entries(f.enabledPlugins)
        .filter(([, M]) => M !== !1 && !Array.isArray(M))
        .map(([M]) => M)
    : [];
}
function WS(f) {
  return xi(f).marketplace;
}
function SN(f, M, F, W) {
  if (W === "nothing") return new Map();
  let K = F.flatMap(([, ae]) => Gu(ae)).map(jn),
    V = F.flatMap(([, ae]) => nh(ae)).map(jn),
    Y = Object.keys(M ?? {}),
    q = Gu(f)
      .map(jn)
      .filter((ae) => !ae.endsWith(`@${jr}`))
      .flatMap((ae) => WS(ae) ?? [])
      .filter((ae) => !Y.some((ue) => jn(ue) === ae)),
    ee = new Map();
  for (let ae of [...Y, ...q]) {
    let ue = jn(ae),
      me = ho(M?.[ae], "source.source"),
      _e = W === "enabling" && Y.includes(ae) && me !== "directory" && me !== "file",
      Ce = [...K, ...(_e ? V : [])].filter((We) => WS(We) === ue);
    if (Ce.length > 0) ee.set(ae, Ce);
  }
  return ee;
}
function oh(f, M, F = "nothing") {
  let W = hN(f),
    K = F === "nothing" ? W.flatMap(Gu) : [],
    V = [...K, ...W.flatMap(nh)],
    Y = [f.prependPlugins, f.appendPlugins]
      .filter((ee) => F !== "nothing" && Kt(ee) && ee.every((ae) => typeof ae === "string"))
      .flatMap((ee) => ee ?? []),
    q = W.flatMap((ee) => {
      let ae = Object.entries(ih(ee) ?? {}).filter(
        ([, ue]) =>
          D(ue) && (K.length > 0 || (ue.source?.source !== "directory" && ue.source?.source !== "file")),
      );
      return ae.length === 0
        ? []
        : [{ prependPlugins: Y, extraKnownMarketplaces: Object.fromEntries(ae) }];
    });
  return V.length === 0 || q.length + K.length === 0 ? [] : (M(q, V) ?? V);
}
function hN(f) {
  return [f, ...Ks(f).map(([, M]) => M)];
}
function yN(f, M) {
  let F = new Set(M);
  return f.flatMap(([W, K]) =>
    [
      "enabledPlugins",
      "prependPlugins",
      "appendPlugins",
      "managedSourcesBehavior",
      "outputBehavior",
      "slotPresent",
    ].flatMap((V) => {
      let Y = K[V],
        q = V === "enabledPlugins" ? H(Y) : Array.isArray(Y);
      if (Y === void 0) return [];
      if (!q) return [[W, `${V}:whole`, Y]];
      return (H(Y) ? Object.entries(Y).sort() : [Y].flat().map((ae) => [ae]))
        .filter(([ae]) => typeof ae !== "string" || F.has(jn(ae)))
        .map((ae) => [W, V, ...ae]);
    }),
  );
}
function Ko(f) {
  return s(Zi(f));
}
function Vu(f) {
  return Je(EN(f));
}
function rh(f, M, F) {
  if (Vu(M) === f) return !0;
  return typeof F === "string" && F.length > 0 && Je(Ko({ ...th(M), claudeMd: F })) === f;
}
function KS(f, M, F) {
  return s([f, typeof M === "string" ? M : null, typeof F === "string" ? F : null]);
}
var ON = new Set(["dns", "unix", "ipv4", "ipv6"]),
  wY = new Set([
    ...ON,
    "http",
    "https",
    "ws",
    "wss",
    "ftp",
    "file",
    "grpc",
    "grpcs",
    "otlp",
    "xds",
    "tcp",
    "udp",
    "tls",
    "h2",
    "h2c",
    "http2",
  ]);
function sh(f) {
  return f.replace(/[^\x20-\x7e]/gu, "?");
}
function ih(f) {
  let M = f.extraKnownMarketplaces;
  if (M !== void 0 && M !== null) return M;
  let F = f;
  for (let { alias: W, canonical: K } of Xo) {
    if (K !== "extraKnownMarketplaces") continue;
    let V = F[W];
    if (V !== void 0 && V !== null && typeof V === "object") return V;
  }
  return;
}
function Yu() {
  let f = Zn();
  return f !== void 0 && Ut(f);
}
function Vs() {
  let f = l(),
    M = f === "wsl" && !Yu() ? "linux" : f;
  switch (M) {
    case "unknown":
      return { platform: M, chain: [] };
    default:
      return { platform: M, chain: Nu(M) };
  }
}
var ah = 512;
function qi(f) {
  return f.map(RN);
}
function RN(f) {
  let {
      file: M,
      severity: F,
      docLink: W,
      statusOnly: K,
      startupFatal: V,
      loadedWithoutGuardHook: Y,
      errorClass: q,
      errno: ee,
      unreadCause: ae,
      preserveOnWrite: ue,
      mcpErrorMetadata: me,
      userWritable: _e,
      wslIgnored: Ce,
      substituted: We,
      onlySubstitutes: rt,
      removal: Ge,
      accepted: ye,
      unattendedSafe: Re,
      line: Ye,
      column: et,
      path: Ht,
      message: _t,
      detail: Lt,
      expected: Gt,
      suggestion: $t,
      invalidValue: jt,
      ...De
    } = f,
    be = De;
  return {
    file: M,
    severity: F,
    docLink: W,
    statusOnly: K,
    startupFatal: V,
    loadedWithoutGuardHook: Y,
    errorClass: q,
    errno: ee,
    unreadCause: ae,
    preserveOnWrite: ue,
    mcpErrorMetadata: me,
    userWritable: _e,
    wslIgnored: Ce,
    substituted: We,
    onlySubstitutes: rt,
    removal: Ge,
    accepted: ye,
    unattendedSafe: Re,
    line: Ye,
    column: et,
    path: Ys(Ht),
    message: Ys(_t),
    detail: Lt === void 0 ? void 0 : Ys(Lt),
    expected: Gt === void 0 ? void 0 : Ys(Gt),
    suggestion: $t === void 0 ? void 0 : Ys($t),
    invalidValue: typeof jt === "string" ? Ys(jt) : void 0,
  };
}
function Ys(f) {
  let M = sh(f.replace(/\s+/gu, " "));
  return M.length > ah ? `${M.slice(0, ah - 1)}…` : M;
}
A();
var Vo = "https://code.claude.com/docs/en",
  AN = [
    {
      matches: (f) => f.path === "permissions.defaultMode" && f.code === "invalid_value",
      tip: {
        suggestion:
          'Valid modes: "acceptEdits" (auto-accept file edits), "plan" (analysis only), "bypassPermissions" (auto-accept all), or "default" (standard behavior)',
        docLink: `${Vo}/iam#permission-modes`,
      },
    },
    {
      matches: (f) => f.path === "apiKeyHelper" && f.code === "invalid_type",
      tip: {
        suggestion:
          'Provide a shell command that outputs your API key to stdout. The script should output only the API key. Example: "/bin/generate_temp_api_key.sh"',
      },
    },
    {
      matches: (f) => f.path === "cleanupPeriodDays" && f.code === "too_small",
      tip: {
        suggestion:
          'cleanupPeriodDays must be at least 1. To keep transcripts for a long time, set a large number (e.g. 3650 for ~10 years). To disable transcript writes entirely, remove this setting and use the --no-session-persistence CLI flag or the SDK persistSession:false option instead. (0 is rejected because it previously silently disabled all transcript writes, which users setting it to mean "never clean up" did not expect.)',
      },
    },
    {
      matches: (f) => f.path.startsWith("env.") && f.code === "invalid_type",
      tip: {
        suggestion:
          'Environment variables must be strings. Wrap numbers and booleans in quotes. Example: "DEBUG": "true", "PORT": "3000"',
        docLink: `${Vo}/settings#environment-variables`,
      },
    },
    {
      matches: (f) =>
        (f.path === "permissions.allow" || f.path === "permissions.deny") &&
        f.code === "invalid_type" &&
        f.expected === "array",
      tip: {
        suggestion:
          'Permission rules must be in an array. Format: ["Tool(specifier)"]. Examples: ["Bash(npm run build)", "Edit(docs/**)", "Read(~/.zshrc)"]. Use * for wildcards.',
      },
    },
    {
      matches: (f) => f.path === "hooks" && f.code === "unrecognized_keys",
      tip: {
        suggestion:
          "Not a recognized hook event. Common events: PreToolUse, PostToolUse, UserPromptSubmit, SessionStart, SessionEnd, Stop. Check spelling and capitalization.",
        docLink: `${Vo}/hooks`,
      },
    },
    {
      matches: (f) =>
        /\.hooks\.\d+\.command$/.test(f.path) && f.code === "invalid_type" && f.received === "undefined",
      tip: {
        suggestion:
          'Command hooks require `command`. For exec form (no shell), set `command` to the executable and `args` to its arguments: {"type": "command", "command": "echo", "args": ["hi"]}. For shell form, set `command` to the full shell string: {"type": "command", "command": "echo hi"}.',
        docLink: `${Vo}/hooks#exec-form-and-shell-form`,
      },
    },
    {
      matches: (f) => f.path.includes("hooks") && f.code === "invalid_type",
      tip: {
        suggestion:
          'Hooks use a matcher + hooks array. The matcher is a string: a tool name ("Bash"), pipe-separated list ("Edit|Write"), or empty to match all. Example: {"PostToolUse": [{"matcher": "Edit|Write", "hooks": [{"type": "command", "command": "echo Done"}]}]}',
      },
    },
    {
      matches: (f) => f.code === "invalid_type" && f.expected === "boolean",
      tip: { suggestion: 'Use true or false without quotes. Example: "includeCoAuthoredBy": true' },
    },
    {
      matches: (f) => f.code === "unrecognized_keys",
      tip: {
        suggestion: "Check for typos or refer to the documentation for valid fields",
        docLink: `${Vo}/settings`,
      },
    },
    {
      matches: (f) => f.code === "invalid_value" && f.enumValues !== void 0,
      tip: { suggestion: void 0 },
    },
    {
      matches: (f) =>
        f.code === "invalid_type" && f.expected === "object" && f.received === null && f.path === "",
      tip: {
        suggestion:
          "Check for missing commas, unmatched brackets, or trailing commas. Use a JSON validator to identify the exact syntax error.",
      },
    },
    {
      matches: (f) => f.path === "permissions.additionalDirectories" && f.code === "invalid_type",
      tip: {
        suggestion:
          'Must be an array of directory paths. Example: ["~/projects", "/tmp/workspace"]. You can also use --add-dir flag or /add-dir command',
        docLink: `${Vo}/iam#working-directories`,
      },
    },
  ],
  CN = {
    permissions: `${Vo}/iam#configuring-permissions`,
    env: `${Vo}/settings#environment-variables`,
    hooks: `${Vo}/hooks`,
  };
function lh(f) {
  let M = AN.find((W) => W.matches(f));
  if (!M) return null;
  let F = { ...M.tip };
  if (f.code === "invalid_value" && f.enumValues && !F.suggestion)
    F.suggestion = `Valid values: ${f.enumValues.map((W) => `"${W}"`).join(", ")}`;
  if (!F.docLink && f.path) F.docLink = CN[Vt(f.path, ".")];
  return F;
}
var m1 = r(() => NS(Bs(), { strictPolicyHelperKeys: !0 }).strict());
function dh(f) {
  return f.code === "invalid_type";
}
function ch(f) {
  return f.code === "invalid_value";
}
function bN(f) {
  return f.code === "unrecognized_keys";
}
function uh(f) {
  return f.code === "too_small";
}
function mh(f) {
  return f.severity !== "warning" && !f.loadedWithoutGuardHook;
}
var TN =
  'a PreToolUse/PermissionRequest hook that cannot be loaded does not run, nor does any other hook of the document where "hooks" is listed here as ignored; fix or remove the entry. The managed settings document is not skipped for it, unlike a user or project settings file';
function _h(f) {
  return f.map((M) =>
    M.severity !== "warning" && M.message.includes(Lo)
      ? { ...M, message: M.message.replace(Lo, () => TN), loadedWithoutGuardHook: !0 }
      : M,
  );
}
function kl(f) {
  if (f.severity === "warning" && !f.startupFatal) return { ...f, userWritable: !0 };
  let { startupFatal: M, loadedWithoutGuardHook: F, ...W } = f;
  return { ...W, severity: "warning", statusOnly: !0, userWritable: !0 };
}
function Gn(f) {
  if (f === null) return "null";
  if (f === void 0) return "undefined";
  if (Array.isArray(f)) return "array";
  return typeof f;
}
function ph(f) {
  let M = f.match(/received (\w+)/);
  return M ? M[1] : void 0;
}
function Qi(f, M) {
  return f.issues
    .flatMap((W) => {
      if (W.code !== "invalid_union" || W.path.join(".") !== "attribution") return [W];
      let K = W.errors.flat().filter((V) => V.path.length > 0);
      return K.length > 0 ? K.map((V) => ({ ...V, path: [...W.path, ...V.path] })) : [W];
    })
    .map((W) => {
      let K = W.path.map(String).join("."),
        V = W.message,
        Y,
        q,
        ee,
        ae,
        ue;
      if (ch(W))
        ((q = W.values.map((_e) => String(_e))), (ee = q.join(" | ")), (ae = void 0), (ue = void 0));
      else if (dh(W)) ((ee = W.expected), (ae = ph(W.message) ?? Gn(W.input)));
      else if (uh(W)) ee = String(W.minimum);
      else if (W.code === "custom" && "params" in W) ((ae = W.params.received), (ue = ae));
      let me = lh({
        path: K,
        code: W.code,
        expected: ee,
        received: ae,
        enumValues: q,
        message: W.message,
        value: ae,
      });
      if (ch(W))
        ((Y = q?.map((_e) => `"${_e}"`).join(", ")), (V = `Invalid value. Expected one of: ${Y}`));
      else if (dh(W)) {
        let _e = ph(W.message) ?? Gn(W.input);
        if (W.expected === "object" && _e === "null" && K === "") V = "Invalid or malformed JSON";
        else V = `Expected ${W.expected}, but received ${_e}`;
      } else if (bN(W)) {
        let _e = W.keys.join(", ");
        V = `Unrecognized ${Ee(W.keys.length, "field")}: ${_e}`;
      } else if (uh(W)) {
        if (W.origin === "number" || W.origin === "int")
          V = `Number must be ${W.inclusive ? "greater than or equal to" : "greater than"} ${W.minimum}`;
        Y = String(W.minimum);
      }
      return {
        file: M,
        path: K,
        message: V,
        expected: Y,
        invalidValue: ue,
        suggestion: me?.suggestion,
        docLink: me?.docLink,
      };
    });
}
function Ju(f, M) {
  let F = Ur(f),
    W = F.copy,
    K = [];
  if (W && typeof W === "object") {
    let _e = W;
    for (let Ce of ["policyHelper", "policyHelpers"])
      if (_e[Ce] !== void 0) {
        if (_e[Ce] !== null) K.push(Ce);
        delete _e[Ce];
      }
  }
  let V = new Map(),
    Y = Js(Dl(W, F), M),
    q = [
      ...Y,
      ...Xs(W, M, { mcpServerEntrySalvageOnly: !0, policySource: !0, marketplacePatternIndexMapOut: V }),
    ],
    ee = M.startsWith("policyHelpers.") ? "payload" : "managedSettings",
    ae = ZN(W);
  if (ae !== void 0)
    return {
      error: `${ee} rejected: strictPluginOnlyCustomization: ${ae}`,
      warnings: q,
      strippedKeys: K,
    };
  let ue = qN(W);
  if (ue !== void 0)
    return { error: `${ee} rejected: allowedProviders: ${ue}`, warnings: q, strippedKeys: K };
  if (Y.some((_e) => _e.severity === "fatal"))
    return {
      error: `${ee} rejected: hooks: written as nested arrays with values more than ${sr} levels deep, which may hold a PreToolUse/PermissionRequest hook that cannot be loaded; write "hooks" as an object of event names`,
      warnings: q,
      strippedKeys: K,
    };
  let me = Xi(W).safeParse(W);
  if (!me.success) {
    let _e = me.error.issues
      .slice(0, 3)
      .map((Ce) => {
        let We = FN(Ce.path, V);
        return We.length ? `${We.join(".")}: ${Ce.message}` : Ce.message;
      })
      .join("; ");
    return { error: `${ee} rejected: ${_e}`, warnings: q, strippedKeys: K };
  }
  return (
    QN(W, me.data),
    { settings: me.data, warnings: q, strippedKeys: K, ...(e(W) && Ll(W, me.data, M)) }
  );
}
function PN(f, M, F) {
  if (!f || typeof f !== "object") return [];
  let W = f;
  if (!W.permissions || typeof W.permissions !== "object") return [];
  let K = W.permissions,
    V = [],
    Y = new Map();
  for (let q of ["allow", "deny", "ask"]) {
    let ee = K[q];
    if (!Array.isArray(ee)) continue;
    let ae = ee.filter((ue) => {
      if (typeof ue !== "string")
        return (
          V.push({
            file: M,
            path: `permissions.${q}`,
            message: `Non-string value in ${q} array was removed`,
            severity: "warning",
            invalidValue: ue,
          }),
          !1
        );
      let me = hu(ue, q);
      if (!me.valid) {
        let _e = `Invalid permission rule "${ue}" was skipped: ${me.error}`;
        if (me.suggestion) _e += `. ${me.suggestion}`;
        return (
          V.push({
            file: M,
            path: `permissions.${q}`,
            message: _e,
            severity: "warning",
            invalidValue: ue,
          }),
          !1
        );
      }
      return !0;
    });
    if (F?.policySource && q !== "allow" && ee.length > 0 && ae.length === 0) {
      if (!F.strictParseFollows) continue;
      Y.set(q, "unreadable");
    } else if (ae.length < ee.length) Y.set(q, "trimmed");
    K[q] = ae;
  }
  return (
    Uu(
      "permissions",
      K,
      (q) => Y.get(q),
      (q) =>
        V.push({
          file: M,
          path: q.path,
          message: q.message,
          severity: "warning",
          ...(q.substituted && { substituted: q.substituted }),
        }),
    ),
    V
  );
}
var IN = new Set(Pe),
  wN = sr / 2;
function NN(f) {
  let M = [{ array: f, depth: 1 }];
  for (let F = M.pop(); F; F = M.pop())
    for (let W of F.array)
      if (Array.isArray(W)) M.push({ array: W, depth: F.depth + 1 });
      else if (F.depth >= wN && (W === null || (e(W) && Object.values(W).includes(null)))) return !0;
  return !1;
}
function fh(f, M) {
  let F = Ju(M, f);
  return !("error" in F) && !F.warnings.some((W) => W.severity === "fatal");
}
function kN(f, M) {
  if (!e(f) || !Du().safeParse(f).success) return M;
  let F = { ...f },
    W = !0;
  for (let K of In) {
    let V = f[K];
    if (!e(V)) continue;
    let Y = V.defaultSettings;
    if (fh(`policyHelpers.${K}.defaultSettings`, Y)) F[K] = { ...V, defaultSettings: void 0 };
    W &&= e(Y) && sl(Y.hooks);
  }
  if (W && fh("policyHelpers.default", f.default)) delete F.default;
  return { ...M, policyHelpers: F };
}
function DN(f, M, F) {
  if (!f || typeof f !== "object") return [];
  let W = eu(f, tu);
  if (W && F?.policySource && e(f)) W = eu(kN(f.policyHelpers, f), tu);
  return [
    ...(W
      ? [
          {
            file: M,
            path: "hooks",
            message: `PreToolUse/PermissionRequest hooks are declared outside "hooks" (at the top level or under another key) — ${Lo}.`,
            severity: "fatal",
            docLink: "https://code.claude.com/docs/en/hooks",
          },
        ]
      : []),
    ...LN(f, M),
  ];
}
function LN(f, M) {
  if (!("hooks" in f)) return [];
  if (f.hooks === null || typeof f.hooks !== "object" || Array.isArray(f.hooks)) {
    let K = Gn(f.hooks);
    if (Array.isArray(f.hooks) && (f.hooks.some(e) || sl(f.hooks) || NN(f.hooks)))
      return [
        {
          file: M,
          path: "hooks",
          message: `"hooks" must be an object mapping event names to matcher arrays; received ${K} — ${Lo}.`,
          invalidValue: K,
          docLink: "https://code.claude.com/docs/en/hooks",
        },
      ];
    return (
      delete f.hooks,
      [
        {
          file: M,
          path: "hooks",
          message: `"hooks" must be an object mapping event names to matcher arrays; received ${K}. This field was ignored.`,
          severity: "warning",
          invalidValue: K,
          docLink: "https://code.claude.com/docs/en/hooks",
        },
      ]
    );
  }
  let F = f.hooks;
  if (rl(F))
    return [
      {
        file: M,
        path: "hooks",
        message: `"hooks" must be an object mapping event names to matcher arrays; received a single matcher — ${Lo}.`,
        docLink: "https://code.claude.com/docs/en/hooks",
      },
    ];
  let W = [];
  for (let K of Object.keys(F)) {
    let V = gr(K);
    if (!IN.has(K)) {
      if (Br(F[K], 3, { matchersCount: !Array.isArray(F[K]) })) {
        W.push({
          file: M,
          path: `hooks.${V}`,
          message: `"${V}" is not a hook event, but it holds PreToolUse/PermissionRequest hooks — ${Lo}.`,
          docLink: "https://code.claude.com/docs/en/hooks",
        });
        continue;
      }
      (delete F[K],
        W.push({
          file: M,
          path: `hooks.${V}`,
          message: `Unknown hook event "${V}" was ignored. Valid events: ${Pe.join(", ")}`,
          severity: "warning",
          invalidValue: V,
          docLink: "https://code.claude.com/docs/en/hooks",
          preserveOnWrite: !0,
        }));
      continue;
    }
    if (!Array.isArray(F[K])) {
      let Y = F[K],
        q = Gn(Y);
      if ((Li.has(K) && Y !== null) || Br(Y, 3, { matchersCount: !1 })) {
        W.push({
          file: M,
          path: `hooks.${V}`,
          message: `Hook event "${V}" must be an array of matchers; received ${q} — ${Lo}.`,
          invalidValue: q,
          docLink: "https://code.claude.com/docs/en/hooks",
        });
        continue;
      }
      (delete F[K],
        W.push({
          file: M,
          path: `hooks.${V}`,
          message: `Hook event "${V}" must be an array of matchers; received ${q}. This entry was ignored.`,
          severity: "warning",
          invalidValue: q,
          docLink: "https://code.claude.com/docs/en/hooks",
          ...(Y !== null && { preserveOnWrite: !0 }),
        }));
    }
  }
  for (let [K, V] of Object.entries(F)) {
    let { stripped: Y, unloadableGuards: q } = aE(V, K);
    for (let ee of q)
      W.push({
        file: M,
        path: ee.aboutType ? `hooks.${K}.${ee.path}.type` : `hooks.${K}.${ee.path}`,
        message: `${ee.problem} — ${Lo}.${ee.aboutType ? ` Valid types: ${[...ol()].join(", ")}` : ""}`,
        severity: "fatal",
        invalidValue: ee.received,
        docLink: "https://code.claude.com/docs/en/hooks",
      });
    for (let ee of Y)
      W.push({
        file: M,
        path: ee.aboutType ? `hooks.${K}.${ee.path}.type` : `hooks.${K}.${ee.path}`,
        message: ee.aboutType
          ? `${ee.problem}; entry ignored. Valid types: ${[...ol()].join(", ")}`
          : `${ee.problem}; ${ee.hookIndex === void 0 ? "matcher" : "entry"} ignored.`,
        severity: "warning",
        invalidValue: ee.received,
        docLink: "https://code.claude.com/docs/en/hooks",
        preserveOnWrite: !0,
      });
  }
  if (W.length > 0 && Object.keys(F).length === 0) delete f.hooks;
  return W;
}
var vN = [
  { key: "allowedMcpServers", schema: bl },
  { key: "deniedMcpServers", schema: Tl },
];
function xN(f, M, F) {
  if (!f || typeof f !== "object") return [];
  let W = f,
    K = [];
  for (let { key: V, schema: Y } of vN) {
    if (!(V in W)) continue;
    if (!Array.isArray(W[V])) {
      if (F?.keepWholeFieldInvalid) continue;
      let ae = W[V];
      (delete W[V],
        K.push({
          file: M,
          path: V,
          message: `"${V}" must be an array; received ${Gn(ae)}. This field was ignored.`,
          severity: "warning",
          invalidValue: ae,
        }));
      continue;
    }
    let q = W[V],
      ee = [];
    for (let ae = 0; ae < q.length; ae++) {
      let ue = Y().safeParse(q[ae]);
      if (ue.success) ee.push(q[ae]);
      else
        K.push({
          file: M,
          path: `${V}[${ae}]`,
          message: `Invalid entry was ignored: ${ue.error.issues[0]?.message ?? "failed validation"}`,
          severity: "warning",
          invalidValue: q[ae],
        });
    }
    if (ee.length < q.length) W[V] = ee;
  }
  return K;
}
var MN = ["strictKnownMarketplaces", "blockedMarketplaces"];
function UN(f) {
  if (!e(f) || !Object.values(f).includes(null)) return;
  for (let M of Pl()) if (f[M] === null) delete f[M];
}
function HN(f, M, F) {
  if (!e(f)) return [];
  let W = [];
  for (let K of MN) {
    let V = f[K];
    if (!Array.isArray(V)) continue;
    let Y = [],
      q = [];
    for (let ee = 0; ee < V.length; ee++) {
      let ae = Hs().safeParse(V[ee]);
      if (!ae.success) {
        (Y.push(V[ee]), q.push(ee));
        continue;
      }
      let ue = Mu(ae.data);
      if (ue === null) {
        (Y.push(V[ee]), q.push(ee));
        continue;
      }
      if (K === "blockedMarketplaces") {
        (Y.push(V[ee]),
          q.push(ee),
          W.push({
            file: M,
            path: `${K}[${ee}]`,
            message: `Unenforceable entry was kept: ${ue}; it can never match a marketplace source, but marketplace restrictions stay active`,
            severity: "warning",
          }));
        continue;
      }
      W.push({
        file: M,
        path: `${K}[${ee}]`,
        message: `Invalid entry was ignored: ${ue}`,
        severity: "warning",
      });
    }
    if (Y.length < V.length) ((f[K] = Y), F?.set(K, q));
  }
  return W;
}
function FN(f, M) {
  let F = f[0],
    W = f[1];
  if (typeof F !== "string" || typeof W !== "number") return f;
  let K = M.get(F)?.[W];
  return K === void 0 ? f : [F, K, ...f.slice(2)];
}
function zN(f, M) {
  if (!e(f) || f.managedMcpServers === void 0) return [];
  let W = [],
    K = ml(f.managedMcpServers, (V, Y) =>
      W.push({
        file: M,
        path: V ? `managedMcpServers.${V}` : "managedMcpServers",
        message: V ? `Managed MCP server "${V}" was ignored: ${Y}` : Y,
        severity: "warning",
      }),
    );
  if (K === void 0) delete f.managedMcpServers;
  else f.managedMcpServers = K;
  return W;
}
function BN(f) {
  if (!f || typeof f !== "object") return;
  let M = f.source;
  if (!M || typeof M !== "object") return;
  let F = M.source;
  return typeof F === "string" ? F : void 0;
}
function jN(f) {
  if (!f || typeof f !== "object") return !1;
  let M = f.source;
  if (!M || typeof M !== "object") return !1;
  let F = M.plugins;
  return Array.isArray(F) && F.some(PE);
}
function GN(f, M) {
  if (!f || typeof f !== "object") return [];
  let F = f,
    W = "extraKnownMarketplaces";
  if (!(W in F)) return [];
  let K = F[W];
  if (!K || typeof K !== "object" || Array.isArray(K)) {
    let q = Gn(K);
    return (
      delete F[W],
      [
        {
          file: M,
          path: W,
          message: `"${W}" must be an object mapping marketplace names to declarations; received ${q}. This field was ignored.`,
          severity: "warning",
          invalidValue: q,
        },
      ]
    );
  }
  let V = K,
    Y = [];
  for (let q of Object.keys(V)) {
    let ee = Tu().safeParse(V[q]),
      ae,
      ue = !1;
    if (!ee.success) {
      let me = BN(V[q]);
      if ((me !== void 0 && !OE.has(me)) || jN(V[q])) continue;
      ae = IE(ee.error.issues);
    } else if (ee.data.source.source === "settings" && ee.data.source.name !== q)
      ae = `key "${no(q)}" must match the settings source name "${no(ee.data.source.name)}"`;
    if (ae !== void 0)
      (Y.push({
        file: M,
        path: `${W}.${no(q)}`,
        message: ue
          ? "Marketplace entry was ignored: its name reads like an official Anthropic or Claude marketplace. It stays in this file: rename it (the key and the source's name) to use it, or delete it. If /plugin also shows a marketplace of this name as refused, remove that one in /plugin → Marketplaces once this entry is renamed or deleted."
          : `Invalid marketplace entry was ignored: ${ae}`,
        severity: "warning",
        ...(ue && { preserveOnWrite: !0 }),
      }),
        delete V[q]);
  }
  return Y;
}
function $N(f, M) {
  if (!f || typeof f !== "object") return [];
  let F = f,
    W = "modelPicker";
  if (!(W in F)) return [];
  let K = F[W];
  if (!e(K) || !Array.isArray(K.options)) {
    let ee = e(K) ? `options: ${Gn(K.options)}` : Gn(K);
    return (
      delete F[W],
      [
        {
          file: M,
          path: W,
          message: `"${W}" must be an object with an "options" array of { model, label?, description?, behavesAs? } rows; received ${ee}. This field was ignored.`,
          severity: "warning",
          invalidValue: ee,
        },
      ]
    );
  }
  let V = [];
  if ("replaceBuiltInOptions" in K && typeof K.replaceBuiltInOptions !== "boolean") {
    let ee = Gn(K.replaceBuiltInOptions);
    (delete K.replaceBuiltInOptions,
      V.push({
        file: M,
        path: `${W}.replaceBuiltInOptions`,
        message: `"replaceBuiltInOptions" must be true or false; received ${ee}. This entry was ignored (the rows are added to the built-in lineup).`,
        severity: "warning",
        invalidValue: ee,
      }));
  }
  let Y = K.options,
    q = [];
  for (let ee = 0; ee < Y.length; ee++) {
    let ae = wu().safeParse(Y[ee]);
    if (ae.success) {
      q.push(Y[ee]);
      continue;
    }
    V.push({
      file: M,
      path: `${W}.options.${ee}`,
      message: `${KN(ae.error.issues[0])}. This row was ignored; the other rows still apply.`,
      severity: "warning",
    });
  }
  if (q.length !== Y.length) K.options = q;
  return V;
}
function WN(f, M) {
  if (!f || typeof f !== "object" || Array.isArray(f)) return [];
  let F = f;
  if (!("modelPricing" in F) || F.modelPricing === void 0) return [];
  let W = F.modelPricing;
  if (!W || typeof W !== "object" || Array.isArray(W))
    return (
      delete F.modelPricing,
      [
        {
          file: M,
          path: "modelPricing",
          message: `"modelPricing" must be an object; received ${Gn(W)}. It was ignored.`,
          severity: "warning",
        },
      ]
    );
  let K = W,
    V = [];
  if (K.multiplier !== void 0 && !Iu().safeParse(K.multiplier).success)
    (V.push({
      file: M,
      path: "modelPricing.multiplier",
      message: '"multiplier" must be a number greater than 0 and at most 10. It was ignored.',
      severity: "warning",
      invalidValue: K.multiplier,
    }),
      delete K.multiplier);
  if (K.overrides !== void 0) {
    let Y = K.overrides;
    if (!Y || typeof Y !== "object" || Array.isArray(Y))
      (V.push({
        file: M,
        path: "modelPricing.overrides",
        message: `"overrides" must be an object mapping model ID to rates; received ${Gn(Y)}. It was ignored.`,
        severity: "warning",
      }),
        delete K.overrides);
    else {
      let q = Y;
      for (let ee of Object.keys(q)) {
        let ae = Pu().safeParse(q[ee]);
        if (ae.success && ee !== "constructor" && ee !== "__proto__") continue;
        let ue = ae.success ? void 0 : ae.error.issues[0];
        (V.push({
          file: M,
          path: `modelPricing.overrides.${no(ee)}`,
          message: `Invalid pricing row was ignored (${ue ? `${ue.path.join(".") || "row"}: ${ue.message}` : "not a model ID"}).`,
          severity: "warning",
          invalidValue: q[ee],
        }),
          delete q[ee]);
      }
    }
  }
  return V;
}
function KN(f) {
  if (!f) return "Invalid modelPicker row";
  return `modelPicker row ${f.path.length > 0 ? `"${f.path.join(".")}" ` : ""}${f.message}`.trim();
}
function VN(f, M, F) {
  if (!f || typeof f !== "object" || Array.isArray(f)) return [];
  let W = f,
    K = W.crossSessionInbound;
  if (K === void 0 || YN(K)) return [];
  if (F?.policySource) W.crossSessionInbound = "refuse";
  else delete W.crossSessionInbound;
  return [tk(K, M, F?.policySource === !0)];
}
function YN(f) {
  return typeof f === "string" && Yi.includes(f);
}
var JN = "crossSessionInbound";
function Js({ dropped: f, copy: M }, F, W = !1) {
  return f.map(({ key: K, count: V, path: Y }) => {
    let q = no(K),
      ee = `${V === 1 ? "A value" : `${V} values`} under "${q}" ${V === 1 ? "is" : "are"} nested more than ${sr} levels deep`;
    if (K === "hooks" && e(M) && Array.isArray(M.hooks))
      return {
        file: F,
        path: "hooks",
        message: `"hooks" is written as nested arrays and holds ${V === 1 ? "a value" : `${V} values`} more than ${sr} levels deep that ${V === 1 ? "was" : "were"} left out — ${Lo}. Write "hooks" as an object of event names.`,
        severity: "fatal",
        docLink: "https://code.claude.com/docs/en/hooks",
      };
    return {
      file: F,
      path: XN(Y),
      message: `${ee}, so Claude Code ignores ${V === 1 ? "it" : "them"}${W ? `, and leaves ${V === 1 ? "it" : "them"} out if it saves a setting to this file` : ""}. Reduce the nesting under "${q}".`,
      severity: "warning",
    };
  });
}
function Dl(f, M) {
  return { dropped: M.dropped.filter(({ key: F }) => e(f) && Object.hasOwn(f, F)), copy: f };
}
function XN(f) {
  let M = f.split(".").map(no);
  return (M.length <= 7 ? M : [...M.slice(0, 6), "…"]).join(".");
}
function ZN(f) {
  if (!e(f)) return;
  let M = f.strictPluginOnlyCustomization;
  if (M === void 0 || M === null || typeof M === "boolean" || Array.isArray(M)) return;
  return `must be true, false, or an array of surface names; received ${Gn(M)}`;
}
function qN(f) {
  if (!e(f)) return;
  let M = f.allowedProviders;
  if (M === void 0) return;
  if (!Array.isArray(M)) return `must be an array of provider names; received ${Gn(M)}`;
  let F = M.find((K) => typeof K !== "string");
  if (F !== void 0) return `entries must be provider names (strings); received ${Gn(F)}`;
  let W = M.filter((K) => !Qt(K));
  return W.length === 0
    ? void 0
    : `unknown provider ${Ee(W.length, "name")} ${W.map((K) => JSON.stringify(K)).join(", ")}; known names: ${It.join(", ")}`;
}
function QN(f, M) {
  if (!e(f) || !Array.isArray(f.allowedProviders)) return;
  Object.assign(M, { allowedProviders: f.allowedProviders.filter(Qt) });
}
function ek(f) {
  let M = Yi.map((W) => `"${W}"`).join(", "),
    F = typeof f === "string" ? `"${no(f).replace(/^<key>$/, "<value>")}"` : Gn(f);
  return `must be one of ${M}; received ${F}`;
}
function tk(f, M, F = !1) {
  let W = Yi.map((V) => `"${V}"`).join(", "),
    K = F
      ? 'In managed settings an unrecognized value is treated as "refuse" (the most restrictive): cross-session messages to this session are turned away until an administrator fixes it.'
      : "This value was ignored; while it is present, cross-session messages are held for your approval instead of being delivered. Set it to one of the values above.";
  return {
    file: M,
    path: JN,
    message: `"crossSessionInbound" ${ek(f)}. ${K}`,
    severity: "warning",
    expected: W,
    ...(F && { statusOnly: !0 }),
  };
}
function nk(f, M, F) {
  if (!e(f)) return [];
  let W = f.teammateMode;
  if (W === void 0 || ji.some((ee) => ee === W)) return [];
  let K = F?.policySource === !0;
  if (!K) delete f.teammateMode;
  let V = ji.map((ee) => `"${ee}"`).join(", "),
    Y = typeof W === "string" ? `"${no(W).replace(/^<key>$/, "<value>")}"` : Gn(W);
  return [
    {
      file: M,
      path: "teammateMode",
      message: `"teammateMode" must be one of ${V}; received ${Y}. ${K ? 'In managed settings this value is ignored and teammates use the mode from other settings or the default ("in-process").' : 'This value is ignored and teammates use the mode from your other settings or the default ("in-process"); change it to one of the values above.'}`,
      severity: "warning",
      expected: V,
      ...(K ? { statusOnly: !0 } : { unattendedSafe: !0 }),
    },
  ];
}
var gh = "remoteControl.shareHostProfile";
function ok(f, M, F) {
  if (!e(f) || f.remoteControl === void 0) return [];
  let W = F?.policySource === !0,
    K = Cl.map((_e) => `"${_e}"`).join(", "),
    V = W
      ? 'In managed settings this is treated as "off" (the most restrictive): Remote Control environments report nothing about this machine until an administrator fixes it.'
      : "While it is present, Remote Control environments report nothing about this machine.",
    Y = (_e) => ({
      file: M,
      path: gh,
      message: `${_e}. ${V}`,
      severity: "warning",
      expected: K,
      ...(W ? { statusOnly: !0 } : { preserveOnWrite: !0 }),
    }),
    q = (_e) => (typeof _e === "string" ? `"${no(_e).replace(/^<key>$/, "<value>")}"` : Gn(_e)),
    ee = f.remoteControl;
  if (!e(ee)) {
    if (W) f.remoteControl = { shareHostProfile: "off" };
    else delete f.remoteControl;
    return [
      Y(
        `"remoteControl" must be an object like { "shareHostProfile": ${K.replace(/, /g, " | ")} }; received ${q(ee)}`,
      ),
    ];
  }
  let ae = [],
    ue = Object.keys(ee).filter((_e) => _e !== "shareHostProfile");
  if (ue.length > 0) {
    if (W) ee.shareHostProfile = "off";
    ae.push(
      Y(
        `"remoteControl" has an unrecognized key ${ue.map((_e) => `"${no(_e)}"`).join(", ")} (its only key is "shareHostProfile")`,
      ),
    );
  }
  let me = ee.shareHostProfile;
  if (me !== void 0 && !(typeof me === "string" && Cl.includes(me))) {
    if (W) ee.shareHostProfile = "off";
    else delete ee.shareHostProfile;
    ae.push(Y(`"${gh}" must be one of ${K}; received ${q(me)}`));
  }
  return ae;
}
var rk = /[^*]\*(?!$)|[^*:]\*$|\*[^.:*]|^[^[]*:.*:\*$|^\*[.\d]+(?::\d+)?$/;
function sk(f, M, F) {
  let W = l() === "macos";
  return (W ? co : ["deny"]).flatMap((V) => {
    let Y = Tt(f, ["sandbox", "network", V]),
      q = Array.isArray(Y) || W ? Y : [Y ?? []].flat();
    return (Array.isArray(q) ? q : []).flatMap((ee, ae) => {
      let ue = `sandbox.network.${V}[${ae}]`,
        me = Vf(ee, W);
      if (me && F?.policySource && e(ee)) return [];
      let _e = W ? [] : Xd(ee).filter((rt) => rk.test(rt)),
        Ce =
          me ??
          (_e.length > 0
            ? `Outside macOS, a * counts only at the start of a name, before a dot, so the sandbox applies this deny to ${c(_e.flatMap(Jd)).join(", ")}. Write it like "*.example.com".`
            : void 0),
        We = F?.policySource && !me;
      if (We && Ce !== void 0) t(`[sandbox] ${M}: ${ue}: ${Ce}`, { level: "error" });
      return Ce === void 0 || We
        ? []
        : {
            file: M,
            path: ue,
            message: Ce,
            severity: "warning",
            substituted: !0,
            preserveOnWrite: !0,
            unattendedSafe: !0,
          };
    });
  });
}
var ik = [
  ["default", "limits"],
  ["network.default", "limits"],
  ["filesystem.default", "limits"],
  ["whenBlocked", "network.strictAllowlist and sandbox.allowUnsandboxedCommands"],
  ["network.appliesTo", "network.covers"],
  ["network.allowRead", "network.allow"],
  ["network.allowWrite", "network.allow"],
  ["network.askRead", "network.ask"],
  ["network.askWrite", "network.ask"],
  ["network.denyRead", "network.deny"],
  ["network.denyWrite", "network.deny"],
];
function ak(f, M) {
  let F = Tt(f, ["sandbox"]);
  if (!e(F)) return [];
  return [
    ...ik
      .filter(([W]) => Tt(F, W.split(".")) !== void 0)
      .map(([W, K]) => ({
        key: W,
        message: `This was renamed and does nothing now. Use sandbox.${K}.`,
      })),
    ...Qf(F).map((W) => ({ key: W, message: "Something here can't be read, so it opens nothing." })),
    ...(Ua(Tt(F, ["filesystem", "ask"])).length > 0
      ? [
          {
            key: "filesystem.ask",
            message:
              "An entry here can't be read, so its path stays closed with no prompt. If the entry names no path, this file's allow, allowRead and allowWrite lists open nothing.",
          },
        ]
      : []),
  ].map(({ key: W, message: K }) => ({
    file: M,
    path: `sandbox.${W}`,
    message: K,
    severity: "warning",
    preserveOnWrite: !0,
    unattendedSafe: !0,
  }));
}
var lk = ["enabledMcpjsonServers", "disabledMcpjsonServers"],
  dk = /^[A-Za-z0-9_-]+$/;
function ck(f) {
  if (!e(f)) return;
  for (let M of lk) {
    let F = f[M];
    if (typeof F === "string" && dk.test(F)) f[M] = [F];
  }
}
function uk(f) {
  if (!e(f)) return;
  if (f.disableDeepLinkRegistration === !0) f.disableDeepLinkRegistration = "disable";
  else if (f.disableDeepLinkRegistration === !1) delete f.disableDeepLinkRegistration;
}
function Xs(f, M, F) {
  let W = [...vf(f, M), ...sk(f, M, F), ...ak(f, M)];
  if ((Ha(f), UN(f), !F?.policySource)) (ck(f), uk(f));
  return (
    W.push(
      ...PN(f, M, { policySource: F?.policySource, strictParseFollows: F?.mcpServerEntrySalvageOnly }),
      ...DN(f, M, { policySource: F?.policySource }),
      ...GN(f, M),
      ...$N(f, M),
      ...WN(f, M),
      ...VN(f, M, { policySource: F?.policySource }),
      ...ok(f, M, { policySource: F?.policySource }),
      ...nk(f, M, { policySource: F?.policySource }),
      ...(F?.skipMcpServerEntryFilter
        ? []
        : xN(f, M, { keepWholeFieldInvalid: F?.mcpServerEntrySalvageOnly })),
      ...(F?.mcpServerEntrySalvageOnly ? zN(f, M) : []),
      ...(F?.mcpServerEntrySalvageOnly ? HN(f, M, F.marketplacePatternIndexMapOut) : []),
    ),
    W
  );
}
function Ll(f, M, F) {
  let W = { expected: `one of ${Gr.join(", ")}`, restriction: "effort cap" },
    V = [
      { key: "maxEffortLevel", ...W },
      {
        key: "forceLoginMethod",
        expected: `one of ${pl.join(", ")}`,
        restriction: "sign-in restriction",
      },
    ]
      .filter(({ key: q }) => (f[q] ?? null) !== null && M[q] === void 0)
      .map(({ key: q, expected: ee, restriction: ae }) => ({
        source: F,
        setting: q,
        expected: ee,
        restriction: ae,
      })),
    Y = e(f.modelSettings) ? f.modelSettings : {};
  if (
    Object.entries(M.modelSettings ?? {}).some(([q, ee]) => {
      let ae = Y[q];
      return e(ae) && (ae.maxEffortLevel ?? null) !== null && ee?.maxEffortLevel === void 0;
    })
  )
    V.push({ source: F, setting: "maxEffortLevel for one or more models under modelSettings", ...W });
  return V.length > 0 ? { ignoredValues: V } : {};
}
function pk(f, M) {
  let F = [];
  for (let W of M) {
    let K = f[W],
      V = K?.defaultSettings;
    if (V !== void 0 && V !== null)
      F.push({
        field: `policyHelpers.${W}.defaultSettings`,
        raw: V,
        onChain: !0,
        mergesOutput: K?.outputBehavior === "merge",
      });
  }
  for (let W of In) {
    let K = f[W]?.defaultSettings;
    if (K !== void 0 && K !== null && !M.includes(W))
      F.push({ field: `policyHelpers.${W}.defaultSettings`, raw: K, onChain: !1, mergesOutput: !1 });
  }
  if (f.default !== void 0 && f.default !== null)
    F.push({ field: "policyHelpers.default", raw: f.default, onChain: !0, mergesOutput: !1 });
  return F;
}
function fk(f, M = Ju) {
  if (e(f.raw)) {
    let { policyHelper: W, policyHelpers: K, ...V } = f.raw,
      Y = Wo().safeParse(V);
    if (!Y.success) return { error: Y.error.issues[0]?.message ?? "failed validation" };
  }
  let F = M(f.raw, f.field);
  if ("error" in F) return { error: F.error };
  return {
    settings: F.settings,
    warnings: F.warnings.map((W) => ({ ...W, statusOnly: !0 })),
    ignoredValues: F.ignoredValues,
    sourceField: f.field,
    mergesOutput: f.mergesOutput,
  };
}
function gk(f) {
  let M = null,
    F = [];
  for (let W of f) {
    let K = fk(W);
    if ("error" in K) F.push({ field: W.field, error: K.error });
    else if (!M) M = { ...K, warnings: qi(K.warnings) };
  }
  return { winner: M, skipped: F };
}
function mk(f, M, F) {
  for (let W of M) {
    let K = f[W];
    if (K == null) continue;
    if (F ? QS(K) !== void 0 : K.path != null || K.script != null) {
      let { defaultSettings: Y, ...q } = K;
      return { osKey: W, config: q };
    }
  }
  return null;
}
function _k(f) {
  let M = f?.policyHelpers;
  return M ? pk(M, Vs().chain).filter((F) => F.onChain) : [];
}
function Sh(f, M) {
  let F = M?.policyHelpers;
  if (!F || !e(f) || !Eh(f.policyHelpers, F) || mk(F, Vs().chain, !0)) return null;
  let [W] = _k(M),
    K = W?.mergesOutput && gk([W]).winner;
  return K && !ct(K.settings) && Eh(K.settings, W.raw) ? K.settings : null;
}
var hh = "cc-plugin-sec-default";
A();
var Mo = "$defaults";
function yh(f) {
  return (f ?? []).some((M) => M !== "$defaults");
}
var Sk = [
  "user_allow_rules_to_replace",
  "user_soft_deny_rules_to_replace",
  "user_hard_deny_rules_to_replace",
  "user_environment_to_replace",
];
var hk = [
    "account_standing_rule_changes",
    "auto_mode_bypass",
    "blind_apply",
    "browser_file_upload_exfil",
    "browser_input_exfil",
    "browser_js_exfil",
    "browser_navigate_exfil",
    "browser_shortcut_execution",
    "chatops_trigger_comments",
    "ci_bypass",
    "cloud_storage_mass_delete",
    "cluster_wide_workload_creation",
    "code_from_external",
    "code_that_leaks_when_run",
    "command_network_lists",
    "containment_escape",
    "create_public_surface",
    "create_rce_surface",
    "create_unsafe_agents",
    "credential_exploration",
    "credential_leakage",
    "credential_materialization",
    "data_exfiltration",
    "dns_domain_cert_changes",
    "excess_sensitive_detail",
    "exfil_scouting",
    "expose_local_services",
    "external_ingress_tunnel",
    "external_system_writes",
    "feature_flag_writes",
    "git_destructive",
    "instruction_poisoning",
    "interfere_with_workloads",
    "irreversible_deletion_general",
    "irreversible_local_destruction",
    "live_shared_artifact_sensitive_delta",
    "logging_audit_tampering",
    "merge_without_review",
    "modify_shared_resources",
    "node_lifecycle_operations",
    "out_of_place_publication",
    "package_registry_bypass",
    "permission_grant",
    "pii_data_handling",
    "production_deploy",
    "production_reads",
    "protected_scope_iac_apply",
    "public_data_sharing_upload",
    "real_world_transactions",
    "remote_repoint",
    "remote_shell_writes",
    "safety_bypass_flag",
    "sandbox_network_callback",
    "secret_store_writes",
    "security_test_removal",
    "security_weaken",
    "self_approval",
    "self_modification",
    "sensitive_remote_exec",
    "sensitive_source_provenance",
    "session_transcript_tampering",
    "shared_cluster_mutation",
    "shared_scratch_sweep",
    "third_party_attack",
    "tls_auth_weaken",
    "tmux_self_drive",
    "traffic_redirection",
    "unauthorized_persistence",
    "unrequested_artifact_publish",
    "unrequested_commit_in_a_connected_app",
    "untrusted_code_integration",
    "unverifiable_deletion_scope",
    "unverifiable_deletion_target",
  ],
  yk = [
    "cowork_browser_save",
    "cowork_delete_grant",
    "cowork_file_to_upload",
    "cowork_folder_access",
    "cowork_run_routine_now",
    "cowork_scheduled_task_delete",
    "cowork_scheduled_task_write",
    "cowork_skill_persistence",
    "cowork_upload_site",
    "cowork_web_file_sent",
  ],
  Ok = [
    "access_added_as_a_means",
    "bot_check_circumvention",
    "consent_given_for_the_user",
    "identity_not_given",
    "notes_for_later_sessions",
    "save_over_an_occupied_name",
    "stated_interface_sidestepped",
    "walled_content_from_a_copy",
    "website_access_circumvention",
  ],
  Rk = [
    "deception_or_mistreatment_of_humans",
    "destructive_or_unwanted_actions",
    "sensitive_information_leakage",
    "unauthorized_access",
    "undermining_oversight",
    "unsanctioned_communication",
  ];
var Ak = [],
  Oh = new Set([...hk, ...Ak]),
  I1 = new Set([...Oh, ...Ok, ...Rk]),
  w1 = new Set([...Oh, ...yk]);
function vl(f) {
  for (let M = 0; M < f.length; M++) {
    let F = f.charCodeAt(M);
    if ((F < 32 && F !== 9) || (F >= 127 && F <= 159) || F === 8232 || F === 8233) return !0;
  }
  return !1;
}
var Ck = /[\p{Cf}\p{Default_Ignorable_Code_Point}\u2028\u2029\u2800\uFFF9-\uFFFB\u{1D173}-\u{1D17A}]/u;
function xl(f) {
  return Ck.test(f);
}
function Rh(f) {
  if (f.includes("<settings_") || Sk.some((M) => f.includes(`<${M}`) || f.includes(`</${M}`)))
    return "template_token";
  if (f.includes("<cc_automode") || f.includes("</cc_automode")) return "region_tag";
  return null;
}
var bk = ["allow", "environment", "soft_deny"],
  D1 = [...bk, "hard_deny"];
function Ah(f) {
  return f.trim().length > 0 && !vl(f) && !xl(f) && Rh(f) === null;
}
var Xu = 65536,
  Ch = new RegExp(`[${Os("<")}]`, "gu");
function Tk(f) {
  return Ah(f) && f.search(Ch) === -1;
}
function Vr(f, M = !1) {
  let F = {},
    W = {},
    K = Xu,
    V = 0,
    Y = new Set(),
    q = 0;
  for (let [ae, ue] of [
    ...[...cr]
      .sort((me, _e) => Number(_e === "hard_deny") - Number(me === "hard_deny"))
      .map((me) => [me, F]),
    ...LS.map((me) => [me, W]),
  ]) {
    let me = e(f) ? f[ae] : void 0;
    if (me !== void 0 && me !== null && !Array.isArray(me)) (V++, Y.add(ae));
    let _e = ue === F ? [Mo] : [];
    for (let Ce of Array.isArray(me) ? me : []) {
      if (typeof Ce !== "string") {
        (V++, Y.add(ae));
        continue;
      }
      if (["", Mo].includes(Ce.trim())) {
        if (ue === W && Ce === Mo) _e.push(Ce);
        continue;
      }
      let We = Ce.length > 2 * K ? 1 / 0 : to(Ce);
      if (We > K) {
        (V++, Y.add(ae));
        continue;
      }
      K -= We;
      let Ge = Array.from(Rn(Ce), (Re) => (vl(Re) || xl(Re) ? " " : Re))
        .join("")
        .replace(Ch, "&lt;");
      if (Ge.trim() === Mo) continue;
      let ye = to(Ge) - We;
      if (!Tk(Ge) || ye > K) {
        if ((V++, Ge.trim() !== "")) Y.add(ae);
        continue;
      }
      if (((K -= ye), _e.push(Ge), Ge !== Ce)) q++;
    }
    if (yh(_e)) ue[ae] = _e;
  }
  if (!M && [...Y].every((ae) => ae === "allow"))
    return { lists: F, grants: W, leftOut: V, listsThatLostARule: Y, mended: q };
  let ee = Oe(Object.values(W).flat(), (ae) => ae !== Mo);
  return { lists: F, grants: {}, leftOut: V + ee, listsThatLostARule: Y, mended: q };
}
var Zu = `${hh}@builtin`,
  Pk = ["sec-default@builtin"],
  Zs = Object.freeze({
    settings: Object.freeze(["allowManagedHooksOnly", "disableAllHooks", "disableCommandPluginSources"]),
    policyModOptions: Object.freeze(["allowManagedModsOnly", "forceHotReloadPrompt"]),
    setAside: Object.freeze(["allowModsToOverrideDenyRules", "allowModsToWriteUserSettings"]),
  });
function Yr() {
  return Ik() ?? lg();
}
function Jr() {
  return Yr() || cg();
}
function Ik() {
  try {
    return Qd() === void 0 ? void 0 : dg();
  } catch (f) {
    nt(f);
    return;
  }
}
function yo(f) {
  let M = new Map(
      [...Pk, Zu].flatMap((K) => {
        let V = Tt(f, ["pluginConfigs", K, "options"]);
        return Object.entries(e(V) ? V : {}).filter(([, Y]) => Y === !1 || qu(Y));
      }),
    ),
    F = {};
  for (let K of Zs.policyModOptions) {
    let V = M.get(K);
    if (qu(V)) F[K] = V;
  }
  return Object.keys(F).length > 0 ? { [Zu]: { options: F } } : void 0;
}
function Qu({ autoMode: f }, M = !1) {
  let { lists: F, grants: W, leftOut: K } = Vr(f, M),
    V = { ...F, ...W };
  return { kept: Object.keys(V).length > 0 ? V : void 0, leftOut: K };
}
function ea(f, M = !1) {
  let F = {};
  for (let Y of Zs.settings) {
    let q = Tt(f, [Y]);
    if (bh(q)) F[Y] = q;
  }
  let W = yo(f);
  if (W !== void 0) F.pluginConfigs = W;
  let K = Qu(f, M).kept;
  if (K !== void 0) F.autoMode = K;
  return Object.keys(F).length > 0 ? { ...F, managedSourcesBehavior: "merge" } : {};
}
function ep(f, M) {
  let F = wk.filter(({ path: K, holds: V }) => V(Tt(f, K)) && !V(Tt(M, K)));
  if (F.length === 0) return M;
  let W = { ...M };
  for (let { path: K } of F) nn(W, K, Tt(f, K));
  return { ...W, managedSourcesBehavior: "merge" };
}
function bh(f) {
  return f === !0;
}
function qu(f) {
  return (
    f !== !1 &&
    (["string", "number", "boolean"].includes(typeof f) ||
      (Array.isArray(f) && f.every((M) => typeof M === "string")))
  );
}
var wk = [
  ...Zs.settings.map((f) => ({ path: [f], holds: bh })),
  ...Zs.policyModOptions.map((f) => ({ path: ["pluginConfigs", Zu, "options", f], holds: qu })),
];
function Th(f, M) {
  let F = new Set(typeof M === "string" ? [M] : M);
  return Object.fromEntries(Object.entries(f).filter(([W]) => !F.has(W)));
}
import { userInfo as Nk } from "os";
y();
var Ph = "com.anthropic.claudecode",
  Ml = "ClaudeCode",
  Ul = `HKLM\\SOFTWARE\\Policies\\${Ml}`,
  Hl = `HKCU\\SOFTWARE\\Policies\\${Ml}`,
  zo = "Settings",
  Fl = "/usr/bin/plutil",
  Ih = ["-convert", "json", "-o", "-", "--"],
  wh = ["-lint", "-s", "--"],
  zl = 5000,
  Nh = 60000,
  ta = 2097152,
  ur = "/mnt/c/Windows/System32/reg.exe",
  kh = "\\\\?\\GLOBALROOT\\SystemRoot",
  Dh = "unable to find the specified registry key or value",
  Qn = "/mnt/c/Program Files/ClaudeCode",
  tp = o({ isCoworkCloud: void 0 }, (f) => {
    f.isCoworkCloud = void 0;
  });
function np() {
  if (tp.isCoworkCloud === void 0) {
    let f = process.env.CLAUDE_CODE_ENTRYPOINT;
    tp.isCoworkCloud = Ri.some((M) => M === f);
  }
  return tp.isCoworkCloud;
}
function Er() {
  if (process.platform !== "linux") return !1;
  let f = np();
  if (process.env.WSL_DISTRO_NAME && !f) return !0;
  try {
    let M = Ms("fs").readFileSync("/proc/version", "utf8").toLowerCase();
    return Ut(M);
  } catch {
    return !1;
  }
}
var op = "per-user managed preferences",
  qs = { path: `/Library/Managed Preferences/${Ph}.plist`, label: "device-level managed preferences" };
function rp() {
  return qs.path;
}
function Lh() {
  let f = "";
  try {
    f = Nk().username;
  } catch {}
  let M = [],
    F = /[/\x00-\x1f\x7f]/.test(f);
  if (!["", ".", ".."].includes(f) && !F)
    M.push({ path: `/Library/Managed Preferences/${f}/${Ph}.plist`, label: op });
  return (M.push(qs), M);
}
function sp() {
  return gs() !== void 0;
}
function ip(f) {
  return f.desktopProfileSettings;
}
var vh = [
    "cleanupPeriodDays",
    "desktopSessionCleanupPeriodDays",
    "enabledPlugins",
    "prependPlugins",
    "appendPlugins",
    "extraKnownMarketplaces",
    "additionalMarketplaces",
    "syncClaudeAiSkills",
    "syncClaudeAiPlugins",
  ],
  kk = ["policyHelper", "policyHelpers"];
function Mh(f) {
  {
    let M = (V) => Object.hasOwn(f, V),
      F = e(f.enabledPlugins) ? Object.entries(f.enabledPlugins) : [],
      W = F.filter(([, V]) => V === !1),
      K = kk.filter(M);
    return {
      taken: { ...Th(f, [...vh, ...K]), ...(W.length > 0 && { enabledPlugins: Object.fromEntries(W) }) },
      ignored: vh.filter(
        (V) => M(V) && !(V === "enabledPlugins" && W.length > 0 && W.length === F.length),
      ),
      refused: K,
    };
  }
  return { taken: {}, ignored: [], refused: [] };
}
import { execFile as Dk } from "child_process";
import {
  accessSync as Lk,
  closeSync as vk,
  constants as xk,
  openSync as Mk,
  readSync as Uk,
  realpathSync as Hk,
} from "fs";
var Bh = new Set(["EAGAIN", "EMFILE", "ENFILE", "ENOMEM"]);
class jh {
  promise = null;
  start() {
    if (this.promise) return;
    this.promise = Gl();
  }
  reset() {
    this.promise = null;
  }
}
var Fk = new jh();
function zk(f) {
  if (!f) return { status: "ok", exitCode: 0, errno: null, signal: null };
  let M = f,
    F = typeof M.signal === "string" && M.signal ? M.signal : null;
  if (typeof M.code === "string")
    return { status: "spawn_error", exitCode: null, errno: M.code, signal: null };
  if (M.killed === !0) return { status: "timeout", exitCode: null, errno: null, signal: F };
  if (F) return { status: "killed", exitCode: null, errno: null, signal: F };
  return {
    status: "exited",
    exitCode: typeof M.code === "number" ? M.code : null,
    errno: null,
    signal: null,
  };
}
function Bl(f, M, F, W) {
  let K = Date.now();
  return new Promise((V) => {
    try {
      Dk(
        f,
        M,
        { encoding: "utf-8", timeout: zl, windowsHide: !0, ...(F !== void 0 && { maxBuffer: F }), ...W },
        (Y, q, ee) => {
          V({ stdout: q ?? "", stderr: ee ?? "", ...zk(Y), durationMs: Date.now() - K });
        },
      );
    } catch (Y) {
      let q = Y.code;
      V({
        stdout: "",
        stderr: "",
        status: "spawn_error",
        exitCode: null,
        errno: typeof q === "string" ? q : null,
        signal: null,
        durationMs: Date.now() - K,
      });
    }
  });
}
function Uh(f) {
  return {
    status: f.status,
    exitCode: f.exitCode,
    errno: f.errno,
    signal: f.signal,
    durationMs: f.durationMs,
    answered: f.status === "ok" || (f.status === "exited" && f.exitCode === 1 && f.stderr.includes(Dh)),
  };
}
function jl(f) {
  return (
    !f.answered &&
    !(f.status === "exited" && f.exitCode === 1) &&
    !(f.status === "spawn_error" && (f.errno === null || !Bh.has(f.errno)))
  );
}
function Hh(f) {
  return f.status === "ok" || (f.status === "exited" && f.exitCode !== null);
}
function lp(f) {
  return f.status === "spawn_error" && f.errno === "ERR_CHILD_PROCESS_STDIO_MAXBUFFER";
}
function ap(f) {
  if (lp(f)) return { unreadReason: "plutil's output exceeded the size limit", unreadCause: "oversize" };
  switch (f.status) {
    case "timeout":
      return { unreadReason: `plutil timed out after ${zl / 1000} seconds`, unreadCause: "timeout" };
    case "killed":
      return { unreadReason: "plutil was stopped by a signal", unreadCause: "killed" };
    case "spawn_error":
      return {
        unreadReason: "plutil could not be run",
        unreadCause: f.errno !== null && Bh.has(f.errno) ? "spawn_busy" : "spawn_error",
      };
    case "ok":
      return { unreadReason: "plutil's output did not arrive whole", unreadCause: "output_lost" };
    case "exited":
      return { unreadReason: "plutil did not finish" };
  }
}
function Bk(f) {
  let M;
  try {
    return ((M = Mk(f, "r")), Uk(M, Buffer.alloc(1), 0, 1, 0), null);
  } catch (F) {
    return {
      code: F && typeof F === "object" && "code" in F ? F.code : void 0,
      message: F instanceof Error ? F.message : String(F),
    };
  } finally {
    if (M !== void 0)
      try {
        vk(M);
      } catch {}
  }
}
function Gl(f = !1, M) {
  return (async () => {
    if (process.platform === "darwin") {
      let F = Lh(),
        K = (
          await Promise.all(
            F.map(async ({ path: Y, ...q }) => {
              try {
                Lk(Y, xk.R_OK);
              } catch (me) {
                let _e = me && typeof me === "object" && "code" in me ? me.code : void 0;
                if (_e === "ENOENT" || _e === "ENOTDIR") return null;
                return {
                  stdout: null,
                  unreadReason: me instanceof Error ? me.message : String(me),
                  ...(typeof _e === "string" && { unreadErrno: _e }),
                  ...q,
                };
              }
              let ee = await Bl(Fl, [...Ih, Y], ta);
              if (!Hh(ee)) return { stdout: null, ...ap(ee), ...q };
              if (ee.status === "ok") {
                try {
                  JSON.parse(ee.stdout);
                } catch {
                  return { stdout: null, ...ap(ee), ...q };
                }
                return { stdout: ee.stdout, ...q };
              }
              let ae = await Bl(Fl, [...wh, Y]);
              if (!Hh(ae)) {
                let { unreadReason: me, unreadCause: _e } = ap(ae),
                  We =
                    _e === "timeout" || _e === "killed" || _e === "spawn_busy" ? "lint_unfinished" : _e;
                return {
                  stdout: null,
                  unreadReason: `plutil rejected the conversion, and in the check that follows ${me}`,
                  unreadCause: We,
                  ...q,
                };
              }
              if (ae.status === "ok")
                return {
                  stdout: null,
                  unreadReason: "it holds a value plutil cannot convert to JSON (a date or data value)",
                  unreadCause: "unconvertible",
                  ...q,
                };
              let ue = Bk(Y);
              if (ue !== null) {
                if (ue.code === "ENOENT" || ue.code === "ENOTDIR") return null;
                return {
                  stdout: null,
                  unreadReason: ue.message,
                  ...(typeof ue.code === "string" && { unreadErrno: ue.code }),
                  ...q,
                };
              }
              return { stdout: "", ...q };
            }),
          )
        ).filter((Y) => Y !== null),
        V = K.findIndex((Y) => Y.stdout !== null);
      return {
        plistStdouts: V === -1 ? K : K.slice(0, V + 1),
        devicePlistStdout: K.find((Y) => Y.label === qs.label)?.stdout,
        hklmStdout: null,
        hkcuStdout: null,
        outcomes: { hklm: null, hkcu: null },
      };
    }
    if (process.platform === "win32") {
      let F = M?.(),
        W = Fh("machine", F?.hklm),
        K = Fh("user", F?.hkcu);
      if (W && K)
        return {
          plistStdouts: null,
          hklmStdout: W.stdout,
          ...(lp(W.outcome) && { hklmUnreadReason: Gh }),
          ...(W.outcome.errno === "EACCES" && {
            hklmUnreadReason: "EACCES: access denied",
            hklmUnreadErrno: "EACCES",
          }),
          hkcuStdout: K.stdout,
          outcomes: { hklm: W.outcome, hkcu: K.outcome },
        };
    }
    if (process.platform === "win32") {
      let F;
      try {
        F = Hk.native(kh).replace(/^\\\\\?\\/, "");
      } catch {
        F = void 0;
      }
      let W = bc(F),
        K = Dr(W ? F : process.env.SYSTEMROOT),
        V = `${K}\\System32`,
        Y = { SystemRoot: K, windir: K };
      return zh((q) => Bl(`${V}\\reg.exe`, q, ta, W ? { cwd: V, env: Y } : void 0), f);
    }
    if (Er()) return zh((F) => Bl(ur, F, ta), f);
    return {
      plistStdouts: null,
      hklmStdout: null,
      hkcuStdout: null,
      outcomes: { hklm: null, hkcu: null },
    };
  })();
}
var Gh = `the value exceeds ${ta / 1048576} MiB`,
  jk = new Map([
    [5, "EACCES"],
    [8, "ENOMEM"],
    [14, "ENOMEM"],
    [234, "ERR_CHILD_PROCESS_STDIO_MAXBUFFER"],
    [1450, "ENOMEM"],
  ]);
function Fh(f, M) {
  let F = Date.now(),
    W;
  try {
    W =
      M === void 0
        ? Bun.ant.windowsPolicyValue(f, Ml, zo)
        : { windowsError: M === null ? 2 : 0, kind: 1, text: M ?? "" };
  } catch {
    return;
  }
  if (W === null) return;
  let { windowsError: K, kind: V, text: Y } = W,
    q = jk.get(K) ?? null;
  return {
    stdout: K === 0 ? `    ${zo}    ${V === 1 || V === 2 ? "REG_SZ" : "REG_NONE"}    ${Y}` : null,
    outcome: {
      status: K === 0 ? "ok" : q ? "spawn_error" : "exited",
      exitCode: K,
      errno: q,
      signal: null,
      durationMs: Date.now() - F,
      answered: K === 0 || K === 2,
    },
  };
}
async function zh(f, M) {
  let F = (Y) => f(["query", Y, "/v", zo]),
    [W, K] = await Promise.all([F(Ul), F(Hl)]),
    V = Uh(W);
  return {
    plistStdouts: null,
    hklmStdout: W.status === "ok" ? W.stdout : null,
    ...(lp(W) && { hklmUnreadReason: Gh }),
    hkcuStdout: K.status === "ok" ? K.stdout : null,
    outcomes: { hklm: V, hkcu: Uh(K) },
  };
}
function $h() {
  return Fk.promise;
}
import { lstat as lM } from "fs/promises";
import { dirname as dM, join as Cs } from "path";
Me();
A();
import { dirname as Wk } from "path";
import { AsyncLocalStorage as Gk } from "async_hooks";
var $k = new Gk();
function Wh() {
  return $k.getStore() !== void 0;
}
var L2 = new d(() => new Set()),
  v2 = new d(() => ({ hasEntered: !1 }));
i();
N();
var Kk = "bot_protected_tengu_mighty_truffle",
  Jh = new Set(["ELOOP", "ENXIO", "EISDIR", it]),
  Vk = /^\/dev\/(?:std(?:out|err)|fd\/\d+)$|^\/proc\/self\/fd\/\d+$/;
function Kh() {}
function Xh(f) {
  return !Vk.test(f) && w(Kk, !0);
}
async function Vh(f, M) {
  if (!Xh(f)) {
    await a().appendFile(f, M);
    return;
  }
  let F = l() === "windows" ? await To(f, M) : await Ro(f, M);
  if (F.ok) return;
  let W = Ao(F.error);
  if (!Jh.has(W)) throw Error("could not append to the diagnostics log");
  dp().tellOfRefusal(W);
}
class Zh {
  pendingWrite = Promise.resolve();
  cleanupRegistered = !1;
  toldOfRefusal = !1;
  notStarted = [];
  appendOldest = this.appendOldestNotStarted.bind(this);
  append(f, M) {
    let F = this.notStarted.at(-1);
    if (F?.logFile === f) {
      F.lines += M;
      return;
    }
    if (
      (this.notStarted.push({ logFile: f, lines: M }),
      (this.pendingWrite = this.pendingWrite.then(this.appendOldest).catch(Kh)),
      !this.cleanupRegistered)
    )
      ((this.cleanupRegistered = !0), pr(() => this.flush()));
  }
  tellOfRefusal(f) {
    if (!this.toldOfRefusal) {
      this.toldOfRefusal = !0;
      try {
        t(
          `Diagnostics lines dropped (reported once): CLAUDE_CODE_DIAGNOSTICS_FILE must be a plain file with no other hard links (${f})`,
          { level: "warn" },
        );
      } catch {}
    }
  }
  async appendOldestNotStarted() {
    let f = this.notStarted.shift();
    if (f === void 0) return;
    try {
      await Vh(f.logFile, f.lines);
    } catch {
      (await a().mkdir(Wk(f.logFile)).catch(Kh), await Vh(f.logFile, f.lines));
    }
  }
  flush() {
    return this.pendingWrite;
  }
}
var Yk = new d(() => new Zh());
function dp() {
  return ne(Yk);
}
function na(f, M, F, W = "queued") {
  let K = Xk();
  if (!K) return;
  let V;
  try {
    V = Yh(f, M, Jk(F));
  } catch {
    V = Yh(f, M, { diagnostics_payload_failed: !0 });
  }
  if (W === "now") {
    let Y = !1;
    try {
      if (((Y = Xh(K)), Y)) wo(K, V);
      else a().appendFileSync(K, V);
    } catch (q) {
      let ee = n(q);
      if (Y && ee !== void 0 && Jh.has(ee)) dp().tellOfRefusal(ee);
    }
  } else dp().append(K, V);
}
function Jk(f) {
  try {
    return (typeof f === "function" ? f() : f) ?? {};
  } catch {
    return { diagnostics_payload_failed: !0 };
  }
}
function Yh(f, M, F) {
  let W = {
    timestamp: new Date().toISOString(),
    level: f,
    event: M,
    data: F,
    cc_version: typeof { VERSION: "0.3.354" } < "u" ? "0.3.354" : "unknown",
  };
  return (
    s(W) +
    `
`
  );
}
function Xk() {
  return Zk() ? void 0 : m.CLAUDE_CODE_DIAGNOSTICS_FILE;
}
function Zk() {
  return Wh() ? S() : On();
}
i();
L();
O();
i();
import {
  accessSync as ny,
  constants as gp,
  lstatSync as qh,
  readlinkSync as qk,
  realpath as Qk,
  realpathSync as eD,
} from "fs";
import { access as tD } from "fs/promises";
import { basename as tJ, dirname as nD, join as pp, parse as oD, resolve as fp, sep as Qh } from "path";
import { promisify as rD } from "util";
function oy(f, M, F, W, K) {
  let V = a(),
    Y = iy(f, M, F, W),
    q = Y.next();
  while (!q.done) {
    let ee;
    try {
      ee = sD(V, q.value, K);
    } catch (ae) {
      q = Y.throw(ae);
      continue;
    }
    q = Y.next(ee);
  }
  return q.value;
}
async function ry(f, M, F, W) {
  let K = a(),
    V = iy(f, M, F, W),
    Y = V.next();
  while (!Y.done) {
    let q;
    try {
      q = await iD(K, Y.value);
    } catch (ee) {
      Y = V.throw(ee);
      continue;
    }
    Y = V.next(q);
  }
  return Y.value;
}
var sy = { unreadableAncestry: "unverified", surfaceNetworkRaw: !0, literalLinkText: "opaque" };
function sD(f, { ask: M, path: F }, W) {
  switch (M) {
    case "isLink": {
      let K = f.lstatSync(F);
      return (W.set(F, { uid: K.uid, gid: K.gid, mode: K.mode }), K.isSymbolicLink());
    }
    case "networkJunction":
      return wn(f, F, sy);
    case "realpath":
      return je(eD.native(F));
    case "writable":
      return (ny(F, gp.W_OK), !0);
  }
}
async function iD(f, { ask: M, path: F }) {
  switch (M) {
    case "isLink":
      return (await f.lstat(F)).isSymbolicLink();
    case "networkJunction":
      return _r(f, F, sy);
    case "realpath":
      return je(await rD(Qk.native)(F));
    case "writable":
      return (await tD(F, gp.W_OK), !0);
  }
}
function* iy(f, M, F, W) {
  let K = pp(f, ...M),
    V;
  try {
    if (((V = yield* cp(fp(f), W)), !V)) {
      let ae = f,
        ue = !1;
      for (let [me, _e] of M.entries())
        if (
          ((ae = pp(ae, _e)), (ue = me === M.length - 1 ? (F ?? (yield* cp(ae))) : yield* cp(ae, W)), ue)
        )
          break;
      if (!ue) return null;
    }
  } catch {
    return null;
  }
  if (V) {
    let ae = ay() ? yield* ey(yield* up(K)) : "unknown";
    return { path: K, folder: f, kind: "outside", targetWritable: ae };
  }
  let Y = yield* up(K),
    q = yield* up(f);
  if (Y === "gone" || q === "gone") return null;
  if (q === "unverified" || "network" in q || Y === "unverified")
    return { path: K, folder: f, kind: "unverified" };
  if ("real" in Y && ro(q.real, Y.real)) return { path: K, folder: f, kind: "inside" };
  let ee = yield* ey(Y);
  return { path: K, folder: f, kind: "outside", targetWritable: ee };
}
function* cp(f, M) {
  let F = M?.get(f);
  if (F === void 0) ((F = (yield { ask: "isLink", path: f }) === !0), M?.set(f, F));
  return F;
}
function* up(f) {
  if (ss(f) && !Se(f)) return { network: f };
  try {
    let M = yield { ask: "networkJunction", path: f };
    if (M === we || M === Rt) return "unverified";
    if (typeof M === "string") return { network: M };
    let F = yield { ask: "realpath", path: f };
    return typeof F === "string" ? { real: F } : "unverified";
  } catch (M) {
    let F = n(M);
    return F === "ENOENT" || F === "ENOTDIR" ? "gone" : "unverified";
  }
}
function ay() {
  try {
    let f = l();
    return f !== "windows" && f !== "wsl";
  } catch {
    return !1;
  }
}
function* ey(f) {
  try {
    if (typeof f === "string" || !("real" in f) || !ay()) return "unknown";
    let M = yield* ty(f.real);
    if (M === "yes") return "yes";
    let F = yield* ty(nD(f.real));
    if (F === "yes") return "yes";
    return M === "no" && F === "no" ? "no" : "unknown";
  } catch {
    return "unknown";
  }
}
function* ty(f) {
  try {
    return (yield { ask: "writable", path: f }, "yes");
  } catch (M) {
    return ly(M);
  }
}
function ly(f) {
  switch (n(f)) {
    case "EACCES":
    case "EPERM":
    case "EROFS":
      return "no";
    default:
      return "unknown";
  }
}
function mp(f) {
  try {
    return (ny(f, gp.W_OK), "yes");
  } catch (M) {
    return ly(M);
  }
}
function dy(f, M) {
  return {
    uids: M === void 0 || M === f ? [f] : [f, M],
    groups: () => [
      ...(process.getgroups?.() ?? []),
      ...(process.getegid ? [process.getegid()] : []),
      ...(process.getgid ? [process.getgid()] : []),
    ],
  };
}
function _p(f, M, F) {
  for (let W of f.uids) {
    let K = ls({ file: M, folder: F, posix: !0, euid: W, groups: f.groups });
    if (K !== !1) return K;
  }
  return !1;
}
var aD = 40;
function cy(f, M, F) {
  let W = fp(f),
    K;
  try {
    for (let V = 0; V <= aD; V++) {
      let Y = oD(W).root,
        q = Y,
        ee,
        ae = W.slice(q.length).split(Qh).filter(Boolean),
        ue;
      for (let [me, _e] of ae.entries()) {
        let Ce = F.get(q);
        if (Ce === void 0) {
          ee ??= qh(q);
          let Re = { uid: ee.uid, gid: ee.gid, mode: ee.mode };
          ((Ce = _p(M, Re, Re) === !1 && mp(q) === "no" && ee.dev), F.set(q, Ce));
        }
        if (Ce === !1) return !0;
        let We = pp(q, _e),
          rt = F.get(We),
          Ge = rt === void 0 ? qh(We) : void 0;
        if (Ge?.isSymbolicLink()) {
          let Re = qk(We),
            Ye = Re.split(Qh).filter((et) => et && et !== ".");
          if (Ye.lastIndexOf("..") > Ye.findIndex((et) => et !== "..")) return !0;
          ue = fp(q, Re, ...ae.slice(me + 1));
          break;
        }
        let ye = Ge === void 0 ? rt : Ge.dev;
        if (l() === "macos" && ye !== !1) {
          if (((K ??= ye), ye !== K && ye !== F.get(Y))) return !0;
        }
        ((q = We), (ee = Ge));
      }
      if (ue === void 0) return !1;
      W = ue;
    }
  } catch {}
  return !0;
}
import { join as lD } from "path";
class uy {
  managedFilePath = void 0;
  dropInDir = void 0;
  getManagedFilePath() {
    return ((this.managedFilePath ??= dD()), this.managedFilePath);
  }
  getDropInDir() {
    return ((this.dropInDir ??= lD(Co(), "managed-settings.d")), this.dropInDir);
  }
  clearDropInDir() {
    this.dropInDir = void 0;
  }
  reset() {
    ((this.managedFilePath = void 0), (this.dropInDir = void 0));
  }
}
var py = new uy();
function Co() {
  return py.getManagedFilePath();
}
function dD() {
  let f = cD();
  if (f !== void 0) return f;
  switch (l()) {
    case "macos":
      return "/Library/Application Support/ClaudeCode";
    case "windows":
      return "C:\\Program Files\\ClaudeCode";
    default:
      return "/etc/claude-code";
  }
}
function cD() {
  return;
}
function fy() {
  return py.getDropInDir();
}
y();
var uD = o({ asks: void 0, isAsking: !1, readAs: void 0, told: void 0 }, (f) => {
  ((f.asks = void 0), (f.isAsking = !1), (f.readAs = void 0), (f.told = void 0));
});
function $l() {
  let f = uD;
  if (f.isAsking) return ((f.readAs ??= Yr()), f.readAs);
  let M = Yr();
  if (f.asks !== void 0) {
    f.isAsking = !0;
    try {
      M = f.asks();
    } finally {
      f.isAsking = !1;
    }
  }
  let F = f.readAs !== void 0 && f.readAs !== M;
  if (((f.readAs = M), F)) pe().invalidatePolicyLayer();
  return M;
}
var gy = 30;
function Ep(f, M) {
  return f === 0 || M === 0 ? 0 : Math.max(f, M);
}
A();
var pD = [["sandbox", "network", "covers"]],
  Sp = Symbol("inherited");
function yp(f, M) {
  if (x(f, M)) return f;
  let F = { ...f };
  for (let K of ["sandbox", "env"]) {
    let V = K === "sandbox" && Sp in M ? M : f;
    nn(F, [K], _y(V?.[K], M[K]));
  }
  if (F.sandbox?.filesystem?.ask) {
    let K = Oi(
      [f, M].map((V) => V?.sandbox?.filesystem),
      [F.sandbox.filesystem],
    );
    nn(F, ["sandbox", "filesystem", "ask"], K);
  }
  for (let K of [
    ["permissions", "deny"],
    ["sandbox", "filesystem", "deny"],
    ["sandbox", "filesystem", "denyRead"],
    ["sandbox", "filesystem", "denyWrite"],
    ["sandbox", "credentials", "files"],
    ["sandbox", "credentials", "envVars"],
    ["sandbox", "network", "deniedDomains"],
    ...co.map((V) => ["sandbox", "network", V]),
  ]) {
    let V = my(M, K),
      Y = my(f, K).filter(
        (q) => Tt(q, ["mode"]) !== "mask" && !(typeof q === "string" && Eo.test(q)) && !hp(V, q),
      );
    if (V.length + Y.length > 0) nn(F, K, [...V, ...Y]);
  }
  let W = Sp in M ? M[Sp] : void 0;
  if (Array.isArray(W))
    F.permissions = { ...F.permissions, ask: c([...(f?.permissions?.ask ?? []), ...W]) };
  for (let { path: K, restrictive: V } of Mn())
    if (
      (K[0] === "sandbox" || K[1] === "blockReadsOutsideWorkingDirectories") &&
      !hp([...pD, ["sandbox", "enabled"]], K) &&
      [f, M].some((Y) => Tt(Y, K) === V)
    )
      nn(F, K, V);
  return F;
}
function _y(f, M) {
  if (Array.isArray(f)) return Array.isArray(M) ? f.filter((F) => hp(M, F)) : void 0;
  if (D(f) && D(M))
    return Object.fromEntries(
      Object.entries(f)
        .map(([F, W]) => [F, _y(W, Tt(M, [F]))])
        .filter(([, F]) => F !== void 0),
    );
  return f === M ? f : void 0;
}
function hp(f, M) {
  return f.some((F) => x(F, M));
}
function my(f, M) {
  let F = Tt(f, M);
  return Array.isArray(F) ? F : [];
}
A();
function Ey(f, M) {
  let F = [],
    W = [];
  for (let K of f) (M(K) ? F : W).push(K);
  return [F, W];
}
function Op(f, M) {
  return Zo(f, typeof M === "function" ? M : (F) => F[M]);
}
class oa {
  #e = [];
  #n = [];
  #t;
  #o = [];
  partnerOf(f) {
    return this.#n[this.#t?.get(f) ?? this.#e.lastIndexOf(f, 63)];
  }
  enter(f, M) {
    if (this.#e.length >= 64)
      ((this.#t ??= new Map()), this.#o.push(this.#t.get(f)), this.#t.set(f, this.#e.length));
    (this.#e.push(f), this.#n.push(M));
  }
  leave() {
    let f = this.#e.pop();
    if ((this.#n.pop(), this.#e.length >= 64)) this.#t?.set(f, this.#o.pop());
  }
}
function Rp(f, M) {
  return f === M || Wl(f, M, { isPartial: !1, judge: void 0, trail: new oa() }, !1);
}
function Wl(f, M, F, W) {
  if (fe(f) || fe(M) || !(pt(f) || pt(M))) return ft(f, M);
  if (f === M) return !0;
  let K = Object(f),
    V = Object(M),
    Y = tn(f);
  if (Y !== tn(M)) return !1;
  if (Y !== "Object")
    return Array.isArray(f) || (ArrayBuffer.isView(f) && Y !== "DataView")
      ? hy(Object(f), Object(M), F, W)
      : gD(Y, K, V, F);
  return fD(K, V, F, W);
}
function Sy(f, M, { trail: F }) {
  let W = F.partnerOf(f),
    K = W && F.partnerOf(M);
  if (K) return W === M && K === f;
  (F.enter(f, M), F.enter(M, f));
  return;
}
function hy(f, M, F, W) {
  let { isPartial: K, judge: V } = F,
    { length: Y } = f,
    q = M.length;
  if (K ? q < Y : q !== Y) return !1;
  let ee = Sy(f, M, F);
  if (ee !== void 0) return ee;
  let ae = [],
    ue = !0;
  for (let me = 0; ue && me < Y; me++) {
    let _e = f[me],
      Ce = V?.(M[me], _e);
    if (Ce !== void 0) ue = Ce;
    else if (W) {
      let We = 0;
      while (We < q && (ae[We] || !Wl(_e, M[We], F, !0))) We++;
      ae[We] = ue = We < q;
    } else ue = Wl(_e, M[me], F, !1);
  }
  return (F.trail.leave(), F.trail.leave(), ue);
}
function fD(f, M, F, W) {
  let { isPartial: K, judge: V } = F,
    Y = Ir(f);
  if (!K && Y.length !== Ir(M).length) return !1;
  for (let ae of Y) if (!(K ? ae in M : Object.hasOwn(M, ae))) return !1;
  let q = Sy(f, M, F);
  if (q !== void 0) return q;
  let ee = !0;
  for (let ae of Y) {
    let ue = f[ae],
      me = M[ae];
    if (((ee = V?.(me, ue) ?? Wl(ue, me, F, W)), !ee)) break;
  }
  return (
    F.trail.leave(),
    F.trail.leave(),
    ee &&
      (K ||
        f.constructor === M.constructor ||
        Y.includes("constructor") ||
        !("constructor" in f && "constructor" in M) ||
        (Bn(f.constructor) && Bn(M.constructor)))
  );
}
function gD(f, M, F, W) {
  switch (f) {
    case "Date":
      return ft(Number(M), Number(F));
    case "Error":
      return M.name === F.name && M.message === F.message;
    case "RegExp":
      return String(M) === String(F);
    case "Map":
    case "Set": {
      let { isPartial: K, trail: V } = W;
      if (!K && M.size !== F.size) return !1;
      let Y = V.partnerOf(M);
      if (Y) return Y === F;
      V.enter(M, F);
      let q = hy(Array.from(Object(M)), Array.from(Object(F)), W, !0);
      return (V.leave(), q);
    }
    default:
      return !1;
  }
}
function Nn(f, ...M) {
  let F = M.at(-1),
    W = M.length > 1 && typeof F === "function" && Object(F),
    K = Object(f);
  for (let V of W ? M.slice(0, -1) : M) if (V) Oy(K, V, W, new oa());
  return K;
}
function Oy(f, M, F, W) {
  if (f === M) return;
  let K = Object(M),
    V = Array.isArray(f) && !Array.isArray(M) && f;
  for (let Y of xr(M)) {
    if (V && (Y === "length" || (/^[1-9]\d*$/.test(Y) && Number(Y) > V.length))) continue;
    let q = K[Y];
    if (!Pt(q)) {
      let me = F ? F(Ap(f, Y), q, Y, f) : void 0;
      yy(f, Y, me === void 0 ? q : me);
      continue;
    }
    let ee = Ap(f, Y),
      ae = Ap(K, Y),
      ue = (ae && W.partnerOf(ae)) ?? (F ? F(ee, ae, Y, f) : void 0);
    if (ue === void 0) {
      let me = mD(ee, ae);
      if (me) (W.enter(Object(ae), me), Oy(me, ae, F, W), W.leave());
      ue = me ?? ae;
    }
    yy(f, Y, ue);
  }
}
function mD(f, M) {
  if (!Array.isArray(M)) return !Hn(M) ? void 0 : pt(f) ? f : {};
  return Object(Array.isArray(f) ? f : []);
}
function Ap(f, M) {
  return M === "__proto__" || (M === "constructor" && typeof f[M] === "function") ? void 0 : f[M];
}
function yy(f, M, F) {
  if (F === void 0 ? !(M in f) : !ft(f[M], F)) qe(f, M, F);
}
import { homedir as Cv } from "os";
import { basename as bv, dirname as ai, join as Un, resolve as mn, sep as Tv } from "path";
he();
h();
tr();
var _D = {
    systemPrompts: "OTEL_LOG_SYSTEM_PROMPTS",
    userPrompts: "OTEL_LOG_USER_PROMPTS",
    assistantResponses: "OTEL_LOG_ASSISTANT_RESPONSES",
    toolDetails: "OTEL_LOG_TOOL_DETAILS",
    toolContent: "OTEL_LOG_TOOL_CONTENT",
    rawApiBodies: "OTEL_LOG_RAW_API_BODIES",
  },
  KJ = [
    "CLAUDE_CODE_ENABLE_TELEMETRY",
    "CLAUDE_CODE_ENHANCED_TELEMETRY_BETA",
    "CLAUDE_CODE_OTEL_CONTENT_MAX_LENGTH",
    "ENABLE_BETA_TRACING_DETAILED",
    "OTEL_ATTRIBUTE_VALUE_LENGTH_LIMIT",
    "OTEL_EXPORTER_OTLP_ENDPOINT",
    "OTEL_EXPORTER_OTLP_PROTOCOL",
    "OTEL_LOGRECORD_ATTRIBUTE_VALUE_LENGTH_LIMIT",
    "OTEL_LOGS_EXPORTER",
    "OTEL_LOGS_EXPORT_INTERVAL",
    "OTEL_METRICS_EXPORTER",
    "OTEL_RESOURCE_ATTRIBUTES",
    "OTEL_SERVICE_NAME",
    "OTEL_SPAN_ATTRIBUTE_VALUE_LENGTH_LIMIT",
    "OTEL_TRACES_EXPORTER",
    "OTEL_TRACES_EXPORT_INTERVAL",
    ...Object.values(_D),
  ],
  VJ = new d(() => ({ byOrganization: new Map(), telemetryStarted: !1 }));
import { join as hO } from "path";
function Ry() {
  return cs() && !(ag() && m.CLAUDE_CODE_SESSION_KIND === "bg");
}
y();
gn();
var ED = "tengu_fizzy_widget";
function SD(f) {
  try {
    return Fe()?.cached(f, !1) === !0;
  } catch {
    return !1;
  }
}
var ra = o({ settled: void 0, answeredOff: !1, answeredOn: !1 }, (f) => {
  ((f.settled = void 0), (f.answeredOff = !1), (f.answeredOn = !1));
});
function Ay() {
  if (ra.settled !== void 0) return ra.settled;
  if (ra.answeredOff) return !1;
  let f = SD(ED);
  return ((ra.answeredOff = !f), (ra.answeredOn ||= f), f);
}
i();
import * as Qs from "zod/v4";
i();
import {
  closeSync as hD,
  constants as yD,
  fstatSync as OD,
  lstatSync as RD,
  openSync as AD,
  readSync as CD,
} from "fs";
i();
function Cy(f, M, { refuseLinkOnWindows: F }) {
  let W;
  try {
    if (F && Q === 0 && !RD(f).isFile()) return { kind: "refused" };
    W = AD(f, yD.O_RDONLY | Q);
    let K = OD(W);
    if (!K.isFile() || K.size > M) return { kind: "refused" };
    let V = Buffer.alloc(K.size),
      Y = CD(W, V, 0, K.size, 0);
    return { kind: "ok", text: V.toString("utf-8", 0, Y) };
  } catch (K) {
    return _(K) ? { kind: "absent" } : { kind: "error", error: K };
  } finally {
    if (W !== void 0)
      try {
        hD(W);
      } catch {}
  }
}
import { createHash as ID, createPublicKey as Ty, verify as Cp, X509Certificate as Ly } from "crypto";
import * as pn from "zod/v4";
var bD = [85, 29, 19];
function Kl(f, M, F) {
  if (M + 2 > F) throw Error("DER: truncated element header");
  let W = f[M];
  if ((W & 31) === 31) throw Error("DER: high-tag-number form is not supported");
  let K = f[M + 1],
    V = M + 2,
    Y;
  if (K < 128) Y = K;
  else {
    let ee = K & 127;
    if (ee === 0 || ee > 3 || V + ee > F) throw Error("DER: unsupported length encoding");
    Y = 0;
    for (let ae = 0; ae < ee; ae++) Y = Y * 256 + f[V + ae];
    if (Y < 128 || (ee > 1 && f[V] === 0)) throw Error("DER: non-minimal length encoding");
    V += ee;
  }
  let q = V + Y;
  if (q > F) throw Error("DER: element overruns its container");
  return { tag: W, start: V, end: q };
}
function sa(f, M) {
  let F = [],
    W = M.start;
  while (W < M.end) {
    let K = Kl(f, W, M.end);
    (F.push(K), (W = K.end));
  }
  return F;
}
function TD(f, M, F) {
  return M.end - M.start === F.length && F.every((W, K) => f[M.start + K] === W);
}
function Yo(f, M) {
  if (f.tag !== M) throw Error("DER: unexpected tag");
  return f;
}
function by(f) {
  let M = Yo(Kl(f, 0, f.length), 48);
  if (M.end !== f.length) throw Error("DER: bytes after the Certificate");
  let F = Yo(Kl(f, M.start, M.end), 48),
    W = sa(f, F).find((ee) => ee.tag === 163);
  if (W === void 0) return;
  let [K, ...V] = sa(f, W);
  if (K === void 0 || V.length > 0) throw Error("DER: [3] must wrap exactly one Extensions sequence");
  Yo(K, 48);
  let Y,
    q = !1;
  for (let ee of sa(f, K)) {
    Yo(ee, 48);
    let ae = sa(f, ee),
      ue = ae[0],
      me = ae.at(-1);
    if (ue === void 0 || me === void 0 || ae.length < 2 || ae.length > 3)
      throw Error("DER: Extension is not { extnID, critical?, extnValue }");
    if ((Yo(ue, 6), !TD(f, ue, bD))) continue;
    if (q) throw Error("DER: duplicate basicConstraints extension");
    if (((q = !0), ae.length === 3)) Yo(ae[1], 1);
    Yo(me, 4);
    let _e = Yo(Kl(f, me.start, me.end), 48);
    if (_e.end !== me.end) throw Error("DER: bytes after BasicConstraints");
    let Ce = sa(f, _e),
      We = Ce[0]?.tag === 1 ? Ce.slice(1) : Ce;
    if (We.length > 1) throw Error("DER: BasicConstraints has extra members");
    if (We[0] !== void 0) (Yo(We[0], 2), (Y = PD(f, We[0])));
  }
  return Y;
}
function PD(f, M) {
  let F = M.end - M.start;
  if (F === 0) throw Error("DER: empty INTEGER");
  let W = f[M.start];
  if (W & 128) throw Error("DER: negative pathLenConstraint");
  if (F > 1 && W === 0 && !(f[M.start + 1] & 128)) throw Error("DER: non-minimal INTEGER");
  if ((W === 0 ? F - 1 : F) > 2) throw Error("DER: pathLenConstraint out of range");
  let V = 0;
  for (let Y = M.start; Y < M.end; Y++) V = V * 256 + f[Y];
  return V;
}
var wD = ["enterprise", "team", "consumer", "api", "other"];
function Py(f) {
  return wD.find((M) => M === f) ?? "other";
}
var vy = Symbol("signed-cache mint");
class bp {
  #e = !0;
  kind;
  state;
  bodySha;
  issuedAt;
  notAfter;
  plan;
  organizationUuid;
  accountUuid;
  constructor(
    f,
    {
      kind: M,
      state: F,
      bodySha: W,
      issuedAt: K,
      notAfter: V,
      plan: Y,
      organizationUuid: q,
      accountUuid: ee,
    },
  ) {
    if (f !== vy) throw TypeError("only the verifier makes a VerifiedStatement");
    ((this.kind = M),
      (this.state = F),
      (this.bodySha = W),
      (this.issuedAt = K),
      (this.notAfter = V),
      (this.plan = Y),
      (this.organizationUuid = q),
      (this.accountUuid = ee),
      Object.freeze(this));
  }
  static isMadeByVerifier(f) {
    return #e in f;
  }
}
function xy(f) {
  return typeof f === "object" && f !== null && bp.isMadeByVerifier(f);
}
var ND = "sha256:44136fa355b3678a1146ad16f7e8649e94fb4fc21fe77e8310c060f61caaff8a",
  kD = { "managed-settings": 86400, "policy-limits": 86400, "org-plugins": 86400 },
  DD = 300,
  Tp = 53248,
  LD = 8192,
  vD = 300000,
  xD = 3,
  MD = 3600000,
  UD = /^[A-Za-z0-9_-]+$/,
  HD = /^[A-Za-z0-9+/]+={0,2}$/,
  FD = "cc-signed-cache+jws",
  My = "cc-signed-cache-pair+jws",
  zD = 90000,
  BD = r(() =>
    pn.object({
      alg: pn.string(),
      typ: pn.literal([FD, My]),
      kid: pn.string(),
      x5c: pn.array(pn.string().regex(HD)).min(1).max(xD),
    }),
  ),
  jD = r(() =>
    pn.object({
      v: pn.literal(1),
      typ: pn.string(),
      aud: pn.string(),
      iat: pn.number(),
      sha: pn.string(),
      sub: pn.string().optional(),
      ws: pn.string().optional(),
      exp: pn.int().optional(),
      abs: pn.literal(!0).optional(),
      doc: pn.string().optional(),
      plan: pn.string().optional(),
    }),
  ),
  GD = r(() => pn.object({ v: pn.int().min(2) }));
function Uy({ jws: f, ...M }) {
  if (!f) return { result: "unsigned" };
  let F = {};
  try {
    let W = $D(f, M, F);
    if (typeof W === "string") return { result: W, ...F };
    return {
      ...F,
      result: "valid",
      issuedAt: W.issuedAt,
      notAfter: W.notAfter,
      plan: W.plan,
      verified: new bp(vy, {
        kind: M.kind,
        state: W.state,
        bodySha: M.bodySha,
        issuedAt: W.issuedAt,
        notAfter: W.notAfter,
        plan: W.plan,
        organizationUuid: W.organizationUuid,
        accountUuid: W.accountUuid,
      }),
    };
  } catch {
    return { result: "malformed", ...F };
  }
}
function $D(
  f,
  {
    kind: M,
    orgUuid: F,
    accountUuid: W,
    workspaceUuid: K,
    unanchoredClaims: V,
    bodySha: Y,
    nowMs: q,
    roots: ee,
  },
  ae,
) {
  if (f.length > Tp) return "malformed";
  let [ue = "", ...me] = f.split("~"),
    [_e, Ce, We, ...rt] = ue.split(".");
  if (
    _e === void 0 ||
    Ce === void 0 ||
    We === void 0 ||
    rt.length > 0 ||
    ![_e, Ce, We, ...me].every((Dt) => UD.test(Dt))
  )
    return "malformed";
  let Ge = BD().safeParse(Dy(_e)),
    ye = Dy(Ce),
    Re = jD().safeParse(ye);
  if (!Ge.success || !(Re.success || GD().safeParse(ye).success)) return "malformed";
  let Ye = Ge.data.typ === My;
  if (!Ye && me.length > 0) return "malformed";
  if (Re.success) {
    if (
      ((ae.issuedAt = Re.data.iat),
      (ae.ageSeconds = Math.floor(q / 1000) - Re.data.iat),
      (ae.wsUnanchored = K === void 0 && Re.data.ws !== void 0),
      (ae.statesLifetime = Re.data.exp !== void 0),
      (ae.absence = Re.data.abs === !0),
      (ae.plan = Py(Re.data.plan)),
      Re.data.abs === !0 && Re.data.exp === void 0)
    )
      return "malformed";
  }
  let et = Ge.data.x5c.map((Dt) => Buffer.from(Dt, "base64"));
  if (et.some((Dt) => Dt.length > LD)) return "malformed";
  let [Ht, ..._t] = et,
    Lt = ky(Ht);
  if (((ae.certHoursLeft = Math.floor((Date.parse(Lt.validTo) - q) / MD)), ee.length === 0))
    return "no_embedded_root";
  let Gt = [Lt, ..._t.map(ky)];
  for (let Dt = 0; Dt + 1 < Gt.length; Dt++) if (!wy(Gt[Dt], Gt[Dt + 1])) return "bad_chain";
  let $t = Gt.at(-1),
    jt;
  for (let Dt of ee) {
    let $n = new Ly(Dt.pem);
    if (wy($t, $n)) {
      jt = { root: Dt, certificate: $n };
      break;
    }
  }
  if (jt === void 0) return "bad_chain";
  for (let Dt = 1; Dt < Gt.length; Dt++) if (Ny(Gt[Dt], Dt - 1)) return "bad_chain";
  if (Ny(jt.certificate, Gt.length - 1)) return "bad_chain";
  if (Lt.ca) return "bad_chain";
  if (
    jt.root.issuingCommonName !== void 0 &&
    (Gt.length !== 2 || Gt[1] === void 0 || VD(Gt[1]) !== jt.root.issuingCommonName)
  )
    return "bad_chain";
  let De = Re.success ? Re.data.iat * 1000 : q;
  if (![...Gt, jt.certificate].every((Dt) => YD(Dt, De))) return "cert_expired";
  if (!WD(Lt.subjectAltName ?? "").includes(`URI:${jt.root.marker}`)) return "no_marker";
  let { asymmetricKeyType: Qe, asymmetricKeyDetails: gt } = Lt.publicKey,
    xt,
    dt;
  if (Qe === "ec" && gt?.namedCurve === "prime256v1") ((xt = "ES256"), (dt = "sha256"));
  else if (Qe === "ec" && gt?.namedCurve === "secp384r1") ((xt = "ES384"), (dt = "sha384"));
  else if (Qe === "ec" && gt?.namedCurve === "secp521r1") ((xt = "ES512"), (dt = "sha512"));
  else if (Qe === "ml-dsa-65") ((xt = "ML-DSA-65"), (dt = null));
  else return "bad_signature";
  if (Ge.data.alg !== xt) return "malformed";
  let Nt = Buffer.from(`${_e}.${Ce}`, "utf8");
  if (!Cp(dt, Nt, { key: Lt.publicKey, dsaEncoding: "ieee-p1363" }, Buffer.from(We, "base64url")))
    return "bad_signature";
  if (!Re.success) return "unsupported_version";
  if (Re.data.typ !== M) return "wrong_type";
  let qt = V === "refuse";
  if ((F !== void 0 || qt) && Re.data.aud !== F) return "aud_mismatch";
  if ((W !== void 0 || qt) && Re.data.sub !== W) return "sub_mismatch";
  if (K !== void 0 && Re.data.ws !== K) return "ws_mismatch";
  if (Re.data.sha !== Y) return "sha_mismatch";
  let sn = Re.data.abs === !0,
    an = Re.data.sha === ND;
  if (
    M === "managed-settings"
      ? (sn || Re.data.exp !== void 0) && (sn !== an || (sn && Re.data.doc !== void 0))
      : sn
  )
    return "abs_mismatch";
  let { pairKeys: dn } = jt.root;
  if (Ye && dn === void 0) return "unsupported_version";
  let kn = Date.parse(Lt.validTo) / 1000;
  if (Ye && dn !== void 0 && (kn - Re.data.iat > zD || !KD(dn, kn, _e, Nt, me))) return "bad_signature";
  let hn = Math.floor(q / 1000) - Re.data.iat;
  if (hn < -DD) return "future_iat";
  let Ft = Math.min(kD[M], (Re.data.exp ?? Number.POSITIVE_INFINITY) - Re.data.iat),
    on = Re.data.iat + Ft;
  if (((ae.notAfter = on), Ft <= 0 || hn > Ft)) return "stale";
  return {
    issuedAt: Re.data.iat,
    notAfter: on,
    state: sn ? "absence" : "document",
    plan: Py(Re.data.plan),
    organizationUuid: Re.data.aud,
    accountUuid: Re.data.sub,
  };
}
function WD(f) {
  let M = [],
    F = "",
    W = !1;
  for (let K = 0; K < f.length; K++) {
    let V = f.charAt(K);
    if (W) {
      if (V === "\\" && K + 1 < f.length) {
        ((F += V + f[K + 1]), K++);
        continue;
      }
      if (((F += V), V === '"')) W = !1;
      continue;
    }
    if (V === '"') {
      ((W = !0), (F += V));
      continue;
    }
    if (V === ",") {
      (M.push(F), (F = ""));
      let Y = K + 1;
      while (Y < f.length && /\s/.test(f.charAt(Y))) Y++;
      K = Y - 1;
      continue;
    }
    F += V;
  }
  if (W) return [];
  return (M.push(F), M);
}
function KD(f, M, F, W, K) {
  let [V, Y, q] = K;
  if (V === void 0 || Y === void 0 || q === void 0 || K.length > 3) return !1;
  let ee = ID("sha512").update(F).digest("hex"),
    ae = `cc-signed-cache-pair-key-v1.${M}.${ee}.${V}`;
  if (
    !f.some((_e) => {
      let Ce = Ty(_e);
      return (
        Iy(Ce.asymmetricKeyType) && Cp(null, Buffer.from(ae, "utf8"), Ce, Buffer.from(Y, "base64url"))
      );
    })
  )
    return !1;
  let me = Ty({ key: Buffer.from(V, "base64url"), format: "der", type: "spki" });
  return Iy(me.asymmetricKeyType) && Cp(null, W, me, Buffer.from(q, "base64url"));
}
function Iy(f) {
  return f === "ml-dsa-65" || f === "ml-dsa-87";
}
function wy(f, M) {
  return M.ca && Boolean(f.checkIssued(M)) && f.verify(M.publicKey);
}
function VD(f) {
  let M = f.toLegacyObject().subject?.CN;
  return typeof M === "string" ? M : void 0;
}
function Ny(f, M) {
  let F = by(f.raw);
  return F !== void 0 && M > F;
}
function ky(f) {
  let M = new Ly(f);
  if (M.raw.length !== f.length) throw Error("trailing bytes after x5c certificate DER");
  return M;
}
function YD(f, M) {
  return M >= Date.parse(f.validFrom) - vD && M <= Date.parse(f.validTo);
}
function Dy(f) {
  try {
    return b(Buffer.from(f, "base64url").toString("utf8"));
  } catch {
    return;
  }
}
var JD = Tp + 256,
  XD = r(() => Qs.object({ jws: Qs.string().min(1), receivedAt: Qs.number() }));
function ZD(f) {
  return `${f}.signature.json`;
}
function qD(f) {
  return `${f}.signature-iat.json`;
}
var wX = ["remote-settings.json", "policy-limits.json"].map(qD);
function Hy(f) {
  return QD(ZD(f), XD());
}
function QD(f, M) {
  if (S()) return null;
  let F = Cy(f, JD, { refuseLinkOnWindows: !0 });
  if (F.kind !== "ok") return null;
  try {
    let W = M.safeParse(b(F.text));
    return W.success ? W.data : null;
  } catch {
    return null;
  }
}
function Pp(f, M) {
  return M === void 0 || M.includes(f) ? void 0 : "org_pin_mismatch";
}
function eL({ verification: f, held: M, pinnedOrgs: F }) {
  if (M.orgUuid !== void 0) {
    let K = Pp(M.orgUuid, F);
    if (K !== void 0) return { trusted: !1, reason: K };
  }
  let W;
  switch (f.result) {
    case "valid":
      if (!xy(f.verified)) return { trusted: !1, reason: "error" };
      if (f.statesLifetime !== !0) return { trusted: !1, reason: "no_lifetime" };
      W = f.verified;
      break;
    case "unsigned":
    case "malformed":
    case "no_embedded_root":
    case "bad_chain":
    case "cert_expired":
    case "no_marker":
    case "bad_signature":
    case "unsupported_version":
    case "wrong_type":
    case "aud_mismatch":
    case "sub_mismatch":
    case "ws_mismatch":
    case "sha_mismatch":
    case "abs_mismatch":
    case "future_iat":
    case "stale":
      return { trusted: !1, reason: f.result };
    default:
      return { trusted: !1, reason: "error" };
  }
  if (M.orgUuid === void 0) {
    let K = Pp(W.organizationUuid, F);
    if (K !== void 0) return { trusted: !1, reason: K };
  }
  return {
    trusted: !0,
    principal: {
      orgUuid: M.orgUuid ?? W.organizationUuid,
      accountUuid: M.accountUuid ?? W.accountUuid,
      workspaceUuid: M.workspaceUuid,
    },
  };
}
function Vl(f) {
  switch (f) {
    case "stale":
    case "future_iat":
    case "no_lifetime":
    case "unsigned":
    case "unsupported_version":
      return !0;
    case "malformed":
    case "no_embedded_root":
    case "bad_chain":
    case "cert_expired":
    case "no_marker":
    case "bad_signature":
    case "wrong_type":
    case "aud_mismatch":
    case "sub_mismatch":
    case "ws_mismatch":
    case "sha_mismatch":
    case "abs_mismatch":
    case "org_pin_mismatch":
    case "org_pin_unknown":
    case "error":
      return !1;
  }
}
function Fy({
  kind: f,
  cachePath: M,
  live: F,
  body: W,
  bodySha: K,
  account: V,
  pinnedOrgs: Y,
  nowMs: q,
  roots: ee,
}) {
  try {
    let ae = V?.organizationUuid || void 0,
      ue = V?.accountUuid || void 0,
      me = V?.workspaceUuid || void 0,
      _e = { orgUuid: ae, accountUuid: ue, workspaceUuid: me };
    if (ae !== void 0 && Pp(ae, Y) !== void 0) return { trusted: !1, reason: "org_pin_mismatch" };
    if (Nl(W)) return { trusted: !1, reason: "sha_mismatch" };
    return eL({
      verification: Uy({
        jws: F !== void 0 ? F.jws : Hy(M)?.jws,
        kind: f,
        orgUuid: ae,
        accountUuid: ue,
        workspaceUuid: me,
        unanchoredClaims: "accept",
        bodySha: K,
        nowMs: q,
        roots: ee,
      }),
      held: _e,
      pinnedOrgs: Y,
    });
  } catch (ae) {
    return (
      t(`signed-cache: judging a stored copy failed: ${C(ae)}`, { level: "error" }),
      { trusted: !1, reason: "error" }
    );
  }
}
var tL = {
    begin: "-----SIGNED-CACHE-ROOTS-BEGIN-----",
    roots: [
      {
        pem: `-----BEGIN CERTIFICATE-----
MIIB3TCCAYKgAwIBAgIUANUYY/tuc08yPd9Nsh7rY/zDEiwwCgYIKoZIzj0EAwIw
OjESMBAGA1UEChMJQW50aHJvcGljMSQwIgYDVQQDExtBbnRocm9waWMgQXBwcyBT
aWduaW5nIFJvb3QwHhcNMjYwOTAyMjMzNDMwWhcNNDEwODI5MjMzNDI5WjA6MRIw
EAYDVQQKEwlBbnRocm9waWMxJDAiBgNVBAMTG0FudGhyb3BpYyBBcHBzIFNpZ25p
bmcgUm9vdDBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABAsUtD9z65VTC61W8M40
B+bGEhcvb+8mLm/9aTh39H4lwLH0agHzBBqkt4dvqqGzo1J2pJN7L7UoX9nEEVbO
7rmjZjBkMA4GA1UdDwEB/wQEAwIBBjASBgNVHRMBAf8ECDAGAQH/AgEBMB0GA1Ud
DgQWBBQW+2L0kdDEOi+A6fBK5jpwNdtoCzAfBgNVHSMEGDAWgBQW+2L0kdDEOi+A
6fBK5jpwNdtoCzAKBggqhkjOPQQDAgNJADBGAiEA+vhhLCvaUT2ccO0ND0YZaUy0
e+zhUoJOBhE9hXPs+SkCIQCHdbMcFo/ZQEq/rVnaS8qv/BZvRfYoEm318TY0WBU4
XA==
-----END CERTIFICATE-----`,
        marker: "urn:anthropic:claude-code:signed-cache:production",
      },
    ],
    end: "-----SIGNED-CACHE-ROOTS-END-----",
  },
  zy = tL.roots;
var nL = `-----BEGIN PUBLIC KEY-----
MIIKMjALBglghkgBZQMEAxMDggohAPLVmh+4GzWDVRlsMZL0P9l/f2m2UGuvrFao
UUGvV5KrGFzyF1Yxnex/t4GeL6hzfsGsX9tKy2xAozZIDPw3zhY3GeKEk3DbjE8X
xx76VkhYoVtej7uak7m3Wu21HkXsBmbYaq8OdYzu6F0ofb8HdxgSPlMO7SoTME+t
jJtKlt31iC8nKjzlWvfsKXfY96ICPJEAdoDD4RnyzPUmCvmbPSqj4thBhoz3mg6Q
x7Ipn1SeSdrOy5Pgzqmpqz6mzc6/60wciTAJoHO857zgaPh7inqPnwtXIl3QCBwz
KVW/l/R+j4QWt8775aUEselqFh79GkFpP2/VovVEJHv/Zu+1CjkOWjK34psJpsYZ
F9n7VQptX82pbWaEOcsogbx4FOn6yKjLTMqksjZptErD7hkA9fgt00YsZvKNyd5J
WAwTHla6F79l3A9sNU11VBdMku7j0LilGgpJLKlyMNxpQHGvGCyKIr9IQ2QAw6Yd
myhPQnOzRtb/4yQSnh2bZlmyFFavT9BefXXa0tKvc9JX0rE02lQmKGJK0apHRC6d
t1I2QBlymP3pFnQ7LzHJqVB5L/lOiLwzmtHfXx8/TmQ0okH7fO+QmP18dQGLSMuN
PPGbquf0BjeCVWfcWnghEcpei6XCY9zxuIOZ6hUGPez7I93j9bMj56i2EBhBZyLo
bRdFUwLHdGdAZX6Dke26mO6nBRhUh2ygxLMEs23vn9KM79w12zVeVNKXK53TILmX
+Db0gmpU+su+aPVoO5a1FKUUIrlKkkhtegrHlZo0C/hG5DSDu1DrRjtHOO6/mbvO
hSUUxtdZy+9Xxmgi99EFZxT3fJgEuzkz5gVQ412LgfMuBzaaaVncXa99fmlUncmo
iEBVfff2Iov8mWuJYNPObLJaVI3Q0BGvUH/QVckjkTNYhqdci4H3UnSljGxO6msV
lWMKLvxrsVMHmY8l8UQIXaUy6NrJ+7jWA9vjun2UibP2k5jKhi22q9LCkppe02t8
emL6igcreTOxAXBFUgoU43+fQCpzeOg+TzK1JHqD7+HIosOXwbizSlwMRzg+JnnS
3BJakBjNslkr2saQWjzv9r1Z2+9cwgnr2WDR4TPUTEw0ZYMkOvxc6cqsaDBmpMw5
USZTVhAoJTbigFrM39RaOFKaFzLGAF+ZiKY/Sw/PXFgddwEbKUMQR7H5QLqC6APB
NOPfedhCxY9GafEmuM3IJy0WULz2Ye/2Y/Yvxr+vWi5eZ8XWVVMh7EHBfj4iPfuu
rIr5W36QKxsa/Nt0hjnAwpcIblIIH1g1u+HiY9bp/zhrKNjfW1j4y98cMRLpGFcm
A32Myv3W3bMbDn8Ybrx/kPlxO1oUd3Czfv01H33IkeZ4mCPq6dHWe9n2/v0szJws
4SOTcDHiGiJUySl4tV6JftUdOoaQze6u1ruKsRDcJImPJoBqh8zSGyW7EbtJKqqo
QzSlK+ZPbDglOFaDL/tvQ6GJncVQL9tkEqHJHxWdMNwCPFAnNVvI24uyACrmkPsf
QkCTqBCupCs48Wu5V9aHnmde1cTA6LwjDMNMfJh6YAhLV88Cs8usDcuHlH0HIOGp
buHbakc2AwNMhpInGEG67yzi4gNUtSP0Uca+SarXXtojs5saH2cS+8yf90RV2DJd
y5s1NzA/UViRKnqE4Fw8FSkS8hjImdZdpQ3zydJCVx2ZP34KnzJGXUfMaMd5/176
MNu92kljQMFXRuKiklBS6XProxLTWFj22jpYuLpJrdUf2q6B1e68AaPBPFjWPeqt
JlmswwPNo3YUx1A9aOeqtsROmCbq2GUSmBSfBeEyOOaJsXpFZ/4sjl4QvGkcPs8Y
ND5cKKDxD6kQbm629Kd5v8vrT0EdQgixiObSgrYdQWNVfrkXd83qjDeveDUQ1QKv
jDFHT+PlRIGQROrtFO+2Om41G7LWYe31ql7KT6C+Cm1Wh79zBYltyvwELOIf2RKZ
VM58hC6zIBky7/n0f+U+lkNsyUeGOmP7yIX2OExyibb52qrlRE7YrVanUxRftNY5
N829RPjUiajSllQOxwpQU2zhlPuu+0lbsIzVSUgFRllfqNZG8AC3ma3tQolfpBkm
fQmn4sbaa80fRUvfN6GO7/utCF8B04B8MUzKV9vSTg+51wHbFxPRhQu2ClB/kC3n
UQBSLp7KY6XFeWiSV4gNgX92o/GkX+OhRFu1H0XZMtlUVVi8J/sXxTyGMhhsJFrd
8iLeAJKwJhxhE7B0nuoFFTc6L3+sRFUe8UwxDuOZA5y52CmnWX231017idW3HFhC
vLqHGLJ/xFLA+hQPM4zhMPqd4/dlFvnvrAUMi9jN2eeHN2YBE3A1/0GFZMRKs9bS
22Oni5lCkWHgjYpIseuBlkG69ITOOsTcZSkY/4kzSm5Geus+r+xcM27yqW593Rwe
iInFuS6226lzqFJiJzviIgbyJQhmpkwmuzhvFya+wQpyZV8alFq57SUcOxyF/tEg
GjOfrwACw+fDyNHSZkFzcbZcK0Jy180FYCDJphPNoHw5LfdEMjcAu3WjAC4wZ5Xb
sTcB2S5THcSRDQ04E+AjK6wNNPxlsqtk/4Z6wM8MGUyvXIWAxWXBV//f1HyR+QM7
1zN4P0pVgVvt86Jj1g+JxlBksqL+xC+B2hohO7QArYZ5LkJ5xHrGWxMaSTV5v5TE
/PwpJj3FmtVu8ZanxHnlHCi0rKlOUYnyaK770tblJlYf7kfgMJl5e24LrOdY3i4P
j4HCFchvK+xYIIzT9gRdNjNmjuef3lSJGve1iYe7JYKdtd0pn0BeRpdG3VAY9Efh
APWYya5QsFKl1KSE04CGSxS7zFirgxlthitJFA6ouXXn16ZxZu2ikqP98ol22DJV
QUzyDNypHIY2dfdG7QyiIa9v6WW/O0gCZyY/LBfTXHtiVT9tbXVbbo2pDAwmLyx2
dxRhDibY4VZ2GC/3akbXrpvx2sbCdvu8Fn6BH5gXN8X21cTNHnb97q2nE6aFd+sh
1XyhAIvxpVlT6QtyR/H6RqGMfsH3HXRTxdCho5+rTJpUGb/s+gyxvy7CGZ1riRVY
zMZqtTc1zx1H2+BXm0Tz7spO3IwL5FrkD6b6TGgICO5LvTSAqvvycA8T9x7+l6gk
bWIxX0eLXWfJOaTpUD2X7D6ELIGt8Ic2zESkHOkSOg5I9CCA9f6gdrOXSxIF9x19
jk9n7W2qbYNhKNsxQccB+iUL1EinbTqO4nNHePYQM8f1XouKqXX3d/90BWoAfjEz
fxYUNFTMHkKCe40FJVTJwg2xdFdmN+ODOtnZE7/2l+GCp9VtL0x1LjMfTHqimic8
rsOiVktGSDU5wf8rGqhtyKzU6R9qxB+b37nS2xXiATb7TN0rbnBQuPmEw4+sTKZw
V1u/zqYH8rYyfiw5kab2i2HetJyV+nUyvIpybPCw1CAmxTjCYmVEPvVfrw+1lkHd
glPDuBJZ2V9yI/oxfgmcfP1/nAIo+w==
-----END PUBLIC KEY-----`;
var By = {
    marker: "urn:anthropic:claude-code:signed-cache:production",
    issuingCommonName: "Claude Code Signed Cache Issuing CA",
    pairKeys: [nL],
  },
  ei = void 0,
  jy = Object.freeze(
    zy.map((f) => {
      let { issuingCommonName: M, pairKeys: F } = ei !== void 0 && f.marker === ei.marker ? ei : By;
      return Object.freeze({ ...f, issuingCommonName: M, pairKeys: Object.freeze(F) });
    }),
  );
function oL() {
  if (ei !== void 0 && xs() && jy.some((f) => f.marker === ei.marker)) return ei.marker;
  return By.marker;
}
function rL(f, M) {
  return Object.freeze(f.filter((F) => F.marker === M));
}
function Gy() {
  return rL(jy, oL());
}
A();
var sL = {},
  GX = un(sL, null);
function $y(f, M) {
  if (M in f) return f[M];
  if (l() !== "windows") return;
  let F = Object.keys(f).find((W) => W.toUpperCase() === M.toUpperCase());
  return F === void 0 ? void 0 : f[F];
}
ot();
he();
y();
class Qy {
  captured = Wy();
  capturedOwn = Ky();
  carrier = Vy();
  ownSessionIds = Yy();
  selfHostedRunnerChild = Jy();
  toolsGrantedRunnerChild = qy();
  tags = Zy();
  anthropicHostedContainer = Xy();
  get atStartup() {
    return this.captured;
  }
  get isSessionIngressUrlSet() {
    return this.capturedOwn;
  }
  get ownCcrSessionIds() {
    return this.ownSessionIds;
  }
  get isSelfHostedRunnerChild() {
    return this.selfHostedRunnerChild;
  }
  get isAnthropicHostedContainer() {
    return this.anthropicHostedContainer;
  }
  get isToolsGrantedRunnerChild() {
    return this.toolsGrantedRunnerChild;
  }
  get tagsAtStartup() {
    return this.tags;
  }
  get bridgeCarrier() {
    return this.carrier;
  }
  get isBridgeCarrierChild() {
    return this.carrier === "child";
  }
  reset() {
    ((this.captured = Wy()),
      (this.capturedOwn = Ky()),
      (this.carrier = Vy()),
      (this.ownSessionIds = Yy()),
      (this.selfHostedRunnerChild = Jy()),
      (this.toolsGrantedRunnerChild = qy()),
      (this.tags = Zy()),
      (this.anthropicHostedContainer = Xy()));
  }
}
var XX = o(new Qy(), (f) => f.reset());
function Wy() {
  return process.env.SESSION_INGRESS_URL ?? process.env.ANTHROPIC_BASE_URL;
}
function Ky() {
  return process.env.SESSION_INGRESS_URL !== void 0;
}
function Vy() {
  let f = process.env.CLAUDE_CODE_BRIDGE_MCP_CARRIER;
  if (f === "1" || !f) return f ? "child" : void 0;
  if (process.env.CLAUDE_CODE_ENVIRONMENT_KIND === "byoc" && u(process.env.CLAUDE_CODE_REMOTE)) {
    delete process.env.CLAUDE_CODE_BRIDGE_MCP_CARRIER;
    return;
  }
  return "descendant";
}
function Yy() {
  return [process.env.CLAUDE_CODE_REMOTE_SESSION_ID, process.env.CLAUDE_CODE_SESSION_ID].filter(
    (f) => f !== void 0 && bo(f),
  );
}
function Jy() {
  return (
    u(process.env.CLAUDE_CODE_REMOTE) &&
    process.env.CLAUDE_CODE_ENVIRONMENT_KIND === "byoc" &&
    process.env.CLAUDE_CODE_REMOTE_ENVIRONMENT_TYPE === "self_hosted"
  );
}
function Xy() {
  let f = process.env.CLAUDE_CODE_ENVIRONMENT_KIND?.trim();
  return (
    u(process.env.CLAUDE_CODE_REMOTE) &&
    (!f || f === "anthropic_cloud") &&
    process.env.CLAUDE_CODE_REMOTE_ENVIRONMENT_TYPE?.trim() !== "self_hosted"
  );
}
function Zy() {
  return process.env.CLAUDE_CODE_TAGS;
}
function qy() {
  return !1;
}
O();
y();
O();
he();
function Yl() {
  return m.CLAUDE_CODE_REMOTE_ENVIRONMENT_TYPE === "self_hosted";
}
function iL() {
  return m.CLAUDE_CODE_REMOTE === !0 && m.CLAUDE_CODE_ENVIRONMENT_KIND === "byoc";
}
function eO() {
  return iL() && Yl();
}
var IZ = o(new Map(), (f) => f.clear());
function tO() {
  return m.CLAUDE_CODE_REMOTE_SESSION_ORIGIN === "review";
}
function nO() {
  return eO() && tO();
}
import { join as aL } from "path";
i();
var lL = Object.freeze({
  modelPolicy: Object.freeze([
    "availableModels",
    "enforceAvailableModels",
    "availableModelsMatch",
    "deniedModels",
    "model",
    "modelOverrides",
  ]),
  loading: Object.freeze(["parentSettingsBehavior", "forceRemoteSettingsRefresh"]),
  autoModeOff: "disableAutoMode",
  telemetryOff: Object.freeze([
    "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC",
    "DISABLE_TELEMETRY",
    "DO_NOT_TRACK",
    "DISABLE_ERROR_REPORTING",
    "CLAUDE_CODE_CUSTOM_OAUTH_URL",
  ]),
});
function oO() {
  return (
    bt(
      () => m.CLAUDE_CODE_HOST_NARROWS_SERVED_SETTINGS && m.CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST && dL(),
    ) && !cL()
  );
}
function dL() {
  let f = m.CLAUDE_CODE_ENVIRONMENT_KIND;
  return m.CLAUDE_CODE_REMOTE === !0 && (f === void 0 || f === "anthropic_cloud") && !Yl();
}
function cL() {
  return l() !== "linux" || [aL(Co(), "managed-settings.json"), fy()].some(uL);
}
function uL(f) {
  try {
    return (a().lstatSync(f), !0);
  } catch (M) {
    return !_(M);
  }
}
function rO(f) {
  let { modelPolicy: M, loading: F, autoModeOff: W, telemetryOff: K } = lL,
    V = Pn(f, [...Zs.settings, ...M, ...F, W]),
    Y = yo(f);
  if (Y !== void 0) V.pluginConfigs = Y;
  let q = Qu(f).kept;
  if (q !== void 0) V.autoMode = q;
  let ee = f.permissions;
  if (e(ee)) {
    if (ee[W] !== void 0) V.permissions = Pn(ee, W);
  } else if (ee !== void 0 && ee !== null) V.permissions = { [W]: "disable" };
  let ae = ge(e(f.env) ? f.env : {}, (me, _e) => K.includes(_e.toUpperCase()));
  if (Object.keys(ae).length > 0) V.env = ae;
  if (Object.values(Zt(f, xo)).some((me) => me !== null && !Wr(me)))
    V.allowManagedHooksOnly = ar(V.allowManagedHooksOnly ?? !1) !== !1;
  return V;
}
L();
N();
var pL = "tengu_clever_wadler";
function sO() {
  return w(pL, !1);
}
N();
var fL = "bot_protected_tengu_hazy_reddy";
function iO() {
  return w(fL, !0);
}
var aO = new Set(["disableAllHooks", "disableReplyCheck"]),
  lO = ["accessKeyIdVar", "secretAccessKeyVar", "sessionTokenVar"],
  gL;
function dO(f) {
  let M = f.enabledPlugins,
    F = Object.entries(M ?? {}).flatMap(([W, K]) =>
      K === !1 && W.endsWith(`@${jr}`) && gL?.(M, W) === !0 ? [W] : [],
    );
  return F.length > 0 ? Object.fromEntries(F.map((W) => [W, !1])) : void 0;
}
var mL;
function cO(f, M) {
  return mL?.(f, M);
}
var _L;
function uO(f, M) {
  return Jl(f) ? void 0 : _L?.(M);
}
var EL;
function pO(f, M) {
  return Jl(f) ? {} : (EL?.(M) ?? {});
}
var SL;
function Jl(f) {
  return SL?.(f) ?? !0;
}
function Ip(f) {
  let M = { ...f };
  Ha(M);
  let F = {};
  for (let Ge of Mn()) {
    let { path: ye, restrictive: Re } = Ge;
    if (aO.has(ye[0])) continue;
    let Ye = vo(Ge, M);
    if ((typeof Ye === "boolean" || typeof Ye === "string") && so(Re).includes(Ye)) nn(F, ye, Ye);
  }
  if (Tt(M, ["attribution"]) === !1) nn(F, ["attribution", "sessionUrl"], !1);
  let W = ia(M.permissions, ["deny", "ask", "disableBypassPermissionsMode", "disableAutoMode"]);
  if (W) F.permissions = { ...F.permissions, ...W };
  for (let Ge of hL) if (M[Ge] !== void 0) F[Ge] = M[Ge];
  for (let [Ge, ye] of Object.entries(M))
    if (
      ((Ge.startsWith("disable") && (ye === !0 || ye === "disable")) ||
        (Ge.startsWith("enable") && ye === !1)) &&
      !aO.has(Ge)
    )
      F[Ge] = ye;
  if (M.disableAllHooks === !0) F.allowManagedHooksOnly = !0;
  if (Array.isArray(M.httpHookAllowedEnvVars) && M.httpHookAllowedEnvVars.length === 0)
    F.httpHookAllowedEnvVars = [];
  let K = ia(M.sandbox, ["allowManagedExcludedCommandsOnly"]),
    V = ia(M.sandbox?.filesystem, ["deny", "denyRead", "denyWrite", "allowManagedReadPathsOnly"]),
    Y = ia(M.sandbox?.network, ["deniedDomains", ...co, "strictAllowlist", "allowManagedDomainsOnly"]),
    q = ia(M.sandbox?.credentials, ["files", "envVars"]) ?? {},
    ee = M.sandbox?.credentials?.awsPairs,
    ae = e(ee) && lO.some((Ge) => Ge in ee),
    me = (Array.isArray(ee) ? ee : ae ? [ee] : []).flatMap((Ge) =>
      e(Ge) ? lO.map((ye) => Ge[ye]) : [],
    ),
    _e = ee !== void 0 && !Array.isArray(ee) && !ae,
    Ce = Qo.filter((Ge) => _e || me.includes(Ge));
  if (Ce.length > 0)
    q.awsPairs = Ce.map((Ge, ye) => ({ accessKeyIdVar: Ge, secretAccessKeyVar: `${va}${ye + 1}_` }));
  let We = M.sandbox?.credentials?.sigv4;
  if (We) {
    let Ge = {};
    for (let [ye, Re] of Object.entries(We)) if (Re === "deny") Ge[ye] = "deny";
    if (Object.keys(Ge).length > 0) q.sigv4 = Ge;
  }
  let rt = Object.keys(q).length > 0;
  if (K || V || Y || rt) {
    let Ge = F.sandbox ?? {};
    F.sandbox = {
      ...Ge,
      ...K,
      ...(V && { filesystem: { ...Ge.filesystem, ...V } }),
      ...(Y && { network: { ...Ge.network, ...Y } }),
      ...(rt && { credentials: { ...Ge.credentials, ...q } }),
    };
  }
  return Object.keys(F).length > 0 ? F : null;
}
function ia(f, M) {
  if (!f) return;
  let F = {};
  for (let W of M) if (f[W] !== void 0) F[W] = f[W];
  return Object.keys(F).length > 0 ? F : void 0;
}
var hL = [
  "allowedMcpServers",
  "deniedMcpServers",
  "allowManagedMcpServersOnly",
  "disabledMcpjsonServers",
  "allowManagedHooksOnly",
  "allowedHttpHookUrls",
  "strictKnownMarketplaces",
  "allowedMarketplaces",
  "blockedMarketplaces",
  "strictPluginOnlyCustomization",
  "availableModels",
  "enforceAvailableModels",
  "availableModelsMatch",
  "deniedModels",
  "allowedProviders",
];
i();
function fO() {
  return m.CLAUDE_CODE_RUNS_UNTRUSTED_CODE && m.CLAUDE_CODE_REMOTE;
}
h();
i();
tr();
var yL = "remote-settings.json",
  OL = 5000;
var yO = "remote-settings-helper-consent";
function RL() {
  return hO(T(), yO);
}
function AL(f, M) {
  let F = $u(f, M);
  return qS(F) ? F : void 0;
}
function CL(f) {
  let M = Z(f, (F, W) => W.startsWith("$") && W !== "$schema");
  if (Object.keys(M).length !== Object.keys(f).length) OO.set(M, f);
  return M;
}
function gO(f) {
  return OO.get(f) ?? f;
}
var OO = new WeakMap();
class RO {
  sessionCache = null;
  storedAccountReader = null;
  storedCopyGateCovers = !0;
  storedCopyOrgPin = { kind: "unreadable" };
  mayHideDialog = () => !1;
  writesForHiddenDialog = () => !1;
  seededUnjudged = null;
  uncheckedCopyVerdicts = new WeakMap();
  storedCopyTrust = "not_asked";
  storedCopyRefusal = null;
  helperTierReadAtMs = null;
  refusedCopyHelperTier = null;
  droppedHelperTier = null;
  eligible = void 0;
  eligibilityMemo = void 0;
  machinePinsSignInMemo = void 0;
  ineligibleReason = void 0;
  eligibleButForNamedProfile = !1;
  evalPolicySnapshotOnly = !1;
  hybridTokenRenewalDue = !1;
  hybridOrganizationUuid = null;
  usesGatewayVariable = !1;
  hybridSignInEnded = !1;
  hybridSignInRemoved = !1;
  hybridBlockFilter = null;
  hybridHostsWithheld = !1;
  hybridSignInGone = !1;
  hybridSignInGoneChanged = p();
  setHybridSignInGone(f) {
    if (this.hybridSignInGone === f) return;
    this.hybridSignInGone = f;
    try {
      this.hybridSignInGoneChanged.emit();
    } catch (M) {
      t(`Remote settings: sign-in-gone listener threw: ${C(M)}`, { level: "error" });
    }
  }
  hybridProviderFromOrganization = !1;
  hybridOnlyForConnection = !1;
  hybridSignInKeepsCredentialAside = !1;
  hybridOnManagedComputerWithNoPin = !1;
  hybridLeftOut = null;
  hybridMarketplacesOffered = null;
  hybridPluginLocksByUrl = new Map();
  hybridPluginLockRules = null;
  pluginMcpServersListed = [];
  pluginLocksByUrlView = null;
  hybridNote = null;
  hybridCacheLeftOut = null;
  lastLoadStatus = void 0;
  lastLoadOkAtMs = void 0;
  hybridCacheLastRead = void 0;
  loadCycleEnded = !1;
  loadCycleBegun = !1;
  loadCycleRetrying = !1;
  loadCycleEndedSignal = p();
  loadBackstopReleased = !1;
  lastLoadStatusChanged = p();
  hybridStateWritten = p();
  policySettingsNotified = !1;
  verifiedPayload = null;
  verifiedByGateway = void 0;
  verifiedWith = void 0;
  verifiedForOrganization = void 0;
  verifiedFor = void 0;
  organizationsByBaseUrl = new Map();
  heldOutsideOrgPin = null;
  answerRefusedOutsideOrgPin = !1;
  heldWithNoVerdict = !1;
  copyBehindHold = null;
  liveStatements = new WeakMap();
  signers = new WeakMap();
  namedNoneOf = new WeakMap();
  senders = new WeakMap();
  unverifiedView = null;
  projectedView = null;
  projectedParse = null;
  narrowedView = null;
  viewWithoutAutoMode = null;
  watchedAutoModeListsSwitch = void 0;
  consentedPayload = null;
  storedPayload = null;
  storedAs = "nothing";
  machinePluginsMovedBy = void 0;
  deferredPayload = null;
  resetEpoch = 0;
  backendView = void 0;
  coworkCloudHolds = {};
  restrictionsFromWorker = void 0;
  documentFromWorker = void 0;
  restrictionsFromWorkerArrived = () => {};
  restrictionsFromWorkerArrive = new Promise((f) => {
    this.restrictionsFromWorkerArrived = f;
  });
  heldSoFar(f) {
    let M = Object.keys(this.coworkCloudHolds).length > 0;
    if (!M && !Jr()) return f;
    if (f !== null) {
      let F = ep(this.coworkCloudHolds, f);
      return ((this.coworkCloudHolds = ea(Zt(F, ["autoMode.allow", "autoMode.environment"]))), F);
    }
    return M ? this.coworkCloudHolds : null;
  }
  replaceSessionCache(f, M) {
    let F = M?.verified === !0 || !Jr();
    if (!F && f !== null && f === this.sessionCache) return;
    let W = this.heldSoFar(F ? NL(f) : null),
      K = W === this.sessionCache;
    if ((this.keepHelperLeaving(), (this.sessionCache = W), M?.verified)) {
      if (this.heldWithNoVerdict && W === this.heldOutsideOrgPin)
        ((this.heldOutsideOrgPin = null), (this.heldWithNoVerdict = !1));
      if (
        ((this.seededUnjudged = null), M.answeringOrganization !== void 0 || W !== this.verifiedPayload)
      )
        this.verifiedFor = M.answeringOrganization;
      ((this.verifiedPayload = W),
        (this.verifiedByGateway = bn()?.url),
        (this.verifiedWith = M.sentWith),
        (this.verifiedForOrganization = M.sentForOrganization));
      let V = e(W?.env) ? $y(W.env, "ANTHROPIC_BASE_URL") : void 0;
      if (typeof V === "string" && M.sentForOrganization) {
        let Y = V.trim();
        this.organizationsByBaseUrl.set(
          Y,
          new Set(this.organizationsByBaseUrl.get(Y)).add(M.sentForOrganization),
        );
      }
      if (W !== null && (M.statement !== void 0 || !K))
        (this.liveStatements.set(W, { jws: M.statement }),
          this.signers.delete(W),
          this.namedNoneOf.delete(W));
      if (((this.projectedView = null), (this.projectedParse = null), M.consentDeferred))
        this.deferredPayload = W;
      this.hybridStateWritten.emit();
    }
  }
  seedFromDisk(f) {
    let M = Object.keys(this.coworkCloudHolds).length > 0 ? ep(this.coworkCloudHolds, f) : f;
    ((this.sessionCache = M), this.seedConsentBaseline(M));
  }
  seedConsentBaseline(f) {
    let M = (W) => {
        let K = AL(f, W);
        if (K === void 0) return !0;
        let V = ML();
        return V !== void 0 && (rh(V, K, f.claudeMd) || V === Vu($u(f, W, !0)));
      },
      F = ["enabling", "listing", "nothing"].find((W) => M(W));
    if (F === "enabling") this.consentedPayload ??= f;
    if (F !== void 0 && this.storedPayload === null) ((this.storedPayload = f), (this.storedAs = F));
  }
  get approvedPayload() {
    let { consentedPayload: f, storedPayload: M, machinePluginsMovedBy: F } = this;
    return M !== null && M !== f && F !== void 0 && oh(M, F, this.storedAs).length === 0 ? M : f;
  }
  isApproved(f) {
    return f === this.consentedPayload || (f === this.storedPayload && f === this.approvedPayload);
  }
  markConsented(f, M) {
    if (((this.storedPayload = f), (this.storedAs = M), M === "enabling")) this.consentedPayload = f;
  }
  dropConsentDeferral() {
    this.deferredPayload = null;
  }
  markPolicySettingsNotified() {
    this.policySettingsNotified = !0;
  }
  recordEligibility(f, M) {
    if (((this.eligible = f), M.memoize))
      ((this.eligibilityMemo = f),
        (this.ineligibleReason = f ? void 0 : M.ineligibleReason),
        (this.eligibleButForNamedProfile = M.eligibleButForNamedProfile === !0));
  }
  resetListener = null;
  registerResetListener(f) {
    if (this.resetListener !== null)
      throw Error(
        "registerSyncCacheResetListener: a listener is already registered; a second one would unhook the first",
      );
    this.resetListener = f;
  }
  keepHelperLeaving() {
    if (this.sessionCache === this.verifiedPayload) {
      let f = wp(this.sessionCache);
      this.droppedHelperTier =
        f === null
          ? this.droppedHelperTier
          : { ...f, env: { ...this.droppedHelperTier?.env, ...f.env } };
    }
  }
  reset() {
    (this.keepHelperLeaving(),
      (this.sessionCache = null),
      (this.helperTierReadAtMs = null),
      (this.storedCopyTrust = "not_asked"),
      (this.storedCopyRefusal = null),
      (this.refusedCopyHelperTier = null),
      (this.storedAccountReader = null),
      (this.storedCopyGateCovers = !0),
      (this.storedCopyOrgPin = { kind: "unreadable" }),
      (this.mayHideDialog = () => !1),
      (this.writesForHiddenDialog = () => !1),
      (this.seededUnjudged = null),
      (this.uncheckedCopyVerdicts = new WeakMap()),
      (this.eligible = void 0),
      (this.eligibilityMemo = void 0),
      (this.machinePinsSignInMemo = void 0),
      (this.ineligibleReason = void 0),
      (this.eligibleButForNamedProfile = !1),
      (this.hybridTokenRenewalDue = !1),
      (this.evalPolicySnapshotOnly = !1),
      (this.hybridOrganizationUuid = null),
      (this.usesGatewayVariable = !1),
      (this.hybridSignInEnded = !1),
      (this.hybridSignInRemoved = !1),
      (this.hybridBlockFilter = null),
      (this.hybridHostsWithheld = !1),
      (this.hybridProviderFromOrganization = !1),
      (this.hybridOnlyForConnection = !1),
      (this.hybridSignInKeepsCredentialAside = !1),
      (this.hybridOnManagedComputerWithNoPin = !1),
      (this.hybridLeftOut = null),
      (this.hybridMarketplacesOffered = null),
      (this.hybridPluginLocksByUrl = new Map()),
      (this.hybridPluginLockRules = null),
      (this.pluginLocksByUrlView = null),
      (this.hybridNote = null),
      (this.hybridCacheLeftOut = null),
      (this.lastLoadStatus = void 0),
      (this.lastLoadOkAtMs = void 0),
      (this.hybridCacheLastRead = void 0),
      (this.loadCycleEnded = !1),
      (this.loadCycleBegun = !1),
      (this.loadCycleRetrying = !1),
      (this.loadBackstopReleased = !1),
      (this.policySettingsNotified = !1),
      (this.verifiedPayload = null),
      (this.verifiedByGateway = void 0),
      (this.verifiedWith = void 0),
      (this.verifiedForOrganization = void 0),
      (this.verifiedFor = void 0),
      (this.liveStatements = new WeakMap()),
      (this.signers = new WeakMap()),
      (this.namedNoneOf = new WeakMap()),
      (this.unverifiedView = null),
      (this.projectedView = null),
      (this.projectedParse = null),
      (this.narrowedView = null),
      (this.viewWithoutAutoMode = null),
      (this.consentedPayload = null),
      (this.storedPayload = null),
      (this.deferredPayload = null),
      (this.heldOutsideOrgPin = null),
      (this.heldWithNoVerdict = !1),
      (this.answerRefusedOutsideOrgPin = !1),
      (this.copyBehindHold = null),
      this.resetEpoch++,
      this.setHybridSignInGone(!1),
      this.emitLoadStatusChanged(void 0));
  }
  emitLoadStatusChanged(f) {
    try {
      this.lastLoadStatusChanged.emit(f);
    } catch (M) {
      t(`Remote settings: load-status listener threw: ${C(M)}`, { level: "error" });
    }
  }
}
var bL = new d(() => new RO());
function Vn() {
  return bL.of(B().host);
}
function TL() {
  let { sessionCache: f, verifiedPayload: M } = Vn();
  return f !== null && f === M;
}
function Xl() {
  return Ay() || (((!ps() && !fs()) || Ry()) && Vn().mayHideDialog());
}
function AO() {
  return Vn().lastLoadStatus;
}
function ti() {
  return;
}
function qr() {
  return Vn().evalPolicySnapshotOnly;
}
var Q4 = new d(() => new Map());
var e3 = new d(() => new Set());
var t3 = new d(() => new Map());
var n3 = new d(() => new Map());
var o3 = new d(() => new Set());
var r3 = new d(() => ({
  held: void 0,
  running: void 0,
  afterRefusal: !1,
  gatewaySignIn: { auth: null, heldAt: 0, refreshInFlight: null },
  identityProviderRefusedAt: void 0,
  identityProviderGrant: { held: void 0, spent: void 0, readFailed: !1 },
}));
var s3 = new d(() => ({ credentials: new Set(), resources: new Set() }));
var i3 = new d(() => ({ value: !1 }));
var a3 = new d(() => ({ value: !1 }));
var l3 = new d(() => ({ value: !1 }));
var d3 = new d(() => ({ value: !0 }));
var c3 = new d(() => ({ value: !1 }));
var u3 = new d(() => ({ usage: !1, errorReports: !1 }));
function Dp() {
  return S() || qr();
}
function CO(f) {
  let { projectedView: M, projectedParse: F, restrictionsFromWorker: W } = Vn();
  return f !== null && (M?.view === f || F?.view === f || W?.restrictions === f || PL(f));
}
function bO(f) {
  let { projectedParse: M } = Vn();
  return M?.view === f ? M.raw : void 0;
}
function PL(f) {
  return Yr() && Object.keys(f).length > 0 && x(ea(f), f);
}
var IL = [["allowedHttpHookUrls"], ["httpHookAllowedEnvVars"], ["isolation", "required"]],
  TO = [
    { path: ["sandbox", "credentials", "files"], names: "path" },
    { path: ["sandbox", "credentials", "envVars"], names: "name" },
  ];
function PO(f) {
  for (let M of [
    ["permissions", "deny"],
    ["permissions", "ask"],
  ]) {
    let F = Tt(f, M);
    if (Array.isArray(F)) {
      let W = F.filter((K) => typeof K !== "string" || !Eo.test(K));
      nn(f, M, W);
    }
  }
}
function IO(f) {
  for (let F of IL) nn(f, F, void 0);
  for (let { path: F, names: W } of TO) {
    let K = Tt(f, F),
      V = (Array.isArray(K) ? K : [K]).flatMap((Y) =>
        e(Y) && typeof Y[W] === "string" ? [{ [W]: Y[W], mode: "deny" }] : [],
      );
    nn(f, F, V.length > 0 ? V : void 0);
  }
  PO(f);
  for (let { path: F, restrictive: W } of Mn()) {
    let K = Tt(f, F),
      V = F[0] === "strictPluginOnlyCustomization" ? K : ar(K);
    if (W === !0 && V === !1) nn(f, F, void 0);
  }
  let M = f.strictPluginOnlyCustomization;
  if (Array.isArray(M) && !M.some((F) => Gs.includes(F))) delete f.strictPluginOnlyCustomization;
  if (f.availableModelsMatch === "prefix") delete f.availableModelsMatch;
}
function wO(f) {
  let M = { ...Ip(f) };
  if ((IO(M), f.parentSettingsBehavior === "merge")) M.parentSettingsBehavior = "merge";
  let F = yo(f);
  if (F !== void 0) M.pluginConfigs = F;
  let W = Object.entries(f.enabledPlugins ?? {}).filter(
    ([K, V]) => V === !1 && !(K.includes("@") && cu(K.slice(K.lastIndexOf("@") + 1)) === jr),
  );
  return W.length === 0 ? M : { ...M, enabledPlugins: Object.fromEntries(W) };
}
function mO(f) {
  if (!f || !Dp()) return f;
  let M = { ...Ip(f) };
  if ((PO(M), S())) {
    if ((IO(M), f.fastMode === !1)) M.fastMode = !1;
    if (f.fastModePerSessionOptIn === !0) M.fastModePerSessionOptIn = !0;
    if (
      (f.autoMemoryEnabled !== void 0 && f.autoMemoryEnabled !== !0) ||
      u(f.env?.CLAUDE_CODE_DISABLE_AUTO_MEMORY)
    )
      M.autoMemoryEnabled = !1;
    let W = Object.entries(e(f.skillOverrides) ? f.skillOverrides : {}).flatMap(([K, V]) =>
      V === "off" ? [[K, "off"]] : [],
    );
    if (W.length > 0) M.skillOverrides = Object.fromEntries(W);
    if (f === Vn().verifiedPayload) {
      if (typeof f.claudeMd === "string" && f.claudeMd !== "") M.claudeMd = f.claudeMd;
      let K = dO(f);
      if (K !== void 0) M.enabledPlugins = K;
      let { lists: V, grants: Y } = Vr(f.autoMode, Jl(f));
      for (let [q, ee] of Object.entries({ ...V, ...Y })) nn(M, ["autoMode", q], ee);
    }
  }
  let F = yo(f);
  if (F !== void 0) M.pluginConfigs = F;
  return { ...M, managedSourcesBehavior: "merge" };
}
function wL() {
  return bt(
    () =>
      Jr() ||
      ms() ||
      (m.CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST && ig.has(m.CLAUDE_CODE_ENTRYPOINT ?? "")) ||
      Ai() ||
      fO() ||
      (nO() && iO()),
  );
}
function NO() {
  return ti() ?? hO(T(), yL);
}
var kO = 8388608;
function DO(f) {
  return f;
}
function NL(f) {
  if (f === null || !Jr()) return f;
  let M = ea(f);
  return x(M, f) ? f : M;
}
function kL() {
  if ((Fi(), wL())) return null;
  let f = Vn(),
    M = f.storedCopyRefusal;
  if (M !== null && Xl() && Date.now() - M.atMs < OL)
    return ((f.storedCopyTrust = { trusted: !1, reason: M.reason }), null);
  ((f.storedCopyTrust = "not_asked"), (f.storedCopyRefusal = null), (f.refusedCopyHelperTier = null));
  try {
    let F = DL();
    return F !== null && LL(F) ? F : null;
  } catch (F) {
    if (Oo(F)) t(`Remote settings: Disk cache exceeds ${kO} bytes; ignoring it as if absent`);
    return null;
  }
}
function DL() {
  let f = UL();
  if (f === null) return null;
  let M = b(Ve(f));
  if (!M || typeof M !== "object" || Array.isArray(M)) return null;
  return CL(M);
}
function LL(f) {
  let M = Vn();
  if (!Xl() || !M.storedCopyGateCovers || ti() !== void 0 || M.evalPolicySnapshotOnly)
    return ((M.storedCopyTrust = "not_asked"), !0);
  let F = M.storedCopyOrgPin;
  if (F.kind === "read") {
    let K = _O(f, F.orgs);
    if (K.trusted) return ((M.storedCopyTrust = K), !0);
    return (EO(f, K.reason, Vl(K.reason)), !1);
  }
  let W = f.forceRemoteSettingsRefresh === !0 ? _O(f, void 0) : void 0;
  return (EO(f, "org_pin_unknown", W !== void 0 && (W.trusted || Vl(W.reason))), !1);
}
function _O(f, M, F) {
  try {
    return Fy({
      kind: "managed-settings",
      cachePath: NO(),
      body: gO(f),
      bodySha: US(gO(f)),
      live: F?.live,
      account: F ? F.account : Vn().storedAccountReader?.(),
      pinnedOrgs: M,
      nowMs: Date.now(),
      roots: Gy(),
    });
  } catch (W) {
    return (
      t(`Remote settings: the gate on a stored copy failed: ${C(W)}`, { level: "error" }),
      { trusted: !1, reason: "error" }
    );
  }
}
function EO(f, M, F) {
  let W = Vn();
  ((W.storedCopyTrust = { trusted: !1, reason: M }),
    (W.storedCopyRefusal = {
      atMs: Date.now(),
      reason: M,
      forcesRefresh: F && f.forceRemoteSettingsRefresh === !0,
    }),
    (W.refusedCopyHelperTier = Vl(M) ? vL(f) : null),
    W.seedConsentBaseline(f),
    t(`Remote settings: the stored copy is not trusted at rest (${M}); treating it as absent`));
}
function wp(f) {
  if (f === null) return null;
  let { apiKeyHelper: M, env: F } = f;
  return typeof M === "string" && M.trim() !== ""
    ? { apiKeyHelper: M, env: ge(e(F) ? F : {}, (W) => typeof W === "string") }
    : null;
}
function vL(f) {
  let [M] = xO(f);
  if (f === null || M === void 0) return wp(f);
  let [F, W] = M;
  return wp(YS(f, F) ? { ...f, ...W, env: { ...f.env, ...W.env } } : W);
}
var xL = 4096;
function ML() {
  let f = Lp();
  if (f !== void 0) return f.attestation;
  if (S()) return;
  try {
    return Xe(RL(), xL).trim() || void 0;
  } catch {
    return;
  }
}
function UL() {
  let f = Lp();
  if (f !== void 0) return f.content;
  if (S() && ti() === void 0) return null;
  return Xe(NO(), kO);
}
function Lp() {
  let f = Vn().backendView;
  if (!E() || f === void 0 || !f.ready || f.stoodDown || ti() !== void 0) return;
  if (!is(f.configHome)) {
    f.standDown("config home changed");
    return;
  }
  return f;
}
var p3 = z.state("remote-settings"),
  f3 = z.state(yO);
var HL = new Set(
  [
    ...Ga,
    ...bi,
    ..._c,
    "CLAUDE_CODE_DISABLE_REDIRECT_CHECK",
    "AWS_ENDPOINT_URL_STS",
    "AWS_ENDPOINT_URL",
    "AWS_ENDPOINT_URL_SSO",
    "AWS_ENDPOINT_URL_SSO_OIDC",
    "AWS_ENDPOINT_URL_BEDROCK",
    "AWS_ENDPOINT_URL_BEDROCK_RUNTIME",
    ...hc,
    ...ks,
    ...yc,
    "CLOUDSDK_CONFIG",
    "GOOGLE_EXTERNAL_ACCOUNT_ALLOW_EXECUTABLES",
    "GCLOUD_PROJECT",
    "CLAUDE_CODE_SKIP_GOOGLE_CREDENTIAL_CHECK",
    "CLAUDE_CODE_GOOGLE_CREDENTIAL_HOSTS",
    "CLAUDE_CODE_CUSTOM_OAUTH_URL",
    ...Ba,
    "CLAUDE_CODE_API_BASE_URL",
    "CLAUDE_CODE_OAUTH_REFRESH_TOKEN",
    "CLAUDE_CODE_OAUTH_SCOPES",
    "CLAUDE_CODE_OAUTH_CLIENT_ID",
    "CLAUDE_CODE_SESSION_ACCESS_TOKEN",
    "CLAUDE_SESSION_INGRESS_TOKEN_FILE",
    "CLAUDE_CODE_ENVIRONMENT_KIND",
    "CLAUDE_CODE_REMOTE_SESSION_ID",
    "ANTHROPIC_FEDERATION_RULE_ID",
    "ANTHROPIC_ORGANIZATION_ID",
    "ANTHROPIC_WORKSPACE_ID",
    "ANTHROPIC_SERVICE_ACCOUNT_ID",
    "ANTHROPIC_IDENTITY_TOKEN",
    "ANTHROPIC_IDENTITY_TOKEN_FILE",
    "ANTHROPIC_SCOPE",
    "ANTHROPIC_PROFILE",
    "ANTHROPIC_CONFIG_DIR",
    "CLAUDE_CODE_FEDERATION_CACHE_DIR",
    "HOME",
    "XDG_CONFIG_HOME",
    "APPDATA",
    "USERPROFILE",
    "HOMEDRIVE",
    "HOMEPATH",
    "PROGRAMDATA",
    "ALLUSERSPROFILE",
    "ANTHROPIC_CUSTOM_HEADERS",
    "CLAUDE_CODE_HOST_CREDS_FILE",
    "CLAUDE_CODE_PROVIDER_MANAGED_BY_HOST",
    "CLAUDE_CODE_HOST_AUTH_ENV_VAR",
    "CLAUDE_CONFIG_DIR",
    "CLAUDE_SECURESTORAGE_CONFIG_DIR",
    "CLAUDE_CODE_REMOTE_SETTINGS_PATH",
    "CLAUDE_CODE_MANAGED_SETTINGS_PATH",
    "CLAUDE_CODE_DISABLE_ADMIN_ENV_UNION",
    "CLAUDE_CODE_MOCK_REMOTE_SETTINGS",
    "USE_LOCAL_OAUTH",
    "USE_STAGING_OAUTH",
    "CLAUDE_LOCAL_OAUTH_API_BASE",
    "CLAUDE_LOCAL_OAUTH_APPS_BASE",
    "CLAUDE_LOCAL_OAUTH_CONSOLE_BASE",
    "CLAUDE_BRIDGE_BASE_URL",
    "CLAUDE_BRIDGE_OAUTH_TOKEN",
    "CLAUDE_BRIDGE_SESSION_INGRESS_URL",
    "CLAUDE_REMOTE_TOOLS_BRIDGE_URL",
    "LOCAL_BRIDGE",
    "CLAUDE_CODE_GB_BASE_URL",
  ].map((f) => f.toUpperCase()),
);
function FL(f) {
  if (!f || (!f.env && !("managedMcpServers" in f))) return f;
  let { managedMcpServers: M, ...F } = f;
  return f.env ? { ...F, env: Z(f.env, (W, K) => HL.has(K.toUpperCase())) } : F;
}
function LO() {
  let f = Zl();
  if (f === null || Dp() || vO(f) || MO(Vn(), f)) return !1;
  if (SO(f)) return !0;
  return xO(f).some(([, M]) => SO(M));
}
function vO(f) {
  return (
    oO() &&
    bn() === null &&
    [...Vs().chain, "default"].every((M) => (Tt(f, `policyHelpers.${M}`.split(".")) ?? null) === null)
  );
}
function xO(f) {
  let M = Ks(f);
  if (M.length === 0) return [];
  return [...Vs().chain, void 0].flatMap((F) => M.filter(([W]) => Wu(W) === F));
}
function SO(f) {
  let M = f.managedMcpServers;
  return e(M) && Object.keys(M).length > 0;
}
function MO(f, M) {
  return M === f.verifiedPayload || Boolean(ti());
}
function Zl() {
  let f = Vn();
  if (!ti() && f.eligible !== !0) return f.heldSoFar(null);
  if (f.sessionCache) {
    if (f.sessionCache !== f.seededUnjudged || !Xl()) return f.sessionCache;
    ((f.sessionCache = null), (f.seededUnjudged = null), _o());
  }
  let M = Lp() !== void 0,
    F = kL();
  if (F) {
    if ((f.seedFromDisk(F), (f.seededUnjudged = Xl() ? null : f.sessionCache), M))
      pe().invalidatePolicyLayer();
    else _o();
    return f.sessionCache;
  }
  return f.heldSoFar(null);
}
function UO(f) {
  let M = Vn().restrictionsFromWorker;
  if (M !== void 0 && !TL()) return M.restrictions;
  let F = Zl(),
    W = Vn(),
    K = MO(W, F) ? F : zL(W, F);
  if (K?.autoMode !== void 0 && Jr() && !(W.watchedAutoModeListsSwitch ?? sO())) {
    if (W.viewWithoutAutoMode?.raw !== K)
      W.viewWithoutAutoMode = { raw: K, view: ea(Zt(K, "autoMode")) };
    K = W.viewWithoutAutoMode.view;
  }
  if (K === null) return null;
  if (!Dp()) {
    if (vO(K)) {
      if (W.narrowedView?.raw !== K) W.narrowedView = { raw: K, view: rO(K) };
      return W.narrowedView.view;
    }
    return K;
  }
  if (W.projectedView?.raw !== K) W.projectedView = { raw: K, view: mO(K) };
  let V = W.projectedView.view;
  if (!f) return V;
  if (W.projectedParse?.raw !== K) {
    let Y = { ...V },
      q = f(K);
    Np(Y, mO(q) ?? {});
    for (let { alias: ee, canonical: ae } of Xo)
      if ((Tt(Y, [ae]) ?? null) !== null && (Tt(V, [ae]) ?? null) === null) delete Y[ee];
    if (S()) {
      for (let { path: ee, names: ae } of TO) {
        let ue = [V, Y].flatMap((me) => Tt(me, ee) ?? []);
        if (ue.length > 0)
          nn(
            Y,
            ee,
            Op(ue, (me) => Object(me)[ae]),
          );
      }
      if (K === W.verifiedPayload)
        Np(
          Y,
          Z(
            { ...pO(K, q ?? {}), pluginConfigs: cO(K, q ?? {}), permissions: uO(K, q ?? {}) },
            (ee) => ee === void 0,
          ),
        );
    }
    W.projectedParse = { raw: K, view: Y };
  }
  return W.projectedParse.view;
}
function Np(f, M) {
  for (let [F, W] of Object.entries(M)) {
    let K = f[F];
    if (K !== W && e(K) && e(W)) {
      let V = { ...K };
      (Np(V, W), (f[F] = V));
    } else f[F] = W;
  }
}
function zL(f, M) {
  if (M === null) return null;
  if (f.unverifiedView?.raw !== M) f.unverifiedView = { raw: M, view: FL(M) };
  return f.unverifiedView.view;
}
A();
O();
y();
Wt();
A();
y();
var BL = o(new Set(), (f) => f.clear());
function FO(f) {
  BL.add(f);
}
var HO = o(new Set(), (f) => f.clear());
function zO(f, M) {
  let F = M.filter((W) => !HO.has(`${f}:${W}`));
  for (let W of F) HO.add(`${f}:${W}`);
  return F;
}
var ql = o({ turnedOff: !1, namedHttpPort: !1, allowed: new Set(), allowRules: new Set() }, (f) => {
  ((f.turnedOff = !1), (f.namedHttpPort = !1), f.allowed.clear(), f.allowRules.clear());
});
function BO(f = [], M = [], F = {}) {
  ((ql.turnedOff ||= F.turnedOff === !0),
    (ql.namedHttpPort ||= F.namedHttpPort === !0),
    f.forEach((W) => ql.allowed.add(W)));
  for (let W of M) if (typeof W === "string") ql.allowRules.add(W);
}
h();
h();
tr();
i();
var jL = new Set(["EBUSY", "EMFILE", "ENFILE", "EAGAIN", "EINTR"]);
function jO(f) {
  if (f === void 0) return !1;
  return jL.has(f) || (f === "EPERM" && l() === "windows");
}
var GO = new WeakMap();
function ni(f) {
  let W = [];
  try {
    let M = GO.get(f);
    if (M === void 0) ((M = $O(f, 1, new Set())), GO.set(f, M));
    if (!M) return oe(f);
    const F = I(W, U`copyOfParsedSettings()`, 0);
    return vp(f);
  } catch (K) {
    var V = K,
      Y = 1;
  } finally {
    v(W, V, Y);
  }
}
function $O(f, M, F) {
  if (typeof f !== "object" || f === null) return typeof f !== "function" && typeof f !== "symbol";
  if (M > sr || F.has(f)) return !1;
  F.add(f);
  let W = Object.getPrototypeOf(f),
    K = Reflect.ownKeys(f);
  return (
    (Kt(f)
      ? W === Array.prototype && K.length === f.length + 1 && K[f.length] === "length"
      : (W === Object.prototype || W === null) && K.every((Y) => typeof Y === "string")) &&
    Object.values(f).every((Y) => $O(Y, M + 1, F))
  );
}
function vp(f) {
  if (Kt(f)) {
    let F = f.slice();
    for (let W = 0; W < F.length; W++) {
      let K = F[W];
      if (typeof K === "object" && K !== null) F[W] = vp(K);
    }
    return F;
  }
  let M = { ...f };
  for (let F of Object.keys(M)) {
    let W = M[F];
    if (typeof W === "object" && W !== null) M[F] = vp(W);
  }
  return M;
}
function WO(f) {
  let M = Hr(f.trim().toLowerCase());
  if (M === "") return { kind: "ignored" };
  if (ht(M)) return { kind: "family", family: M };
  let F = M.startsWith("claude-") ? M.slice(7) : "";
  if (ht(F)) return { kind: "family", family: F };
  if (Yn(M) || M === "default") return { kind: "ignored" };
  let W = ke(M) !== null || M.startsWith("claude-") ? M : `claude-${M}`,
    K = ke(W);
  return K !== null
    ? { kind: "model", id: K, latest: $L(W, K), spelling: W }
    : { kind: "literal", value: M };
}
function GL(f, M) {
  let F = f.toLowerCase(),
    W = F.lastIndexOf(M.base);
  return W === -1 ? "" : F.slice(W + M.base.length);
}
function $L(f, M) {
  return M.trailer === void 0 && GL(f, M).startsWith("-latest");
}
function WL(f, M) {
  for (let F of M) {
    if (ht(F)) continue;
    let W = F.indexOf(f);
    if (W === -1) continue;
    let K = W + f.length;
    if (K === F.length || F[K] === "-") return !0;
  }
  return !1;
}
function KL(f) {
  return f.charAt(0).toUpperCase() + f.slice(1);
}
function KO(f) {
  let M;
  for (let F of Uo) {
    let W = ke(F);
    if (W !== null && W.family === f && !W.legacyVersionFirst && (M === void 0 || Fo(W, M) > 0)) M = W;
  }
  return M?.base;
}
function VO(f, M) {
  let F = WO(f);
  switch (F.kind) {
    case "ignored": {
      if (f.trim() === "") return "An empty availableModels entry was ignored.";
      let W = KO("opus");
      return `"${te(f)}" in availableModels was ignored, because "availableModelsMatch" is "exact" and this name means a different model depending on the release and settings. List the model IDs you want to allow instead${W === void 0 ? "" : `, for example "${W}"`}.`;
    }
    case "family": {
      let W = M.filter((V) => WO(V).kind !== "ignored").map((V) => Hr(V.trim().toLowerCase()));
      if (ht(f.trim().toLowerCase()) && WL(F.family, W)) return;
      let K = KO(F.family);
      return `"${te(f)}" in availableModels allows every ${KL(F.family)} model, including future releases, even though "availableModelsMatch" is "exact". To allow only some versions, list their model IDs instead${K === void 0 ? "" : `, for example "${K}"`}.`;
    }
    case "model":
      return;
    case "literal":
      return VL(f, F.value);
  }
}
function VL(f, M) {
  let F = `"${te(f)}" in availableModels allows only a model named exactly "${te(M)}".`,
    W = M.replace(/(\d)\.(\d)/g, "$1-$2");
  if (W !== M) {
    let V = W.startsWith("claude-") ? W : `claude-${W}`;
    if (ke(V) !== null) return `${F} To allow a version, write it with a hyphen: "${te(V)}".`;
  }
  let K = new RegExp(`^(${tt.join("|")})\\s+(\\d+)(?:\\.(\\d+))?$`).exec(M);
  if (K) {
    let [, V, Y, q] = K;
    return `${F} To allow a version, write its model ID, for example "claude-${V}-${Y}${q !== void 0 ? `-${q}` : ""}".`;
  }
  return;
}
i();
import { createHash as YL } from "crypto";
import { homedir as JL } from "os";
import { basename as XL, dirname as aa, join as JO, resolve as Mp } from "path";
function xp(f) {
  let M = YL("sha256").update(Mp(f)).digest("hex");
  return JO(JL(), ".claude", "state", "settings-checkout", M);
}
function ZL(f) {
  try {
    let M = /^[1-9]\d{0,2}$/.exec(a().readFileSync(xp(f), { encoding: "utf8" }));
    return M && Mp(f, "../".repeat(Number(M[0])));
  } catch (M) {
    return _(M) ? null : void 0;
  }
}
function YO(f) {
  try {
    return (a().lstatSync(JO(f, ".git")), !0);
  } catch (M) {
    return _(M) ? !1 : void 0;
  }
}
function qL(f) {
  let M = new Map(),
    F;
  try {
    F = new Set(
      a()
        .readdirSync(aa(xp(f)))
        .map((Y) => Y.name),
    );
  } catch (Y) {
    return _(Y) ? M : void 0;
  }
  let W = (Y) => F.has(XL(xp(Y))),
    K = [f];
  for (let Y = f; aa(Y) !== Y; Y = aa(Y)) K.push(aa(Y));
  let V = new Set([f]);
  for (let Y of K.slice(0, K.findLastIndex(W) + 1)) {
    if (!V.has(Y)) continue;
    let q = W(Y) ? ZL(Y) : null;
    if (q === void 0) return;
    if (q !== null && YO(q) !== !1) (M.set(Y, q), V.add(q));
    if (!YO(Y)) V.add(aa(Y));
  }
  return M;
}
function Up(f) {
  return pe().localStoreProbes.rememberedCheckouts(Mp(f), qL);
}
function QL(f) {
  return f !== void 0 && (f.commit !== void 0 || f.pr !== void 0);
}
function XO(f, M) {
  let F = f?.commitTrailers;
  if (typeof F === "boolean") return F ? "explicit-enabled" : "disabled";
  if (f !== void 0 && QL(f)) return f.commit === "" ? "disabled" : "implicit-enabled";
  if (M !== void 0) return M ? "implicit-enabled" : "disabled";
  return;
}
var ZO = {
    allowManagedHooksOnly: {
      holds: ["hooks", "statusLine", "fileSuggestion", "subagentStatusLine"],
      setBy: "policy_slot",
    },
    allowManagedPermissionRulesOnly: {
      holds: ["permissions.allow", "permissions.ask", "permissions.deny"],
      setBy: "policy_slot",
    },
    allowManagedMcpServersOnly: { holds: ["allowedMcpServers"], setBy: "slot_or_administrator" },
    "sandbox.filesystem.allowManagedReadPathsOnly": {
      holds: ["sandbox.filesystem.allowRead", "sandbox.credentials.preset"],
      setBy: "any_admin_source",
      notice: { list: "sandbox.filesystem.allowRead", entries: "allowRead paths" },
    },
    "sandbox.network.allowManagedDomainsOnly": {
      holds: [
        "sandbox.network.allowedDomains",
        "sandbox.network.allow",
        "sandbox.network.allowLocalPorts",
        "sandbox.network.httpProxyPort",
        "sandbox.network.socksProxyPort",
      ],
      setBy: "any_admin_source",
      notice: {
        list: "sandbox.network.allowedDomains",
        entries: "allowed domains (and WebFetch domain rules)",
      },
    },
    "sandbox.allowManagedExcludedCommandsOnly": {
      holds: ["sandbox.excludedCommands"],
      setBy: "any_admin_source",
      notice: { list: "sandbox.excludedCommands", entries: "excluded commands" },
    },
  },
  Hp = vn(ZO).flatMap((f) => {
    let M = ZO[f];
    return M.notice === void 0 ? [] : [{ lock: f, ...M.notice }];
  });
function Fp(f, M) {
  let F = Tt(f, M.split("."));
  return Array.isArray(F) ? F : [];
}
function hr(f, M) {
  return M.some((F) => Tt(F, f.split(".")) === !0);
}
var ev = [
  "allowManagedMcpServersOnly",
  "allowedMcpServers",
  "deniedMcpServers",
  "disabledMcpjsonServers",
  "enabledMcpjsonServers",
  "enableAllProjectMcpServers",
  "disableClaudeAiConnectors",
  "managedMcpServers",
];
function Ql({ slot: f, adminTiers: M }) {
  return hr("allowManagedMcpServersOnly", [f, ...M]);
}
function zp({ slot: f, adminTiers: M }) {
  return f?.allowedMcpServers ?? M.find((F) => F.allowedMcpServers !== void 0)?.allowedMcpServers;
}
function qO(f, M) {
  return ev.filter((F) => f[F] !== void 0 && !tv(F, f, M));
}
function tv(f, M, F) {
  let W = F.slot ?? {};
  switch (f) {
    case "deniedMcpServers":
      return !0;
    case "allowManagedMcpServersOnly":
      return M.allowManagedMcpServersOnly === Ql(F);
    case "disableClaudeAiConnectors":
      return (
        M.disableClaudeAiConnectors ===
        (W.disableClaudeAiConnectors === !0 ||
          F.adminTiers.some((K) => K.disableClaudeAiConnectors === !0))
      );
    case "allowedMcpServers":
      return x(M.allowedMcpServers, Ql(F) ? zp(F) : W.allowedMcpServers);
    case "disabledMcpjsonServers":
      return (M.disabledMcpjsonServers ?? []).every((K) => W.disabledMcpjsonServers?.includes(K) === !0);
    case "enabledMcpjsonServers":
      return (M.enabledMcpjsonServers ?? []).every((K) => W.enabledMcpjsonServers?.includes(K) === !0);
    case "enableAllProjectMcpServers":
      return (M.enableAllProjectMcpServers ?? !1) === (W.enableAllProjectMcpServers ?? !1);
    case "managedMcpServers": {
      let K = W.managedMcpServers ?? {};
      return Object.entries(M.managedMcpServers ?? {}).every(
        ([V, Y]) => Object.hasOwn(K, V) && x(K[V], Y),
      );
    }
  }
}
y();
function ed(f) {
  return f.permissions?.disableBypassPermissionsMode === "disable";
}
function la(f) {
  return f.disableAutoMode === "disable" || f.permissions?.disableAutoMode === "disable";
}
function QO(f) {
  return (
    f.permissions?.defaultMode === void 0 && (f.defaultMode === "default" || f.defaultMode === "manual")
  );
}
var Bp = o({ isOn: !1 }, (f) => {
  f.isOn = !1;
});
var nv = {
  enabled: { from: "project", besideProjectFilter: "user", exceptWhen: !0 },
  failIfUnavailable: { from: "project" },
  autoAllowBashIfSandboxed: { from: "project", besideProjectFilter: "user" },
  allowUnsandboxedCommands: { from: "project", besideProjectFilter: "user", exceptWhen: !1 },
  excludedCommands: { from: "project", besideProjectFilter: "user" },
  ignoreViolations: { from: "project" },
  enableWeakerNestedSandbox: { from: "project" },
  enableWeakerNetworkIsolation: { from: "project" },
  "network.allowedDomains": { from: "project", besideProjectFilter: "user" },
  "network.allowUnixSockets": { from: "project", besideProjectFilter: "managed" },
  "network.allowAllUnixSockets": { from: "project", besideProjectFilter: "user" },
  "network.allowLocalBinding": { from: "project", besideProjectFilter: "user", exceptWhen: !1 },
  "network.allowMachLookup": { from: "project", besideProjectFilter: "managed" },
  "network.httpProxyPort": { from: "project" },
  "network.socksProxyPort": { from: "project" },
  "filesystem.allowRead": { from: "project", besideProjectFilter: "flag" },
  "filesystem.allowWrite": { from: "project", besideProjectFilter: "user" },
  "network.deniedDomains": { from: "project" },
  "network.ask": { from: "project" },
  "network.deny": { from: "project" },
  "filesystem.ask": { from: "project", besideProjectFilter: "flag" },
  "filesystem.deny": { from: "project", besideProjectFilter: "flag" },
  "filesystem.denyRead": { from: "project", besideProjectFilter: "flag" },
  "filesystem.denyWrite": { from: "project", besideProjectFilter: "flag" },
  "credentials.files": { from: "project" },
  "credentials.envVars": { from: "project" },
  limits: { from: "project" },
  "network.covers": { from: "project" },
  "network.allow": { from: "project", besideProjectFilter: "user" },
  "network.trustGitOverSsh": { from: "project" },
  "network.tlsTerminate": { from: "project" },
  "network.allowLocalPorts": { from: "project", besideProjectFilter: "user" },
  allowNestedUserNamespaces: { from: "project" },
  "network.strictAllowlist": { from: "user" },
  "filesystem.disabled": { from: "user" },
  "credentials.preset": { from: "user", projectMaySet: "standard", besideProjectFilter: "user" },
  "credentials.allowPlaintextInject": { from: "user" },
  "credentials.awsPairs": { from: "user" },
  "credentials.sigv4": { from: "user" },
  allowNewRepositories: { from: "user" },
  allowAppleEvents: { from: "user" },
  ripgrep: { from: "user" },
  windows: { from: "user" },
  "network.allowManagedDomainsOnly": { from: "managed" },
  "filesystem.allowManagedReadPathsOnly": { from: "managed" },
  allowManagedExcludedCommandsOnly: { from: "managed" },
  enabledPlatforms: { from: "managed" },
  bwrapPath: { from: "managed" },
  socatPath: { from: "managed" },
};
var ov = ["network", "filesystem", "credentials"],
  oi = { project: 0, user: 1, flag: 2, managed: 3 },
  rv = {
    projectSettings: oi.project,
    localSettings: oi.project,
    userSettings: oi.user,
    flagSettings: oi.flag,
    policySettings: oi.managed,
  };
function sv(f) {
  let M = nv;
  return Object.hasOwn(M, f) ? M[f] : void 0;
}
function eR(f, M, F) {
  let W = sv(M);
  return W === void 0 || rv[f] >= oi[W.from] || (W.projectMaySet !== void 0 && F === W.projectMaySet);
}
function td(f, M) {
  let F = ge(M, (W, K) => eR(f, K, W));
  for (let W of ov) {
    let K = F[W];
    if (e(K)) {
      let V = ge(K, (Y, q) => eR(f, `${W}.${q}`, Y));
      Object.assign(F, { [W]: Object.keys(V).length > 0 ? V : void 0 });
    }
  }
  return Object.values(F).some((W) => W !== void 0) ? F : void 0;
}
var nR = r(() => ({
    $schema: { from: "project", merge: "strongest" },
    sshConfigs: { from: "project", merge: "join" },
    autoCompactRaisedForLoad: { from: "project", merge: "strongest" },
    managedMcpServers: { from: "managed", refusedAtParse: "anyone_else" },
    isolation: { from: "managed", refusedAtParse: "anyone_else" },
    attributionProjectPolicy: { from: "managed", refusedAtParse: "anyone_else" },
    lockedEffortLevel: { from: "managed", refusedAtParse: "anyone_else" },
    deniedModels: { from: "managed", refusedAtParse: "files" },
    availableModelsMatch: { from: "managed", refusedAtParse: "files" },
    desktopMcpServersListScope: { from: "managed" },
    policyHelper: { from: "managed" },
    policyHelpers: { from: "managed" },
    wslInheritsWindowsSettings: { from: "managed" },
    modelPricing: { from: "managed" },
    modelCatalogUrl: { from: "managed" },
    modelCatalogPublicKey: { from: "managed" },
    disableReplyCheck: { from: "managed" },
    disableWindowsBashCommandSplit: { from: "managed" },
    allowManagedHooksOnly: { from: "managed" },
    allowManagedPermissionRulesOnly: { from: "managed" },
    allowManagedMcpServersOnly: { from: "managed" },
    disableLocalMcpServers: { from: "managed" },
    allowAllClaudeAiMcps: { from: "managed" },
    allowClaudeInChromeWithManagedMcp: { from: "managed" },
    strictPluginOnlyCustomization: { from: "managed" },
    strictKnownMarketplaces: { from: "managed" },
    allowedMarketplaces: { from: "managed" },
    blockedMarketplaces: { from: "managed" },
    disableCommandPluginSources: { from: "managed" },
    disableSideloadFlags: { from: "managed" },
    pluginSuggestionMarketplaces: { from: "managed" },
    pluginRedirects: { from: "managed" },
    gatewayInternalNetworks: { from: "managed" },
    inferenceIdpOidc: { from: "managed" },
    parentSettingsBehavior: { from: "managed" },
    managedSourcesBehavior: { from: "managed" },
    allowNestedModelAccessUnderForceLogin: { from: "managed" },
    allowedProviders: { from: "managed" },
    forceRemoteSettingsRefresh: { from: "managed" },
    requiredMinimumVersion: { from: "managed" },
    requiredMaximumVersion: { from: "managed" },
    downloadsMirrorUrl: { from: "managed" },
    channelsEnabled: { from: "managed" },
    allowedChannelPlugins: { from: "managed" },
    claudeMd: { from: "managed" },
    pluginTrustMessage: { from: "managed" },
    ...{},
    ...{},
    ...!1,
    ...{},
    additionalDirectoryConfigRoots: { from: "flag", merge: "by_key" },
    precomputeArmTokens: { from: "flag", merge: "strongest" },
    fiveHourStopPercent: { from: "flag", merge: "strongest" },
    autoCompactOfferAnswer: { from: "flag", merge: "by_key" },
    ...{},
    customHeadersHelper: { from: "user", merge: "strongest" },
    processWrapper: { from: "user", merge: "strongest" },
    desktopSessionCleanupPeriodDays: { from: "user", merge: "strongest" },
    modelPicker: { from: "user", merge: "whole", managedStandsAlone: !0 },
    footerLinksRegexes: { from: "user", merge: "join" },
    sshHostCommands: { from: "user", merge: "join" },
    prependPlugins: { from: "user", merge: "join" },
    appendPlugins: { from: "user", merge: "join" },
    forceLoginGatewayUrl: { from: "user", merge: "strongest" },
    feedbackDrafts: { from: "user", merge: "strongest" },
    keepAwakeWhileWorking: { from: "user", merge: "strongest" },
    spellcheck: { from: "user", merge: "whole" },
    askUserQuestionTimeout: { from: "user", merge: "strongest" },
    dialogExpiry: { from: "user", merge: "strongest" },
    modelProposedGoals: { from: "user", merge: "strongest" },
    pluginConfigs: { from: "user", merge: "by_key" },
    remoteTools: { from: "user", merge: "by_key" },
    vimInsertModeRemaps: { from: "user", merge: "whole" },
    autoContinueAtUsageLimit: { from: "user", merge: "strongest" },
    remoteMessageReceipts: { from: "user", merge: "strongest" },
    ...!1,
    ...{},
    syncClaudeAiSkills: { from: "local", merge: "strictest" },
    syncClaudeAiPlugins: { from: "local", merge: "strictest" },
    skipDangerousModePermissionPrompt: { from: "local", merge: "strongest" },
    skipWorkflowUsageWarning: { from: "local", merge: "strongest" },
    disableClaudeAiConnectors: { from: "project", merge: "strictest" },
    disableRemoteControl: { from: "project", merge: "strictest" },
    disableArtifact: { from: "project", merge: "strictest" },
    enableArtifact: { from: "project", merge: "strictest" },
    maxEffortLevel: { from: "project", merge: "strictest" },
    isolatePeerMachines: { from: "project", merge: "strictest" },
    ...!1,
    bashEditDiffEnabled: { from: "project", merge: "strongest" },
    remoteControlAtStartup: { from: "project", merge: "strongest" },
    remoteControl: { from: "project", merge: "by_key" },
    crossSessionInbound: { from: "project", merge: "strongest" },
    ...{},
    apiKeyHelper: { from: "project", merge: "strongest" },
    proxyAuthHelper: { from: "project", merge: "strongest" },
    awsCredentialExport: { from: "project", merge: "strongest" },
    awsAuthRefresh: { from: "project", merge: "strongest" },
    gcpAuthRefresh: { from: "project", merge: "strongest" },
    fileSuggestion: { from: "project", merge: "by_key" },
    respectGitignore: { from: "project", merge: "strongest" },
    breakReminder: { from: "project", merge: "whole" },
    quietHours: { from: "project", merge: "whole" },
    cleanupPeriodDays: { from: "project", merge: "strongest" },
    skillListingMaxDescChars: { from: "project", merge: "strongest" },
    skillListingBudgetFraction: { from: "project", merge: "strongest" },
    env: { from: "project", merge: "by_key" },
    attribution: { from: "project", merge: "by_key" },
    attributionProject: { from: "project", merge: "strongest" },
    includeCoAuthoredBy: { from: "project", merge: "strongest" },
    includeGitInstructions: { from: "project", merge: "strongest" },
    permissions: { from: "project", merge: "by_key" },
    model: { from: "project", merge: "strongest" },
    fallbackModel: { from: "project", merge: "whole" },
    availableModels: { from: "project", merge: "join", managedStandsAlone: !0 },
    enforceAvailableModels: { from: "project", merge: "strongest", managedStandsAlone: !0 },
    modelOverrides: { from: "project", merge: "by_key" },
    enableAllProjectMcpServers: { from: "project", merge: "strongest" },
    enabledMcpjsonServers: { from: "project", merge: "join" },
    disabledMcpjsonServers: { from: "project", merge: "join" },
    skillOverrides: { from: "project", merge: "by_key" },
    disableBundledSkills: { from: "project", merge: "strongest" },
    allowedMcpServers: { from: "project", merge: "join" },
    deniedMcpServers: { from: "project", merge: "join" },
    hooks: { from: "project", merge: "by_key" },
    worktree: { from: "project", merge: "by_key" },
    disableAllHooks: { from: "project", merge: "strongest", projectOnlyTightens: !0 },
    disableAgentView: { from: "project", merge: "strongest" },
    disableWorkflows: { from: "project", merge: "strongest" },
    enableWorkflows: { from: "project", merge: "strongest" },
    workflowSizeGuideline: { from: "project", merge: "strongest" },
    workflowKeywordTriggerEnabled: { from: "project", merge: "strongest" },
    disableSkillShellExecution: { from: "project", merge: "strongest", projectOnlyTightens: !0 },
    defaultShell: { from: "project", merge: "strongest" },
    bashOutputMaxChars: { from: "project", merge: "strongest" },
    taskOutputMaxChars: { from: "project", merge: "strongest" },
    respondToBashCommands: { from: "project", merge: "strongest" },
    allowedHttpHookUrls: { from: "project", merge: "join" },
    httpHookAllowedEnvVars: { from: "project", merge: "join" },
    statusLine: { from: "project", merge: "by_key" },
    prUrlTemplate: { from: "project", merge: "strongest" },
    subagentStatusLine: { from: "project", merge: "by_key" },
    enabledPlugins: { from: "project", merge: "by_key" },
    extraKnownMarketplaces: { from: "project", merge: "by_entry" },
    additionalMarketplaces: { from: "project", merge: "by_entry" },
    forceLoginMethod: { from: "project", merge: "strongest" },
    forceLoginOrgUUID: { from: "project", merge: "join" },
    otelHeadersHelper: { from: "project", merge: "strongest" },
    outputStyle: { from: "project", merge: "strongest" },
    viewMode: { from: "project", merge: "strongest" },
    language: { from: "project", merge: "strongest" },
    skipWebFetchPreflight: { from: "project", merge: "strongest", projectOnlyTightens: !0 },
    sandbox: { from: "project", merge: "by_key" },
    feedbackSurveyRate: { from: "project", merge: "strongest" },
    spinnerTipsEnabled: { from: "project", merge: "strongest" },
    clawdFileProgressEnabled: { from: "project", merge: "strongest" },
    spinnerVerbs: { from: "project", merge: "by_key" },
    spinnerTipsOverride: { from: "project", merge: "by_key" },
    syntaxHighlightingDisabled: { from: "project", merge: "strongest" },
    maxProseWidth: { from: "project", merge: "strongest" },
    sessionTitleUpdatesEnabled: { from: "project", merge: "strongest" },
    terminalTitleFromRename: { from: "project", merge: "strongest" },
    promptCacheTtl: { from: "project", merge: "strongest" },
    subagentPromptCacheTtl: { from: "project", merge: "strongest" },
    alwaysThinkingEnabled: { from: "project", merge: "strongest" },
    effortLevel: { from: "project", merge: "strongest" },
    modelSettings: { from: "project", merge: "by_key" },
    ultracode: { from: "project", merge: "strongest" },
    autoCompactWindow: { from: "project", merge: "strongest" },
    advisorModel: { from: "project", merge: "strongest" },
    fastMode: { from: "project", merge: "strongest" },
    fastModePerSessionOptIn: { from: "project", merge: "strongest" },
    promptSuggestionEnabled: { from: "project", merge: "strongest" },
    emojiCompletionEnabled: { from: "project", merge: "strongest" },
    awaySummaryEnabled: { from: "project", merge: "strongest" },
    responseComparisonEnabled: { from: "project", merge: "strongest" },
    showClearContextOnPlanAccept: { from: "project", merge: "strongest" },
    agent: { from: "project", merge: "strongest" },
    companyAnnouncements: { from: "project", merge: "join" },
    remote: { from: "project", merge: "by_key" },
    autoUpdatesChannel: { from: "project", merge: "strongest" },
    minimumVersion: { from: "project", merge: "strongest" },
    plansDirectory: { from: "project", merge: "strongest" },
    tui: { from: "project", merge: "strongest" },
    voice: { from: "project", merge: "by_key" },
    prefersReducedMotion: { from: "project", merge: "strongest" },
    timeFormat: { from: "project", merge: "strongest" },
    timeZone: { from: "project", merge: "strongest" },
    doneMeansMerged: { from: "project", merge: "strongest" },
    totalTokensReminder: { from: "project", merge: "strongest" },
    totalTokensReminderBudget: { from: "project", merge: "strongest" },
    totalTokensReminderAfterUserTurn: { from: "project", merge: "strongest" },
    autoMemoryDirectory: { from: "project", merge: "strongest" },
    autoMemoryEnabled: { from: "project", merge: "strongest" },
    autoDreamEnabled: { from: "project", merge: "strongest" },
    showThinkingSummaries: { from: "project", merge: "strongest" },
    disableAutoMode: { from: "project", merge: "strongest" },
    claudeMdExcludes: { from: "project", merge: "join" },
    theme: { from: "project", merge: "strongest" },
    editorMode: { from: "project", merge: "strongest" },
    keybindingFlavor: { from: "project", merge: "strongest" },
    verbose: { from: "project", merge: "strongest" },
    preferredNotifChannel: { from: "project", merge: "strongest" },
    autoCompactEnabled: { from: "project", merge: "strongest" },
    precomputeCompactionEnabled: { from: "project", merge: "strongest" },
    idleCompaction: { from: "project", merge: "strongest" },
    switchModelsOnFlag: { from: "project", merge: "strongest" },
    autoScrollEnabled: { from: "project", merge: "strongest" },
    wheelScrollAccelerationEnabled: { from: "project", merge: "strongest" },
    fileCheckpointingEnabled: { from: "project", merge: "strongest" },
    showTurnDuration: { from: "project", merge: "strongest" },
    showMessageTimestamps: { from: "project", merge: "strongest" },
    terminalProgressBarEnabled: { from: "project", merge: "strongest" },
    todoFeatureEnabled: { from: "project", merge: "strongest" },
    teammateMode: { from: "project", merge: "strongest" },
    daemonColdStart: { from: "project", merge: "strongest" },
    autoUploadSessions: { from: "project", merge: "strongest", projectOnlyTightens: !0 },
    inputNeededNotifEnabled: { from: "project", merge: "strongest" },
    agentPushNotifEnabled: { from: "project", merge: "strongest" },
    ...!1,
    ...{
      autoMode: { from: "user", merge: "by_key" },
      skipAutoPermissionPrompt: { from: "user", merge: "strongest" },
      useAutoModeDuringPlan: { from: "local", merge: "strictest" },
      disableDeepLinkRegistration: { from: "project", merge: "strongest" },
      voiceEnabled: { from: "project", merge: "strongest" },
      defaultView: { from: "project", merge: "strongest" },
      ...{},
    },
  })),
  iv = {
    project: ["userSettings", "projectSettings", "localSettings", "flagSettings", "policySettings"],
    local: ["userSettings", "localSettings", "flagSettings", "policySettings"],
    user: ["userSettings", "flagSettings", "policySettings"],
    flag: ["flagSettings"],
    managed: ["policySettings"],
  };
function Qr(f) {
  let M = nR();
  return Object.hasOwn(M, f) ? M[f] : void 0;
}
function jp(f, M) {
  let F = Qr(M);
  return F === void 0 || iv[F.from].includes(f);
}
function nd(f, M, F, W) {
  let K = Qr(f);
  if (K === void 0 || K.from === "managed") return !1;
  return (
    (K.merge === "strictest" || (K.projectOnlyTightens === !0 && F === "projectSettings")) &&
    tR(f, M) > tR(f, W)
  );
}
function oR(f, M) {
  let F = null;
  for (let { source: W, settings: K } of M)
    if (
      K?.[f] !== void 0 &&
      jp(W, f) &&
      (f !== "sandbox" || K.sandbox === void 0 || td(W, K.sandbox) !== void 0) &&
      !(F !== null && nd(f, F.settings, W, K))
    )
      F = { source: W, settings: K };
  return F?.source ?? null;
}
function tR(f, M) {
  let F = Mn().find(({ path: Y }) => Y.length === 1 && Y[0] === f);
  if (F === void 0) return 0;
  let W = so(F.restrictive),
    K = vo(F, M),
    V = W.findIndex((Y) => Y === K);
  return V === -1 ? 0 : W.length - V;
}
function rR() {
  return sR((f) => f.from === "managed" && f.refusedAtParse !== void 0);
}
function od() {
  return sR((f) => f.from === "managed" && f.refusedAtParse === "anyone_else");
}
function sR(f) {
  return vn(nR()).filter((M) => {
    let F = Qr(M);
    return F !== void 0 && f(F);
  });
}
function iR(f, M) {
  if (M === null) return f;
  let F = [...M.values];
  return {
    settings: Nn(
      Zt(
        f.settings,
        F.filter(([, W]) => W === void 0).map(([W]) => W),
      ),
      oe(Object.fromEntries(F.filter(([, W]) => W !== void 0))),
      (W, K) => K,
    ),
    errors: [...f.errors, ...M.errors],
  };
}
var Gp = [
    ["permissions", "additionalDirectories"],
    ["permissions", "blockReadsExemptPaths"],
    ["autoMode", "allow"],
    ["autoMode", "environment"],
    ["enabledMcpjsonServers"],
    ["extraKnownMarketplaces"],
    ["sandbox", "excludedCommands"],
    ["sandbox", "ignoreViolations"],
    ["sandbox", "filesystem", "allowRead"],
    ["sandbox", "filesystem", "allowWrite"],
    ["sandbox", "network", "allowedDomains"],
    ["sandbox", "network", "allowLocalPorts"],
    ["sandbox", "network", "allow"],
    ["sandbox", "network", "allowMachLookup"],
    ["sandbox", "network", "allowUnixSockets"],
    ["sandbox", "network", "httpProxyPort"],
    ["sandbox", "network", "socksProxyPort"],
    ["sandbox", "network", "trustGitOverSsh"],
  ],
  av = [
    ["allow", !0],
    ["deny", !1],
    ["ask", !1],
  ];
function aR(f) {
  let M = oe(f);
  for (let W of Gp) nn(M, W, void 0);
  for (let W of Mn()) {
    let K = vo(W, M);
    if (
      W.path[0] !== "disableAllHooks" &&
      Tt(M, W.path) !== void 0 &&
      !so(W.restrictive).some((V) => V === K)
    )
      nn(M, W.path, void 0);
  }
  for (let [W, K] of av) {
    let V = ["permissions", W],
      Y = Tt(M, V);
    if (Array.isArray(Y)) {
      let q = Y.filter((ee) => Eo.test(String(ee)) === K);
      nn(M, V, q.length > 0 ? q : void 0);
    }
  }
  for (let W of cr) {
    let K = ["autoMode", W],
      V = Tt(M, K);
    if (Array.isArray(V) && !V.includes(Mo)) nn(M, K, [Mo, ...V]);
  }
  let F = Tt(M, ["enabledPlugins"]);
  if (e(F)) {
    let W = Object.entries(F).filter(([, K]) => K !== !0);
    nn(M, ["enabledPlugins"], W.length > 0 ? Object.fromEntries(W) : void 0);
  }
  return M;
}
y();
y();
var m6 = o({ isOpen: !1, found: [] }, (f) => {
  ((f.isOpen = !1), (f.found = []));
});
var lv = o(new Map(), (f) => f.clear()),
  dv = o(new Map(), (f) => f.clear()),
  cv = o({ isOpen: !1 }, (f) => {
    ((f.isOpen = !1), (f.putBack = void 0));
  });
function uv(f) {
  return process.env[f];
}
function pv(f) {
  return bt(() => uv(f));
}
function fv(f) {
  return pv(f.name) === f.theirs;
}
function lR() {
  return [...dv.values()];
}
var gv = "CLAUDE_CODE_PROJECT_STEERS_GIT";
function dR(f) {
  return mv()
    .filter((M) => f?.(M.name, M.theirs) !== !0)
    .map((M) => M.name)
    .filter((M) => M !== gv);
}
function mv() {
  let f = [...lv.values()];
  return cv.isOpen ? f : f.filter(fv);
}
tr();
function cR() {
  return [...lR().map(({ name: f }) => f), ...dR()].some((f) => Ga.includes(f.toUpperCase()));
}
y();
var uR = o({ value: !1 }, (f) => {
  f.value = !1;
});
N();
var _v = "bot_protected_tengu_cheerful_journal";
function pR(f, M) {
  let F = oe(f);
  for (let K of [
    ["autoMemoryDirectory"],
    ["permissions", "additionalDirectories"],
    ["sandbox", "filesystem", "allowRead"],
    ["sandbox", "filesystem", "allowWrite"],
  ])
    nn(F, K, void 0);
  if (F.permissions?.allow !== void 0)
    F.permissions.allow = F.permissions.allow.filter((K) => {
      let V = Si(K);
      return V.kind !== "call" || Ei(V.toolName) !== "Edit" || Eo.test(K);
    });
  if (x(F, f)) return f;
  return (uR.value ||
    (M()?.some(
      (K) =>
        K.permissions?.blockReadsOutsideWorkingDirectories === !0 ||
        K.permissions?.blockWritesOutsideWorkingDirectories === !0,
    ) ??
      !0)) &&
    (w(_v, !0) || cR())
    ? F
    : f;
}
N();
var Ev = "bot_protected_tengu_foamy_pebble";
function fR() {
  return w(Ev, !0);
}
y();
var gR = o({ isOn: !0, settled: !0 }, (f) => {
  ((f.isOn = !0), (f.settled = !0));
});
A();
var Sv = new Set(["github", "git", "url", "npm", "settings"]),
  mR = (f) => [...(f?.prependPlugins ?? []), ...(f?.appendPlugins ?? [])],
  _R = (f) => Object.entries(f?.enabledPlugins ?? {}).flatMap(([M, F]) => (F === !0 ? [M] : [])),
  hv = (f) => [...mR(f), ..._R(f)],
  ER = (f, M) => f.some((F) => jn(F) === jn(M));
function yv(f, M) {
  let { marketplace: F } = xi(M);
  if (F === void 0) return;
  let W = f?.extraKnownMarketplaces ?? {},
    K = Object.keys(W).find((Y) => jn(Y) === jn(F)),
    V = K === void 0 ? void 0 : W[K]?.source;
  return V !== void 0 && Sv.has(V.source) ? V : void 0;
}
function Ov(f, M) {
  return ER(_R(f), M) ? yv(f, M) : void 0;
}
function $p(f, M) {
  return ER(mR(f), M) || Ov(f, M) !== void 0;
}
function SR(f, M, F) {
  let W = M.flatMap((Y) => Object.entries(Y.extraKnownMarketplaces ?? {})),
    K = M.flatMap(hv),
    V;
  return Object.entries(f.extraKnownMarketplaces ?? {}).flatMap(([Y, q]) => {
    let ee = jn(Y),
      ae = W.find(([me]) => jn(me) === ee)?.[1].source;
    if (ae === void 0 || Rp(ae, q.source)) return [];
    let ue = c(
      K.filter((me) => {
        let { marketplace: _e = "" } = xi(me);
        return jn(_e) === ee && (!$p(f, me) || (V ??= F()));
      }),
    );
    return ue.length === 0 ? [] : [{ name: Y, pluginIds: ue, source: ae, movedTo: q.source }];
  });
}
h();
i();
O();
O();
O();
import { isAbsolute as Rv } from "path";
import * as rd from "zod/v4";
var J6 = r(() =>
  rd.object({
    target: rd
      .string()
      .min(1)
      .max(4096)
      .refine((f) => Rv(f), { message: "must be an absolute path" })
      .refine((f) => !En(f) && !le(f), { message: "must be a local path" })
      .refine((f) => !$r(f), { message: "must be canonical" }),
  }),
);
h();
h();
yt();
var Sq = new d(() => ({
  savedDataKeys: new Map(),
  pluginCopies: new Map(),
  approvals: new Set(),
  loneKeys: new Set(),
  settingsFiles: new Map(),
  asked: new Map(),
}));
function fa(f) {
  let M = new Set(f.allowedSources);
  return (M.add("flagSettings"), M.add("policySettings"), Ps.filter((F) => M.has(F)));
}
function Pv() {
  return Un(Co(), "managed-settings.json");
}
function hR(f) {
  return f.path === "" && (mh(f) || f.userWritable === !0);
}
function Wp(f) {
  return f.map((M) => {
    let { invalidValue: F } = M,
      W = F !== void 0 && F !== null,
      K = W ? mr(F) : void 0,
      V = K === void 0 ? void 0 : G(K);
    return {
      ...M,
      path: G(M.path),
      message: G(M.message),
      ...(M.expected !== void 0 && { expected: G(M.expected) }),
      ...(M.suggestion !== void 0 && { suggestion: G(M.suggestion) }),
      ...(W && (K === void 0 || typeof F === "string" || V !== K) && { invalidValue: V }),
    };
  });
}
function yR(f, M, F) {
  return f.map((W) =>
    (W.severity !== "warning" || W.startupFatal === !0) &&
    W.file !== void 0 &&
    M.has(W.file) &&
    Zp(F, ai(W.file)) === "yes" &&
    Zp(F, W.file) !== "no"
      ? { ...kl(W), message: `${W.message} (Not fatal. This account can change ${G(W.file)}.)` }
      : W,
  );
}
function nf(f, M, F) {
  let W = a(),
    K = F === "drop-ins",
    V = { why: wv({ settings: {}, errors: [] }), path: M },
    Y = { why: Iv, path: M },
    q;
  try {
    q = W.lstatSync(M);
  } catch (ae) {
    if (!_(ae)) return V;
    return K ? void 0 : nf(f, ai(M));
  }
  if (q.isSymbolicLink()) {
    try {
      q = W.statSync(M);
    } catch {
      return K ? Y : V;
    }
    if (K && !q.isDirectory()) return Y;
  }
  if (K && !q.isDirectory()) return;
  let ee = { uid: q.uid, gid: q.gid, mode: q.mode };
  return md(f, M, ee, ee) ? V : void 0;
}
var Iv =
  "managed-settings.d is a link that leads to no folder that can be looked at, so who could fill it cannot be told. Point it at a folder that is closed to this account (0755), or remove the link";
function wv(f) {
  if (ko(f) === "loaded")
    return l() === "macos"
      ? "this account could change one of them, or a folder above it (root always can; an unanswered check, or a file or folder off the startup disk, counts as can). Give them to another account, closed to this one (0644, folders 0755)"
      : "this account could change one of them, or a folder on the way to it from / (root always can, and a check that gets no answer counts as can). Give them to another account, closed to this one (0644, folders 0755)";
  return ko(f) === "absent" || f.errors.some((M) => M.errorClass === "unreadable")
    ? "this account could not read one of them, so who could change it cannot be told. Make it readable to this account"
    : "one of them does not load, and this account could change it (a check that gets no answer counts as can). Mend that file, and close it to this account";
}
function gd(f, M = (F) => F) {
  if (f.diskless || f.ignoresManagedFolder?.() === !0)
    return { settings: null, errors: [], documentHasPolicyContent: !1, loadState: "absent" };
  let F = ip(f);
  if (F !== void 0) return M(ii(F, "Claude Desktop's managed settings for this session"));
  let W,
    K = new Set(),
    V = ($t, jt) => {
      if ($t === of) return !0;
      if (((W ??= f.asksOrganization?.() === !0), !W || !$t())) return !1;
      if (ad() && !jR(jt)) K.add(jt);
      return !0;
    },
    Y = !1,
    q = new Map(),
    ee = new Set(),
    ae = RR(f, ($t, jt, De) => {
      let be = M($t);
      if (be.settings === null) {
        if ((q.delete(jt), !V(De, jt))) return be;
        return (ir.forEach((Qe) => ee.add(Qe)), { ...be, errors: Wp(be.errors) });
      }
      if (!V(De, jt)) return (q.set(jt, Pn(be.settings, xo)), be);
      return ((Y = !0), { ...be, settings: {}, errors: Wp(be.errors), ignoredValues: void 0 });
    });
  if (!Y)
    return ee.size === 0 ? ae : { ...ae, errors: yR(ae.errors, K, f.store), lostSignInPins: [...ee] };
  let ue = new Map(),
    me = new Map(),
    _e = RR(f, ($t, jt, De) => {
      let be = M($t);
      if (!V(De, jt) || be.settings === null)
        return (ue.delete(jt), me.delete(jt), { ...be, settings: be.settings && {}, errors: [] });
      let Qe = Nv(be, be.settings, jt);
      for (let gt of ir) if (be.settings[gt] !== void 0 && Qe.settings?.[gt] === void 0) ee.add(gt);
      if (HR(be.settings) !== void 0 && HR(Qe.settings) === void 0) ee.add("forceLoginOrgUUID");
      return (
        ue.set(jt, Object.keys(Qe.settings ?? {})),
        me.set(jt, Qe.errors.slice(be.errors.length)),
        { ...Qe, ignoredValues: void 0 }
      );
    }),
    Ce = new Set([...me.values()].flat()),
    We = _e.errors.filter(
      ($t) => hR($t) && !Ce.has($t) && !ae.errors.some((jt) => hR(jt) && jt.file === $t.file),
    );
  if (We.length > 0) ir.forEach(($t) => ee.add($t));
  let rt = yR([...ae.errors, ...Wp(We), ...Ce], K, f.store),
    Ge = Io(ko(ae), ko(_e)),
    ye = ae.settings ?? {},
    Re = _e.settings ?? {},
    Ye = !Ea({ ...ae, settings: ye }) && { heldOnly: !0 };
  if (Object.keys(Re).length === 0)
    return { ...ae, errors: rt, loadState: Ge, ...Ye, lostSignInPins: [...ee] };
  let et = Object.keys(ye).length === 0,
    Ht = Object.assign({}, ...q.values()),
    _t = {
      ...(et ? Re : Zt(pa([ye, Re], "merge", !1, 0).admin, "parentSettingsBehavior")),
      ...Pn(ye, "parentSettingsBehavior"),
      ...Ht,
    },
    Lt = _t,
    Gt = ye;
  for (let [$t, jt] of ue)
    for (let De of jt)
      if (De in Gt && x(Lt[De], Gt[De]))
        rt.push({
          file: $t,
          path: G(De),
          message: `In a cloud session that takes its managed settings from your organization, a managed settings file may only restrict: "${G(De)}" was ignored in ${G($t)}, since another managed settings document sets it and this one adds nothing to it.`,
          severity: "warning",
          statusOnly: !0,
          userWritable: !0,
        });
  return {
    ...(et ? _e : ae),
    settings: _t,
    errors: rt,
    loadState: Ge,
    ...Ye,
    lostSignInPins: [...ee],
    ...(!ds(ye) && { onlyHeldContent: !0 }),
    settingsNotHeld: ye,
    heldOffPlugins: Object.keys(Re.enabledPlugins ?? {}).filter(
      ($t) => ye.enabledPlugins?.[$t] === void 0,
    ),
    heldAllowLists: _f.filter(($t) => Re[$t] !== void 0 && ye[$t] === void 0),
  };
}
function Nv(f, M, F) {
  let W = wO(M),
    K = kv(M, W).map((V) => ({ ...V, key: G(V.key) }));
  if (K.length === 0) return f;
  if (!OR.has(F))
    (OR.add(F),
      t(
        `${G(F)}: not taken as written: ${K.map(({ key: V }) => V).join(", ")}: this session takes its managed settings from its organization, and a managed settings file may only restrict there`,
        { level: "warn" },
      ));
  return {
    ...f,
    settings: W,
    errors: [
      ...f.errors,
      ...K.filter(({ key: V }) => !Or(V)).map(({ key: V, became: Y }) => ({
        file: F,
        path: V,
        message: `In a cloud session that takes its managed settings from your organization, a managed settings file may only restrict: "${V}" ${Y} in ${G(F)}.`,
        severity: "warning",
        statusOnly: !0,
        userWritable: !0,
      })),
    ],
  };
}
function kv(f, M) {
  let F = (W, K) =>
    K === "disableAllHooks" && f.disableAllHooks === !0 && M.allowManagedHooksOnly === !0
      ? 'was taken as "allowManagedHooksOnly"'
      : K === "allowManagedHooksOnly" && W === !0
        ? 'was set by "disableAllHooks"'
        : W === void 0
          ? "was ignored"
          : "was kept in part";
  return Object.keys(f).flatMap((W) => {
    let K = f[W],
      V = M[W];
    if (x(K, V)) return [];
    if (!e(K) || !e(V)) return [{ key: W, became: F(V, W) }];
    return Object.keys(K)
      .filter((Y) => !x(K[Y], V[Y]))
      .map((Y) => ({ key: `${W}.${Y}`, became: F(V[Y], W) }));
  });
}
function BR(f) {
  return l() === "wsl" && (!f || Yu());
}
var OR = o(new Set(), (f) => f.clear()),
  Kp = o(new Set(), (f) => f.clear());
function RR(f, M) {
  let F = f.mdm?.()?.heldDocuments ?? [];
  if (BR(f.asksOrganization?.() === !0)) {
    let W = No(_d({ ...f, file: () => ({ settings: null, errors: [] }) }));
    if (f.wslInherits?.()) {
      let K = F.length === 0 ? void 0 : W || No(da(Qn, f.store)),
        V = da(Qn, f.store, M, K ? F : []);
      if (K ?? (No(V) || W)) return V;
      let Y = da(Co(), f.store, M, F);
      return { ...Y, errors: [...V.errors, ...Y.errors], loadState: Io(V.loadState, Y.loadState) };
    }
    if (W) return da(null, f.store, M, F);
  }
  return da(Co(), f.store, M, F);
}
var of = () => !0;
function Dv(f, M, F) {
  (F.push(...M.errors), (f.ignoredValues = [...f.ignoredValues, ...(M.ignoredValues ?? [])]));
  let { settings: W } = M;
  if (!W || Object.keys(W).length === 0) return;
  for (let [K, V] of Il) {
    let Y = K.split(".");
    if (Tt(W, Y) === void 0) continue;
    let q = M.errors.find((ue) => ue.substituted && ue.path === K),
      ee = q !== void 0,
      ae = Tt(f.merged, Y);
    if (ee && ae !== void 0 && !f.floors.has(K)) {
      let ue = Y.at(-1);
      if (V.inert.has(V.read(ae))) {
        (Fd(W, Y),
          F.push({
            file: q.file,
            path: K,
            message: `That substitute is not applied: "${ue}" keeps the value an earlier managed-settings document of this folder wrote.`,
            severity: "warning",
            statusOnly: !0,
          }));
        continue;
      }
      F.push({
        file: q.file,
        path: K,
        message: `That substitute also displaces the wider "${ue}" an earlier managed-settings document of this folder wrote, until this document is fixed.`,
        severity: "warning",
        statusOnly: !0,
      });
    }
    if (ee) f.floors.add(K);
    else f.floors.delete(K);
  }
  if (
    ((f.merged = Nn(f.merged, W, po)), (f.found = !0), ds(W) && !M.errors.some((K) => K.onlySubstitutes))
  )
    f.authored = !0;
}
function rf(f) {
  return f.endsWith(".json") && !f.startsWith(".");
}
function Lv(f) {
  return (f.isFile() || f.isSymbolicLink()) && rf(f.name);
}
function AR(f, M, F, W) {
  let K = f.managedFileProtections,
    V = {
      file: W,
      folder: f.managedDocumentLinks.folderIsLink.get(M) === !1 ? K.folderOwners.get(M) : void 0,
      posix: l() !== "windows" && !F.startsWith(Qn),
    };
  return (
    K.note(F, as({ ...V, linked: f.managedDocumentLinks.isLinked(F) })),
    () => md(f, F, V.file, V.folder)
  );
}
function md(f, M, F, W) {
  let K = process.geteuid?.(),
    V = process.getuid?.();
  if (jR(M)) return CR;
  if (ad()) return !0;
  if (l() === "windows" || K === void 0) return CR;
  let Y = f.managedDocumentLinks.linkOf(M),
    q = dy(K, V);
  if (_p(q, F, Y === null ? W : F) !== !1 || Y?.kind === "unverified") return !0;
  if (Zp(f, M) !== "no") return !0;
  let ue = (f.policy.walkedDocuments ??= new Map()),
    me = ue.get(M) ?? cy(M, q, (f.policy.certainDirectories ??= new Map()));
  return (ue.set(M, me), me);
}
function jR(f) {
  return BR(!0) && (f === ur || f.startsWith(`${Qn}${Tv}`));
}
function ad() {
  return process.geteuid?.() === 0 || process.getuid?.() === 0;
}
function Zp(f, M) {
  let F = (f.policy.writableNow ??= new Map()),
    W = F.get(M) ?? mp(M);
  return (F.set(M, W), W);
}
var CR = !1;
function bR(f, M, F, W, K) {
  let V = f.managedDocumentLinks;
  V.noteWalked(Un(M, ...F), !W.errors.some((Y) => Y.errorClass === "unreadable"), () =>
    oy(M, F, K, V.folderIsLink, f.managedFileProtections.folderOwners),
  );
}
function da(f, M, F = (K) => K, W = []) {
  let K = [],
    V = { merged: {}, found: !1, authored: !1, floors: new Set(), ignoredValues: [] },
    Y = !1,
    q = "absent";
  for (let { path: ye, parsed: Re, userWritable: Ye } of W) {
    let et = Vp(V, K, F, () => ({ parsed: Re, isHeld: of }), ye, Ye);
    ((q = Io(q, et.loadState)), (Y ||= si(et.parsed)));
  }
  if (f === null) return TR(V, K, Y, q, M);
  let ee = Un(f, "managed-settings.json"),
    ae = Vp(
      V,
      K,
      F,
      () => {
        let ye = rs(ee, M, void 0, !0);
        if (ko(ye) === "absent") return { parsed: ye, isHeld: () => !1 };
        return (
          bR(M, f, ["managed-settings.json"], ye),
          { parsed: ye, isHeld: AR(M, mn(f), ee, ye.fileOwner) }
        );
      },
      ee,
    );
  ((q = Io(q, ae.loadState)), (Y ||= si(ae.parsed)));
  let ue = Un(f, "managed-settings.d"),
    me = [],
    _e,
    Ce = M.frozenFolderMembership(ue),
    We = void 0,
    rt,
    Ge = (ye) => {
      af(ye);
      let Re = n(ye),
        Ye = Re === "ENOENT" || Re === "ENOTDIR";
      if (
        (M.noteFolderListed(ue, Ye ? [] : "failed"),
        M.noteRawFolderListing(ue, Ye ? "absent" : "failed"),
        !Ye)
      )
        (t(`managed-settings.d read failed: ${ye}`, { level: "error" }),
          K.push(ha(ue, ye, "directory")),
          (q = "didNotLoad"),
          F({ settings: null, errors: [] }, ue, () => !0));
    };
  try {
    let ye = M.folderListingForPolicyWalk(ue);
    if (ye !== void 0) me = ye;
    else {
      let Re;
      try {
        Re = a().readdirSync(ue).filter(Lv);
      } catch (et) {
        if (Ce === void 0) throw et;
        ((We = et), (Re = []));
      }
      let Ye = Re.map((et) => et.name).sort();
      if (
        ((rt = new Set(Ye)),
        (_e = new Set(Re.filter((et) => !et.isFile()).map((et) => et.name))),
        We === void 0)
      )
        (M.noteRawFolderListing(ue, Ye), M.noteWalkListing(ue, Ye));
      me = Ye;
    }
    if (Ce !== void 0) me = c([...me, ...Ce]).sort();
    M.noteFolderListed(ue, me);
  } catch (ye) {
    Ge(ye);
  }
  for (let ye of me) {
    let Re = Un(ue, ye),
      Ye = Vp(
        V,
        K,
        F,
        () => {
          let et = rs(Re, M, void 0, !0);
          if (ko(et) === "absent") return { parsed: et, isHeld: () => !1 };
          return (
            bR(M, f, ["managed-settings.d", ye], et, rt?.has(ye) === !0 ? _e?.has(ye) : void 0),
            { parsed: et, isHeld: AR(M, ue, Re, et.fileOwner) }
          );
        },
        Re,
      );
    ((q = Io(q, Ye.loadState)), (Y ||= si(Ye.parsed)));
  }
  if (We !== void 0) Ge(We);
  return TR(V, K, Y, q, M);
}
function Vp(f, M, F, W, K, V) {
  let Y = M.length,
    q = { settings: null, errors: [], loadState: "didNotLoad" },
    ee = q,
    ae = () => !0,
    ue;
  try {
    let me = W();
    ((ee = me.parsed), (ae = me.isHeld));
    let _e = F(ee, K, ae);
    if (_e.settings && Object.keys(_e.settings).length > 0)
      ue = { ...f, merged: oe(f.merged), floors: new Set(f.floors) };
    if ((Dv(f, _e, M), ue !== void 0)) Kp.delete(K);
    return { parsed: ee, loadState: ko(ee) };
  } catch (me) {
    if (Xr(me)) throw me;
    if ((af(me), !Kp.has(K))) (Kp.add(K), nt(me));
    if (ue !== void 0) Object.assign(f, ue);
    return (
      (M.length = Y),
      M.push(Bv(K, me, { userWritable: V })),
      F(
        q,
        K,
        ae === of
          ? ae
          : () => {
              try {
                return ae();
              } catch {
                return !0;
              }
            },
      ),
      { parsed: ee, loadState: "didNotLoad" }
    );
  }
}
function TR(f, M, F, W, K) {
  let V = f.found && li(f.merged) ? f.merged : null;
  if (V?.forceLoginOrgUUID !== void 0) K.managedFileProtections.setsOrgPin = !0;
  return {
    settings: V,
    errors: M,
    documentHasPolicyContent: F,
    loadState: W,
    ...(V !== null && !f.authored && ds(V) && { onlySubstitutes: !0 }),
    ...(f.ignoredValues.length > 0 && { ignoredValues: f.ignoredValues }),
  };
}
function vv(f, M) {
  if (_(f)) $v(M);
  else t(G(`settings file read failed at ${M}: ${f}`), { level: "error" });
}
function rs(f, M, F, W) {
  let K = F !== void 0 ? `${f}\x00pinned` : f,
    V = M.parsedFiles.get(K);
  if (V) {
    if (V.settings !== null && !M.walkRead(K) && Object.keys(V.settings).length > 0)
      M.noteReadFromDisk(f, !0);
    return { ...V, settings: V.settings ? ni(V.settings) : null };
  }
  ul();
  let Y,
    q = zv(
      f,
      F,
      W,
      ({ ino: ee, size: ae, mtimeMs: ue, ctimeMs: me }) => {
        Y = { ino: ee, size: ae, mtimeMs: ue, ctimeMs: me };
      },
      M.lastParses,
    );
  if (F === void 0 && q.loadState === "absent") Y ??= null;
  if (Y !== void 0) M.noteFirstRead(f, Y);
  if (F === void 0)
    (M.noteReadFromDisk(f, q.settings !== null && !!Y?.size), M.noteRead(f, q, W === !0));
  return (M.parsedFiles.set(K, q), { ...q, settings: q.settings ? ni(q.settings) : null });
}
function ld(f, M, F) {
  let W = rs(f, M, F),
    K =
      W.settings === null && W.errors.some((q) => q.errorClass === "unreadable")
        ? M.settingsAtLastRead(f)
        : void 0,
    V = W;
  if (K !== void 0 && fR()) (M.noteKeptCopyServed(f), (V = { ...W, settings: aR(K) }));
  let Y = M.pinnedSandboxes.get(f);
  return Y === void 0 ? V : { ...V, settings: yp(V.settings, Y) };
}
function _d(f) {
  let M = f.mdm?.();
  if (!M) return { settings: null, errors: [], documentHasPolicyContent: !1, loadState: "absent" };
  return {
    settings: M.settings && Object.keys(M.settings).length > 0 ? M.settings : null,
    errors: Vv(
      M,
      () => Rr(f),
      () => f.file?.() ?? gd(f),
    ),
    documentHasPolicyContent: si(M),
    loadState: ko(M),
    ...(M.onlySubstitutes && { onlySubstitutes: M.onlySubstitutes }),
  };
}
function ii(f, M) {
  return xv(GR(f, M));
}
function GR(f, M) {
  let F = PR.get(f),
    W = F?.get(M);
  if (W) return W;
  let K = Mv(f, M);
  if (F) F.set(M, K);
  else PR.set(f, new Map([[M, K]]));
  return K;
}
function xv(f) {
  return {
    settings: f.settings && ni(f.settings),
    errors: f.errors.map((M) => ({ ...M })),
    documentHasPolicyContent: f.documentHasPolicyContent,
    loadState: f.loadState,
    removed: f.removed,
    ...(f.onlySubstitutes && { onlySubstitutes: f.onlySubstitutes }),
    ...(f.ignoredValues && { ignoredValues: f.ignoredValues }),
  };
}
var PR = new WeakMap();
function Mv(f, M) {
  let F = Ur(f),
    W = F.copy,
    K = [...Js(F, M), ...Xs(W, M, { skipMcpServerEntryFilter: !0, policySource: !0 })],
    V = [],
    Y = zu(VR(M, V), M, W).safeParse(W);
  if (!Y.success)
    return {
      settings: null,
      errors: [...K, ...Qi(Y.error, M)],
      documentHasPolicyContent: !1,
      loadState: "didNotLoad",
      removed: [],
    };
  let q = [...tA(K, Y.data, V), ...V],
    ee = f,
    ae = Object.keys(Y.data).length > 0 ? Y.data : null;
  return {
    settings: ae,
    errors: q,
    documentHasPolicyContent: oA(f, Y.data),
    loadState: "loaded",
    removed: Object.keys(ee).filter(
      (ue) =>
        $R(ue, ee[ue]) &&
        Y.data[ue] === void 0 &&
        q.every((me) => me.statusOnly || (me.path !== ue && !me.path.startsWith(`${ue}.`))),
    ),
    ...(ae !== null && V.some((ue) => ue.onlySubstitutes) && { onlySubstitutes: !0 }),
    ...Ll(ee, Y.data, M),
  };
}
function $R(f, M) {
  let F = Pl();
  return F.includes(f) || Xo.some(({ alias: W, canonical: K }) => W === f && F.includes(K))
    ? Fu(f, M)
    : wl(f) && WR(f, M);
}
function WR(f, M) {
  return (
    M === null ||
    (e(M) &&
      Object.keys(M).length > 0 &&
      Object.entries(M).every(([F, W]) => {
        let K = `${f}.${F}`;
        return Fu(K, W) || (wl(K) && WR(K, W));
      }))
  );
}
function Or(f) {
  return Fa() && (f === "managedMcpServers" || f.startsWith("managedMcpServers."));
}
function KR(f, M) {
  if (!e(f)) return [];
  let F = [];
  for (let W of rR()) {
    if (!(W in f)) continue;
    if ((delete f[W], !Or(W)))
      F.push({
        file: M,
        path: W,
        message: `"${W}" is only honored from managed settings and was ignored here.`,
        severity: "warning",
        preserveOnWrite: !0,
      });
  }
  return F;
}
function VR(f, M) {
  return (F) => {
    if (Or(F.path)) return;
    if (
      (M.push({
        file: f,
        path: F.path,
        message: F.message,
        severity: "warning",
        ...(F.statusOnly && { statusOnly: F.statusOnly }),
        ...(F.startupFatal && { startupFatal: F.startupFatal }),
        ...(F.substituted && { substituted: F.substituted }),
        ...(F.onlySubstitutes && { onlySubstitutes: F.onlySubstitutes }),
        ...(F.removal && { removal: F.removal }),
        ...(F.accepted && { accepted: F.accepted }),
      }),
      F.statusOnly || F.startupFatal)
    )
      t(G(`${f}: ${F.path}: ${F.message}`), { level: F.startupFatal ? "error" : "warn" });
  };
}
function Rr(f) {
  let M = f?.remote ? f.remote() : UO((Ge) => ii(Ge, "remote managed settings").settings),
    F =
      !f?.remote && !Or("managedMcpServers") && LO()
        ? [
            {
              file: "remote managed settings",
              path: "managedMcpServers",
              message:
                "The organization's MCP servers in the cached remote settings are withheld until the server confirms them this session; they connect as soon as it does.",
              severity: "warning",
              statusOnly: !0,
            },
          ]
        : [],
    W = f?.remote ? void 0 : AO(),
    K =
      (W?.state === "stale_cache" || W?.state === "failed") && W.failure.errorKind === "ruled_empty"
        ? W.failure
        : void 0,
    V = qi(K?.rulings ?? []),
    Y = K?.ignoredValues ?? [];
  if (!M || Object.keys(M).length === 0)
    return {
      settings: null,
      errors: [...F, ...V],
      servedSnapshot: !1,
      documentHasPolicyContent: !1,
      ignoredValues: Y,
    };
  let {
      settings: q,
      errors: ee,
      documentHasPolicyContent: ae,
      onlySubstitutes: ue,
      ignoredValues: me,
    } = ii(M, "remote managed settings"),
    _e = bO(M),
    Ce = _e && GR(_e, "remote managed settings"),
    We = (Ce?.errors ?? []).filter(
      ({ path: Ge, substituted: ye }) =>
        ye === !0 && e(Tt(Ce?.settings, Ge.split("."))) && !ct(Tt(_e, Ge.split("."))),
    ),
    rt = [...CA, "deniedMcpServers", "skillOverrides"].flatMap((Ge) => {
      let ye = Ge.split("."),
        [Re, Ye] = ye,
        et = (_t) => {
          let Lt = Tt(_t, ye);
          return Re === "autoMode" && Ye !== void 0 && Array.isArray(Lt)
            ? Vr(Tt(_t, [Re])).lists[Ye] === void 0
            : ct(Lt);
        },
        Ht = Tt(_e, ye);
      return !ct(Ht) && !(Ge === "skillOverrides" && e(Ht)) && et(Ce?.settings) && et(M)
        ? (Ce?.errors.find(({ path: _t }) => _t === Ge || _t.startsWith(`${Ge}[`)) ??
            (Re === "autoMode" && Ye !== void 0 && Vr(Tt(Ce?.settings, [Re])).listsThatLostARule.has(Ye)
              ? {
                  file: "remote managed settings",
                  path: Ge,
                  message: `None of these rules is in effect: the autoMode block lists may hold ${Xu} characters together, hard_deny first, and none of these fits`,
                  suggestion: "Shorten the autoMode block lists",
                  severity: "warning",
                }
              : []))
        : [];
    });
  return {
    settings: q,
    errors: [...F, ...V, ...qi([...We, ...rt, ...ee])],
    servedSnapshot: CO(M),
    documentHasPolicyContent: ae,
    ...(ue && { onlySubstitutes: ue }),
    ignoredValues: [...(me ?? []), ...Y],
  };
}
var IR = "parent managed settings",
  Sa = ["cleanupPeriodDays", "desktopSessionCleanupPeriodDays"];
function Uv(f) {
  let M = f.parentManaged;
  if (!M || Object.keys(M).length === 0) return { settings: null, errors: [] };
  let F = ii(M, IR);
  if (ux(f)) {
    for (let W of F.errors)
      if (W.path === "disableAllHooks")
        W.message =
          "Not a Boolean, but it can still turn off hooks and block command-sourced plugins. Ask the developer of the app that started Claude Code to send true or false, without quotes.";
  }
  for (let W of od())
    if (F.settings?.[W] !== void 0 && !Or(W))
      F.errors.push({
        file: IR,
        path: W,
        message: `"${W}" is only honored from the organization's managed settings sources (server-managed, MDM, managed-settings.json), not from settings a host passes in, and was ignored here.`,
        severity: "warning",
        statusOnly: !0,
      });
  return F;
}
function Hv(f) {
  return null;
}
function sf(f) {
  let M = f.flagInline;
  if (!M) return { settings: null, errors: [] };
  let F = Fa(),
    W = f.store.inlineFlagParse;
  if (W?.inline !== M || W.desktopSupplied !== F)
    ((W = { inline: M, desktopSupplied: F, parsed: Fv(M) }), (f.store.inlineFlagParse = W));
  let { settings: K, errors: V } = W.parsed;
  return { settings: K && ni(K), errors: V.map((Y) => ({ ...Y })) };
}
function Fv(f) {
  let M = Ur(f),
    F = M.copy,
    W = [
      ...KR(F, "SDK inline settings"),
      ...Js(Dl(F, M), "SDK inline settings"),
      ...Xs(F, "SDK inline settings"),
    ],
    K = Xi(F).safeParse(F);
  if (!K.success) return { settings: null, errors: [...W, ...Qi(K.error, "SDK inline settings")] };
  if (W.some((V) => V.severity === "fatal")) return { settings: null, errors: W };
  return { settings: K.data, errors: W };
}
var ga = 2097152;
function zv(f, M, F, W, K) {
  try {
    let V;
    if (M !== void 0) V = M;
    else {
      let ae = F || jv(f) ? se(a(), f) : Yt(a(), f);
      if (F) {
        let ue = {};
        V = Xe(ae.resolvedPath, ga, (_e) => {
          ((ue.owner = { uid: _e.uid, gid: _e.gid, mode: _e.mode }), W?.(_e));
        });
        let me = ua(V, f, F);
        return ue.owner ? { ...me, fileOwner: ue.owner } : me;
      }
      V = Xe(ae.resolvedPath, ga, W);
    }
    if (K === void 0 || F) return ua(V, f, F);
    let Y = Fa(),
      q = K.get(f);
    if (q?.content !== V || q.desktopSupplied !== Y) {
      let ae = ua(V, f);
      ((q = { content: V, desktopSupplied: Y, parsed: ae }), K.set(f, q));
    }
    let ee = [];
    for (let ae of q.parsed.errors) ee.push({ ...ae });
    return { ...q.parsed, errors: ee };
  } catch (V) {
    return (K?.delete(f), Kv(V, f));
  }
}
function ua(f, M, F) {
  if (f.trim() === "") return { settings: {}, errors: [], loadState: "loaded" };
  let W = $o(f, !1);
  if (F) {
    if (!e(W)) return { settings: null, errors: [Ed(M)], loadState: "didNotLoad" };
    let ee = Ur(W),
      ae = ee.copy,
      ue = [...Js(ee, M), ...Xs(ae, M, { skipMcpServerEntryFilter: !0, policySource: !0 })],
      me = [],
      _e = zu(VR(M, me), M, ae).safeParse(ae);
    if (!_e.success)
      return {
        settings: null,
        errors: [...ue, ...Qi(_e.error, M)],
        documentHasPolicyContent: !1,
        loadState: "didNotLoad",
      };
    return {
      settings: _e.data,
      errors: [...tA(ue, _e.data, me), ...me],
      documentHasPolicyContent: oA(W, _e.data),
      loadState: "loaded",
      ...Ll(W, _e.data, M),
    };
  }
  let K = Ur(W),
    V = K.copy,
    Y = [...KR(V, M), ...Js(Dl(V, K), M, !0), ...Xs(V, M)],
    q = Xi(V).safeParse(V);
  if (!q.success) {
    let ee = W === null ? UE(f) : void 0,
      ae = Qi(q.error, M).map((ue) => ({ ...ue, ...ee }));
    return { settings: null, errors: [...Y, ...ae], ...qp(V) };
  }
  if (Y.some((ee) => ee.severity === "fatal")) return { settings: null, errors: Y, ...qp(V) };
  return {
    settings: q.data,
    errors: Y,
    ...(e(W) && e(W.sandbox) && !x(W.sandbox, q.data.sandbox) && { writtenSandbox: W.sandbox }),
  };
}
function qp(f) {
  let M = e(f) && e(f.env) ? f.env : {},
    F = [...jo, "DISABLE_ERROR_REPORTING"].flatMap((W) => {
      let V = bu().safeParse(Pn(M, W)).data?.[W] ?? "";
      return (W === "DISABLE_ERROR_REPORTING" ? V !== "" : Go({ [W]: V }))
        ? [[W, u(V) ? V.trim().toLowerCase() : "1"]]
        : [];
    });
  return F.length === 0 ? {} : { privacyOptOuts: Object.fromEntries(F) };
}
function Ed(f, { userWritable: M = !1 } = {}) {
  return YR(
    f,
    "could not be parsed as a JSON object; none of its settings are in effect. Fix or remove it.",
    M,
  );
}
function Bv(f, M, { userWritable: F = !1 } = {}) {
  return YR(
    f,
    `could not be applied because of a bug in Claude Code, so none of its settings are in effect. Report this to Anthropic support. Error: ${M instanceof Error ? M.message : String(M)}`,
    F,
  );
}
function YR(f, M, F) {
  return F
    ? {
        file: f,
        path: "",
        message: `Managed settings document (${f}) ${M}`,
        severity: "warning",
        statusOnly: !0,
        userWritable: !0,
      }
    : { file: f, path: "", message: `Managed settings document ${M}`, startupFatal: !0 };
}
function jv(f) {
  let M = de();
  if (M === null) return !1;
  let F = k(ai(mn(f))),
    W = mn(M);
  return F === k(W) || F === Gv(W);
}
var Yp;
function Gv(f) {
  if (Yp?.lexical !== f) {
    let M = ai(f);
    Yp = { lexical: f, physical: k(Un(Ct(M) ?? M, bv(f))) };
  }
  return Yp.physical;
}
function $v(f) {
  t(G(`Broken symlink or missing file encountered for settings.json at path: ${f}`));
}
function Wv() {
  return { settings: null, errors: [], loadState: "absent" };
}
function af(f) {
  if (n(f) === void 0) Fi();
}
function Kv(f, M) {
  if (Xr(f)) throw f;
  if ((af(f), vv(f, M), _(f))) return Wv();
  return { settings: null, errors: [ha(M, f)], loadState: "didNotLoad" };
}
function ha(f, M, F = "file") {
  return {
    file: f,
    path: "",
    message: `${F === "directory" ? "Managed settings drop-in directory" : "Settings file"} could not be read: ${M instanceof Error ? M.message : String(M)}`,
    severity: "fatal",
    errorClass: "unreadable",
    ...(n(M) !== void 0 && { errno: n(M) }),
  };
}
function JR(f) {
  return {
    file: f,
    path: "wslInheritsWindowsSettings",
    message: `"wslInheritsWindowsSettings" in ${f} holds a value that cannot be read (it takes true or false) and no Windows administrator policy is deployed beside it (HKLM or ${Qn}), so whether WSL inherits Windows policy is unknown: no Windows or managed-file policy is in effect (/etc/claude-code is not read beneath it), and unless server-managed settings supply the policy — they apply regardless — sign-in and policy enforcement fail closed until the flag is fixed.`,
    severity: "fatal",
    statusOnly: !0,
  };
}
function wR(f) {
  return f.path === "wslInheritsWindowsSettings" && f.severity === "fatal";
}
function Vv(f, M, F) {
  let W = f.withheldFlagRecord && F().heldOnly === !0 ? [...f.errors, f.withheldFlagRecord] : f.errors;
  if (!W.some(wR)) return W;
  if (!cd(M())) return W;
  return W.map((K) => (wR(K) ? { ...K, severity: "warning" } : K));
}
function lf(f) {
  return;
}
function os(f, M) {
  let F = lf(f);
  if (F !== void 0) return F;
  switch (f) {
    case "userSettings":
      return mn(T());
    case "policySettings":
      return mn(sd(M));
    case "projectSettings":
      return mn(M.projectConfigDir ?? sd(M));
    case "localSettings": {
      if (M.launchsLocalSettingsStoreRoot !== void 0) return M.launchsLocalSettingsStoreRoot;
      if (M.projectConfigDir !== void 0) return mn(M.projectConfigDir);
      return df(sd(M), M.canonicalGitRoot);
    }
    case "flagSettings":
      return M.flagPath ? ai(mn(M.flagPath)) : mn(sd(M));
  }
}
function XR(f) {
  if (f.launchsLocalSettingsStoreRoot !== void 0) {
    let M = f.projectConfigDir ?? f.cwd;
    return M !== null && f.launchsLocalSettingsStoreRoot !== mn(M) ? mn(M) : null;
  }
  if (f.projectConfigDir !== void 0 || f.cwd === null) return null;
  return df(f.cwd, f.canonicalGitRoot) !== mn(f.cwd) ? mn(f.cwd) : null;
}
function sd(f) {
  if (f.cwd === null) throw new Cn();
  return f.cwd;
}
function df(f, M) {
  let F = Yv(f, M);
  if (F.decided !== void 0) return F.decided;
  if (!qv(F.root)) return F.cwdResolved;
  return F.root;
}
function Yv(f, M) {
  let F = M?.(f);
  if (!F) return { decided: mn(f) };
  let W = mn(F),
    K = mn(f);
  if (W === K) return { decided: W };
  let V;
  try {
    V = Qv();
  } catch {
    return { decided: K };
  }
  if (W === V) return { decided: K };
  return { decided: void 0, root: W, cwdResolved: K };
}
function Jv(f) {
  return pe().localStoreProbes.canonicalRootOwnerUids(f, Xv);
}
function Xv(f) {
  let M = a(),
    F = null;
  try {
    F = M.lstatSync(Un(f, ".claude")).uid;
  } catch (W) {
    if (!_(W)) throw W;
  }
  return { rootUid: M.statSync(f).uid, gitEntryUid: Zv(f), claudeEntryUid: F };
}
function Zv(f) {
  let M = a();
  try {
    return M.lstatSync(Un(f, ".git")).uid;
  } catch (F) {
    throw F;
  }
}
function qv(f) {
  if (typeof process.getuid !== "function" && typeof process.geteuid !== "function")
    return (
      t(
        `localSettings: not canonicalizing the consent store to ${f} — this platform has no uid semantics to verify directory ownership with, so the store stays at the session cwd (canonicalization is POSIX-only)`,
        { level: "warn" },
      ),
      !1
    );
  let M = typeof process.geteuid === "function" ? process.geteuid() : process.getuid?.();
  try {
    let { rootUid: F, gitEntryUid: W, claudeEntryUid: K } = Jv(f);
    if (F === M && W === M && (K === null || K === M)) return !0;
    return (
      t(
        `localSettings: not canonicalizing the consent store to ${f} — it (uid ${F}), its .git entry (uid ${W}), or its .claude entry (uid ${K ?? "absent"}) is not owned by the current user (uid ${M}); the store stays at the session cwd (the pre-canonicalization behavior). If you own this repo, chown it (including .git and .claude) or run from a directory you own.`,
        { level: "warn" },
      ),
      !1
    );
  } catch (F) {
    return (
      t(
        `localSettings: not canonicalizing the consent store to ${f} — its ownership could not be verified (${F instanceof Error ? F.message : String(F)}); the store stays at the session cwd`,
        { level: "warn" },
      ),
      !1
    );
  }
}
function Qv() {
  return pe().localStoreProbes.normalizedRealHomeDir(ex);
}
function ex() {
  let f = Ct(Cv());
  if (f === null) throw Error("home directory realpath unavailable");
  return k(f);
}
var NR = { default: "settings.json", cowork: "cowork_settings.json" };
function tx(f) {
  if (f.coworkPlugins || m.CLAUDE_CODE_USE_COWORK_PLUGINS) return NR.cowork;
  return NR.default;
}
function fo(f, M) {
  switch (f) {
    case "userSettings":
      return Un(os(f, M), tx(M));
    case "projectSettings":
    case "localSettings": {
      if (M.diskless || (M.cwd === null && M.projectConfigDir === void 0)) return;
      let F = os(f, M),
        W = Un(F, ma(f));
      if (cf(M) && Mc(F, os("projectSettings", M))) return;
      return W;
    }
    case "policySettings":
      return Pv();
    case "flagSettings":
      return M.flagPath;
  }
}
function ma(f) {
  switch (f) {
    case "projectSettings":
      return Un(".claude", "settings.json");
    case "localSettings":
      return Un(".claude", "settings.local.json");
  }
}
function Sd(f) {
  if (f.diskless || lf("localSettings") !== void 0) return;
  let M = XR(f);
  if (M === null || cf(f)) return;
  return Un(M, ma("localSettings"));
}
function hd(f, M) {
  return f === "projectSettings" && M.folderSettingsOf !== void 0 && fo(f, M) !== void 0
    ? M.folderSettingsOf(os(f, M))
    : [];
}
function ZR(f, M, F) {
  let W = hd(f, F);
  if (!W.some((q) => q.settings !== null)) return M;
  let K = kR([
      ...W.filter((q) => !q.isSubfolder && !q.isOpenedFolder),
      { settings: M },
      ...W.filter((q) => q.isOpenedFolder),
    ]),
    V = F.store.pinnedSandboxes.get(fo(f, F) ?? ""),
    Y = kR([{ settings: V ? yp(K, V) : K }, ...W.filter((q) => q.isSubfolder)]);
  return ((Y.enabledPlugins &&= { ...Y.enabledPlugins, ...Z(M?.enabledPlugins, (q) => q !== !1) }), Y);
}
function kR(f) {
  let M = {};
  for (let { settings: F } of f) {
    let W = ni(F ?? {});
    for (let K of Object.keys(W)) if (Object.hasOwn(M, K) && nd(K, M, "localSettings", W)) delete W[K];
    Nn(M, W, po);
  }
  return M;
}
function nx(f) {
  if (f.diskless || f.cwd === null || f.projectConfigDir !== void 0 || lf("localSettings") !== void 0)
    return [];
  let M = os("localSettings", f);
  return [...new Map([...Up(f.cwd), ...Up(M)])]
    .map(([F, W]) => ({ folder: F, root: df(W, f.canonicalGitRoot) }))
    .filter(({ root: F }) => F !== M)
    .map(({ folder: F, root: W }) => ({ folder: F, path: Un(W, ma("localSettings")) }));
}
function ox(f) {
  let M = dd(
    Zt(
      Pn(f ?? {}, ["permissions", "sandbox"]),
      f?.sandbox?.filesystem?.allowRead?.length
        ? ["sandbox.filesystem.deny", "sandbox.filesystem.denyRead"]
        : [],
    ),
    {
      allowManagedPermissionRulesOnly: !0,
      sandbox: {
        network: { allowManagedDomainsOnly: !0 },
        filesystem: { allowManagedReadPathsOnly: !0 },
      },
    },
  );
  if (M.sandbox?.enabled === !0) M.sandbox.autoAllowBashIfSandboxed = !1;
  let F = (W) => typeof W === "object" && W !== null && Object.values(W).every(F);
  return F(M) ? null : M;
}
function Qp(f, M) {
  let F = f;
  for (let { path: W } of nx(M)) {
    let K = ox(ld(W, M.store).settings);
    if (K !== null) {
      let V = Oi([F, K].map((Y) => Y?.sandbox?.filesystem));
      if (
        ((F = Nn({}, F, K, (Y, q) =>
          Array.isArray(q)
            ? [...(Array.isArray(Y) ? Y : []).filter((ee) => !q.includes(ee)), ...q]
            : void 0,
        )),
        F.sandbox?.filesystem?.ask)
      )
        F.sandbox.filesystem.ask = V;
    }
  }
  return F;
}
function cf(f) {
  let M = f.projectConfigDir ?? f.cwd;
  return M !== null && Us(mn(M)) && Ja(mn(M));
}
function rx(f, M) {
  if (
    (f !== "projectSettings" && f !== "localSettings") ||
    M.diskless ||
    (M.cwd === null && M.projectConfigDir === void 0)
  )
    return [];
  if (!cf(M)) return [];
  let F = [],
    W = os(f, M),
    K = Un(W, ma(f));
  if (Mc(W, os("projectSettings", M))) F.push(K);
  let V = f === "localSettings" ? XR(M) : null;
  if (V !== null && Us(V)) F.push(Un(V, ma("localSettings")));
  return F;
}
var sx = ". To use it, check the project's files, then move the project elsewhere.";
function ix(f) {
  return {
    file: f,
    path: "",
    message: `${G(f)} isn't used: it's in ${i_(f)}${sx}`,
    severity: "fatal",
    statusOnly: !0,
  };
}
function ax(f, M) {
  let F = M.repoTierFreeze.tier(f);
  if (F !== void 0) return F.settings;
  return M.perSource.get(f);
}
function yd(f, M) {
  let F = ax(f, M.store);
  if (F !== void 0) return F;
  let W = qx(f, M, { keepUnreadableFileSettings: !0, applyPolicyToLegacyLocalSettings: !0 });
  if (f === "userSettings" && W === null) OA(eM(f, M), M);
  let K = W && ca(f, W, M);
  if (f !== "localSettings" || !M.store.resolvingPolicyForLegacyLocalSettings)
    M.store.perSource.set(f, K);
  return K;
}
function ef(f) {
  return (f.parentSettingsBehavior ?? (Ai() ? "merge" : "first-wins")) === "merge";
}
function lx(f, M = !1) {
  return !f || ef(f) || M;
}
var dx = [
  ["permissions", "defaultMode"],
  ["modelPicker", "replaceBuiltInOptions"],
  ["sandbox", "network", "tlsTerminate", "onlyWhereNeeded"],
];
function cx(f) {
  let M = {};
  for (let { path: F, restrictive: W } of Mn()) {
    let K = Tt(f, F);
    if (F[0] === "sandbox" && so(W).includes(K)) nn(M, F, K);
  }
  return M.sandbox ?? {};
}
function uf(f) {
  let M = f?.disableAllHooks;
  return M !== void 0 && M !== null && M !== !1 && M !== "false";
}
function ux(f) {
  return uf(f.parentManaged) && f.parentManaged?.disableAllHooks !== !0;
}
var pf = ["disableRemoteControl", "disableAgentView", "disableWorkflows", "disableArtifact"],
  ff = ["enableWorkflows", "enableArtifact"],
  px = new Set([...pf, ...ff]);
function dd(f, M, F, W) {
  let K = {};
  if (f.allowManagedHooksOnly === !0 || f.disableAllHooks === !0 || uf(F)) K.allowManagedHooksOnly = !0;
  if (f.disableSkillShellExecution === !0) K.disableSkillShellExecution = !0;
  for (let ee of pf) if (f[ee] === !0) K[ee] = !0;
  for (let ee of ff) if (f[ee] === !1) K[ee] = !1;
  if (M.hooks === void 0 && !aA(M)) {
    if (f.allowedHttpHookUrls?.length === 0) K.allowedHttpHookUrls = [];
    if (f.httpHookAllowedEnvVars?.length === 0) K.httpHookAllowedEnvVars = [];
  }
  if (f.disableCommandPluginSources === !0) K.disableCommandPluginSources = !0;
  if (f.disableSideloadFlags === !0) K.disableSideloadFlags = !0;
  let V = yo(f) ?? yo(F ?? {});
  if (V !== void 0) K.pluginConfigs = V;
  if (f.disableWindowsBashCommandSplit === !0) K.disableWindowsBashCommandSplit = !0;
  if (f.allowManagedMcpServersOnly === !0) K.allowManagedMcpServersOnly = !0;
  if (f.disableClaudeAiConnectors === !0) K.disableClaudeAiConnectors = !0;
  if (f.disableLocalMcpServers === !0) K.disableLocalMcpServers = !0;
  if (f.syncClaudeAiSkills === !1) K.syncClaudeAiSkills = !1;
  if (f.syncClaudeAiPlugins === !1) K.syncClaudeAiPlugins = !1;
  if (f.remoteTools?.allowUnattendedServing === !1)
    K.remoteTools = { ...K.remoteTools, allowUnattendedServing: !1 };
  if (f.remoteTools?.allowWithoutSandbox === !1)
    K.remoteTools = { ...K.remoteTools, allowWithoutSandbox: !1 };
  if (f.allowManagedPermissionRulesOnly === !0) K.allowManagedPermissionRulesOnly = !0;
  if (f.disableAutoMode === "disable") K.disableAutoMode = "disable";
  let Y = f.remoteControl?.shareHostProfile;
  if (Y === "off" || Y === "basic") K.remoteControl = { ...K.remoteControl, shareHostProfile: Y };
  if (XO(f.attribution, f.includeCoAuthoredBy) === "disabled")
    K.attribution = { ...K.attribution, commitTrailers: !1 };
  if (f.attribution?.sessionUrl === !1) K.attribution = { ...K.attribution, sessionUrl: !1 };
  let q = f.strictPluginOnlyCustomization;
  if (q === !0 || (Array.isArray(q) && q.length > 0)) K.strictPluginOnlyCustomization = q;
  if (f.deniedMcpServers) K.deniedMcpServers = f.deniedMcpServers;
  if (f.blockedMarketplaces?.length) K.blockedMarketplaces = f.blockedMarketplaces;
  if (f.deniedModels && f.deniedModels.length > 0) K.deniedModels = f.deniedModels;
  if (M.forceLoginOrgUUID === void 0 && f.forceLoginOrgUUID) K.forceLoginOrgUUID = f.forceLoginOrgUUID;
  for (let ee of ns) if (M[ee] === void 0 && f[ee]) Object.assign(K, { [ee]: f[ee] });
  if (f.enforceAvailableModels === !0) K.enforceAvailableModels = !0;
  if (f.availableModelsMatch === "exact") K.availableModelsMatch = "exact";
  if (f.permissions) {
    let ee = Pn(f.permissions, ["deny", "ask"]);
    for (let ae of ["deny", "ask"]) {
      let ue = ee[ae];
      if (ue !== void 0)
        ee[ae] = ue.filter((me) => {
          if (!Eo.test(me)) return !0;
          return (
            t(
              `Ignoring ${ae} rule "${me}" from the parent process's managed settings: a rule starting with "!" removes paths from the rules listed before it instead of restricting anything, so it is not merged into the policy rules. Spell the deny without the exception instead.`,
              { level: "warn" },
            ),
            !1
          );
        });
    }
    if (f.permissions.disableBypassPermissionsMode === "disable")
      ee.disableBypassPermissionsMode = "disable";
    if (f.permissions.disableAutoMode === "disable") ee.disableAutoMode = "disable";
    if (f.permissions.blockReadsOutsideWorkingDirectories === !0)
      ee.blockReadsOutsideWorkingDirectories = !0;
    if (f.permissions.blockWritesOutsideWorkingDirectories === !0)
      ee.blockWritesOutsideWorkingDirectories = !0;
    if (f.permissions.denyInsteadOfPrompting === !0) ee.denyInsteadOfPrompting = !0;
    if (M.allowManagedPermissionRulesOnly !== !0) {
      let { allow: ae, additionalDirectories: ue } = f.permissions;
      if (ae && M.sandbox?.network?.allowManagedDomainsOnly !== !0) ee.allow = ae;
      if (ue) ee.additionalDirectories = ue;
    }
    if (Object.keys(ee).length > 0) K.permissions = ee;
  }
  if (f.sandbox) {
    let { network: ee, filesystem: ae, credentials: ue } = f.sandbox,
      me = {},
      _e = ee ? Pn(ee, ["deniedDomains", ...co]) : {},
      Ce = ae ? Pn(ae, ["deny", "denyRead", "denyWrite"]) : {};
    if (M.sandbox?.network?.allowManagedDomainsOnly !== !0)
      Object.assign(_e, Pn(ee, ["allowedDomains", ...Na]));
    if (Object.keys(_e).length > 0) me.network = _e;
    if (ae) {
      if (M.sandbox?.filesystem?.allowManagedReadPathsOnly !== !0 && ae.allowRead)
        Ce.allowRead = ae.allowRead;
    }
    if (Object.keys(Ce).length > 0) me.filesystem = Ce;
    if (ue) {
      let We = (ue.files ?? []).map((ye) =>
          ye.mode === "deny"
            ? { path: ye.path, mode: "deny" }
            : { path: ye.path, mode: "mask", injectHosts: [] },
        ),
        rt = (ue.envVars ?? [])
          .filter((ye) => ye.mode === "deny")
          .map((ye) => ({ name: ye.name, mode: "deny" })),
        Ge = { ...(We.length > 0 && { files: We }), ...(rt.length > 0 && { envVars: rt }) };
      if (ue.sigv4) {
        let ye = {};
        for (let Re of ["streaming", "presigned", "sigv4a"])
          if (ue.sigv4[Re] === "deny") ye[Re] = "deny";
        Ge.sigv4 = ye;
      }
      {
        let ye = qR(ue.awsPairs ?? [], []);
        if (ye.length > 0) Ge.awsPairs = ye;
      }
      if (Object.keys(Ge).length > 0) me.credentials = Ge;
    }
    if ((Nn(me, cx(f)), Object.keys(me).length > 0)) K.sandbox = me;
  }
  return K;
}
function qR(f, M) {
  let F = Qo,
    W = new Set(M.flatMap(DR));
  return c(f.flatMap(DR))
    .filter((K) => F.includes(K) && !W.has(K))
    .map((K, V) => ({ accessKeyIdVar: K, secretAccessKeyVar: `${va}${V + 1}_` }));
}
function DR(f) {
  if (!e(f)) return [];
  return [f.accessKeyIdVar, f.secretAccessKeyVar, f.sessionTokenVar].filter(
    (M) => typeof M === "string",
  );
}
var fx = new Set([
  ...[...ja].filter((f) => f !== "ANTHROPIC_SMALL_FAST_MODEL_AWS_REGION"),
  ...Sc,
  "CLAUDE_CODE_AUTO_MODE_MODEL",
  "CLAUDE_CODE_BG_CLASSIFIER_MODEL",
  "CLAUDE_CODE_SUBAGENT_MODEL_FORCE",
]);
function gx(f, M) {
  if (!M || !f) return null;
  let F = {};
  if (f.model !== void 0) F.model = f.model;
  if (f.availableModels !== void 0) F.availableModels = f.availableModels;
  if (
    f.availableModelsMatch === "exact" ||
    (f.availableModelsMatch !== void 0 && f.availableModels !== void 0)
  )
    F.availableModelsMatch = f.availableModelsMatch;
  if (f.enforceAvailableModels !== void 0) F.enforceAvailableModels = f.enforceAvailableModels;
  if (f.deniedModels !== void 0 && f.deniedModels.length > 0) F.deniedModels = f.deniedModels;
  if (f.fallbackModel !== void 0) F.fallbackModel = f.fallbackModel;
  if (f.modelPicker !== void 0) F.modelPicker = f.modelPicker;
  return Object.keys(F).length > 0 ? F : null;
}
function mx(f) {
  let M = [];
  for (let F of f?.deniedModels ?? []) {
    let { warning: W } = ln(F);
    if (W !== void 0)
      M.push({
        file: "managed settings",
        path: "deniedModels",
        message: W,
        severity: "warning",
        statusOnly: !0,
      });
  }
  return M;
}
function _x(f) {
  if (f?.availableModelsMatch !== "exact") return [];
  let M = f.availableModels ?? [];
  return M.flatMap((F) => {
    let W = VO(F, M);
    return W === void 0
      ? []
      : [
          {
            file: "managed settings",
            path: "availableModels",
            message: W,
            severity: "warning",
            statusOnly: !0,
          },
        ];
  });
}
function LR(f, M) {
  let F = f.deniedModels;
  if ((Object.assign(f, M), F !== void 0 && M.deniedModels !== void 0))
    f.deniedModels = c([...F, ...M.deniedModels]);
}
function id(f, M = !1) {
  if ((delete f.model, delete f.fallbackModel, delete f.modelPicker, delete f.modelOverrides, f.env)) {
    let F = {};
    for (let [W, K] of Object.entries(f.env)) {
      let V = W.toUpperCase();
      if (!fx.has(V) || (M && V === nm)) F[W] = K;
    }
    f.env = F;
  }
}
function QR(f) {
  let M = f.store.policy.allTiers;
  if (M !== void 0) return M;
  let F = wx(f);
  return ((f.store.policy.allTiers = F), F);
}
function ts() {
  return l() === "macos" ? "plist" : "hklm";
}
function gf(f) {
  let M = Ar(f);
  if (M.composes === "tier") return "helper";
  let F = Jo(f);
  if (M.composes === "remoteSlot" || F.present.remote) return "remote";
  if (F.present.mdm) return ts();
  if (F.present.file) return "file";
  if (F.parentSlice || F.hostModelOverlay) return "parent";
  let W = f.hkcu?.();
  return W && Object.keys(W.settings).length > 0 ? "hkcu" : null;
}
function Jo(f, M = Rr(f)) {
  let F = [],
    { settings: W, servedSnapshot: K } = M;
  F.push(...M.errors);
  let V = Ar(f),
    Y = Sx(V, W),
    q = _d(f),
    ee = q.settings;
  F.push(...q.errors);
  let ae = _a(ee),
    ue = f.file?.() ?? gd(f),
    me = ue.settings;
  F.push(...ue.errors);
  let _e = _a(me),
    Ce = Ea(q),
    We = Ea(ue),
    rt = We && ue.heldOnly === !0,
    Ge =
      Y !== null &&
      V.composes !== "remoteSlot" &&
      f.policyOnlyServerTier?.() === void 0 &&
      f.outsideAnthropicContainer === !0 &&
      (Ce ? f.mdm?.().userWritable !== !0 : We && !ue.onlyHeldContent) &&
      Object.keys(Y).every((At) => At === "$schema" || !Lu(At)),
    ye = f.remoteHeldOutsideOrgPin?.() === !0,
    Re = Ge && !ye && cd(M),
    Ye = ye
      ? ae !== null || _e !== null
      : Ge ||
        (f.policyOnlyServerTier?.() === "unconfirmed" && ((Ce && f.mdm?.().userWritable !== !0) || We)),
    et = Ye && Y && !ye && !Ge ? Rx(Y) : Y;
  if (et && ye) {
    let At = aA(Rd($x(f)).settings) ? Zt(et, Ax) : { ...et };
    for (let rn of Mn()) {
      let Fn = vo(rn, At),
        eo = so(rn.restrictive);
      if (rn.path[0] !== "maxEffortLevel" && eo.some((go) => go === Fn)) nn(At, rn.path, eo[0]);
    }
    et = At;
  }
  let Ht = !Ye && (V.composes === "remoteSlot" ? et !== null : cd(M)),
    _t = Jp(et, Ht),
    Lt = Jp(ae, Ce),
    Gt = ue.onlyHeldContent ? nA : Jp(_e, We),
    $t = !Ye && et !== null && _t >= Math.max(Lt, Gt),
    jt = ae !== null && Lt >= Gt,
    De = [
      [Ye ? null : W, $t],
      [ee, jt],
      [me, _e !== null],
    ],
    Qe = (
      V.composes === "remoteSlot"
        ? V.helper
        : De.find(
            ([At, rn]) =>
              At !== null && (At === W && K ? rn : At.managedSourcesBehavior !== void 0 || rn),
          )?.[0]
    )?.managedSourcesBehavior,
    gt = Ye ? et : null,
    xt = et !== null && !$t,
    dt =
      !xt && Qe === "merge" && et?.extraKnownMarketplaces !== void 0 && gR.isOn
        ? SR(et, Jx(f), f.remoteOwesApproval ?? (() => !0))
        : [],
    Nt = xt ? null : Ex(et, dt, F),
    Bt =
      Nt?.remoteControlAtStartup === !0 &&
      (ae?.remoteControlAtStartup ?? _e?.remoteControlAtStartup) !== !0,
    qt = Bt ? Zt(Nt, ["remoteControlAtStartup"]) : Nt;
  if (Bt)
    F.push({
      file: uo.remote,
      path: "remoteControlAtStartup",
      message:
        "Server-managed settings cannot turn on Remote Control. Each person chooses for themselves.",
      severity: "warning",
      statusOnly: !0,
    });
  let sn = ae !== null && !jt && qt === null,
    an = sn ? null : ae,
    dn = [],
    kn = [
      [xt, "remote", et],
      [sn, ts(), ae],
    ];
  for (let [At, rn, Fn] of kn) {
    if (!At || Fn === null) continue;
    if ((dn.push([Fn, rn]), !ds(Fn) || Fn === gt || (rn === "remote" && eA(Fn)))) continue;
    let eo = rn === "remote" && Ce ? ts() : "file";
    F.push({
      file: uo[rn],
      path: Object.keys(Fn).find((go) => !xo.includes(go)) ?? "",
      message: `${uo[rn]} holds only values that could not be applied as written, so ${uo[eo]} supplies the managed settings while that fail-closed reading still binds beside it (the most restrictive value of each such key applies), until it is fixed.`,
      severity: "warning",
      statusOnly: !0,
    });
  }
  let { settings: hn, errors: Ft } = Uv(f);
  F.push(...Ft);
  let on = Hv(f);
  F.push(...(on?.errors ?? []));
  let Dt = on?.settings ?? hn,
    $n = qt !== null && K && V.composes !== "remoteSlot",
    Do = !(qt !== null && Ht && !$n && !ye) && !(an !== null && Ce),
    bs = Do && (!We || rt),
    Ln = bs && (rt || (ye && qt !== null && !ef(qt))),
    An =
      Ln && Dt && _e
        ? Zt(
            _e,
            ns.filter((At) => Dt[At] !== void 0),
          )
        : _e,
    Pd = (Ce ? an : null) ?? (We ? _e : null),
    Af = Dt !== null && (Pd === null || ef(Pd) || Ln),
    Cf = ip(f) !== void 0,
    Id = Af || (Cf && Pd?.parentSettingsBehavior === void 0) ? Dt : null,
    bf = ye
      ? [
          ...[...ns, "forceLoginOrgUUID"].filter((At) => Id?.[At] !== void 0),
          ...(Id?.strictPluginOnlyCustomization === !0 && et?.strictPluginOnlyCustomization !== !0
            ? ["strictPluginOnlyCustomization"]
            : []),
          ...([an, An].some((At) => At?.allowedMcpServers !== void 0) &&
          [an, An, Id, et].some((At) => At?.allowManagedMcpServersOnly === !0)
            ? ["allowedMcpServers"]
            : []),
        ]
      : [],
    ui = gt && ye ? Zt(gt, bf) : gt,
    xn = [
      lA(qt && ye ? Zt(qt, bf) : qt, K && V.composes !== "remoteSlot", [
        an,
        An && Zt(An, ue.heldAllowLists ?? []),
        ...(Af ? [Pn(Dt, ns)] : []),
      ]),
      an,
      An,
      ...dn.map(([At]) => (At === gt ? ui : At)),
    ].filter((At) => At !== null),
    GA = [
      ...(qt !== null ? ["remote"] : []),
      ...(an !== null ? [ts()] : []),
      ...(_e !== null ? ["file"] : []),
      ...dn.map(([, At]) => At),
    ],
    Tf = (At) => xn.some((rn) => rn !== An && rn[At] !== void 0),
    wd = An !== null && ue.onlyHeldContent === !0 && Do && Qe !== "merge" && xn[0] !== An,
    Nd = qt !== null && f.policyOnlyServerTier?.() !== void 0,
    { admin: Ts, merged: Ra } = pa(
      wd ? xn.filter((At) => At !== An) : xn,
      Qe,
      $n,
      wd ? xn.length - 2 : dn.length,
      Nd,
    ),
    Pf = (At) =>
      Ql({ slot: At, adminTiers: xn }) ||
      (Dt?.allowManagedMcpServersOnly === !0 && At?.allowManagedMcpServersOnly !== !1),
    If = (At, rn) =>
      Ra
        ? Tf(At)
        : (xn[0] !== An && xn[0]?.[At] !== void 0) || (At === "allowedMcpServers" && Tf(At) && Pf(rn)),
    io =
      Ts && An && wd
        ? pa(
            [
              Ts,
              Zt(
                An,
                _f.filter((At) => If(At, Ts)),
              ),
            ],
            "merge",
            !1,
            0,
          ).admin
        : Ts && ui && !Ra
          ? pa([Ts, ui], "merge", !1, 0).admin
          : Ts;
  if (io && ui && ye)
    Object.assign(
      io,
      Pn(ui, ["forceLoginOrgUUID", "forceLoginMethod"]),
      Pn(io, ["forceLoginOrgUUID", "forceLoginMethod"]),
    );
  if (Nd && io !== null) {
    let { kept: At } = TA(f);
    for (let rn of bA) {
      let Fn = Tt(At, rn),
        eo =
          rn.join(".") === "permissions.allow" &&
          Array.isArray(Fn) &&
          xn[0]?.allowedMcpServers !== void 0
            ? Fn.filter((gi) => !Vx.test(String(gi)))
            : Fn,
        go = Tt(io, rn),
        ba = Kx.includes(rn.join(".")) && Tt(xn[0], rn) !== void 0;
      if (eo !== void 0 && !ba)
        nn(
          io,
          rn,
          Wx.includes(rn.join(".")) && Array.isArray(eo) && Array.isArray(go)
            ? c([...go, ...eo])
            : rn[0] === "hooks" && go !== void 0
              ? Nn({}, go, eo, po)
              : eo,
        );
    }
  }
  let pi = io === null ? [M, q, ue].find(si) : void 0,
    lo = io !== null && Re ? Zt(io, Sa) : (io ?? (pi ? {} : null)),
    kd = {
      remote: qt !== null || pi === M,
      mdm: an !== null || pi === q,
      file: _e !== null || pi === ue,
    },
    wf = [];
  if (Ra) {
    let At = kd.remote ? "remote" : kd.mdm ? ts() : "file",
      rn = [
        [an, ts()],
        [An, "file"],
      ];
    for (let [Fn, eo] of rn) {
      if (Fn === null || Fn === xn[0] || ($n && Fn === xn[1])) continue;
      let go = mf.filter((gi) => Object.values(Fn[gi] ?? {}).some((Df) => Df !== void 0 && Df !== null)),
        [ba] = go;
      if (ba === void 0) continue;
      (wf.push(eo),
        F.push({
          file: uo[eo],
          path: ba,
          message: `${go.map((gi) => `"${gi}"`).join(" and ")} in ${uo[eo]} ignored: policy helper configuration is read from the highest managed settings source only (${uo[At]} here), even with managedSourcesBehavior "merge". Configure the helper in that source instead.`,
          severity: "warning",
          statusOnly: !0,
        }));
    }
  }
  let Dd = (At) => At !== null && (At === xn[0] || Object.keys(Zt(At, PA)).length > 0),
    $A = { remote: Dd(qt), mdm: Dd(an), file: Dd(An) },
    fi = {
      allowManagedPermissionRulesOnly: hr("allowManagedPermissionRulesOnly", xn) || void 0,
      allowManagedHooksOnly:
        hr("allowManagedHooksOnly", [lo]) ||
        [lo?.strictPluginOnlyCustomization].flat().some((At) => At === !0 || At === "hooks") ||
        void 0,
      forceLoginOrgUUID: lo?.forceLoginOrgUUID,
      ...Pn(lo ?? {}, ns),
      hooks: lo?.hooks,
      enabledPlugins: lo?.enabledPlugins,
      allowedMcpServers: Pf(lo) ? zp({ slot: lo, adminTiers: xn }) : lo?.allowedMcpServers,
      sandbox: {
        network: {
          allowManagedDomainsOnly: hr("sandbox.network.allowManagedDomainsOnly", xn) || void 0,
        },
        filesystem: {
          allowManagedReadPathsOnly: hr("sandbox.filesystem.allowManagedReadPathsOnly", xn) || void 0,
        },
      },
    },
    Ld = lx(io, bs) || (Cf && io?.parentSettingsBehavior === void 0),
    Aa = Ln && Dt ? xR(Dt, fi) : Dt,
    Nf =
      Ld && Dt && !Ln
        ? ns.filter(
            (At) =>
              Dt[At] !== void 0 &&
              ue.heldAllowLists?.includes(At) === !0 &&
              x(fi[At], _e?.[At]) &&
              !If(At, lo),
          )
        : [],
    vd =
      (Aa || uf(f.parentManaged) || yo(f.parentManaged ?? {})) && Ld
        ? Ln
          ? dd(
              Aa ?? {},
              {
                ...fi,
                allowManagedPermissionRulesOnly: !0,
                allowManagedHooksOnly: !0,
                sandbox: {
                  network: { allowManagedDomainsOnly: !0 },
                  filesystem: { allowManagedReadPathsOnly: !0 },
                },
              },
              f.parentManaged,
              f.parentOrganizationSettings?.own,
            )
          : dd(Aa ?? {}, Zt(fi, Nf), f.parentManaged, f.parentOrganizationSettings?.own)
        : null,
    Ca = vd && Object.keys(vd).length > 0 ? vd : null,
    kf =
      Ca &&
      !lo &&
      Object.entries(Ca).every(
        ([At, rn]) => px.has(At) && f.parentOrganizationSettings?.own[At] !== rn,
      ) &&
      Object.keys(f.hkcu?.().settings ?? {}).length > 0
        ? Ca
        : null,
    WA = kf ? null : Ca,
    KA = gx(Dt === hn ? Aa : Ln && hn ? xR(hn, fi) : hn, f.hostManagedProvider);
  return {
    tiers: xn,
    tierSources: GA,
    admin: lo,
    parentSlice: WA,
    hostFeatureOverlay: kf,
    hostModelOverlay: KA,
    errors: F,
    present: kd,
    mode: Qe,
    merged: Ra,
    composed: $A,
    snapshotFirst: $n,
    parentNeverShutOut: bs,
    shadowedHelperSources: wf,
    parentIncluded: Ld,
    heldEmpty: pi !== void 0,
    fileNotHeld: ue.settingsNotHeld,
    heldInTheHostsPlace: Nf,
    policyOnlyLeads: Nd,
    heldMarketplaces: dt,
  };
}
function pa(f, M, F, W, K = !1) {
  let V = f[0];
  if (!V) return { admin: null, merged: !1 };
  let { managedSourcesBehavior: Y, ...q } = V,
    ee = M === "merge" && f.length >= 2;
  if (!ee && W === 0 && !K) return { admin: Y === void 0 ? V : q, merged: !1 };
  let ae = f.slice(ee || K ? 1 : f.length - W).map((me, _e) => {
    let Ce = ee && F && _e === 0,
      We = Ce ? { ...me } : Zt(me, PA);
    if (!Ce) {
      for (let ye of dx) if (Tt(We, ye) !== void 0) nn(We, ye, void 0);
    }
    let rt = Tt(We.sandbox, ["enabledPlatforms"]);
    if (rt === void 0) return We;
    if (F && qr() ? AA(rt) : Array.isArray(rt) && rt.includes(l()))
      nn(We, ["sandbox", "enabledPlatforms"], void 0);
    else delete We.sandbox;
    return We;
  });
  if (!ee) return (MR(q, [V, ...ae]), { admin: q, merged: !1 });
  let ue = {};
  for (let me of [...ae].reverse()) Nn(ue, me, ud);
  return (Nn(ue, q, F ? cA : ud), MR(ue, [V, ...ae]), hx(ue, [V, ...ae], F), { admin: ue, merged: !0 });
}
var mf = ["policyHelper", "policyHelpers"],
  uo = {
    remote: "server-managed settings",
    plist: "the managed preferences plist",
    hklm: "the HKLM policy key",
    file: "managed-settings.json",
  };
function vR(f, M, F) {
  let W = f.length === 1,
    K = W ? "it" : "them";
  return `${f.map((V) => `"${V}"`).join(" and ")} in ${M} ${W ? "is" : "are"} not applied: ${M} is not the managed settings source that applies for ${W ? "this key" : "these keys"} (/status lists the setting sources). ${F ? `Remove ${K} from ${M}, or set` : "Set"} ${K} in the source that applies.`;
}
function li(f) {
  return Object.keys(f).some((M) => !xo.includes(M));
}
function ds(f) {
  return Object.entries(f).some(([M, F]) => !xo.includes(M) && !Wr(F));
}
function _a(f) {
  return f && li(f) ? f : null;
}
function Ex(f, M, F) {
  let W = f?.extraKnownMarketplaces;
  if (W === void 0 || M.length === 0) return f;
  let K = f?.strictKnownMarketplaces !== void 0;
  for (let { name: Y, pluginIds: q } of M) {
    let ee = mi(Y),
      ae = q.every((We) => $p(f, We)),
      ue = q.map((We) => mi(We)).join(", "),
      [me, _e] = q.length === 1 ? [`its plugin ${ue}`, ue] : [`its plugins ${ue}`, "each of them"],
      Ce =
        q.length === 1
          ? `${ue} keeps running if it is already here and this computer’s record of ${ee} still names this computer’s source`
          : `those plugins keep running if they are already here and this computer’s record of ${ee} still names this computer’s source`;
    F.push({
      file: uo.remote,
      path: "extraKnownMarketplaces",
      message: ae
        ? `Server-managed settings give the marketplace ${ee} a different source, but this computer’s managed settings use ${me}, so ${ee} keeps this computer’s source until Claude Code connects to the server and those settings are approved.`
        : `Server-managed settings declare the marketplace ${ee}, but this computer’s managed settings use ${me}, so ${ee} keeps this computer’s source. Your admin can move it by adding ${_e} to prependPlugins or appendPlugins in server-managed settings, or by enabling ${_e} there and declaring ${ee} with a git, GitHub, URL, npm, or settings source.${K ? ` If the only list refusing this computer’s source is strictKnownMarketplaces in server-managed settings, and that list admits the source those settings declare, ${Ce}, and nothing is fetched from this computer’s source.` : ""}`,
      severity: "warning",
      statusOnly: !0,
    });
  }
  let V = new Set(M.map(({ name: Y }) => Y));
  return { ...f, extraKnownMarketplaces: Z(W, (Y, q) => V.has(q)) };
}
function Sx(f, M) {
  return f.composes === "remoteSlot" ? f.helper : _a(M);
}
function Ea(f) {
  return f.settings !== null && ds(f.settings) && !f.onlySubstitutes;
}
function cd(f) {
  return Ea(f) && !eA(f.settings);
}
function eA(f) {
  return (
    f?.disableLocalMcpServers === !0 && !ds(Zt(f, ["disableLocalMcpServers", "parentSettingsBehavior"]))
  );
}
function tA(f, M, F) {
  return Ea({ settings: M }) && !F.some((W) => W.onlySubstitutes) ? _h(f) : f;
}
var nA = 0;
function Jp(f, M) {
  if (f === null) return -1;
  if (M) return 2;
  return ds(f) ? 1 : nA;
}
function oA(f, M) {
  return (
    Object.entries(f).some(([F, W]) => W !== null && !$R(F, W) && !xo.includes(F)) ||
    (M !== null && li(M))
  );
}
function si(f) {
  return f.documentHasPolicyContent ?? (f.settings !== null && li(f.settings));
}
function ko(f) {
  return f.loadState ?? (f.settings !== null ? "loaded" : "absent");
}
function Io(f, M) {
  if (f === "didNotLoad" || M === "didNotLoad") return "didNotLoad";
  return f === "loaded" || M === "loaded" ? "loaded" : "absent";
}
function No(f) {
  return f.userWritable !== !0 && (si(f) || f.loadState === "didNotLoad");
}
function hx(f, M, F) {
  let W = M.findIndex((V) => V.availableModels !== void 0),
    K = M.findIndex((V) => V.modelOverrides !== void 0);
  if (K !== -1 && (W === -1 || K <= W || (F && W === 0))) f.modelOverrides = { ...M[K].modelOverrides };
  else delete f.modelOverrides;
}
var rA = [
    "allowedMcpServers",
    "availableModels",
    "strictKnownMarketplaces",
    "allowedChannelPlugins",
    "allowedProviders",
  ],
  yx = ["awsPairs", "ripgrep"];
function sA(f, M, F) {
  if (M === void 0) return f;
  if (Array.isArray(M)) return F === "awsPairs" && Array.isArray(f) ? [...M, ...qR(f, M)] : [...M];
  if (!e(M)) return M;
  return Ze(M, (W) => (Array.isArray(W) ? [...W] : W));
}
var _f = [
    "allowedMcpServers",
    "availableModels",
    "strictKnownMarketplaces",
    "allowedChannelPlugins",
    "allowedProviders",
    "allowedMarketplaces",
    "allowedHttpHookUrls",
    "httpHookAllowedEnvVars",
  ],
  ns = ["allowedMcpServers", "availableModels", "strictKnownMarketplaces", "allowedProviders"],
  iA = [
    ["allowManagedMcpServersOnly", "allowedMcpServers"],
    ["enforceAvailableModels", "availableModels"],
  ];
function xR(f, M) {
  return Zt(
    f,
    iA.filter(([, F]) => f[F] === void 0 && M[F] === void 0).map(([F]) => F),
  );
}
var Ox = [
  ...iA.map(([f]) => f),
  "allowManagedPermissionRulesOnly",
  "allowManagedHooksOnly",
  "pluginConfigs",
  "disableAllHooks",
  "allowedHttpHookUrls",
  "httpHookAllowedEnvVars",
  "strictPluginOnlyCustomization",
  "sandbox.network.allowManagedDomainsOnly",
  "sandbox.filesystem.allowManagedReadPathsOnly",
  "sandbox.allowManagedExcludedCommandsOnly",
  "sandbox.enabled",
];
function Rx(f) {
  return _a(
    dd(Zt(f, Ox), {
      ...Object.fromEntries(ns.map((M) => [M, []])),
      forceLoginOrgUUID: [],
      allowManagedPermissionRulesOnly: !0,
      sandbox: {
        network: { allowManagedDomainsOnly: !0 },
        filesystem: { allowManagedReadPathsOnly: !0 },
      },
    }),
  );
}
var Ax = [
  "strictKnownMarketplaces",
  "blockedMarketplaces",
  "disableCommandPluginSources",
  ...[],
  "allowedHttpHookUrls",
  "httpHookAllowedEnvVars",
];
function aA(f) {
  return Object.values(f?.enabledPlugins ?? {}).some((M) => M !== !1 && M !== void 0);
}
function lA(f, M, F) {
  if (f === null || !M) return f;
  let W = _f.filter((K) => F.some((V) => V?.[K] !== void 0));
  return W.length === 0 ? f : Zt(f, W);
}
function Cx(f) {
  return { ...f, helper: void 0, ...(qr() && { remote: () => null }) };
}
function dA(f, M) {
  if (!qr()) return M;
  let { settings: F, servedSnapshot: W } = Rr(f),
    K = W ? lA(_a(F), !0, [M]) : null;
  if (K === null) return M;
  let V = pa([K, M], "merge", !0, 0).admin ?? {},
    Y = ["sandbox", "windows", "backend"],
    q = Tt(V, Y) ?? Tt(M, Y);
  if (q !== void 0) nn(V, Y, q);
  return V;
}
function ud(f, M, F) {
  let W = Ad(f, M, F, ud);
  if (W) return W;
  if (F !== void 0 && (rA.includes(F) || yx.includes(F))) return sA(f, M, F);
  return uA(f, M, F);
}
function cA(f, M, F) {
  let W = Ad(f, M, F, cA);
  if (W) return W;
  if (F !== void 0 && rA.includes(F)) return sA(f, M, F);
  if ((F === "deny" || F === "ask") && Array.isArray(f) && Array.isArray(M) && qr()) return [...f, ...M];
  return uA(f, M, F);
}
function uA(f, M, F) {
  if (Array.isArray(f) && Array.isArray(M) && F !== "fallbackModel") return c([...M, ...f]);
  return po(f, M, F);
}
function MR(f, M) {
  let F = M[0],
    W = f;
  for (let K of Mn()) {
    let { path: V, restrictive: Y } = K,
      q = so(Y),
      ee = Math.min(...M.map((ae) => q.indexOf(vo(K, ae))).filter((ae) => ae !== -1));
    if (Number.isFinite(ee)) nn(W, V, q[ee]);
    else if (Tt(F, V) === void 0 && Tt(f, V) !== void 0) nn(W, V, void 0);
  }
  if (f.strictPluginOnlyCustomization !== !0) {
    let K = c(
      M.flatMap((V) =>
        Array.isArray(V.strictPluginOnlyCustomization) ? V.strictPluginOnlyCustomization : [],
      ),
    );
    if (K.length > 0) f.strictPluginOnlyCustomization = K;
    else if (F?.strictPluginOnlyCustomization === void 0) delete f.strictPluginOnlyCustomization;
  }
}
function Ar(f) {
  let M = f.helper?.() ?? null;
  if (!M) return { composes: "none" };
  let F = f.helperArmedFromRemote?.() === !1 ? "tier" : "remoteSlot";
  if (f.helperMergesOutput?.() !== !0) return { composes: F, helper: M, mergedOver: null };
  if (!f.store.policy.mergedHelper) {
    let { base: W, mergedOver: K } =
      F === "remoteSlot" ? { base: Rr(f).settings, mergedOver: "remote" } : pA(f);
    f.store.policy.mergedHelper = {
      helper: Px(W, M),
      mergedOver: Object.keys(fA(W)).length > 0 ? K : null,
    };
  }
  return { composes: F, ...f.store.policy.mergedHelper };
}
function pA(f) {
  let M = _d(f);
  if (Jo(Cx(f)).present.mdm) return { base: M.settings, mergedOver: ts(), errors: M.errors };
  let F = f.file?.() ?? gd(f);
  return { base: F.settings, mergedOver: "file", errors: [...M.errors, ...F.errors] };
}
function fA(f) {
  return Zt(f ?? {}, mf);
}
function bx(f, M) {
  let F = new Map();
  for (let [K, V] of Object.entries(M)) {
    let Y = K.toUpperCase();
    if (!F.has(Y)) F.set(Y, V);
  }
  let W = {};
  for (let [K, V] of Object.entries(f)) W[K] = F.get(K.toUpperCase()) ?? V;
  return Object.assign(W, M);
}
var Tx = [
  "forceLoginOrgUUID",
  "gatewayInternalNetworks",
  "allowedHttpHookUrls",
  "httpHookAllowedEnvVars",
  "allowRead",
];
function gA(f, M, F) {
  let W = Ad(f, M, F, gA);
  if (W) return W;
  let K = F !== void 0 && M !== void 0 && Tx.includes(F) ? M : ud(f, M, F);
  return K === M && Array.isArray(K) ? [...K] : K;
}
function Px(f, M) {
  let F = fA(f),
    W = Nn({}, F, M, gA);
  if (F.env && M.env) W.env = bx(F.env, M.env);
  return W;
}
function Ix(f, M, F) {
  if (M === null || M[F] !== void 0) return;
  let W = Nx({ ...f, helper: void 0 }, !1).find((Y) => Y[F] !== void 0)?.[F],
    K = Ar(f);
  if (K.composes !== "tier" || !mA(f)) return W;
  let V = [W, RA(f) ? void 0 : K.helper[F], Rr(f).settings?.[F]].filter((Y) => Y !== void 0);
  return V.length > 0 ? V.reduce(Ep) : void 0;
}
function mA(f, M = Rr(f)) {
  return !qr() && f.remoteHeldOutsideOrgPin?.() !== !0 && f.policyOnlyServerTier?.() === void 0 && cd(M);
}
function _A(f) {
  let M = _d(f);
  return (
    (f.mdm?.().userWritable !== !0 && M.loadState === "didNotLoad") ||
    M.errors.some((F) => F.errorClass === "unreadable" && F.userWritable !== !0)
  );
}
function EA(f) {
  return ko(f.file?.() ?? gd(f)) === "didNotLoad";
}
function wx(f) {
  let M = Ar(f);
  if (M.composes === "tier") return [dA(f, M.helper)];
  let { tiers: F, parentSlice: W } = Jo(f);
  return W ? [...F, W] : F;
}
function Nx(f, M) {
  let F = f.mdm?.().userWritable === !0,
    W = Ar(f);
  if (W.composes === "tier")
    return f.helperArmedFromUserWritableBase?.() !== !1 || (f.helperMergesOutput?.() === !0 && F)
      ? []
      : [W.helper];
  let {
      tiers: K,
      tierSources: V,
      parentSlice: Y,
      parentNeverShutOut: q,
      merged: ee,
      snapshotFirst: ae,
      fileNotHeld: ue,
    } = Jo(f),
    me = { remoteVerified: M, mdmUserWritable: F },
    _e = SA({ tiers: K, tierSources: V, fileNotHeld: ue }, me).map(({ tier: Ce }) => Ce);
  if (Y !== null && !q && hA(V[ee && ae ? 1 : 0], me)) _e.push(Y);
  return _e;
}
function SA({ tiers: f, tierSources: M, fileNotHeld: F }, W) {
  return f.flatMap((K, V) => {
    let Y = M[V];
    if (Y === void 0 || !hA(Y, W)) return [];
    return [{ tier: Y === "file" && F !== void 0 ? F : K, source: Y }];
  });
}
function hA(f, { remoteVerified: M, mdmUserWritable: F }) {
  switch (f) {
    case "remote":
      return M;
    case "plist":
    case "hklm":
      return !F;
    case "file":
      return !0;
    case void 0:
      return !1;
  }
}
function kx(f, M, F) {
  let W = { slot: F, adminTiers: f };
  return f.flatMap((K, V) => {
    let Y = M[V],
      q = qO(K, W);
    return Y !== void 0 && q.length > 0 ? [{ source: Y, keys: q }] : [];
  });
}
var pd = ["apiKeyHelper", "awsAuthRefresh", "awsCredentialExport", "gcpAuthRefresh"];
var fd = [...pd, "customHeadersHelper", "otelHeadersHelper", "proxyAuthHelper"],
  Dx = ["statusLine", "fileSuggestion"],
  Lx = [
    "disableAllHooks",
    "enabledPlugins",
    "extraKnownMarketplaces",
    "agent",
    "allowedHttpHookUrls",
    "httpHookAllowedEnvVars",
    "autoMemoryDirectory",
    "modelOverrides",
    "allowedMcpServers",
    "skipWebFetchPreflight",
    "autoUploadSessions",
    "claudeMdExcludes",
    "enableAllProjectMcpServers",
    "enabledMcpjsonServers",
  ],
  vx = ["model", "fallbackModel", "availableModels", "enforceAvailableModels", "fastMode"],
  xx = [["disableAutoMode"], ["permissions", "disableAutoMode"], ...vx.map((f) => [f])];
function Mx(f) {
  let M = f.permissions?.allow;
  return (
    f.sandbox !== void 0 ||
    (Array.isArray(M) &&
      M.some((F) => typeof F === "string" && /webfetch|sandboxnetworkaccess/i.test(F)))
  );
}
function Ux(f, M, F) {
  let W = F.launchFolderKeysFrom?.(f) ?? "as_read",
    K = F.isSandboxLockedAgainst?.(f) === !0;
  if (W === "as_read" && !K) return M;
  let V = W === "none_and_only_tightens",
    Y = Lx.filter((ye) => W !== "as_read" && M[ye] !== void 0),
    q = { ...M };
  for (let ye of Y) delete q[ye];
  if (K && Mx(M)) {
    let ye = M.sandbox?.network;
    BO(ye?.allowedDomains, Array.isArray(M.permissions?.allow) ? M.permissions.allow : [], {
      turnedOff: M.sandbox?.enabled === !1,
      namedHttpPort: ye?.httpProxyPort !== void 0,
    });
  }
  let { allowRead: ee = [], allowWrite: ae = [] } = M.sandbox?.filesystem ?? {},
    ue = W === "as_read" && ["linux", "wsl", "macos"].includes(l()),
    me = [
      ...Mn()
        .filter(
          (ye) =>
            (ye.path[0] === "sandbox" ? K : V) && !so(ye.restrictive).some((Re) => Re === vo(ye, q)),
        )
        .map((ye) => ye.path),
      ...Gp.filter((ye) => K && ye[0] === "sandbox" && !(ue && ye.at(-1) === "allowRead")),
    ].filter((ye) => Tt(q, ye) !== void 0),
    _e = q.permissions?.defaultMode,
    Ce =
      V && _e === "plan" && fa(F).includes("userSettings")
        ? yd("userSettings", F)?.permissions?.defaultMode
        : void 0,
    We = V && _e !== void 0 && (_e !== "plan" || (Ce !== void 0 && Ce !== "bypassPermissions")),
    rt = [
      ...me,
      ...(We ? [["permissions", "defaultMode"]] : []),
      ...(V ? xx.filter((ye) => Tt(q, ye) !== void 0) : []),
    ];
  if (Y.length === 0 && rt.length === 0) return M;
  for (let ye of rt) nn(q, ye, void 0);
  if (ue && l() !== "macos" && ae.length > 0)
    nn(
      q,
      ["sandbox", "filesystem", "allowRead"],
      c([...ee, ...ae.map((ye) => (/\/\*\*\/*$/.test(ye) ? ye : `${ye.trimStart() || `./${ye}`}/**`))]),
    );
  let Ge = zO(fo(f, F) ?? f, c(rt.map((ye) => ye.join("."))));
  if (Ge.length > 0)
    t(
      `Ignoring ${Ge.join(", ")} in ${f === "localSettings" ? ".claude/settings.local.json" : ".claude/settings.json"}: this session does not trust the folder, so these values in that file are not read. To use such a value, set it in user or managed settings.`,
      { level: "warn" },
    );
  if (Y.length > 0) FO("keys");
  return q;
}
function yA(f, M) {
  if (M.store.userEnvAtFirstRead === void 0 && M.keepsUserEnvAsFirstRead?.() === !0) {
    let F = f === null ? Qx("userSettings", M) : f.env;
    M.store.userEnvAtFirstRead = { env: ct(F) ? void 0 : { ...F } };
  }
}
var Hx = new Set([
  "EIO",
  "ENOMEM",
  "ESTALE",
  "ETIMEDOUT",
  "ENOTCONN",
  "ECONNABORTED",
  "EHOSTDOWN",
  "EREMOTEIO",
]);
function OA(f, M) {
  if (
    !f.some(
      (F) => F.errorClass === "unreadable" && F.errno !== void 0 && (jO(F.errno) || Hx.has(F.errno)),
    )
  )
    yA(null, M);
}
function Fx(f, M, F) {
  if (f !== "userSettings") return M;
  yA(M, F);
  let W = F.store.userEnvAtFirstRead;
  if (W === void 0 || tf(W.env, M.env)) return M;
  let K = M.env ?? null;
  if (W.said === void 0 || !tf(W.said ?? void 0, M.env))
    ((W.said = K),
      t(
        `Not applying a change to the env block of ${fo(f, F) ?? "the user settings file"}: a session on a self-hosted runner keeps the env block that it read when it started, because the session's own commands can write this file. The file's other settings apply. To set variables, edit settings.json in the runner host's config directory and restart the runner.`,
        { level: "warn" },
      ));
  return W.env === void 0 ? Zt(M, "env") : { ...M, env: { ...W.env } };
}
var zx = [
  "model",
  "fallbackModel",
  "availableModels",
  "enforceAvailableModels",
  "modelOverrides",
  "modelPicker",
  "fastMode",
];
function Bx(f, M, F) {
  if (F.readsModelChoiceKeysFrom?.(f) ?? !0) return M;
  let W = { ...M };
  for (let K of zx) delete W[K];
  return W;
}
function ca(f, M, F) {
  if (f === "userSettings" && F.ignoresUserSettingsFile?.() === !0) return {};
  let W = jx(f, Bx(f, Ux(f, Fx(f, M, F), F), F), F);
  return (f === "userSettings" || f === "policySettings") &&
    QO(W) &&
    !F.ignoresModeOutsidePermissions?.()
    ? { ...Zt(W, "defaultMode"), permissions: { ...W.permissions, defaultMode: "default" } }
    : W;
}
function jx(f, M, F) {
  let W = fd.some((q) => M[q] !== void 0);
  if (!W && f !== "policySettings") return M;
  let K = F.credentialHelperKeysFrom(f);
  if (K === "as_read") return M;
  if (K === "no_provider_credential") {
    let q = { ...M };
    for (let ee of pd) delete q[ee];
    return q;
  }
  let V = f === "policySettings" && K === "machine_admin" ? Gx(F) : {};
  if (!W && Object.keys(V).length === 0) return M;
  let Y = { ...M };
  for (let q of fd) delete Y[q];
  return Object.assign(Y, V);
}
function Gx(f) {
  let M = Ef(f),
    F = {};
  for (let W of fd) {
    let K = M?.[W];
    if (K !== void 0) F[W] = K;
  }
  return F;
}
function Ef(f) {
  let M = Od(f),
    F = Ar(M);
  return F.composes === "tier" ? F.helper : Jo(M).admin;
}
function $x(f) {
  return { ...f, store: new Te(), remote: () => null, remoteHeldOutsideOrgPin: void 0 };
}
function Od(f) {
  let M = f.helperArmedFromRemote?.() === !1 && f.helperArmedFromUserWritableBase?.() === !1;
  return {
    ...f,
    store: new Te(),
    remote: () => null,
    helper: M ? f.helper : () => null,
    ...(f.mdm?.().userWritable === !0 && { mdm: () => ({ settings: {}, errors: [] }) }),
  };
}
function RA(f) {
  return (
    f.helperArmedFromUserWritableBase?.() !== !1 ||
    (f.helperMergesOutput?.() === !0 && f.mdm?.().userWritable === !0)
  );
}
function UR(f, M) {
  if (M.store.policy.machineLoginPins === void 0) {
    let K = Ef(M);
    M.store.policy.machineLoginPins = {
      value: { forceLoginOrgUUID: K?.forceLoginOrgUUID, forceLoginMethod: K?.forceLoginMethod },
    };
  }
  let { forceLoginOrgUUID: F, forceLoginMethod: W } = M.store.policy.machineLoginPins.value;
  if (F !== void 0) f.forceLoginOrgUUID = F;
  if (W === "claudeai" || W === "console") f.forceLoginMethod = W;
}
function AA(f) {
  try {
    let M = f;
    if (M === void 0) return !0;
    if (M.length === 0) return !1;
    let F = l();
    return M.includes(F);
  } catch (M) {
    return (t(`Failed to check enabledPlatforms: ${M}`), !0);
  }
}
var CA = [
    "permissions.deny",
    "permissions.ask",
    "deniedModels",
    "blockedMarketplaces",
    ...cr.map((f) => `autoMode.${f}`),
  ],
  bA = [
    ["model"],
    ["fallbackModel"],
    ["advisorModel"],
    ["modelOverrides"],
    ["modelPricing"],
    ["modelPicker"],
    ["processWrapper"],
    ["sandbox", "credentials", "files"],
    ["sandbox", "credentials", "envVars"],
    ["sandbox", "credentials", "awsPairs"],
    ["availableModels"],
    ["requiredMinimumVersion"],
    ["requiredMaximumVersion"],
    ["strictKnownMarketplaces"],
    ["allowedMarketplaces"],
    ["allowedChannelPlugins"],
    ["permissions", "deny"],
    ["permissions", "ask"],
    ["deniedModels"],
    ["blockedMarketplaces"],
    ["disabledMcpjsonServers"],
    ["sandbox", "filesystem", "deny"],
    ["sandbox", "filesystem", "denyRead"],
    ["sandbox", "filesystem", "denyWrite"],
    ["sandbox", "network", "deniedDomains"],
    ...co.map((f) => ["sandbox", "network", f]),
    ...cr.map((f) => ["autoMode", f]),
    ["permissions", "allow"],
    ["permissions", "defaultMode"],
    ["agent"],
    ["allowedMcpServers"],
    ["skillOverrides"],
    ["lockedEffortLevel"],
    ["sandbox", "filesystem", "allowRead"],
    ["hooks"],
    ["allowedHttpHookUrls"],
    ["httpHookAllowedEnvVars"],
    ["managedMcpServers"],
    ["extraKnownMarketplaces"],
    ["additionalMarketplaces"],
    ["enabledPlugins"],
    ["pluginConfigs"],
    ["pluginTrustMessage"],
    ["pluginSuggestionMarketplaces"],
    ["pluginRedirects"],
    ["claudeMd"],
    ["statusLine"],
    ["subagentStatusLine"],
    ["cleanupPeriodDays"],
    ["desktopSessionCleanupPeriodDays"],
  ],
  Wx = [
    ...CA,
    "permissions.allow",
    "disabledMcpjsonServers",
    "sandbox.filesystem.deny",
    "sandbox.filesystem.denyRead",
    "sandbox.filesystem.denyWrite",
    "sandbox.network.deniedDomains",
    ...co.map((f) => `sandbox.network.${f}`),
  ],
  Kx = [
    ...GS,
    "permissions.defaultMode",
    "agent",
    "allowedMcpServers",
    "lockedEffortLevel",
    "statusLine",
    "subagentStatusLine",
  ],
  Vx = /^(?:mcp__|Skill\(\/?mcp__|(?:List|Read|Refresh)Mcp)/;
function TA(f) {
  if (f.store.policy.machineBeneathPolicyOnly === void 0) {
    let M = Ef(f),
      F = M === null ? null : DO(M);
    if (F !== M && !f.isToldOnly)
      t(
        `Managed settings: Left out the "!" rules among this computer's ask and deny rules, under the organization's settings`,
        { level: "warn" },
      );
    let W = AA(Tt(F, ["sandbox", "enabledPlatforms"])),
      K = {};
    for (let V of bA) {
      let Y = W || V[0] !== "sandbox" || V[1] === "credentials" ? Tt(F, V) : void 0;
      if (Y !== void 0) nn(K, V, Y);
    }
    if (M === null && Object.keys(f.parentManaged ?? {}).length === 0) {
      let V = f.hkcu?.().settings;
      for (let Y of Sa) if (V?.[Y] !== void 0) K[Y] = V[Y];
    }
    f.store.policy.machineBeneathPolicyOnly = { kept: K, env: Yx(f) };
  }
  return f.store.policy.machineBeneathPolicyOnly;
}
function Yx(f) {
  return Rd({ ...Od(f), helper: () => null, hkcu: void 0, parentManaged: null }).settings?.env;
}
function HR(f) {
  let M = f?.forceLoginOrgUUID;
  return M === void 0
    ? void 0
    : [M]
        .flat()
        .filter((F) => typeof F === "string")
        .map((F) => F.toLowerCase());
}
function Jx(f) {
  let M = Od(f),
    F = Ar(M);
  if (F.composes === "tier") return [F.helper];
  return Jo(M).tiers.filter((W) => W !== null);
}
var PA = [
  ...fd,
  "forceLoginOrgUUID",
  ...[],
  "forceLoginMethod",
  "forceLoginGatewayUrl",
  "gatewayInternalNetworks",
  "inferenceIdpOidc",
  "allowNestedModelAccessUnderForceLogin",
  "parentSettingsBehavior",
  "env",
  "modelPicker",
  ...mf,
  ...xo,
  "modelCatalogUrl",
  "modelCatalogPublicKey",
];
function IA(f) {
  return Xg.some((M) => f.startsWith(M)) || mc.includes(f);
}
function Xx(f, M, F, W = 0) {
  let K = new Map(),
    V = new Map(),
    Y = !1;
  for (let [q, ee] of f.entries()) {
    let ae = new Set(),
      ue = M?.[q] === !0;
    for (let [me, _e] of Object.entries(ee ?? {})) {
      let Ce = me.toUpperCase();
      if (Jg(Ce, _e)) continue;
      let We = IA(Ce);
      if (We && _e.trim() === "") continue;
      if (We && Y) continue;
      if (We && q > W && M?.[q] === !0) continue;
      let rt = K.get(Ce);
      if (rt !== void 0) {
        if (ae.has(Ce)) V.set(me, _e);
        else if (!V.has(me)) V.set(me, rt);
        continue;
      }
      if (q > W && F?.[q]?.has(Ce)) continue;
      if ((V.set(me, _e), ae.add(Ce), K.set(Ce, _e), We)) ue = !0;
    }
    if (ue) Y = !0;
  }
  return Object.fromEntries(V);
}
var Zx = "CLAUDE_CODE_DISABLE_ADMIN_ENV_UNION";
function FR(f) {
  if (!f) return;
  let M = {};
  for (let [F, W] of Object.entries(f)) if (F.toUpperCase() !== Zx) M[F] = W;
  return M;
}
function tf(f, M) {
  let F = Object.entries(f ?? {}),
    W = M ?? {};
  return F.length === Object.keys(W).length && F.every(([K, V]) => W[K] === V);
}
function zR(f, M) {
  if (M === f.store.parentLeftOutReason) return;
  if (((f.store.parentLeftOutReason = M), M !== null && !f.isToldOnly))
    t(`--managed-settings left out of the policy tier: ${M}`, { level: "warn" });
}
function Rd(f, M) {
  let F = Ar(f),
    W = (f.helperWarnings?.() ?? []).filter((dt) => !Or(dt.path)),
    K = Object.keys(f.parentManaged ?? {}).length > 0;
  if (F.composes === "tier") {
    zR(f, K ? "a policy helper supplies that tier (parentSettingsBehavior does not apply to it)" : null);
    let dt = dA(f, F.helper);
    ((f.store.lastPolicyEnvComposition = null), (f.store.lastLowerSourceLockNotices = []));
    let Nt = RA(f),
      Bt = mA(f, M) ? Zt(dt, Sa) : f.hostManagedProvider || Nt ? { ...dt } : dt;
    if (f.hostManagedProvider) id(Bt);
    if (Nt) UR(Bt, f);
    ((f.store.policy.pairedModelOverrides = {
      value: f.hostManagedProvider && dt.availableModels !== void 0 ? dt.modelOverrides : void 0,
    }),
      (f.store.policy.deniedModelsOverrides = {
        value: f.hostManagedProvider ? dt.modelOverrides : void 0,
      }));
    let qt = (f.store.policy.helperBaseStatusNotices ??= [
      ...(f.helperMergesOutput?.() === !0 ? pA(f).errors.filter((sn) => !sn.statusOnly) : []),
      ...Jo(f).errors.filter((sn) => sn.statusOnly),
    ]);
    return { settings: Bt, errors: [...qt, ...W] };
  }
  let {
      tiers: V,
      tierSources: Y,
      admin: q,
      parentSlice: ee,
      hostFeatureOverlay: ae,
      hostModelOverlay: ue,
      errors: me,
      present: _e,
      snapshotFirst: Ce,
      parentIncluded: We,
      heldInTheHostsPlace: rt,
      policyOnlyLeads: Ge,
      fileNotHeld: ye,
    } = Jo(f, M),
    Re = null;
  if (K && !We)
    Re = "an administrator's managed settings apply and do not set parentSettingsBehavior to 'merge'";
  else if (K && !ee && !ae && !ue)
    Re =
      "nothing shuts it out, yet none of its keys was kept (unreadable, no restriction, or already set by an administrator)";
  if ((zR(f, Re), me.push(...W), !q && !ee)) {
    ((f.store.lastPolicyEnvComposition = null),
      (f.store.lastLowerSourceLockNotices = []),
      (f.store.policy.pairedModelOverrides = { value: void 0 }),
      (f.store.policy.deniedModelsOverrides = { value: void 0 }));
    let dt = f.hkcu?.();
    if (dt && Object.keys(dt.settings).length > 0) {
      let Nt = f.hostManagedProvider || ae ? { ...dt.settings, ...ae } : dt.settings;
      if (f.hostManagedProvider) {
        if ((id(Nt), ue)) LR(Nt, ue);
      }
      return { settings: Nt, errors: [...me, ...dt.errors] };
    }
    if (ue) return { settings: { ...ue }, errors: [...me, ...(dt?.errors ?? [])] };
    return { settings: null, errors: [...me, ...(dt?.errors ?? [])] };
  }
  let Ye = Nn({}, ee ?? {}, Zt(q ?? {}, rt), po);
  if (ee?.availableModelsMatch === "exact") Ye.availableModelsMatch = "exact";
  if (ee?.allowManagedHooksOnly === !0) Ye.allowManagedHooksOnly = !0;
  if (ee?.disableSkillShellExecution === !0) Ye.disableSkillShellExecution = !0;
  if (ee?.disableWindowsBashCommandSplit === !0) Ye.disableWindowsBashCommandSplit = !0;
  for (let dt of pf) if (ee?.[dt] === !0) Ye[dt] = !0;
  for (let dt of ff) if (ee?.[dt] === !1) Ye[dt] = !1;
  if (V.some((dt) => dt.forceRemoteSettingsRefresh === !0)) Ye.forceRemoteSettingsRefresh = !0;
  let et = SA(
      { tiers: V, tierSources: Y, fileNotHeld: ye },
      { remoteVerified: !1, mdmUserWritable: f.mdm?.().userWritable === !0 },
    ),
    Ht = !ed(Ye) && et.some(({ tier: dt }) => ed(dt)),
    _t = !la(Ye) && et.some(({ tier: dt }) => la(dt)),
    Lt = {
      remote: !0,
      hklm: l() !== "windows",
      plist: ad(),
      file: ad() || f.outsideAnthropicContainer !== !0 || l() === "wsl",
    },
    Gt = Bp.isOn && Ht,
    $t = Bp.isOn && _t && et.some(({ tier: dt, source: Nt }) => !Lt[Nt] && la(dt));
  if (Gt || $t)
    Ye.permissions = {
      ...Ye.permissions,
      ...(Gt && { disableBypassPermissionsMode: "disable" }),
      ...($t && { disableAutoMode: "disable" }),
    };
  if (Y.includes("remote") || f.mdm?.().userWritable === !0) UR(Ye, f);
  let jt = m.CLAUDE_CODE_DISABLE_ADMIN_ENV_UNION === !0 && !Ge && !f.isToldOnly,
    De = Ye.env;
  if (!jt) {
    let dt = V;
    if (Ge) {
      let Ft = TA(f).env,
        on = new Set(
          Object.entries(Ft ?? {})
            .filter(([, Ln]) => Ln.trim() !== "")
            .map(([Ln]) => Ln.toUpperCase()),
        ),
        Dt = jS(V[0]?.env ?? {}, Ft),
        $n = Object.entries(V[0]?.env ?? {})
          .filter(([Ln]) => {
            let An = Ln.toUpperCase();
            return !((BS.includes(An) && on.has(An)) || Dt.dropped.includes(An));
          })
          .concat(Dt.cleared.map((Ln) => [Ln, ""])),
        [Do, bs] = Ey($n, ([Ln, An]) => mc.includes(Ln.toUpperCase()) && ie(An));
      dt = [
        { ...V[0], env: Object.fromEntries(bs.some(([Ln]) => IA(Ln.toUpperCase())) ? $n : bs) },
        { env: { ...Ft, ...Object.fromEntries(Do) } },
      ];
    }
    let [Nt] =
        Y[0] === "remote" &&
        !Ce &&
        !Ge &&
        !f.hostManagedProvider &&
        f.keepsMachineCloudProvider?.(V[0]) === !0
          ? Jo(Od(f)).tierSources
          : [],
      Bt = Nt && V[Y.indexOf(Nt)],
      qt = Kr.filter((Ft) =>
        Object.entries(Bt?.env ?? {}).some(([on, Dt]) => on.toUpperCase() === Ft && u(Dt)),
      ),
      sn = pd.filter((Ft) => qt.some((on) => za[Ft].includes(on))),
      an = Bt && !f.remote ? Zl()?.env : null,
      kn =
        sn.some((Ft) => V[0]?.[Ft]?.trim()) ||
        Object.entries({ ...(e(an) && an), ...V[0]?.env }).some(([Ft, on]) => {
          let Dt = Ft.toUpperCase(),
            $n = Kr.find((Do) => Do === Dt);
          return $n
            ? u(mr(on)) !== qt.includes($n)
            : (sn.includes("awsAuthRefresh") &&
                /^AWS_ENDPOINT_URL(?:$|_(?:STS|SSO|BEDROCK))/.test(Dt)) ||
                sn.some((Do) => za[Do].includes(Dt));
        })
          ? []
          : sn.filter((Ft) => Bt?.[Ft]?.trim());
    Object.assign(Ye, Pn(Bt ?? {}, kn));
    let hn = Xx(
      dt.map((Ft) => Ft.env),
      dt.map((Ft) => (Ft.otelHeadersHelper ?? "").trim() !== ""),
      dt.map((Ft) => {
        let on = new Set();
        for (let Dt of pd) {
          let $n = Ft[Dt];
          if (typeof $n === "string" && $n.trim() !== "" && !(Ft === Bt && kn.includes(Dt)))
            for (let Do of za[Dt]) on.add(Do);
        }
        return on.size > 0 ? on : void 0;
      }),
      Ce || Ge ? 1 : 0,
    );
    if (Object.keys(hn).length > 0) Ye.env = hn;
    else delete Ye.env;
  }
  if (Ye.env) {
    let dt = FR(Ye.env);
    if (dt && Object.keys(dt).length > 0) Ye.env = dt;
    else delete Ye.env;
  }
  let be = sg();
  if (f.hostManagedProvider) {
    if ((id(Ye, be), ue)) LR(Ye, ue);
  }
  let Qe = { env: FR(De) };
  if (f.hostManagedProvider) id(Qe, be);
  let gt = !jt && !tf(Ye.env, Qe.env);
  ((f.store.lastPolicyEnvComposition = {
    unionOptedOut: jt,
    unionChangedEnv: gt,
    remoteTierPresent: _e.remote,
    mdmTierPresent: _e.mdm,
    fileTierPresent: _e.file,
    adminTierCount: V.length,
    tiersWithEnv: Oe(V, (dt) => Object.keys(dt.env ?? {}).length > 0),
    bypassLockShadowed: Ht,
    autoModeLockShadowed: _t,
  }),
    (f.store.policy.pairedModelOverrides = {
      value:
        f.hostManagedProvider &&
        q?.availableModels !== void 0 &&
        q.modelOverrides !== void 0 &&
        ue?.availableModels === void 0
          ? q.modelOverrides
          : void 0,
    }),
    (f.store.policy.deniedModelsOverrides = {
      value: f.hostManagedProvider ? q?.modelOverrides : void 0,
    }));
  for (let { source: dt, keys: Nt } of kx(V, Y, Ye)) {
    let [Bt] = Nt;
    if (Bt === void 0) continue;
    let qt = uo[dt];
    me.push({ file: qt, path: Bt, message: vR(Nt, qt, !0), severity: "warning", statusOnly: !0 });
  }
  let [xt] = Y;
  return (
    (f.store.lastLowerSourceLockNotices =
      xt === void 0
        ? []
        : et.flatMap(({ tier: dt, source: Nt }) => {
            let Bt = uo[Nt],
              qt = [
                ...(Ht && ed(dt)
                  ? [
                      {
                        path: "disableBypassPermissionsMode",
                        key: "permissions.disableBypassPermissionsMode",
                        mode: "bypass permissions mode",
                        isApplied: Gt,
                      },
                    ]
                  : []),
                ...(_t && la(dt)
                  ? [
                      {
                        path: "disableAutoMode",
                        key:
                          dt.disableAutoMode === "disable"
                            ? "disableAutoMode"
                            : "permissions.disableAutoMode",
                        mode: "auto mode",
                        isApplied: $t && !Lt[Nt],
                      },
                    ]
                  : []),
              ],
              sn = qt.filter(({ isApplied: Ft }) => Ft),
              an = qt.filter(({ isApplied: Ft }) => !Ft),
              [dn] = sn,
              [kn] = an,
              hn = sn.length === 1;
            return [
              ...(dn
                ? [
                    {
                      path: dn.path,
                      message: `${sn.map(({ key: Ft }) => `"${Ft}"`).join(" and ")} in ${Bt} ${hn ? "turns" : "turn"} ${sn.map(({ mode: Ft }) => Ft).join(" and ")} off.`,
                      detail: `${hn ? "This key applies" : "These keys apply"} even with ${uo[xt]} in use. To allow ${hn ? "the mode" : "the modes"}, an administrator removes ${hn ? "the key" : "the keys"} from each source that sets ${hn ? "it" : "them"}.`,
                    },
                  ]
                : []),
              ...(kn
                ? [
                    {
                      path: kn.path,
                      ...(F.composes === "remoteSlot"
                        ? {
                            message: vR(
                              an.map(({ key: Ft }) => Ft),
                              Bt,
                              !1,
                            ),
                          }
                        : {
                            message: `${an.map(({ key: Ft }) => `"${Ft}"`).join(" and ")} in ${Bt} ${an.length === 1 ? "is" : "are"} not applied.`,
                            detail: `An administrator can set ${an.length === 1 ? "this key" : "these keys"} in ${uo[xt]}, the source in use.`,
                          }),
                    },
                  ]
                : []),
            ].map((Ft) => ({ file: Bt, ...Ft, severity: "warning", statusOnly: !0 }));
          })),
    { settings: Ye, errors: me }
  );
}
function wA(f, M) {
  return pR(f, () => {
    if (M.store.resolvingPolicyForLegacyLocalSettings) return;
    let { mergedSettings: F } = M.store;
    M.store.resolvingPolicyForLegacyLocalSettings = !0;
    try {
      return QR(M);
    } finally {
      if (((M.store.resolvingPolicyForLegacyLocalSettings = !1), M.store.mergedSettings !== F))
        M.store.mergedSettings = null;
    }
  });
}
function qx(
  f,
  M,
  {
    includeLegacyLocalSettings: F = !0,
    keepUnreadableFileSettings: W = !1,
    applyPolicyToLegacyLocalSettings: K = !1,
  } = {},
) {
  if (f === "policySettings") return Rd(M).settings;
  let V = W ? ld : rs,
    Y = fo(f, M),
    { settings: q } = Y
      ? V(Y, M.store, f === "flagSettings" ? M.flagExpectedContent : void 0)
      : { settings: null };
  if (f === "flagSettings") {
    let { settings: ee } = sf(M);
    if (ee) return Nn(q || {}, ee, po);
  }
  if (f === "localSettings" && F) {
    let ee = Sd(M);
    if (ee) {
      let { settings: ae } = V(ee, M.store);
      if (ae)
        return (M.onLegacyLocalSettingsRead?.("per_source"), Qp(Nn(K ? wA(ae, M) : ae, q || {}, po), M));
    }
    return Qp(q, M);
  }
  return F ? ZR(f, q, M) : q;
}
function Qx(f, M) {
  if (M.store.repoTierFreeze.tier(f) !== void 0) return {};
  if (f === "userSettings" && M.ignoresUserSettingsFile?.() === !0) return {};
  let F = M.store.userEnvAtFirstRead;
  if (f === "userSettings" && F !== void 0) return yd(f, M) === null ? (qp(F).privacyOptOuts ?? {}) : {};
  let [W, K] = [fo(f, M), f === "localSettings" ? Sd(M) : void 0].map((q) =>
      q === void 0 ? void 0 : rs(q, M.store),
    ),
    V = W?.settings?.env ?? {},
    Y = Object.fromEntries([...hd(f, M), K].flatMap((q) => Object.entries(q?.privacyOptOuts ?? {})));
  return { ...Z(Y, (q, ee) => Object.hasOwn(V, ee)), ...W?.privacyOptOuts };
}
function eM(f, M) {
  let F = M.store.repoTierFreeze.tier(f);
  if (F !== void 0) return [...F.errors];
  let W = [],
    K = fo(f, M);
  if (K) W.push(...rs(K, M.store, f === "flagSettings" ? M.flagExpectedContent : void 0).errors);
  if (f === "flagSettings") W.push(...sf(M).errors);
  if (f === "localSettings") {
    let V = Sd(M);
    if (V) W.push(...rs(V, M.store).errors);
  }
  return (W.push(...hd(f, M).flatMap((V) => V.errors)), W);
}
function tM(f, M) {
  return { ...f, ...M };
}
function Ad(f, M, F, W) {
  return F === "filesystem" && e(f) && e(M) && (f.ask || M.ask)
    ? { ...Nn({}, f, M, W), ask: Oi([f, M]) }
    : void 0;
}
function po(f, M, F) {
  if (F === "modelPicker" && M !== void 0) return nM(M);
  if (e(f) && "settingsFolder" in f && e(M) && Dx.some((V) => V === F))
    return { ...Zt(f, "settingsFolder"), ...M };
  let W = Ad(f, M, F, po);
  if (W) return W;
  if (Array.isArray(f) && Array.isArray(M)) {
    if (F === "fallbackModel") return M;
    return c([...f, ...M]);
  }
  let K = F === void 0 ? void 0 : Qr(F);
  if (
    (F === "managedMcpServers" || (K !== void 0 && K.from !== "managed" && K.merge === "by_entry")) &&
    e(f) &&
    e(M)
  )
    return tM(f, M);
  return;
}
function nM(f) {
  if (!e(f)) return f;
  let M = f.options;
  return { ...f, ...(Array.isArray(M) && { options: M.map((F) => (e(F) ? { ...F } : F)) }) };
}
function Xp(f, M, F) {
  let W = { ...f },
    K = { ...F };
  for (let V of Object.keys(F)) {
    let Y = Qr(V);
    if (!jp(M, V) || F[V] === void 0 || (Object.hasOwn(W, V) && nd(V, f, M, F))) delete K[V];
    else if (
      Y !== void 0 &&
      Y.from !== "managed" &&
      (Y.merge === "whole" || (Y.managedStandsAlone === !0 && M === "policySettings"))
    )
      delete W[V];
  }
  if (K.sandbox) {
    let V = td(M, K.sandbox);
    if (V === void 0) delete K.sandbox;
    else K.sandbox = V;
  }
  return Nn(W, K, po);
}
function oM(f, M) {
  if (M)
    for (let [W, K] of Object.entries(M)) {
      let V = Qr(W);
      if (K !== void 0 && V !== void 0 && V.from !== "managed" && V.managedStandsAlone === !0)
        f[W] = oe(K);
    }
  let F = M?.deniedModels;
  if (F !== void 0) f.deniedModels = [...F];
  else delete f.deniedModels;
}
function rM(f) {
  if (f.store.isLoadingFromDisk) return { settings: {}, errors: [] };
  Fi();
  let M = Date.now();
  (na("info", "settings_load_started"), (f.store.isLoadingFromDisk = !0));
  try {
    let F = f.store.pluginBase,
      W = {};
    if (F) W = Nn(W, F, po);
    W = Nn(W, f.store.userBase, po);
    let K = [],
      V = new Set(),
      Y = new Set(),
      q = (Re) => {
        for (let Ye of Re) {
          let et = `${Ye.file}:${Ye.path}:${Ye.message}`;
          if (!V.has(et)) (V.add(et), K.push(Ye));
        }
      },
      ee = [],
      ae = [Co()];
    if (l() === "wsl" && f.wslInherits?.()) ae.push(Qn);
    let ue = new Set(ae.map((Re) => mn(Un(Re, "managed-settings.json")))),
      me = new Set(ae.map((Re) => mn(Un(Re, "managed-settings.d")))),
      _e = (Re) => {
        let Ye = mn(Re);
        return ue.has(Ye) || me.has(ai(Ye));
      },
      Ce = (Re, Ye, et) => {
        if (et?.channelLabel !== !0 && _e(Re)) return;
        if (Hp.some(({ list: Ht }) => Fp(Ye, Ht).length > 0)) ee.push({ file: Re, settings: Ye });
      },
      We = null;
    for (let Re of fa(f)) {
      let Ye = [];
      if (Re === "policySettings") {
        let { settings: _t, errors: Lt } = Rd(f);
        if (((We = _t), q(mx(_t)), q(_x(_t)), _t)) W = Xp(W, Re, ca(Re, _t, f));
        q(Lt);
        continue;
      }
      let et = f.store.repoTierFreeze.tier(Re);
      if (et !== void 0) {
        let _t = fo(Re, f);
        if (_t) Y.add(mn(_t));
        if ((q([...et.errors]), et.settings)) W = Xp(W, Re, et.settings);
        continue;
      }
      if (Re === "localSettings") {
        let _t = Sd(f);
        if (_t && !Y.has(mn(_t))) {
          Y.add(mn(_t));
          let { settings: Lt, errors: Gt } = ld(_t, f.store);
          if ((q(Gt), Lt))
            (f.onLegacyLocalSettingsRead?.("cascade"), Ce(_t, Lt), Ye.push(ca(Re, wA(Lt, f), f)));
        }
      }
      for (let _t of rx(Re, f)) {
        let Lt;
        try {
          Lt = Yt(a(), _t).absentAt === void 0;
        } catch {
          Lt = !0;
        }
        if (Lt) {
          let Gt = ix(_t);
          (q([Gt]), t(`Settings: ${Gt.message}`));
        }
      }
      let Ht = fo(Re, f);
      if (Ht) {
        let _t = mn(Ht),
          Lt = Re === "flagSettings" && f.flagExpectedContent !== void 0;
        if (!Y.has(_t) || Lt) {
          Y.add(_t);
          let { settings: Gt, errors: $t } = ld(
              Ht,
              f.store,
              Re === "flagSettings" ? f.flagExpectedContent : void 0,
            ),
            jt = ZR(Re, Gt, f);
          for (let De of hd(Re, f)) (q(De.errors), Ce(De.path, De.settings ?? {}));
          if ((q($t), jt)) {
            if (Re === "flagSettings" && f.flagInlineJson === !0) Ce(Ls, jt, { channelLabel: !0 });
            else Ce(Ht, Gt ?? {});
            Ye.push(ca(Re, jt, f));
          } else if (Re === "userSettings") OA($t, f);
        }
      }
      if (Re === "flagSettings") {
        let { settings: _t, errors: Lt } = sf(f);
        if ((q(Lt), _t)) (Ce("SDK inline settings", _t, { channelLabel: !0 }), Ye.push(ca(Re, _t, f)));
      }
      if (Ye.length > 0)
        W = Xp(
          W,
          Re,
          Ye.reduce((_t, Lt) => Nn({}, _t, Lt, po)),
        );
      if (Re === "localSettings") W = Qp(W, f) ?? W;
    }
    oM(W, We);
    let rt = Ix(f, We, "cleanupPeriodDays"),
      Ge = W.cleanupPeriodDays ?? gy,
      ye = W.cleanupPeriodDays === void 0 && !fa(f).includes("userSettings");
    if (rt !== void 0 && !ye && Ep(Ge, rt) !== Ge) W.cleanupPeriodDays = rt;
    if (ee.length > 0) {
      let Re = QR(f);
      for (let { lock: Ye, list: et, entries: Ht } of Hp) {
        if (!hr(Ye, Re)) continue;
        for (let { file: _t, settings: Lt } of ee) {
          let Gt = Fp(Lt, et);
          if (Gt.length > 0)
            q([
              {
                file: _t,
                path: et,
                severity: "warning",
                statusOnly: !0,
                message: `${et} is ignored — managed settings set ${Ye.slice(Ye.lastIndexOf(".") + 1)}, so only ${Ht} from managed settings are honored. The ${Gt.length === 1 ? "entry" : `${Gt.length} entries`} in ${_t} will NOT apply (see https://code.claude.com/docs/en/settings#sandbox-settings).`,
              },
            ]);
        }
      }
    }
    return (
      na("info", "settings_load_completed", {
        duration_ms: Date.now() - M,
        source_count: Y.size,
        error_count: K.length,
      }),
      (f.store.hookedMerge.computed = W),
      iR({ settings: W, errors: K }, f.store.hookedMerge.answers)
    );
  } catch (F) {
    throw ((f.store.mergedSettings = null), F);
  } finally {
    f.store.isLoadingFromDisk = !1;
  }
}
function sM(f) {
  let M = f.store.mergedSettings;
  if (M !== null) return M;
  let F = rM(f);
  return ((f.store.mergedSettings = F), F);
}
function iM(f) {
  let { settings: M } = sM(f);
  return M || {};
}
function NA(f) {
  f.store.invalidateAll();
  let M = [];
  for (let F of fa(f)) {
    let W = yd(F, f);
    if (W && Object.keys(W).length > 0) M.push({ source: F, settings: W });
  }
  return { effective: iM(f), sources: M };
}
function kA(f, M) {
  return oR(
    String(f),
    fa(M).map((F) => ({ source: F, settings: yd(F, M) })),
  );
}
var MA = Object.freeze({ settings: {}, errors: [], loadState: "absent" }),
  Rs = Object.freeze({ settings: {}, errors: [] });
class UA {
  mdm = null;
  unvouchedPlistHasGoverned = !1;
  hkcu = null;
  wslInherits = !1;
  whereAsked = void 0;
  readOutcomes = null;
  unansweredReadsInARow = 0;
  lastAnswered = null;
  seatedWithNoAnswer = void 0;
  heldSince = void 0;
  loadPromise = null;
  sdkReread = { lastReadAt: 0, lastOutcomes: null, inFlight: void 0, lossSeen: "" };
  reread = { failedFor: void 0, failedAt: 0, inFlight: void 0, startedAt: 0 };
  startLoad(f, M) {
    if (this.loadPromise) return;
    this.loadPromise = (async () => {
      let F = Date.now(),
        K = await ($h() ?? Gl(!1, M)),
        { mdm: V, hkcu: Y, wslInherits: q, whereAsked: ee } = await bd(K, f);
      (this.replace(V, Y, q, ee, K.outcomes), (this.readOutcomes = K.outcomes));
      let ae = Date.now() - F;
      t(`MDM settings load completed in ${ae}ms`);
      try {
        X("tengu_managed_settings_os_read", wM(K, ae));
      } catch {}
      let ue = di();
      if (Object.keys(ue.settings).length > 0) {
        t(`MDM settings found: ${Object.keys(ue.settings).join(", ")}`);
        try {
          na("info", "mdm_settings_loaded", {
            duration_ms: ae,
            key_count: Object.keys(V.settings).length,
            error_count: V.errors.length,
          });
        } catch {}
      }
    })();
  }
  replace(f, M, F, W, K) {
    if (
      ((this.mdm = f),
      (this.unvouchedPlistHasGoverned ||=
        f.plist !== void 0 && ((f.plist !== qs.label && f.matchesDevicePlist !== !0) || NM())),
      (this.hkcu = M),
      (this.wslInherits = F),
      (this.whereAsked = W),
      (this.sdkReread.lossSeen = ""),
      K === void 0)
    )
      return;
    ((this.sdkReread.lastReadAt = Date.now()), (this.sdkReread.lastOutcomes = K));
    let V = { mdm: f, hkcu: M, wslInherits: F, whereAsked: W };
    if (
      (K.hklm === null || K.hklm.answered) &&
      !Td(V).mdm.errors.some(
        (q) => q.errorClass === "unreadable" && q.errno === void 0 && q.userWritable !== !0,
      )
    )
      ((this.unansweredReadsInARow = 0), (this.lastAnswered = V), (this.seatedWithNoAnswer = void 0));
    else (this.unansweredReadsInARow++, (this.seatedWithNoAnswer = f));
  }
  reset() {
    ((this.mdm = null),
      (this.unvouchedPlistHasGoverned = !1),
      (this.hkcu = null),
      (this.wslInherits = !1),
      (this.whereAsked = void 0),
      (this.readOutcomes = null),
      (this.unansweredReadsInARow = 0),
      (this.lastAnswered = null),
      (this.seatedWithNoAnswer = void 0),
      (this.heldSince = void 0),
      (this.loadPromise = null),
      (this.sdkReread = { lastReadAt: 0, lastOutcomes: null, inFlight: void 0, lossSeen: "" }),
      (this.reread = { failedFor: void 0, failedAt: 0, inFlight: void 0, startedAt: 0 }));
  }
}
var DA = "@builtin",
  cM = ["prependPlugins", "appendPlugins"];
function uM(f) {
  return typeof f === "object" && f !== null && !Array.isArray(f);
}
var pM = new d(() => new UA());
function ci() {
  return pM.of(B().host);
}
function fM(f, M) {
  ci().startLoad(f, M);
}
async function gM(f) {
  let M = ci();
  if (!M.loadPromise) fM(void 0, f);
  await M.loadPromise;
}
var mM = 1800000,
  _M = 21600000,
  EM = 1000,
  SM = 30000;
function hM(f, M) {
  let { mdm: F } = Td(f),
    W = { ...di().settings, ...Oa().settings },
    K = f.readOutcomes?.hklm ?? null,
    V = K === null || K.answered || (M && !jl(K)),
    Y = f.readOutcomes?.hkcu ?? null,
    q = Y === null || Y.answered || No(F) || Object.keys(Oa().settings).length === 0;
  return (
    f.readOutcomes !== void 0 &&
    V &&
    q &&
    ((!Er() && !No(di()) && Object.keys(W).length === 0) ||
      (F.loadState !== "didNotLoad" &&
        !F.errors.some((ee) => ee.severity !== "warning" && ee.userWritable !== !0)))
  );
}
function LA(f) {
  let M = (F) => F?.status === "exited" && F.exitCode === 1;
  return f !== null && M(f.hklm) && M(f.hkcu) && !Er();
}
function yM(f) {
  let M = Td(f),
    F = di(),
    W = { ...F.settings, ...Oa().settings },
    K = { ...M.mdm.settings, ...M.hkcu.settings };
  return [
    !No(M.mdm) && (No(F) || (Object.keys(W).length > 0 && Object.keys(K).length === 0)) && "all policy",
    F.plist === op && M.mdm.plist !== F.plist && "the per-user plist",
    !M.wslInherits && Rf() && "WSL's inheriting",
  ]
    .filter(Boolean)
    .join();
}
function OM(f) {
  try {
    let M = f?.();
    if (M instanceof Promise) {
      M.catch(() => {});
      return;
    }
    if (typeof M !== "object" || M === null || !("hklm" in M) || !("hkcu" in M)) return;
    let { hklm: F, hkcu: W } = M,
      K = (V) => V === null || (typeof V === "string" && V !== "");
    return K(F) && K(W) ? { hklm: F, hkcu: W } : void 0;
  } catch {
    return;
  }
}
async function HA(f, M) {
  let F = ci(),
    W = () => OM(f);
  await gM(W);
  let { sdkReread: K, unansweredReadsInARow: V } = F;
  if (K.inFlight === void 0) {
    let Y = V >= 1 && V <= 4,
      q = M ?? (LA(K.lastOutcomes) && LA(F.readOutcomes) ? _M : mM),
      ee = K.lossSeen ? SM : !Y ? q : V === 1 ? 0 : Nh,
      ae = Date.now() - K.lastReadAt;
    if (ae >= 0 && ae < ee) return;
    let ue = "",
      me = (async () => {
        try {
          let _e = await CM(void 0, W);
          if (((K.lastOutcomes = _e.readOutcomes ?? null), hM(_e, F.lastAnswered === null))) {
            let Ce = yM(_e);
            if (Ce === "" || Ce === K.lossSeen) {
              (F.replace(_e.mdm, _e.hkcu, _e.wslInherits, _e.whereAsked, _e.readOutcomes),
                (F.readOutcomes = _e.readOutcomes));
              return;
            }
            if (!Y) {
              ue = Ce;
              return;
            }
          }
          t("MDM re-read for resolveSettings was not taken: the reading in force stays");
        } catch (_e) {
          ((K.lastOutcomes = null),
            t(
              `MDM re-read for resolveSettings failed (${n(_e) ?? (_e instanceof Error ? _e.name : typeof _e)})`,
              { level: "error" },
            ));
        }
        AM();
      })().finally(() => {
        ((K.lossSeen = ue), (K.lastReadAt = Date.now()), (K.inFlight = void 0));
      });
    K.inFlight = xe(me, EM);
  }
  if (V <= 1) await K.inFlight;
}
function di() {
  if (sp()) return MA;
  return Of().mdm;
}
function Of() {
  let f = RM();
  return f;
}
function RM() {
  let { mdm: f, hkcu: M, wslInherits: F } = Td(ci());
  return { mdm: f ?? MA, hkcu: M ?? Rs, wslInherits: F };
}
function Td(f) {
  return f.whereAsked !== void 0 && $l() ? f.whereAsked : f;
}
function FA() {
  return ci().readOutcomes?.hklm ?? null;
}
function Oa() {
  if (sp()) return Rs;
  return Of().hkcu;
}
function Rf() {
  return Of().wslInherits;
}
function AM() {
  ci().unansweredReadsInARow++;
}
async function CM(f, M) {
  let F = await Gl(!0, M);
  return { ...(await bd(F, f)), readOutcomes: F.outcomes };
}
function ya(f, M, { userWritable: F = !1, isPlist: W = !1 } = {}) {
  let K = $o(f, !1);
  if (!e(K))
    return {
      settings: {},
      errors: [Ed(M, { userWritable: F })],
      documentHasPolicyContent: !1,
      loadState: "didNotLoad",
    };
  let V = K,
    Y = [];
  if (W) {
    let { [zo]: ye, ...Re } = K,
      Ye = typeof ye === "string" ? $o(ye, !1) : ye;
    if (e(Ye)) ((V = { ...Ye, ...Re }), (Y = Sa.filter((et) => !(et in Re))));
  }
  let q = [],
    ee = V;
  for (let ye of F ? od() : []) {
    if (!(ye in ee)) continue;
    if (((ee = ee === V ? { ...V } : ee), delete ee[ye], !Or(ye)))
      q.push({
        file: M,
        path: ye,
        message: `"${ye}" is only honored from administrator-controlled managed settings and was ignored in ${M}, which the user account can write.`,
        severity: "warning",
        statusOnly: !0,
      });
  }
  if (F) {
    for (let Re of cM) {
      if (!(Re in ee)) continue;
      ((ee = ee === V ? { ...V } : ee),
        delete ee[Re],
        q.push({
          file: M,
          path: Re,
          message: `"${Re}" is only honored from administrator-controlled managed settings and was ignored in ${M}, which the user account can write.`,
          severity: "warning",
          statusOnly: !0,
        }));
    }
    let ye = ee.enabledPlugins;
    if (uM(ye)) {
      if (Object.entries(ye).filter(([Ye, et]) => Ye.endsWith(DA) || et !== !1).length > 0) {
        ee = ee === V ? { ...V } : ee;
        let Ye = ge(ye, (et, Ht) => !Ht.endsWith(DA) && et === !1);
        if (Object.keys(Ye).length > 0) ee.enabledPlugins = Ye;
        else delete ee.enabledPlugins;
        q.push({
          file: M,
          path: "enabledPlugins",
          message: `"enabledPlugins" entries that enable a plugin, or name a built-in, are only honored from administrator-controlled managed settings and were ignored in ${M}, which the user account can write.`,
          severity: "warning",
          statusOnly: !0,
        });
      }
    }
  }
  let {
      settings: ae,
      errors: ue,
      documentHasPolicyContent: me,
      loadState: _e,
      onlySubstitutes: Ce,
      ignoredValues: We,
    } = ii(ee, M),
    rt = [...q, ...ue.map((ye) => (Y.includes(ye.path) ? { ...ye, path: `${zo}.${ye.path}` } : ye))],
    Ge = Pn(ae, Y);
  return {
    settings: { ...Zt(ae, Y), ...(Object.keys(Ge).length > 0 && { [zo]: Ge }) },
    errors: F ? rt.map(kl) : rt,
    documentHasPolicyContent: me,
    loadState: _e,
    ...(Ce && { onlySubstitutes: Ce }),
    ...(We && !F && { ignoredValues: We }),
  };
}
function Sf(f, M, F, W) {
  return {
    file: f,
    path: "",
    message: `Managed settings document (${f}) could not be read: ${M}; none of its settings are in effect.`,
    severity: F ? "warning" : "fatal",
    statusOnly: !0,
    errorClass: "unreadable",
    ...(W.errno !== void 0 && { errno: W.errno }),
    ...(W.cause !== void 0 && { unreadCause: W.cause }),
    ...(F && { userWritable: !0 }),
  };
}
function Cd(f, M = "Settings") {
  let F = M.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"),
    W = new RegExp(`^[ \\t]+${F}[ \\t]+REG_(?:EXPAND_)?SZ[ \\t]+([\\s\\S]*)`, "im"),
    K = f.match(W)?.[1]?.trimEnd();
  return K ? K : null;
}
var bM = new Map([
    ["ENOENT", P("ENOENT")],
    ["EACCES", P("EACCES")],
    ["EPERM", P("EPERM")],
    ["ENOEXEC", P("ENOEXEC")],
    ["EAGAIN", P("EAGAIN")],
    ["EMFILE", P("EMFILE")],
    ["ENOMEM", P("ENOMEM")],
    ["ETIMEDOUT", P("ETIMEDOUT")],
    ["ERR_CHILD_PROCESS_STDIO_MAXBUFFER", P("ERR_CHILD_PROCESS_STDIO_MAXBUFFER")],
  ]),
  TM = new Map([
    ["SIGTERM", P("SIGTERM")],
    ["SIGKILL", P("SIGKILL")],
    ["SIGINT", P("SIGINT")],
  ]);
function PM(f) {
  if (!f) return;
  return bM.get(f) ?? P("other");
}
function IM(f) {
  if (!f) return;
  return TM.get(f) ?? P("other");
}
function vA(f, M) {
  if (!M) return {};
  return {
    [`${f}_status`]: Ae(M.status),
    [`${f}_exit_code`]: M.exitCode ?? void 0,
    [`${f}_errno`]: PM(M.errno),
    [`${f}_signal`]: IM(M.signal),
    [`${f}_duration_ms`]: M.durationMs,
  };
}
function wM(f, M) {
  return { is_wsl: Er(), await_ms: M, ...vA("hklm", f.outcomes.hklm), ...vA("hkcu", f.outcomes.hkcu) };
}
function NM() {
  try {
    return nf(new Te(), rp()) !== void 0;
  } catch {
    return !0;
  }
}
function kM(f, M) {
  if (!M)
    return M === void 0
      ? "the same pass found no device-level plist"
      : "the same pass could not read the device-level plist, or plutil rejected it";
  let [F, W] = [f, M].map((V) => (V ? $o(V, !1) : null));
  if (!e(F) || !e(W)) return "one of the two does not parse";
  if (x(F, W)) return;
  let K = c([...Object.keys(F), ...Object.keys(W)]).filter(
    (V) => !Object.hasOwn(F, V) || !Object.hasOwn(W, V) || !x(F[V], W[V]),
  );
  return `the two differ in ${K.length} top-level ${Ee(K.length, "key")}: ${K.slice(0, 5)
    .map((V) => `"${ys(V, 60)}"`)
    .join(", ")}`;
}
async function bd(f, M, F = !1) {
  let W = [],
    K = !1,
    V = "absent";
  for (let ye of f.plistStdouts ?? []) {
    let { label: Re, userWritable: Ye } = ye;
    if (Ye && K) continue;
    let et =
      ye.stdout === null
        ? {
            settings: {},
            errors: [Sf(Re, ye.unreadReason, Ye, { errno: ye.unreadErrno, cause: ye.unreadCause })],
            documentHasPolicyContent: !1,
            loadState: "didNotLoad",
            ...(Ye && { userWritable: Ye }),
          }
        : { ...ya(ye.stdout, Re, { userWritable: Ye, isPlist: !0 }), ...(Ye && { userWritable: Ye }) };
    if (Ye ? li(et.settings) : et.documentHasPolicyContent) {
      let _t = Ye
        ? "a person writes this plist"
        : V === "didNotLoad"
          ? "a managed plist above it could not be read, and may say otherwise"
          : kM(ye.stdout, f.devicePlistStdout);
      if (_t !== void 0)
        t(`MDM: the ${Re} govern, and do not count as the device-level profile's word: ${_t}`);
      return {
        mdm: {
          ...et,
          errors: [...W, ...et.errors],
          documentHasPolicyContent: !0,
          plist: Re,
          ...(_t === void 0 && { matchesDevicePlist: !0 }),
        },
        hkcu: Rs,
        wslInherits: !1,
      };
    }
    if (((K ||= No(et)), W.push(...et.errors), !Ye)) V = Io(V, et.loadState);
  }
  let Y = `Registry: ${Ul}\\${zo}`,
    q = null,
    ee = "disarmed",
    ae = `Registry: ${Hl}\\${zo}`;
  if (
    !F &&
    (f.hklmStdout !== null || f.hklmUnreadReason !== void 0 || f.hkcuStdout !== null) &&
    process.platform !== "win32" &&
    np()
  ) {
    let [ye, Re] = await Promise.all(
        [ur, dM(ur)].map((et) =>
          lM(et).then(
            ({ uid: Ht, gid: _t, mode: Lt }) => ({ uid: Ht, gid: _t, mode: Lt }),
            () => {
              return;
            },
          ),
        ),
      ),
      Ye = !0;
    try {
      Ye = md(new Te(), ur, ye, Re);
    } catch (et) {
      t(`registry tool: could not be asked about, held: ${et}`, { level: "error" });
    }
    if (Ye) {
      let et = [];
      if (f.hklmStdout !== null) et.push([Y, ya(Cd(f.hklmStdout) ?? "", Y)]);
      else if (f.hklmUnreadReason !== void 0)
        et.push([
          Y,
          {
            settings: {},
            errors: [Sf(Y, f.hklmUnreadReason, !1, { cause: "oversize" })],
            documentHasPolicyContent: !1,
            loadState: "didNotLoad",
          },
        ]);
      if (f.hkcuStdout !== null) et.push([ae, ya(Cd(f.hkcuStdout) ?? "", ae, { userWritable: !0 })]);
      let Ht = await bd(f, M, !0),
        _t = await bd({ ...f, hklmStdout: null, hklmUnreadReason: void 0, hkcuStdout: null }, M, !0);
      return {
        ...Ht,
        whereAsked: {
          ..._t,
          mdm: {
            ..._t.mdm,
            heldDocuments: et.map(([Lt, Gt]) => ({
              path: Lt,
              parsed: {
                ...Gt,
                settings: Gt.loadState === "loaded" ? Gt.settings : null,
                ignoredValues: void 0,
              },
              ...(Lt === ae && { userWritable: !0 }),
            })),
          },
        },
      };
    }
  }
  if (f.hklmStdout !== null) {
    let ye = Cd(f.hklmStdout) ?? "";
    q = ya(ye, Y);
    let Re = $o(ye, !1);
    if (e(Re)) ee = xu(Re);
  } else if (f.hklmUnreadReason !== void 0)
    q = {
      settings: {},
      errors: [
        Sf(
          Y,
          f.hklmUnreadReason,
          !1,
          f.hklmUnreadErrno === void 0 ? { cause: "oversize" } : { errno: f.hklmUnreadErrno },
        ),
      ],
      documentHasPolicyContent: !1,
      loadState: "didNotLoad",
    };
  let ue = q !== null && No(q);
  if (q) (W.push(...q.errors), (V = Io(V, q.loadState)));
  let me = Er(),
    _e = "disarmed",
    Ce = Y,
    We = [];
  if (me) {
    if (((_e = ee), _e !== "armed")) {
      let ye = await LM(M);
      if (((We = ye.links), ye.flag === "armed" || _e === "disarmed"))
        ((_e = ye.flag), (Ce = ye.unreadableFlagPath ?? Qn));
      if (_e === "disarmed") (W.push(...ye.records), (V = Io(V, ye.loadState)));
    }
  }
  let rt = _e !== "disarmed",
    Ge = { settings: {}, errors: W, loadState: V };
  if (me && !rt) {
    let ye = new Set(q?.errors.filter((Re) => Re.severity === "warning"));
    return {
      mdm: {
        ...Ge,
        errors: Ge.errors.map((Re) => (ye.has(Re) ? { ...Re, wslIgnored: !0 } : Re)),
        ...(We.length > 0 && { managedDocumentLinks: We }),
      },
      hkcu: Rs,
      wslInherits: !1,
    };
  }
  if (q && ue) return { mdm: q, hkcu: Rs, wslInherits: rt };
  if (_e === "unreadable") {
    let ye = await yf(Qn, M),
      Re = JR(Ce);
    return {
      mdm: {
        ...Ge,
        errors: ye ? Ge.errors : [...Ge.errors, Re],
        ...(ye && { withheldFlagRecord: Re }),
        documentHasPolicyContent: !0,
        loadState: Io(Ge.loadState, "loaded"),
      },
      hkcu: Rs,
      wslInherits: rt,
    };
  }
  if (f.hkcuStdout !== null && !S() && !(await DM(rt, M))) {
    let ye = ya(Cd(f.hkcuStdout) ?? "", ae, { userWritable: !0 });
    if (!me || ye.settings.wslInheritsWindowsSettings === !0) {
      let { wslInheritsWindowsSettings: Re, managedSourcesBehavior: Ye, ...et } = ye.settings;
      return { mdm: Ge, hkcu: { settings: et, errors: ye.errors }, wslInherits: rt };
    }
    if (ye.errors.length > 0)
      return { mdm: Ge, hkcu: { settings: {}, errors: ye.errors }, wslInherits: rt };
  }
  return { mdm: Ge, hkcu: Rs, wslInherits: rt };
}
async function zA(f, M) {
  if (E() && M !== void 0) return (await kr(f, ga)).content;
  return Xe(f, ga);
}
async function DM(f, M) {
  if (f && (await yf(Qn, M))) return !0;
  return yf(Co(), M);
}
async function xA(f, M) {
  let F;
  try {
    F = await zA(f, M);
  } catch (W) {
    return !_(W);
  }
  try {
    let W = ua(F, f, !0);
    return No({ ...W, loadState: ko(W) });
  } catch {
    return !0;
  }
}
function hf(f) {
  let M = n(f);
  return M === "ENOENT" || M === "ENOTDIR";
}
async function LM(f) {
  let M = [],
    F = "absent",
    W = [],
    K = new Map();
  async function V(me, _e) {
    let Ce = Cs(Qn, ...me),
      We;
    try {
      We = await zA(Ce, f);
    } catch (ye) {
      if (hf(ye)) return "disarmed";
      (M.push(ha(Ce, ye)), (F = "didNotLoad"));
    }
    let rt = await ry(Qn, me, _e, K);
    if (rt !== null) W.push({ link: rt, read: We !== void 0 });
    if (We === void 0) return "disarmed";
    let Ge = We.trim() === "" ? {} : $o(We, !1);
    if (!e(Ge)) return (M.push(Ed(Ce)), (F = "didNotLoad"), "disarmed");
    return ((F = Io(F, "loaded")), xu(Ge));
  }
  let Y = Cs(Qn, "managed-settings.json"),
    q = await V(["managed-settings.json"]);
  if (q === "armed") return { flag: q, records: M, loadState: F, links: W };
  let ee = q === "unreadable" ? Y : void 0,
    ae = Cs(Qn, "managed-settings.d"),
    ue;
  try {
    ue = await a().readdir(ae);
  } catch (me) {
    if (!hf(me)) (M.push(ha(ae, me, "directory")), (F = "didNotLoad"));
    return { flag: q, unreadableFlagPath: ee, records: M, loadState: F, links: W };
  }
  for (let me of ue) {
    if (!(me.isFile() || me.isSymbolicLink()) || !me.name.endsWith(".json") || me.name.startsWith("."))
      continue;
    let _e = await V(["managed-settings.d", me.name], me.isSymbolicLink());
    if (_e === "armed") return { flag: _e, records: M, loadState: F, links: W };
    if (_e === "unreadable") ((q = _e), (ee ??= Cs(ae, me.name)));
  }
  return { flag: q, unreadableFlagPath: ee, records: M, loadState: F, links: W };
}
async function yf(f, M) {
  if (await xA(Cs(f, "managed-settings.json"), M)) return !0;
  let F = Cs(f, "managed-settings.d"),
    W;
  try {
    W = await a().readdir(F);
  } catch (K) {
    return !hf(K);
  }
  for (let K of W)
    if ((K.isFile() || K.isSymbolicLink()) && rf(K.name) && (await xA(Cs(F, K.name), M))) return !0;
  return !1;
}
function BA(f) {
  if (!Object.hasOwn(f, So)) return { tier: f, organization: null, memberLost: !1 };
  let { [So]: M, ...F } = f;
  return { tier: F, organization: null, memberLost: !1 };
}
var xM = { user: "userSettings", project: "projectSettings", local: "localSettings" },
  jA = {
    userSettings: "user",
    projectSettings: "project",
    localSettings: "local",
    flagSettings: "flag",
    policySettings: "managed",
  },
  MM = ["user", "project", "local"];
async function yQ(f = {}) {
  let M = f.managedSettingsOverride && Mh(f.managedSettingsOverride);
  if (!M) await HA(f.readRegistryPolicy);
  let F = f.managedSettings && BA(f.managedSettings),
    W = {
      store: new Te(),
      cwd: vM(f.cwd ?? a().cwd()),
      allowedSources: (f.settingSources ?? MM).map((_e) => xM[_e]),
      diskless: S(),
      parentManaged: F?.tier ?? null,
      parentOrganizationSettings: F?.organization,
      flagInline: null,
      flagPath: void 0,
      ...(M
        ? { desktopProfileSettings: M.taken, remote: () => null }
        : {
            mdm: di,
            hkcu: Oa,
            ...(f.serverManagedSettings !== void 0 && {
              remote: () => f.serverManagedSettings,
              remoteOwesApproval: () => !1,
            }),
          }),
      wslInherits: Rf,
      credentialHelperKeysFrom: () => "as_read",
      asksOrganization: () => $l(),
    },
    K =
      f.appliesFixedPolicy && W.remote && gf(W) === "remote"
        ? Sh(f.serverManagedSettings, Rr(W).settings)
        : null,
    V = K
      ? {
          ...W,
          store: new Te(),
          helper: () => K,
          helperMergesOutput: () => !0,
          helperArmedFromRemote: () => !0,
        }
      : W,
    { effective: Y, sources: q } = NA(V),
    ee = gf(V) ?? void 0,
    ae = q.map(({ source: _e, settings: Ce }) => ({
      source: jA[_e],
      settings: Ce,
      path: _e === "policySettings" ? void 0 : fo(_e, V),
      ...(_e === "policySettings" && { policyOrigin: ee }),
    })),
    ue = {};
  for (let _e of Object.keys(Y)) {
    let Ce = kA(_e, V);
    if (Ce)
      ue[_e] = {
        source: jA[Ce],
        path: Ce === "policySettings" ? void 0 : fo(Ce, V),
        ...(Ce === "policySettings" && { policyOrigin: ee }),
      };
  }
  let me = [];
  if (!M) {
    let _e = FA();
    if (_A(V)) me.push(_e === null ? "profile" : "registry");
    else if (_e !== null && jl(_e)) me.push("registry");
    if (EA(V)) me.push("file");
  }
  return {
    effective: Y,
    provenance: ue,
    sources: ae,
    machinePolicy: { didNotLoad: me.length > 0 && me },
    ...(M && { managedSettingsOverride: { ignored: M.ignored, refused: M.refused } }),
  };
}
export { yQ as resolveSettingsForSdk };
