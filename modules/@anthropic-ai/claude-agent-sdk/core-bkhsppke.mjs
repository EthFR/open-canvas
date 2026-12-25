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
  Ko,
  Ft,
  Qn,
  $o,
  zo,
  Br,
  pn,
  Vo,
  Yo,
  Jo,
  Xo,
  Ne,
  c,
  er,
  A,
  i,
  e,
  s,
  bs,
  re,
  lo,
  In,
  Er,
  uo,
  ks,
  q,
} from "./core-8et0tpj6.mjs";
import "./core-77wh0s0b.mjs";
import { vt } from "./core-hfnmxx5f.mjs";
import "./core-q7c749fn.mjs";
import { pipeline as we } from "stream/promises";
function ie(n, o) {
  return n.filter((t) => {
    let r = pn(t);
    if (r === void 0) return !0;
    if (o.has(r)) return !1;
    return (o.add(r), !0);
  });
}
function se(n) {
  if (n === void 0) return;
  let o = In(n) ?? { type: "unknown" };
  if (o.type !== "client_configured" || !e(n)) return o;
  let t = ks(n.directory_id) ? { ...o, directory_id: n.directory_id } : o;
  if (uo(n.plugin_id)) return { ...t, plugin_id: n.plugin_id };
  return t.plugin_id_hash === void 0 && n.plugin_id === void 0 ? t : { ...t, plugin_id: Er };
}
function z(n) {
  return typeof n === "string" && /^msg_(?:staging_|local_)?[A-Za-z0-9]{1,64}$/.test(n);
}
var de = 2147483648;
function ae(n) {
  return n === "artifact" || n === "memory" || n === "session" ? n : void 0;
}
function ue(n) {
  return n === "read" || n === "write" || n === "copy" ? n : void 0;
}
function B(n, o = !1) {
  if (!e(n)) return;
  if (n.response_id !== void 0)
    return z(n.response_id)
      ? {
          response_id: n.response_id,
          listed: Array.isArray(n.listed) ? n.listed.filter(z) : [],
          ...(q(n.mark_sent_by) && { mark_sent_by: n.mark_sent_by }),
        }
      : void 0;
  let t = {};
  if (typeof n.tool_name === "string") t.tool_name = n.tool_name;
  if (q(n.tool_use_id)) t.tool_use_id = n.tool_use_id;
  if (q(n.event_id)) t.event_id = n.event_id;
  if (t.tool_use_id === void 0 && t.event_id === void 0) return;
  if (t.tool_use_id !== void 0 && t.tool_name === void 0) t.tool_name = "";
  if (n.inner_call_index !== void 0) {
    if (
      typeof n.inner_call_index !== "number" ||
      !Number.isSafeInteger(n.inner_call_index) ||
      n.inner_call_index < 0 ||
      n.inner_call_index >= de
    )
      return;
    t.inner_call_index = n.inner_call_index;
  }
  if (n.no_message === !0) t.no_message = !0;
  if (n.implicit === !0) t.implicit = !0;
  if (n.carried === !0) t.carried = !0;
  if (n.no_edge === !0) t.no_edge = !0;
  if (n.no_content === !0) t.no_content = !0;
  let r = se(n.server);
  if (r !== void 0) t.server = r;
  if (q(n.mcp_tool_name)) t.mcp_tool_name = n.mcp_tool_name;
  let u = zo(n.web, o);
  if (u !== void 0) t.web = u;
  if (n.plugin_id !== void 0) t.plugin_id = uo(n.plugin_id) ? n.plugin_id : Er;
  if ("source" in n && n.source !== void 0) {
    let a = n.source;
    if (!e(a) || !q(a.type) || !(q(a.id) || a.id === null)) return;
    t.source = { type: a.type, id: a.id };
  }
  if (t.source?.type === "claude_code_session" && (n.file === "transcript" || n.file === "other"))
    t.file = n.file;
  if ("touched" in n && n.touched !== void 0) {
    let a = n.touched;
    if (!e(a)) return;
    let g = ae(a.kind),
      m = ue(a.action),
      { version: w, previous_version: d, created: y, resource_kind: l } = a,
      k = g === "memory" && m === "write" && a.id !== null;
    if (
      g === void 0 ||
      m === void 0 ||
      !(q(a.id) || a.id === null) ||
      !(a.to === void 0 || q(a.to)) ||
      !(
        w === void 0 ||
        (g === "memory" && m !== "copy" && a.id !== null && typeof w === "string" && lo.test(w))
      ) ||
      !(d === void 0 || (k && typeof d === "string" && lo.test(d))) ||
      !(y === void 0 || (k && y === !0)) ||
      (d !== void 0 && y !== void 0) ||
      ((d !== void 0 || y !== void 0) && (w === void 0 || d === w)) ||
      !(l === void 0 || (g === "memory" && a.id !== null && Br(l)))
    )
      return;
    t.touched = {
      kind: g,
      id: a.id,
      action: m,
      ...(a.to !== void 0 && { to: a.to }),
      ...(typeof w === "string" && { version: w }),
      ...(typeof d === "string" && { previous_version: d }),
      ...(y === !0 && { created: y }),
      ...(Br(l) && { resource_kind: l }),
    };
  }
  return t;
}
var E = 1;
function O(n, ...o) {
  for (let t of o) if (!n.incomplete?.includes(t)) n.incomplete = [...(n.incomplete ?? []), t];
}
function fe(n) {
  if (!e(n)) return;
  let o = Yo.find((u) => u === n.type),
    t = Vo.find((u) => u === n.via);
  if (o === void 0 || t === void 0) return;
  let r = o === "unknown" ? (n.id === null ? null : void 0) : q(n.id) ? n.id : void 0;
  return r === void 0 ? void 0 : { type: o, id: r, via: t, ...(q(n.started) && { started: n.started }) };
}
function H(n) {
  if (n.v !== E || !Array.isArray(n.sessions)) return { sessions: [], lost: !0 };
  let o = n.sessions.map(fe);
  return { sessions: x(o.flatMap((t) => t ?? [])), lost: o.some((t) => t === void 0) };
}
function x(n) {
  let o = new Set();
  return n.filter((t) => {
    let r = Jo(t);
    if (o.has(r)) return !1;
    return (o.add(r), !0);
  });
}
function K(n) {
  return e(n) && e(n.forkedFrom) && q(n.forkedFrom.sessionId) ? n.forkedFrom.sessionId : void 0;
}
function Y(n, o) {
  return { type: "claude_code_session", id: n, via: o };
}
var P = new WeakMap();
function G(n) {
  let o = P.get(n);
  if (o === void 0) {
    o = new Map();
    for (let [t, r] of n.entries()) {
      let u = pn(r);
      if (u !== void 0) o.set(u, t);
    }
    P.set(n, o);
  }
  return o;
}
function D(n) {
  return n.snapshot === !0 || e(n.delta);
}
function T(n, o, t = []) {
  if (n.type === "data-flow-incomplete") {
    O(o, ...$o(n.codes));
    return;
  }
  if (n.type !== "data-flow-records") return;
  if (n.v !== E) {
    O(o, Ft);
    return;
  }
  if (!Array.isArray(n.records)) {
    O(o, Ft);
    return;
  }
  let r = n.records.flatMap((d) => B(d) ?? []);
  if (r.length < n.records.length) O(o, Ft);
  let u = o.records.splice(o.records.findLastIndex((d) => d.response_id === void 0) + 1),
    a = new Map(D(n) ? [] : u.map((d) => [d.response_id, d])),
    g = [],
    m = new Set();
  for (let d of r)
    if (d.response_id === void 0) g.push(d);
    else {
      let { listed: y, ...l } = d;
      (y?.forEach((k) => {
        (a.delete(k), m.add(k));
      }),
        a.set(d.response_id, l));
    }
  for (let d of m.size > 0 ? t : [])
    if (d.records.findLast(({ response_id: l }) => l === void 0 || m.has(l))?.response_id !== void 0)
      d.records = d.records.filter(({ response_id: l }) => !m.has(l));
  if (n.snapshot === !0) {
    o.records = [...ie(g, new Set()), ...a.values()];
    return;
  }
  if (g.length === 0 && n.delta === void 0) {
    a.forEach((d) => o.records.push(d));
    return;
  }
  let w = G(o.records);
  for (let d of g) {
    let y = pn(d),
      l = y === void 0 ? void 0 : w.get(y),
      k = l === void 0 ? void 0 : o.records[l];
    if (l === void 0 || k === void 0) {
      if ((o.records.push(d), y !== void 0)) w.set(y, o.records.length - 1);
      continue;
    }
    if (Xo(d, k)) {
      o.records[l] = d;
      continue;
    }
    if ((d.no_message === !0 && k.no_message !== !0) || d.web !== void 0)
      o.records[l] = {
        ...k,
        ...(d.no_message === !0 && { no_message: !0 }),
        ...(d.web !== void 0 && { web: d.web }),
      };
  }
  if ((a.forEach((d) => o.records.push(d)), e(n.delta))) {
    let { after: d, total: y } = n.delta,
      l = [...t],
      k = l.length > 1 ? new Set(l.flatMap((h) => [...G(h.records).keys()])) : w;
    if (typeof y !== "number" || k.size < y || !k.has(pn(B(d) ?? {}) ?? "")) O(o, Qn);
  }
}
function N(n, o) {
  let t = n.get(o);
  if (t === void 0) ((t = { records: [] }), n.set(o, t));
  return t;
}
function V(n) {
  let o = { records: [] };
  return (
    T({ type: "data-flow-records", v: E, records: n.flatMap((t) => t.records) }, o),
    O(o, ...n.flatMap((t) => t.incomplete ?? [])),
    o
  );
}
A();
var ce = ["ldr"];
function Z(n) {
  if (typeof n.accountUuid !== "string" || n.accountUuid === "") return;
  let o = Array.isArray(n.restricted) ? n.restricted : [],
    t = ce.filter((r) => o.includes(r));
  return {
    accountUuid: n.accountUuid,
    organizationUuid: typeof n.organizationUuid === "string" ? n.organizationUuid : void 0,
    ...(t.length > 0 && { restricted: t }),
    ...((n.via === "login" || n.via === "console") && { via: n.via }),
    ...(typeof n.workspaceId === "string" &&
      n.workspaceId.startsWith("wrkspc_") && { workspaceId: n.workspaceId }),
    ...(typeof n.profileAccountUuid === "string" &&
      n.profileAccountUuid && { profileAccountUuid: n.profileAccountUuid }),
  };
}
var le = "mixed";
function X(n, o) {
  let t = Ne(o)?.toLowerCase();
  return t === void 0 || t === n ? n : n === void 0 ? t : le;
}
var Q = "api-request-route",
  pe = ["login", "key", "token", "cloud", "gateway", "none"],
  C = { provider: "unrecorded", credential: "unrecorded" };
