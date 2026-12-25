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
import { g, n, Y, i, N, Bt, O, T, h, E, S, ue, s, Tt, V, Ce } from "./core-8et0tpj6.mjs";
import { De, qn, dn } from "./core-nq7qyrq6.mjs";
import { Un } from "./core-xrryagk9.mjs";
import "./core-9q4mamz4.mjs";
import { l } from "./core-58bhf36n.mjs";
import { me, No, an } from "./core-ayx7fzcv.mjs";
import "./core-q7c749fn.mjs";
import { Kn, gt, F, Nt, on, zn, Vn, mt, Ur } from "./core-77wh0s0b.mjs";
import "./core-j7zpwb3c.mjs";
import { Je } from "./core-64bde750.mjs";
import "./core-71mfk7xy.mjs";
import { xt, Le, dt, Or } from "./core-ckt9m458.mjs";
import { Rr } from "./core-36rc1j63.mjs";
i();
import { randomUUID as we } from "crypto";
import { constants as re } from "fs";
import { open as Ae, readdir as _, realpath as U, rm as oe, stat as Fe } from "fs/promises";
import { basename as R, dirname as b, join as y } from "path";
O();
i();
import { mkdir as he } from "fs/promises";
import { dirname as ge } from "path";
async function L(e, t, r, o) {
  let a = Or(e, t),
    c = s({ archived: r.archived, at: new Date().toISOString(), by: r.by });
  if (E() && o !== void 0) {
    let d = dt(a);
    if (d !== void 0) {
      let u = await o.write(d, c, { mode: 384 });
      if (!u.ok) throw Error("Session archive: record not writable via storage", { cause: u.error });
      return;
    }
  }
  if (S()) throw Error("Session archive: this process keeps no files");
  (await he(ge(a), { recursive: !0, mode: 448 }), await an(a, c, 384));
}
import {
  lstat as ye,
  lutimes as ve,
  mkdir as Oe,
  readFile as it,
  stat as st,
  writeFile as Pe,
} from "fs/promises";
import { basename as A, dirname as be, join as B, resolve as ct, sep as ft } from "path";
h();
i();
N();
function H() {
  return B(T(), "state", "deleted-transcripts");
}
function z(e) {
  return B(H(), Je(e.toLowerCase()));
}
function W(e) {
  return z(`${A(be(e))}/${A(e)}`);
}
function Ee(e) {
  return z(A(e));
}
async function G(e) {
  if (e.length === 0 || S()) return;
  await Oe(H(), { recursive: !0, mode: 448 }).catch(() => {});
  let t = e.flatMap((r) => [W(r), Ee(r)]);
  for (let r = 0; r < t.length; r += C) await Promise.all(t.slice(r, r + C).map(Te));
}
var C = 32;
async function Te(e) {
  await Pe(e, "", { flag: "wx", mode: 384 }).catch(() => {});
  let t = new Date();
  await ve(e, t, t).catch(() => {});
}
async function J(e) {
  return S()
    ? void 0
    : ye(W(e)).then(
        ({ mtimeMs: t }) => t,
        () => {
          return;
        },
      );
}
i();
import { constants as X } from "fs";
import * as D from "fs/promises";
var Z = No | X.O_DIRECTORY | X.O_NOFOLLOW | me,
  ke = 40864,
  je = new Set(["EMFILE", "ENFILE", "ENOMEM"]),
  q = 16,
  _e = 512;
