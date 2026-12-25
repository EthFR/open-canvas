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
import { n, _, i, e, Vt, At, s, re } from "./core-8et0tpj6.mjs";
import "./core-58bhf36n.mjs";
import { sn, Mo } from "./core-ayx7fzcv.mjs";
import { $n } from "./core-77wh0s0b.mjs";
import { constants as Q } from "buffer";
import { lstat as Y, lutimes as V, mkdir as Z, open as ee, readdir as te } from "fs/promises";
import { basename as ne, dirname as O, join as j } from "path";
i();
import { StringDecoder as z } from "string_decoder";
var H = 65536;
async function* G(a, d) {
  let c = Buffer.allocUnsafe(H),
    f = new z("utf8"),
    b = d ? d.end - d.start : 1 / 0,
    S = 0,
    y = [];
  while (S < b) {
    let { bytesRead: r } = await a.read(c, 0, Math.min(c.length, b - S), d ? d.start + S : null);
    if (r === 0) break;
    S += r;
    let h = f.write(c.subarray(0, r)),
      u = 0;
    for (
      let l = h.indexOf(`
`);
      l !== -1;
      l = h.indexOf(
        `
`,
        u,
      )
    )
      (y.push(h.slice(u, l)), yield W(y.join("")), (y = []), (u = l + 1));
    if (u < h.length) y.push(h.slice(u));
  }
  let T = y.join("") + f.end();
  if (T.length > 0) yield W(T);
  return S;
}
function W(a) {
  return a.endsWith("\r") ? a.slice(0, -1) : a;
}
var K = new Set([
  "agentType",
  "description",
  "effort",
  "enclosingToolUseId",
  "finished",
  "isBuiltIn",
  "isFork",
  "launchedOnNamedModel",
  "launchedWithDefaults",
  "model",
  "modelNotNamed",
  "name",
  "pickedEffortModel",
  "reportTaken",
  "requestNonInteractive",
  "requestShape",
  "restartResumes",
  "restartResumesSetBackBy",
  "revivedAt",
  "spawnDepth",
  "sweptByStop",
  "toolUseId",
  "warningOwed",
  "worktreeCleanlyRemoved",
]);
function q(a, d, c, { unlimited: f, isNested: b, isNamedByResult: S }) {
  let y = d.map((g) => g.slice(g.indexOf(".") + 1)),
    T = a !== null || y.some((g) => g.startsWith("meta.json")),
    r = T ? N(a ?? "") : { agentType: "general-purpose" },
    h =
      y.every((g) => /^(jsonl|meta\.json|prefix\.json)(\.tmp\.\w+)?$/.test(g)) &&
      r.isBuiltIn !== !1 &&
      (!b || r.parentAgentId !== void 0) &&
      Object.entries(r).every(
        ([g, k]) =>
          K.has(g) ||
          (g === "parentAgentId" && typeof k === "string" && f.has(`agent-${k}`)) ||
          (g === "stoppedByUser" && (k === !1 || r.sweptByStop === !0)) ||
          (g === "spawnedWithWorktree" && r.worktreeCleanlyRemoved === !0),
      ),
    u = r.agentType === "general-purpose" || r.isFork === !0;
  if (h && (r.finished === !0 || !S) && (u || r.isBuiltIn === !0))
    return u ? { ...r, agentType: "general-purpose", isFork: void 0 } : r;
  if (h && u && r.parentAgentId === void 0 && r.warningOwed === void 0 && (T || J(c))) return;
  let l =
      r.isBuiltIn === !0 &&
      (r.agentType === "Explore" || r.agentType === "Plan" || r.agentType === "web-fetch"),
    B = r.finished === !0 && !y.includes("stopped-by-user");
  return {
    ...(l && { agentType: r.agentType, isBuiltIn: !0 }),
    ...(r.finished === !0 && { finished: !0 }),
    requireCanUseTool: !0,
    stoppedByUser: !l || !B || (r.stoppedByUser === !0 && r.sweptByStop !== !0),
    ...(!l && B && (r.stoppedByUser !== !0 || r.stoppedForCopy === !0) && { stoppedForCopy: !0 }),
    toolUseId: r.toolUseId,
    parentAgentId: r.parentAgentId,
  };
}
function X(a) {
  return !a || a.agentType === "general-purpose" || a.agentType === "claude";
}
function J(a) {
  for (let d of a
    .split(
      `
`,
    )
    .slice(0, -1))
    if (d.includes('"attributionAgent":')) {
      let c = N(d);
      if (Object.keys(c).length === 0 || c.attributionAgent !== void 0)
        return c.attributionAgent === "general-purpose" || c.attributionAgent === "fork";
    }
  return !1;
}
function N(a) {
  try {
    let d = re(a);
    return e(d) ? d : {};
  } catch {
    return {};
  }
}
var se = 52428800,
  L = 2097152;