function J(n) {
  let { provider: o, credential: t } = n;
  if (typeof o !== "string" || typeof t !== "string") return;
  if (o === C.provider && t === C.credential) return C;
  return { provider: vt(o) ? o : "other", credential: pe.includes(t) ? t : "other" };
}
function ee(n) {
  return `${n.provider}:${n.credential}`;
}
var me = /^\d{4}-\d\d-\d\dT[\d:.]+(Z|[+-]\d\d:\d\d)$/;
function ne(n, o) {
  let { began: t, account: r, organization: u, isMixed: a } = o;
  if ([t, r, u, a].every((m) => m === void 0)) return n ?? {};
  if (
    n?.isMixed ||
    a !== void 0 ||
    typeof t !== "string" ||
    typeof r !== "string" ||
    typeof u !== "string" ||
    !me.test(t) ||
    Number.isNaN(Date.parse(t))
  )
    return { isMixed: !0 };
  if (n?.began === void 0) return { began: t, account: r, organization: u };
  if (n.account !== r || n.organization !== u) return { isMixed: !0 };
  let g = Date.parse(n.began) - Date.parse(t);
  return g > 0 || (g === 0 && t < n.began) ? { ...n, began: t } : n;
}
i();
var ye = new Set(["user", "assistant", "attachment", "system", "progress"]);
function te(n) {
  return ye.has(n.type) && typeof n.uuid === "string";
}
var ge = { isSidechain: !1, sessionKind: void 0, entrypointInherited: void 0, nestedSession: void 0 },
  kn = {
    ...ge,
    teamName: void 0,
    agentName: void 0,
    slug: void 0,
    sourceToolAssistantUUID: void 0,
    summarizedTurnPromptUuids: void 0,
    droppedPromptUuids: void 0,
    sentAsUuid: void 0,
    turnAttributionKey: void 0,
    askedToGoOn: void 0,
  };