async function ee(e) {
  if ((await De(e)) !== "directory") return;
  let t = [];
  if (await Me().catch((o) => (t.push(o), !1))) await te(e, 1, t).catch((o) => t.push(o));
  else if (t.length === 0) await dn(e);
  if (t.length > 0) {
    let o = n(t[0]);
    throw Object.assign(
      new g(
        `${o}: could not delete everything in '${e}'`,
        "removeTreeByDescriptor: could not delete everything",
      ),
      { code: o, path: e },
    );
  }
}
async function Me() {
  let e;
  try {
    return (
      (e = await D.open("/", Z)),
      await D.lstat(`/proc/self/fd/${e.fd}/.`),
      (await D.statfs("/proc/self/fd")).type === ke &&
        process.permission?.has("fs.write", "/proc/self/fd") !== !1
    );
  } catch (t) {
    if (je.has(n(t))) throw t;
    return !1;
  } finally {
    await e?.close();
  }
}
async function te(e, t, r) {
  if (t > _e) throw Object.assign(Error("too deep"), { code: "ENAMETOOLONG" });
  let o = await D.open(e, Z).catch(Q);
  try {
    let a = Buffer.from(`/proc/self/fd/${o?.fd}/`),
      c = (o && (await D.readdir(a, "buffer").catch(Q))) ?? [];
    for (let d = 0; d < c.length; d += q) {
      let u = c.slice(d, d + q).map((f) => Buffer.concat([a, f])),
        m = await Promise.all(u.map((f) => De(f).catch((p) => r.push(p))));
      for (let f of u.filter((p, w) => m[w] === "directory"))
        await te(f, t + 1, r).catch((p) => r.push(p));
    }
  } finally {
    await o?.close();
  }
  await De(e);
}
function Q(e) {
  if (!Y(e)) throw e;
}
function j(e) {
  return Object.assign(e, { code: "SESSION_NOT_FOUND" });
}
var Ne = 64;
function K(e) {
  return E() ? e : void 0;
}
async function ie(e, t, r = {}, o) {
  if (!V(e)) throw Error(`Invalid sessionId: ${e}`);
  if (!t.trim()) throw Error("title must be non-empty");
  let a =
    s({ type: "custom-title", customTitle: t.trim(), sessionId: e }) +
    `
`;
  await pe(e, a, r, K(o));
}
async function se(e, t, r = {}, o) {
  if (!V(e)) throw Error(`Invalid sessionId: ${e}`);
  if (t !== null) {
    let c = Tt(t).trim();
    if (!c) throw Error("tag must be non-empty (use null to clear)");
    t = c;
  }
  let a =
    s({ type: "tag", tag: t ?? "", sessionId: e }) +
    `
`;
  await pe(e, a, r, K(o));
}
async function ae(e, t, r = {}, o) {
  if (!V(e))
    throw new g(`Invalid sessionId: ${e}`, "setSessionArchived: invalid sessionId (must be a UUID)");
  let a = E(),
    c = a ? o : void 0,
    d = new Set();
  for await (let { filePath: f } of Ur(e, r.dir, xt(c), a)) d.add(f);
  if (d.size === 0)
    throw j(
      new g(
        r.dir
          ? `Session ${e} not found in project directory for ${r.dir}`
          : `Session ${e} not found in any project directory`,
        "setSessionArchived: session not found",
      ),
    );
  let m = (await Promise.allSettled([...d].map((f) => L(f, e, { archived: t, by: "sdk" }, c)))).find(
    (f) => f.status === "rejected",
  );
  if (m) throw m.reason;
}
async function Re(e, t) {
  for (let r of await _(e).catch(() => []))
    if (r.startsWith(`${t}.jsonl.superseded-rc-`)) await oe(y(e, r), { force: !0 });
}
async function ce(e, t = {}, r) {
  if (!V(e)) throw Error(`Invalid sessionId: ${e}`);
  let o = K(r),
    a = await Ie(t, o),
    c = !1;
  for (let m of a) {
    await Re(m, e);
    let f = y(m, `${e}.jsonl`);
    if (E() && o !== void 0) {
      let w = on(m, o.isKeySegment);
      if (w !== void 0) {
        if (await xe(w, e, o, f)) return;
        continue;
      }
    }
    let p;
    try {
      ({ size: p } = await Fe(f));
    } catch (w) {
      let v = n(w);
      if (v === "ENOENT" || v === "ENOTDIR") continue;
      throw w;
    }
    if (p === 0) continue;
    (await de(f), await oe(f, { force: !0 }), await I(y(m, e)), (c = !0));
    break;
  }
  let d = new Set();
  for (let m of c ? [] : a) {
    let f = y(m, `${e}.jsonl`);
    if ((await J(f)) !== void 0) d.add(y(m, e));
  }
  let u =
    c || d.size > 0
      ? await _(F()).catch(() => {
          return;
        })
      : void 0;
  if (u !== void 0) {
    let m = new Set(a),
      f = new RegExp(`^${e}(\\.superseded-\\d+)?$`),
      p = new RegExp(`^${e}\\..*jsonl`, "i"),
      w = [];
    for (let v of new Set([...m, ...u.map((k) => y(F(), k))])) {
      if (!m.has(v) && w.length === 0) break;
      let k = await _(v).catch((P) => (n(P) === "ENOTDIR" ? [] : void 0));
      if (!k || k.some((P) => p.test(P))) {
        w = [];
        break;
      }
      for (let P of m.has(v) ? k : []) if (f.test(P)) w.push(y(v, P));
    }
    w.forEach((v) => d.add(v));
  }
  for (let m of d) {
    let f = b(m),
      p = await Promise.all([b(f), f].map(Bt)),
      [w, v] = await Promise.all(
        [b(b(f)), f].map((P) =>
          U(P).catch(() => {
            return;
          }),
        ),
      );
    if (!p.every(({ kind: P }) => P === "directory") || v === void 0 || b(b(v)) !== w) continue;
    let k = await De(m);
    if (k === "directory") await I(m);
    c ||= k !== "absent";
  }
  if (c) return;
  throw j(
    Error(
      t.dir
        ? `Session ${e} not found in project directory for ${t.dir}`
        : `Session ${e} not found in any project directory`,
    ),
  );
}
async function de(e) {
  let t = b(e),
    r = await U(t).catch(() => t);
  await G(R(r) === R(t) ? [e] : [e, y(r, R(e))]);
}
function I(e) {
  if (l() === "windows") return qn(e, (t) => dn(t, fe));
  return ue() ? qn(e) : qn(e, ee);
}
var $e = new Set(["EISDIR", "ENOTSUP", "UNKNOWN"]);
async function fe(e) {
  let t = await Bt(e);
  if (t.kind === "error" && !$e.has(t.code)) throw t.error;
  if (t.kind === "junction") return !0;
  let [r, o] = await Promise.all(
    [e, b(e)].map((a) =>
      U(a).catch(() => {
        return;
      }),
    ),
  );
  return r !== void 0 && o !== void 0 && b(r) !== o;
}
async function xe(e, t, r, o) {
  let { backend: a, transcriptKey: c } = r,
    d = c(e, t),
    u = await a.statMeta(d);
  if (!u.ok) {
    if (u.error.code === "NotFound") return !1;
    throw Error("Session delete: transcript unreadable via storage", { cause: u.error });
  }
  if ((u.value.storedBytes ?? u.value.size) === 0) return !1;
  await de(o);
  let m = y(b(o), t);
  if (!(await fe(m))) await I(y(m, Rr));
  for (let p of ["transcript", "sidecar"]) {
    let w = await a.deleteScope({ namespace: p, projectKey: e, sessionId: t });
    if (!w.ok)
      throw Error("Session delete: session directory not deletable via storage", { cause: w.error });
  }
  let f = await a.delete(d);
  if (!f.ok) throw Error("Session delete: transcript not deletable via storage", { cause: f.error });
  return !0;
}
async function Ie(e, t) {
  if (e.dir) {
    let o = await zn(e.dir, Kn(t, E())),
      a = await ne(o, t),
      c;
    try {
      c = await Un(o);
    } catch {
      c = [];
    }
    for (let d of c) {
      if (d === o) continue;
      a.push(...(await ne(d, t)));
    }
    return a;
  }
  let r = F();
  if (E() && t !== void 0) {
    let o = await le(t);
    if (o === void 0) return [];
    if (o.laterPageFailed) throw Error("Session delete: project listing incomplete via storage");
    return o.names.map((a) => y(r, a));
  }
  try {
    return (await _(r, { withFileTypes: !0 }))
      .filter((a) => a.isDirectory() || a.isSymbolicLink())
      .map((a) => y(r, a.name));
  } catch {
    return [];
  }
}
async function ne(e, t) {
  let r = Le(t);
  if (r === void 0 || !r.hoverRestOn) return mt(e);
  let o = await mt(e, r),
    a = Nt(e),
    c = process.platform === "win32",
    d = [];
  for (let u of o) if (u === a || (await Vn(u, e, c, r))) d.push(u);
  return d;
}
async function le(e) {
  let t = [],
    r,
    o = 0;
  try {
    do {
      let a = await e.backend.listEntries(
        { namespace: "transcript" },
        { skipScopeStats: !0, ...(r !== void 0 && { cursor: r }) },
      );
      if (!a.ok) return o === 0 ? void 0 : { names: t, laterPageFailed: !0 };
      for (let c of a.value.items) {
        let d = gt(c, e.isKeySegment);
        if (d !== void 0) t.push(d);
      }
      r = a.value.cursor;
    } while (r && ++o < Ne);
    return { names: t, laterPageFailed: Boolean(r) };
  } catch {
    return o === 0 && t.length === 0 ? void 0 : { names: t, laterPageFailed: !0 };
  }
}
async function pe(e, t, r, o) {
  let a = `${e}.jsonl`;
  if (r.dir) {
    let u = await zn(r.dir, Kn(o, E()));
    for (let f of await mt(u, Le(o))) if (await M(y(f, a), t, x(f, e, o))) return;
    let m;
    try {
      m = await Un(u);
    } catch {
      m = [];
    }
    for (let f of m) {
      if (f === u) continue;
      for (let p of await mt(f, Le(o))) if (await M(y(p, a), t, x(p, e, o))) return;
    }
    throw j(Error(`Session ${e} not found in project directory for ${r.dir}`));
  }
  let c = F();
  if (E() && o !== void 0) {
    let u = await le(o);
    if (u === void 0)
      throw j(
        new g(
          `Session ${e} not found (no projects directory)`,
          "Session not found (no projects directory)",
        ),
      );
    let { names: m } = u;
    for (let f of m) {
      let p = y(c, f);
      if (await M(y(p, a), t, x(p, e, o))) return;
    }
    throw j(
      new g(
        `Session ${e} not found in any project directory`,
        "Session not found in any project directory",
      ),
    );
  }
  let d;
  try {
    d = await _(c);
  } catch {
    throw j(Error(`Session ${e} not found (no projects directory)`));
  }
  for (let u of d) if (await M(y(c, u, a), t)) return;
  throw j(Error(`Session ${e} not found in any project directory`));
}
async function M(e, t, r) {
  if (E() && r !== void 0) return Ue(r, t);
  let o;
  try {
    o = await Ae(e, re.O_WRONLY | re.O_APPEND);
  } catch (a) {
    let c = n(a);
    if (c === "ENOENT" || c === "ENOTDIR") return !1;
    throw a;
  }
  try {
    let { size: a } = await o.stat();
    if (a === 0) return !1;
    let c = process.platform === "win32" ? a : void 0,
      d = Buffer.from(t, "utf8"),
      u = 0;
    while (u < d.length) {
      let { bytesWritten: m } = await o.write(d, u, d.length - u, c);
      if (m <= 0)
        throw new g(
          `tryAppend: short write to ${e} stalled with ${d.length - u} bytes remaining`,
          "tryAppend: zero-progress short write",
        );
      if (((u += m), c !== void 0)) c += m;
    }
    return !0;
  } finally {
    await o.close();
  }
}
async function Ue({ backend: e, key: t }, r) {
  let o = await e.append(t, [{ data: r }], { precondition: { type: "ifExists", nonEmpty: !0 } });
  if (!o.ok) {
    if (o.error.code === "NotFound") return !1;
    throw Error("Session append: transcript not writable via storage", { cause: o.error });
  }
  return !0;
}
function x(e, t, r) {
  if (!E() || r === void 0) return;
  let o = on(e, r.isKeySegment);
  return o === void 0 ? void 0 : { backend: r.backend, key: r.transcriptKey(o, t) };
}
async function ir(e, t, r) {
  if (r?.sessionStore) return Ke(r.sessionStore, e, t, r.dir);
  return ie(e, t, r);
}
async function sr(e, t, r) {
  if (r?.sessionStore) return Be(r.sessionStore, e, t, r.dir);
  return se(e, t, r);
}
async function ar(e, t) {
  return Se(e, !0, t);
}
async function cr(e, t) {
  return Se(e, !1, t);
}
async function dr(e, t) {
  if (!V(e)) throw new g(`Invalid sessionId: ${e}`, "deleteSession: invalid sessionId (must be a UUID)");
  if (t?.sessionStore) {
    if (!t.sessionStore.delete) return;
    let r = Ce(t.dir);
    await t.sessionStore.delete({ projectKey: r, sessionId: e });
    return;
  }
  return ce(e, t);
}
async function Se(e, t, r) {
  if (r?.sessionStore)
    throw new g(
      "Archiving is not supported with sessionStore: a SessionStore holds transcript entries, and the archived mark is not one",
      "setSessionArchived: sessionStore is not supported",
    );
  return ae(e, t, r);
}
async function Ke(e, t, r, o) {
  if (!V(t)) throw new g(`Invalid sessionId: ${t}`, "renameSession: invalid sessionId (must be a UUID)");
  if (!r.trim()) throw Error("title must be non-empty");
  let a = Ce(o);
  await e.append({ projectKey: a, sessionId: t }, [
    {
      type: "custom-title",
      customTitle: r.trim(),
      sessionId: t,
      uuid: we(),
      timestamp: new Date().toISOString(),
    },
  ]);
}
async function Be(e, t, r, o) {
  if (!V(t)) throw new g(`Invalid sessionId: ${t}`, "tagSession: invalid sessionId (must be a UUID)");
  if (r !== null) {
    let c = Tt(r).trim();
    if (!c) throw Error("tag must be non-empty (use null to clear)");
    r = c;
  }
  let a = Ce(o);
  await e.append({ projectKey: a, sessionId: t }, [
    { type: "tag", tag: r ?? "", sessionId: t, uuid: we(), timestamp: new Date().toISOString() },
  ]);
}
export {
  ar as archiveSession,
  dr as deleteSession,
  ir as renameSession,
  sr as tagSession,
  cr as unarchiveSession,
};