async function Te(a) {
  let { from: d, forkFile: c, only: f, agentIds: b } = a,
    S = j(At(c, ".jsonl"), "subagents"),
    y = new Map(),
    T = async (t) => y.get(t) ?? (await a.behindLink?.(j(d, t))) ?? j(d, t),
    r = new Map(),
    h = async (t) => {
      let o = r.get(t) ?? (await Y(await T(t)));
      return (r.set(t, o), o);
    },
    u = new Map(),
    l = b && new Set(b.map((t) => `agent-${t}`));
  try {
    for (let t of [O(d), d]) if (!(await Y(t)).isDirectory()) return;
    for (let t of await te(d)) {
      let o = Vt(t, ".");
      if (t.startsWith("agent-") && (l || (!Mo(t) && !t.includes(".jsonl."))))
        u.set(o, [...(u.get(o) ?? []), t]);
    }
  } catch (t) {
    if (!_(t)) {
      a.warn(`Couldn't list the subagents to copy: ${n(t)}`);
      return;
    }
  }
  for (let t of l ?? [])
    if (!u.has(t) && /^[\w-]+$/.test(t)) {
      let o = `${t}.jsonl`;
      (u.set(t, [o]), y.set(o, j(O(O(d)), o)));
    }
  for (let t of f?.runningTaskIds ?? []) u.delete(`agent-${t}`);
  let B = new Map();
  for (let t of u.keys())
    if (f || l?.has(t) === !1) {
      let o = await sn(await T(`${t}.meta.json`), L);
      B.set(N(o ?? "").toolUseId, t);
    }
  let g = new Set(l),
    k = (t) => {
      let o = /"tool_use"|"toolUseResult"/.test(t) ? N(t) : {},
        m = `agent-${Object(o.toolUseResult).agentId}`;
      if (!u.has(m)) return U([o], B);
      return (g.add(m), [m]);
    };
  if (l && B.size > 0)
    try {
      let t = await ee(c, $n);
      try {
        let o = [];
        for await (let m of G(t)) o.push(...k(m));
        o.forEach((m) => l.add(m));
      } finally {
        await t.close();
      }
    } catch (t) {
      a.warn(`Couldn't read the fork for its subagents: ${n(t)}`);
    }
  let x = [];
  for (let t of f ? [] : u.keys())
    if (l?.has(t) ?? !0) {
      let o = await h(`${t}.jsonl`).catch(() => null);
      x.push([t, o?.mtimeMs ?? 0]);
    }
  let C = new Set(
      f
        ? U(f.rows, B).reverse()
        : x.sort(([t, o], [m, M]) => Number(g.has(m)) - Number(g.has(t)) || M - o).map(([t]) => t),
    ),
    v = new Set(),
    D = a.maxBytes ?? se;
  e: for (let t of C) {
    let o = `${t}.jsonl`,
      m = `${t}.meta.json`;
    try {
      let M = l ? await sn(j(d, m), L, { throwTransient: !0 }).catch(() => "{}") : null,
        I = await sn(await T(o), Math.min(D, Q.MAX_STRING_LENGTH));
      if (I === null) a.warn(`${o} is unreadable or over the size limit`);
      let R = new Map(),
        F = u.get(t) ?? [];
      for (let p of l ? [] : F)
        if (p !== o) {
          let w = await sn(await T(p), L);
          if (w === null) (a.warn(`Couldn't read ${p}`), (I = null));
          else R.set(p, w);
        }
      D -= Buffer.byteLength(I ?? "");
      let E = [];
      if (l) {
        if (I === null || !F.includes(o)) continue;
        let p = q(M, F, I, { unlimited: v, isNested: !l.has(t), isNamedByResult: g.has(t) });
        if (p && !y.has(o)) R.set(m, s(p));
        if (X(p)) v.add(t);
        E.push(
          ...I.split(
            `
`,
          ).flatMap(k),
        );
      }
      if (f) {
        if (!I || !R.has(m) || (await h(m)).mtimeMs > f.endsAt) continue;
        let p = "";
        for (let w of I.split(
          `
`,
        ).slice(0, -1)) {
          let A = N(w);
          if (Date.parse(String(A.timestamp)) > f.endsAt) continue e;
          let P = f.rowIds.get(A.parentLastUuid);
          if (A.type === "fork-context-ref" && P)
            w = s({ ...A, parentSessionId: ne(c, ".jsonl"), parentLastUuid: P });
          (E.push(...U([A], B)),
            (p +=
              w +
              `
`));
        }
        I = p;
      }
      if (I !== null) R.set(o, I);
      await Z(S, { recursive: !0, mode: 448 });
      for (let [p, w] of R) await a.createFile(S, p, w, 384);
      E.forEach((p) => C.add(p));
      for (let p of [o, m].filter((w) => R.has(w) && F.includes(w))) {
        let { atime: w, mtime: A } = await h(p);
        await V(j(S, p), w, A);
      }
    } catch (M) {
      a.warn(`Couldn't copy ${o}: ${n(M)}`);
    }
  }
}
function U(a, d) {
  return a.flatMap((c) => {
    let f = e(c) && e(c.message) && c.message.content;
    return Array.isArray(f)
      ? f.flatMap((b) => (b?.type === "tool_use" && typeof b.id === "string" && d.get(b.id)) || [])
      : [];
  });
}
export { Te as copySubagentsToFork };