A();
function oe(n, o) {
  return c([...er(o).filter((t) => t !== ""), ...(n ?? [])]);
}
class L {
  #n;
  #o = {
    hybridOrganizations: new Set(),
    requestRoutes: new Map(),
    contentReplacements: [],
    memoryModes: [],
  };
  #r = new Set();
  #i = new Set();
  #e = new Map();
  #t = new Set();
  constructor(n) {
    this.#n = n;
  }
  read(n) {
    let o = this.#o,
      { type: t } = n;
    if (te(n)) {
      let r = K(n);
      if (r !== void 0) this.#i.add(r);
      if (t === "system" && n.subtype === "compact_boundary" && n.isSidechain !== !0)
        this.#t.add(n.sessionId);
      if (n.dataFlowOn !== !0 && !n.isSidechain) for (let u of this.#e.values()) O(u, Ko);
      return !1;
    } else if (t === "history-suppression") o.historySuppressed = !0;
    else if (t === "hybrid-organization") {
      let r = X(void 0, n.organizationUuid);
      if (r !== void 0) o.hybridOrganizations.add(r);
    } else if (t === "session-owner") {
      let r = Z(n);
      if (!r?.restricted) return !1;
      o.owner ??= r;
    } else if (t === "curious-sprout") o.chatMark = ne(o.chatMark, n);
    else if (t === "isolation-latch") {
      if (!n.side || n.side === "web") return !1;
      o.heldToConnectors = !0;
    } else if (t === Q) {
      let r = J(n);
      if (r !== void 0) o.requestRoutes.set(ee(r), r);
    } else if (t === "ended-by-model") this.#r.add(n.sessionId);
    else if (t === "data-flow-records" || t === "data-flow-incomplete") {
      if (typeof n.sessionId === "string" && n.agentId === void 0) {
        if (
          (T({ ...n, type: t }, N(this.#e, n.sessionId), this.#e.values()),
          t === "data-flow-records" && D(n))
        )
          this.#t.delete(n.sessionId);
      }
    } else if (n.sessionId !== this.#n) return !1;
    else if (t === "content-replacement" && Array.isArray(n.replacements))
      o.contentReplacements.push(...n.replacements.filter((r) => e(r)));
    else if (t === "atis-latch" && typeof n.atis === "string" && /^[\x21-\x7e]*$/.test(n.atis))
      o.atisLatch = n.atis;
    else if (t === "tools-used" && Array.isArray(n.tools)) {
      let { tools: r, stated: u } = o.toolsUsed ?? {};
      o.toolsUsed = {
        tools: oe(r, n.tools),
        stated: Array.isArray(n.stated) ? c([...(u ?? []), ...er(n.stated)]) : u,
      };
    } else if (t === "memory-mode") o.memoryModes.push(n);
    else if (t === "derived-from") {
      let { sessions: r, lost: u } = H(n);
      if (((o.derivedFrom = x(u ? [...(o.derivedFrom ?? []), ...r] : r)), u)) O(N(this.#e, this.#n), Ft);
    } else if (t === "relocated" && typeof n.relocatedCwd === "string" && n.relocatedCwd !== "")
      o.relocatedCwd = n.relocatedCwd;
    else return !1;
    return !0;
  }
  isEnded(n) {
    let o = n.filter((t) => t.type !== "progress");
    return o
      .slice(
        Math.max(
          0,
          o.findLastIndex((t) => !t.parentUuid),
        ),
      )
      .some((t) => this.#r.has(t.sessionId));
  }
  marksFor(n) {
    let o = { ...this.#o, isEnded: this.isEnded(n) };
    if (this.#e.has(this.#n)) {
      if (((o.dataFlow = V([...this.#e.values()])), [...this.#e.keys()].some((t) => this.#t.has(t))))
        O(o.dataFlow, Qn);
    }
    if (o.dataFlow || o.derivedFrom) {
      let t = new Set(o.derivedFrom?.map((r) => r.id));
      o.derivedFrom = x([
        ...(o.derivedFrom ?? []),
        ...[...this.#i]
          .filter((r) => !t.has(r))
          .concat(this.#n)
          .map((r) => Y(r, "fork")),
      ]);
    }
    return o;
  }
}
var v = Buffer.from(`
`),
  W = '{"parentUuid":',
  he = new Set(["bridge-session", "worktree-state", "file-history-delta", "file-history-snapshot"]),
  ke = new Set(["ended-by-model", "memory-mode"]),
  _e = new Set(["custom-title", "ai-title", "agent-name"]);
async function qn(n, o, t = {}) {
  let r = { wasCut: !1 };
  return (await we(Re(n, t, r), o), r);
}
async function* Re(n, o, t) {
  let r = [o],
    u = !0,
    a = !1,
    g = new Map(),
    m = new Set(),
    w = new Map(),
    d = null,
    y = v,
    l;
  for await (let h of Se(n)) {
    let R = Math.max(
        0,
        h.findIndex((f) => f !== 0),
      ),
      M = h.toString("latin1", R, R + 64),
      j = h.at(-1) === v[0],
      p = j && M.startsWith(W) ? void 0 : I(h, R),
      S = p?.type ?? /^\{"type":"([\w-]+)"/.exec(M)?.[1];
    if (u && S === "fork-request") {
      if (!p) throw Error("The fork's copy of the conversation is damaged");
      let { before: f, withoutNames: _, plan: U } = p;
      r.unshift({
        before: typeof f === "string" ? f : void 0,
        withoutNames: _ === !0,
        plan: e(U) ? { from: String(U.from), to: String(U.to) } : void 0,
      });
      continue;
    }
    if (((u = !1), !j)) {
      if (!p) break;
      h = Buffer.concat([h, v]);
    }
    t.wasCut ||= r.some(
      ({ before: f }) =>
        f !== void 0 &&
        ['"uuid":', '"source_uuid":', '"mergedSendUuids":['].some((_) => h.includes(`${_}"${f}"`)),
    );
    let b = M.startsWith(W + "null") ? I(h, R) : p,
      F =
        b?.parentUuid === null &&
        !b.isSidechain &&
        b.type !== "progress" &&
        b.subtype !== "compact_boundary";
    if (
      ((a ||= t.wasCut && F && !m.has(b.sessionId)),
      p && S !== "relocated" && !(a && ke.has(S)) && new L(String(p.sessionId)).read(p))
    ) {
      let f = !t.wasCut;
      if (f) m.add(p.sessionId);
      if (!f || S !== "data-flow-records") {
        let _ = s({ ...p, sessionId: void 0 });
        (g.delete(_), g.set(_, { row: p, isAboveCut: f }));
      }
    }
    if (t.wasCut) {
      if (!l) {
        let _ = I(h, R);
        if (((l = I(y, 0) ?? {}), _?.parentUuid !== void 0)) {
          let U = F && !a ? null : w.get(_.parentUuid);
          if (U !== void 0 && U !== d)
            yield bs({
              type: "last-prompt",
              leafUuid: U && _.parentUuid,
              explicit: !0,
              rewound: !0,
              sessionId: l.sessionId,
            });
          l.uuid = _.parentUuid ?? _.logicalParentUuid;
        }
      }
      if (o.endAtCut) return;
      let f = Oe(h, R);
      if (f)
        ((l = { ...f, parentUuid: l.uuid ?? null, sessionId: l.sessionId, slug: void 0 }),
          yield s(l) +
            `
`);
    } else if (p?.type === "file-history-snapshot") {
      let f = Object.assign({}, p.snapshot, { trackedFileBackups: {}, failedFirstBackups: void 0 });
      yield s({ ...p, snapshot: f }) +
        `
`;
    } else if (p?.type === "bridge-session" && p.bridgeSessionId) {
      yield h;
      let { sessionId: f } = p;
      yield s({ type: S, sessionId: f, bridgeSessionId: "", lastSequenceNum: 0 }) +
        `
`;
    } else if (p?.type === "worktree-state") {
      let f = Object(p.worktreeSession).worktreePath;
      ((t.leftWorktree = typeof f === "string" ? f : void 0),
        yield s({ ...p, worktreeSession: null }) +
          `
`);
    } else if (!he.has(S) && !(_e.has(S) && r.some((f) => f.withoutNames))) {
      if (M.startsWith(W) || p?.parentUuid !== void 0) {
        y = h.subarray(R);
        let f = p ?? I(h, R) ?? {};
        if (F) {
          (m.clear(), w.clear());
          for (let [_, U] of g) if (U.row.sessionId !== f.sessionId) g.delete(_);
        }
        if ((m.add(f.sessionId), f.message || F)) ((d = f.message ? f.uuid : null), w.set(f.uuid, d));
        else w.set(f.uuid, w.get(f.parentUuid));
      } else if (S === "last-prompt" && p?.explicit && (p.rewound || w.has(p.leafUuid)))
        d = p.leafUuid && w.get(p.leafUuid);
      yield r.reduce(Ue, h);
    }
  }
  m.delete(void 0);
  let k = m.size === 1 ? [...m][0] : void 0;
  if (o.sessionId) m.add(o.sessionId);
  for (let h of o.endAtCut ? [] : m)
    for (let { row: R, isAboveCut: M } of g.values())
      if (!M || h !== k)
        yield s({ ...R, sessionId: h }) +
          `
`;
}
function Oe(n, o) {
  let t = n.includes('"cowork_memory_context"') ? I(n, o) : void 0,
    { type: r, content: u, anchor: a } = Object(t?.attachment);
  return r === "cowork_memory_context" && u === null && !a ? t : void 0;
}
function Ue(n, { plan: o }) {
  if (!o) return n;
  let t = Buffer.from(`"slug":${s(o.from)}`),
    r = n.lastIndexOf(t);
  return r < 0
    ? n
    : Buffer.concat([n.subarray(0, r), Buffer.from(`"slug":${s(o.to)}`), n.subarray(r + t.length)]);
}
async function* Se(n) {
  let o = [];
  for await (let t of n) {
    let r = 0;
    for (let u; (u = t.indexOf(10, r) + 1) > 0; r = u)
      (o.push(t.subarray(r, u)), yield Buffer.concat(o.splice(0)));
    o.push(t.subarray(r));
  }
  yield Buffer.concat(o);
}
function I(n, o) {
  try {
    let t = re(n.toString("utf8", o));
    return e(t) ? t : void 0;
  } catch {
    return;
  }
}
export { qn as copyTranscriptForFork };
