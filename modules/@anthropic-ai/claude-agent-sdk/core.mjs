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
  _t,
  u,
  c,
  A,
  o,
  y,
  Ae,
  Me,
  g,
  Wr,
  W,
  ts,
  ae,
  C,
  n,
  Ue,
  ns,
  _,
  jr,
  i,
  Ht,
  mn,
  M,
  _e,
  xe,
  L,
  jt,
  yn,
  or,
  Re,
  sr,
  T,
  h,
  d,
  B,
  ue,
  Gt,
  e,
  D,
  Ee,
  no,
  $e,
  At,
  s,
  b,
  J,
  t,
  Ts,
  H,
  wt,
  X,
  kt,
  xn,
  K,
  In,
  Ds,
  Ve,
  co,
  Is,
  z,
  go,
  V,
  mo,
  Ce,
  vs,
  ho,
  yr,
  Cr,
  Pe,
  Us,
  Fs,
  Ns,
} from "./core-8et0tpj6.mjs";
import { execFile as La } from "child_process";
import { randomUUID as Ua } from "crypto";
import {
  lstat as Ka,
  mkdir as Pt,
  mkdtemp as Fa,
  readFile as ja,
  rm as Ha,
  rmdir as qa,
  writeFile as So,
} from "fs/promises";
import { createRequire as Ba } from "module";
import { homedir as Ot, tmpdir as za } from "os";
import {
  dirname as lo,
  isAbsolute as Zr,
  join as ee,
  posix as yo,
  resolve as Mt,
  sep as $a,
  win32 as wo,
} from "path";
import { fileURLToPath as Ga } from "url";
import { setMaxListeners as Go } from "events";
L();
var Wo = 50;
function St(r = Wo) {
  let a = new AbortController();
  return (Go(r, a.signal), a);
}
var Yl = new FinalizationRegistry(({ parentSignalRef: r, handler: a }) => {
  r.deref()?.removeEventListener("abort", a);
});
var Ql = new d(() => new Set());
var Vo = "ask-withdrawn-by-asker",
  Xl = new DOMException(Vo, "AbortError");
var Jl = {
  rule: new DOMException("ask-allowed-by-rule", "AbortError"),
  mode: new DOMException("ask-allowed-by-mode", "AbortError"),
};
var Yo = "call-cut-by-plugin",
  Zl = new DOMException(Yo, "AbortError");
var ed = {
  "user-cancel": new DOMException("user-cancel", "AbortError"),
  "remote-cancel": new DOMException("remote-cancel", "AbortError"),
  shutdown: new DOMException("shutdown", "AbortError"),
  interrupt: new DOMException("interrupt", "AbortError"),
  "turn-abort": new DOMException("turn-abort", "AbortError"),
  background: new DOMException("background", "AbortError"),
  "refusal-fallback-edit": new DOMException("refusal-fallback-edit", "AbortError"),
  "recovery-timeout": new DOMException("recovery-timeout", "AbortError"),
  "permission-stop": new DOMException("permission-stop", "AbortError"),
  "safety-monitor-block": new DOMException("safety-monitor-block", "AbortError"),
};
var td = new DOMException("interrupt", "AbortError");
var Qo = "server-fallback-tombstone";
var rd = new DOMException(Qo, "AbortError");
var Xo = "subagent-park",
  nd = new DOMException(Xo, "AbortError");
L();
import { ChildProcess as fi, spawn as mi } from "child_process";
import { existsSync as hi } from "fs";
import { createInterface as gi } from "readline";
import { StringDecoder as _i } from "string_decoder";
class je extends Error {}
h();
i();
import { randomUUID as Jo } from "crypto";
import { join as Cn } from "path";
h();
class vn {
  debugFilePath = void 0;
  initPromise = null;
  logStem = null;
}
var Zo = new d(() => new vn());
function En() {
  return Zo.of(B().host);
}
function kn(r) {
  if (r.initPromise) return r.initPromise;
  if (!sr("DEBUG_CLAUDE_AGENT_SDK"))
    return ((r.debugFilePath = null), (r.initPromise = Promise.resolve()), r.initPromise);
  let a = Cn(T(), "debug");
  return (
    (r.logStem = `sdk-${Jo()}`),
    (r.debugFilePath = Cn(a, `${r.logStem}.txt`)),
    process.stderr.write(`SDK debug logs: ${r.debugFilePath}
`),
    (r.initPromise = import("./core-tnnvmfkq.mjs")
      .then(({ getStorageBackend: l }) => l().mkdir(a))
      .catch(() => {})),
    r.initPromise
  );
}
function ei(r) {
  return r.logStem === null ? null : { namespace: "log", sessionId: r.logStem, channel: "debug" };
}
function Rn() {
  let r = En();
  return (kn(r), r.debugFilePath ?? null);
}
function ie(r, a) {
  let l = En();
  if (l.debugFilePath === null) return;
  let f = `${new Date().toISOString()} ${r}
`;
  kn(l).then(() => {
    if (a !== void 0) {
      let m = ei(l);
      if (m !== null) a.append(m, [{ data: f }]).catch(() => {});
      return;
    }
    if (l.debugFilePath) {
      let m = l.debugFilePath;
      import("./core-tnnvmfkq.mjs").then(({ getStorageBackend: S }) => S().append(m, f)).catch(() => {});
    }
  });
}
function An(r, a) {
  let l = JSON.stringify(r);
  if (Buffer.byteLength(l) > 120000 || r.some((p) => p.includes("\x00"))) return r;
  return ((a.CLAUDE_CODE_ARGS_FROM_ENV = l), ["--args-from-env"]);
}
A();
import { homedir as ti } from "os";
import { isAbsolute as On, normalize as ri, relative as ni, sep as si } from "path";
function oi(r) {
  let a = r.trim();
  return a.startsWith("{") && a.endsWith("}");
}
var ii = new Set([
    "filesystem.ask",
    "filesystem.deny",
    "filesystem.denyRead",
    "filesystem.denyWrite",
    "network.deniedDomains",
    "network.ask",
    "network.deny",
    "credentials.files",
    "credentials.envVars",
  ]),
  ai = new Set(["ripgrep", "network.tlsTerminate"]),
  li = new Set(["__proto__", "constructor", "prototype"]),
  di = ["httpProxyPort", "socksProxyPort"],
  ui = [
    ["network", "allow", "allowedDomains"],
    ["filesystem", "allow", "allowWrite"],
  ];
