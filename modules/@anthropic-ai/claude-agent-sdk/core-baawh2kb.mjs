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
import { E, S, Cs, s, b, V, Ce } from "./core-8et0tpj6.mjs";
import { Gn, be, ee, nn, Lr, Nr, et, Mr, Do, xo, Io, rn, Po } from "./core-77wh0s0b.mjs";
import "./core-0ra482sy.mjs";
import "./core-xrryagk9.mjs";
import "./core-9q4mamz4.mjs";
import "./core-64bde750.mjs";
import "./core-ayx7fzcv.mjs";
import "./core-71mfk7xy.mjs";
import "./core-58bhf36n.mjs";
import "./core-nq7qyrq6.mjs";
import { Mn, xt, Le, dt, Ar, yo } from "./core-ckt9m458.mjs";
import "./core-q7c749fn.mjs";
import { r } from "./core-j7zpwb3c.mjs";
import { Zt } from "./core-36rc1j63.mjs";
import { readFile as M } from "fs/promises";
import { dirname as B, join as O } from "path";
import * as c from "zod/v4";
var N = r(() => c.object({ customTitle: c.string() })),
  D = r(() =>
    c.object({
      by: c.enum([
        "user",
        "command",
        "peer",
        "host",
        "model",
        "remote",
        "hook",
        "auto",
        "collision",
        "carried",
      ]),
      at: c.iso.datetime(),
      onServer: c.object({ session: c.string(), title: c.string() }).optional(),
    }),
  );
function K(i, e) {
  return O(B(Zt(i)), e, "custom-title.json");
}
async function w(i, e, o) {
  return (await _(i, e, o))?.customTitle;
}
async function _(i, e, o) {
  let n = await z(K(i, e), o);
  if (n === void 0) return;
  let t;
  try {
    t = JSON.parse(n);
  } catch {
    return;
  }
  let l = N().safeParse(t);
  if (!l.success) return;
  let a = Gn(l.data.customTitle);
  return a ? { customTitle: a, set: D().safeParse(t).data } : void 0;
}
async function z(i, e) {
  if (E() && e !== void 0)
    try {
      let o = dt(i);
      if (o !== void 0) {
        let n = await e.readText([o]);
        if (!n.ok) return;
        let t = n.value.items[0];
        return t.found ? t.value : void 0;
      }
    } catch {
      return;
    }
  if (S()) return;
  try {
    return await M(i, "utf8");
  } catch {
    return;
  }
}
import * as u from "zod/v4";
var ye = r(() => u.looseObject({ type: u.literal("continued-in"), continuedInSessionId: u.string() })),
  Pe = r(() =>
    u.looseObject({
      type: u.literal("assistant"),
      isApiErrorMessage: u.boolean().optional(),
      message: u.looseObject({ stop_reason: u.string().nullish() }).optional(),
    }),
  );
function h(i, e, o, n, t, { includeUnnamed: l = !1 } = {}) {
  let { head: a, tail: d, mtime: p, size: y } = e,
    f = ee(a),
    I = f.indexOf(`
`),
    C = I >= 0 ? f.slice(0, I) : f;
  if (C.includes('"isSidechain":true') || C.includes('"isSidechain": true')) return null;
  let x =
      et(d, "custom-title") ||
      n ||
      et(a, "custom-title") ||
      et(d, "ai-title") ||
      et(a, "ai-title") ||
      void 0,
    T = Do(a) || void 0,
    v = nn(a, "timestamp"),
    k;
  if (v) {
    let m = Date.parse(v);
    if (!Number.isNaN(m)) k = m;
  }
  let P =
    x ||
    Mr(d, "lastPrompt") ||
    Mr(d, "summary") ||
    T ||
    xo(f) ||
    Io(a) ||
    ([f, ee(d)].some((m) => /"subtype": ?"voice_call_talk"/.test(m)) ? "Voice call" : "");
  if (!P) {
    if (!l) return null;
    let m = ee(d),
      j = nn(f, "entrypoint") ?? Lr(m, "entrypoint");
    if (
      !(
        (j === "claude-vscode" || j === "sdk-cli") &&
        `${f}
${m}`
          .split(
            `
`,
          )
          .some(
            (g) =>
              g.includes('"promptKept":false') ||
              (g.includes('"type":"user"') &&
                g.includes('"rowSource":"harness"') &&
                !g.includes('"isMeta":true')),
          )
      )
    )
      return null;
  }
  let A = Lr(d, "gitBranch") || nn(a, "gitBranch") || void 0,
    F = Nr(d, "relocated", "relocatedCwd") || nn(a, "cwd") || o || void 0,
    L = et(d, "tag") || void 0;
  return {
    sessionId: i,
    summary: P || "Untitled",
    ...(!P && { unnamed: !0 }),
    lastModified: p,
    fileSize: y,
    customTitle: x,
    firstPrompt: T,
    gitBranch: A,
    cwd: F,
    tag: L,
    createdAt: k,
    archived: yo(t, e),
  };
}
async function R(i, e = {}, o, n) {
  let t = V(i);
  if (!t) return;
  let l = E(),
    a = l ? o : void 0,
    d = await Po(t, e.dir, xt(a), l, n);
  if (!d) return;
  let p = await rn(d.filePath, Le(Mn(d.filePath, a)));
  if (!p) return;
  let [y, f] = await Promise.all([
    et(p.tail, "custom-title") === void 0 ? w(d.filePath, t, a) : void 0,
    Ar(d.filePath, t, a),
  ]);
  return h(t, p, d.projectPath, y, f) ?? void 0;
}
async function An(i, e) {
  if (e?.sessionStore) return J(e.sessionStore, i, e);
  return R(i, e);
}
function U(i) {
  return Cs(
    i.map((e) => s(e)).join(`
`) +
      `
`,
  );
}
function H(i, e) {
  let o = Buffer.from(i, "utf-8"),
    n = o.length,
    t = o.subarray(0, be).toString("utf-8"),
    l = n > be ? o.subarray(n - be).toString("utf-8") : t;
  return { mtime: e, size: n, head: t, tail: l };
}
function W(i) {
  let e = i.trimEnd(),
    o = e.slice(
      e.lastIndexOf(`
`) + 1,
    );
  try {
    let n = b(o);
    if (typeof n === "object" && n !== null && "timestamp" in n && typeof n.timestamp === "string") {
      let t = Date.parse(n.timestamp);
      if (!Number.isNaN(t)) return t;
    }
  } catch {}
  return Date.now();
}
async function G(i, e, o) {
  let n = Ce(o),
    t = await i.load({ projectKey: n, sessionId: e });
  if (!t || t.length === 0) return null;
  return U(t);
}
async function J(i, e, o) {
  if (!V(e)) return;
  let n = await G(i, e, o.dir);
  if (!n) return;
  let t = H(n, W(n));
  return h(e, t) ?? void 0;
}
export { An as getSessionInfo };
