import * as e from "node:async_hooks";
import * as t from "node:crypto";
import * as n from "node:fs";
import * as r from "node:fs/promises";
import * as o from "node:path";
import * as a from "zod/v4";
import "node:util";
import { homedir as s } from "node:os";
var i,
  u,
  c,
  d,
  l,
  f,
  p,
  g = {
    "bun:sqlite"(e) {
      e.exports = import("bun:sqlite");
    },
    "node:sqlite"(e) {
      e.exports = import("node:sqlite");
    },
    "node:async_hooks"(t, n, r) {
      var o, a;
      t.exports = ((o = { AsyncLocalStorage: () => e.AsyncLocalStorage }), (a = {}), r.d(a, o), a);
    },
    "node:crypto?8af2"(e, n, r) {
      var o, a;
      e.exports =
        ((o = { createHash: () => t.createHash, randomUUID: () => t.randomUUID }),
        (a = {}),
        r.d(a, o),
        a);
    },
    "node:fs"(e, t, r) {
      var o, a;
      e.exports =
        ((o = {
          chmodSync: () => n.chmodSync,
          closeSync: () => n.closeSync,
          existsSync: () => n.existsSync,
          lstatSync: () => n.lstatSync,
          mkdirSync: () => n.mkdirSync,
          openSync: () => n.openSync,
          readFileSync: () => n.readFileSync,
          readSync: () => n.readSync,
          renameSync: () => n.renameSync,
          rmSync: () => n.rmSync,
          rmdirSync: () => n.rmdirSync,
          statSync: () => n.statSync,
        }),
        (a = {}),
        r.d(a, o),
        a);
    },
    "node:fs/promises"(e, t, n) {
      var o, a;
      e.exports = ((o = { rm: () => r.rm }), (a = {}), n.d(a, o), a);
    },
    "node:path"(e, t, n) {
      var r, a;
      e.exports =
        ((r = {
          basename: () => o.basename,
          dirname: () => o.dirname,
          join: () => o.join,
          win32: () => o.win32,
        }),
        (a = {}),
        n.d(a, r),
        a);
    },
    "zod/v4"(e, t, n) {
      var r, o;
      e.exports =
        ((r = {
          boolean: () => a.boolean,
          custom: () => a.custom,
          enum: () => a.enum,
          number: () => a.number,
          object: () => a.object,
          string: () => a.string,
        }),
        (o = {}),
        n.d(o, r),
        o);
    },
    "../agent-kv/dist/serde.js"(e, t, n) {
      n.d(t, { aD: () => c, bO: () => a, cm: () => s, nj: () => u });
      const r = new TextDecoder(),
        o = new TextEncoder(),
        a = new (class {
          serialize(e) {
            return o.encode(e);
          }
          deserialize(e) {
            return r.decode(e);
          }
          getBlobType() {
            return { kind: "string" };
          }
        })();
      class s {
        constructor(e) {
          this.proto = e;
        }
        serialize(e) {
          return e.toBinary();
        }
        deserialize(e) {
          return this.proto.fromBinary(e);
        }
        getBlobType() {
          return { kind: "proto", typeName: this.proto.typeName };
        }
      }
      const i = Array.from({ length: 256 }, (e, t) => t.toString(16).padStart(2, "0"));
      function u(e) {
        if ("undefined" != typeof Buffer) return Buffer.from(e).toString("hex");
        let t = "";
        for (let n = 0; n < e.length; n++) t += i[e[n]];
        return t;
      }
      function c(e) {
        const t = e.trim().toLowerCase();
        if (t.length % 2 != 0) throw new Error("Invalid hex string length");
        if (t.length >= 64 && "undefined" != typeof Buffer) {
          const e = (function (e) {
            if (Buffer.byteLength(e, "utf8") === e.length)
              try {
                const t = new Uint8Array(e.length / 2);
                if (Buffer.from(t.buffer, t.byteOffset, t.byteLength).write(e, "hex") === t.length)
                  return t;
              } catch {}
          })(t);
          if (void 0 !== e) return e;
        }
        const n = new Uint8Array(t.length / 2);
        for (let e = 0; e < t.length; e += 2) n[e / 2] = parseInt(t.slice(e, e + 2), 16);
        return n;
      }
    },
    "../context/dist/core.js"(e, t, n) {
      function r(e, t) {
        return { symbol: e, defaultValue: t };
      }
      function o(e) {
        const t = new AbortController();
        if (e.aborted)
          return (
            t.abort(e.reason),
            {
              signal: t.signal,
              abort(e) {
                t.abort(e);
              },
              unlink() {},
            }
          );
        const n = () => t.abort(e.reason);
        return (
          e.addEventListener("abort", n, { once: !0 }),
          {
            signal: t.signal,
            abort(r) {
              (e.removeEventListener("abort", n), t.abort(r));
            },
            unlink() {
              e.removeEventListener("abort", n);
            },
          }
        );
      }
      n.d(t, { cF: () => r, q6: () => s });
      class a {
        constructor(e, t, n, r) {
          ((this.parent = e),
            (this.values = n || new Map()),
            (this.name = r),
            (this.signal = t || (e ? e.signal : new AbortController().signal)));
        }
        get canceled() {
          return this.signal.aborted;
        }
        get reason() {
          return this.signal.reason;
        }
        get(e) {
          return this.values.has(e.symbol)
            ? this.values.get(e.symbol)
            : this.parent
              ? this.parent.get(e)
              : e.defaultValue;
        }
        with(e, t) {
          const n = new Map(this.values);
          return (n.set(e.symbol, t), new a(this, void 0, n));
        }
        withCancel() {
          const e = o(this.signal);
          return [new a(this, e.signal), (t) => e.abort(t)];
        }
        withUnlinkableCancel() {
          const e = o(this.signal);
          return [new a(this, e.signal), (t) => e.abort(t), () => e.unlink()];
        }
        withTimeout(e) {
          const t = o(this.signal),
            n = new a(this, t.signal),
            r = setTimeout(() => {
              t.abort(new Error("context deadline exceeded"));
            }, e);
          return (
            t.signal.addEventListener(
              "abort",
              () => {
                clearTimeout(r);
              },
              { once: !0 },
            ),
            n
          );
        }
        withDeadline(e) {
          const t = e.getTime() - Date.now();
          if (t <= 0) {
            const e = o(this.signal);
            return (e.abort(new Error("context deadline exceeded")), new a(this, e.signal));
          }
          return this.withTimeout(t);
        }
        withTimeoutAndCancel(e) {
          const [t, n] = this.withCancel();
          return [t.withTimeout(e), n];
        }
        withName(e) {
          return new a(this, void 0, void 0, e);
        }
        withDetached() {
          return new a(this, new AbortController().signal);
        }
        getParent() {
          return this.parent;
        }
        getPath() {
          return (function (e) {
            const t = [];
            let n = e;
            for (; n; ) (n.name && t.unshift(n.name), (n = n.getParent()));
            return t;
          })(this);
        }
      }
      function s() {
        return new a();
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/local-run-owner.js"(e, t, n) {
      n.d(t, {
        Mh: () => c,
        SO: () => f,
        U_: () => d,
        VJ: () => p,
        b6: () => m,
        bp: () => g,
        rf: () => h,
      });
      var r = n("node:fs");
      const o = "localRunOwner",
        a = new Set([
          "finished",
          "error",
          "cancelled",
          "expired",
          "FINISHED",
          "ERROR",
          "CANCELLED",
          "EXPIRED",
        ]),
        s = new Set(["running", "RUNNING"]);
      let i = null;
      function u(e) {
        const t = w();
        return void 0 === t
          ? { runId: e, pid: process.pid }
          : { runId: e, pid: process.pid, startTimeTicks: t };
      }
      function c(e, t) {
        return { ...e, [o]: u(t) };
      }
      function d(e) {
        if (void 0 === e) return {};
        const t = { ...e };
        return (delete t[o], t);
      }
      function l(e) {
        if (e.pid === process.pid) {
          const t = w();
          return void 0 === e.startTimeTicks || void 0 === t || e.startTimeTicks === t;
        }
        let t = !0;
        try {
          process.kill(e.pid, 0);
        } catch (e) {
          const n = "object" == typeof e && null !== e && "code" in e ? e.code : void 0;
          if ("ESRCH" === n || "EINVAL" === n) return !1;
          t = !1;
        }
        if (void 0 === e.startTimeTicks || "linux" !== process.platform) return !0;
        const n = I(e.pid);
        return void 0 === n ? !t : n === e.startTimeTicks;
      }
      function f(e, t) {
        return !e || e === t;
      }
      function p(e) {
        return `run ${e} started first`;
      }
      class g extends Error {
        constructor({ agentId: e, runId: t, message: n }) {
          (super(
            n ??
              (function (e, t) {
                return `Agent ${e} already has active run ${t}. Cancel it with Agent.cancelRun("${t}") or preempt it with send(message, { local: { force: true } }).`;
              })(e, t),
          ),
            (this.code = "agent_busy"),
            (this.name = "ActiveRunBusyError"),
            (this.runId = t));
        }
      }
      function h(e, t) {
        if (void 0 === t) return e;
        const n =
          e instanceof Error && Object.isExtensible(e)
            ? e
            : new Error(e instanceof Error ? e.message : String(e), { cause: e });
        return (
          Object.defineProperty(n, "closedOrphanRunId", { value: t, configurable: !0, writable: !0 }),
          n
        );
      }
      async function m(e, t, n = {}) {
        let r,
          i = await e.getAgent(t);
        for (let n = 0; n < 3 && void 0 === r; n++) {
          const n = i?.activeRunId;
          if (!n) return {};
          const o = await e.getRun(t, n),
            a = await e.getAgent(t);
          (a?.activeRunId === n && (r = { activeRunId: n, runStatus: o?.status, metadata: a.metadata }),
            (i = a));
        }
        if (void 0 === r) {
          const e = i?.activeRunId;
          return e ? { busy: { runId: e } } : {};
        }
        const u = (function (e) {
          const t = e.activeRunId;
          if (!t) return { kind: "clear" };
          const n = e.runStatus;
          if (null == n || a.has(n)) return { kind: "clear" };
          const r = (function (e) {
            const t = e?.[o];
            if (
              !(function (e) {
                return "object" == typeof e && null !== e && !Array.isArray(e);
              })(t)
            )
              return null;
            const { runId: n, pid: r, startTimeTicks: a } = t;
            return "string" != typeof n ||
              0 === n.length ||
              "number" != typeof r ||
              !Number.isInteger(r) ||
              r <= 0
              ? null
              : "number" == typeof a && Number.isFinite(a)
                ? { runId: n, pid: r, startTimeTicks: a }
                : { runId: n, pid: r };
          })(e.metadata);
          return null !== r && r.runId === t
            ? (e.isOwnerAlive ?? l)(r)
              ? { kind: "busy", runId: t, ownerPid: r.pid }
              : { kind: "orphan", runId: t, reason: "dead_owner" }
            : s.has(n)
              ? { kind: "orphan", runId: t, reason: "missing_owner" }
              : { kind: "busy", runId: t };
        })({ ...r, isOwnerAlive: n.isOwnerAlive });
        return "orphan" === u.kind
          ? (await e.markRunTerminal(t, u.runId, { status: "CANCELLED", errorCode: "orphaned_process" }),
            { closedRunId: u.runId })
          : "busy" === u.kind
            ? { busy: { runId: u.runId, ownerPid: u.ownerPid } }
            : {};
      }
      function w() {
        return (null === i && (i = "linux" === process.platform ? I(process.pid) : void 0), i);
      }
      function I(e) {
        try {
          const t = (0, r.readFileSync)(`/proc/${e}/stat`, "utf8"),
            n = t.lastIndexOf(")");
          if (n < 0) return;
          const o = Number(t.slice(n + 2).split(" ")[19]);
          return Number.isFinite(o) ? o : void 0;
        } catch {
          return;
        }
      }
    },
  },
  h = {};
function m(e) {
  var t = h[e];
  if (void 0 !== t) return t.exports;
  var n = (h[e] = { exports: {} });
  return (g[e](n, n.exports, m), n.exports);
}
((m.m = g),
  (i = "function" == typeof Symbol),
  (u = i ? Symbol("webpack queues") : "__webpack_queues__"),
  (c = i ? Symbol("webpack exports") : "__webpack_exports__"),
  (d = i ? Symbol("webpack error") : "__webpack_error__"),
  (l = (e) => {
    e && e.d < 1 && ((e.d = 1), e.forEach((e) => e.r--), e.forEach((e) => (e.r-- ? e.r++ : e())));
  }),
  (m.a = (e, t, n) => {
    var r;
    n && ((r = []).d = -1);
    var o,
      a,
      s,
      i = new Set(),
      f = e.exports,
      p = new Promise((e, t) => {
        ((s = t), (a = e));
      });
    ((p[c] = f),
      (p[u] = (e) => (r && e(r), i.forEach(e), p.catch((e) => {}))),
      (e.exports = p),
      t(
        (e) => {
          var t;
          o = ((e) =>
            e.map((e) => {
              if (null !== e && "object" == typeof e) {
                if (e[u]) return e;
                if (e.then) {
                  var t = [];
                  ((t.d = 0),
                    e.then(
                      (e) => {
                        ((n[c] = e), l(t));
                      },
                      (e) => {
                        ((n[d] = e), l(t));
                      },
                    ));
                  var n = {};
                  return ((n[u] = (e) => e(t)), n);
                }
              }
              var r = {};
              return ((r[u] = (e) => {}), (r[c] = e), r);
            }))(e);
          var n = () =>
              o.map((e) => {
                if (e[d]) throw e[d];
                return e[c];
              }),
            a = new Promise((e) => {
              (t = () => e(n)).r = 0;
              var a = (e) => e !== r && !i.has(e) && (i.add(e), e && !e.d && (t.r++, e.push(t)));
              o.map((e) => e[u](a));
            });
          return t.r ? a : n();
        },
        (e) => (e ? s((p[d] = e)) : a(f), l(r)),
      ),
      r && r.d < 0 && (r.d = 0));
  }),
  (m.d = (e, t) => {
    for (var n in t)
      m.o(t, n) && !m.o(e, n) && Object.defineProperty(e, n, { enumerable: !0, get: t[n] });
  }),
  (m.f = {}),
  (m.e = (e) => Promise.all(Object.keys(m.f).reduce((t, n) => (m.f[n](e, t), t), []))),
  (m.u = (e) => e + ".js"),
  (m.o = (e, t) => Object.prototype.hasOwnProperty.call(e, t)),
  (m.r = (e) => {
    ("undefined" != typeof Symbol &&
      Symbol.toStringTag &&
      Object.defineProperty(e, Symbol.toStringTag, { value: "Module" }),
      Object.defineProperty(e, "__esModule", { value: !0 }));
  }),
  (m.j = 279),
  (f = { 279: 0 }),
  (p = (e) => {
    var t,
      n,
      { __webpack_esm_ids__: r, __webpack_esm_modules__: o, __webpack_esm_runtime__: a } = e,
      s = 0;
    for (t in o) m.o(o, t) && (m.m[t] = o[t]);
    for (a && a(m); s < r.length; s++) ((n = r[s]), m.o(f, n) && f[n] && f[n][0](), (f[r[s]] = 0));
  }),
  (m.f.j = (e, t) => {
    var n = m.o(f, e) ? f[e] : void 0;
    if (0 !== n)
      if (n) t.push(n[1]);
      else {
        var r = import("./" + m.u(e)).then(p, (t) => {
          throw (0 !== f[e] && (f[e] = void 0), t);
        });
        ((r = Promise.race([r, new Promise((t) => (n = f[e] = [t]))])), t.push((n[1] = r)));
      }
  }));
var w = m("../agent-kv/dist/serde.js"),
  I = m("../context/dist/core.js");
function y(e) {
  return {
    agentId: e.agentId,
    cwd: e.workspaceRef,
    status: k(e.status),
    activeRunId: e.activeRunId ?? null,
    latestCheckpoint: e.latestCheckpointRef ? A(e.latestCheckpointRef) : null,
    name: e.name ?? null,
    createdAt: e.createdAt.getTime(),
    updatedAt: e.updatedAt.getTime(),
    sdkMetadata: e.metadata,
  };
}
function b(e) {
  const t = e.finishedAt?.getTime() ?? e.cancelledAt?.getTime() ?? e.expiredAt?.getTime() ?? null;
  return {
    runId: e.runId,
    requestId: e.requestId ?? null,
    agentId: e.agentId,
    turnNumber: e.turnNumber,
    status: C(e.status),
    model: e.model ?? null,
    result: e.result ?? null,
    error: e.errorCode ?? null,
    usageRef: e.usageRef ?? null,
    usage: e.usage ?? null,
    resume: e.resume ?? null,
    createdAt: e.createdAt.getTime(),
    updatedAt: e.updatedAt.getTime(),
    startedAt: e.startedAt?.getTime() ?? null,
    endedAt: t,
    startCheckpointRef: e.startCheckpointRef ? A(e.startCheckpointRef) : null,
    latestCheckpointRef: e.latestCheckpointRef ? A(e.latestCheckpointRef) : null,
  };
}
function S(e) {
  return {
    agentId: e.agentId,
    workspaceRef: e.cwd,
    status: E(e.status),
    activeRunId: e.activeRunId ?? null,
    latestCheckpointRef: e.latestCheckpoint ? v(e.latestCheckpoint) : null,
    name: e.name ?? null,
    createdAt: new Date(e.createdAt),
    updatedAt: new Date(e.updatedAt),
    metadata: e.sdkMetadata ?? {},
  };
}
function R(e) {
  const t = (function (e) {
      switch (e) {
        case "queued":
          return "QUEUED";
        case "running":
          return "RUNNING";
        case "finished":
          return "FINISHED";
        case "error":
          return "ERROR";
        case "cancelled":
          return "CANCELLED";
        case "expired":
          return "EXPIRED";
        default:
          throw new Error("unexpected local run status");
      }
    })(e.status),
    n = e.endedAt ? new Date(e.endedAt) : null;
  return {
    runId: e.runId,
    requestId: e.requestId ?? null,
    agentId: e.agentId,
    turnNumber: e.turnNumber,
    status: t,
    model: e.model ?? null,
    startCheckpointRef: e.startCheckpointRef ? v(e.startCheckpointRef) : null,
    latestCheckpointRef: e.latestCheckpointRef ? v(e.latestCheckpointRef) : null,
    errorCode: e.error ?? null,
    result: e.result ?? null,
    usageRef: e.usageRef ?? null,
    usage: e.usage ?? null,
    resume: e.resume ?? null,
    createdAt: new Date(e.createdAt),
    updatedAt: new Date(e.updatedAt),
    startedAt: e.startedAt ? new Date(e.startedAt) : null,
    finishedAt: "FINISHED" === t ? n : null,
    cancelledAt: "CANCELLED" === t ? n : null,
    expiredAt: "EXPIRED" === t ? n : null,
  };
}
function A(e) {
  return { schemaVersion: 1, rootBlobId: e.blobId };
}
function v(e) {
  return { blobId: e.rootBlobId, storeKind: "local-agent-store" };
}
function k(e) {
  switch (e) {
    case "IDLE":
      return "idle";
    case "RUNNING":
      return "running";
    case "ERROR":
      return "error";
    case "ARCHIVED":
      return "archived";
    default:
      throw new Error("unexpected agent lifecycle status");
  }
}
function E(e) {
  switch (e) {
    case "idle":
      return "IDLE";
    case "running":
      return "RUNNING";
    case "error":
      return "ERROR";
    case "archived":
      return "ARCHIVED";
    default:
      throw new Error("unexpected local agent status");
  }
}
function C(e) {
  switch (e) {
    case "QUEUED":
      return "queued";
    case "CREATING":
    case "RUNNING":
      return "running";
    case "FINISHED":
      return "finished";
    case "ERROR":
      return "error";
    case "CANCELLED":
      return "cancelled";
    case "EXPIRED":
      return "expired";
    default:
      throw new Error("unexpected run lifecycle status");
  }
}
const x = Symbol.for("@cursor/sdk/followUpClaim");
function N(e, t) {
  return !(
    (t?.agentIds?.length || t?.blobIds?.length) &&
    ((t.agentIds?.length && !t.agentIds.includes(e.agentId)) ||
      (t.blobIds?.length && !t.blobIds.includes(e.blobId)))
  );
}
function _(e, t) {
  return !(
    (t?.agentIds?.length || t?.runIds?.length) &&
    ((t.agentIds?.length && !t.agentIds.includes(e.agentId)) ||
      (t.runIds?.length && !t.runIds.includes(e.runId)))
  );
}
function T(e, t) {
  return t.updatedAt !== e.updatedAt ? t.updatedAt - e.updatedAt : t.agentId.localeCompare(e.agentId);
}
function D(e, t) {
  return e.turnNumber !== t.turnNumber ? e.turnNumber - t.turnNumber : e.runId.localeCompare(t.runId);
}
function j(e) {
  return Buffer.from(JSON.stringify(e), "utf8").toString("base64url");
}
function O(e) {
  try {
    const t = JSON.parse(Buffer.from(e, "base64url").toString("utf8"));
    if (
      (function (e) {
        return "object" == typeof e && null !== e && !Array.isArray(e);
      })(t)
    )
      return t;
  } catch {}
  throw new Error("Invalid list cursor");
}
(m("../cursor-sdk-local-runtime/dist/run-store/local-run-owner.js"),
  Error,
  new WeakMap(),
  new WeakMap());
var B = m("node:crypto?8af2"),
  L = m("node:fs"),
  q = m("node:path");
function P(e) {
  return {
    runId: e.runId,
    seq: e.seq,
    offset: e.offset,
    eventType: e.eventType,
    payload: e.payload ?? null,
    payloadRef: e.payloadRef ?? null,
    idempotencyKey: e.idempotencyKey ?? null,
    createdAt: e.createdAt.getTime(),
  };
}
async function $(e) {
  return (await e.listAllAgentRecords()).map((e) => e.agentId);
}
async function U(e, t) {
  return (await e.runStore.listAllRunRecords([t])).map((e) => e.runId);
}
class F {
  static async open(e) {
    const t =
        e.stateRoot ??
        (function (e) {
          const t = (0, q.join)(
              (function (e, ...t) {
                if (
                  !(function (e) {
                    return /^[A-Za-z]:[\\/]/.test(e) || e.startsWith("\\\\") || e.startsWith("//");
                  })(e)
                )
                  return [e.replace(/\/+$/, ""), ...t].join("/");
                const n = e.replace(/\//g, "\\").replace(/\\+$/, ""),
                  r = t.map((e) => e.replace(/\//g, "\\"));
                return 0 === n.length ? ["", "", ...r].join("\\") : [n, ...r].join("\\");
              })(
                s(),
                ".cursor",
                "projects",
                e
                  .replace(/[^a-zA-Z0-9]/g, "-")
                  .replace(/-+/g, "-")
                  .replace(/^-+|-+$/g, ""),
              ),
              "sdk-agent-store",
            ),
            n = (0, q.join)(t, (0, B.createHash)("sha256").update(e).digest("hex"));
          if ((0, L.existsSync)(n)) return n;
          const r = (function (e) {
            try {
              return (0, B.createHash)("md5").update(e).digest("hex");
            } catch (e) {
              if (
                (function (e) {
                  return (
                    e instanceof Error &&
                    ("ERR_OSSL_EVP_UNSUPPORTED" === e.code ||
                      "Digest method not supported" === e.message)
                  );
                })(e)
              )
                return;
              throw e;
            }
          })(e);
          if (void 0 === r) return n;
          const o = (0, q.join)(t, r);
          if (!(0, L.existsSync)(o)) return n;
          try {
            return ((0, L.renameSync)(o, n), n);
          } catch {
            return (0, L.existsSync)(o) ? o : n;
          }
        })(e.workspaceRef),
      { createDefaultLocalAgentStores: n } = await m
        .e(19)
        .then(m.bind(m, "../cursor-sdk-local-runtime/dist/run-store/default-local-agent-stores.js")),
      r = await n({ stateRoot: t, workspaceRef: e.workspaceRef }),
      o = r.store,
      a = r.eventStore,
      i = r.checkpointStore;
    if (
      "object" != typeof (u = o) ||
      null === u ||
      !("upsertAgentRecord" in u) ||
      "function" != typeof u.upsertAgentRecord ||
      !("listAllAgentRecords" in u) ||
      "function" != typeof u.listAllAgentRecords
    )
      throw new Error("SqliteLocalAgentStore requires SqliteAgentRunStore from local runtime");
    var u;
    if (
      !(function (e) {
        return (
          "object" == typeof e &&
          null !== e &&
          "appendRunEvent" in e &&
          "function" == typeof e.appendRunEvent
        );
      })(a)
    )
      throw new Error("SqliteLocalAgentStore requires SqliteRunEventStore from local runtime");
    if (
      !(function (e) {
        return (
          "object" == typeof e &&
          null !== e &&
          "listCheckpointBlobIds" in e &&
          "function" == typeof e.listCheckpointBlobIds &&
          "getBlobStore" in e &&
          "function" == typeof e.getBlobStore
        );
      })(i)
    )
      throw new Error("SqliteLocalAgentStore requires LocalAgentCheckpointStore from local runtime");
    return new F({
      stateRoot: t,
      workspaceRef: e.workspaceRef,
      runStore: o,
      checkpointStore: i,
      eventStore: a,
    });
  }
  constructor(e) {
    var t, n;
    ((this.stateRoot = e.stateRoot),
      (this.workspaceRef = e.workspaceRef),
      (this.deps = {
        runStore: e.runStore,
        checkpointStore: e.checkpointStore,
        eventStore: e.eventStore,
      }),
      (this.agents =
        ((t = this.deps),
        {
          get: async ({ agentId: e }) => {
            const n = await t.runStore.getAgent(e);
            return n ? y(n) : null;
          },
          create: async ({ agent: e }) => {
            if (await t.runStore.getAgent(e.agentId))
              throw new Error(`Agent ${e.agentId} already exists`);
            await t.runStore.upsertAgentRecord(S(e));
            const n = await t.runStore.getAgent(e.agentId);
            if (!n) throw new Error(`Failed to create agent ${e.agentId}`);
            return y(n);
          },
          update: async ({ agent: e }) => {
            if (!(await t.runStore.getAgent(e.agentId))) throw new Error(`Agent ${e.agentId} not found`);
            await t.runStore.upsertAgentRecord(S(e));
            const n = await t.runStore.getAgent(e.agentId);
            if (!n) throw new Error(`Failed to update agent ${e.agentId}`);
            return y(n);
          },
          delete: async ({ filter: e }) => {
            const n = (await t.runStore.listAllAgentRecords()).map(y).filter((t) =>
              (function (e, t) {
                return (
                  (!t?.agentIds?.length && void 0 === t?.cwd) ||
                  (!(t.agentIds?.length && !t.agentIds.includes(e.agentId)) &&
                    (void 0 === t.cwd || e.cwd === t.cwd))
                );
              })(t, e),
            );
            if (0 === n.length) throw new Error("No agents matched delete filter");
            for (const e of n) {
              const n = await U(t, e.agentId);
              for (const e of n) await t.eventStore.deleteRunEvents({ runId: e });
              (await t.checkpointStore.deleteAgent(e.agentId), await t.runStore.deleteAgent(e.agentId));
            }
          },
          list: async (e) =>
            (function (e, t) {
              const n = [...(void 0 === t?.cwd ? e : e.filter((e) => e.cwd === t.cwd))].sort(T),
                r = t?.limit ?? 50;
              let o = n;
              if (t?.cursor) {
                const e = (function (e) {
                  const t = O(e);
                  if ("number" != typeof t.updatedAt || "string" != typeof t.agentId)
                    throw new Error("Invalid agent list cursor");
                  return { updatedAt: t.updatedAt, agentId: t.agentId };
                })(t.cursor);
                o = n.filter((t) =>
                  (function (e, t) {
                    return (
                      e.updatedAt < t.updatedAt ||
                      (!(e.updatedAt > t.updatedAt) && e.agentId < t.agentId)
                    );
                  })(t, e),
                );
              }
              const a = o.slice(0, r),
                s = a.at(-1);
              return {
                items: a.map((e) => structuredClone(e)),
                ...(o.length > r && s
                  ? { nextCursor: j({ updatedAt: s.updatedAt, agentId: s.agentId }) }
                  : {}),
              };
            })((await t.runStore.listAllAgentRecords()).map(y), e?.filter),
        })),
      (this.checkpoints = (function (e) {
        const t = (0, I.q6)();
        return {
          get: async ({ agentId: n, blobId: r }) => {
            const o = (0, w.aD)(r);
            return e.checkpointStore.hasAgent(n)
              ? e.checkpointStore.withBlobStore(n, async (e) => {
                  const n = await e.getBlob(t, o);
                  return n
                    ? (function (e) {
                        const t = new Uint8Array(e.length);
                        return (t.set(e), t);
                      })(n)
                    : null;
                })
              : null;
          },
          create: ({ agentId: n, blobId: r, data: o }) =>
            e.checkpointStore.withBlobStore(n, async (e) => {
              if (await e.getBlob(t, (0, w.aD)(r)))
                throw new Error(`Checkpoint blob ${r} already exists for agent ${n}`);
              await e.setBlob(t, (0, w.aD)(r), o);
            }),
          update: ({ agentId: n, blobId: r, data: o }) =>
            e.checkpointStore.withBlobStore(n, async (e) => {
              if (!(await e.getBlob(t, (0, w.aD)(r))))
                throw new Error(`Checkpoint blob ${r} not found for agent ${n}`);
              await e.setBlob(t, (0, w.aD)(r), o);
            }),
          delete: async (t) => {
            const n =
                t.filter.agentIds && t.filter.agentIds.length > 0
                  ? t.filter.agentIds
                  : await $(e.runStore),
              r = t.filter.blobIds;
            for (const t of n)
              r?.length
                ? await e.checkpointStore.withBlobStore(t, async (e) => {
                    for (const t of r) await e.deleteBlob(t);
                  })
                : await e.checkpointStore.deleteAgent(t);
          },
          list: async (t) => {
            const n = t?.filter,
              r = n?.agentIds && n.agentIds.length > 0 ? n.agentIds : await $(e.runStore),
              o = [];
            for (const t of r) {
              const r = await e.checkpointStore.listCheckpointBlobIds(t);
              for (const e of r) N({ agentId: t, blobId: e }, n) && o.push(e);
            }
            return (function (e, t) {
              const n = [...e].sort((e, t) => e.localeCompare(t)),
                r = t?.limit ?? 50;
              let o = n;
              t?.cursor && (o = n.filter((e) => e > t.cursor));
              const a = o.slice(0, r),
                s = a.at(-1);
              return { items: a, ...(o.length > r && s ? { nextCursor: s } : {}) };
            })(o, n);
          },
        };
      })(this.deps)),
      (this.runs = (function (e) {
        return {
          get: async ({ agentId: t, runId: n }) => {
            const r = await e.runStore.getRun(t, n);
            return r ? b(r) : null;
          },
          create: async ({ run: t }) => {
            if (await e.runStore.getRun(t.agentId, t.runId))
              throw new Error(`Run ${t.runId} already exists for agent ${t.agentId}`);
            await e.runStore.upsertRunRecord(R(t));
            const n = await e.runStore.getRun(t.agentId, t.runId);
            if (!n) throw new Error(`Failed to create run ${t.runId} for agent ${t.agentId}`);
            return b(n);
          },
          update: async ({ run: t }) => {
            if (!(await e.runStore.getRun(t.agentId, t.runId)))
              throw new Error(`Run ${t.runId} not found for agent ${t.agentId}`);
            await e.runStore.upsertRunRecord(R(t));
            const n = await e.runStore.getRun(t.agentId, t.runId);
            if (!n) throw new Error(`Failed to update run ${t.runId} for agent ${t.agentId}`);
            return b(n);
          },
          delete: async (t) => {
            const n = t.filter,
              r = n?.agentIds && n.agentIds.length > 0 ? n.agentIds : void 0,
              o = (await e.runStore.listAllRunRecords(r)).map(b).filter((e) => _(e, n));
            if (0 !== o.length) {
              for (const t of o) await e.eventStore.deleteRunEvents({ runId: t.runId });
              await e.runStore.deleteRunRecordsByKeys(
                o.map((e) => ({ agentId: e.agentId, runId: e.runId })),
              );
            }
          },
          list: async (t) => {
            const n = t?.filter;
            return (function (e, t) {
              const n = [...e].sort(D),
                r = t?.limit ?? 50;
              let o = n;
              if (t?.cursor) {
                const e = (function (e) {
                  const t = O(e);
                  if ("number" != typeof t.turnNumber || "string" != typeof t.runId)
                    throw new Error("Invalid run list cursor");
                  return { turnNumber: t.turnNumber, runId: t.runId };
                })(t.cursor);
                o = n.filter((t) =>
                  (function (e, t) {
                    return (
                      e.turnNumber > t.turnNumber ||
                      (!(e.turnNumber < t.turnNumber) && e.runId > t.runId)
                    );
                  })(t, e),
                );
              }
              const a = o.slice(0, r),
                s = a.at(-1);
              return {
                items: a.map((e) => structuredClone(e)),
                ...(o.length > r && s
                  ? { nextCursor: j({ turnNumber: s.turnNumber, runId: s.runId }) }
                  : {}),
              };
            })(
              (await e.runStore.listAllRunRecords(n?.agentIds)).map(b).filter((e) => _(e, n)),
              n,
            );
          },
        };
      })(this.deps)),
      (this.runEvents =
        ((n = e.eventStore),
        {
          append: async (e) =>
            P(
              await n.appendRunEvent({
                runId: e.runId,
                eventType: e.eventType,
                payload: e.payload,
                payloadRef: e.payloadRef,
                idempotencyKey: e.idempotencyKey,
              }),
            ),
          list: async (e) => {
            const t = await n.listRunEvents({
              runId: e.runId,
              afterOffset: e.afterOffset ?? void 0,
              limit: e.limit,
            });
            return {
              items: t.events.map(P),
              ...(void 0 !== t.nextOffset ? { nextOffset: t.nextOffset } : {}),
            };
          },
          delete: async (e) => {
            const t = e.filter.runIds ?? [];
            for (const e of t) await n.deleteRunEvents({ runId: e });
          },
        })));
    const r = async (...t) => b(await e.runStore.createFollowUpRun(...t)),
      { runs: o, agents: a } = this;
    Reflect.set(this, x, (e) => (e.runs === o && e.agents === a ? r : void 0));
  }
  retainAgent(e) {
    return this.deps.checkpointStore.retainAgent(e);
  }
  async dispose() {
    await Promise.all([
      this.deps.runStore.dispose(),
      this.deps.eventStore.dispose(),
      this.deps.checkpointStore.dispose(),
    ]);
  }
}
export { F as SqliteLocalAgentStore };
