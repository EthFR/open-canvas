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
import { r } from "./core-j7zpwb3c.mjs";
import { Gr, Kr, M, L, re } from "./core-8et0tpj6.mjs";
import { Fn } from "./core-agx2z01r.mjs";
import * as y from "zod/v4";
var Z = new Uint8Array(),
  ue = {
    pendingBytes: 0,
    fields: void 0,
    comment: void 0,
    line: Z,
    lineBytes: 0,
    skipping: !1,
    afterCarriageReturn: !1,
    pastFirstLine: !1,
  };
var le = new TextDecoder("utf-8", { ignoreBOM: !0 });
function te(n, a, s) {
  let u = n;
  if (a + s.length > n.length)
    ((u = new Uint8Array(Math.max(a + s.length, 2 * n.length))), u.set(n.subarray(0, a)));
  return (u.set(s, a), u);
}
function ne(n, a, s = 1 / 0) {
  let u = [],
    w = n ?? ue;
  if (a.length === 0) return { state: w, events: u };
  let { comment: E, line: h, lineBytes: i, skipping: b, pastFirstLine: I } = w,
    l = w.fields && { ...w.fields },
    S = w.pendingBytes - i,
    v = w.afterCarriageReturn && a[0] === 10 ? 1 : 0,
    B = a.lastIndexOf(10),
    C = (a.includes(13, B + 1) ? a.lastIndexOf(13) : B) + 1;
  if (C > v) {
    let N = C - v === a.length ? a : a.subarray(v, C),
      U = b && i > 0;
    if (i > 0 && !b) N = te(h, i, N).subarray(0, i + N.length);
    ((h = Z), (i = 0));
    let m = le.decode(N),
      A = m.length === N.length,
      x = -1,
      F = -1,
      T = -1,
      _ = 0,
      j = 0;
    while (_ < m.length) {
      if (x < _) {
        let f = m.indexOf(
          `
`,
          _,
        );
        x = f === -1 ? m.length : f;
      }
      if (F < _) {
        let f = m.indexOf("\r", _);
        F = f === -1 ? m.length : f;
      }
      let k = Math.min(x, F),
        P = A ? k : N.indexOf(m.charCodeAt(k), j),
        q = P - j + 1,
        H = k === F && x === k + 1 ? 2 : 1;
      if (!I && m.charCodeAt(_) === 65279) _++;
      if (((I = !0), _ === k && !U)) {
        if (E !== void 0) u.push({ kind: "comment", text: E });
        if (l !== void 0) u.push(l);
        ((E = void 0), (l = void 0), (S = 0), (b = !1));
      } else if (!b) {
        if (T < _) {
          let f = m.indexOf(":", _);
          T = f === -1 ? m.length : f;
        }
        if (S + q > s) (u.push({ kind: "tooLarge" }), (l = void 0), (b = !0));
        else if (T === _) E = m.slice(_ + 1, k);
        else {
          ((S += q), (l ??= { kind: "event" }));
          let f = m.slice(T + (m.charCodeAt(T + 1) === 32 ? 2 : 1), k);
          switch (T < k ? m.slice(_, T) : "") {
            case "data":
              l.data =
                l.data === void 0
                  ? f
                  : `${l.data}
${f}`;
              break;
            case "event":
              l.event = f;
              break;
            case "id":
              if (!f.includes("\x00")) l.id = f;
              break;
            case "retry":
              if (/^[0-9]+$/.test(f)) l.retry = Number(f);
          }
        }
      }
      ((U = !1), (_ = k + H), (j = P + H));
    }
  }
  let z = Math.max(v, C),
    O = a.length - z;
  if (!b && S + i + O > s) (u.push({ kind: "tooLarge" }), (l = void 0), (b = !0));
  if (b) h = Z;
  else if (O > 0) h = te(h, i, a.subarray(z));
  return (
    (i += O),
    {
      state: {
        pendingBytes: S + i,
        fields: l,
        comment: E,
        line: h,
        lineBytes: i,
        skipping: b,
        afterCarriageReturn: a.at(-1) === 13,
        pastFirstLine: I,
      },
      events: u,
    }
  );
}
Kr();
L();
var me = 210000,
  _e = 30000,
  pe = 15000,
  oe = 60000,
  Se = 30000,
  he = 20000,
  G = 45000,
  ge = 15000,
  ee = 360000,
  ye = 540000,
  be = 3,
  se = 3600000,
  ve = 900000,
  Me = 30000,
  ke = 600000,
  Ee = 3145728,
  ie = /^[\x21-\x7e]{1,4096}$/;
