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
import { o, y, w, N, k, O, ws } from "./core-8et0tpj6.mjs";
import { cn } from "./core-9q4mamz4.mjs";
import { Z } from "./core-wnzg7nkg.mjs";
O();
import { execFile as C } from "child_process";
import { promisify as L } from "util";
import { existsSync as E, lstatSync as S, readdirSync as g, statSync as f } from "fs";
import { isAbsolute as T, join as P } from "path";
function u(t, r) {
  if (process.platform !== "darwin" || Boolean(r.DEVELOPER_DIR)) return !1;
  try {
    return (
      (t.includes("/")
        ? t
        : (r.PATH ?? "")
            .split(":")
            .filter((e) => T(e))
            .map((e) => P(e, t))
            .find((e) => E(e))) === "/usr/bin/git" &&
      f("/Library/Developer/CommandLineTools", { throwIfNoEntry: !1 }) === void 0 &&
      S("/var/db/xcode_select_link", { throwIfNoEntry: !1 }) === void 0 &&
      !g("/Applications").some((e) => /^Xcode.*\.app$/i.test(e)) &&
      f("/var/select/developer_dir", { throwIfNoEntry: !1 }) === void 0
    );
  } catch {
    return !1;
  }
}
y();
N();
import { isAbsolute as v, parse as A, resolve as p, sep as x } from "path";
class a {
  #t;
  constructor(t) {
    this.#t = t;
  }
  get path() {
    return this.#t;
  }
  static filesystemRoot() {
    return new a(A(process.execPath).root || x);
  }
  static forTests(t) {
    if (!v(t)) throw Error("a test start folder must be absolute");
    return new a(t);
  }
}
function I(t, r, s, e) {
  let n = { ...e };
  for (let i of Object.keys(e)) if (/^(?:OLD)?PWD$/i.test(i)) delete n[i];
  return { cwd: t.path, args: ["-C", r, ...s], env: n };
}
var R = "bot_protected_tengu_crystalline_harp",
  b = o({ hostsSessions: !1 }, (t) => {
    t.hostsSessions = !1;
  });
function D() {
  return b.hostsSessions && w(R, !0);
}
function m(t, r, s) {
  if (!D()) return null;
  let e = a.filesystemRoot(),
    n = t === void 0 && F(r) ? e.path : p(t ?? ".");
  return I(e, n, r, s);
}
function F(t) {
  let r = 0;
  while (t[r] === "-c") r += 2;
  let s = t[r + 1];
  return t[r] === "-C" && s !== void 0 && p(s) === s;
}
var G = !1;
function h() {
  return G;
}
var _ = { GIT_REFERENCE_BACKEND: "files" };
var H = L(C);
async function Un(t) {
  if (h()) return [];
  let r = cn("git");
  if (r === null || u(r, process.env)) return [];
  try {
    let s = [
        "-c",
        "core.hooksPath=/dev/null",
        "-c",
        "core.fsmonitor=",
        "worktree",
        "list",
        "--porcelain",
      ],
      e = process.env,
      n = {
        ...Z(
          e,
          (l, d) => /^(?:ANTHROPIC|AWS|CLAUDE|OTEL)_/i.test(d) || d === e.CLAUDE_CODE_HOST_AUTH_ENV_VAR,
        ),
        ...ws(e),
        ..._,
      },
      i = m(t, s, n),
      { stdout: c } = await H(r, i?.args ?? s, {
        cwd: i?.cwd ?? t,
        env: i?.env ?? n,
        timeout: 5000,
        windowsHide: !0,
      });
    if (!c) return [];
    return c
      .split(
        `
`,
      )
      .filter((l) => l.startsWith("worktree "))
      .map((l) => k(l.slice(9)));
  } catch {
    return [];
  }
}
export { Un };