function Mn(r, a, l = "") {
  let p = H(r) ? { ...r } : {};
  for (let [f, m] of Object.entries(a)) {
    if (li.has(f) || m === void 0) continue;
    let S = l ? `${l}.${f}` : f,
      w = Object.hasOwn(p, f) ? p[f] : void 0;
    if (ii.has(S) && Array.isArray(w) && Array.isArray(m)) p[f] = c([...w, ...m]);
    else if (H(w) && H(m) && !ai.has(S)) p[f] = Mn(w, m, S);
    else p[f] = m;
  }
  return p;
}
function Tn(r, a) {
  let l = ni(a, r);
  return l !== ".." && !l.startsWith(`..${si}`) && !On(l);
}
function Pn(r) {
  return [r.trim(), r.trimStart()].map((a) =>
    ri(a.replace(/^~(?=$|[\\/])/, () => ti()).replace(/[\\/]\*\*$/, "/")).toLowerCase(),
  );
}
function Nt(r, a) {
  let l = { ...r };
  if (!a) return l;
  let p = l.settings;
  if (p && !oi(p))
    throw Error(
      "Cannot use both a settings file path and the sandbox option. Include the sandbox configuration in your settings file instead.",
    );
  let f = {};
  if (p)
    try {
      f = b(p.trim());
    } catch {
      throw Error("Invalid JSON provided to the settings option.");
    }
  let m = H(f.sandbox) ? f.sandbox : {};
  for (let [O, ...I] of ui) {
    let G = m[O],
      x = { ...a[O] };
    if (H(G) && I.some((q) => x[q] !== void 0)) I.forEach((q) => delete G[q]);
  }
  let S = Mn(m, a),
    w = a.credentials?.files,
    v =
      a.filesystem !== void 0 ||
      a.credentials?.preset === "standard" ||
      a.limits === "all" ||
      (Array.isArray(w) && w.length > 0),
    E = S.filesystem;
  if (v && a.filesystem?.disabled === void 0 && H(E) && E.disabled === !0) delete E.disabled;
  if (v && a.limits === void 0 && S.limits === "network") delete S.limits;
  let k = [
    ...[a.filesystem?.denyRead ?? []].flat(),
    ...[a.filesystem?.deny ?? [], a.filesystem?.ask ?? []]
      .flat(2)
      .flatMap((O) => (typeof O === "string" ? O : O.access ? [] : O.path)),
  ];
  if (k.length > 0 && a.filesystem?.allowRead === void 0 && H(E) && Array.isArray(E.allowRead)) {
    let O = k.filter((I) => typeof I === "string").flatMap(Pn);
    E.allowRead = E.allowRead.filter((I) => {
      if (typeof I !== "string") return !0;
      return Pn(I).every((G) => {
        let x = G.replace(/[^\\/]*[*?[].*$/s, "");
        return !O.some((q) => !On(G) || Tn(x, q) || (x !== G && Tn(q, x)));
      });
    });
  }
  let R = a.network,
    P =
      R?.allowedDomains !== void 0 ||
      (R?.deniedDomains?.length ?? 0) > 0 ||
      ["allow", "ask", "deny"].some((O) => R?.[O]) ||
      R?.strictAllowlist === !0,
    N = S.network;
  if (P && H(N)) {
    for (let O of [...di, "trustGitOverSsh"]) if (R?.[O] === void 0 && N[O] !== void 0) delete N[O];
  }
  if (a.enabled === !0 && S.failIfUnavailable === void 0) S.failIfUnavailable = !0;
  return ((l.settings = s({ ...f, sandbox: S })), l);
}
h();
function Q(r, a) {
  return `${r}=${a}`;
}
function Lt(r, a) {
  let l = String(a);
  if (l.length > 1 && l.startsWith("-")) return [Q(r, l)];
  return [r, l];
}
function Dn(r, a, l) {
  r.push(...Lt(`--${a}`, l));
}
import { Transform as ci } from "stream";
var Nn = 10,
  pi = 524288000;
class Sr extends ci {
  maxLineBytes;
  held = [];
  lineBytes = 0;
  constructor(r = pi) {
    super();
    this.maxLineBytes = r;
  }
  _transform(r, a, l) {
    let p = 0,
      f = r.indexOf(Nn) + 1;
    while (f > 0)
      (this.hold(r.subarray(p, f)), this.passOnHeldLine(), (p = f), (f = r.indexOf(Nn, p) + 1));
    (this.hold(r.subarray(p)), l());
  }
  _flush(r) {
    if (this.lineBytes > 0)
      ie(
        `[ProcessTransport] Dropped the last ${this.lineBytes} bytes of Claude Code's output because they didn't end with a newline`,
      );
    r();
  }
  hold(r) {
    if (((this.lineBytes += r.length), this.lineBytes > this.maxLineBytes)) this.held = [];
    else if (r.length > 0) this.held.push(r);
  }
  passOnHeldLine() {
    if (this.lineBytes > this.maxLineBytes)
      ie(
        `[ProcessTransport] Dropped a message from Claude Code because its ${this.lineBytes} bytes are over the limit of ${this.maxLineBytes}`,
      );
    for (let r of this.held) this.push(r);
    ((this.held = []), (this.lineBytes = 0));
  }
}
var Si = 2000,
  wr = 2048,
  Hn = "sdk-exit-after-stderr-drained",
  yi = 200;
function br(r) {
  return r === "exit" ? Hn : r;
}
class qn {
  #e = new Set();
  #t = !1;
  #r = () => this.killAll();
  track(r) {
    if ((this.#e.add(r), !this.#t)) ((this.#t = !0), process.on("exit", this.#r));
  }
  untrack(r) {
    this.#e.delete(r);
  }
  isTracking(r) {
    return this.#e.has(r);
  }
  get size() {
    return this.#e.size;
  }
  killAll() {
    for (let r of this.#e)
      if (!r.killed)
        if (process.platform === "win32")
          try {
            r.stdin.end();
          } catch {}
        else r.kill("SIGTERM");
  }
  reset() {
    (process.off("exit", this.#r), (this.#t = !1), this.#e.clear());
  }
}
var yt = new qn(),
  vr = { transportError: "process_gone" },
  wi = /[(),\u0000-\u001f\u007f-\u009f]/;
function bi(r) {
  if (typeof r !== "string" || r.trim() === "") throw Error("Skill names must be non-empty strings.");
  if (!$e(r))
    throw new g(
      `Invalid skill name ${s(r)}: the name contains an unpaired surrogate, which cannot survive the UTF-8 encoding of the CLI invocation; no skill discovered from the filesystem can have such a name.`,
      "skill name with unpaired surrogate rejected",
    );
  if (r !== r.trim())
    throw new g(
      `Invalid skill name ${s(r)}: leading or trailing whitespace is not allowed — the Skill tool trims the invoked name, so a padded rule can never match. Remove the padding.`,
      "skill name with surrounding whitespace rejected",
    );
  if (wi.test(r))
    throw new g(
      `Invalid skill name ${s(r)}: parentheses, commas, and control characters are not allowed in skill names. Skill names match the skill's directory name (or 'plugin:skill' for plugin-qualified skills); rename the skill if its directory name contains these characters.`,
      "invalid skill name rejected",
    );
  if (r === "*") throw Error("Invalid skill name '*': use skills: 'all' to enable every skill.");
  if (r.endsWith(":*") || r.endsWith(" *") || r.endsWith("__*"))
    throw new g(
      `Invalid skill name ${s(r)}: wildcard-suffix names are not allowed; list each skill by its exact name.`,
      "wildcard-suffix skill name rejected",
    );
  if (r.startsWith("/"))
    throw new g(
      `Invalid skill name ${s(r)}: skill names may not start with '/'. Skills are invoked as slash commands, but the skills option takes the skill's canonical name — the directory name, or 'plugin:skill'.`,
      "skill name with leading slash rejected",
    );
  if (r.includes("\\\\"))
    throw new g(
      `Invalid skill name ${s(r)}: consecutive backslashes are not allowed — the permission-rule parser collapses escaped backslashes, so the rule would name a different skill. Rename the skill.`,
      "skill name with consecutive backslashes rejected",
    );
  if (r.endsWith("\\"))
    throw new g(
      `Invalid skill name ${s(r)}: names may not end with an unpaired backslash.`,
      "skill name with unpaired trailing backslash rejected",
    );
  return r;
}
class kr {
  options;
  process;
  processStdin;
  processStdout;
  ready = !1;
  abortController;
  exitError;
  exitEventDelivered = !1;
  stderrTail = "";
  abortHandler;
  forwardedAbort = St();
  wroteToChild = !1;
  spawnFailed = !1;
  sdkEndError;
  pendingWrites = [];
  pendingEndInput = !1;
  spawnResolve;
  spawnReject;
  spawnPromise;
  constructor(r) {
    this.options = r;
    if (((this.abortController = r.abortController || St()), r.deferSpawn))
      ((this.spawnPromise = new Promise((a, l) => {
        ((this.spawnResolve = a), (this.spawnReject = l));
      })),
        this.spawnPromise.catch(() => {}));
    else this.initialize();
  }
  spawn() {
    try {
      this.initialize();
    } catch (a) {
      throw (this.spawnAbort(ae(a)), a);
    }
    let r = this.pendingWrites;
    if (((this.pendingWrites = []), this.spawnResolve))
      (this.spawnResolve(), (this.spawnResolve = void 0), (this.spawnReject = void 0));
    for (let a of r) this.write(a);
    if (this.pendingEndInput) ((this.pendingEndInput = !1), this.processStdin?.end());
  }
  spawnAbort(r) {
    if (this.spawnReject)
      (this.spawnReject(r),
        (this.spawnReject = void 0),
        (this.spawnResolve = void 0),
        (this.pendingWrites = []));
  }
  updateEnv(r) {
    if (this.options.env) Object.assign(this.options.env, r);
    else this.options.env = { ...r };
  }
  updateResume(r) {
    this.options.resume = r;
  }
  getDefaultExecutable() {
    return ue() ? "bun" : "node";
  }
  spawnLocalProcess(r) {
    let { command: a, args: l, cwd: p, env: f, signal: m } = r,
      S = performance.now(),
      w = (this.options.hostSpawn ?? mi)(a, l, {
        cwd: p,
        stdio: ["pipe", "pipe", "pipe"],
        signal: m,
        env: f,
        windowsHide: !0,
      }),
      v = performance.now() - S;
    if (w.pid !== void 0 && this.options.onProcessSpawned)
      try {
        this.options.onProcessSpawned(w.pid, { spawnSyncMs: v });
      } catch (x) {
        ie(`onProcessSpawned threw: ${C(x)}`);
      }
    if (this.options.onProcessExit) {
      let { onProcessExit: x } = this.options;
      w.once("exit", (q) => {
        try {
          x(q);
        } catch (se) {
          ie(`onProcessExit threw: ${C(se)}`);
        }
      });
    }
    let E = new _i("utf8"),
      k = !1,
      R = !1,
      P = !1,
      N,
      O = u(f.DEBUG_CLAUDE_AGENT_SDK) || this.options.stderr !== void 0;
    (w.stderr.on("data", (x) => {
      if (P) return;
      let q = E.write(x);
      if (((this.stderrTail += q), this.stderrTail.length > 2 * wr))
        this.stderrTail = no(Gt(this.stderrTail), wr);
      if (O) (ie(q), this.options.stderr?.(q));
    }),
      w.stderr.on("error", (x) => {
        ie(`[ProcessTransport] stderr read failed: ${x.code ?? x.message}`);
      }));
    let I = () => {
      if (P) return;
      if (((P = !0), N)) clearTimeout(N);
      w.emit(Hn, w.exitCode, w.signalCode);
      let x = w.stderr;
      if (Ri(x)) x.unref();
      else x.destroy();
    };
    return (
      w.stderr.once("close", () => {
        if (((this.stderrTail += E.end()), (k = !0), R)) I();
      }),
      w.once("exit", () => {
        if (((R = !0), (this.ready = !1), k)) I();
        else N = setTimeout(I, yi);
      }),
      {
        stdin: w.stdin,
        stdout: w.stdout,
        get killed() {
          return w.killed;
        },
        get exitCode() {
          return w.exitCode;
        },
        get signalCode() {
          return w.signalCode;
        },
        kill: (x) => w.pid !== void 0 && w.kill(x),
        on: (x, q) => w.on(br(x), q),
        once: (x, q) => w.once(br(x), q),
        off: (x, q) => w.off(br(x), q),
      }
    );
  }
  initialize() {
    if (this.abortController.signal.aborted) {
      let r = bt();
      ((this.exitError = r), (this.exitEventDelivered = !0), this.spawnAbort(r));
      return;
    }
    try {
      let {
          additionalDirectories: r = [],
          projectConfigRoot: a,
          agent: l,
          betas: p,
          cwd: f,
          executable: m = this.getDefaultExecutable(),
          executableArgs: S = [],
          extraArgs: w = {},
          pathToClaudeCodeExecutable: v,
          env: E = { ...process.env },
          thinkingConfig: k,
          maxTurns: R,
          maxBudgetUsd: P,
          taskBudget: N,
          model: O,
          fallbackModel: I,
          jsonSchema: G,
          permissionMode: x,
          allowDangerouslySkipPermissions: q,
          permissionPromptToolName: se,
          permissionPrompts: ne,
          continueConversation: Oe,
          resume: ve,
          settingSources: Y,
          skills: j,
          disallowedTools: ge = [],
          tools: fe,
          mcpServers: Se,
          strictMcpConfig: Fe,
          canUseTool: Je,
          includePartialMessages: ye,
          plugins: De,
          pluginsViaInitialize: pe,
          sandbox: lt,
        } = this.options,
        { allowedTools: ke = [] } = this.options;
      if (j !== void 0) {
        let F = j === "all" ? ["Skill"] : j.map((oe) => `Skill(${bi(oe)})`),
          de = new Set(ke);
        ke = [...ke, ...F.filter((oe) => !de.has(oe))];
      }
      let U = ["--output-format", "stream-json", "--verbose", "--input-format", "stream-json"];
      if (k) {
        switch (k.type) {
          case "enabled":
            if (k.budgetTokens === void 0) U.push("--thinking=adaptive");
            else U.push(Q("--max-thinking-tokens", k.budgetTokens));
            break;
          case "disabled":
            U.push("--thinking=disabled");
            break;
          case "adaptive":
            U.push("--thinking=adaptive");
            break;
        }
        if (k.type !== "disabled" && k.display) U.push(Q("--thinking-display", k.display));
      }
      if (this.options.effort) U.push(Q("--effort", this.options.effort));
      if (R) U.push(Q("--max-turns", R));
      if (P !== void 0) U.push(Q("--max-budget-usd", P));
      if (N) U.push(Q("--task-budget", N.total));
      if (O) U.push(Q("--model", O));
      if (l) U.push(Q("--agent", l));
      if (p && p.length > 0) U.push(Q("--betas", p.join(",")));
      if (G) U.push(Q("--json-schema", s(G)));
      if (this.options.debugFile) U.push(Q("--debug-file", this.options.debugFile));
      else if (this.options.debug) U.push("--debug");
      if (!this.options.debugFile && !this.options.spawnClaudeCodeProcess) {
        let F = Rn();
        if (F) U.push(Q("--debug-file", F));
      }
      if (Je) {
        if (se)
          throw Error(
            "canUseTool callback cannot be used with permissionPromptToolName. Please use one or the other.",
          );
        U.push("--permission-prompt-tool=stdio");
      } else if (se) U.push(Q("--permission-prompt-tool", se));
      if (ne) U.push(Q("--permission-prompts", ne));
      if (Oe) U.push("--continue");
      if (ve) U.push(Q("--resume", ve));
      if (this.options.channels && this.options.channels.length > 0)
        for (let F of this.options.channels) U.push(Q("--channels", F));
      if (ke.length > 0) U.push(Q("--allowedTools", ke.join(",")));
      if (ge.length > 0 && !this.options.disallowedToolsViaInitialize)
        U.push(Q("--disallowedTools", ge.join(",")));
      if (fe !== void 0)
        if (Array.isArray(fe)) U.push(Q("--tools", fe.join(",")));
        else U.push("--tools=default");
      if (Se && Object.keys(Se).length > 0 && !this.options.mcpServersViaInitialize)
        U.push(...Lt("--mcp-config", s({ mcpServers: Se })));
      if (Y !== void 0) U.push(Q("--setting-sources", Y.join(",")));
      if (Fe) U.push("--strict-mcp-config");
      if (x) U.push(Q("--permission-mode", x));
      if (q) U.push("--allow-dangerously-skip-permissions");
      if (I) {
        if (O && I === O)
          throw Error(
            "Fallback model cannot be the same as the main model. Please specify a different model for fallbackModel option.",
          );
        U.push(Q("--fallback-model", I));
      }
      if (this.options.includeHookEvents) U.push("--include-hook-events");
      if (ye) U.push("--include-partial-messages");
      if (this.options.sessionMirror) U.push("--session-mirror");
      if (a !== void 0) U.push(Q("--project-config-root", a));
      if (!this.options.additionalDirectoriesViaInitialize) for (let F of r) U.push(Q("--add-dir", F));
      if (
        pe ||
        this.options.managedSettingsViaInitialize ||
        this.options.settingsViaInitialize ||
        this.options.disallowedToolsViaInitialize ||
        this.options.additionalDirectoriesViaInitialize ||
        this.options.mcpServersViaInitialize ||
        this.options.readsInitializeAtBoot
      )
        U.push("--await-initialize");
      if (!pe && De && De.length > 0)
        for (let F of De)
          if (F.type === "local")
            U.push(F.skipMcpDiscovery ? Q("--plugin-dir-no-mcp", F.path) : Q("--plugin-dir", F.path));
          else throw Error(`Unsupported plugin type: ${F.type}`);
      if (this.options.forkSession) U.push("--fork-session");
      if (this.options.resumeSessionAt) U.push(Q("--resume-session-at", this.options.resumeSessionAt));
      if (this.options.resumeDropsTurn !== void 0)
        U.push(Q("--resume-drops-turn", this.options.resumeDropsTurn));
      if (this.options.sessionId) U.push(Q("--session-id", this.options.sessionId));
      if (this.options.persistSession === !1) U.push("--no-session-persistence");
      let Ze = [
        ...(this.options.settingsViaInitialize ? ["settings"] : []),
        ...(this.options.disallowedToolsViaInitialize ? ["disallowedTools"] : []),
        ...(this.options.additionalDirectoriesViaInitialize ? ["additionalDirectories"] : []),
      ];
      if (Ze.length > 0) U.push(Q("--initialize-fields", Ze.join(",")));
      if (this.options.managedSettingsViaInitialize) U.push("--managed-settings-in-initialize");
      else if (this.options.managedSettings)
        U.push(...Lt("--managed-settings", this.options.managedSettings));
      let Be = { ...(w ?? {}) };
      if (this.options.settings) Be.settings = this.options.settings;
      let Ie = Nt(Be, lt);
      for (let [F, de] of Object.entries(Ie))
        if (de === null) U.push(`--${F}`);
        else Dn(U, F, de);
      if (!E.CLAUDE_CODE_ENTRYPOINT) E.CLAUDE_CODE_ENTRYPOINT = "sdk-ts";
      if ((delete E.NODE_OPTIONS, u(E.DEBUG_CLAUDE_AGENT_SDK))) E.DEBUG = "1";
      else delete E.DEBUG;
      Ts(E);
      let ze = Object.keys(E).filter((F) =>
        ["BUN_ENABLE_CRASH_REPORTING", "BUN_CRASH_REPORT_URL"].includes(
          process.platform === "win32" ? F.toUpperCase() : F,
        ),
      );
      if (!ze.some((F) => E[F])) {
        for (let F of ze) if (F.toUpperCase() === "BUN_ENABLE_CRASH_REPORTING") delete E[F];
        E.BUN_ENABLE_CRASH_REPORTING = "0";
      }
      let Ne = Ci(v),
        Ge = Ne ? v : m,
        he = Ne ? S : [...S, v],
        et = [...he, ...U],
        we = {
          command: Ge,
          args: this.options.argsInEnvironment ? [...he, ...An(U, E)] : et,
          cwd: f,
          env: E,
          signal: this.forwardedAbort.signal,
        },
        dt = et.map((F) => String(F).replace(/\{.*/s, "{omitted}")).join(" ");
      (ie(
        `${this.options.spawnClaudeCodeProcess ? "Spawning Claude Code (custom)" : "Spawning Claude Code"}: ${Ge} ${dt}`,
      ),
        (this.process = this.options.spawnClaudeCodeProcess
          ? this.options.spawnClaudeCodeProcess(we)
          : this.spawnLocalProcess(we)),
        (this.processStdin = this.process.stdin),
        (this.processStdout = this.process.stdout),
        this.processStdin.on("error", (F) => {
          (ie(`[ProcessTransport] stdin write failed (child likely exited): ${F.code ?? F.message}`),
            (this.ready = !1));
        }),
        yt.track(this.process),
        (this.abortHandler = () => this.close()),
        this.abortController.signal.addEventListener("abort", this.abortHandler));
      let re = this.process;
      if (
        (re.on("error", (F) => {
          this.ready = !1;
          let de = F,
            oe = de.syscall !== void 0 ? de.syscall.startsWith("spawn") : jr(F);
          if (oe && !re.killed) ((this.spawnFailed = !0), yt.untrack(re));
          let We =
            F.name === "AbortError" &&
            re.exitCode === null &&
            re.signalCode == null &&
            (!this.options.spawnClaudeCodeProcess || re instanceof fi);
          if (this.abortController.signal.aborted) {
            if (!We) this.exitError = bt();
            W(F, { telemetryMessage: "Claude Code process aborted by user", errorClass: "aborted" });
          } else if (oe && jr(F)) {
            let {
                message: me,
                telemetryMessage: tt,
                errorClass: be,
              } = vi(v, Ne, _(F) && !this.options.spawnClaudeCodeProcess ? f : void 0),
              Dt = { telemetryMessage: `${tt}${Er(F)}`, errorClass: be, code: Ue(F) };
            ((this.exitError = W(ReferenceError(me), Dt)), W(F, Dt), ie(this.exitError.message));
          } else if (this.sdkEndError && !oe) {
            if (!We) this.exitError = this.sdkEndError;
            W(F, { telemetryMessage: Bn, errorClass: "aborted" });
          } else {
            let me = {
              telemetryMessage: oe
                ? `Failed to spawn Claude Code process${Er(F)}`
                : `Claude Code process error${Er(F)}`,
              errorClass: oe ? "spawn_failed" : "process_error",
              code: Ue(F),
            };
            ((this.exitError = W(Error(`Failed to spawn Claude Code process: ${Gt(F.message)}`), me)),
              W(F, me),
              ie(this.exitError.message));
          }
        }),
        re.on("exit", (F, de) => {
          if (((this.exitEventDelivered = !0), (this.ready = !1), this.abortController.signal.aborted))
            this.exitError = bt();
          else if (this.sdkEndError)
            ((this.exitError = this.sdkEndError),
              ie(`${this.exitError.message} (exit code ${F}, signal ${de})`));
          else {
            let oe = this.getProcessExitError(F, de);
            if (oe) ((this.exitError = oe), ie(oe.message));
          }
        }),
        this.abortController.signal.aborted)
      )
        this.close();
      this.ready = !this.abortController.signal.aborted;
    } catch (r) {
      throw ((this.ready = !1), r);
    }
  }
  getProcessExitError(r, a) {
    if (r !== 0 && r !== null) {
      let l = Number.isInteger(r) ? r : void 0,
        p =
          this.options.mcpServersViaInitialize &&
          this.stderrTail.includes("unknown option '--await-initialize'")
            ? ". This SDK sends MCP servers over stdin by default (--await-initialize), which needs Claude Code 2.1.326 or newer: update the Claude Code you start, or set mcpServersDelivery: 'argv', which puts the servers' env and headers on its command line"
            : "";
      return W(Kn(`Claude Code process exited with code ${r}`, p, this.shownStderrTail()), {
        telemetryMessage: `Claude Code process exited with code ${l ?? "unknown"}`,
        errorClass: "process_exited_nonzero",
        exitCode: l,
      });
    } else if (a) {
      let l = /^SIG[A-Z0-9]{1,8}$/.test(a) ? a : "unknown";
      return W(Kn(`Claude Code process terminated by signal ${a}`, "", this.shownStderrTail()), {
        telemetryMessage: `Claude Code process terminated by signal ${l}`,
        errorClass: "process_killed_by_signal",
        signal: l,
      });
    }
    return;
  }
  shownStderrTail() {
    return no(Gt(this.stderrTail).replace(/^cli_exit_cause=.*$/gm, ""), wr).trim();
  }
  write(r) {
    if (this.abortController.signal.aborted) throw Un();
    if (this.spawnResolve) {
      this.pendingWrites.push(r);
      return;
    }
    if (!this.ready || !this.processStdin)
      throw Object.assign(Error("ProcessTransport is not ready for writing"), {
        transportError: "process_not_ready",
      });
    if (this.processStdin.writableEnded) {
      ie("[ProcessTransport] Dropping write to ended stdin stream");
      return;
    }
    if (this.process?.killed || this.process?.exitCode !== null)
      throw Object.assign(Error("Cannot write to terminated process"), vr);
    if (this.exitError)
      throw W(
        Object.assign(
          Error(`Cannot write to process that exited with error: ${this.exitError.message}`),
          vr,
        ),
        {
          telemetryMessage: `Cannot write to process that exited with error: ${ts(this.exitError) ?? "untagged exit error"}`,
          errorClass: jn(this.exitError, "errorClass"),
          code: Ue(this.exitError),
          exitCode: ki(this.exitError),
          signal: jn(this.exitError, "signal"),
        },
      );
    ie(`[ProcessTransport] Writing to stdin (${r.length} chars)`);
    try {
      let a = this.processStdin.write(r);
      if (((this.wroteToChild = !0), !a)) ie("[ProcessTransport] Write buffer full, data queued");
    } catch (a) {
      throw ((this.ready = !1), Object.assign(Error(`Failed to write to process stdin: ${C(a)}`), vr));
    }
  }
  [Symbol.dispose]() {
    this.close();
  }
  close() {
    this.shutDown(!1, void 0);
  }
  closeNow(r) {
    this.shutDown(!0, r);
  }
  shutDown(r, a) {
    this.spawnAbort(
      this.abortController.signal.aborted ? bt() : (a ?? Error("Query closed before spawn")),
    );
    let l = !this.wroteToChild;
    if (this.processStdin) (this.processStdin.end(), (this.processStdin = void 0));
    if (this.abortHandler)
      (this.abortController.signal.removeEventListener("abort", this.abortHandler),
        (this.abortHandler = void 0));
    let p = this.process?.exitCode ?? null,
      f = this.process?.signalCode ?? null;
    if (!this.exitEventDelivered && ((p !== null && p >= 0) || f !== null)) {
      this.exitEventDelivered = !0;
      let E = this.abortController.signal.aborted
        ? bt()
        : (this.sdkEndError ?? this.getProcessExitError(p, f));
      if (E && !this.exitError) this.exitError = E;
    }
    let S = this.process,
      w = S !== void 0 && !this.spawnFailed && S.exitCode === null && S.signalCode == null;
    if (w && !this.abortController.signal.aborted && (r || l) && !this.sdkEndError)
      this.sdkEndError = Ei(a);
    let v = () => {
      if (this.spawnFailed) return;
      if (this.abortController.signal.aborted)
        this.forwardedAbort.abort(this.abortController.signal.reason);
      else if (this.sdkEndError) this.forwardedAbort.abort(a ?? this.sdkEndError);
    };
    if (S && w && !S.killed) {
      let E = process.platform === "win32",
        k = (R, P) => {
          if (this.spawnFailed || R.exitCode !== null || R.signalCode != null) {
            P();
            return;
          }
          if (E) {
            setTimeout(
              (N, O) => {
                if (N.exitCode === null) N.kill("SIGKILL");
                O();
              },
              5000,
              R,
              P,
            ).unref();
            return;
          }
          (R.kill("SIGTERM"),
            setTimeout(
              (N) => {
                if (N.exitCode === null) N.kill("SIGKILL");
              },
              5000,
              R,
            ).unref(),
            P());
        };
      if ((S.once("exit", () => yt.untrack(S)), r || l)) setImmediate(k, S, v);
      else setTimeout(k, Si, S, v).unref();
    } else if (S) {
      if (w) S.once("exit", () => yt.untrack(S));
      else yt.untrack(S);
      v();
    }
    this.ready = !1;
  }
  isReady() {
    return this.ready;
  }
  async *readMessages() {
    if (this.spawnPromise) (await this.spawnPromise, (this.spawnPromise = void 0));
    if (this.exitError) throw this.exitError;
    if (!this.processStdout)
      throw Object.assign(Error("ProcessTransport output stream not available"), {
        transportError: "process_output_missing",
      });
    let r = this.processStdout,
      a = new Sr();
    a.on("error", () => {});
    let l = (m) => {
      a.destroy(m);
    };
    r.on("error", l);
    let p = gi({ input: r.pipe(a) }),
      f = this.process
        ? (() => {
            let m = this.process,
              S = () => p.close();
            return (m.on("error", S), () => m.off("error", S));
          })()
        : void 0;
    if (this.exitError) p.close();
    try {
      for await (let m of p)
        if (m.trim()) {
          let S;
          try {
            S = b(m);
          } catch (w) {
            ie(`Non-JSON stdout: ${m}`);
            continue;
          }
          yield S;
        }
      if (this.exitError) throw this.exitError;
      await this.waitForExit();
    } finally {
      (f?.(), p.close(), r.off("error", l), r.unpipe(a), a.destroy());
    }
  }
  endInput() {
    if (this.spawnResolve) {
      this.pendingEndInput = !0;
      return;
    }
    if (this.processStdin) this.processStdin.end();
  }
  async waitForExit() {
    if (this.exitError) throw this.exitError;
    let r = this.process;
    if (!r || (r.exitCode === 0 && !this.sdkEndError) || (r.killed && this.exitEventDelivered)) return;
    return new Promise((a, l) => {
      let p = (m, S) => {
        if (this.abortController.signal.aborted) {
          l(this.exitError ?? Un());
          return;
        }
        if (this.sdkEndError) {
          l(this.sdkEndError);
          return;
        }
        let w = this.getProcessExitError(m, S);
        if (w) l(w);
        else a();
      };
      r.once("exit", p);
      let f = (m) => {
        if (!this.exitError) return;
        (r.off("exit", p), r.off("error", f), l(m));
      };
      (r.on("error", f),
        r.once("exit", () => {
          r.off("error", f);
        }));
    });
  }
}
function Ci(r) {
  return ![".js", ".mjs", ".tsx", ".ts", ".jsx"].some((l) => r.endsWith(l));
}
function Ln(r) {
  return hi(r);
}
function vi(r, a, l) {
  let p = a ? "native binary" : "executable",
    f = Gt(r);
  if (Ln(r)) {
    if (l && !Ln(l))
      return {
        message: `Claude Code ${p} at ${f} exists but failed to launch. The spawn failed (ENOENT) because its working directory does not exist: ${Gt(l)}. Check options.cwd.`,
        telemetryMessage: `Claude Code ${p} could not be started in a missing working directory`,
        errorClass: "executable_launch_failed",
      };
    return {
      message: a
        ? `Claude Code native binary at ${f} exists but failed to launch. This usually means the binary does not match this system's libc — e.g. spawning a musl-linked binary on a glibc Linux host fails because the musl dynamic loader (/lib/ld-musl-*) is missing. Specify a matching binary with options.pathToClaudeCodeExecutable.`
        : `Claude Code executable at ${f} exists but failed to launch.`,
      telemetryMessage: `Claude Code ${p} exists at the configured path but failed to launch`,
      errorClass: "executable_launch_failed",
    };
  }
  return {
    message: a
      ? `Claude Code native binary not found at ${f}. Please ensure Claude Code is installed via native installer or specify a valid path with options.pathToClaudeCodeExecutable.`
      : `Claude Code executable not found at ${f}. Is options.pathToClaudeCodeExecutable set?`,
    telemetryMessage: `Claude Code ${p} not found at the configured path`,
    errorClass: "executable_not_found",
  };
}
function Er(r) {
  let a = Ue(r);
  return a === void 0 ? "" : ` (${a})`;
}
var Bn = "Claude Code process ended by the SDK";
function Ei(r) {
  return W(
    r
      ? Error(`Claude Code process ended by the SDK, which refused the session. ${r.message}`, {
          cause: r,
        })
      : Error(
          "Claude Code process ended by the SDK because the query was closed before the session started",
        ),
    { telemetryMessage: Bn, errorClass: "aborted" },
  );
}
function bt() {
  return W(new je("Claude Code process aborted by user"), {
    telemetryMessage: "Claude Code process aborted by user",
    errorClass: "aborted",
  });
}
function Un() {
  return W(new je("Operation aborted"), {
    telemetryMessage: "Operation aborted",
    errorClass: "aborted",
  });
}
function Kn(r, a, l) {
  let p = Error(r + a + (l ? `. stderr: ${l}` : ""));
  if (a === "")
    (Object.defineProperty(p, "sentence", Fn(r)), Object.defineProperty(p, "stderrTail", Fn(l)));
  return p;
}
function Fn(r) {
  let a = Object.create(null);
  return ((a.value = r), (a.writable = !0), (a.configurable = !0), a);
}
function jn(r, a) {
  let l = Object.hasOwn(r, a) ? Reflect.get(r, a) : void 0;
  return typeof l === "string" ? l : void 0;
}
function ki(r) {
  let a = Object.hasOwn(r, "exitCode") ? Reflect.get(r, "exitCode") : void 0;
  return typeof a === "number" ? a : void 0;
}
function Ri(r) {
  return typeof Reflect.get(r, "unref") === "function";
}
import { existsSync as Ai } from "fs";
var nt = "@anthropic-ai/claude-agent-sdk";
function Ti() {
  if (process.platform !== "linux") return !1;
  let r = typeof process.report?.getReport === "function" ? process.report.getReport() : null;
  return r != null && r.header?.glibcVersionRuntime === void 0;
}
function zn(r, a = {}) {
  let l = a.platform ?? process.platform,
    p = a.arch ?? process.arch,
    f = a.exists ?? Ai,
    m = a.preferMusl ?? Ti(),
    S = "claude",
    w = l === "win32" ? ".exe" : "",
    E = (
      l === "android"
        ? [`${nt}-linux-${p}-android`]
        : l === "linux"
          ? m
            ? [`${nt}-linux-${p}-musl`, `${nt}-linux-${p}`]
            : [`${nt}-linux-${p}`, `${nt}-linux-${p}-musl`]
          : [`${nt}-${l}-${p}`]
    ).map((k) => `${k}/claude${w}`);
  for (let k of E)
    try {
      let R = r(k);
      if (f(R)) return R;
    } catch {}
  return null;
}
function $n({ supportedDialogKinds: r, onUserDialog: a }) {
  if (r !== void 0 && r.length > 0 && !a)
    throw Error(
      "supportedDialogKinds requires an onUserDialog callback -- declaring dialog kinds without a handler would park dialogs nothing can answer. Provide onUserDialog, or omit supportedDialogKinds.",
    );
}
i();
function Gn({ hooks: r, jsonSchema: a, initConfig: l }) {
  let p = "hooks";
  try {
    let f = {
      hooks: Object.entries(r ?? {}).map(([m, S]) => {
        if (!S) return [];
        if (!Array.isArray(S))
          throw new g(
            `hooks.${m} must be an array of matchers`,
            "A hook event is not an array of matchers",
          );
        return S.map((w, v) => {
          if (!Array.isArray(w?.hooks))
            throw new g(
              `hooks.${m}[${v}].hooks must be an array of callbacks`,
              "A hook matcher's hooks are not an array",
            );
          return {
            matcher: w.matcher,
            timeout: w.timeout,
            onFailure: w.onFailure,
            whenUnanswered: w.whenUnanswered,
            contextOnly: w.contextOnly,
            replacedByFrame: w.replacedByFrame,
            observesOnly: w.observesOnly,
            judgesSaves: w.judgesSaves,
          };
        });
      }),
      "outputFormat or jsonSchema": a,
      ...l,
    };
    for (let [m, S] of Object.entries(f)) ((p = m), s(S));
  } catch (f) {
    let [m] = C(f).split(`
`);
    throw new g(
      `The session was not started, because the ${p} option can't be sent to Claude Code: ${m?.replace(/\.$/, "")}. Fix that value and try again.`,
      "The session was not started: its initialize request can't be sent",
    );
  }
}
var Pi = Symbol.for("claude-agent-sdk.host-frame"),
  Oi = new Set([
    "bash_command",
    "control_request",
    "control_response",
    "control_cancel_request",
    "queued_notification",
    "session_notice",
    "workflow_launch",
  ]);
function Mi(r) {
  if (
    r ===
    `undefined
`
  )
    return;
  try {
    return Object(b(r)).type;
  } catch {
    throw TypeError(
      "A prompt item could not be read back as JSON, so it was not sent. Send SDKUserMessage items.",
    );
  }
}
function Wn(r, a, l) {
  let p = Mi(r);
  if (p === "update_environment_variables") return l || { ...Object(a) }[Pi] === !0 ? "write" : "skip";
  if (Oi.has(p))
    throw TypeError("A prompt stream may not carry control messages. Send SDKUserMessage items.");
  return "write";
}
var Di = ["signed_out", "identity_changed", "transient", "refresh_failed"];
function Vn(r) {
  return Di.some((a) => a === r);
}
var Ut = 600000;
var Yn = "host_closing";
mn();
i();
var Qn = 600000;
var Kt = ["SessionStart", "Setup"];
var Ct = 60000,
  xi = Qn,
  Rr = Ct + xi,
  Ii = "startupHooksOpen",
  Ni = 64;
class Ar {
  clock;
  onRunning;
  limitMs;
  countedLeftMs;
  uncountedLeftMs;
  uncountedMs = 0;
  counting = !0;
  armedAtMs = 0;
  cancelTimer;
  rejectExpired;
  followed = new Set();
  unfollowedOpen = 0;
  reportedEvents = new Set();
  reported = 0;
  signingIn = !1;
  reportedSignIn = !1;
  constructor(r, a = Ht, l, p = Ct) {
    this.clock = a;
    this.onRunning = l;
    ((this.limitMs = r ?? p),
      (this.countedLeftMs = this.limitMs),
      (this.uncountedLeftMs = r == null ? Rr - p : 0));
  }
  race(r) {
    let a = new Promise((l, p) => {
      this.rejectExpired = p;
    });
    return (this.arm(), Promise.race([r, a]).finally(() => this.end()));
  }
  note(r) {
    if (this.rejectExpired === void 0) return;
    if (r.type === "auth_status") {
      if (((this.signingIn = r.isAuthenticating), this.signingIn))
        ((this.reportedSignIn = !0), this.stopCounting());
      else if (!this.counting) this.countAgain();
      return;
    }
    if (r.type !== "system") return;
    switch (r.subtype) {
      case "hook_started":
        if (!Kt.includes(r.hook_event) || this.followed.has(r.hook_id)) return;
        if (this.followed.size < Ni) this.followed.add(r.hook_id);
        else this.unfollowedOpen++;
        (this.reportedEvents.add(r.hook_event),
          this.reported++,
          this.stopCounting(),
          this.onRunning?.(this.open()));
        return;
      case "hook_response":
        if (!this.followed.delete(r.hook_id)) {
          if (this.unfollowedOpen === 0 || !Kt.includes(r.hook_event)) return;
          this.unfollowedOpen--;
        }
        if (!this.counting) this.countAgain();
        this.onRunning?.(this.open());
        return;
      default:
        return;
    }
  }
  open() {
    return this.followed.size + this.unfollowedOpen;
  }
  stopCounting() {
    if (this.counting && this.uncountedLeftMs > 0)
      ((this.countedLeftMs = Math.max(0, this.countedLeftMs - this.armedForMs())),
        (this.counting = !1),
        this.arm());
  }
  armedForMs() {
    return this.clock.monotonicNow() - this.armedAtMs;
  }
  arm() {
    if ((this.cancelTimer?.(), (this.armedAtMs = this.clock.monotonicNow()), !this.counting)) {
      this.cancelTimer = this.clock.setTimeout(() => this.countAgain(), this.uncountedLeftMs);
      return;
    }
    let r = Math.min(this.countedLeftMs, wt);
    this.cancelTimer = this.clock.setTimeout(() => {
      if (((this.countedLeftMs -= r), this.countedLeftMs > 0)) this.arm();
      else this.expire();
    }, r);
  }
  countAgain() {
    let r = Math.min(Math.max(0, this.armedForMs()), this.uncountedLeftMs);
    ((this.uncountedLeftMs -= r),
      (this.uncountedMs += r),
      (this.counting = (this.open() === 0 && !this.signingIn) || this.uncountedLeftMs <= 0),
      this.arm());
  }
  expire() {
    let r = this.rejectExpired,
      a = `Subprocess initialization did not complete within ${this.limitMs}ms`,
      l = Kt.join(" or "),
      p = Math.round(this.uncountedMs / 1000),
      f = this.open(),
      m = `${this.reported} ${[...this.reportedEvents].join(" and ")} ${Ee(this.reported, "hook")}`,
      S = [
        `${a}.`,
        ...(p > 0
          ? [
              `Not counted: ${p} ${Ee(p, "second")} in which Claude Code reported a ${this.reportedSignIn ? "sign-in command or a " : ""}${l} hook running.`,
            ]
          : []),
        this.reported === 0
          ? `Claude Code did not answer the initialize request and reported no ${l} hook running. Slow plugins, MCP servers, hooks that Claude Code does not report, disks or network can each cause this.`
          : f === 0
            ? `Claude Code reported ${m}, which ${this.reported === 1 ? "" : "all "}finished, and then did not answer the initialize request. Slow plugins, MCP servers, hooks that Claude Code does not report, disks or network can each cause this.`
            : `Claude Code reported ${m}, ${this.reported === 1 ? "which had not finished" : f === this.reported ? "none of which had finished" : `${f} of which had not finished`}, and did not answer the initialize request. A hook that runs in the background counts as not finished until it ends. Check ${this.reported === 1 ? "this hook" : "these hooks"} first, then authentication and network connectivity.`,
      ],
      w = Object.assign(
        W(Error(S.join(" ")), { telemetryMessage: a, errorClass: "initialize_timeout" }),
        { [Ii]: f },
      );
    (this.end(), r?.(w));
  }
  end() {
    (this.cancelTimer?.(), (this.cancelTimer = void 0), (this.rejectExpired = void 0));
  }
}
L();
var Li = "CLAUDE_SDK_PROMPT_HISTORY_ITEM_DEPRECATED";
function Xn(r) {
  if (!r.includes('"assistant"') && !r.includes('"compact_boundary"')) return !1;
  let { type: a, subtype: l } = Object(b(r)),
    p =
      a === "assistant"
        ? "an assistant message"
        : a === "system" && l === "compact_boundary"
          ? "a compact_boundary system message"
          : void 0;
  if (p === void 0) return !1;
  let f = `The messages given to query() or streamInput() included ${p}. Sending conversation history this way is deprecated, and a later release will refuse it with a TypeError. To continue an earlier conversation, pass its session ID in the resume option, and pass only user messages.`;
  if (typeof process < "u" && typeof process.emitWarning === "function")
    process.emitWarning(f, { code: Li });
  else console.warn(f);
  return !0;
}
var Jn = "SDK MCP server not found";
var Zn = "No hook callback found for ID";
class Tr {
  returned;
  queue = [];
  readResolve;
  readReject;
  isDone = !1;
  hasError;
  started = !1;
  onEnqueue;
  constructor(r) {
    this.returned = r;
  }
  get ended() {
    return this.isDone;
  }
  [Symbol.asyncIterator]() {
    if (this.started) throw Error("Stream can only be iterated once");
    return ((this.started = !0), this);
  }
  next() {
    if (this.queue.length > 0) return Promise.resolve({ done: !1, value: this.queue.shift() });
    if (this.isDone) return Promise.resolve({ done: !0, value: void 0 });
    if (this.hasError) return Promise.reject(this.hasError);
    return new Promise((r, a) => {
      ((this.readResolve = r), (this.readReject = a));
    });
  }
  get readerIsWaiting() {
    return this.readResolve !== void 0 && !this.isDone;
  }
  enqueue(r) {
    if ((this.onEnqueue?.(r), this.readResolve)) {
      let a = this.readResolve;
      ((this.readResolve = void 0), (this.readReject = void 0), a({ done: !1, value: r }));
    } else this.queue.push(r);
  }
  dropNewestQueued(r) {
    let a = this.queue.findLastIndex(r);
    if (a !== -1) this.queue.splice(a, 1);
  }
  done() {
    if (((this.isDone = !0), this.readResolve)) {
      let r = this.readResolve;
      ((this.readResolve = void 0), (this.readReject = void 0), r({ done: !0, value: void 0 }));
    }
  }
  error(r) {
    if (((this.hasError = r), this.readReject)) {
      let a = this.readReject;
      ((this.readResolve = void 0), (this.readReject = void 0), a(r));
    }
  }
  return() {
    if (((this.isDone = !0), this.returned)) this.returned();
    return Promise.resolve({ done: !0, value: void 0 });
  }
}
var Pr = "startup_mark",
  es = "startupMark",
  rs = "startupMarkAgeMs",
  ss = 64;
Me();
function os(r) {
  return "method" in r && "id" in r && r.id !== null;
}
var is = Object.freeze({}),
  as = Object.freeze({
    name: "claude-code",
    title: "Claude Code",
    description: "Anthropic's agentic coding tool",
    websiteUrl: "https://claude.com/claude-code",
  });
var bu = Symbol("swallow");
class Or {
  sendMcpMessage;
  isClosed = !1;
  constructor(r) {
    this.sendMcpMessage = r;
  }
  onclose;
  onerror;
  onmessage;
  async start() {}
  async send(r) {
    if (this.isClosed) throw Error("Transport is closed");
    this.sendMcpMessage(r);
  }
  async close() {
    if (this.isClosed) return;
    ((this.isClosed = !0), this.onclose?.());
  }
}
var ls = ["remote_tool_call", "remote_plumbing_call", "remote_tools_probe", "remote_tools_reannounce"];
var ds = "2025-11-25";
var ku = Symbol("callEndUnknown");
var Ui = "notifications/tools/list_changed";
function us(r) {
  return e(r) && !("id" in r) && r.method === Ui;
}
function Ft(r) {
  return typeof r === "number" && Number.isInteger(r) && r > 0 ? r : void 0;
}
var Ki = { always_allow: !0, always_ask: !0, always_deny: !0 };
function Fi(r) {
  return typeof r === "string" && Object.hasOwn(Ki, r);
}
function ps(r) {
  if (!e(r) || typeof r.name !== "string") return;
  let { name: a, permission_policy: l } = r;
  if (l === void 0) return { policy: { name: a }, rewritten: !1 };
  return Fi(l)
    ? { policy: { name: a, permission_policy: l }, rewritten: !1 }
    : { policy: { name: a, permission_policy: "always_ask" }, rewritten: !0 };
}
function fs(r, a) {
  if (r === void 0 || a === void 0) return r === a;
  return (
    r.length === a.length &&
    r.every((l, p) => l.name === a[p]?.name && l.permission_policy === a[p]?.permission_policy)
  );
}
var ji = 64,
  Hi = 128,
  qi = 16,
  Bi = 128;
function cs(r, a, l) {
  if (!Array.isArray(r) || r.length > a) return;
  let p = r.filter((f) => typeof f === "string" && f.length <= l);
  return p.length === r.length ? p : void 0;
}
function Mr(r) {
  if (!e(r)) return { settings: {}, ignored: [] };
  let {
      timeout: a,
      disableAutoBackground: l,
      tools: p,
      connectorId: f,
      autoModeVerdictTools: m,
      remoteControlMetaKeys: S,
      dataFlowServer: w,
      onPersonsMachine: v,
    } = r,
    E = Ft(a),
    k = [];
  if (a !== void 0 && E === void 0) k.push("timeout");
  if (l !== void 0 && typeof l !== "boolean") k.push("disableAutoBackground");
  let R = zi(p);
  if (Dr(r) !== void 0) k.push("tools");
  let P = typeof f === "string" && f !== "";
  if (f !== void 0 && !P) k.push("connectorId");
  let N = cs(m, ji, Hi);
  if (m !== void 0 && N === void 0) k.push("autoModeVerdictTools");
  let O = cs(S, qi, Bi);
  if (S !== void 0 && O === void 0) k.push("remoteControlMetaKeys");
  let I = In(w),
    G = f === void 0 || I?.type === "claude_ai_connector" ? I : void 0;
  if (w !== void 0 && G === void 0) k.push("dataFlowServer");
  let x = e(v) ? v.exceptTools : void 0,
    q = Array.isArray(x) && x.every((se) => typeof se === "string") ? [...x] : [];
  return {
    settings: {
      ...(E !== void 0 && { timeout: E }),
      ...(l === !0 && { disableAutoBackground: l }),
      ...(R !== void 0 && { tools: R }),
      ...(P && { connectorId: f }),
      ...(N !== void 0 && { autoModeVerdictTools: N }),
      ...(O !== void 0 && { remoteControlMetaKeys: O }),
      ...(G !== void 0 && { dataFlowServer: G }),
      ...(v !== void 0 && { onPersonsMachine: { exceptTools: q } }),
    },
    ignored: k,
  };
}
function Dr(r) {
  let a = e(r) ? r.tools : void 0;
  if (a === void 0) return;
  if (!Array.isArray(a)) return { kind: "not_a_list" };
  let l = 0,
    p = 0;
  for (let f of a) {
    let m = ps(f);
    if (m === void 0) l++;
    else if (m.rewritten) p++;
  }
  return l + p > 0 ? { kind: "entries", dropped: l, rewritten: p, kept: a.length - l } : void 0;
}
function ms(r) {
  if (r.kind === "not_a_list") return "tools[] is not a list; no per-tool policy taken";
  let a = [];
  if (r.dropped > 0)
    a.push(`dropped ${r.dropped} malformed tools[] ${r.dropped === 1 ? "entry" : "entries"}`);
  if (r.rewritten > 0)
    a.push(
      `read ${r.rewritten} tools[] ${r.rewritten === 1 ? "entry" : "entries"} with an invalid permission_policy as always_ask`,
    );
  return `${a.join(", ")}; kept ${r.kept}`;
}
function zi(r) {
  if (!Array.isArray(r)) return;
  let a = [];
  for (let l of r) {
    let p = ps(l);
    if (p !== void 0) a.push(p.policy);
  }
  return a;
}
i();
class qt extends Wr {
  errorCode;
  constructor(r, a, l, p) {
    super(r, a, p);
    this.errorCode = l;
  }
}
i();
var hs = 250,
  $i = new Set(["interrupt", "cancel_async_message", "update_queued_message"]),
  Gi = new Set(["interrupt", "end_session", "cancel_async_message"]),
  Wi = new Set(["initialize", "get_binary_version"]),
  Vi = "CLAUDE_SDK_MCP_SERVERS_NOT_APPLIED",
  Yi = "CLAUDE_SDK_ENV_UPDATE_SKIPPED",
  st = "sdk-manifest-capture:",
  Ye = Symbol("suppressControlResponse");
function gs(r, a, l) {
  for (let p of l) {
    let f = p === "tools" ? Dr(a) : void 0;
    t(
      f
        ? `[Query] MCP server '${r}': ${ms(f)}`
        : `[Query] MCP server '${r}': ignoring malformed ${p} in its config`,
    );
  }
}
class vt {
  transport;
  isSingleUserTurn;
  canUseTool;
  hooks;
  abortController;
  jsonSchema;
  initConfig;
  onElicitation;
  getOAuthToken;
  getHostAuthToken;
  onUserDialog;
  verbatimPrompts;
  runEndCeilingMs;
  allowsCredentialFrames;
  pendingControlResponses = new Map();
  unmatchedControlResponses = new Map();
  static UNMATCHED_CONTROL_RESPONSES_MAX = 1024;
  answeredRequestIds = new Set();
  cleanupPerformed = !1;
  cleanupCause;
  sdkMessages;
  inputStream = new Tr();
  refusal;
  hasWarnedOfSkippedUpdate = !1;
  initialization;
  cancelControllers = new Map();
  hookCallbacks = new Map();
  nextCallbackId = 0;
  initHooksPayload;
  hostMatcherOf = new WeakMap();
  sdkMcpServers = new Map();
  initializeWritten;
  initializeHasBeenWritten = !1;
  markInitializeWritten;
  warnedOfHistoryItem = !1;
  writingFirstInitialize = !1;
  promptHold;
  heldStopWrites = new Set();
  stopSdkMcpManifestCapture;
  sdkMcpToolsChangedDuringCapture = new Set();
  pendingMcpResponses = new Map();
  runEndedResolve;
  runEnded = !1;
  resultReceived = !1;
  startupMark;
  runEndCeilingTimer;
  sessionState;
  lastErrorResult;
  lastStartupFailureReason;
  lastStartupFailureLabelLength;
  resumeFailed = !1;
  sessionStopped = !1;
  errorBeforeModelLessTurns;
  modelLessTurnEnded = !1;
  latestCommands;
  frameObserver;
  transcriptMirrorBatcher;
  cleanupCallbacks = [];
  cleanupPromise;
  setIsSingleUserTurn(r) {
    this.isSingleUserTurn = r;
  }
  setTranscriptMirrorBatcher(r) {
    this.transcriptMirrorBatcher = r;
  }
  reportMirrorError(r, a) {
    let l = {
      type: "system",
      subtype: "mirror_error",
      error: a,
      key: r,
      uuid: _t(),
      session_id: r.sessionId,
    };
    this.inputStream.enqueue(l);
  }
  addCleanupCallback(r) {
    if (this.cleanupPerformed) r();
    else this.cleanupCallbacks.push(r);
  }
  isClosed() {
    return this.cleanupPerformed;
  }
  hasBidirectionalNeeds() {
    return (
      this.sdkMcpServers.size > 0 ||
      (this.hooks !== void 0 && Object.keys(this.hooks).length > 0) ||
      this.canUseTool !== void 0 ||
      this.onElicitation !== void 0 ||
      this.onUserDialog !== void 0 ||
      this.getOAuthToken !== void 0 ||
      this.getHostAuthToken !== void 0 ||
      this.workSecretAnswerer !== void 0
    );
  }
  remoteControlCallGeneration = 0;
  uiHost;
  workSecretAnswerer;
  constructor(r, a, l, p, f, m = new Map(), S, w, v, E, k, R, P = !1, N = Ut, O = !1) {
    this.transport = r;
    this.isSingleUserTurn = a;
    this.canUseTool = l;
    this.hooks = p;
    this.abortController = f;
    this.jsonSchema = S;
    this.initConfig = w;
    this.onElicitation = v;
    this.getOAuthToken = E;
    this.getHostAuthToken = k;
    this.onUserDialog = R;
    this.verbatimPrompts = P;
    this.runEndCeilingMs = N;
    this.allowsCredentialFrames = O;
    for (let [I, G] of m) this.connectSdkMcpServer(I, G);
    if (
      ((this.sdkMessages = this.readSdkMessages()),
      this.readMessages(),
      (this.initializeWritten = new Promise((I) => {
        this.markInitializeWritten = () => {
          ((this.initializeHasBeenWritten = !0), I());
        };
      })),
      (this.initialization = this.initialize({ first: !0 })),
      this.initialization.catch(() => {}),
      this.hasHookSetToBlock() || this.sendsLaunchFields())
    ) {
      let I = this.hasHookSetToBlock()
          ? Error(
              'Claude Code did not answer initialize, so a hook set to onFailure: "block" could not be confirmed and the prompt was not sent. Check the connection and start a new session.',
            )
          : this.initConfig?.managedSettings !== void 0
            ? Error(
                "Claude Code did not answer initialize, so the managed settings could not be confirmed and the prompt was not sent. Start a new session.",
              )
            : this.initConfig?.settings !== void 0 ||
                this.initConfig?.disallowedTools !== void 0 ||
                this.initConfig?.additionalDirectories !== void 0
              ? Error(
                  "Claude Code did not answer initialize, so the values sent in it could not be confirmed and the prompt was not sent. Start a new session.",
                )
              : void 0,
        G = I === void 0 ? void 0 : setTimeout((x) => void this.cleanup(x, { refused: !0 }), Rr, I);
      (G?.unref?.(),
        (this.promptHold = this.initialization.then(
          () => (clearTimeout(G), !0),
          (x) => (clearTimeout(G), this.cleanup(x), !1),
        )),
        this.writeBehindPromptHold(this.promptHold, () => {}));
    }
  }
  writeBehindPromptHold(r, a) {
    let l = r.then(async (f) => {
        if (!f || this.cleanupPerformed || this.abortController?.signal.aborted) return !1;
        return (await a(), !0);
      }),
      p = l
        .catch(() => !0)
        .then((f) => {
          if (f && this.promptHold === p) this.promptHold = void 0;
          return f;
        });
    return ((this.promptHold = p), l);
  }
  hasHookSetToBlock() {
    return Object.values(this.hooks ?? {}).some(
      (r) => Array.isArray(r) && r.some((a) => a?.onFailure != null && a.onFailure !== "continue"),
    );
  }
  sendsLaunchFields() {
    return (
      this.initConfig?.managedSettings !== void 0 ||
      this.initConfig?.settings !== void 0 ||
      this.initConfig?.disallowedTools !== void 0 ||
      this.initConfig?.additionalDirectories !== void 0 ||
      this.initConfig?.mcpServers !== void 0
    );
  }
  setError(r) {
    if (this.resumeFailed) Object.assign(r, { resumeFailed: !0 });
    if (this.sessionStopped) Object.assign(r, { sessionStopped: !0 });
    this.inputStream.error(this.refusal ?? this.cleanupCause ?? r);
  }
  setFrameObserver(r) {
    this.frameObserver = r;
  }
  dropUnreadHookProgress(r) {
    this.inputStream.dropNewestQueued(
      (a) =>
        a.type === "system" && a.subtype === "hook_progress" && a.hook_id === r && a.backgrounded !== !0,
    );
  }
  async stopTask(r) {
    await this.request({ subtype: "stop_task", task_id: r });
  }
  async backgroundTasks(r) {
    return (
      (await this.request({ subtype: "background_tasks", tool_use_id: r })).response.backgrounded ?? !0
    );
  }
  close() {
    this.cleanup();
  }
  cleanup(r, { refused: a = !1, outputEnded: l = !1 } = {}) {
    if ((this.clearRunEndCeiling(), r !== void 0 || l || !this.initializeHasBeenWritten))
      this.heldStopWrites.clear();
    if (this.cleanupPromise) return this.cleanupPromise;
    return (
      (this.cleanupPerformed = !0),
      (this.cleanupCause = r),
      this.stopSdkMcpManifestCapture?.(),
      (this.cleanupPromise = this.performCleanup(r, a)),
      this.cleanupPromise
    );
  }
  async performCleanup(r, a) {
    for (let p of this.cleanupCallbacks)
      try {
        p();
      } catch {}
    this.cleanupCallbacks = [];
    let l = !1;
    if (a && r !== void 0 && this.transport.closeNow)
      try {
        (this.transport.closeNow(r), (l = !0));
      } catch (p) {
        t(`[Query.cleanup] transport.closeNow() failed: ${C(p)}`, { level: "error" });
      }
    if (this.transcriptMirrorBatcher)
      try {
        await this.transcriptMirrorBatcher.flush();
      } catch {}
    try {
      for (let p of this.cancelControllers.values()) p.abort();
      if ((this.cancelControllers.clear(), !this.abortController?.signal.aborted))
        for (let p of [...this.heldStopWrites])
          try {
            Promise.resolve(p()).catch(() => {});
          } catch {}
      if ((this.heldStopWrites.clear(), !l)) this.transport.close();
    } catch (p) {
      t(`[Query.cleanup] transport.close() failed: ${C(p)}`, { level: "error" });
    }
    try {
      let p = r ?? xr();
      for (let { reject: f } of this.pendingControlResponses.values()) f(p);
      (this.pendingControlResponses.clear(),
        this.unmatchedControlResponses.clear(),
        this.answeredRequestIds.clear());
      for (let { reject: f } of this.pendingMcpResponses.values()) f(p);
      (this.pendingMcpResponses.clear(), this.hookCallbacks.clear());
      for (let { transport: f } of this.sdkMcpServers.values()) f.close().catch(() => {});
      if ((this.sdkMcpServers.clear(), r)) this.setError(r);
      else this.inputStream.done();
    } catch (p) {}
    if (this.transport.waitForExit) {
      let p = new AbortController();
      try {
        await Promise.race([this.transport.waitForExit(), M(2000, p.signal)]);
      } catch {
      } finally {
        p.abort();
      }
    }
  }
  next(...[r]) {
    return this.sdkMessages.next(...[r]);
  }
  async return(r) {
    return (await this.cleanup(), this.sdkMessages.return(r));
  }
  async throw(r) {
    return (await this.cleanup(), this.sdkMessages.throw(r));
  }
  [Symbol.asyncIterator]() {
    return this.sdkMessages;
  }
  async [Symbol.asyncDispose]() {
    await this.cleanup();
  }
  async readMessages() {
    try {
      for await (let r of this.transport.readMessages()) {
        if (r.type === "control_response") {
          let a = this.pendingControlResponses.get(r.response.request_id);
          if (a) a.handler(r.response);
          else if (!this.answeredRequestIds.delete(r.response.request_id)) {
            if (this.unmatchedControlResponses.size >= vt.UNMATCHED_CONTROL_RESPONSES_MAX) {
              let l = this.unmatchedControlResponses.keys().next().value;
              if (l !== void 0) this.unmatchedControlResponses.delete(l);
            }
            this.unmatchedControlResponses.set(r.response.request_id, r.response);
          }
          continue;
        } else if (r.type === "control_request") {
          this.handleControlRequest(r);
          continue;
        } else if (r.type === "control_cancel_request") {
          this.handleControlCancelRequest(r);
          continue;
        } else if (r.type === "keep_alive") {
          if (Pr in r) {
            let a = r[Pr];
            if (typeof a === "string" && a.length <= ss)
              this.startupMark = { mark: a, atMs: Date.now() };
          }
          continue;
        } else if (r.type === "transcript_mirror") {
          this.transcriptMirrorBatcher?.enqueue(r.filePath, r.entries);
          continue;
        }
        if (r.type === "system" && r.subtype === "commands_changed" && Array.isArray(r.commands))
          this.latestCommands = r.commands;
        if (
          r.type === "system" &&
          (r.subtype === "post_turn_summary" ||
            r.subtype === "task_summary" ||
            r.subtype === "session_metadata")
        ) {
          this.inputStream.enqueue(r);
          continue;
        }
        if (r.type === "active_goal") {
          this.inputStream.enqueue(r);
          continue;
        }
        if (r.type === "autocompact_state") {
          this.inputStream.enqueue(r);
          continue;
        }
        if (r.type === "result") {
          if (this.transcriptMirrorBatcher) await this.transcriptMirrorBatcher.flush();
          let a = r.is_error
            ? r.subtype === "success" && r.errors === void 0
              ? r.result
              : (r.errors ?? [])
                  .map((l) => l.trim())
                  .filter(Boolean)
                  .join("; ")
            : void 0;
          if (
            ((this.lastErrorResult = a
              ? {
                  text: a,
                  ...(r.subtype === "success" && {
                    apiError: r.api_error,
                    apiErrorCode: r.api_error_code,
                  }),
                }
              : void 0),
            (this.lastStartupFailureReason =
              r.is_error && "startup_failure_reason" in r && typeof r.startup_failure_reason === "string"
                ? r.startup_failure_reason
                : void 0),
            (this.lastStartupFailureLabelLength =
              "startup_failure_label_length" in r ? r.startup_failure_label_length : void 0),
            (this.resumeFailed = "resume_failed" in r && r.resume_failed === !0),
            (this.sessionStopped = "session_stopped" in r && r.session_stopped === !0),
            (this.modelLessTurnEnded =
              r.subtype === "success" && !r.is_error && r.num_turns === 0 && r.result === ""),
            !this.modelLessTurnEnded)
          )
            this.errorBeforeModelLessTurns = this.lastErrorResult;
          if (
            ((this.resultReceived = !0),
            this.sessionState === void 0 ||
              this.sessionState === "idle" ||
              !this.hasBidirectionalNeeds())
          )
            this.endRun();
          else this.armRunEndCeiling();
        } else if (r.type === "system" && r.subtype === "session_state_changed") {
          if (((this.sessionState = r.state), r.state === "idle")) {
            if (this.resultReceived) this.endRun();
          } else if (!(this.isSingleUserTurn && this.runEnded)) {
            if (((this.runEnded = !1), r.state === "requires_action")) this.clearRunEndCeiling();
            else if (this.resultReceived) this.armRunEndCeiling();
          }
          if ("sdk_host_only" in r && r.sdk_host_only === !0) continue;
        } else if (
          !(
            r.type === "system" &&
            (r.subtype === "session_writes_lost" ||
              (String(r.subtype).startsWith("ui_") && "op" in r) ||
              r.subtype === "plugin_install")
          )
        ) {
          if (
            ((this.lastErrorResult = void 0),
            (this.lastStartupFailureReason = void 0),
            (this.lastStartupFailureLabelLength = void 0),
            r.type === "system" && r.subtype === "init")
          )
            this.modelLessTurnEnded = !1;
          else if (
            r.type === "system"
              ? r.subtype === "compact_boundary"
              : r.type !== "rate_limit_event" &&
                !("parent_tool_use_id" in r && r.parent_tool_use_id !== null)
          )
            ((this.errorBeforeModelLessTurns = void 0), (this.modelLessTurnEnded = !1));
          if (
            (r.type === "assistant" || r.type === "stream_event") &&
            r.parent_tool_use_id === null &&
            !(this.isSingleUserTurn && this.runEnded)
          )
            ((this.runEnded = !1), this.clearRunEndCeiling());
        }
        try {
          if (this.frameObserver?.(r) === "taken") continue;
        } catch (a) {
          t(`[Query.readMessages] The frame observer threw: ${C(a)}`, { level: "error" });
        }
        this.inputStream.enqueue(r);
      }
      if (this.transcriptMirrorBatcher) await this.transcriptMirrorBatcher.flush();
      if (!this.refusal && !this.cleanupCause) this.inputStream.done();
      this.cleanup(void 0, { outputEnded: !0 });
    } catch (r) {
      if (this.transcriptMirrorBatcher) await this.transcriptMirrorBatcher.flush();
      let a =
        this.lastErrorResult ?? (this.modelLessTurnEnded ? this.errorBeforeModelLessTurns : void 0);
      if (a !== void 0 && !(r instanceof je) && r?.name !== "SSEHttpError") {
        let l = W(Error(`Claude Code returned an error result: ${a.text}`), {
          telemetryMessage: "Claude Code returned an error result",
          errorClass: "error_result",
          startupFailureReason: this.lastStartupFailureReason,
          startupFailureLabelLength: this.lastStartupFailureLabelLength,
          apiError: a.apiError,
          apiErrorCode: a.apiErrorCode,
        });
        (t(`[Query.readMessages] Replacing exit error with result text. Original: ${C(r)}`),
          this.setError(l),
          this.cleanup(l));
        return;
      }
      (this.setError(r), this.cleanup(r));
    }
  }
  async handleControlRequest(r) {
    if (this.cleanupPerformed) {
      t(
        `[Query.handleControlRequest] Request ${r.request_id} (${r.request.subtype}) arrived after close — skipping`,
      );
      return;
    }
    if (this.cancelControllers.has(r.request_id)) {
      t(
        `[Query.handleControlRequest] Duplicate delivery of in-flight request ${r.request_id} (${r.request.subtype}) — skipping`,
      );
      return;
    }
    let a = new AbortController();
    this.cancelControllers.set(r.request_id, a);
    try {
      let l;
      try {
        let p = await this.processControlRequest(r, a.signal);
        if (this.cleanupPerformed) return;
        if (p === Ye) return;
        let f = {
          type: "control_response",
          response: { subtype: "success", request_id: r.request_id, response: p },
        };
        l =
          s(f) +
          `
`;
      } catch (p) {
        if (this.cleanupPerformed) return;
        let f = {
          type: "control_response",
          response: {
            subtype: "error",
            request_id: r.request_id,
            error: C(p),
            ...(p instanceof qt && { error_code: p.errorCode }),
          },
        };
        l =
          s(f) +
          `
`;
      }
      if (
        (this.answeredRequestIds.add(r.request_id),
        this.answeredRequestIds.size > vt.UNMATCHED_CONTROL_RESPONSES_MAX)
      ) {
        let p = this.answeredRequestIds.values().next().value;
        if (p !== void 0) this.answeredRequestIds.delete(p);
      }
      try {
        await Promise.resolve(this.transport.write(l));
      } catch (p) {
        t(`[Query.handleControlRequest] Response write failed: ${C(p)}`, { level: "error" });
      }
    } finally {
      if (this.cancelControllers.get(r.request_id) === a) this.cancelControllers.delete(r.request_id);
    }
  }
  handleControlCancelRequest(r) {
    let a = this.cancelControllers.get(r.request_id);
    if (a) (a.abort(), this.cancelControllers.delete(r.request_id));
  }
  async processControlRequest(r, a) {
    let l = this.initConfig?.allowedControlRequests;
    if (l && !l.includes(r.request.subtype)) throw Error("Control request not allowed by this host");
    if (ls.some((p) => p === r.request.subtype))
      return (
        t(
          `[Query.processControlRequest] ${r.request.subtype} ${r.request_id} is for the machine serving this session's tools — leaving it unanswered`,
        ),
        Ye
      );
    if (r.request.subtype === "can_use_tool") {
      if (!this.canUseTool) throw Error("canUseTool callback is not provided.");
      let p = r.request.computer_folder,
        f = await this.canUseTool(r.request.tool_name, r.request.input, {
          signal: a,
          suggestions: r.request.permission_suggestions,
          blockedPath: r.request.blocked_path,
          ...(r.request.mcp_server && {
            mcpServer: { name: r.request.mcp_server.name, source: r.request.mcp_server.source },
          }),
          decisionReason: r.request.decision_reason,
          ...(typeof r.request.decision_reason_type === "string" && {
            decisionReasonType: r.request.decision_reason_type,
          }),
          ...(typeof r.request.decision_reason_code === "string" && {
            decisionReasonCode: r.request.decision_reason_code,
          }),
          ...(typeof r.request.server_policy_ask_only === "boolean" && {
            serverPolicyAskOnly: r.request.server_policy_ask_only,
          }),
          ...(typeof r.request.plan_floor_ask_only === "boolean" && {
            planFloorAskOnly: r.request.plan_floor_ask_only,
          }),
          ...(typeof r.request.checked_call_ask_only === "boolean" && {
            checkedCallAskOnly: r.request.checked_call_ask_only,
          }),
          ...(typeof r.request.ask_only_false_cause === "string" && {
            askOnlyFalseCause: r.request.ask_only_false_cause,
          }),
          ...(r.request.server_policy_ask_only === !0 &&
            r.request.turn_in_own_words === !0 && { turnInOwnWords: !0 }),
          title: r.request.title,
          displayName: r.request.display_name,
          description: r.request.description,
          defaultToNo: r.request.default_to_no,
          ...(r.request.non_blocking === !0 && { nonBlocking: !0 }),
          ...(typeof r.request.prompt_question === "string" && {
            promptQuestion: r.request.prompt_question,
          }),
          ...(typeof r.request.prompt_detail === "string" && { promptDetail: r.request.prompt_detail }),
          ...(r.request.auto_mode_unchecked === !0 && { autoModeUnchecked: !0 }),
          suppressAlwaysAllowRule: r.request.suppress_always_allow_rule,
          ...(r.request.managed_rules_only === !0 && { managedRulesOnly: !0 }),
          ...(r.request.no_sandbox === !0 && { noSandbox: !0 }),
          ...(typeof r.request.protected_file === "string" && {
            protectedFile: r.request.protected_file,
          }),
          ...(typeof r.request.link_outside?.path === "string" &&
            typeof r.request.link_outside.landing === "string" && {
              linkOutside: r.request.link_outside,
            }),
          ...(typeof r.request.command_reason === "string" && {
            commandReason: r.request.command_reason,
          }),
          ...(typeof r.request.ask_rule_source === "string" && {
            askRuleSource: r.request.ask_rule_source,
          }),
          ...(typeof r.request.tool_warning === "string" && { toolWarning: r.request.tool_warning }),
          toolUseID: r.request.tool_use_id,
          agentID: r.request.agent_id,
          ...(typeof r.request.plugin === "string" && { plugin: r.request.plugin }),
          requestId: r.request_id,
          ...(typeof r.request.requires_user_interaction === "boolean" && {
            requiresUserInteraction: r.request.requires_user_interaction,
          }),
          ...(typeof r.request.server_prompt === "string" && { serverPrompt: r.request.server_prompt }),
          ...(typeof p === "object" &&
            p !== null &&
            "path" in p &&
            typeof p.path === "string" &&
            "computer_name" in p &&
            typeof p.computer_name === "string" && {
              computerFolder: { path: p.path, computer_name: p.computer_name },
            }),
          ...(r.request.matched_ask_rule && {
            matchedAskRule: {
              source: r.request.matched_ask_rule.source,
              toolName: r.request.matched_ask_rule.tool_name,
              ...(r.request.matched_ask_rule.rule_content !== void 0 && {
                ruleContent: r.request.matched_ask_rule.rule_content,
              }),
            },
          }),
        });
      if (f === null) return Ye;
      return { ...f, toolUseID: r.request.tool_use_id };
    } else if (r.request.subtype === "hook_callback") {
      if (!this.initializeHasBeenWritten) {
        if ((await this.initializeWritten, this.cleanupPerformed || a.aborted)) return Ye;
      }
      return await this.handleHookCallbacks(
        r.request.callback_id,
        r.request.input,
        r.request.tool_use_id,
        a,
      );
    } else if (r.request.subtype === "mcp_message") {
      let p = r.request,
        f = this.sdkMcpServers.get(p.server_name)?.transport;
      if (!f) throw Error(`${Jn}: ${p.server_name}`);
      if (os(p.message))
        return { mcp_response: await this.handleMcpControlRequest(p.server_name, p, f) };
      else {
        if (f.onmessage) f.onmessage(p.message);
        return { mcp_response: { jsonrpc: "2.0", result: {}, id: 0 } };
      }
    } else if (r.request.subtype === "elicitation") {
      let p = r.request;
      if (this.onElicitation) {
        let f = await this.onElicitation(
          {
            serverName: p.mcp_server_name,
            message: p.message,
            mode: p.mode,
            url: p.url,
            elicitationId: p.elicitation_id,
            requestedSchema: p.requested_schema,
            title: p.title,
            displayName: p.display_name,
            description: p.description,
          },
          { signal: a, requestId: r.request_id },
        );
        if (f === null) return Ye;
        return f;
      }
      return { action: "decline" };
    } else if (r.request.subtype === "request_user_dialog") {
      if (this.onUserDialog) {
        let p = await this.onUserDialog(
          {
            dialogKind: r.request.dialog_kind,
            payload: r.request.payload,
            toolUseID: r.request.tool_use_id,
          },
          { signal: a, requestId: r.request_id },
        );
        if (p === null) return Ye;
        return p;
      }
      return (
        t(
          `[Query] No onUserDialog handler for request_user_dialog (kind=${r.request.dialog_kind}) — staying silent so a capable client (or the worker's park deadline) settles it`,
        ),
        X("tengu_request_user_dialog_response_ignored", { shape: Ae("auto_cancel") }),
        Ye
      );
    } else if (r.request.subtype === "oauth_token_refresh") {
      if (!this.getOAuthToken) throw Error("getOAuthToken callback is not provided.");
      let p,
        f =
          (await this.getOAuthToken({
            signal: a,
            onDecline: (m) => {
              if (Vn(m)) p = m;
            },
            ...(r.request.kind !== void 0 && { kind: r.request.kind }),
            ...((r.request.token_state === "refused" || r.request.token_state === "not_refused") && {
              tokenState: r.request.token_state,
            }),
            ...(r.request.token_state === "refused" &&
              (r.request.refused_call === "model" ||
                r.request.refused_call === "connector" ||
                r.request.refused_call === "other") && { refusedCall: r.request.refused_call }),
            ...(Array.isArray(r.request.refused_bearer_sha256) && {
              refusedBearerSha256: r.request.refused_bearer_sha256,
            }),
          })) ?? null;
      return f === null && p !== void 0 ? { accessToken: f, reason: p } : { accessToken: f };
    } else if (r.request.subtype === "host_auth_token_refresh") {
      if (!this.getHostAuthToken) throw Error("getHostAuthToken callback is not provided.");
      let p =
        (await this.getHostAuthToken({
          signal: a,
          status: r.request.status,
          ...(r.request.token_state === "not_refused" && { tokenState: r.request.token_state }),
          ...(r.request.has_waited !== void 0 && r.request.has_waited !== !1 && { hasWaited: !0 }),
        })) ?? null;
      return typeof p === "string" || p === null ? { authToken: p } : p;
    } else if (r.request.subtype === "remote_control_work_secret") {
      let p = this.workSecretAnswerer;
      if (!p) throw Error("refreshWorkSecret callback is not provided.");
      if (!_s(p.sessionId, r.request.session_id))
        throw Error("remote_control_work_secret names a session this host did not attach.");
      return { work_secret: (await p.refresh(p.sessionId, { signal: a })) || null };
    }
    if (r.request.subtype === "ui_copy" && this.uiHost?.copy) {
      let { subtype: p, ...f } = r.request;
      return this.uiHost.copy(f, { signal: a });
    }
    if (r.request.subtype === "ui_view" && this.uiHost?.view) {
      let { subtype: p, ...f } = r.request;
      return this.uiHost.view(f, { signal: a });
    }
    if (r.request.subtype === "ui_prompt_read" && this.uiHost?.promptRead) {
      let { subtype: p, ...f } = r.request;
      return this.uiHost.promptRead(f, { signal: a });
    }
    if (r.request.subtype === "ui_prompt_fill" && this.uiHost?.promptFill) {
      let { subtype: p, ...f } = r.request;
      return this.uiHost.promptFill(f, { signal: a });
    }
    if (r.request.subtype === "ui_prompt_paint" && this.uiHost?.promptPaint) {
      let { subtype: p, ...f } = r.request;
      return this.uiHost.promptPaint(f, { signal: a });
    }
    if (r.request.subtype === "ui_prompt_suggest" && this.uiHost?.promptSuggest) {
      let { subtype: p, ...f } = r.request;
      return this.uiHost.promptSuggest(f, { signal: a });
    }
    if (r.request.subtype === "ui_read_selection" && this.uiHost?.readSelection) {
      let { subtype: p, ...f } = r.request;
      return this.uiHost.readSelection(f, { signal: a });
    }
    throw new qt(
      "Unsupported control request subtype: " + r.request.subtype,
      "Unsupported control request subtype",
      "unsupported_request",
    );
  }
  async *readSdkMessages() {
    try {
      for await (let r of this.inputStream) (this.transport.markDelivered?.(r), yield r);
    } finally {
      await this.cleanup();
    }
  }
  async initialize({ first: r } = { first: !1 }) {
    if (!r && !this.initializeHasBeenWritten) await this.initializeWritten;
    let a, l;
    try {
      if (r && this.initConfig?.captureSdkMcpManifests === !0 && this.sdkMcpServers.size > 0) {
        a = await this.captureSdkMcpServerManifests();
        for (let w of this.sdkMcpToolsChangedDuringCapture) {
          let v = a !== void 0 && Object.hasOwn(a, w) ? a[w] : void 0;
          if (a !== void 0 && v?.toolsListResult !== void 0)
            a[w] = { initializeResult: v.initializeResult };
        }
      }
      this.sdkMcpToolsChangedDuringCapture.clear();
      let S = this.buildInitializeRequest(a);
      if (this.cleanupPerformed)
        throw this.cleanupCause ?? Error("Query closed before initialize was sent");
      this.writingFirstInitialize = r;
      try {
        l = this.request(S);
      } finally {
        this.writingFirstInitialize = !1;
      }
    } finally {
      if (r) this.markInitializeWritten();
    }
    let f = (await l).response;
    if (this.hasHookSetToBlock()) {
      let S =
        f.hook_on_failure_supported !== !0
          ? Error(
              'The process answering initialize does not honor onFailure on hook matchers, so a hook that fails would not block. Update Claude Code if it is old, or remove onFailure: "block" from your hooks.',
            )
          : r && f.hooks_applied === !1
            ? Error(
                'This session was already running and did not register your hooks, so a hook set to onFailure: "block" would never run. Start a new session, or remove onFailure: "block" from your hooks.',
              )
            : void 0;
      if (S !== void 0) throw (this.cleanup(S, { refused: r }), S);
    }
    if (this.initConfig?.managedSettings !== void 0 && f.managed_settings_applied !== !0) {
      let S = Error(
        "Claude Code did not confirm the managed settings sent with managedSettingsDelivery 'initialize', so the session was ended and no further prompt was sent. For a cloud session, use 'argv', because it does not read this delivery. Otherwise check that no wrapper changes the launch flags or the initialize request.",
      );
      throw (this.cleanup(S, { refused: r }), S);
    }
    let m = [
      ...(this.initConfig?.settings !== void 0 && f.settings_applied !== !0 ? ["settings"] : []),
      ...(this.initConfig?.disallowedTools !== void 0 && f.disallowed_tools_applied !== !0
        ? ["disallowedTools"]
        : []),
      ...(this.initConfig?.additionalDirectories !== void 0 && f.additional_directories_applied !== !0
        ? ["additionalDirectories"]
        : []),
    ];
    if (m.length > 0) {
      let S = Error(
        `Claude Code did not confirm the ${m.join(" and ")} sent in the initialize request, so the session was ended and no further prompt was sent. For a cloud session, set ${m.map((w) => `${w}Delivery`).join(" and ")} to 'argv', because a cloud session does not read them from that request. Otherwise update Claude Code if it is older than this Agent SDK, and check that no wrapper changes the launch flags or the initialize request.`,
      );
      throw (this.cleanup(S, { refused: r }), S);
    }
    if (this.initConfig?.mcpServers !== void 0) {
      let S = f.mcp_servers_applied;
      if (typeof S !== "boolean") {
        let w = typeof f.claude_code_version === "string" ? ` (version ${f.claude_code_version})` : "",
          v = new g(
            `This Claude Code${w} is too old to read MCP servers over stdin, which is how this SDK sends them by default, so the session was ended and no further prompt was sent. Update the Claude Code you start through pathToClaudeCodeExecutable or spawnClaudeCodeProcess to 2.1.326 or newer, stop setting those options to use the bundled one, or set mcpServersDelivery: 'argv', which puts the servers' env and headers on Claude Code's command line, where other users of the machine can read them.`,
            "Claude Code too old to read MCP servers from initialize",
          );
        throw (this.cleanup(v, { refused: r }), v);
      }
      if (!S && r && typeof process < "u")
        process.emitWarning(
          "Claude Code reported that it did not load the MCP servers sent in the initialize request, so this session may be running without them. A cloud session never starts them; otherwise check that no wrapper removes --await-initialize from the launch.",
          { code: Vi },
        );
    }
    if (
      this.initConfig?.plugins !== void 0 &&
      this.initConfig.plugins.length > 0 &&
      f.plugins_applied !== !0
    )
      t(
        `[Query.initialize] Claude Code reported plugins_applied=${String(f.plugins_applied)} for ${this.initConfig.plugins.length} plugins sent in the initialize request; the process is running with the plugins it was launched with.`,
        { level: "warn" },
      );
    return f;
  }
  buildInitializeRequest(r) {
    if (this.hooks && !this.initHooksPayload) {
      this.initHooksPayload = {};
      for (let [m, S] of Ds(this.hooks))
        if (S?.length > 0)
          this.initHooksPayload[m] = S.map((w) => {
            let v = [];
            for (let k of w.hooks) {
              let R = `hook_${this.nextCallbackId++}`;
              (this.hookCallbacks.set(R, k), v.push(R));
            }
            let E = {
              matcher: w.matcher,
              hookCallbackIds: v,
              timeout: w.timeout,
              onFailure: w.onFailure,
              contextOnly: w.contextOnly,
              replacedByFrame: w.replacedByFrame,
              observesOnly: w.observesOnly,
              judgesSaves: w.judgesSaves,
            };
            return (this.hostMatcherOf.set(E, w), E);
          });
    }
    for (let m of Object.values(this.initHooksPayload ?? {}).flat())
      m.whenUnanswered = this.hostMatcherOf.get(m)?.whenUnanswered;
    let a = this.sdkMcpServers.size > 0 ? Array.from(this.sdkMcpServers.keys()) : void 0,
      l = Array.from(this.sdkMcpServers).flatMap(([m, { settings: S }]) =>
        Object.keys(S).length > 0 ? [[m, S]] : [],
      ),
      p = l.length > 0 ? Object.fromEntries(l) : void 0;
    return {
      subtype: "initialize",
      hooks: this.initHooksPayload,
      sdkMcpServers: a,
      sdkMcpServerConfigs: p,
      sdkMcpServerManifests: r,
      jsonSchema: this.jsonSchema,
      systemPrompt:
        typeof this.initConfig?.systemPrompt === "string"
          ? [this.initConfig.systemPrompt]
          : this.initConfig?.systemPrompt,
      appendSystemPrompt: this.initConfig?.appendSystemPrompt,
      planModeInstructions: this.initConfig?.planModeInstructions,
      systemPromptSnapshot: this.initConfig?.systemPromptSnapshot,
      appendSubagentSystemPrompt: this.initConfig?.appendSubagentSystemPrompt,
      toolAliases: this.initConfig?.toolAliases,
      codeRunningMcpTools: this.initConfig?.codeRunningMcpTools,
      excludeDynamicSections: this.initConfig?.excludeDynamicSections,
      agents: this.initConfig?.agents,
      title: this.initConfig?.title,
      skills: Array.isArray(this.initConfig?.skills) ? this.initConfig.skills : void 0,
      webSearchIsolationExemptMcpServers: this.initConfig?.webSearchIsolationExemptMcpServers,
      promptSuggestions: this.initConfig?.promptSuggestions,
      agentProgressSummaries: this.initConfig?.agentProgressSummaries,
      forwardSubagentText: this.initConfig?.forwardSubagentText,
      supportedDialogKinds: this.initConfig?.supportedDialogKinds,
      perTaskStopAffordance: this.initConfig?.perTaskStopAffordance,
      askWhenAutoModeCannotCheck: this.initConfig?.askWhenAutoModeCannotCheck,
      rapidFollowupPreempt: this.initConfig?.rapidFollowupPreempt,
      forwardNestedSubagentToolCalls: this.initConfig?.forwardNestedSubagentToolCalls,
      offersBypassSwitchBack: this.initConfig?.offersBypassSwitchBack,
      keepsBypassHeld: this.initConfig?.keepsBypassHeld,
      agentSdkVersion: this.initConfig?.agentSdkVersion,
      workspaceTrust: this.initConfig?.workspaceTrust,
      plugins: this.initConfig?.plugins,
      managedSettings: this.initConfig?.managedSettings,
      settings: this.initConfig?.settings,
      disallowedTools: this.initConfig?.disallowedTools,
      additionalDirectories: this.initConfig?.additionalDirectories,
      mcpServers: this.initConfig?.mcpServers,
    };
  }
  async captureSdkMcpServerManifests() {
    let r = performance.now(),
      a = new Map(),
      l = !1,
      p = async (R, P) => {
        try {
          if ((await this.sdkMcpServers.get(R)?.connection, l)) return;
          let N = await this.handleMcpControlRequest(
            R,
            {
              server_name: R,
              message: {
                jsonrpc: "2.0",
                id: st + "initialize",
                method: "initialize",
                params: {
                  protocolVersion: ds,
                  capabilities: is,
                  clientInfo: { ...as, version: "0.3.354" },
                },
              },
            },
            P,
          );
          if (l) return;
          if (!("result" in N)) {
            t(
              `[Query.captureSdkMcpServerManifests] '${R}' answered initialize with an error; leaving it to the CLI: ${s(N)}`,
              { level: "warn" },
            );
            return;
          }
          let O = N.result;
          P.onmessage?.({ jsonrpc: "2.0", method: "notifications/initialized" });
          let I = O.capabilities,
            G =
              typeof I === "object" &&
              I !== null &&
              "tools" in I &&
              I.tools !== void 0 &&
              I.tools !== null,
            x;
          if (G) {
            let ne = await this.handleMcpControlRequest(
              R,
              {
                server_name: R,
                message: { jsonrpc: "2.0", id: st + "tools-list", method: "tools/list" },
              },
              P,
            );
            if (l) return;
            if (!("result" in ne)) {
              t(
                `[Query.captureSdkMcpServerManifests] '${R}' answered tools/list with an error; leaving it to the CLI: ${s(ne)}`,
                { level: "warn" },
              );
              return;
            }
            if (ne.result.nextCursor === void 0) x = ne.result;
          }
          let se = b(
            s(x === void 0 ? { initializeResult: O } : { initializeResult: O, toolsListResult: x }),
          );
          a.set(R, { transport: P, manifest: se });
        } catch (N) {
          if (!l)
            t(
              `[Query.captureSdkMcpServerManifests] '${R}': ${N}; the CLI will handshake it over the control channel`,
              { level: "warn" },
            );
        }
      },
      f = Array.from(this.sdkMcpServers, ([R, { transport: P }]) => p(R, P)),
      m = Promise.all(f).then(() => "settled"),
      S = new Promise((R) => {
        this.stopSdkMcpManifestCapture = () => R("closed");
      }),
      w = await xe(Promise.race([m, S]), hs);
    ((l = !0), (this.stopSdkMcpManifestCapture = void 0));
    for (let R of this.pendingMcpResponses.keys())
      if (R.endsWith(`:${st}initialize`) || R.endsWith(`:${st}tools-list`))
        this.pendingMcpResponses.delete(R);
    let v = Math.round(performance.now() - r),
      E = { servers: f.length, captured: a.size, elapsed_ms: v };
    if (w === "closed") {
      xn("sdk_mcp_manifest_capture", "closed", E);
      return;
    }
    if (w === void 0)
      (t(
        `[Query.captureSdkMcpServerManifests] ${a.size}/${f.length} in-process MCP servers captured within ${hs} ms; the rest will handshake over the control channel`,
        { level: "warn" },
      ),
        xn("sdk_mcp_manifest_capture", "deadline", E));
    else if (a.size < f.length) xn("sdk_mcp_manifest_capture", "partial", E);
    else kt("sdk_mcp_manifest_capture", E);
    if (a.size === 0) return;
    let k = Object.fromEntries(
      Array.from(this.sdkMcpServers).flatMap(([R, P]) => {
        let N = a.get(R);
        return N !== void 0 && N.transport === P.transport ? [[R, N.manifest]] : [];
      }),
    );
    if (Object.keys(k).length === 0) return;
    return (
      t(
        `[Query.captureSdkMcpServerManifests] manifests for [${Object.keys(k).join(", ")}] captured in ${v} ms`,
      ),
      k
    );
  }
  async interrupt(r) {
    return K("sdk_interrupt", async () => {
      let a = await this.request(
          {
            subtype: "interrupt",
            ...(r?.cancelQueued === !0 && { cancel_queued: !0 }),
            ...(r?.cancelLoopWakeups === !0 && { cancel_loop_wakeups: !0 }),
          },
          void 0,
          r?.interruptedBy,
        ),
        l = a.response?.still_queued;
      if (!Array.isArray(l)) return;
      let p = a.response?.cancelled,
        f = a.response?.cancelled_loop_wakeups;
      return {
        still_queued: l.filter((m) => typeof m === "string"),
        ...(Array.isArray(p) && { cancelled: p.filter((m) => typeof m === "string") }),
        ...(typeof f === "number" && { cancelled_loop_wakeups: f }),
      };
    });
  }
  async shutDownForHostClosing() {
    await this.request({ subtype: "end_session", reason: Yn });
  }
  async sendQueuedNow(r) {
    let { response: a } = await this.request({ subtype: "interrupt", send_now: !0, message_uuid: r });
    return a?.send_now;
  }
  async setPermissionMode(r, a) {
    let p = (
        await this.request({
          subtype: "set_permission_mode",
          mode: r,
          answers_bypass_switch_back: a?.answersBypassSwitchBack,
        })
      ).response?.mode,
      f = p === "manual" ? "default" : p;
    return typeof f === "string" && Object.hasOwn(Xi, f) ? { mode: f } : void 0;
  }
  startupMarkReached() {
    let r = this.startupMark;
    return r && { mark: r.mark, ageMs: Math.max(0, Math.round(Date.now() - r.atMs)) };
  }
  setUiHost(r) {
    this.uiHost = r;
  }
  async setMcpPermissionModeOverride(r, a) {
    return (
      (await this.request({ subtype: "set_mcp_permission_mode_override", serverName: r, mode: a }))
        .response ?? {}
    );
  }
  async setChromeBrowserHints(r) {
    await this.request({ subtype: "set_chrome_browser_hints", ...r });
  }
  async setPromptSuggestionsPaused(r) {
    await this.request({ subtype: "set_prompt_suggestions_paused", paused: r });
  }
  async notePromptDraftActivity() {
    await this.request({ subtype: "prompt_draft_activity" });
  }
  awaitControlResponse(r) {
    return (
      this.transport.expectControlResponse?.(r),
      new Promise((a, l) => {
        let p = (m) => {
          if (m.subtype === "success") {
            let {
              pending_permission_requests: S,
              pending_user_dialog_requests: w,
              pending_elicitation_requests: v,
              ...E
            } = m;
            a(E);
          } else {
            let S = new g(m.error, "awaitControlResponse: CLI error verdict");
            l(W(S, { telemetryMessage: S.telemetryMessage, errorCode: Ir(m.error_code) }));
          }
          if (
            m.pending_permission_requests ||
            m.pending_user_dialog_requests ||
            m.pending_elicitation_requests
          )
            t("[Query] Ignoring prompt-redelivery fields on awaitControlResponse response");
        };
        if (this.cleanupPerformed) {
          l(xr());
          return;
        }
        let f = this.unmatchedControlResponses.get(r);
        if (f) {
          (this.unmatchedControlResponses.delete(r), p(f));
          return;
        }
        this.pendingControlResponses.set(r, {
          handler: (m) => {
            (this.pendingControlResponses.delete(r), p(m));
          },
          reject: l,
        });
      })
    );
  }
  async setModel(r) {
    await this.request({ subtype: "set_model", model: r });
  }
  async setMaxThinkingTokens(r, a) {
    await this.request({
      subtype: "set_max_thinking_tokens",
      max_thinking_tokens: r,
      thinking_display: a,
    });
  }
  async applyFlagSettings(r) {
    return K("sdk_apply_flag_settings", async () => {
      await this.request({ subtype: "apply_flag_settings", settings: r });
    });
  }
  async getSettings() {
    return (await this.request({ subtype: "get_settings" })).response;
  }
  async getHooksListing() {
    return (await this.request({ subtype: "get_hooks_listing" })).response;
  }
  async getTaskOutput(r) {
    return (await this.request({ subtype: "get_task_output", task_id: r })).response;
  }
  async listPermissionRules() {
    return (await this.request({ subtype: "list_permission_rules" })).response;
  }
  async updateSettings(r, a) {
    return K("sdk_update_settings", async () => {
      await this.request({ subtype: "update_settings", source: r, settings: a });
    });
  }
  async rewindFiles(r, a) {
    return K(
      "sdk_rewind_files",
      async () =>
        (await this.request({ subtype: "rewind_files", user_message_id: r, dry_run: a?.dryRun }))
          .response,
    );
  }
  async cancelAsyncMessage(r) {
    return (await this.request({ subtype: "cancel_async_message", message_uuid: r })).response.cancelled;
  }
  async updateQueuedMessage(r, a) {
    let { response: l } = await this.request({
      subtype: "update_queued_message",
      message_uuid: r,
      ...a,
    });
    return l.outcome;
  }
  async seedReadState(r, a) {
    await this.request({ subtype: "seed_read_state", path: r, mtime: a });
  }
  async setCwd(r, a) {
    return K(
      "sdk_set_cwd",
      async () =>
        (
          await this.request({
            subtype: "set_cwd",
            path: r,
            ...(a?.trustAccepted !== void 0 && { trust_accepted: a.trustAccepted }),
            ...(a?.trustedDirectory !== void 0 && { trusted_directory: a.trustedDirectory }),
            ...(a?.by !== void 0 && { by: a.by }),
          })
        ).response,
    );
  }
  async claimSession(r) {
    let a = K(
        "sdk_claim_session",
        async () =>
          (
            await this.request({
              subtype: "claim_session",
              ...r,
              include_initialize: r.include_initialize ?? !0,
            })
          ).response,
      ),
      l = this.initialization;
    return (
      (this.initialization = a.then(
        async (p) => {
          if (p?.initialize === void 0) return l;
          let f = p.initialize,
            m = await l.then(
              (O) => ({
                hooks_applied: O.hooks_applied,
                plugins_applied: O.plugins_applied,
                managed_settings_applied: O.managed_settings_applied,
                settings_applied: O.settings_applied,
                disallowed_tools_applied: O.disallowed_tools_applied,
                additional_directories_applied: O.additional_directories_applied,
                mcp_servers_applied: O.mcp_servers_applied,
                code_running_mcp_tools_applied: O.code_running_mcp_tools_applied,
              }),
              () => ({
                hooks_applied: void 0,
                plugins_applied: void 0,
                managed_settings_applied: void 0,
                settings_applied: void 0,
                disallowed_tools_applied: void 0,
                additional_directories_applied: void 0,
                mcp_servers_applied: void 0,
                code_running_mcp_tools_applied: void 0,
              }),
            ),
            S = f.hooks_applied ?? m.hooks_applied,
            w = f.plugins_applied ?? m.plugins_applied,
            v = f.managed_settings_applied ?? m.managed_settings_applied,
            E = f.settings_applied ?? m.settings_applied,
            k = f.disallowed_tools_applied ?? m.disallowed_tools_applied,
            R = f.additional_directories_applied ?? m.additional_directories_applied,
            P = f.mcp_servers_applied ?? m.mcp_servers_applied,
            N = f.code_running_mcp_tools_applied ?? m.code_running_mcp_tools_applied;
          return {
            ...f,
            ...(S !== void 0 && { hooks_applied: S }),
            ...(w !== void 0 && { plugins_applied: w }),
            ...(v !== void 0 && { managed_settings_applied: v }),
            ...(E !== void 0 && { settings_applied: E }),
            ...(k !== void 0 && { disallowed_tools_applied: k }),
            ...(R !== void 0 && { additional_directories_applied: R }),
            ...(P !== void 0 && { mcp_servers_applied: P }),
            ...(N !== void 0 && { code_running_mcp_tools_applied: N }),
          };
        },
        () => l,
      )),
      this.initialization.catch(() => {}),
      a
    );
  }
  async enableRemoteControl(r, a, l) {
    let p = ++this.remoteControlCallGeneration,
      f = this.workSecretAnswerer,
      m = l?.reattachSessionId || (l?.workSecret === void 0 ? void 0 : Ji(l.workSecret)),
      S =
        r && l?.workSecret !== void 0 && l.refreshWorkSecret && m !== void 0
          ? { sessionId: m, refresh: l.refreshWorkSecret }
          : void 0;
    this.workSecretAnswerer = S;
    let w;
    try {
      w = (
        await this.request({
          subtype: "remote_control",
          enabled: r,
          ...(a !== void 0 && { name: a }),
          reattach_session_id: l?.reattachSessionId,
          keep_session_on_exit: l?.keepSessionOnExit,
          work_secret: l?.workSecret,
          start_branch: l?.startBranch,
          title_generated: l?.titleGenerated,
        })
      ).response;
    } catch (v) {
      if (p === this.remoteControlCallGeneration) this.workSecretAnswerer = void 0;
      throw v;
    }
    if (r && p === this.remoteControlCallGeneration) {
      let v = w.bridge_session_id,
        E = [S, f];
      this.workSecretAnswerer =
        typeof v === "string" ? E.find((k) => k !== void 0 && _s(k.sessionId, v)) : void 0;
    }
    return w;
  }
  async submitFeedback(r, a) {
    return (
      await this.request({
        subtype: "submit_feedback",
        description: r,
        surface: a?.surface,
        draft_id: a?.draft_id,
        type: a?.type,
        title: a?.title,
        area: a?.area,
        attach_transcript: a?.attach_transcript,
        save_locally: a?.save_locally,
      })
    ).response;
  }
  async submitSurveyFeedback(r) {
    return (await this.request({ subtype: "submit_survey_feedback", ...r })).response;
  }
  async reportUnderNotice(r) {
    return (await this.request({ subtype: "report_under_notice", ...r })).response;
  }
  async renameSession(r, a, l = "host", p) {
    await this.request({
      subtype: "rename_session",
      title: r,
      source: l,
      session_id: a,
      title_generated: p?.titleGenerated,
    });
  }
  async decideHeldPeerMessage(r) {
    return (await this.request({ subtype: "decide_held_peer_message", ...r })).response;
  }
  async setPeerDelivery(r) {
    return (await this.request({ subtype: "set_peer_delivery", ...r })).response;
  }
  async generateSessionTitle(r, a) {
    return K(
      "sdk_session_title_generate",
      async () =>
        (await this.request({ subtype: "generate_session_title", description: r, persist: a?.persist }))
          .response.title,
    );
  }
  async askSideQuestion(r, a) {
    return K(
      "sdk_side_question",
      async () => {
        let p = (
          await this.request(
            {
              subtype: "side_question",
              question: r,
              ...(a?.history?.length && { history: [...a.history] }),
            },
            a,
          )
        ).response;
        return p.response === null
          ? null
          : {
              response: p.response,
              synthetic: p.synthetic ?? !1,
              ...(p.unfinished && { unfinished: !0 }),
              ...(p.refusal_fallback && {
                refusalFallback: {
                  originalModel: p.refusal_fallback.original_model,
                  fallbackModel: p.refusal_fallback.fallback_model,
                  content: p.refusal_fallback.content,
                },
              }),
            };
      },
      () => (a?.signal?.aborted ? "cancelled" : "error"),
    );
  }
  async launchUltrareview(r, a) {
    return (await this.request({ subtype: "ultrareview_launch", args: r, confirm: a?.confirm ?? !1 }))
      .response;
  }
  async messageRated(r) {
    await this.request({
      subtype: "message_rated",
      messageUuid: r.messageUuid,
      sentiment: r.sentiment,
      surface: r.surface,
      cleared: r.cleared ?? !1,
    });
  }
  processPendingPermissionRequests(r) {
    for (let a of r)
      if (a.request.subtype === "can_use_tool")
        this.handleControlRequest({
          ...a,
          request: {
            ...a.request,
            server_policy_ask_only: void 0,
            plan_floor_ask_only: void 0,
            org_ceiling_ask_only: void 0,
            checked_call_ask_only: void 0,
            ask_only_false_cause: void 0,
            no_sandbox: void 0,
            turn_in_own_words: void 0,
            call_token: void 0,
          },
        }).catch(() => {});
  }
  processPendingUserDialogRequests(r) {
    for (let a of r)
      if (a.request.subtype === "request_user_dialog") this.handleControlRequest(a).catch(() => {});
  }
  request(r, a, l) {
    let p = a?.signal;
    if (p?.aborted) return Promise.reject(ae(p.reason ?? "Control request aborted"));
    if (this.cleanupPerformed) return Promise.reject(xr());
    let f = Math.random().toString(36).substring(2, 15);
    this.transport.expectControlResponse?.(f);
    let m = {
        request_id: f,
        type: "control_request",
        request: r,
        ...(l !== void 0 && { interrupted_by: l }),
      },
      S = r.subtype === "initialize";
    return new Promise((w, v) => {
      let E,
        k = !1,
        R = (I) => {
          (this.pendingControlResponses.delete(f), E?.(), w(I));
        },
        P = (I) => {
          (this.pendingControlResponses.delete(f), E?.(), v(I));
        };
      if (p) {
        let I = () => {
          if ((P(ae(p.reason ?? "Control request aborted")), !k)) return;
          try {
            Promise.resolve(
              this.transport.write(
                s({ type: "control_cancel_request", request_id: f }) +
                  `
`,
              ),
            ).catch(() => {});
          } catch {}
        };
        (p.addEventListener("abort", I, { once: !0 }),
          (E = () => {
            p.removeEventListener("abort", I);
          }));
      }
      this.pendingControlResponses.set(f, {
        handler: (I) => {
          if (I.subtype === "success") R(I);
          else {
            let G = W(Error(I.error), {
                telemetryMessage: `Claude Code control request failed (${r.subtype})`,
                errorClass: "control_request_failed",
                errorCode: Ir(I.error_code),
              }),
              x = Ir(I.refusal_cause);
            P(Object.assign(G, x && { refusalCause: x }));
          }
          if (
            !S &&
            (I.pending_permission_requests ||
              I.pending_user_dialog_requests ||
              I.pending_elicitation_requests)
          )
            t(
              `[Query] Ignoring prompt-redelivery fields on non-initialize response (subtype=${r.subtype})`,
            );
          else {
            if (I.pending_permission_requests)
              this.processPendingPermissionRequests(I.pending_permission_requests);
            if (I.pending_user_dialog_requests)
              this.processPendingUserDialogRequests(I.pending_user_dialog_requests);
          }
        },
        reject: P,
      });
      let N =
          s(m) +
          `
`,
        O = () => {
          if ((this.heldStopWrites.delete(O), p?.aborted)) return;
          return ((k = !0), this.transport.write(N));
        };
      try {
        let I =
          $i.has(r.subtype) || (this.sendsLaunchFields() && !Wi.has(r.subtype))
            ? this.promptHold
            : void 0;
        if (I !== void 0 && Gi.has(r.subtype) && !("send_now" in r && r.send_now === !0))
          this.heldStopWrites.add(O);
        (I !== void 0
          ? this.writeBehindPromptHold(I, O)
          : this.initializeHasBeenWritten || this.writingFirstInitialize
            ? Promise.resolve(O())
            : this.initializeWritten.then(O)
        ).catch(P);
      } catch (I) {
        P(I);
      }
    });
  }
  initializationResult() {
    return this.initialization;
  }
  afterInitialize(r) {
    if (this.initializeHasBeenWritten) return Promise.resolve(r());
    return this.initializeWritten.then(r);
  }
  writePrompt(r) {
    if (this.promptHold !== void 0)
      return this.writeBehindPromptHold(this.promptHold, () => this.writeStreamMessage(r)).then(
        () => {},
      );
    return this.afterInitialize(() => this.writeStreamMessage(r));
  }
  reinitialize() {
    return K("sdk_reinitialize", () => this.initialize({ first: !1 }));
  }
  dropHookMatchers(r, a) {
    let l = this.hooks?.[r] ?? [],
      p = l.filter((w) => w.matcher !== a),
      f = l.length - p.length;
    if (f === 0) return (xn("sdk_drop_hook_matchers", "no_match"), 0);
    this.hooks = { ...this.hooks, [r]: p };
    let m = this.initHooksPayload,
      S = m?.[r];
    if (m !== void 0 && S !== void 0) {
      let w = S.filter((v) => v.matcher !== a);
      if (w.length > 0) m[r] = w;
      else delete m[r];
    }
    return (kt("sdk_drop_hook_matchers", { count: f }), f);
  }
  async supportedCommands() {
    let { commands: r } = await this.initialization;
    return this.latestCommands ?? r;
  }
  async supportedModels() {
    return (await this.initialization).models;
  }
  async supportedAgents() {
    return (await this.initialization).agents;
  }
  async reconnectMcpServer(r) {
    await this.request({ subtype: "mcp_reconnect", serverName: r });
  }
  async toggleMcpServer(r, a) {
    return K("sdk_mcp_toggle_server", async () => {
      await this.request({ subtype: "mcp_toggle", serverName: r, enabled: a });
    });
  }
  async readMcpResource(r, a) {
    return (await this.request({ subtype: "mcp_read_resource", serverName: r, uri: a })).response;
  }
  async enableChannel(r) {
    return K("sdk_mcp_enable_channel", async () => {
      await this.request({ subtype: "channel_enable", serverName: r });
    });
  }
  async mcpAuthenticate(r, a, l) {
    return (
      await this.request({
        subtype: "mcp_authenticate",
        serverName: r,
        redirectUri: a,
        redirectUriOnly: l?.redirectUriOnly,
      })
    ).response;
  }
  async mcpClearAuth(r) {
    return (await this.request({ subtype: "mcp_clear_auth", serverName: r })).response;
  }
  async mcpSubmitOAuthCallbackUrl(r, a) {
    return (await this.request({ subtype: "mcp_oauth_callback_url", serverName: r, callbackUrl: a }))
      .response;
  }
  async claudeAuthenticate(r, a) {
    return (
      await this.request({
        subtype: "claude_authenticate",
        loginWithClaudeAi: r,
        consoleProfile: a?.consoleProfile,
      })
    ).response;
  }
  async claudeOAuthCallback(r, a) {
    return (await this.request({ subtype: "claude_oauth_callback", authorizationCode: r, state: a }))
      .response;
  }
  async claudeOAuthWaitForCompletion() {
    return (await this.request({ subtype: "claude_oauth_wait_for_completion" })).response;
  }
  async mcpServerStatus() {
    return (await this.getMcpStatus()).mcpServers;
  }
  async getMcpStatus(r) {
    return (
      await this.request({
        subtype: "mcp_status",
        ...(r?.withConfigErrors && { with_config_errors: !0 }),
      })
    ).response;
  }
  async getContextUsage(r) {
    return (await this.request({ subtype: "get_context_usage", ...r })).response;
  }
  async usage_EXPERIMENTAL_MAY_CHANGE_DO_NOT_RELY_ON_THIS_API_YET(r) {
    return (
      await this.request({ subtype: "get_usage", ...(r?.skipBehaviors && { skip_behaviors: !0 }) })
    ).response;
  }
  async askRemoteControl(
    { serverName: r, message: a, mode: l, url: p, requestedSchema: f },
    { signal: m, requestId: S },
  ) {
    let { response: w } = await this.request(
      {
        subtype: "ask_remote_control",
        mcp_server_name: r,
        message: a,
        mode: l,
        url: p,
        requested_schema: f,
        elicitation_request_id: S,
      },
      { signal: m },
    );
    return w;
  }
  async getSpendTags(r) {
    return (
      await this.request({
        subtype: "get_spend_tags",
        ...(r && ("owed" in r ? { owed: !0 } : { search: r.search, keys: r.keys })),
      })
    ).response;
  }
  async setSpendTags(r) {
    await this.request({ subtype: "set_spend_tags", spend_tags: r });
  }
  async getMemoryDialog() {
    return (await this.request({ subtype: "get_memory_dialog" })).response;
  }
  async getSkillsDialog() {
    return (await this.request({ subtype: "get_skills_dialog" })).response;
  }
  async getStatus() {
    return (await this.request({ subtype: "get_status" })).response;
  }
  async exportConversation() {
    return (await this.request({ subtype: "export_conversation" })).response;
  }
  async readCloudSessions(r, a) {
    return (await this.request(r, a)).response;
  }
  async logHostEvents(r, a) {
    return (await this.request(r, a)).response;
  }
  async dictate(r) {
    return (await this.request(r)).response;
  }
  async getChromeDialog() {
    return (await this.request({ subtype: "get_chrome_dialog" })).response;
  }
  async getChromeBrowsers() {
    return (await this.request({ subtype: "get_chrome_browsers" })).response;
  }
  async selectChromeBrowser(r) {
    return (await this.request({ subtype: "select_chrome_browser", device_id: r })).response;
  }
  async getSandboxDialog(r) {
    return (await this.request({ subtype: "get_sandbox_dialog", ...r })).response;
  }
  async readFile(r, a) {
    try {
      return (
        await this.request({
          subtype: "read_file",
          path: r,
          max_bytes: a?.maxBytes,
          encoding: a?.encoding,
        })
      ).response;
    } catch {
      return null;
    }
  }
  async getPlan() {
    return (await this.request({ subtype: "get_plan" })).response;
  }
  async reloadPlugins(r) {
    return K(
      "sdk_reload_plugins",
      async () =>
        (
          await this.request({
            subtype: "reload_plugins",
            ...(r?.holdOnCacheImpact && { hold_on_cache_impact: !0 }),
            ...(r?.addPlugins && r.addPlugins.length > 0 && { add_plugins: r.addPlugins }),
            ...(r?.refuseIfBusy && { refuse_if_busy: !0 }),
          })
        ).response,
      (a) =>
        a instanceof Error && "errorCode" in a && a.errorCode === "reload_plugins_busy"
          ? "reload_plugins_busy"
          : "error",
    );
  }
  async reloadSkills() {
    return K(
      "sdk_reload_skills",
      async () => (await this.request({ subtype: "reload_skills" })).response,
    );
  }
  async reloadOutputStyles() {
    return K(
      "sdk_reload_output_styles",
      async () => (await this.request({ subtype: "reload_output_styles" })).response,
    );
  }
  async setMcpServers(r, a) {
    return K("sdk_mcp_set_servers", async () => {
      let l = {},
        p = {};
      for (let [v, E] of Object.entries(r))
        if (E.type === "sdk" && "instance" in E) l[v] = E;
        else p[v] = E;
      let f = new Set(this.sdkMcpServers.keys()),
        m = new Set(Object.keys(l));
      for (let v of f) if (!m.has(v)) await this.disconnectSdkMcpServer(v);
      for (let [v, E] of Object.entries(l)) {
        let k = this.sdkMcpServers.get(v);
        if (!k) {
          this.connectSdkMcpServer(v, E);
          continue;
        }
        let { settings: R, ignored: P } = Mr(E);
        if (
          (gs(v, E, P),
          R.timeout !== k.settings.timeout ||
            R.disableAutoBackground !== k.settings.disableAutoBackground ||
            R.connectorId !== k.settings.connectorId)
        )
          t(
            `[Query.setMcpServers] MCP server '${v}' is already registered, so the different timeout, disableAutoBackground or connectorId passed to setMcpServers is ignored; remove and re-add the server to change it`,
          );
        if (R.tools !== void 0 && !fs(R.tools, k.settings.tools))
          (t(
            R.tools.length === 0
              ? `[Query.setMcpServers] MCP server '${v}': per-tool policy cleared`
              : `[Query.setMcpServers] MCP server '${v}': per-tool policy replaced (${R.tools.length} ${R.tools.length === 1 ? "entry" : "entries"})`,
          ),
            (k.settings = { ...k.settings, tools: R.tools }));
      }
      let S = {};
      for (let v of Object.keys(l))
        S[v] = { type: "sdk", name: v, ...this.sdkMcpServers.get(v)?.settings };
      return (
        await this.request({
          subtype: "mcp_set_servers",
          servers: { ...p, ...S },
          ...(a?.connectInBackground === !0 && { connect_in_background: !0 }),
        })
      ).response;
    });
  }
  async accountInfo() {
    return (await this.initialization).account;
  }
  streamInput(r) {
    return this.sendStream(r, !1);
  }
  streamPrompt(r) {
    return this.sendStream(r, !0);
  }
  endForRefusal(r) {
    ((this.refusal = ae(r)), this.setError(this.refusal), this.cleanup(this.refusal));
  }
  warnOfSkippedUpdate() {
    if (this.hasWarnedOfSkippedUpdate) return;
    this.hasWarnedOfSkippedUpdate = !0;
    let r =
      "An update_environment_variables item in a prompt stream was skipped, so no variable changed in Claude Code. Later ones in this query are skipped too. To change a variable, start a new query with it in options.env, along with the rest of the environment, because options.env replaces it. Set options.resume to continue the same session.";
    if (typeof process < "u" && typeof process.emitWarning === "function")
      process.emitWarning(r, { code: Yi });
    else t(r, { level: "warn" });
  }
  async sendStream(r, a) {
    t("[Query.streamInput] Starting to process input stream");
    try {
      if (!this.initializeHasBeenWritten) await this.initializeWritten;
      let l = 0,
        p = [];
      for await (let f of r) {
        if (
          (l++,
          t(`[Query.streamInput] Processing message ${l}: ${f.type}`),
          this.abortController?.signal.aborted || (this.promptHold !== void 0 && this.cleanupPerformed))
        )
          break;
        let m =
          s(this.verbatimPrompts ? { ...f, client_composed: !0 } : f) +
          `
`;
        if (!this.warnedOfHistoryItem) this.warnedOfHistoryItem = Xn(m);
        let S;
        try {
          S = Wn(m, f, this.allowsCredentialFrames);
        } catch (v) {
          if (!a) throw v;
          this.endForRefusal(v);
          return;
        }
        if (S === "skip") this.warnOfSkippedUpdate();
        let w = S === "skip" ? void 0 : m;
        if (this.promptHold === void 0) await Promise.resolve(this.writeStreamMessage(w));
        else p.push(this.writeBehindPromptHold(this.promptHold, () => this.writeStreamMessage(w)));
      }
      if (
        (t(`[Query.streamInput] Finished processing ${l} messages from input stream`),
        this.promptHold !== void 0)
      )
        p.push(this.promptHold);
      if ((await Promise.all(p)).includes(!1)) return;
      if (
        this.hasBidirectionalNeeds() &&
        (l > 0 ||
          (
            await this.initialization.catch(() => {
              return;
            })
          )?.resumes_deferred_tool === !0)
      )
        (t("[Query.streamInput] Has bidirectional needs, waiting for the run to end"),
          await this.waitForRunEnd());
      (t("[Query] Calling transport.endInput() to close stdin to CLI process"),
        this.transport.endInput());
    } catch (l) {
      if (!(l instanceof je) && !(a && this.refusal)) throw l;
    }
  }
  writeStreamMessage(r) {
    return (
      (this.runEnded = !1),
      (this.resultReceived = !1),
      this.clearRunEndCeiling(),
      r === void 0 ? void 0 : this.transport.write(r)
    );
  }
  endRun() {
    if (this.runEnded) return;
    if (
      ((this.runEnded = !0), this.clearRunEndCeiling(), this.runEndedResolve?.(), this.isSingleUserTurn)
    )
      (t("[Query.readMessages] Run ended for single-turn query, closing stdin"),
        this.transport.endInput());
  }
  armRunEndCeiling() {
    if ((this.clearRunEndCeiling(), this.runEnded || this.cleanupPerformed || this.runEndCeilingMs <= 0))
      return;
    ((this.runEndCeilingTimer = setTimeout(
      () => {
        (t(
          `[Query.readMessages] No 'idle' ${this.runEndCeilingMs}ms after the last result, ending the run`,
        ),
          this.endRun());
      },
      Math.min(this.runEndCeilingMs, wt),
    )),
      this.runEndCeilingTimer.unref?.());
  }
  clearRunEndCeiling() {
    (clearTimeout(this.runEndCeilingTimer), (this.runEndCeilingTimer = void 0));
  }
  waitForRunEnd() {
    if (this.runEnded)
      return (t("[Query.waitForRunEnd] Run already ended, returning immediately"), Promise.resolve());
    return new Promise((r) => {
      let a = this.abortController?.signal;
      if (this.cleanupPerformed || a?.aborted) {
        r();
        return;
      }
      let l = () => r();
      (a?.addEventListener("abort", l, { once: !0 }),
        this.addCleanupCallback(() => {
          (a?.removeEventListener("abort", l), r());
        }),
        (this.runEndedResolve = () => {
          (a?.removeEventListener("abort", l), r());
        }));
    });
  }
  handleHookCallbacks(r, a, l, p) {
    let f = this.hookCallbacks.get(r);
    if (!f) throw Error(`${Zn}: ${r}`);
    return f(a, l, { signal: p });
  }
  connectSdkMcpServer(r, a) {
    let l = new Or((S) => this.sendMcpServerMessageToCli(r, S)),
      p = a.instance.connect(l).catch((S) => {
        if (this.sdkMcpServers.get(r)?.transport === l) this.sdkMcpServers.delete(r);
        t(`[Query.connectSdkMcpServer] Failed to connect MCP server '${r}': ${S}`, { level: "error" });
      }),
      { settings: f, ignored: m } = Mr(a);
    (gs(r, a, m), this.sdkMcpServers.set(r, { transport: l, settings: f, connection: p }));
  }
  async disconnectSdkMcpServer(r) {
    let a = this.sdkMcpServers.get(r);
    if (a) {
      let l = `${r}:${st}`;
      for (let [p, f] of this.pendingMcpResponses)
        if (p.startsWith(l))
          (this.pendingMcpResponses.delete(p),
            f.reject(Error("MCP server was removed during the manifest capture")));
      if ((await a.transport.close(), this.sdkMcpServers.get(r) === a)) this.sdkMcpServers.delete(r);
    }
  }
  sendMcpServerMessageToCli(r, a) {
    if (!("method" in a) && "id" in a && a.id !== null && a.id !== void 0) {
      let p = `${r}:${a.id}`,
        f = this.pendingMcpResponses.get(p);
      if (f) {
        (f.resolve(a), this.pendingMcpResponses.delete(p));
        return;
      }
      if (typeof a.id === "string" && a.id.startsWith(st)) {
        t(
          `[Query.sendMcpServerMessageToCli] Dropping late manifest-capture reply from '${r}' (${a.id})`,
        );
        return;
      }
    }
    let l = {
      type: "control_request",
      request_id: _t(),
      request: { subtype: "mcp_message", server_name: r, message: a },
    };
    if (!this.initializeHasBeenWritten && us(a)) this.sdkMcpToolsChangedDuringCapture.add(r);
    this.afterInitialize(() =>
      this.transport.write(
        s(l) +
          `
`,
      ),
    ).catch((p) => {
      t(`[Query.sendMcpServerMessageToCli] Transport write failed: ${p}`, { level: "error" });
    });
  }
  handleMcpControlRequest(r, a, l) {
    let p = "id" in a.message ? a.message.id : null,
      f = `${r}:${p}`;
    return new Promise((m, S) => {
      let w = () => {
          this.pendingMcpResponses.delete(f);
        },
        v = (k) => {
          (w(), m(k));
        },
        E = (k) => {
          (w(), S(k));
        };
      if ((this.pendingMcpResponses.set(f, { resolve: v, reject: E }), l.onmessage))
        l.onmessage(a.message);
      else {
        (w(), S(Error("No message handler registered")));
        return;
      }
    });
  }
}
function xr() {
  return Object.assign(Error("Query closed before response received"), {
    transportError: "query_closed",
  });
}
var Qi = /^[a-z][a-z0-9_]{0,63}$/;
function Ir(r) {
  return typeof r === "string" && Qi.test(r) ? r : void 0;
}
var Xi = { default: !0, acceptEdits: !0, bypassPermissions: !0, plan: !0, dontAsk: !0, auto: !0 };
function _s(r, a) {
  if (r === a) return !0;
  let l = r.slice(r.lastIndexOf("_") + 1),
    p = a.slice(a.lastIndexOf("_") + 1);
  return l.length >= 4 && l === p;
}
function Ji(r) {
  try {
    let a = b(Buffer.from(r, "base64url").toString("utf8"));
    if (
      typeof a !== "object" ||
      a === null ||
      !("session_ingress_token" in a) ||
      typeof a.session_ingress_token !== "string"
    )
      return;
    let l = a.session_ingress_token,
      f = (l.startsWith("sk-ant-si-") ? l.slice(10) : l).split(".");
    if (f.length !== 3 || !f[1]) return;
    let m = b(Buffer.from(f[1], "base64url").toString("utf8"));
    return typeof m === "object" &&
      m !== null &&
      "session_id" in m &&
      typeof m.session_id === "string" &&
      m.session_id
      ? m.session_id
      : void 0;
  } catch {
    return;
  }
}
i();
L();
var Nr = 500,
  Lr = 1048576;
var Zi = [200, 800];
class Ur {
  send;
  pending = [];
  pendingEntries = 0;
  pendingBytes = 0;
  flushPromise = null;
  sendTimeoutMs;
  onError;
  maxPendingEntries;
  maxPendingBytes;
  backoffMs;
  constructor(r, a) {
    this.send = r;
    let {
      sendTimeoutMs: l = 60000,
      onError: p,
      maxPendingEntries: f = Nr,
      maxPendingBytes: m = Lr,
      backoffMs: S = Zi,
    } = a ?? {};
    ((this.sendTimeoutMs = l),
      (this.onError = p),
      (this.maxPendingEntries = f),
      (this.maxPendingBytes = m),
      (this.backoffMs = S));
  }
  enqueue(r, a) {
    let l = s(a).length;
    if (
      (this.pending.push({ filePath: r, entries: a, bytes: l }),
      (this.pendingEntries += a.length),
      (this.pendingBytes += l),
      this.pendingEntries > this.maxPendingEntries || this.pendingBytes > this.maxPendingBytes)
    )
      ((this.flushPromise = this.drain()), this.flushPromise.catch(() => {}));
  }
  async flush() {
    let r = this.drain();
    if (((this.flushPromise = r), await r, this.flushPromise === r)) this.flushPromise = null;
  }
  async drain() {
    let r = this.flushPromise,
      a = this.pending.splice(0);
    if (((this.pendingEntries = 0), (this.pendingBytes = 0), r)) await r;
    if (a.length === 0) return;
    await this.doFlush(a);
  }
  async doFlush(r) {
    let a = new Map();
    for (let l of r) {
      let p = a.get(l.filePath);
      if (p) p.push(...l.entries);
      else a.set(l.filePath, l.entries.slice());
    }
    for (let [l, p] of a) await this.sendWithRetry(l, p);
  }
  async sendWithRetry(r, a) {
    let l = this.backoffMs.length + 1,
      p = `SessionStore.append() timed out after ${this.sendTimeoutMs}ms for ${r}`,
      f,
      m = 1;
    for (; m <= l; m++)
      try {
        (await _e(this.send(r, a), this.sendTimeoutMs, p), (f = void 0));
        break;
      } catch (S) {
        if (((f = ae(S)), f.message === p)) break;
        let w = this.backoffMs[m - 1];
        if (w === void 0) break;
        await M(w);
      }
    if (f) {
      t(`[TranscriptMirrorBatcher] flush failed for ${r} after ${m} attempt(s): ${f}`, {
        level: "error",
      });
      try {
        this.onError?.(r, f);
      } catch (S) {
        t(`[TranscriptMirrorBatcher] onError callback threw: ${S}`, { level: "error" });
      }
    }
  }
}
var Ss = typeof globalThis === "object" ? globalThis : global;
var Le = "1.9.0";
var ys = /^(\d+)\.(\d+)\.(\d+)(-(.+))?$/;
function ea(r) {
  var a = new Set([r]),
    l = new Set(),
    p = r.match(ys);
  if (!p)
    return function () {
      return !1;
    };
  var f = { major: +p[1], minor: +p[2], patch: +p[3], prerelease: p[4] };
  if (f.prerelease != null)
    return function (v) {
      return v === r;
    };
  function m(w) {
    return (l.add(w), !1);
  }
  function S(w) {
    return (a.add(w), !0);
  }
  return function (v) {
    if (a.has(v)) return !0;
    if (l.has(v)) return !1;
    var E = v.match(ys);
    if (!E) return m(v);
    var k = { major: +E[1], minor: +E[2], patch: +E[3], prerelease: E[4] };
    if (k.prerelease != null) return m(v);
    if (f.major !== k.major) return m(v);
    if (f.major === 0) {
      if (f.minor === k.minor && f.patch <= k.patch) return S(v);
      return m(v);
    }
    if (f.minor <= k.minor) return S(v);
    return m(v);
  };
}
var ws = ea(Le);
var ta = Le.split(".")[0],
  Et = Symbol.for("opentelemetry.js.api." + ta),
  Rt = Ss;
function ot(r, a, l, p) {
  var f;
  if (p === void 0) p = !1;
  var m = (Rt[Et] = (f = Rt[Et]) !== null && f !== void 0 ? f : { version: Le });
  if (!p && m[r]) {
    var S = Error("@opentelemetry/api: Attempted duplicate registration of API: " + r);
    return (l.error(S.stack || S.message), !1);
  }
  if (m.version !== Le) {
    var S = Error(
      "@opentelemetry/api: Registration of version v" +
        m.version +
        " for " +
        r +
        " does not match previously registered API v" +
        Le,
    );
    return (l.error(S.stack || S.message), !1);
  }
  return ((m[r] = a), l.debug("@opentelemetry/api: Registered a global for " + r + " v" + Le + "."), !0);
}
function Ke(r) {
  var a,
    l,
    p = (a = Rt[Et]) === null || a === void 0 ? void 0 : a.version;
  if (!p || !ws(p)) return;
  return (l = Rt[Et]) === null || l === void 0 ? void 0 : l[r];
}
function it(r, a) {
  a.debug("@opentelemetry/api: Unregistering a global for " + r + " v" + Le + ".");
  var l = Rt[Et];
  if (l) delete l[r];
}
var ra = function (r, a) {
    var l = typeof Symbol === "function" && r[Symbol.iterator];
    if (!l) return r;
    var p = l.call(r),
      f,
      m = [],
      S;
    try {
      while ((a === void 0 || a-- > 0) && !(f = p.next()).done) m.push(f.value);
    } catch (w) {
      S = { error: w };
    } finally {
      try {
        if (f && !f.done && (l = p.return)) l.call(p);
      } finally {
        if (S) throw S.error;
      }
    }
    return m;
  },
  na = function (r, a, l) {
    if (l || arguments.length === 2) {
      for (var p = 0, f = a.length, m; p < f; p++)
        if (m || !(p in a)) {
          if (!m) m = Array.prototype.slice.call(a, 0, p);
          m[p] = a[p];
        }
    }
    return r.concat(m || Array.prototype.slice.call(a));
  },
  bs = (function () {
    function r(a) {
      this._namespace = a.namespace || "DiagComponentLogger";
    }
    return (
      (r.prototype.debug = function () {
        var a = [];
        for (var l = 0; l < arguments.length; l++) a[l] = arguments[l];
        return Tt("debug", this._namespace, a);
      }),
      (r.prototype.error = function () {
        var a = [];
        for (var l = 0; l < arguments.length; l++) a[l] = arguments[l];
        return Tt("error", this._namespace, a);
      }),
      (r.prototype.info = function () {
        var a = [];
        for (var l = 0; l < arguments.length; l++) a[l] = arguments[l];
        return Tt("info", this._namespace, a);
      }),
      (r.prototype.warn = function () {
        var a = [];
        for (var l = 0; l < arguments.length; l++) a[l] = arguments[l];
        return Tt("warn", this._namespace, a);
      }),
      (r.prototype.verbose = function () {
        var a = [];
        for (var l = 0; l < arguments.length; l++) a[l] = arguments[l];
        return Tt("verbose", this._namespace, a);
      }),
      r
    );
  })();
function Tt(r, a, l) {
  var p = Ke("diag");
  if (!p) return;
  return (l.unshift(a), p[r].apply(p, na([], ra(l), !1)));
}
var ce;
(function (r) {
  ((r[(r.NONE = 0)] = "NONE"),
    (r[(r.ERROR = 30)] = "ERROR"),
    (r[(r.WARN = 50)] = "WARN"),
    (r[(r.INFO = 60)] = "INFO"),
    (r[(r.DEBUG = 70)] = "DEBUG"),
    (r[(r.VERBOSE = 80)] = "VERBOSE"),
    (r[(r.ALL = 9999)] = "ALL"));
})(ce || (ce = {}));
function Cs(r, a) {
  if (r < ce.NONE) r = ce.NONE;
  else if (r > ce.ALL) r = ce.ALL;
  a = a || {};
  function l(p, f) {
    var m = a[p];
    if (typeof m === "function" && r >= f) return m.bind(a);
    return function () {};
  }
  return {
    error: l("error", ce.ERROR),
    warn: l("warn", ce.WARN),
    info: l("info", ce.INFO),
    debug: l("debug", ce.DEBUG),
    verbose: l("verbose", ce.VERBOSE),
  };
}
var sa = function (r, a) {
    var l = typeof Symbol === "function" && r[Symbol.iterator];
    if (!l) return r;
    var p = l.call(r),
      f,
      m = [],
      S;
    try {
      while ((a === void 0 || a-- > 0) && !(f = p.next()).done) m.push(f.value);
    } catch (w) {
      S = { error: w };
    } finally {
      try {
        if (f && !f.done && (l = p.return)) l.call(p);
      } finally {
        if (S) throw S.error;
      }
    }
    return m;
  },
  oa = function (r, a, l) {
    if (l || arguments.length === 2) {
      for (var p = 0, f = a.length, m; p < f; p++)
        if (m || !(p in a)) {
          if (!m) m = Array.prototype.slice.call(a, 0, p);
          m[p] = a[p];
        }
    }
    return r.concat(m || Array.prototype.slice.call(a));
  },
  ia = "diag",
  He = (function () {
    function r() {
      function a(f) {
        return function () {
          var m = [];
          for (var S = 0; S < arguments.length; S++) m[S] = arguments[S];
          var w = Ke("diag");
          if (!w) return;
          return w[f].apply(w, oa([], sa(m), !1));
        };
      }
      var l = this,
        p = function (f, m) {
          var S, w, v;
          if (m === void 0) m = { logLevel: ce.INFO };
          if (f === l) {
            var E = Error(
              "Cannot use diag as the logger for itself. Please use a DiagLogger implementation like ConsoleDiagLogger or a custom implementation",
            );
            return (l.error((S = E.stack) !== null && S !== void 0 ? S : E.message), !1);
          }
          if (typeof m === "number") m = { logLevel: m };
          var k = Ke("diag"),
            R = Cs((w = m.logLevel) !== null && w !== void 0 ? w : ce.INFO, f);
          if (k && !m.suppressOverrideMessage) {
            var P = (v = Error().stack) !== null && v !== void 0 ? v : "<failed to generate stacktrace>";
            (k.warn("Current logger will be overwritten from " + P),
              R.warn("Current logger will overwrite one already registered from " + P));
          }
          return ot("diag", R, l, !0);
        };
      ((l.setLogger = p),
        (l.disable = function () {
          it(ia, l);
        }),
        (l.createComponentLogger = function (f) {
          return new bs(f);
        }),
        (l.verbose = a("verbose")),
        (l.debug = a("debug")),
        (l.info = a("info")),
        (l.warn = a("warn")),
        (l.error = a("error")));
    }
    return (
      (r.instance = function () {
        if (!this._instance) this._instance = new r();
        return this._instance;
      }),
      r
    );
  })();
var aa = function (r, a) {
    var l = typeof Symbol === "function" && r[Symbol.iterator];
    if (!l) return r;
    var p = l.call(r),
      f,
      m = [],
      S;
    try {
      while ((a === void 0 || a-- > 0) && !(f = p.next()).done) m.push(f.value);
    } catch (w) {
      S = { error: w };
    } finally {
      try {
        if (f && !f.done && (l = p.return)) l.call(p);
      } finally {
        if (S) throw S.error;
      }
    }
    return m;
  },
  la = function (r) {
    var a = typeof Symbol === "function" && Symbol.iterator,
      l = a && r[a],
      p = 0;
    if (l) return l.call(r);
    if (r && typeof r.length === "number")
      return {
        next: function () {
          if (r && p >= r.length) r = void 0;
          return { value: r && r[p++], done: !r };
        },
      };
    throw TypeError(a ? "Object is not iterable." : "Symbol.iterator is not defined.");
  },
  Es = (function () {
    function r(a) {
      this._entries = a ? new Map(a) : new Map();
    }
    return (
      (r.prototype.getEntry = function (a) {
        var l = this._entries.get(a);
        if (!l) return;
        return Object.assign({}, l);
      }),
      (r.prototype.getAllEntries = function () {
        return Array.from(this._entries.entries()).map(function (a) {
          var l = aa(a, 2),
            p = l[0],
            f = l[1];
          return [p, f];
        });
      }),
      (r.prototype.setEntry = function (a, l) {
        var p = new r(this._entries);
        return (p._entries.set(a, l), p);
      }),
      (r.prototype.removeEntry = function (a) {
        var l = new r(this._entries);
        return (l._entries.delete(a), l);
      }),
      (r.prototype.removeEntries = function () {
        var a,
          l,
          p = [];
        for (var f = 0; f < arguments.length; f++) p[f] = arguments[f];
        var m = new r(this._entries);
        try {
          for (var S = la(p), w = S.next(); !w.done; w = S.next()) {
            var v = w.value;
            m._entries.delete(v);
          }
        } catch (E) {
          a = { error: E };
        } finally {
          try {
            if (w && !w.done && (l = S.return)) l.call(S);
          } finally {
            if (a) throw a.error;
          }
        }
        return m;
      }),
      (r.prototype.clear = function () {
        return new r();
      }),
      r
    );
  })();
var Uc = He.instance();
function ks(r) {
  if (r === void 0) r = {};
  return new Es(new Map(Object.entries(r)));
}
function Rs(r) {
  return Symbol.for(r);
}
var da = (function () {
    function r(a) {
      var l = this;
      ((l._currentContext = a ? new Map(a) : new Map()),
        (l.getValue = function (p) {
          return l._currentContext.get(p);
        }),
        (l.setValue = function (p, f) {
          var m = new r(l._currentContext);
          return (m._currentContext.set(p, f), m);
        }),
        (l.deleteValue = function (p) {
          var f = new r(l._currentContext);
          return (f._currentContext.delete(p), f);
        }));
    }
    return r;
  })(),
  As = new da();
var Ps = {
    get: function (r, a) {
      if (r == null) return;
      return r[a];
    },
    keys: function (r) {
      if (r == null) return [];
      return Object.keys(r);
    },
  },
  Os = {
    set: function (r, a, l) {
      if (r == null) return;
      r[a] = l;
    },
  };
var ua = function (r, a) {
    var l = typeof Symbol === "function" && r[Symbol.iterator];
    if (!l) return r;
    var p = l.call(r),
      f,
      m = [],
      S;
    try {
      while ((a === void 0 || a-- > 0) && !(f = p.next()).done) m.push(f.value);
    } catch (w) {
      S = { error: w };
    } finally {
      try {
        if (f && !f.done && (l = p.return)) l.call(p);
      } finally {
        if (S) throw S.error;
      }
    }
    return m;
  },
  ca = function (r, a, l) {
    if (l || arguments.length === 2) {
      for (var p = 0, f = a.length, m; p < f; p++)
        if (m || !(p in a)) {
          if (!m) m = Array.prototype.slice.call(a, 0, p);
          m[p] = a[p];
        }
    }
    return r.concat(m || Array.prototype.slice.call(a));
  },
  Ms = (function () {
    function r() {}
    return (
      (r.prototype.active = function () {
        return As;
      }),
      (r.prototype.with = function (a, l, p) {
        var f = [];
        for (var m = 3; m < arguments.length; m++) f[m - 3] = arguments[m];
        return l.call.apply(l, ca([p], ua(f), !1));
      }),
      (r.prototype.bind = function (a, l) {
        return l;
      }),
      (r.prototype.enable = function () {
        return this;
      }),
      (r.prototype.disable = function () {
        return this;
      }),
      r
    );
  })();
var pa = function (r, a) {
    var l = typeof Symbol === "function" && r[Symbol.iterator];
    if (!l) return r;
    var p = l.call(r),
      f,
      m = [],
      S;
    try {
      while ((a === void 0 || a-- > 0) && !(f = p.next()).done) m.push(f.value);
    } catch (w) {
      S = { error: w };
    } finally {
      try {
        if (f && !f.done && (l = p.return)) l.call(p);
      } finally {
        if (S) throw S.error;
      }
    }
    return m;
  },
  fa = function (r, a, l) {
    if (l || arguments.length === 2) {
      for (var p = 0, f = a.length, m; p < f; p++)
        if (m || !(p in a)) {
          if (!m) m = Array.prototype.slice.call(a, 0, p);
          m[p] = a[p];
        }
    }
    return r.concat(m || Array.prototype.slice.call(a));
  },
  Kr = "context",
  ma = new Ms(),
  Bt = (function () {
    function r() {}
    return (
      (r.getInstance = function () {
        if (!this._instance) this._instance = new r();
        return this._instance;
      }),
      (r.prototype.setGlobalContextManager = function (a) {
        return ot(Kr, a, He.instance());
      }),
      (r.prototype.active = function () {
        return this._getContextManager().active();
      }),
      (r.prototype.with = function (a, l, p) {
        var f,
          m = [];
        for (var S = 3; S < arguments.length; S++) m[S - 3] = arguments[S];
        return (f = this._getContextManager()).with.apply(f, fa([a, l, p], pa(m), !1));
      }),
      (r.prototype.bind = function (a, l) {
        return this._getContextManager().bind(a, l);
      }),
      (r.prototype._getContextManager = function () {
        return Ke(Kr) || ma;
      }),
      (r.prototype.disable = function () {
        (this._getContextManager().disable(), it(Kr, He.instance()));
      }),
      r
    );
  })();
var Fr = Bt.getInstance();
var xs = (function () {
  function r() {}
  return (
    (r.prototype.inject = function (a, l) {}),
    (r.prototype.extract = function (a, l) {
      return a;
    }),
    (r.prototype.fields = function () {
      return [];
    }),
    r
  );
})();
var Hr = Rs("OpenTelemetry Baggage Key");
function qr(r) {
  return r.getValue(Hr) || void 0;
}
function Ls() {
  return qr(Bt.getInstance().active());
}
function Ks(r, a) {
  return r.setValue(Hr, a);
}
function js(r) {
  return r.deleteValue(Hr);
}
var Br = "propagation",
  ha = new xs(),
  Hs = (function () {
    function r() {
      ((this.createBaggage = ks),
        (this.getBaggage = qr),
        (this.getActiveBaggage = Ls),
        (this.setBaggage = Ks),
        (this.deleteBaggage = js));
    }
    return (
      (r.getInstance = function () {
        if (!this._instance) this._instance = new r();
        return this._instance;
      }),
      (r.prototype.setGlobalPropagator = function (a) {
        return ot(Br, a, He.instance());
      }),
      (r.prototype.inject = function (a, l, p) {
        if (p === void 0) p = Os;
        return this._getGlobalPropagator().inject(a, l, p);
      }),
      (r.prototype.extract = function (a, l, p) {
        if (p === void 0) p = Ps;
        return this._getGlobalPropagator().extract(a, l, p);
      }),
      (r.prototype.fields = function () {
        return this._getGlobalPropagator().fields();
      }),
      (r.prototype.disable = function () {
        it(Br, He.instance());
      }),
      (r.prototype._getGlobalPropagator = function () {
        return Ke(Br) || ha;
      }),
      r
    );
  })();
var zr = Hs.getInstance();
yn();
h();
var $r = "claude-resume-";
i();
mn();
import { copyFile as ga, readFile as _a, rm as Bs, writeFile as zs } from "fs/promises";
import { homedir as qs } from "os";
import { join as Gr } from "path";
i();
function $s(r) {
  return {
    globalConfig: Gr(r || qs(), ".claude.json"),
    userSettings: Gr(r || Gr(qs(), ".claude"), "settings.json"),
  };
}
function Vr(r, a, l, p) {
  return r !== void 0 && a === l ? { backend: r, key: p } : void 0;
}
async function Qe(r, a, l, p) {
  if (p) return Sa(p, r, a, l);
  try {
    if (l) await zs(a, l(await _a(r)), { mode: 384 });
    else await ga(r, a);
  } catch (f) {
    if (n(f) === void 0) throw f;
    if (!_(f))
      (await Bs(a, { force: !0 }).catch(() => {}), t(`sessionStore resume: skipping ${r} (${n(f)})`));
  }
}
async function Sa({ backend: r, key: a }, l, p, f) {
  let m = await r.read([a]);
  if (!m.ok) {
    if (m.error.code === "InvalidArgument")
      throw new g(
        `sessionStore resume: invalid v5 key for ${l}: ${m.error.argument}${m.error.reason ? ` (${m.error.reason})` : ""}`,
        "sessionStore resume: invalid v5 key (InvalidArgument from backend read)",
      );
    t(`sessionStore resume: skipping ${l} (${m.error.code})`);
    return;
  }
  let S = m.value.items[0];
  if (!S?.found) return;
  let w = Buffer.from(S.value);
  try {
    await zs(p, f ? f(w) : w, { mode: 384 });
  } catch (v) {
    if (n(v) === void 0) throw v;
    if (!_(v))
      (await Bs(p, { force: !0 }).catch(() => {}), t(`sessionStore resume: skipping ${l} (${n(v)})`));
  }
}
import {
  createCipheriv as yp,
  createDecipheriv as ya,
  createHash as wa,
  randomBytes as wp,
} from "crypto";
var ba = "aes-256-gcm";
var Gs = 12,
  Yr = 16,
  Ca = ["a", "b"];
var va = new Map(
  Object.entries({
    claudeAiOauth: "login",
    designOauth: "accountGrant",
    chatHistoryOauth: "accountGrant",
    cloudSessionsOauth: "accountGrant",
    cloudSessionsSignInEnded: "stays",
    removedHybridSignIn: "stays",
    organizationUuid: "stays",
    coworkRemoteDevice: "grows",
    mcpOAuth: "grows",
    mcpOAuthClientConfig: "grows",
    pluginSecrets: "grows",
    mcpXaaIdp: "grows",
    mcpXaaIdpConfig: "grows",
    pastedHostTokens: "memberGrant",
    sealedHostTokens: "memberGrant",
    enterpriseGateway: "organizationMoves",
    gatewayTrust: "stays",
    gatewayAllowlistEntries: "stays",
    slackTag: "stays",
    mcpDiscoveryCacheKey: "stays",
  }),
);
function Qr(r, a) {
  if (r.startsWith("trusted")) return "stays";
  return (
    va.get(r) ??
    (a?.organizationUuid !== void 0 && a.accountUuid !== void 0 ? "organizationStays" : "memberGrant")
  );
}
function Ea({ claudeAiOauth: r }) {
  return zt([r]);
}
function Ws(r) {
  return zt(
    Object.entries(r)
      .filter(([a, l]) => Qr(a, l) === "organizationStays")
      .map(([a, l]) => Vs([a, l.organizationUuid, l.accountUuid]))
      .sort(),
  );
}
function zt(r) {
  return wa("sha256").update(Vs(r)).digest("hex").substring(0, 16);
}
function Vs(r) {
  return JSON.stringify(r);
}
function Ys(r, a) {
  return `${r}-overflow-${a}`;
}
function $t(r) {
  let a = r?.keychainOverflow;
  return a && Ca.includes(a.slot) && typeof a.key === "string" ? a : null;
}
function Qs(r) {
  try {
    return $t(JSON.parse(r))?.slot ?? null;
  } catch {
    return null;
  }
}
function Wt(r) {
  let { keychainOverflow: a, keychainOlderVersionAt: l, ...p } = r;
  return p;
}
function Xs({ key: r }, a) {
  try {
    let l = Buffer.from(a, "base64"),
      p = ya(ba, Buffer.from(r, "base64"), l.subarray(0, Gs), { authTagLength: Yr });
    return (
      p.setAuthTag(l.subarray(-Yr)),
      JSON.parse(p.update(l.subarray(Gs, -Yr), void 0, "utf8") + p.final("utf8"))
    );
  } catch {
    return null;
  }
}
function Js(r, a) {
  let l = new Map(Object.entries(r));
  return Object.entries(a).some(([p, f]) => {
    let m = l.get(p);
    if (!m || Qr(p, f) !== "grows") return Boolean(m);
    return Object.keys(f).some(
      (S) =>
        Object.hasOwn(m, S) &&
        (p !== "mcpOAuth" || [f[S], m[S]].some((w) => w?.accessToken || w?.refreshToken)),
    );
  });
}
function Zs(r, a) {
  let l = Wt(r),
    p = $t(r),
    f =
      l.claudeAiOauth === void 0 || l.organizationUuid === ""
        ? p?.login !== void 0 && p.organizationUuid === l.organizationUuid
        : p?.login === Ea(l),
    m = Ws(l),
    S = p?.member === m && (m === Ws({}) ? f : l.organizationUuid !== void 0),
    w = new Map(Object.entries(l));
  if (l.organizationUuid === "") w.delete("organizationUuid");
  for (let [v, E] of Object.entries(a)) {
    let k = Qr(v, E);
    if (k === "grows") {
      let R = new Map(Object.entries(E));
      for (let [P, N] of Object.entries(w.get(v) ?? {}))
        if (v !== "mcpOAuth" || N?.accessToken || !R.has(P))
          R.set(P, v === "pluginSecrets" && R.has(P) ? { ...R.get(P), ...N } : N);
      w.set(v, Object.fromEntries(R));
    } else if (k !== "stays" && (k === "memberGrant" ? S : f) && !w.has(v)) w.set(v, E);
  }
  return Object.fromEntries(w);
}
import { createHash as ka } from "crypto";
import { homedir as Ra, userInfo as Aa } from "os";
import { join as Ta } from "path";
h();
var eo = "-credentials";
function Pa() {
  let r = process.env.CLAUDE_SECURESTORAGE_CONFIG_DIR;
  if (r !== void 0) return (r || Ta(Ra(), ".claude")).normalize("NFC");
  return T();
}
function Oa() {
  return process.env.CLAUDE_SECURESTORAGE_CONFIG_DIR ?? process.env.CLAUDE_CONFIG_DIR ?? "";
}
function to(r = "") {
  let a = Oa() === "",
    l = Pa(),
    p = a ? "" : `-${ka("sha256").update(l).digest("hex").substring(0, 8)}`;
  return `Claude Code${Is().OAUTH_FILE_SUFFIX}${r}${p}`;
}
var Ma = /^[a-zA-Z0-9._-]+$/;
function ro() {
  if (process.platform === "win32") return "claude-code-user";
  let r;
  try {
    r = process.env.USER || Aa().username;
  } catch {
    r = "claude-code-user";
  }
  if (!Ma.test(r)) return "claude-code-user";
  return r;
}
var Da = 44;
class Vt {
  cache = { data: null, cachedAt: 0 };
  generation = 0;
  readInFlight = null;
  lastReadFailure = null;
  waitingReads = 0;
  blockingReadRetryAt = 0;
  keychainHoldsItem = !1;
  itemOpenedAt = 0;
  lastDelete;
  overflow = null;
  lastSealed = null;
  wasSealed = !1;
  olderVersionAt = -1 / 0;
  reportedLostKey;
  keyFromBackup;
  lastBackupKey;
  slotInUse = { slot: null, asOf: 0 };
  lastKnown = null;
  legacyApiKeyPrefetch = null;
}
var xp = new d(() => new Vt());
function so(r, a, l, p) {
  let f = a.keychainOlderVersionAt;
  r.olderVersionAt = typeof f === "number" && f <= Date.now() ? f : -1 / 0;
  let m = $t(a);
  if (!m) {
    if (p) r.overflow = null;
    return { said: "item", data: Wt(a) };
  }
  let S = r.overflow?.pointer.key === m.key ? r.overflow : null,
    w = S?.sections ?? (l?.stdout ? Xs(m, l.stdout) : null);
  if (w === null)
    return l?.exitCode === 0 || l?.exitCode === Da
      ? { said: "item", data: Wt(a), isPartial: !0 }
      : { said: "nothing" };
  if (p || m.key === r.slotInUse.key)
    r.overflow = { pointer: m, sections: w, holds: S?.holds ?? zt([w]) };
  if (Js(a, w)) r.olderVersionAt = Date.now();
  return { said: "item", data: Zs(a, w) };
}
function Xr(r) {
  let a = [],
    l = [];
  for (let [p, f] of Object.entries(r ?? {})) {
    if (!Array.isArray(f?.mcpServers)) continue;
    let m = l.length,
      S = f.mcpServers.map((w) => {
        if (typeof w !== "object" || w === null) return w;
        let v = [];
        for (let [E, k] of Object.entries(w))
          if (k?.type === "sdk" && "instance" in k)
            (l.push({ agentName: p, serverName: E }), v.push([E, { type: "sdk", name: k.name ?? E }]));
          else v.push([E, k]);
        return Object.fromEntries(v);
      });
    if (l.length > m) a.push([p, { ...f, mcpServers: S }]);
  }
  return { agents: a.length > 0 ? { ...r, ...Object.fromEntries(a) } : r, ignored: l };
}
function Jr(r) {
  for (let { agentName: a, serverName: l } of r)
    process.emitWarning(
      `Agent "${a}": MCP server "${l}" in its mcpServers was ignored, because a createSdkMcpServer() server works only in the top-level mcpServers option. Move it there and, if the agent has a tools list, add mcp__${l} to it. This will be an error in a later release.`,
      { code: "CLAUDE_SDK_AGENT_IN_PROCESS_SERVER" },
    );
}
function xa(r, a) {
  if (r === "bypassPermissions")
    return "canUseTool will not be invoked: permissionMode 'bypassPermissions' auto-approves every tool call (except explicit deny rules) before the callback is consulted. To gate every tool call, use a PreToolUse hook instead.";
  let l = a.filter((p) => p.length > 0 && !p.includes("("));
  if (l.length === 0) return;
  return `canUseTool will not be invoked for: ${l.join(", ")}. Bare allowedTools entries auto-approve the whole tool before the callback is consulted. To gate every tool call, use a PreToolUse hook; or remove the bare names from allowedTools so they fall through to canUseTool. Allow rules from settings files can also shadow the callback but are not visible here.`;
}
function oo(r, a, l) {
  if (!r) return;
  let p = xa(a, l);
  if (p === void 0) return;
  process.emitWarning(p, { code: "CLAUDE_SDK_CAN_USE_TOOL_SHADOWED" });
}
y();
var Ia = "CLAUDE_SDK_SETTINGS_ARGV_DEPRECATED",
  Na =
    "This app starts its own Claude Code (pathToClaudeCodeExecutable or spawnClaudeCodeProcess) and doesn't set settingsDelivery, so its inline settings or sandbox option go on Claude Code's command line, where other users of the machine can read them. This default is deprecated. A future Claude Agent SDK release will send them over stdin, and a Claude Code older than 2.1.327 can't read them there, so its sessions won't start. Check that this Claude Code is 2.1.327 or newer and set settingsDelivery: 'initialize', or set settingsDelivery: 'argv' to keep them on the command line. Either setting stops this warning.",
  io = o({ value: !1 }, (r) => {
    r.value = !1;
  });
function ao() {
  if (io.value) return;
  ((io.value = !0), process.emitWarning(Na, { type: "DeprecationWarning", code: Ia }));
}
process.env.NoDefaultCurrentDirectoryInExePath = "1";
var Wa = ["enabledPlugins", "extraKnownMarketplaces", "additionalMarketplaces"];
function uo(r) {
  let a;
  try {
    a = b(Ve(r.toString("utf8")));
  } catch {
    return r;
  }
  if (!at(a)) return r;
  let l = !1;
  for (let f of Wa) if (Object.hasOwn(a, f)) (delete a[f], (l = !0));
  let p = a.env;
  if (at(p) && Object.hasOwn(p, "CLAUDE_CONFIG_DIR")) (delete p.CLAUDE_CONFIG_DIR, (l = !0));
  return l ? s(a) : r;
}
function at(r) {
  return r !== null && typeof r === "object" && !Array.isArray(r);
}
async function Va(r, a) {
  if (!r) return;
  let l = r;
  try {
    let p = b(r);
    if (at(p)) {
      let f = p.hybridGatewayIdp;
      for (let m of [p.claudeAiOauth, p.hybridOauth, at(f) && at(f.binding) && f.binding.cloud && f])
        if (at(m) && m.refreshToken) (delete m.refreshToken, (l = s(p)));
      if (p.chatHistoryOauth !== void 0) (delete p.chatHistoryOauth, (l = s(p)));
    }
  } catch {}
  await So(a, l, { mode: 384 });
}
async function Ya() {
  if (process.platform !== "darwin") return;
  let r = to(eo),
    { stdout: a } = await po(r),
    l = Qs(a ?? "");
  if (!a || !l) return a ?? void 0;
  let p = so(new Vt(), b(a), await po(Ys(r, l)), !1);
  return p.said === "item" ? s(p.data) : void 0;
}
function po(r) {
  return new Promise((a) => {
    La(
      "/usr/bin/env",
      [`PATH=${go(or("PATH"))}`, "security", "find-generic-password", "-a", ro(), "-w", "-s", r],
      { cwd: "/", encoding: "utf-8", timeout: 5000, windowsHide: !0 },
      (l, p) => a(l ? { exitCode: l.code, stdout: null } : { exitCode: 0, stdout: p.trim() || null }),
    );
  });
}
async function bo(r, a, l, p, f = 60000, m) {
  if (!V(a)) return;
  let S = Ce(l, p),
    w = await _e(
      r.load({ projectKey: S, sessionId: a }),
      f,
      `SessionStore.load() timed out after ${f}ms for session ${a}`,
    );
  if (!w || w.length === 0) return;
  let v = Ua(),
    E = ee(za(), `${$r}${v}`),
    k = ee(E, ".claude", `${$r}${v.slice(0, 8)}`);
  try {
    let R = ee(k, "projects", S);
    await Pt(R, { recursive: !0, mode: 448 });
    let P = ee(R, `${a}.jsonl`);
    await mo(P, w);
    let N = p?.CLAUDE_CONFIG_DIR ?? process.env.CLAUDE_CONFIG_DIR,
      O = N || ee(Ot(), ".claude"),
      I;
    try {
      I = await ja(ee(O, ".credentials.json"), "utf-8");
    } catch (ne) {
      if (!_(ne)) throw ne;
    }
    if (!N && !(p ?? process.env).ANTHROPIC_API_KEY && !(p ?? process.env).CLAUDE_CODE_OAUTH_TOKEN)
      I = (await Ya()) ?? I;
    await Va(I, ee(k, ".credentials.json"));
    let G = $s(Re("CLAUDE_CONFIG_DIR")),
      x = N || Ot(),
      q = ee(x, ".claude.json");
    (await Qe(q, ee(k, ".claude.json"), void 0, Vr(m, q, G.globalConfig, z.globalConfig())),
      await Qe(ee(O, ".config.json"), ee(k, ".config.json")));
    for (let ne of co) if (ne) await Qe(ee(x, `.claude${ne}.json`), ee(k, `.claude${ne}.json`));
    let se = ee(O, "settings.json");
    (await Qe(se, ee(k, "settings.json"), uo, Vr(m, se, G.userSettings, z.userSettings())),
      await Qe(ee(O, "cowork_settings.json"), ee(k, "cowork_settings.json"), uo));
    for (let ne of co) {
      let Oe = `hybrid-settings${ne}.json`,
        ve = ee(O, "state", Oe);
      if (
        (
          await Ka(ve).catch(() => {
            return;
          })
        )?.isFile()
      )
        (await Pt(ee(k, "state"), { recursive: !0, mode: 448 }), await Qe(ve, ee(k, "state", Oe)));
    }
    if (r.listSubkeys) await Qa(r, { projectKey: S, sessionId: a }, ee(R, a), f);
    return { configDir: k, root: E };
  } catch (R) {
    throw (await Yt(E), R);
  }
}
async function Qa(r, a, l, p) {
  let f = await _e(
    r.listSubkeys({ projectKey: a.projectKey, sessionId: a.sessionId }),
    p,
    `SessionStore.listSubkeys() timed out after ${p}ms for session ${a.sessionId}`,
  );
  for (let m of f) {
    let S = Mt(l, m + ".jsonl");
    if (!m || Zr(m) || m.split(/[\\/]/).includes("..") || !S.startsWith(l + $a)) {
      t(`[SessionStore] skipping unsafe subpath from listSubkeys: ${m}`, { level: "warn" });
      continue;
    }
    let w = await _e(
      r.load({ projectKey: a.projectKey, sessionId: a.sessionId, subpath: m }),
      p,
      `SessionStore.load() timed out after ${p}ms for session ${a.sessionId} subpath ${m}`,
    );
    if (!w || w.length === 0) continue;
    let v = [],
      E = [];
    for (let k of w)
      if (vs(k)) v.push(k);
      else E.push(k);
    if (E.length > 0) (await Pt(lo(S), { recursive: !0 }), await mo(S, E));
    if (v.length > 0) {
      let k = J(v, v.length - 1),
        R = Mt(l, m + ".meta.json");
      await Pt(lo(R), { recursive: !0 });
      let { type: P, ...N } = k;
      await So(R, s(N), { mode: 384 });
    }
  }
}
function Co(r) {
  let a =
    r?.accepted === !0 &&
    (typeof r.directory !== "string" || !(yo.isAbsolute(r.directory) || wo.isAbsolute(r.directory)))
      ? void 0
      : r;
  if (r !== void 0 && a === void 0)
    t(
      "workspaceTrust ignored: accepted requires an absolute directory, as it exists where Claude Code runs",
      { level: "warn" },
    );
  return a;
}
var Xa = [
  "hooks",
  "disableAllHooks",
  "allowManagedHooksOnly",
  "allowedHttpHookUrls",
  "httpHookAllowedEnvVars",
];
function en(r, a) {
  try {
    let l = b(s(r, a));
    return e(r) && !e(l) ? r : l;
  } catch (l) {
    return (t(`An option could not be copied and is used as given: ${C(l)}`, { level: "error" }), r);
  }
}
function Ja(r) {
  try {
    return tn(r, new Map());
  } catch (a) {
    return (t(`An option could not be copied and is used as given: ${C(a)}`, { level: "error" }), r);
  }
}
function tn(r, a) {
  if (typeof r !== "object" || r === null) return r;
  let l = a.get(r);
  if (l !== void 0) return l;
  if (Array.isArray(r)) {
    let f = [];
    a.set(r, f);
    for (let m of r) f.push(tn(m, a));
    return f;
  }
  if (!rn(r)) return r;
  let p = {};
  a.set(r, p);
  for (let [f, m] of Object.entries(r)) Xt(p, f, tn(m, a));
  return p;
}
var Za = new Set([
    "abortController",
    "canUseTool",
    "getHostAuthToken",
    "getOAuthToken",
    "hooks",
    "onElicitation",
    "onUserDialog",
    "sessionStore",
    "spawnClaudeCodeProcess",
    "stderr",
  ]),
  el = new Set(["managedSettings", "settings", "workspaceTrust"]),
  tl = ["managedSettings", "sandbox", "settingSources", "settings", "systemPrompt"];
function Qt(r) {
  if (!r || !rn(r)) return r;
  let a = Object.entries(r),
    l = new Set(Object.keys(r));
  for (let f of tl) {
    let m = l.has(f) ? void 0 : r[f];
    if (m !== void 0) a.push([f, m]);
  }
  let p = {};
  for (let [f, m] of a)
    Xt(
      p,
      f,
      Za.has(f)
        ? m
        : f === "env" && e(m)
          ? { ...m }
          : f === "mcpServers" && e(m)
            ? sl(m)
            : f === "agents" && e(m)
              ? en(m, rl)
              : (el.has(f) && e(m)) || (f === "sandbox" && e(m) && rn(m))
                ? en(m)
                : Ja(m),
    );
  return p;
}
function Xt(r, a, l) {
  Object.defineProperty(r, a, { value: l, enumerable: !0, writable: !0, configurable: !0 });
}
function rn(r) {
  let a = Object.getPrototypeOf(r);
  return a === Object.prototype || a === null;
}
function rl(r, a) {
  return r === "mcpServers" && Array.isArray(a) ? a.map(nl) : a;
}
function nl(r) {
  if (!e(r) || !Object.values(r).some(fo)) return r;
  let a = {};
  for (let [l, p] of Object.entries(r))
    Xt(a, l, fo(p) ? { type: "sdk", name: p.name, instance: !0 } : p);
  return a;
}
function fo(r) {
  return e(r) && r.type === "sdk" && "instance" in r;
}
function sl(r) {
  let a = {};
  for (let [l, p] of Object.entries(r)) Xt(a, l, e(p) && p.type === "sdk" && p.instance ? p : en(p));
  return a;
}
function nn(r, a) {
  let { isSingleUserTurn: l, resumeConfigDir: p, deferSpawn: f, readsStartupMarks: m } = a,
    S = Qt(r),
    { systemPrompt: w, settings: v, managedSettings: E, settingSources: k, sandbox: R, ...P } = S ?? {},
    N = S,
    O,
    I,
    G,
    x;
  if (w === void 0) O = "";
  else if (typeof w === "string") O = w;
  else if (Array.isArray(w)) O = w;
  else if (w.type === "custom") ((O = w.prompt), (x = w.snapshot));
  else if (w.type === "preset") ((I = w.append), (G = w.excludeDynamicSections), (x = w.snapshot));
  process.env.CLAUDE_AGENT_SDK_VERSION = "0.3.354";
  let {
      abortController: q = St(),
      additionalDirectories: se = [],
      projectConfigRoot: ne,
      agent: Oe,
      agents: ve,
      allowedTools: Y = [],
      betas: j,
      canUseTool: ge,
      continue: fe,
      cwd: Se,
      debug: Fe,
      debugFile: Je,
      disallowedTools: ye = [],
      tools: De,
      env: pe,
      executable: lt = ue() ? "bun" : "node",
      executableArgs: ke = [],
      extraArgs: U = {},
      fallbackModel: Ze,
      enableFileCheckpointing: Be,
      toolConfig: Ie,
      forkSession: ze,
      hooks: Ne,
      includeHookEvents: Ge,
      includePartialMessages: he,
      forwardSubagentText: et,
      verbatimPrompts: we = !1,
      onElicitation: dt,
      onUserDialog: re,
      supportedDialogKinds: F,
      perTaskStopAffordance: de,
      askWhenAutoModeCannotCheck: oe,
      rapidFollowupPreempt: We,
      workspaceTrust: me,
      persistSession: tt,
      sessionStore: be,
      sessionStoreFlush: Dt,
      thinking: ut,
      effort: Ro,
      maxThinkingTokens: er,
      maxTurns: Ao,
      maxBudgetUsd: To,
      taskBudget: Po,
      mcpServers: on,
      model: Oo,
      outputFormat: an,
      permissionMode: Mo,
      allowDangerouslySkipPermissions: Do = !1,
      permissionPromptToolName: xo,
      permissionPrompts: Io,
      plugins: ct,
      pluginDelivery: tr = "argv",
      managedSettingsDelivery: rr = "argv",
      settingsDelivery: pt,
      disallowedToolsDelivery: nr = "argv",
      additionalDirectoriesDelivery: ir = "argv",
      mcpServersDelivery: ar = "initialize",
      getOAuthToken: ln,
      getHostAuthToken: dn,
      workload: un,
      resume: lr,
      resumeSessionAt: No,
      resumeDropsTurn: Lo,
      sessionId: Uo,
      skills: cn,
      stderr: Ko,
      strictMcpConfig: Fo,
    } = P,
    pn = Mo;
  if (be && tt === !1)
    throw Error(
      "sessionStore cannot be used with persistSession: false -- the storage adapter requires local writes to mirror from. To avoid keeping a local copy, pass env: { ...process.env, CLAUDE_CONFIG_DIR: dir }, where dir is a new private directory such as fs.mkdtempSync(path.join(os.tmpdir(), 'claude-')), and delete dir when the query ends.",
    );
  $n({ supportedDialogKinds: F, onUserDialog: re });
  let jo = Co(me);
  if (be && fe && !lr && !be.listSessions)
    throw Error("Options.continue with sessionStore requires store.listSessions to be implemented");
  if (be && Be)
    throw Error(
      "enableFileCheckpointing is not yet supported with sessionStore (backup blobs are not mirrored, so rewindFiles() fails after a store-backed resume).",
    );
  if (be && P.spawnClaudeCodeProcess)
    t(
      "sessionStore with custom spawnClaudeCodeProcess: ensure the subprocess CLAUDE_CONFIG_DIR matches the parent (same path, same separators) or transcript_mirror frames will be dropped.",
      { level: "warn" },
    );
  if ((oo(!!ge, pn ?? "default", Y), tr !== "argv" && tr !== "initialize"))
    throw Error("Invalid pluginDelivery. Expected 'argv' or 'initialize'.");
  let fn = tr === "initialize" && ct !== void 0 && ct.length > 0;
  if (rr !== "argv" && rr !== "initialize")
    throw Error("Invalid managedSettingsDelivery. Expected 'argv' or 'initialize'.");
  let dr = rr === "initialize" && Boolean(E);
  if (pt !== void 0 && pt !== "argv" && pt !== "initialize")
    throw Error("Invalid settingsDelivery. Expected 'argv' or 'initialize'.");
  if (nr !== "argv" && nr !== "initialize")
    throw Error("Invalid disallowedToolsDelivery. Expected 'argv' or 'initialize'.");
  let hn = nr === "initialize" && ye.length > 0;
  if (ir !== "argv" && ir !== "initialize")
    throw Error("Invalid additionalDirectoriesDelivery. Expected 'argv' or 'initialize'.");
  let gn = ir === "initialize" && se.length > 0;
  if (ar !== "argv" && ar !== "initialize")
    throw Error("Invalid mcpServersDelivery. Expected 'argv' or 'initialize'.");
  let ur = P.pathToClaudeCodeExecutable;
  if (!ur) {
    let Z = Ga(import.meta.url),
      le = Ba(Z),
      Te = zn((rt) => le.resolve(rt));
    if (!Te)
      throw Error(
        `Native CLI binary for ${process.platform}-${process.arch} not found. Reinstall @anthropic-ai/claude-agent-sdk without --omit=optional, or set options.pathToClaudeCodeExecutable.`,
      );
    ur = Te;
  }
  let cr = an?.type === "json_schema" ? an.schema : void 0,
    te = pe ? { ...pe } : { ...process.env },
    Ho =
      pe?.CLAUDE_CODE_ENTRYPOINT === "claude-desktop" ||
      pe?.CLAUDE_CODE_ENTRYPOINT === "claude-desktop-3p";
  if (!te.CLAUDE_CODE_ENTRYPOINT) te.CLAUDE_CODE_ENTRYPOINT = "sdk-ts";
  if (!te.CLAUDE_AGENT_SDK_VERSION) te.CLAUDE_AGENT_SDK_VERSION = "0.3.354";
  if (Be) te.CLAUDE_CODE_ENABLE_SDK_FILE_CHECKPOINTING = "true";
  if (!Object.keys(te).some((Z) => Z.toUpperCase() === "CLAUDE_CODE_SDK_READS_SESSION_STATE"))
    te.CLAUDE_CODE_SDK_READS_SESSION_STATE = "1";
  if (m && !Object.keys(te).some((Z) => Z.toUpperCase() === "CLAUDE_CODE_SDK_READS_STARTUP_MARKS"))
    te.CLAUDE_CODE_SDK_READS_STARTUP_MARKS = "1";
  let pr = jt(te.CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS),
    qo = Number.isFinite(pr) && pr >= 0 ? pr : Ut;
  if (ln) te.CLAUDE_CODE_SDK_HAS_OAUTH_REFRESH = "1";
  if (dn) te.CLAUDE_CODE_SDK_HAS_HOST_AUTH_REFRESH = "1";
  if (Ie?.askUserQuestion?.previewFormat)
    te.CLAUDE_CODE_QUESTION_PREVIEW_FORMAT = Ie.askUserQuestion.previewFormat;
  for (let [Z, le] of [
    [Ie?.askUserQuestion?.extendedQuestions, "CLAUDE_CODE_QUESTION_EXTENDED"],
    [Ie?.askUserQuestion?.optionalDescriptions, "CLAUDE_CODE_QUESTION_OPTIONAL_DESCRIPTIONS"],
    [!1, "CLAUDE_CODE_AGENT_PROGRESS_SUMMARIES"],
  ])
    if (Z) te[le] = "1";
    else if (!pe) {
      for (let Te of Object.keys(te)) if (Te.toUpperCase() === le) delete te[Te];
    }
  let fr = {};
  if ((zr.inject(Fr.active(), fr), "traceparent" in fr)) {
    for (let Z of ["TRACEPARENT", "TRACESTATE"]) if (!(Z in (pe ?? {}))) delete te[Z];
  }
  for (let [Z, le] of Object.entries(fr)) {
    let Te = Z.toUpperCase();
    if (!(Te in (pe ?? {}))) te[Te] = le;
  }
  let xt = {},
    _n = new Map();
  if (on)
    for (let [Z, le] of Object.entries(on))
      if (le.type === "sdk" && le.instance) _n.set(Z, le);
      else xt[Z] = le;
  let ft;
  if (ut)
    switch (ut.type) {
      case "adaptive":
        ft = { type: "adaptive", display: ut.display };
        break;
      case "enabled":
        ft = { type: "enabled", budgetTokens: ut.budgetTokens, display: ut.display };
        break;
      case "disabled":
        ft = { type: "disabled" };
        break;
    }
  else if (er !== void 0) ft = er === 0 ? { type: "disabled" } : { type: "enabled", budgetTokens: er };
  if (p)
    ((te.CLAUDE_CONFIG_DIR = p),
      (te.CLAUDE_SECURESTORAGE_CONFIG_DIR =
        pe?.CLAUDE_SECURESTORAGE_CONFIG_DIR ??
        pe?.CLAUDE_CONFIG_DIR ??
        process.env.CLAUDE_SECURESTORAGE_CONFIG_DIR ??
        process.env.CLAUDE_CONFIG_DIR ??
        ""));
  let mt =
      U?.["sdk-url"] !== void 0 ||
      Object.keys(U ?? {}).some((Z) => Z.startsWith("sdk-url=")) ||
      ke.some((Z) => /^--sdk-url(=|$)/.test(Z)),
    Bo = Boolean(lr || fe) && !P.pathToClaudeCodeExecutable && !P.spawnClaudeCodeProcess && !mt,
    mr = mt ? [] : (ct ?? []).filter((Z) => Z.requiredByOrganization),
    Sn = ar === "initialize" && Object.keys(xt).length > 0 && !mt,
    ht = typeof v === "object" ? s(v) : v,
    hr;
  try {
    if (!ht || /^\{.*\}$/s.test(ht.trim())) {
      let Z = Nt(ht ? { settings: ht } : {}, R).settings,
        le = Z ? b(Z) : void 0;
      hr = e(le) ? le : void 0;
    }
  } catch {}
  let It = pt === "initialize" && !mt ? hr : void 0;
  if (
    pt === void 0 &&
    hr !== void 0 &&
    !mt &&
    (P.pathToClaudeCodeExecutable || P.spawnClaudeCodeProcess)
  )
    ao();
  let { agents: zo, ignored: $o } = Xr(ve),
    wn = {
      systemPrompt: O,
      appendSystemPrompt: I,
      planModeInstructions: P.planModeInstructions,
      systemPromptSnapshot: x,
      appendSubagentSystemPrompt: P.appendSubagentSystemPrompt,
      toolAliases: P.toolAliases,
      codeRunningMcpTools: P.codeRunningMcpTools,
      excludeDynamicSections: G,
      agents: zo,
      title: P.title,
      skills: cn,
      webSearchIsolationExemptMcpServers: P.webSearchIsolationExemptMcpServers,
      promptSuggestions: P.promptSuggestions,
      agentProgressSummaries: P.agentProgressSummaries,
      forwardSubagentText: et,
      supportedDialogKinds: F,
      perTaskStopAffordance: de,
      askWhenAutoModeCannotCheck: oe,
      rapidFollowupPreempt: We,
      forwardNestedSubagentToolCalls: N?.forwardNestedSubagentToolCalls,
      offersBypassSwitchBack: N?.offersBypassSwitchBack,
      keepsBypassHeld: N?.keepsBypassHeld,
      agentSdkVersion: te.CLAUDE_CODE_ENTRYPOINT.startsWith("claude-desktop")
        ? te.CLAUDE_AGENT_SDK_VERSION
        : void 0,
      allowedControlRequests: N?.allowedControlRequests,
      workspaceTrust: jo,
      plugins: fn ? ct : mr.length > 0 ? mr : void 0,
      managedSettings: dr ? E : void 0,
      settings: It,
      disallowedTools: hn ? ye : void 0,
      additionalDirectories: gn ? se : void 0,
      mcpServers: Sn ? xt : void 0,
      captureSdkMcpManifests: !sr("CLAUDE_AGENT_SDK_DISABLE_MCP_MANIFESTS"),
    };
  (Gn({ hooks: Ne, jsonSchema: cr, initConfig: wn }), Jr($o));
  let bn = new kr({
      abortController: q,
      additionalDirectories: se,
      projectConfigRoot: ne,
      agent: Oe,
      betas: j,
      cwd: Se,
      debug: Fe,
      debugFile: Je,
      executable: lt,
      executableArgs: ke,
      extraArgs: { ...U, ...(un && { workload: un }) },
      readsInitializeAtBoot: Bo || mr.length > 0,
      pathToClaudeCodeExecutable: ur,
      env: te,
      forkSession: ze,
      stderr: Ko,
      thinkingConfig: ft,
      effort: Ro,
      maxTurns: Ao,
      maxBudgetUsd: To,
      taskBudget: Po,
      model: Oo,
      fallbackModel: Ze,
      jsonSchema: cr,
      permissionMode: pn,
      allowDangerouslySkipPermissions: Do,
      permissionPromptToolName: xo,
      permissionPrompts: Io,
      continueConversation: be ? void 0 : fe,
      resume: lr,
      resumeSessionAt: No,
      resumeDropsTurn: Lo,
      sessionId: Uo,
      settings: It ? void 0 : ht,
      settingsViaInitialize: It !== void 0,
      disallowedToolsViaInitialize: hn,
      additionalDirectoriesViaInitialize: gn,
      managedSettings: E && !dr ? s(E) : void 0,
      managedSettingsViaInitialize: dr,
      settingSources: k,
      skills: cn,
      allowedTools: Y,
      disallowedTools: ye,
      tools: De,
      mcpServers: xt,
      mcpServersViaInitialize: Sn,
      strictMcpConfig: Fo,
      canUseTool: !!ge,
      hooks: !!Ne,
      includeHookEvents: Ge,
      includePartialMessages: he,
      persistSession: tt,
      sessionMirror: !!be,
      plugins: ct,
      pluginsViaInitialize: fn,
      sandbox: It ? void 0 : R,
      spawnClaudeCodeProcess: P.spawnClaudeCodeProcess,
      onProcessSpawned: N?.onProcessSpawned,
      onProcessExit: N?.onProcessExit,
      hostSpawn: N?.hostSpawn,
      argsInEnvironment: N?.argsInEnvironment,
      deferSpawn: f,
    }),
    gr = new vt(bn, l, ge, Ne, q, _n, cr, wn, dt, ln, dn, re, we, qo, Ho);
  if (be) {
    let Z = () => ee(te.CLAUDE_CONFIG_DIR || ee(Ot(), ".claude"), "projects"),
      le = Dt === "eager",
      Te = new Ur(
        async (rt, _r) => {
          let gt = ho(rt, Z());
          if (gt) await be.append(gt, _r);
          else
            t(
              `[SessionStore] dropping mirror frame: filePath ${rt} is not under ${Z()} -- subprocess CLAUDE_CONFIG_DIR likely differs from parent (custom spawnClaudeCodeProcess / container?)`,
              { level: "warn" },
            );
        },
        {
          onError: (rt, _r) => {
            let gt = ho(rt, Z());
            if (gt) gr.reportMirrorError(gt, _r.message);
          },
          maxPendingEntries: le ? 0 : Nr,
          maxPendingBytes: le ? 0 : Lr,
        },
      );
    gr.setTranscriptMirrorBatcher(Te);
  }
  return { queryInstance: gr, transport: bn, abortController: q, processEnv: te, verbatimPrompts: we };
}
function sn(r, a, l, p) {
  if (typeof a === "string")
    r.writePrompt(
      s({
        type: "user",
        session_id: "",
        message: { role: "user", content: [{ type: "text", text: a }] },
        parent_tool_use_id: null,
        ...(p && { client_composed: !0 }),
      }) +
        `
`,
    ).catch((f) => l.abort(f));
  else r.streamPrompt(a).catch((f) => l.abort(f));
}
var ol = new Set(["EBUSY", "EMFILE", "ENFILE", "ENOTEMPTY", "EPERM"]);
async function Yt(r) {
  for (let a = 0; ; a++)
    try {
      return await Ha(r, { recursive: !0, force: !0 });
    } catch (l) {
      if (a >= 4 || !ol.has(n(l) ?? "")) return;
      await M((a + 1) * 100);
    }
}
function il(r, a) {
  r.waitForExit()
    .catch(() => {})
    .finally(() => Yt(a));
}
function al({ prompt: r, options: a }) {
  let l = Qt(a);
  if ((l?.resume || l?.continue) && l?.sessionStore) return ll(r, l);
  let {
    queryInstance: p,
    abortController: f,
    verbatimPrompts: m,
  } = nn(l, { isSingleUserTurn: typeof r === "string" });
  return (sn(p, r, f, m), p);
}
function ll(r, a) {
  let {
      queryInstance: l,
      transport: p,
      abortController: f,
      processEnv: m,
      verbatimPrompts: S,
    } = nn({ ...a }, { isSingleUserTurn: typeof r === "string", deferSpawn: !0 }),
    w = Mt(a.cwd ?? "."),
    v = a.sessionStore,
    E = a.loadTimeoutMs ?? 60000,
    k = a.resume;
  return (
    (async () => {
      if (!k)
        k = (
          await _e(v.listSessions(Ce(w, a.env)), E, `SessionStore.listSessions() timed out after ${E}ms`)
        )
          .slice()
          .sort((N, O) => O.mtime - N.mtime)[0]?.sessionId;
      if (!k) return;
      return bo(v, k, w, a.env, a.loadTimeoutMs);
    })()
      .then((P) => {
        if (P) {
          let { configDir: N, root: O } = P;
          p.updateResume(k);
          let I =
            a.env?.CLAUDE_SECURESTORAGE_CONFIG_DIR ??
            a.env?.CLAUDE_CONFIG_DIR ??
            process.env.CLAUDE_SECURESTORAGE_CONFIG_DIR ??
            process.env.CLAUDE_CONFIG_DIR ??
            "";
          (p.updateEnv({ CLAUDE_CONFIG_DIR: N, CLAUDE_SECURESTORAGE_CONFIG_DIR: I }),
            (m.CLAUDE_SECURESTORAGE_CONFIG_DIR = I),
            (m.CLAUDE_CONFIG_DIR = N),
            l.addCleanupCallback(() => il(p, O)));
        }
        if (!l.isClosed()) p.spawn();
      })
      .catch((P) => {
        let N = ae(P);
        (p.spawnAbort(N), l.setError(N));
      }),
    sn(l, r, f, S),
    l
  );
}
async function dl(r = {}) {
  return (await vo({ ...r, options: Qt(r.options) })).warm;
}
async function vo({ options: r, initializeTimeoutMs: a }) {
  let l,
    p = r?.resume;
  if ((p || r?.continue) && r?.sessionStore) {
    let w = Mt(r.cwd ?? ".");
    if (!p) {
      if (!r.sessionStore.listSessions)
        throw Error("Options.continue with sessionStore requires store.listSessions to be implemented");
      let v = r.loadTimeoutMs ?? 60000;
      p = (
        await _e(
          r.sessionStore.listSessions(Ce(w, r.env)),
          v,
          `SessionStore.listSessions() timed out after ${v}ms`,
        )
      )
        .slice()
        .sort((k, R) => R.mtime - k.mtime)[0]?.sessionId;
    }
    if (p) l = await bo(r.sessionStore, p, w, r.env, r.loadTimeoutMs);
  }
  let f, m, S;
  try {
    let I = function () {
        if (O) return;
        ((O = !0), R.close());
      },
      w = nn(l && p && p !== r?.resume ? { ...r, resume: p } : r, {
        isSingleUserTurn: !1,
        resumeConfigDir: l?.configDir,
        readsStartupMarks: !0,
      });
    f = w.queryInstance;
    let { transport: v, abortController: E, verbatimPrompts: k } = w;
    m = v;
    let R = w.queryInstance;
    if (l) {
      let { root: x } = l;
      R.addCleanupCallback(() => {
        S = v
          .waitForExit()
          .catch(() => {})
          .then(() => Yt(x));
      });
    }
    let P = r,
      N = new Ar(a, Ht, P?.onStartupHooksRunning, P?.defaultInitializeTimeoutMs ?? Ct);
    R.setFrameObserver((x) => {
      if (x.type !== "auth_status") N.note(x);
      else if (P?.onStartupAuthStatus) return (N.note(x), P.onStartupAuthStatus(x), "taken");
      if (x.type === "system" && x.subtype === "hook_progress" && x.backgrounded !== !0)
        R.dropUnreadHookProgress(x.hook_id);
    });
    try {
      await N.race(R.initializationResult());
    } catch (x) {
      if (
        x instanceof Error &&
        "errorClass" in x &&
        x.errorClass === "initialize_timeout" &&
        Object.isExtensible(x)
      ) {
        let q = R.startupMarkReached();
        Object.assign(x, { [es]: q?.mark ?? "none", ...(q && { [rs]: q.ageMs }) });
      }
      throw x;
    } finally {
      R.setFrameObserver(void 0);
    }
    let O = !1;
    return {
      warm: {
        query(x) {
          if (O) throw Error("WarmQuery.query() can only be called once");
          O = !0;
          try {
            sn(R, x, E, k);
          } catch (q) {
            throw (R.close(), q);
          }
          if (typeof x === "string") R.setIsSingleUserTurn(!0);
          return R;
        },
        close: I,
        async [Symbol.asyncDispose]() {
          ((O = !0), R.close(), await S);
        },
      },
      query: R,
      transport: v,
    };
  } catch (w) {
    if ((f?.close(), l && !S)) {
      let v = m;
      S = (v ? v.waitForExit().catch(() => {}) : Promise.resolve()).then(() => Yt(l.root));
    }
    throw (await S, w);
  }
}
function _o(r) {
  t(`SpareProcess.onCommands() could not report the commands (${ns(r) ?? "unknown"})`, {
    level: "error",
  });
}
async function ul({ options: r, initializeTimeoutMs: a } = {}) {
  let l = Qt(r);
  if (l?.resume || l?.continue || l?.forkSession)
    throw Error(
      "prewarm(): resume/continue/forkSession describe a session; a spare has none — pass them to query() instead",
    );
  let p = l?.cwd === void 0,
    f;
  if (l?.cwd !== void 0) f = l.cwd;
  else {
    let Y = l?.env,
      j = Y?.CLAUDE_CONFIG_DIR?.trim(),
      ge = Y?.HOME?.trim(),
      fe = Y === void 0 ? T() : j || ee(ge || Ot(), ".claude"),
      Se = Zr(fe) ? fe : ee(Ot(), ".claude");
    if (!Zr(Se))
      throw Error(
        "prewarm(): no absolute config home to park the spare under (neither CLAUDE_CONFIG_DIR nor HOME gives an absolute path); set one of them to an absolute path or pass options.cwd",
      );
    let Fe = ee(Se, "spares");
    (await Pt(Fe, { recursive: !0, mode: 448 }), (f = await Fa(ee(Fe, "spare-"))));
  }
  function m() {
    return p ? qa(f).catch(() => {}) : Promise.resolve();
  }
  let { workspaceTrust: S, ...w } = l ?? {};
  if (S !== void 0)
    t(
      "prewarm(): workspaceTrust is a per-session attestation — pass it to claim(); not sent to the spare",
      { level: "warn" },
    );
  let {
      warm: v,
      query: E,
      transport: k,
    } = await K("sdk_prewarm", async () => {
      try {
        return await vo({
          options: { ...w, cwd: f, extraArgs: { ...w.extraArgs, "await-claim": null } },
          initializeTimeoutMs: a ?? Ct,
        });
      } catch (Y) {
        throw (await m(), Y);
      }
    }),
    R = Object.entries(l?.mcpServers ?? {})
      .filter(([, Y]) => Y.type === "sdk")
      .map(([Y]) => Y),
    P;
  function N() {
    return (
      (P ??= k
        .waitForExit()
        .catch(() => {})
        .then(m)),
      P
    );
  }
  let O = !1,
    I = !1,
    G = !1,
    x,
    q = new Promise((Y, j) => {
      x = { resolve: Y, reject: j };
    });
  q.catch(() => {});
  let se = k.waitForExit().then(
    () => {
      return;
    },
    () => {
      return;
    },
  );
  se.then(() => {
    if (!O)
      ((G = !0), x.reject(Error("spare_exited: the spare process exited before it was claimed")), N());
  });
  let ne, Oe;
  E.setFrameObserver((Y) => {
    if (O || I || Y.type !== "system") return;
    if (Y.subtype.startsWith("ui_") && Oe?.(Y) === !0) return "taken";
    if (Y.subtype === "commands_changed" && Array.isArray(Y.commands))
      try {
        ne?.(Y.commands);
      } catch (j) {
        _o(j);
      }
  });
  let ve = {
    claimed: q,
    exited: se,
    whileParked(Y) {
      return (
        (Oe = Y),
        async (j) => {
          if (O || I) throw Error("the spare is no longer parked");
          if (!/^ui_[a-z_]{1,40}$/.test(j.subtype)) throw Error("not a ui_ request");
          return (await E.request(j)).response;
        }
      );
    },
    onCommands(Y) {
      ((ne = Y),
        K("sdk_spare_commands", async () => {
          let j = await E.supportedCommands();
          if (!O && !I && !G) Y(j);
        }).catch(_o));
    },
    claim({ prompt: Y, options: j }) {
      if (O) throw Error("SpareProcess.claim() can only be called once");
      if (I || G)
        throw Error(
          "SpareProcess.claim(): the spare was closed or has exited; start the session with query()",
        );
      let ge = Xa.filter((re) => j.settings?.[re] !== void 0);
      if (ge.length > 0)
        throw new g(
          `SpareProcess.claim(): hook settings (${ge.join(", ")}) cannot be applied at claim; pass them to prewarm() in Options.settings, where they are in force before any hook, as on a cold start. Nothing was sent: this spare can still be claimed without them.`,
          "SpareProcess.claim(): hook settings cannot be applied at claim",
        );
      let fe =
        typeof j.cwd === "string" &&
        j.cwd.trim() !== "" &&
        !yo.isAbsolute(j.cwd) &&
        !wo.isAbsolute(j.cwd) &&
        j.cwd !== "~" &&
        !j.cwd.startsWith("~/")
          ? Mt(j.cwd)
          : j.cwd;
      O = !0;
      let { agents: Se, ignored: Fe } = Xr(j.agents);
      Jr(Fe);
      let Je = Co(j.workspaceTrust),
        ye = j.settings,
        De = e(ye),
        {
          model: pe,
          agent: lt,
          fastMode: ke,
          permissions: U,
          availableModels: Ze,
          disableAutoMode: Be,
          ...Ie
        } = De ? ye : {},
        ze = {
          model: pe,
          agent: lt,
          fastMode: ke,
          permissions: U,
          availableModels: Ze,
          disableAutoMode: Be,
        },
        Ne =
          ye !== void 0 && (!De || Object.keys(Ie).length > 0)
            ? E.applyFlagSettings(De ? Ie : ye)
            : void 0,
        Ge = E.claimSession({
          cwd: fe,
          ...(j.permissionMode !== void 0 && { permission_mode: j.permissionMode }),
          ...(j.env && { env: j.env }),
          ...(j.additionalDirectories && { additional_directories: j.additionalDirectories }),
          ...(j.appendSystemPrompt !== void 0 && { append_system_prompt: j.appendSystemPrompt }),
          ...(j.title !== void 0 && { title: j.title }),
          ...(Se && { agents: Se }),
          ...(Je?.accepted === !0 && { workspace_trust: Je }),
          sdk_mcp_servers: R,
        }),
        he = [];
      if (j.model !== void 0) he.push(["model", E.setModel(j.model)]);
      if (j.maxThinkingTokens !== void 0)
        he.push(["maxThinkingTokens", E.setMaxThinkingTokens(j.maxThinkingTokens)]);
      let et = Object.values(ze).some((re) => re !== void 0) ? E.applyFlagSettings(ze) : void 0,
        we = ye !== void 0 ? Promise.all([Ne, et]) : void 0;
      if (we !== void 0) he.push(["settings", we]);
      for (let [, re] of he) re.catch(() => {});
      function dt() {
        (k.endInput(), N());
      }
      if (
        (Ge.then(
          async (re) => {
            m();
            let F = {
                cwd: re.cwd ?? fe,
                sessionId: re.session_id,
                parkedMs: re.parked_ms,
                sdkMcpSettled: re.sdk_mcp_settled,
              },
              de = await Promise.allSettled(he.map(([, me]) => me)),
              oe = de.flatMap((me, tt) =>
                me.status === "rejected" ? [`${String(J(he, tt)[0])}: ${C(me.reason)}`] : [],
              ),
              We = we === void 0 ? void 0 : de[he.findIndex(([me]) => me === "settings")];
            if (We?.status === "rejected")
              ((I = !0),
                E.close(),
                x.reject(
                  Object.assign(
                    new g(
                      `settings_not_applied: ${C(We.reason)} — the prompt was not sent and the process was closed; start the session with query()`,
                      "settings_not_applied",
                    ),
                    { claim: F },
                  ),
                ));
            else if (oe.length > 0)
              x.reject(
                Object.assign(
                  new g(
                    `option_not_applied: ${oe.join("; ")} — the prompt was sent and the session runs without these options`,
                    "option_not_applied",
                  ),
                  { claim: F },
                ),
              );
            else x.resolve(F);
          },
          (re) => {
            (dt(), x.reject(re));
          },
        ),
        we === void 0)
      )
        return v.query(Y);
      return (
        Promise.all([Ge, we]).then(
          () => {
            if (I) return;
            try {
              v.query(Y);
            } catch {}
          },
          () => {},
        ),
        E
      );
    },
    close() {
      if (I) return;
      if (((I = !0), O)) E.close();
      else (v.close(), x.reject(Error("spare_closed: the spare was closed before it was claimed")));
      N();
    },
    async [Symbol.asyncDispose]() {
      (ve.close(), await N());
    },
  };
  return ve;
}
async function cl(r, a) {
  let l = await import("./core-baawh2kb.mjs");
  return l.getSessionInfo(r, a);
}
async function pl(r, a, l) {
  let p = await import("./core-myk6t94z.mjs");
  return p.renameSession(r, a, l);
}
async function fl(r, a, l) {
  let p = await import("./core-myk6t94z.mjs");
  return p.tagSession(r, a, l);
}
async function ml(r, a) {
  let l = await import("./core-myk6t94z.mjs");
  return l.archiveSession(r, a);
}
async function hl(r, a) {
  let l = await import("./core-myk6t94z.mjs");
  return l.unarchiveSession(r, a);
}
async function gl(r, a) {
  let l = await import("./core-myk6t94z.mjs");
  return l.deleteSession(r, a);
}
import { join as _l } from "path";
async function Sl({ sourceFile: r, ...a }) {
  let l = await import("./core-tc4dgq83.mjs"),
    p = _l(At(r, ".jsonl"), "subagents");
  return l.copySubagentsToFork({ ...a, from: p, maxBytes: 1 / 0 });
}
i();
import { McpServer as yl } from "@modelcontextprotocol/sdk/server/mcp.js";
import { normalizeObjectSchema as wl } from "@modelcontextprotocol/sdk/server/zod-compat.js";
import { toJsonSchemaCompat as bl } from "@modelcontextprotocol/sdk/server/zod-json-schema-compat.js";
import { globalRegistry as ko } from "zod/v4";
import { version as qe } from "zod/v4/core";
function Eo(r, a, l, p, f) {
  let m = {};
  if (f?.searchHint) m["anthropic/searchHint"] = f.searchHint;
  if (f?.alwaysLoad) m["anthropic/alwaysLoad"] = !0;
  return {
    name: r,
    description: a,
    inputSchema: l,
    handler: p,
    annotations: f?.annotations,
    _meta: Object.keys(m).length > 0 ? m : void 0,
  };
}
var Cl = "CLAUDE_SDK_MCP_TOOL_SCHEMA_UNCONVERTIBLE";
function vl(r) {
  let a = new yl(
    { name: r.name, version: r.version ?? "1.0.0" },
    { capabilities: { tools: r.tools ? {} : void 0 }, instructions: r.instructions },
  );
  if (r.tools)
    r.tools.forEach((p) => {
      let f = p.inputSchema;
      if (kl(p.inputSchema)) {
        let k = [];
        for (let [R, P] of Object.entries(p.inputSchema)) {
          if (!Zt(P)) {
            k.push([R, P]);
            continue;
          }
          let N = Rl(P),
            O = P.description;
          if (O && !ko.has(N)) ko.add(N, { description: O });
          k.push([R, N]);
        }
        f = Object.fromEntries(k);
      }
      let m = a.registerTool(
        p.name,
        {
          description: p.description,
          inputSchema: f,
          annotations: p.annotations,
          _meta: r.alwaysLoad ? { "anthropic/alwaysLoad": !0, ...p._meta } : p._meta,
        },
        p.handler,
      );
      if (!Object.getOwnPropertyDescriptor(m, "enabled")?.configurable || !Object.isExtensible(m))
        return;
      let w = m.enabled,
        v,
        E;
      Object.defineProperty(m, "enabled", {
        configurable: !0,
        enumerable: !0,
        get() {
          if (!w || v === m.inputSchema) return w;
          try {
            let k = wl(m.inputSchema);
            if (k) bl(k, { strictUnions: !0, pipeStrategy: "input" });
            return ((v = m.inputSchema), !0);
          } catch (k) {
            if (E !== m.inputSchema) {
              E = m.inputSchema;
              let R = At(C(k), "."),
                P = [
                  `Tool "${p.name}" on SDK MCP server "${r.name}" was left out of the server's tool list, because its input schema cannot be converted to JSON Schema${R ? `: ${R}` : ""}. The server's other tools are unaffected.`,
                  ...El(p.inputSchema, k),
                ].join(" ");
              if (typeof process < "u" && typeof process.emitWarning === "function")
                process.emitWarning(P, { code: Cl });
              else console.warn(P);
            }
            return !1;
          }
        },
        set(k) {
          w = k;
        },
      });
    });
  let l = Ft(r.timeout);
  return { type: "sdk", name: r.name, instance: a, ...(l !== void 0 && { timeout: l }) };
}
function El(r, a) {
  if (a instanceof ReferenceError)
    return [
      "Something this tool's schema reads, such as a z.lazy target or a default value, is not defined yet. Define every schema this tool uses before passing the server to query(), startup() or setMcpServers(). A zod 4 z.lazy whose function has thrown once stays broken, so create the schema, its tool and the server again to get the tool back.",
    ];
  let f = `${qe.major}.${qe.minor}.${qe.patch}`,
    m = Object.values(r)
      .filter(Zt)
      .map((R) => R._zod?.version)
      .find(
        (R) =>
          typeof R?.major === "number" &&
          (R.major !== qe.major || R.minor !== qe.minor || R.patch !== qe.patch),
      ),
    S =
      m &&
      `this tool's schema was built with zod ${m.major}.${m.minor}.${m.patch}, and this SDK converts schemas with its own zod ${f}`,
    w = `${qe.major}.${qe.minor}`;
  if (!(a instanceof TypeError)) {
    let R = ["Change this tool's schema so that every field can be converted."];
    if (S)
      R.push(
        `A different zod version can also cause this: ${S}, so building the schema with zod ${w} may fix it.`,
      );
    return R;
  }
  let v =
    "a schema this tool uses is not defined yet, or a zod 3 schema is nested inside a zod 4 one. Define every schema this tool uses before passing the server to query(), startup() or setMcpServers(). Build the whole schema with zod 3 or with zod 4, not a mix of the two. A zod 4 z.lazy whose function has thrown once stays broken, so create the schema, its tool and the server again to get the tool back.";
  if (!m) return [`This can mean ${v}`];
  let E = [
      `The zod versions differ: ${S}. Conversion can fail across versions, so build the schema with zod ${w}, or use an SDK release that bundles your zod version.`,
    ],
    k = m.major === 4 && m.minor <= 3;
  if (k)
    E.push(
      `On zod ${m.major}.${m.minor}, a z.record given only one argument also causes this; pass both, as in z.record(keySchema, valueSchema).`,
    );
  return (
    E.push(
      `If ${k ? "neither is the cause" : "the version difference is not the cause"}, it can mean ${v}`,
    ),
    E
  );
}
function Zt(r) {
  return typeof r === "object" && r !== null && "_zod" in r;
}
function kl(r) {
  return D(r) && !("_zod" in r) && !("_def" in r) && typeof r.parse !== "function";
}
function Rl(r) {
  if (
    !(Al(r) ? !Xe(r, !0) : Jt(r) && !Xe(r, !1)) ||
    r._zod.optin !== "optional" ||
    r._zod.optout !== "optional" ||
    typeof r.clone !== "function"
  )
    return r;
  let l = r.clone();
  return ((l._zod.optin = "defaulted"), l);
}
function Al(r) {
  let a = r._zod.version;
  return a?.major === 4 && a.minor < 5;
}
function Xe(r, a, l = new Set()) {
  if (!Zt(r) || l.has(r)) return !1;
  l.add(r);
  let p = r._zod.def;
  switch (p.type) {
    case "lazy":
      return !0;
    case "optional":
      return !a && Xe(p.innerType, a, l);
    case "nullable":
    case "catch":
    case "readonly":
      return Xe(p.innerType, a, l);
    case "pipe":
      return Xe(p.in, a, l) || Xe(p.out, a, l);
    case "union":
      return p.options?.some((f) => Xe(f, a, l)) ?? !1;
    default:
      return !1;
  }
}
function Jt(r, a = new Set()) {
  if (!Zt(r) || a.has(r)) return !1;
  a.add(r);
  let l = r._zod.def;
  switch (l.type) {
    case "default":
    case "prefault":
      return !0;
    case "optional":
    case "nullable":
    case "catch":
    case "readonly":
      return Jt(l.innerType, a);
    case "pipe":
      return Jt(l.in, a);
    case "union":
      return l.options?.some((p) => Jt(p, a)) ?? !1;
    default:
      return !1;
  }
}
async function Tl(r) {
  let { resolveSettingsForSdk: a } = await import("./core-yrj656wn.mjs");
  return a(r);
}
var Pl = new Set(["bypassPermissions", "auto", "acceptEdits"]),
  Ol = new Set(["project"]),
  Ml = new Set(["project", "local"]);
function Dl(r) {
  let a = r.effective.permissions?.defaultMode;
  if (!a || !Pl.has(a)) return r.effective;
  for (let l = r.sources.length - 1; l >= 0; l--) {
    let p = r.sources[l];
    if (p.settings.permissions?.defaultMode !== void 0) {
      if ((Ns.includes(a) ? Ml : Ol).has(p.source)) {
        let { defaultMode: m, ...S } = r.effective.permissions ?? {};
        return { ...r.effective, permissions: S };
      }
      return r.effective;
    }
  }
  return r.effective;
}
async function xl(r, a) {
  let { matchDeniedModelsForSdk: l } = await import("./core-mqqq402v.mjs");
  return l(r, a);
}
async function Il() {
  let [{ createSessionsWatch: r }, a, { decodeWorkSecret: l }] = await Promise.all([
    import("./core-ht9m8zk7.mjs"),
    import("./core-gbs81pz0.mjs"),
    import("./core-bc02t7xq.mjs"),
  ]);
  return { createSessionsWatch: r, ...a, decodeWorkSecret: l };
}
async function Nl(r) {
  let { readUsageStatsForSdk: a } = await import("./core-d1dbt18n.mjs");
  return a(r);
}
import { Readable as Ll } from "stream";
async function Ul(r, a, l) {
  if ((a.on("error", () => {}), r instanceof Ll)) r.on("error", () => {});
  let p = await import("./core-bkhsppke.mjs");
  return p.copyTranscriptForFork(r, a, l);
}
var Kl = [
  "You've hit your",
  "You've reached your",
  "You're out of usage credits",
  "Your org is out of usage · add funds to continue",
  "Your org is out of usage · contact your admin",
  "Your seat type doesn't include usage credits",
  "Your seat type doesn't include usage",
  "Your usage allocation has been disabled by your admin",
  "Your group's usage limit is set to $0",
  "Fable 5 requires usage credits",
  "You're out of extra usage",
  "Your seat type doesn't include extra usage",
];
var Fl = ["This service is disabled for your org"],
  jl = ["You've used", "You're close to"],
  Hl = [
    "You're now using usage credits",
    "You're now using your usage allocation",
    "Now using your usage allocation",
    "Now using usage credits",
    "Now using credits",
    "You're now using extra usage",
    "Now using extra usage",
  ];
export {
  je as AbortError,
  yr as BUILTIN_TOOL_NAMES,
  Us as EXIT_REASONS,
  Pe as HOOK_EVENTS,
  Cr as LEGACY_TOOL_NAME_ALIASES,
  Fl as ORG_POLICY_LIMIT_PREFIXES,
  Fs as SYSTEM_PROMPT_DYNAMIC_BOUNDARY,
  Kl as USAGE_LIMIT_ERROR_PREFIXES,
  Hl as USAGE_TRANSITION_PREFIXES,
  jl as USAGE_WARNING_PREFIXES,
  ml as archiveSession,
  Sl as copySubagentsForFork,
  Ul as copyTranscriptForFork,
  vl as createSdkMcpServer,
  gl as deleteSession,
  Dl as filterEscalatingDefaultMode,
  cl as getSessionInfo,
  Il as loadRemoteControlHost,
  xl as matchDeniedModels,
  ul as prewarm,
  al as query,
  Nl as readUsageStats,
  pl as renameSession,
  Tl as resolveSettings,
  dl as startup,
  fl as tagSession,
  Eo as tool,
  hl as unarchiveSession,
};