function V(n) {
  return { wall: n.now(), monotonic: n.monotonicNow() };
}
var ce = 256,
  D = r(() => y.string().max(ce)),
  we = r(() => D().refine(Fn)),
  J = r(() =>
    D()
      .nullish()
      .transform((n) => n ?? void 0),
  ),
  Ae = r(() =>
    y.object({
      id: we(),
      environment_id: J(),
      status: J(),
      worker_status: J(),
      last_event_at: J(),
      external_metadata: y
        .object({
          tool_host_status: y
            .object({
              state: y.literal("requested"),
              environment_id: D().min(1),
              requested_at: D().min(1),
            })
            .optional()
            .catch(void 0),
          tool_host_wanted: y
            .object({ at: D().min(1), environment_ids: y.array(D()) })
            .optional()
            .catch(void 0),
        })
        .optional()
        .catch(void 0),
    }),
  ),
  xe = r(() => y.object({ kind: y.string(), id: y.unknown().optional() }));
function Be(n) {
  let { api: a, clock: s, random: u, log: w } = n,
    E = n.timing ?? {
      backoffMinMs: pe,
      reconnectSpreadMs: he,
      authRetryMs: ve,
      failedMintMs: 1 / 0,
      unexpectedEndings: be,
    },
    h = "off",
    i = 0,
    b,
    I,
    l,
    S,
    v = { wall: 0, monotonic: 0 },
    B = v,
    C = -1 / 0,
    z;
  function O(e) {
    return Math.max(s.now() - e.wall, s.monotonicNow() - e.monotonic);
  }
  let N = ee,
    U = 0,
    m = 0;
  function A(e) {
    try {
      e();
    } catch (t) {
      n.onListenerError(t);
    }
  }
  function x(e, t) {
    if (e !== h)
      (w(`[bridge:watch] ${h} -> ${e}${t ? ` after ${t}` : ""}`),
        (h = e),
        A(() => n.onStateChange(e, t)));
  }
  function F() {
    (i++, b?.abort(), (b = void 0), I?.(), l?.(), (I = l = void 0));
  }
  function T(e) {
    let t = Number.isFinite(e) ? e : oe;
    w(`[bridge:watch] next attempt in ${Math.round(t / 1000)}s`);
    let d = s.now() + t;
    l = s.setTimeout(() => _(s.now() - d > 2 * G), t, { unref: !0 });
  }
  function _(e = !1) {
    F();
    let t = i,
      d = new AbortController();
    ((b = d),
      (v = B = V(s)),
      (N = ee + u() * (ye - ee)),
      j(t),
      P(t, d.signal)
        .catch((o) => {
          if (t !== i) return { end: "network" };
          return (
            w(
              `[bridge:watch] attempt threw ${o instanceof Error ? o.name : typeof o} ${o !== null && typeof o === "object" && "code" in o ? String(o.code) : ""}`,
              { level: "error" },
            ),
            { end: "network" }
          );
        })
        .then((o) => {
          if (t === i) K(o);
        })
        .catch(n.onListenerError),
      x("connecting", e ? "slept" : void 0));
  }
  function j(e) {
    I = s.setTimeout(
      () => {
        if (e !== i) return;
        let t = O(v);
        if (t > 2 * G) K({ end: "slept" });
        else if (t > G) K({ end: h === "connected" ? "silent" : "connect_timeout" });
        else if (O(B) > N) K({ end: "no_sync" });
        else j(e);
      },
      ge,
      { unref: !0 },
    );
  }
  function k() {
    let e = S === void 0 ? 1 / 0 : s.now() - S.at;
    return e >= 0 && e < me;
  }
  async function P(e, t) {
    let d = { end: "network" },
      o = await n.getAccessToken();
    if (e !== i) return d;
    if (!o) return { end: "auth" };
    if (!k()) {
      let g = C - s.monotonicNow();
      if (g > 0) await M(g, t, { clock: s });
      if (e !== i) return d;
      ((v = V(s)), (S = void 0), (C = s.monotonicNow() + _e * (1 + 0.5 * u())));
      let c;
      try {
        c = await a.mintResumeToken(o, t);
      } finally {
        if (c?.status !== 200) C = Math.min(C, s.monotonicNow() + E.failedMintMs);
      }
      if (e !== i) return d;
      if (c.status !== 200)
        return c.status === 404 || c.status === 410
          ? { end: "http_unexpected" }
          : ae(c.status, c.retryAfterMs);
      if (c.resumeToken === void 0 || !ie.test(c.resumeToken)) return { end: "resume_token_unusable" };
      S = { value: c.resumeToken, at: s.now() };
    }
    if (S === void 0) return d;
    let p = await a.open(o, S.value, t);
    if (e !== i) return (p.body?.destroy(), d);
    if (p.status !== 200)
      return p.status === 410 && s.now() - S.at < 30000
        ? { end: "http_unexpected" }
        : ae(p.status, p.retryAfterMs);
    if (p.body === void 0) return { end: "not_event_stream" };
    return (A(() => n.onNoticeOffer(p.hostRequestsNotices === !0)), q(p.body, t, e));
  }
  function q(e, t, d) {
    return new Promise((o) => {
      let p,
        g = () => {
          e.destroy();
        },
        c = (W) => {
          (t.removeEventListener("abort", g), e.destroy(), o({ end: W }));
        };
      (t.addEventListener("abort", g, { once: !0 }),
        e.on("data", (W) => {
          if (d !== i) return;
          v = V(s);
          let Y = ne(p, W, Ee);
          p = Y.state;
          for (let R of Y.events) {
            if (d !== i) return;
            if (R.kind === "tooLarge") {
              c("oversized_frame");
              return;
            }
            if (R.kind === "comment" || !R.data) continue;
            if (R.event === "sync") H(R.id);
            else if (R.event === "added" || R.event === "changed") de(R.data);
            else if (R.event === "notice") fe(R.data);
          }
        }),
        e.on("error", () => c("network")),
        e.on("end", () => c("closed")),
        e.on("close", () => c("closed")));
    });
  }
  function H(e) {
    if (e === void 0 || !ie.test(e)) {
      A(n.onDroppedFrame);
      return;
    }
    if (((B = V(s)), (S = { value: e, at: B.wall }), h !== "connected"))
      ((z = s.monotonicNow()), (m = 0), x("connected"));
  }
  function f(e) {
    try {
      return re(e);
    } catch {
      return;
    }
  }
  function de(e) {
    let t = Ae().safeParse(f(e));
    if (!t.success) {
      A(n.onDroppedFrame);
      return;
    }
    let { status: d, worker_status: o, last_event_at: p, external_metadata: g } = t.data,
      c = g?.tool_host_status,
      W = g?.tool_host_wanted,
      Y = {
        sessionId: t.data.id,
        environmentId: t.data.environment_id,
        archived: /(^|_)archived$/i.test(d ?? ""),
        active: /(^|_)active$/i.test(d ?? ""),
        lastEventAt: p,
        fingerprint: `${d} ${o} ${p}`,
        ...(c && { toolHostRequest: { environmentId: c.environment_id, requestedAt: c.requested_at } }),
        ...(W && { toolHostWanted: { at: W.at, environmentIds: W.environment_ids } }),
      };
    A(() => n.onFrame(Y));
  }
  function fe(e) {
    let t = xe().safeParse(f(e));
    if (!t.success) {
      A(n.onDroppedFrame);
      return;
    }
    let { kind: d, id: o } = t.data;
    if (d !== "host_requests") return;
    if (typeof o !== "string" || o === "" || o.length > ce) {
      A(n.onDroppedFrame);
      return;
    }
    A(() => n.onHostRequestsNotice({ environmentId: o }));
  }
  function K(e) {
    let t = h === "connected" && z !== void 0 ? s.monotonicNow() - z : void 0,
      o =
        (e.end === "closed" || e.end === "network") && O(v) > 2 * G
          ? "slept"
          : e.end === "closed" && t === void 0
            ? "closed_before_sync"
            : e.end,
      p = t !== void 0 && t >= Se;
    if ((F(), p)) U = 0;
    let g;
    switch (o) {
      case "not_offered":
        return Q(o, se);
      case "auth":
        return Q(o, E.authRetryMs);
      case "http_unexpected":
      case "resume_token_unusable":
      case "not_event_stream":
      case "oversized_frame":
        if (((S = void 0), ++m >= E.unexpectedEndings)) return Q(o, se);
        g = X(!0);
        break;
      case "slept":
        g = 0;
        break;
      case "closed":
      case "network":
      case "silent":
      case "no_sync":
        g = p ? u() * E.reconnectSpreadMs : X();
        break;
      case "token_expired":
        ((S = void 0), (g = X()));
        break;
      case "rate_limited":
      case "closed_before_sync":
      case "connect_timeout":
      case "http_retryable":
        g = X();
        break;
    }
    let c = e.retryAfterMs || (o === "rate_limited" ? Me : 0);
    (T(Math.max(g, Math.min(c, ke) * (1 + 0.5 * u()))), x("backoff", o));
  }
  function Q(e, t) {
    (T(t * (0.5 + u())), x("parked", e));
  }
  function X(e = !1) {
    if (!e) U++;
    return Gr({
      attempt: e ? 1 / 0 : U,
      baseMs: E.backoffMinMs,
      capMs: oe,
      jitter: { kind: "symmetric", ratio: 0.5 },
      random: u,
    });
  }
  return {
    start() {
      if (h === "off") _();
    },
    stop() {
      (F(), x("off"));
    },
    get state() {
      return h;
    },
    get canResume() {
      return k();
    },
    get lastByteAt() {
      return v.wall;
    },
  };
}
function ae(n, a) {
  switch (n) {
    case 401:
    case 403:
      return { end: "auth" };
    case 404:
      return { end: "not_offered" };
    case 410:
      return { end: "token_expired" };
    case 429:
      return { end: "rate_limited", retryAfterMs: a };
    default:
      return { end: n >= 500 || n === 408 ? "http_retryable" : "http_unexpected", retryAfterMs: a };
  }
}
export { Be as createSessionsWatch };
