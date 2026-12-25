"use strict";
((exports.id = 890),
  (exports.ids = [890]),
  (exports.modules = {
    "../agent-kv/dist/agent-store.js"(t, r, s) {
      s.d(r, { TU: () => h, aY: () => C, pH: () => v, sh: () => g });
      var e = s("../proto/dist/generated/agent/v1/agent_pb.js"),
        n = s("../proto/dist/generated/agent/v1/todo_tool_pb.js"),
        i = s("../utils/dist/disposable.js"),
        o = s("zod/v4"),
        a = s("../agent-kv/dist/blob-store.js"),
        u = s("../agent-kv/dist/serde.js"),
        c = s("../agent-kv/dist/subagent-states.js");
      const l = ["default", "plan", "debug", "search"],
        m = ["allowlist", "unrestricted", "auto-review"],
        f = /^[0-9a-f]+$/;
      function d() {
        const t = new Uint8Array(32);
        return (crypto.getRandomValues(t), (0, u.nj)(t));
      }
      function h(t) {
        return "string" == typeof t && 64 === t.length && f.test(t);
      }
      let _ = null;
      const g = (t) => ({
          agentId: t ?? crypto.randomUUID(),
          latestRootBlobId: new Uint8Array(),
          name: "New Agent",
          mode: "default",
          isRunEverything: !1,
          approvalMode: void 0,
          createdAt: Date.now(),
          lastUsedModel: void 0,
          lastDebugServerPort: void 0,
          currentPlanUri: void 0,
          subagentInfo: void 0,
          blobEncryptionKey: d(),
        }),
        p = new Set(l),
        J = new Set(m);
      function w(t, r) {
        const s =
          (function (t) {
            return "object" == typeof t && null !== t;
          })(t) && r in t
            ? t[r]
            : void 0;
        return "string" == typeof s && s.length > 0 ? s : void 0;
      }
      class C {
        serialize(t) {
          const r = (0, u.nj)(t.latestRootBlobId);
          return u.bO.serialize(JSON.stringify({ ...t, latestRootBlobId: r }));
        }
        deserialize(t) {
          const r = JSON.parse(u.bO.deserialize(t)),
            s = g(r.agentId),
            e =
              "string" == typeof r.latestRootBlobId ? (0, u.aD)(r.latestRootBlobId) : s.latestRootBlobId;
          let n = !0 === r.isRunEverything,
            i = r.mode;
          "auto-run" === i && ((i = "default"), (n = !0));
          const a = "string" == typeof i && ((c = i), p.has(c)) ? i : "default";
          var c;
          const f = r.approvalMode,
            d =
              "string" == typeof f &&
              (function (t) {
                return J.has(t);
              })(f)
                ? f
                : void 0,
            C = (function (t) {
              if (!t || "object" != typeof t) return;
              const r = w(t, "parentAgentId"),
                s = w(t, "rootParentAgentId"),
                e = w(t, "toolCallId"),
                n = w(t, "typeName");
              return void 0 !== r && void 0 !== s && void 0 !== e && void 0 !== n
                ? { parentAgentId: r, rootParentAgentId: s, toolCallId: e, typeName: n }
                : void 0;
            })(r.subagentInfo),
            S = h(r.blobEncryptionKey) ? r.blobEncryptionKey : s.blobEncryptionKey;
          return (null === _ &&
            (_ = o.object({
              agentId: o.string(),
              latestRootBlobId: o.custom((t) => t instanceof Uint8Array, {
                error: "Expected Uint8Array",
              }),
              name: o.string(),
              createdAt: o.number(),
              mode: o.enum(l),
              isRunEverything: o.boolean(),
              approvalMode: o.enum(m).optional(),
              lastUsedModel: o.string().optional(),
              lastDebugServerPort: o.number().int().positive().optional(),
              currentPlanUri: o.string().optional(),
              subagentInfo: o
                .object({
                  parentAgentId: o.string().min(1),
                  rootParentAgentId: o.string().min(1),
                  toolCallId: o.string().min(1),
                  typeName: o.string().min(1),
                })
                .optional(),
              blobEncryptionKey: o.string().optional(),
            })),
          _).parse({
            ...s,
            ...r,
            mode: a,
            isRunEverything: n,
            approvalMode: d,
            latestRootBlobId: e,
            subagentInfo: C,
            blobEncryptionKey: S,
          });
        }
        getBlobType() {
          return { kind: "json" };
        }
      }
      const S = new u.cm(n.kW),
        y = new u.cm(e.RGk),
        B = new u.cm(e.kJk),
        q = new u.cm(e.cmU),
        b = new u.cm(e.KRq),
        x = new u.cm(e.oIR),
        P = new u.cm(e.qKL);
      class v {
        constructor(t, r, s = {}) {
          ((this.blobStore = t),
            (this.metadataStore = r),
            (this.serde = new u.cm(e.Y9z)),
            (this.conversationStateStructure = new e.Y9z()),
            (this.fixedRootBlobId = s.fixedRootBlobId));
        }
        subscribeToMetadata(t, r) {
          return this.metadataStore.subscribe(t, () => {
            r(this.metadataStore.get(t));
          });
        }
        setMetadata(t, r) {
          this.metadataStore.set(t, r);
        }
        getMetadata(t) {
          return this.metadataStore.get(t);
        }
        getId() {
          return this.getMetadata("agentId");
        }
        getBlobStore() {
          return this.blobStore;
        }
        getConversationStateStructure() {
          return this.conversationStateStructure;
        }
        async getLastRequestIdFromConversation(t) {
          const r = this.conversationStateStructure.turns;
          if (0 === r.length) return null;
          for (let s = r.length - 1; s >= 0; s--) {
            const e = r[s],
              n = await this.blobStore.getBlob(t, e);
            if (!n) continue;
            const i = q.deserialize(n);
            if ("agentConversationTurn" === i.turn.case) return i.turn.value.requestId ?? null;
          }
          return null;
        }
        async getFullConversation(t) {
          return this.deserializeConversationStateStructure(t, this.conversationStateStructure);
        }
        async deserializeConversationStateStructure(t, r) {
          return (async function (t, r, s) {
            const n = new e.ljj(),
              i = [],
              o = r.turns;
            for (const r of o) {
              const n = await s.getBlob(t, r);
              if (!n) continue;
              const o = q.deserialize(n);
              let a;
              switch (o.turn.case) {
                case "agentConversationTurn": {
                  const r = o.turn.value,
                    n = await s.getBlob(t, r.userMessage);
                  if (!n) continue;
                  const i = y.deserialize(n),
                    u = [];
                  for (const e of r.steps) {
                    const r = await s.getBlob(t, e);
                    if (r) {
                      const t = B.deserialize(r);
                      u.push(t);
                    }
                  }
                  const c = new e.i9c({ userMessage: i, steps: u });
                  a = new e.j97({ turn: { case: "agentConversationTurn", value: c } });
                  break;
                }
                case "shellConversationTurn": {
                  const r = o.turn.value,
                    n = await s.getBlob(t, r.shellCommand);
                  if (!n) continue;
                  const i = x.deserialize(n),
                    u = await s.getBlob(t, r.shellOutput);
                  if (!u) continue;
                  const c = P.deserialize(u),
                    l = new e.tms({ shellCommand: i, shellOutput: c });
                  a = new e.j97({ turn: { case: "shellConversationTurn", value: l } });
                  break;
                }
              }
              a && i.push(a);
            }
            n.turns = i;
            const a = [];
            for (const e of r.todos) {
              const r = await s.getBlob(t, e);
              if (r) {
                const t = S.deserialize(r);
                a.push(t);
              }
            }
            if (((n.todos = a), r.summary)) {
              const e = await s.getBlob(t, r.summary);
              if (e) {
                const t = b.deserialize(e);
                n.summary = t;
              }
            }
            return n;
          })(t, r, this.blobStore);
        }
        async getFullConversationWithSubagents(t) {
          const r = this.conversationStateStructure,
            s = await this.deserializeConversationStateStructure(t, r),
            e = {},
            n = await (0, c.Vn)(t, r, this.blobStore);
          for (const [r, s] of Object.entries(n))
            if (s.conversationState) {
              const n = await this.deserializeConversationStateStructure(t, s.conversationState);
              e[r] = {
                conversationState: n,
                createdTimestampMs: s.createdTimestampMs,
                lastUsedTimestampMs: s.lastUsedTimestampMs,
                subagentType: s.subagentType,
              };
            }
          return { conversationState: s, subagentStates: e };
        }
        getLatestCheckpoint() {
          return this.getConversationStateStructure();
        }
        async handleCheckpoint(t, r) {
          const s = this.serde.serialize(r),
            e = this.fixedRootBlobId ?? (await (0, a.Bk)(s));
          (await this.blobStore.setBlob(t, e, s),
            this.setMetadata("latestRootBlobId", e),
            (this.conversationStateStructure = r));
        }
        async resetFromDb(t) {
          await this.tryResetFromDb(t);
        }
        async tryResetFromDb(t) {
          try {
            const r = this.getMetadata("latestRootBlobId");
            if (!r || 0 === r.length) return ((this.conversationStateStructure = new e.Y9z()), !1);
            const s = await this.blobStore.getBlob(t, r);
            if (!s) return ((this.conversationStateStructure = new e.Y9z()), !1);
            const n = this.serde.deserialize(s);
            return ((this.conversationStateStructure = n), !0);
          } catch {
            return ((this.conversationStateStructure = new e.Y9z()), !1);
          }
        }
        async dispose() {
          this.blobStore instanceof i.j && (await this.blobStore.dispose());
        }
      }
    },
    "../agent-kv/dist/blob-store.js"(t, r, s) {
      s.d(r, { Bk: () => o, Fo: () => i, We: () => l, ve: () => c });
      var e = s("../metrics/dist/index.js");
      if (57 == s.j) var n = s("../agent-kv/dist/serde.js");
      function i(t) {
        const r = t.buffer;
        return r instanceof ArrayBuffer
          ? new Uint8Array(r, t.byteOffset, t.byteLength)
          : new Uint8Array(t);
      }
      async function o(t) {
        const r = await crypto.subtle.digest("SHA-256", i(t));
        return new Uint8Array(r);
      }
      const a = (0, e.v5)("agent_kv.in_memory.get_blob.duration_ms", {
          description: "Duration of InMemoryBlobStore getBlob operations in milliseconds",
        }),
        u = (0, e.v5)("agent_kv.in_memory.set_blob.duration_ms", {
          description: "Duration of InMemoryBlobStore setBlob operations in milliseconds",
        });
      class c {
        constructor() {
          this.blobs = new Map();
        }
        getBlob(t, r) {
          const s = performance.now();
          try {
            const t = this.blobs.get((0, n.nj)(r));
            return Promise.resolve(t);
          } finally {
            const r = performance.now() - s;
            a.histogram(t, r);
          }
        }
        setBlob(t, r, s) {
          const e = performance.now();
          try {
            return (this.blobs.set((0, n.nj)(r), s), Promise.resolve());
          } finally {
            const r = performance.now() - e;
            u.histogram(t, r);
          }
        }
        setBlobLocallyOnly(t, r, s) {
          return this.setBlob(t, r, s);
        }
        flush(t) {
          return Promise.resolve();
        }
      }
      class l {
        constructor() {
          this.store = new Map();
        }
        set(t, r) {
          this.store.set(t, r);
        }
        subscribe(t, r) {
          return () => {};
        }
        get(t) {
          const r = this.store.get(t);
          if (void 0 === r) throw new Error(`Key ${String(t)} not found in store`);
          return r;
        }
      }
    },
    "../agent-kv/dist/subagent-states.js"(t, r, s) {
      s.d(r, { Vn: () => m });
      var e = s("../context/dist/logger.js"),
        n = s("../metrics/dist/index.js"),
        i = s("../proto/dist/generated/agent/v1/agent_pb.js"),
        o = s("../utils/dist/promise-extras.js"),
        a = s("../agent-kv/dist/serde.js");
      const u = (0, e.h)("@anysphere/agent-kv:subagent-states"),
        c = (0, n.Pu)("agent_kv.subagent_state_ref.missing_blob", {
          description:
            "Subagent state refs whose blob was missing, counted per read until a checkpoint rewrites the ref. fallback=inline kept the entry saved beside the ref (usually a transcript-free summary), dropped omitted the subagent, superseded kept a newer in-memory state.",
          labelNames: ["reader", "fallback"],
        });
      function l(t, r) {
        (u.warn(t, "Subagent state ref blob not found; restoring without its transcript", r),
          c.increment(t, 1, { reader: r.reader, fallback: r.fallback }));
      }
      async function m(t, r, s) {
        const e = { ...(r.subagentStates ?? {}) },
          n = Object.entries(r.subagentStateRefs ?? {});
        if (0 === n.length) return e;
        const u = await (0, o.PH)(
            n,
            async ([r, e]) => {
              const n = await s.getBlob(t, e);
              if (void 0 === n) return { kind: "missing", subagentId: r, blobIdHex: (0, a.nj)(e) };
              try {
                return { kind: "loaded", subagentId: r, state: i.aK_.fromBinary(n) };
              } catch (t) {
                return { kind: "failed", error: t };
              }
            },
            { max: 8 },
          ),
          c = u.find((t) => "failed" === t.kind);
        if (void 0 !== c && "failed" === c.kind) throw c.error;
        for (const r of u)
          if ("loaded" === r.kind) e[r.subagentId] = r.state;
          else if ("missing" === r.kind) {
            const s = void 0 !== e[r.subagentId];
            l(t, {
              reader: "resolve",
              fallback: s ? "inline" : "dropped",
              subagentId: r.subagentId,
              blobIdHex: r.blobIdHex,
            });
          }
        return e;
      }
    },
    "../context/dist/logger.js"(t, r, s) {
      s.d(r, { _O: () => f, bu: () => c, h: () => d });
      var e = s("../context/dist/core.js");
      function n(t) {
        return "object" == typeof t && null !== t && "getPath" in t && "function" == typeof t.getPath;
      }
      function i(t) {
        return (
          "object" == typeof t &&
          null !== t &&
          ("message" in t || "stack" in t || "name" in t || "cause" in t)
        );
      }
      function o(t, r, s, e, n, c) {
        const l = (function (t, r, s, e) {
          if (!r.inlineSerializer) return t;
          try {
            const n = r.inlineSerializer(t, { path: s, depth: e });
            return void 0 === n ? t : n;
          } catch {
            return t;
          }
        })(t, r, c, e);
        if (
          (function (t) {
            return (
              "object" == typeof t &&
              null !== t &&
              "kind" in t &&
              "summary" === t.kind &&
              "summary" in t &&
              "string" == typeof t.summary
            );
          })(l)
        )
          return s.dim(`<${l.summary}>`);
        if (null === (t = l)) return s.gray("null");
        if (void 0 === t) return s.gray("undefined");
        if ("string" == typeof t) {
          const e = (function (t, r) {
            return t.length <= r ? t : `${t.slice(0, r)}...`;
          })(t, r.maxStringLength);
          return s.green(JSON.stringify(e));
        }
        if ("number" == typeof t) return s.yellow(String(t));
        if ("boolean" == typeof t) return s.magenta(String(t));
        if ("bigint" == typeof t) return s.yellow(`${t}n`);
        if ("symbol" == typeof t) return s.cyan(t.toString());
        if ("function" == typeof t) {
          const r = t.name ? ` ${t.name}` : "";
          return s.dim(`[Function${r}]`);
        }
        if (t instanceof Date) {
          const r = Number.isNaN(t.getTime()) ? "Invalid Date" : t.toISOString();
          return s.green(r);
        }
        if (t instanceof RegExp) return s.cyan(t.toString());
        if (i(t)) return a(t, r, s, e, n, c);
        if (Array.isArray(t)) return u(t, r, s, e, n, c);
        if ("undefined" != typeof ArrayBuffer && t instanceof ArrayBuffer)
          return s.dim(`ArrayBuffer(${t.byteLength})`);
        if (
          "undefined" != typeof ArrayBuffer &&
          "function" == typeof ArrayBuffer.isView &&
          ArrayBuffer.isView(t)
        ) {
          const r = t,
            e = r.constructor?.name ?? "TypedArray";
          return s.dim(`${e}(${r.byteLength})`);
        }
        return t instanceof Map
          ? (function (t, r, s, e, n, i) {
              if (e >= r.maxDepth) return s.dim(`Map(${t.size})`);
              if (n.has(t)) return s.dim("[Circular]");
              n.add(t);
              const a = Array.from(t.entries()),
                u = Math.min(a.length, r.maxEntries),
                c = a.slice(0, u).map(([t, a]) => {
                  const u = o(t, r, s, e + 1, n, i.concat("<key>")),
                    c = o(a, r, s, e + 1, n, i.concat(String(t)));
                  return `${u} ${s.dim("=>")} ${c}`;
                });
              a.length > u && c.push(s.dim(`... ${a.length - u} more`));
              const l = s.dim(", "),
                m = `${s.dim("Map{")}${c.join(l)}${s.dim("}")}`;
              return (n.delete(t), m);
            })(t, r, s, e, n, c)
          : t instanceof Set
            ? u(Array.from(t.values()), r, s, e, n, c)
            : "object" == typeof t
              ? (function (t, r, s, e, n, i) {
                  if (e >= r.maxDepth) {
                    const r = t?.constructor?.name ?? "Object";
                    return s.dim(`[${r}]`);
                  }
                  if (n.has(t)) return s.dim("[Circular]");
                  n.add(t);
                  const a = Object.entries(t);
                  if (0 === a.length) {
                    const r = s.dim("{}");
                    return (n.delete(t), r);
                  }
                  const u = Math.min(a.length, r.maxEntries),
                    c = a.slice(0, u).map(([t, a]) => {
                      const u = o(a, r, s, e + 1, n, i.concat(t));
                      return `${s.cyan(t)}: ${u}`;
                    });
                  a.length > u && c.push(s.dim(`... ${a.length - u} more`));
                  const l = s.dim(", "),
                    m = `${s.dim("{")}${c.join(l)}${s.dim("}")}`;
                  return (n.delete(t), m);
                })(t, r, s, e, n, c)
              : s.dim(`[${typeof t}]`);
      }
      function a(t, r, s, e, n, i) {
        if (n.has(t)) return s.dim("[Circular]");
        n.add(t);
        const a = "string" == typeof t.name ? t.name : "Error",
          u = "string" == typeof t.message ? t.message : "",
          c = u ? `${a}: ${u}` : a;
        let l = s.red(c);
        if ("cause" in t && void 0 !== t.cause) {
          const a = o(t.cause, r, s, e + 1, n, i.concat("cause"));
          l = `${l} ${s.dim("cause=")}${a}`;
        }
        return (n.delete(t), l);
      }
      function u(t, r, s, e, n, i) {
        if (e >= r.maxDepth) return s.dim(`[Array(${t.length})]`);
        if (n.has(t)) return s.dim("[Circular]");
        if ((n.add(t), 0 === t.length)) {
          const r = s.dim("[]");
          return (n.delete(t), r);
        }
        const a = Math.min(t.length, r.maxArrayLength),
          u = t.slice(0, a).map((t, a) => o(t, r, s, e + 1, n, i.concat(a)));
        t.length > a && u.push(s.dim(`... ${t.length - a} more`));
        const c = s.dim(", "),
          l = `${s.dim("[")}${u.join(c)}${s.dim("]")}`;
        return (n.delete(t), l);
      }
      function c(t = {}) {
        const r = (function (t) {
            return {
              indent: " ".repeat(t.indent ?? 2),
              maxDepth: t.maxDepth ?? 6,
              maxEntries: t.maxEntries ?? 50,
              maxArrayLength: t.maxArrayLength ?? 40,
              maxStringLength: t.maxStringLength ?? 200,
              includeTimestamp: t.includeTimestamp ?? !0,
              timestampFormat: t.timestampFormat ?? "time",
              includeContextPath: t.includeContextPath ?? !0,
              inlineSerializer: t.inlineSerializer,
            };
          })(t),
          s = (function (t) {
            const r = (r) => (s) => (t ? `[${r.join(";")}m${s}[0m` : s),
              s = r([2]),
              e = r([90]),
              n = r([31]),
              i = r([32]),
              o = r([33]),
              a = r([34]),
              u = r([35]),
              c = r([36]),
              l = r([1]),
              m = r([1, 31]);
            return {
              dim: s,
              gray: e,
              red: n,
              green: i,
              yellow: o,
              blue: a,
              magenta: u,
              cyan: c,
              bold: l,
              level: (t, r) => {
                switch (t) {
                  case "debug":
                    return u(r);
                  case "info":
                    return a(r);
                  case "warn":
                    return o(r);
                  case "error":
                    return m(r);
                  default:
                    return t;
                }
              },
            };
          })(
            (function (t) {
              if ("boolean" == typeof t) return t;
              if ("undefined" == typeof process) return !1;
              const r = process.env ?? {};
              if ("NO_COLOR" in r) return !1;
              if ("dumb" === r.TERM) return !1;
              const s = r.FORCE_COLOR;
              return "1" === s || "true" === s || ("0" !== s && (process.stdout?.isTTY ?? !1));
            })(t.useColors),
          ),
          e = t.console ?? console;
        return {
          log: (t, u) => {
            const c = [];
            r.includeTimestamp &&
              c.push(
                s.dim(
                  (function (t, r) {
                    const s = t.toISOString();
                    return "date-time" === r ? s : s.slice(11, 23);
                  })(u.timestamp, r.timestampFormat),
                ),
              );
            const l = u.level.toUpperCase().padEnd(5);
            c.push(s.level(u.level, l));
            const m = "error" === u.level ? s.bold(u.message) : u.message;
            if ((c.push(m), r.includeContextPath && n(u.context))) {
              const t = u.context.getPath();
              t.length > 0 && c.push(s.dim(`ctx=${t.join("/")}`));
            }
            const f = new WeakSet();
            if (!n(u.context) && u.context && Object.keys(u.context).length > 0) {
              const t = o(u.context, r, s, 0, f, ["context"]);
              c.push(`${s.dim("context=")}${t}`);
            }
            if (u.metadata && Object.keys(u.metadata).length > 0) {
              const t = o(u.metadata, r, s, 0, f, ["metadata"]);
              c.push(`${s.dim("meta=")}${t}`);
            }
            const d = [c.join(" ")];
            if (void 0 !== u.error) {
              const t = i(u.error)
                ? a(u.error, r, s, 0, f, ["error"])
                : o(u.error, r, s, 0, f, ["error"]);
              if (
                ((d[0] = `${d[0]} ${s.dim("error=")}${t}`),
                i(u.error) && "string" == typeof u.error.stack)
              ) {
                const t = u.error.stack.split("\n").slice(1);
                for (const e of t) {
                  const t = e.trim();
                  t && d.push(`${r.indent}${s.dim(t)}`);
                }
              }
            }
            const h = d.join("\n");
            switch (u.level) {
              case "debug":
              case "info":
                e.log(h);
                break;
              case "warn":
                e.warn(h);
                break;
              case "error":
                e.error(h);
                break;
              default: {
                const t = u.level;
                throw new Error(`Unhandled log level: ${String(t)}`);
              }
            }
          },
        };
      }
      let l = c();
      const m = { log: (t, r) => l.log(t, r) },
        f = (0, e.cF)(Symbol("loggerBackend"), m);
      function d(t) {
        function r(r, s) {
          const e = new Date(),
            n = (function (t) {
              return t.get(f);
            })(r);
          n.log(r, { ...s, timestamp: e, logger: t });
        }
        return {
          debug: (t, s, e) => {
            r(t, { level: "debug", message: s, context: t, metadata: e });
          },
          info: (t, s, e) => {
            r(t, { level: "info", message: s, context: t, metadata: e });
          },
          warn: (t, s, e) => {
            r(t, { level: "warn", message: s, context: t, metadata: e });
          },
          error: (t, s, e, n) => {
            r(t, { level: "error", message: s, context: t, error: e, metadata: n });
          },
        };
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/agent-checkpoint-store.js"(t, r, s) {
      s.d(r, { LocalAgentCheckpointStore: () => f });
      var e = s("node:crypto"),
        n = s("node:fs"),
        i = s("node:fs/promises"),
        o = s("node:path"),
        a = s("../agent-kv/dist/serde.js"),
        u = s("../agent-kv/dist/agent-store.js"),
        c = s("../context/dist/core.js");
      class l {
        constructor(t) {
          ((this.onIdle = t), (this.counts = new Map()));
        }
        retain(t) {
          this.counts.set(t, (this.counts.get(t) ?? 0) + 1);
          let r = !1;
          return async () => {
            if (r) return;
            r = !0;
            const s = (this.counts.get(t) ?? 1) - 1;
            s > 0 ? this.counts.set(t, s) : (this.counts.delete(t), await this.onIdle(t));
          };
        }
      }
      var m = s("../cursor-sdk-local-runtime/dist/run-store/private-directory.js");
      class f {
        constructor(t) {
          ((this.options = t),
            (this.stores = new Map()),
            (this.closing = new Map()),
            (this.holds = new l((t) => this.closeAgent(t))),
            (this.writes = new Map()));
        }
        async loadLatest(t) {
          const { sqliteStore: r, agentStore: s } = await this.getOrCreate(t);
          r.reloadMetadata();
          const e = s.getMetadata("latestRootBlobId");
          return e && 0 !== e.length
            ? (await s.resetFromDb((0, c.q6)()), s.getConversationStateStructure())
            : null;
        }
        async saveCheckpoint(t, r) {
          const s = this.getOrCreate(t).then(
            async ({ agentStore: t }) => (
              await t.handleCheckpoint((0, c.q6)(), r),
              (0, a.nj)(t.getMetadata("latestRootBlobId"))
            ),
          );
          this.writes.set(s, t);
          try {
            return { blobId: await s, storeKind: "local-sqlite" };
          } finally {
            this.writes.delete(s);
          }
        }
        async getBlobStore(t) {
          return (await this.getOrCreate(t)).sqliteStore;
        }
        hasAgent(t) {
          if (this.stores.has(t)) return !0;
          try {
            return (
              (0, n.statSync)((0, o.join)(this.options.stateRoot, "agents", d(t), "store.db")),
              !0
            );
          } catch (t) {
            return !(t instanceof Error && "code" in t && "ENOENT" === t.code);
          }
        }
        async listCheckpointBlobIds(t) {
          return this.withBlobStore(t, (t) => t.listBlobIds());
        }
        async withBlobStore(t, r) {
          const s = this.retainAgent(t),
            e = this.getOrCreate(t).then((t) => r(t.sqliteStore));
          this.writes.set(e, t);
          try {
            return await e;
          } finally {
            (this.writes.delete(e), await s());
          }
        }
        async getFullConversation(t) {
          const { sqliteStore: r, agentStore: s } = await this.getOrCreate(t);
          return (
            r.reloadMetadata(),
            await s.resetFromDb((0, c.q6)()),
            s.getFullConversation((0, c.q6)())
          );
        }
        async dispose() {
          const t = [...this.stores],
            r = [...this.writes];
          let s;
          this.stores.clear();
          const e = new Promise((t) => {
              s = setTimeout(t, 5e3);
            }),
            n = t.map(async ([t, s]) => {
              const n = Promise.race([
                Promise.allSettled(r.filter(([, r]) => r === t).map(([t]) => t)),
                e,
              ])
                .then(() => s.ready)
                .then(
                  (t) => t.sqliteStore.dispose(),
                  () => {},
                );
              this.closing.set(t, n);
              try {
                await n;
              } finally {
                this.closing.get(t) === n && this.closing.delete(t);
              }
            });
          (Promise.allSettled(n).then(() => clearTimeout(s)), await Promise.all(n));
        }
        retainAgent(t) {
          return this.holds.retain(t);
        }
        async closeAgent(t) {
          const r = this.stores.get(t);
          if (
            !r ||
            r.opened?.sqliteStore.isDegraded ||
            (r.afterClose && !r.opened) ||
            [...this.writes.values()].includes(t)
          )
            return;
          this.stores.delete(t);
          const s = r.ready.then(
            (t) => t.sqliteStore.dispose(),
            () => {},
          );
          this.closing.set(t, s);
          try {
            await s;
          } finally {
            this.closing.get(t) === s && this.closing.delete(t);
          }
        }
        async deleteAgent(t) {
          const r = this.stores.get(t);
          if (r) {
            this.stores.delete(t);
            const s = await r.ready.catch(() => {});
            s && (await s.sqliteStore.dispose().catch(() => {}));
          }
          const s = (0, o.join)(this.options.stateRoot, "agents", d(t));
          await (0, i.rm)(s, { recursive: !0, force: !0 });
        }
        async getOrCreate(t) {
          const r = this.stores.get(t);
          if (r) return r.ready;
          const s = {
            afterClose: this.closing.has(t),
            ready: this.createEntry(t).then(
              (t) => ((s.opened = t), t),
              (r) => {
                throw (this.stores.get(t) === s && this.stores.delete(t), r);
              },
            ),
          };
          return (this.stores.set(t, s), s.ready);
        }
        async createEntry(t) {
          await this.closing.get(t)?.catch(() => {});
          const r = (0, o.join)(this.options.stateRoot, "agents"),
            e = (0, o.join)(r, d(t));
          ((0, m.V)(this.options.stateRoot), (0, m.V)(r), (0, m.V)(e));
          const { SQLiteBlobStoreWithMetadata: n } = await s
              .e(18)
              .then(s.bind(s, "../cursor-sdk-local-runtime/dist/run-store/sqlite-blob-store.js")),
            i = await n.initAndLoad((0, o.join)(e, "store.db"), { keepOtherFiles: !0 });
          try {
            i.set("agentId", t);
            const r = new u.pH(i, i);
            return (await r.resetFromDb((0, c.q6)()), { sqliteStore: i, agentStore: r });
          } catch (t) {
            throw (await i.dispose().catch(() => {}), t);
          }
        }
      }
      function d(t) {
        return `agent-${(0, e.createHash)("sha256").update(t).digest("hex")}`;
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/private-directory.js"(t, r, s) {
      s.d(r, { V: () => n });
      var e = s("node:fs");
      function n(t) {
        (0, e.existsSync)(t) || (0, e.mkdirSync)(t, { recursive: !0, mode: 448 });
        try {
          (0, e.chmodSync)(t, 448);
        } catch {}
      }
    },
    "../metrics/dist/index.js"(t, r, s) {
      s.d(r, { Fm: () => e, Pu: () => o, v5: () => u, wt: () => a });
      const e = (0, s("../context/dist/core.js").cF)(Symbol("metricsBackend"), {
        record: () => {},
        increment: () => {},
        gauge: () => {},
        histogram: () => {},
      });
      function n(t) {
        return t.get(e);
      }
      function i(t) {
        t instanceof Promise && t.catch(() => {});
      }
      function o(t, r) {
        const s = { name: t, type: "counter", description: r?.description, labelNames: r?.labelNames };
        return {
          increment: (t, r, e) => {
            i(n(t).increment(t, s, r ?? 1, e));
          },
          record: (t, r, e) => {
            i(n(t).record(t, s, r, e));
          },
        };
      }
      function a(t, r) {
        const s = { name: t, type: "gauge", description: r?.description, labelNames: r?.labelNames };
        return {
          gauge: (t, r, e) => {
            i(n(t).gauge(t, s, r, e));
          },
          record: (t, r, e) => {
            i(n(t).record(t, s, r, e));
          },
        };
      }
      function u(t, r) {
        const s = { name: t, type: "histogram", description: r?.description, labelNames: r?.labelNames };
        return {
          histogram: (t, r, e) => {
            i(n(t).histogram(t, s, r, e));
          },
          record: (t, r, e) => {
            i(n(t).record(t, s, r, e));
          },
        };
      }
    },
    "../proto/dist/generated/agent/v1/agent_pb.js"(t, r, s) {
      s.d(r, {
        PSN: () => dc,
        i9c: () => au,
        xyI: () => so,
        Mpn: () => Ou,
        zT: () => $c,
        KFq: () => zo,
        Kwc: () => Wo,
        aZc: () => eo,
        uHL: () => no,
        TTG: () => ka,
        Ibo: () => Mu,
        QFf: () => Ho,
        ljj: () => bu,
        Y9z: () => Tu,
        kJk: () => Go,
        KRq: () => fu,
        Anz: () => du,
        j97: () => su,
        cmU: () => ou,
        o7L: () => $a,
        QVp: () => ac,
        nnk: () => go,
        apn: () => gc,
        Mzv: () => Cu,
        vqZ: () => Ja,
        ih1: () => ec,
        hGJ: () => wa,
        Pd7: () => xc,
        Y5: () => Pc,
        nh0: () => La,
        Uq: () => yc,
        D$r: () => Va,
        c2D: () => fc,
        Gmx: () => Lu,
        fxF: () => Vu,
        onr: () => Fu,
        d2k: () => Ju,
        HXb: () => mo,
        qKo: () => Ra,
        wUs: () => Gu,
        oIR: () => tu,
        tms: () => lu,
        qKL: () => ru,
        Nn_: () => ic,
        c_h: () => co,
        Lrv: () => mc,
        dwJ: () => cc,
        Bjv: () => ju,
        aK_: () => vu,
        gan: () => ja,
        vns: () => lo,
        Scs: () => Ua,
        ZM9: () => nc,
        lWT: () => sc,
        ECk: () => rc,
        aon: () => Io,
        PtE: () => Hu,
        tr3: () => Yu,
        cHB: () => Xu,
        Y$k: () => Zu,
        Fyz: () => tc,
        Dm_: () => Do,
        LLS: () => zu,
        V1v: () => Oo,
        I0n: () => Ku,
        xuG: () => Wu,
        BU$: () => lc,
        iHX: () => Qo,
        lJj: () => oc,
        oW$: () => Ca,
        RGk: () => za,
        Vtf: () => ga,
        v$T: () => uc,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/generated/agent/v1/subagents_pb.js"),
        o = s("../proto/dist/generated/agent/v1/shell_exec_pb.js"),
        a = s("../proto/dist/runtime/compact.js");
      class u extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class c extends u {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["ShellToolCall|1 args #0|2 result #1|3 description 9?", o.a, o.W4];
        }
      }
      class l extends u {
        constructor(t) {
          (super(), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["ShellToolCallStdoutDelta|1 content 9"];
        }
      }
      class m extends u {
        constructor(t) {
          (super(), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["ShellToolCallStderrDelta|1 content 9"];
        }
      }
      class f extends u {
        constructor(t) {
          (super(), (this.delta = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["ShellToolCallDelta|1 stdout #0 delta|2 stderr #1 delta", l, m];
        }
      }
      var d = s("../proto/dist/generated/agent/v1/delete_exec_pb.js");
      class h extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class _ extends h {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["DeleteToolCall|1 args #0|2 result #1", d.dn, d.Pi];
        }
      }
      class g extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class p extends g {
        constructor(t) {
          (super(), (this.globPattern = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return ["GlobToolArgs|1 target_directory 9?|2 glob_pattern 9"];
        }
      }
      class J extends g {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return ["GlobToolResult|1 success #0 result|2 error #1 result", C, w];
        }
      }
      class w extends g {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["GlobToolError|1 error 9"];
        }
      }
      class C extends g {
        constructor(t) {
          (super(),
            (this.pattern = ""),
            (this.path = ""),
            (this.files = []),
            (this.totalFiles = 0),
            (this.clientTruncated = !1),
            (this.ripgrepTruncated = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return [
            "GlobToolSuccess|1 pattern 9|2 path 9|3 files 9*|4 total_files 5|5 client_truncated 8|6 ripgrep_truncated 8",
          ];
        }
      }
      class S extends g {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return ["GlobToolCall|1 args #0|2 result #1", p, J];
        }
      }
      var y = s("../proto/dist/generated/agent/v1/grep_exec_pb.js");
      class B extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class q extends B {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return ["GrepToolCall|1 args #0|2 result #1", y.Qj, y.Ud];
        }
      }
      var b = s("../proto/dist/generated/agent/v1/cursor_rules_pb.js");
      class x extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class P extends x {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return ["ReadToolCall|1 args #0|2 result #1", v, $];
        }
      }
      class v extends x {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new v().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new v().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new v().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(v, t, r);
        }
        static $() {
          return ["ReadToolArgs|1 path 9|2 offset 5?|3 limit 5?|5 include_line_numbers 8?"];
        }
      }
      class $ extends x {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($, t, r);
        }
        static $() {
          return ["ReadToolResult|1 success #0 result|2 error #1 result", I, T];
        }
      }
      class E extends x {
        constructor(t) {
          (super(), (this.startLine = 0), (this.endLine = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new E().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new E().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new E().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(E, t, r);
        }
        static $() {
          return ["ReadRange|1 start_line 13|2 end_line 13"];
        }
      }
      class I extends x {
        constructor(t) {
          (super(),
            (this.output = { case: void 0 }),
            (this.isEmpty = !1),
            (this.exceededLimit = !1),
            (this.totalLines = 0),
            (this.fileSize = 0),
            (this.path = ""),
            (this.relatedCursorRulePaths = []),
            (this.relatedCursorRules = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new I().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new I().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new I().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(I, t, r);
        }
        static $() {
          return [
            "ReadToolSuccess|1 content 9 output|6 data 12 output|9 data_blob_id 12 output|10 content_blob_id 12 output|2 is_empty 8|3 exceeded_limit 8|4 total_lines 13|5 file_size 13|7 path 9|8 read_range #0?|11 include_line_numbers 8?|12 related_cursor_rule_paths 9*|13 related_cursor_rules #1*",
            E,
            b.DX,
          ];
        }
      }
      class T extends x {
        constructor(t) {
          (super(), (this.errorMessage = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new T().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new T().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new T().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(T, t, r);
        }
        static $() {
          return ["ReadToolError|1 error_message 9"];
        }
      }
      var k = s("../proto/dist/generated/agent/v1/todo_tool_pb.js");
      class R extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class A extends R {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new A().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new A().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new A().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(A, t, r);
        }
        static $() {
          return ["EditArgs|1 path 9|6 stream_content 9?"];
        }
      }
      class U extends R {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new U().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new U().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new U().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(U, t, r);
        }
        static $() {
          return [
            "EditResult|1 success #0 result|2 file_not_found #1 result|3 read_permission_denied #2 result|4 write_permission_denied #3 result|6 rejected #4 result|7 error #5 result",
            D,
            N,
            M,
            L,
            j,
            F,
          ];
        }
      }
      class D extends R {
        constructor(t) {
          (super(), (this.path = ""), (this.afterFullFileContent = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new D().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new D().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new D().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(D, t, r);
        }
        static $() {
          return [
            "EditSuccess|1 path 9|3 lines_added 5?|4 lines_removed 5?|5 diff_string 9?|6 before_full_file_content 9?|7 after_full_file_content 9|8 message 9?",
          ];
        }
      }
      class N extends R {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new N().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new N().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new N().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(N, t, r);
        }
        static $() {
          return ["EditFileNotFound|1 path 9"];
        }
      }
      class M extends R {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new M().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new M().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new M().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(M, t, r);
        }
        static $() {
          return ["EditReadPermissionDenied|1 path 9"];
        }
      }
      class L extends R {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.error = ""),
            (this.isReadonly = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new L().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new L().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new L().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(L, t, r);
        }
        static $() {
          return ["EditWritePermissionDenied|1 path 9|2 error 9|3 is_readonly 8"];
        }
      }
      class j extends R {
        constructor(t) {
          (super(), (this.path = ""), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new j().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new j().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new j().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(j, t, r);
        }
        static $() {
          return ["EditRejected|1 path 9|2 reason 9"];
        }
      }
      class F extends R {
        constructor(t) {
          (super(), (this.path = ""), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new F().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new F().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new F().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(F, t, r);
        }
        static $() {
          return ["EditError|1 path 9|2 error 9|5 model_visible_error 9?"];
        }
      }
      class O extends R {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new O().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new O().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new O().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(O, t, r);
        }
        static $() {
          return ["EditToolCall|1 args #0|2 result #1", A, U];
        }
      }
      class G extends R {
        constructor(t) {
          (super(), (this.streamContentDelta = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new G().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new G().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new G().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(G, t, r);
        }
        static $() {
          return ["EditToolCallDelta|1 stream_content_delta 9"];
        }
      }
      var H = s("../proto/dist/generated/agent/v1/ls_exec_pb.js");
      class Q extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class W extends Q {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new W().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new W().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new W().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(W, t, r);
        }
        static $() {
          return ["LsToolCall|1 args #0|2 result #1", H.xe, H.fv];
        }
      }
      var z = s("../proto/dist/generated/agent/v1/diagnostics_exec_pb.js"),
        K = s("../proto/dist/generated/agent/v1/utils_pb.js");
      class V extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class X extends V {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new X().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new X().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new X().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(X, t, r);
        }
        static $() {
          return ["ReadLintsToolCall|1 args #0|2 result #1", Y, Z];
        }
      }
      class Y extends V {
        constructor(t) {
          (super(), (this.paths = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Y, t, r);
        }
        static $() {
          return ["ReadLintsToolArgs|1 paths 9*"];
        }
      }
      class Z extends V {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Z().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Z().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Z().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Z, t, r);
        }
        static $() {
          return ["ReadLintsToolResult|1 success #0 result|2 error #1 result", tt, nt];
        }
      }
      class tt extends V {
        constructor(t) {
          (super(),
            (this.fileDiagnostics = []),
            (this.totalFiles = 0),
            (this.totalDiagnostics = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new tt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new tt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new tt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(tt, t, r);
        }
        static $() {
          return [
            "ReadLintsToolSuccess|1 file_diagnostics #0*|2 total_files 5|3 total_diagnostics 5",
            rt,
          ];
        }
      }
      class rt extends V {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.diagnostics = []),
            (this.diagnosticsCount = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new rt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new rt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new rt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(rt, t, r);
        }
        static $() {
          return ["FileDiagnostics|1 path 9|2 diagnostics #0*|3 diagnostics_count 5", st];
        }
      }
      class st extends V {
        constructor(t) {
          (super(),
            (this.severity = z.h_.UNSPECIFIED),
            (this.message = ""),
            (this.source = ""),
            (this.code = ""),
            (this.isStale = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new st().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new st().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new st().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(st, t, r);
        }
        static $() {
          return [
            "DiagnosticItem|1 severity #0|2 range #1|3 message 9|4 source 9|5 code 9|6 is_stale 8",
            z.h_,
            et,
          ];
        }
      }
      class et extends V {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new et().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new et().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new et().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(et, t, r);
        }
        static $() {
          return ["DiagnosticRange|1 start #0|2 end #0", K.yX];
        }
      }
      class nt extends V {
        constructor(t) {
          (super(), (this.errorMessage = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new nt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new nt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new nt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(nt, t, r);
        }
        static $() {
          return ["ReadLintsToolError|1 error_message 9"];
        }
      }
      var it = s("../proto/dist/generated/agent/v1/mcp_exec_pb.js");
      class ot extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class at extends ot {
        constructor(t) {
          (super(),
            (this.error = ""),
            (this.readToolDefReminder = ""),
            (this.systemReminders = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new at().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new at().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new at().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(at, t, r);
        }
        static $() {
          return ["McpToolError|1 error 9|2 read_tool_def_reminder 9|3 system_reminders #0*", it.Kp];
        }
      }
      class ut extends ot {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ut().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ut().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ut().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ut, t, r);
        }
        static $() {
          return [
            "McpToolResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 permission_denied #3 result",
            it.QW,
            at,
            it.xo,
            it.HQ,
          ];
        }
      }
      class ct extends ot {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ct().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ct().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ct().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ct, t, r);
        }
        static $() {
          return ["McpToolCall|1 args #0|2 result #1|3 description 9?", it.E_, ut];
        }
      }
      var lt = s("../proto/dist/generated/aiserver/v1/repository_pb.js");
      class mt extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class ft extends mt {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ft().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ft().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ft().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ft, t, r);
        }
        static $() {
          return ["SemSearchToolCall|1 args #0|2 result #1", dt, ht];
        }
      }
      class dt extends mt {
        constructor(t) {
          (super(),
            (this.query = ""),
            (this.targetDirectories = []),
            (this.explanation = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new dt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new dt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new dt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(dt, t, r);
        }
        static $() {
          return ["SemSearchToolArgs|1 query 9|2 target_directories 9*|3 explanation 9"];
        }
      }
      class ht extends mt {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ht().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ht().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ht().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ht, t, r);
        }
        static $() {
          return ["SemSearchToolResult|1 success #0 result|2 error #1 result", _t, gt];
        }
      }
      class _t extends mt {
        constructor(t) {
          (super(), (this.results = ""), (this.codeResults = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _t().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _t().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _t().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_t, t, r);
        }
        static $() {
          return ["SemSearchToolSuccess|1 results 9|2 code_results #0*", lt.PT];
        }
      }
      class gt extends mt {
        constructor(t) {
          (super(), (this.errorMessage = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new gt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new gt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new gt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(gt, t, r);
        }
        static $() {
          return ["SemSearchToolError|1 error_message 9"];
        }
      }
      var pt = s("../proto/dist/generated/agent/v1/create_plan_tool_pb.js"),
        Jt = s("../proto/dist/generated/agent/v1/web_search_tool_pb.js");
      class wt extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Ct extends wt {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ct().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ct().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ct().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ct, t, r);
        }
        static $() {
          return ["ListMcpResourcesToolCall|1 args #0|2 result #1", it.kj, it.kP];
        }
      }
      class St extends wt {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new St().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new St().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new St().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(St, t, r);
        }
        static $() {
          return ["ReadMcpResourceToolCall|1 args #0|2 result #1", it.DI, it.ZD];
        }
      }
      var yt = s("../proto/dist/generated/agent/v1/apply_agent_diff_tool_pb.js"),
        Bt = s("../proto/dist/generated/agent/v1/ask_question_tool_pb.js"),
        qt = s("../proto/dist/generated/agent/v1/fetch_exec_pb.js");
      class bt extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class xt extends bt {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xt, t, r);
        }
        static $() {
          return ["FetchToolCall|1 args #0|2 result #1", qt.UM, qt.uN];
        }
      }
      var Pt = s("../proto/dist/generated/agent/v1/switch_mode_tool_pb.js"),
        vt = s("../proto/dist/generated/agent/v1/generate_image_tool_pb.js"),
        $t = s("../proto/dist/generated/agent/v1/record_screen_exec_pb.js");
      class Et extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class It extends Et {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new It().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new It().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new It().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(It, t, r);
        }
        static $() {
          return ["RecordScreenToolCall|1 args #0|2 result #1", $t.zH, $t.Tj];
        }
      }
      var Tt = s("../proto/dist/generated/agent/v1/computer_use_tool_pb.js"),
        kt = s("../proto/dist/generated/agent/v1/background_shell_exec_pb.js");
      class Rt extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class At extends Rt {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new At().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new At().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new At().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(At, t, r);
        }
        static $() {
          return ["WriteShellStdinToolCall|1 args #0|2 result #1", kt.LL, kt.nt];
        }
      }
      class Ut extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Dt extends Ut {
        constructor(t) {
          (super(),
            (this.unexpectedActionOutcomes = ""),
            (this.relevantInstructions = ""),
            (this.scenarioAnalysis = ""),
            (this.criticalSynthesis = ""),
            (this.nextSteps = ""),
            (this.toolCallId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Dt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Dt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Dt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Dt, t, r);
        }
        static $() {
          return [
            "ReflectArgs|1 unexpected_action_outcomes 9|2 relevant_instructions 9|3 scenario_analysis 9|4 critical_synthesis 9|5 next_steps 9|6 tool_call_id 9",
          ];
        }
      }
      class Nt extends Ut {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Nt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Nt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Nt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Nt, t, r);
        }
        static $() {
          return ["ReflectResult|1 success #0 result|2 error #1 result", Mt, Lt];
        }
      }
      class Mt extends Ut {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Mt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Mt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Mt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Mt, t, r);
        }
        static $() {
          return ["ReflectSuccess"];
        }
      }
      class Lt extends Ut {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Lt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Lt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Lt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Lt, t, r);
        }
        static $() {
          return ["ReflectError|1 error 9"];
        }
      }
      class jt extends Ut {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new jt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new jt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new jt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(jt, t, r);
        }
        static $() {
          return ["ReflectToolCall|1 args #0|2 result #1", Dt, Nt];
        }
      }
      var Ft = s("../proto/dist/generated/agent/v1/setup_vm_environment_tool_pb.js");
      class Ot extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Gt extends Ot {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Gt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Gt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Gt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Gt, t, r);
        }
        static $() {
          return ["StartGrindExecutionArgs|1 explanation 9?|2 tool_call_id 9"];
        }
      }
      class Ht extends Ot {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ht().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ht().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ht().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ht, t, r);
        }
        static $() {
          return ["StartGrindExecutionResult|1 success #0 result|2 error #1 result", Qt, Wt];
        }
      }
      class Qt extends Ot {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Qt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Qt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Qt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Qt, t, r);
        }
        static $() {
          return ["StartGrindExecutionSuccess"];
        }
      }
      class Wt extends Ot {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Wt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Wt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Wt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Wt, t, r);
        }
        static $() {
          return ["StartGrindExecutionError|1 error 9"];
        }
      }
      class zt extends Ot {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new zt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new zt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new zt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(zt, t, r);
        }
        static $() {
          return ["StartGrindExecutionToolCall|1 args #0|2 result #1", Gt, Ht];
        }
      }
      class Kt extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Vt extends Kt {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Vt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Vt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Vt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Vt, t, r);
        }
        static $() {
          return ["StartGrindPlanningArgs|1 explanation 9?|2 tool_call_id 9"];
        }
      }
      class Xt extends Kt {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Xt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Xt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Xt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Xt, t, r);
        }
        static $() {
          return ["StartGrindPlanningResult|1 success #0 result|2 error #1 result", Yt, Zt];
        }
      }
      class Yt extends Kt {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Yt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Yt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Yt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Yt, t, r);
        }
        static $() {
          return ["StartGrindPlanningSuccess"];
        }
      }
      class Zt extends Kt {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Zt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Zt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Zt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Zt, t, r);
        }
        static $() {
          return ["StartGrindPlanningError|1 error 9"];
        }
      }
      class tr extends Kt {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new tr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new tr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new tr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(tr, t, r);
        }
        static $() {
          return ["StartGrindPlanningToolCall|1 args #0|2 result #1", Vt, Xt];
        }
      }
      var rr = s("../proto/dist/generated/agent/v1/web_fetch_tool_pb.js"),
        sr = s("../proto/dist/generated/agent/v1/report_bugfix_results_tool_pb.js"),
        er = s("../proto/dist/generated/agent/v1/ai_attribution_tool_pb.js"),
        nr = s("../proto/dist/generated/agent/v1/pr_management_tool_pb.js"),
        ir = s("../proto/dist/generated/agent/v1/mcp_auth_tool_pb.js");
      class or extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class ar extends or {
        constructor(t) {
          (super(), (this.taskId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ar().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ar().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ar().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ar, t, r);
        }
        static $() {
          return ["AwaitArgs|1 task_id 9|2 block_until_ms 13?|3 regex 9?"];
        }
      }
      class ur extends or {
        constructor(t) {
          (super(),
            (this.taskId = ""),
            (this.runtimeMs = n.M.zero),
            (this.outputFilePath = ""),
            (this.outputLength = n.M.zero),
            (this.regexRequested = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ur().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ur().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ur().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ur, t, r);
        }
        static $() {
          return [
            "AwaitTaskComplete|1 task_id 9|2 runtime_ms 4|3 output_file_path 9|4 output_length 4|5 regex_requested 8|6 regex_match 9?|7 exit_code 17?|8 wake_reason 9?",
          ];
        }
      }
      class cr extends or {
        constructor(t) {
          (super(),
            (this.taskId = ""),
            (this.runtimeMs = n.M.zero),
            (this.outputFilePath = ""),
            (this.outputLength = n.M.zero),
            (this.regexRequested = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new cr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new cr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new cr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(cr, t, r);
        }
        static $() {
          return [
            "AwaitTaskStillRunning|1 task_id 9|2 runtime_ms 4|3 output_file_path 9|4 output_length 4|5 regex_requested 8|6 regex_match 9?|7 wake_reason 9?",
          ];
        }
      }
      class lr extends or {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new lr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new lr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new lr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(lr, t, r);
        }
        static $() {
          return ["AwaitError|1 error 9"];
        }
      }
      class mr extends or {
        constructor(t) {
          (super(), (this.awaitResult = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new mr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new mr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new mr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(mr, t, r);
        }
        static $() {
          return ["AwaitSuccess|1 complete #0 await_result|2 still_running #1 await_result", ur, cr];
        }
      }
      class fr extends or {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new fr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new fr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new fr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(fr, t, r);
        }
        static $() {
          return [
            "AwaitResult|1 complete #0 result|2 still_running #1 result|3 error #2 result|4 success #3 result",
            ur,
            cr,
            lr,
            mr,
          ];
        }
      }
      class dr extends or {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new dr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new dr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new dr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(dr, t, r);
        }
        static $() {
          return ["AwaitToolCall|1 args #0|2 result #1", ar, fr];
        }
      }
      class hr extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class _r extends hr {
        constructor(t) {
          (super(), (this.filePath = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _r().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _r().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _r().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_r, t, r);
        }
        static $() {
          return ["BlameByFilePathArgs|1 file_path 9|2 start_line 5?|3 end_line 5?"];
        }
      }
      class gr extends hr {
        constructor(t) {
          (super(), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new gr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new gr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new gr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(gr, t, r);
        }
        static $() {
          return ["BlameByFilePathSuccess|1 content 9"];
        }
      }
      class pr extends hr {
        constructor(t) {
          (super(), (this.errorMessage = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new pr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new pr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new pr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(pr, t, r);
        }
        static $() {
          return ["BlameByFilePathError|1 error_message 9"];
        }
      }
      class Jr extends hr {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Jr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Jr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Jr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Jr, t, r);
        }
        static $() {
          return ["BlameByFilePathResult|1 success #0 result|2 error #1 result", gr, pr];
        }
      }
      class wr extends hr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new wr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new wr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new wr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(wr, t, r);
        }
        static $() {
          return ["BlameByFilePathToolCall|1 args #0|2 result #1", _r, Jr];
        }
      }
      class Cr extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Sr extends Cr {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Sr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Sr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Sr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Sr, t, r);
        }
        static $() {
          return ["GetMcpToolsArgs|1 server 9?|2 tool_name 9?|3 pattern 9?|4 tool_call_id 9"];
        }
      }
      class yr extends Cr {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new yr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new yr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new yr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(yr, t, r);
        }
        static $() {
          return ["GetMcpToolsAgentResult|1 success #0 result|2 error #1 result", Br, qr];
        }
      }
      class Br extends Cr {
        constructor(t) {
          (super(), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Br().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Br().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Br().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Br, t, r);
        }
        static $() {
          return ["GetMcpToolsSuccess|1 content 9|2 output_file_path 9?"];
        }
      }
      class qr extends Cr {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qr, t, r);
        }
        static $() {
          return ["GetMcpToolsError|1 error 9"];
        }
      }
      class br extends Cr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new br().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new br().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new br().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(br, t, r);
        }
        static $() {
          return ["GetMcpToolsToolCall|1 args #0|2 result #1", Sr, yr];
        }
      }
      class xr extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Pr extends xr {
        constructor(t) {
          (super(),
            (this.title = ""),
            (this.file = ""),
            (this.startLine = 0),
            (this.endLine = 0),
            (this.description = ""),
            (this.severity = ""),
            (this.category = ""),
            (this.rationale = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Pr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Pr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Pr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Pr, t, r);
        }
        static $() {
          return [
            "ReportBugArgs|1 title 9|2 file 9|3 start_line 5|4 end_line 5|5 description 9|6 severity 9|7 category 9|8 rationale 9",
          ];
        }
      }
      class vr extends xr {
        constructor(t) {
          (super(), (this.output = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new vr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new vr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new vr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(vr, t, r);
        }
        static $() {
          return ["ReportBugSuccess|1 output 9"];
        }
      }
      class $r extends xr {
        constructor(t) {
          (super(), (this.errorMessage = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $r().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $r().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $r().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($r, t, r);
        }
        static $() {
          return ["ReportBugError|1 error_message 9"];
        }
      }
      class Er extends xr {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Er().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Er().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Er().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Er, t, r);
        }
        static $() {
          return ["ReportBugResult|1 success #0 result|2 error #1 result", vr, $r];
        }
      }
      class Ir extends xr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ir().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ir().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ir().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ir, t, r);
        }
        static $() {
          return ["ReportBugToolCall|1 args #0|2 result #1", Pr, Er];
        }
      }
      class Tr extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class kr extends Tr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new kr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new kr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new kr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(kr, t, r);
        }
        static $() {
          return ["CommunicateUpdateArgs|1 current_step 9?|3 final_summary 9?|4 completed_subtitle 9?"];
        }
      }
      class Rr extends Tr {
        constructor(t) {
          (super(), (this.currentStep = ""), (this.messageIndex = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Rr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Rr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Rr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Rr, t, r);
        }
        static $() {
          return ["CommunicateUpdateSuccess|1 current_step 9|3 message_index 13"];
        }
      }
      class Ar extends Tr {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ar().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ar().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ar().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ar, t, r);
        }
        static $() {
          return ["CommunicateUpdateError|1 error 9"];
        }
      }
      class Ur extends Tr {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ur().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ur().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ur().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ur, t, r);
        }
        static $() {
          return ["CommunicateUpdateResult|1 success #0 result|2 error #1 result", Rr, Ar];
        }
      }
      class Dr extends Tr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Dr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Dr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Dr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Dr, t, r);
        }
        static $() {
          return ["CommunicateUpdateToolCall|1 args #0|2 result #1", kr, Ur];
        }
      }
      class Nr extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Mr extends Nr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Mr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Mr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Mr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Mr, t, r);
        }
        static $() {
          return ["SendFinalSummaryArgs|1 final_summary 9?"];
        }
      }
      class Lr extends Nr {
        constructor(t) {
          (super(), (this.finalSummary = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Lr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Lr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Lr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Lr, t, r);
        }
        static $() {
          return ["SendFinalSummarySuccess|1 final_summary 9"];
        }
      }
      class jr extends Nr {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new jr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new jr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new jr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(jr, t, r);
        }
        static $() {
          return ["SendFinalSummaryError|1 error 9"];
        }
      }
      class Fr extends Nr {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Fr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Fr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Fr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Fr, t, r);
        }
        static $() {
          return ["SendFinalSummaryResult|1 success #0 result|2 error #1 result", Lr, jr];
        }
      }
      class Or extends Nr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Or().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Or().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Or().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Or, t, r);
        }
        static $() {
          return ["SendFinalSummaryToolCall|1 args #0|2 result #1", Mr, Fr];
        }
      }
      var Gr = s("../proto/dist/generated/agent/v1/replace_env_tool_pb.js");
      class Hr extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Qr extends Hr {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.prUrl = ""),
            (this.addLabels = []),
            (this.removeLabels = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Qr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Qr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Qr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Qr, t, r);
        }
        static $() {
          return ["EditPrLabelsArgs|1 tool_call_id 9|2 pr_url 9|4 add_labels 9*|5 remove_labels 9*"];
        }
      }
      class Wr extends Hr {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Wr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Wr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Wr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Wr, t, r);
        }
        static $() {
          return ["EditPrLabelsResult|1 success #0 result|2 error #1 result", zr, Kr];
        }
      }
      class zr extends Hr {
        constructor(t) {
          (super(),
            (this.prUrl = ""),
            (this.prNumber = 0),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new zr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new zr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new zr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(zr, t, r);
        }
        static $() {
          return ["EditPrLabelsSuccess|1 pr_url 9|2 pr_number 5|3 message 9"];
        }
      }
      class Kr extends Hr {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Kr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Kr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Kr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Kr, t, r);
        }
        static $() {
          return ["EditPrLabelsError|1 error 9"];
        }
      }
      class Vr extends Hr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Vr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Vr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Vr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Vr, t, r);
        }
        static $() {
          return ["EditPrLabelsToolCall|1 args #0|2 result #1", Qr, Wr];
        }
      }
      class Xr extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Yr extends Xr {
        constructor(t) {
          (super(), (this.checkName = ""), (this.tldr = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Yr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Yr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Yr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Yr, t, r);
        }
        static $() {
          return [
            "RecordCiInvestigationFinding|1 check_name 9|2 details_url 9?|3 tldr 9|4 root_cause 9?|5 failing_signal 9?|6 suggested_next_step 9?|7 diff_relation 9?|8 diff_relation_evidence 9?|9 flake_assessment 9?|10 flake_evidence 9?|11 rerun_available 8?|12 rerun_evidence 9?|13 recommended_action 9?|14 recommended_action_evidence 9?|15 confidence 9?",
          ];
        }
      }
      class Zr extends Xr {
        constructor(t) {
          (super(),
            (this.summary = ""),
            (this.themes = []),
            (this.checkKeys = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Zr().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Zr().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Zr().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Zr, t, r);
        }
        static $() {
          return [
            "RecordCiInvestigationOverall|1 summary 9|2 themes 9*|3 recommended_action 9?|4 recommended_action_evidence 9?|5 check_keys 9*",
          ];
        }
      }
      class ts extends Xr {
        constructor(t) {
          (super(), (this.findings = []), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ts().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ts().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ts().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ts, t, r);
        }
        static $() {
          return [
            "RecordCiInvestigationFindingsArgs|1 findings #0*|2 overall #1?|3 tool_call_id 9",
            Yr,
            Zr,
          ];
        }
      }
      class rs extends Xr {
        constructor(t) {
          (super(), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new rs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new rs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new rs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(rs, t, r);
        }
        static $() {
          return ["RecordCiInvestigationFindingsSuccess|1 message 9"];
        }
      }
      class ss extends Xr {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ss().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ss().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ss().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ss, t, r);
        }
        static $() {
          return ["RecordCiInvestigationFindingsError|1 error 9"];
        }
      }
      class es extends Xr {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new es().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new es().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new es().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(es, t, r);
        }
        static $() {
          return ["RecordCiInvestigationFindingsResult|1 success #0 result|2 error #1 result", rs, ss];
        }
      }
      class ns extends Xr {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ns().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ns().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ns().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ns, t, r);
        }
        static $() {
          return ["RecordCiInvestigationFindingsToolCall|1 args #0|2 result #1", ts, es];
        }
      }
      const is = "agent.v1.";
      class os extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return is;
        }
      }
      var as = (0, a.QT)(
        e.C,
        is,
        "SendMessageReplyState",
        [
          [0, "UNSPECIFIED"],
          [1, "ANSWERED"],
          [2, "SKIPPED"],
        ],
        1,
      );
      class us extends os {
        constructor(t) {
          (super(), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new us().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new us().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new us().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(us, t, r);
        }
        static $() {
          return ["SendMessageText|1 content 9"];
        }
      }
      class cs extends os {
        constructor(t) {
          (super(), (this.url = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new cs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new cs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new cs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(cs, t, r);
        }
        static $() {
          return ["SendMessageAttachment|1 url 9|2 alt 9?"];
        }
      }
      class ls extends os {
        constructor(t) {
          (super(),
            (this.message = { case: void 0 }),
            (this.questions = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ls().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ls().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ls().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ls, t, r);
        }
        static $() {
          return [
            "SendMessageArgs|1 text #0 message|2 attachment #1 message|3 reply_to 9?|4 replace_previous_message 8?|6 questions #2*|8 edits_message_id 9?",
            us,
            cs,
            fs,
          ];
        }
      }
      class ms extends os {
        constructor(t) {
          (super(), (this.timestamp = n.M.zero), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ms().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ms().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ms().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ms, t, r);
        }
        static $() {
          return ["SendMessageEditedMessage|1 args #0|2 timestamp 4", ls];
        }
      }
      class fs extends os {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.prompt = ""),
            (this.kind = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new fs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new fs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new fs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(fs, t, r);
        }
        static $() {
          return ["SendMessageQuestion|1 id 9|2 prompt 9|3 choice #0 kind|4 task_key 9?", ds];
        }
      }
      class ds extends os {
        constructor(t) {
          (super(),
            (this.options = []),
            (this.multiple = !1),
            (this.allowCustom = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ds().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ds().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ds().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ds, t, r);
        }
        static $() {
          return ["SendMessageChoiceQuestion|1 options #0*|2 multiple 8|3 allow_custom 8", hs];
        }
      }
      class hs extends os {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.label = ""),
            (this.recommended = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new hs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new hs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new hs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(hs, t, r);
        }
        static $() {
          return [
            "SendMessageQuestionOption|1 id 9|2 label 9|3 description 9?|4 recommended 8|5 image 9?",
          ];
        }
      }
      class _s extends os {
        constructor(t) {
          (super(),
            (this.questionId = ""),
            (this.value = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _s().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _s().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _s().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_s, t, r);
        }
        static $() {
          return ["SendMessageAnswer|1 question_id 9|2 choice #0 value", gs];
        }
      }
      class gs extends os {
        constructor(t) {
          (super(), (this.selectedOptionIds = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new gs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new gs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new gs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(gs, t, r);
        }
        static $() {
          return ["SendMessageChoiceAnswer|1 selected_option_ids 9*|2 other_text 9?"];
        }
      }
      class ps extends os {
        constructor(t) {
          (super(), (this.state = as.UNSPECIFIED), (this.answers = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ps().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ps().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ps().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ps, t, r);
        }
        static $() {
          return ["SendMessageReply|1 state #0|2 answers #1*", as, _s];
        }
      }
      class Js extends os {
        constructor(t) {
          (super(), (this.timestamp = n.M.zero), (this.messageId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Js().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Js().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Js().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Js, t, r);
        }
        static $() {
          return [
            "SendMessageSuccess|1 timestamp 4|2 message_id 9|3 thread_id 9?|5 edited_message #0?|6 reply_to_unknown 8?",
            ms,
          ];
        }
      }
      class ws extends os {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ws().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ws().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ws().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ws, t, r);
        }
        static $() {
          return ["SendMessageError|1 error 9"];
        }
      }
      class Cs extends os {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Cs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Cs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Cs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Cs, t, r);
        }
        static $() {
          return ["SendMessageResult|1 success #0 result|2 error #1 result", Js, ws];
        }
      }
      class Ss extends os {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ss().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ss().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ss().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ss, t, r);
        }
        static $() {
          return ["SendMessageToolCall|1 args #0|2 result #1", ls, Cs];
        }
      }
      class ys extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Bs extends ys {
        constructor(t) {
          (super(),
            (this.bcIds = []),
            (this.sources = []),
            (this.statuses = []),
            (this.includeTeamWide = !1),
            (this.includeArchived = !1),
            (this.includeTranscript = !1),
            (this.activeSince = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Bs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Bs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Bs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Bs, t, r);
        }
        static $() {
          return [
            "FetchCloudAgentDataArgs|4 bc_ids 9*|6 sources 9*|7 statuses 9*|8 include_team_wide 8|9 include_archived 8|10 limit 5?|12 include_transcript 8|13 active_since 9",
          ];
        }
      }
      class qs extends ys {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qs, t, r);
        }
        static $() {
          return ["FetchCloudAgentDataResult|1 success #0 result|2 error #1 result", bs, xs];
        }
      }
      class bs extends ys {
        constructor(t) {
          (super(),
            (this.summary = ""),
            (this.agentCount = 0),
            (this.writtenPaths = []),
            (this.unavailableBcIds = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new bs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new bs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new bs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(bs, t, r);
        }
        static $() {
          return [
            "FetchCloudAgentDataSuccess|1 summary 9|2 agent_count 5|3 written_paths 9*|4 unavailable_bc_ids 9*",
          ];
        }
      }
      class xs extends ys {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xs, t, r);
        }
        static $() {
          return ["FetchCloudAgentDataError|1 error 9"];
        }
      }
      class Ps extends ys {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ps().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ps().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ps().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ps, t, r);
        }
        static $() {
          return ["FetchCloudAgentDataToolCall|1 args #0|2 result #1", Bs, qs];
        }
      }
      class vs extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class $s extends vs {
        constructor(t) {
          (super(), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $s().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $s().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $s().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($s, t, r);
        }
        static $() {
          return ["SendToUserArgs|1 message 9"];
        }
      }
      class Es extends vs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Es().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Es().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Es().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Es, t, r);
        }
        static $() {
          return ["SendToUserSuccess"];
        }
      }
      class Is extends vs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Is().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Is().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Is().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Is, t, r);
        }
        static $() {
          return ["SendToUserError|1 error 9"];
        }
      }
      class Ts extends vs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ts().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ts().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ts().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ts, t, r);
        }
        static $() {
          return ["SendToUserResult|1 success #0 result|2 error #1 result", Es, Is];
        }
      }
      class ks extends vs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ks().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ks().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ks().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ks, t, r);
        }
        static $() {
          return ["SendToUserToolCall|1 args #0|2 result #1", $s, Ts];
        }
      }
      var Rs = s("../proto/dist/generated/agent/v1/connect_scm_tool_pb.js"),
        As = s("../proto/dist/generated/agent/v1/conversation_search_exec_pb.js");
      class Us extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class Ds extends Us {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ds().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ds().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ds().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ds, t, r);
        }
        static $() {
          return ["SearchConversationsToolCall|1 args #0|2 result #1", As.$m, As.pT];
        }
      }
      const Ns = "agent.v1.";
      class Ms extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return Ns;
        }
      }
      var Ls = (0, a.QT)(
        e.C,
        Ns,
        "GoalStatus",
        [
          [0, "UNSPECIFIED"],
          [1, "ACTIVE"],
          [2, "PAUSED"],
          [3, "COMPLETE"],
          [4, "CLEARED"],
        ],
        1,
      );
      class js extends Ms {
        constructor(t) {
          (super(), (this.objective = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new js().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new js().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new js().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(js, t, r);
        }
        static $() {
          return ["CreateGoalArgs|1 objective 9"];
        }
      }
      class Fs extends Ms {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Fs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Fs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Fs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Fs, t, r);
        }
        static $() {
          return ["CreateGoalSuccess"];
        }
      }
      class Os extends Ms {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Os().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Os().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Os().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Os, t, r);
        }
        static $() {
          return ["GoalError|1 error 9"];
        }
      }
      class Gs extends Ms {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Gs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Gs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Gs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Gs, t, r);
        }
        static $() {
          return ["CreateGoalResult|1 success #0 result|2 error #1 result", Fs, Os];
        }
      }
      class Hs extends Ms {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Hs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Hs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Hs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Hs, t, r);
        }
        static $() {
          return ["CreateGoalToolCall|1 args #0|2 result #1", js, Gs];
        }
      }
      class Qs extends Ms {
        constructor(t) {
          (super(), (this.status = Ls.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Qs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Qs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Qs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Qs, t, r);
        }
        static $() {
          return ["UpdateGoalArgs|1 status #0", Ls];
        }
      }
      class Ws extends Ms {
        constructor(t) {
          (super(), (this.status = Ls.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ws().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ws().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ws().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ws, t, r);
        }
        static $() {
          return ["UpdateGoalSuccess|1 status #0", Ls];
        }
      }
      class zs extends Ms {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new zs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new zs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new zs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(zs, t, r);
        }
        static $() {
          return ["UpdateGoalResult|1 success #0 result|2 error #1 result", Ws, Os];
        }
      }
      class Ks extends Ms {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ks().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ks().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ks().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ks, t, r);
        }
        static $() {
          return ["UpdateGoalToolCall|1 args #0|2 result #1", Qs, zs];
        }
      }
      const Vs = "agent.v1.";
      class Xs extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return Vs;
        }
      }
      var Ys = (0, a.QT)(
        e.C,
        Vs,
        "CreateAgentPlacementApprovalState",
        [
          [0, "UNSPECIFIED"],
          [1, "REQUIRED"],
          [2, "DENIED"],
        ],
        1,
      );
      class Zs extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.agentIds = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Zs().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Zs().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Zs().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Zs, t, r);
        }
        static $() {
          return ["GetAgentStatusArgs|1 tool_call_id 9|2 agent_ids 9*"];
        }
      }
      class te extends Xs {
        constructor(t) {
          (super(),
            (this.bcId = ""),
            (this.name = ""),
            (this.lifecycle = ""),
            (this.turnInFlight = !1),
            (this.lastTerminalTurnStatus = ""),
            (this.prUrl = ""),
            (this.lastActivityAtMs = n.M.zero),
            (this.prs = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new te().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new te().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new te().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(te, t, r);
        }
        static $() {
          return [
            "GetAgentStatusWorker|1 bc_id 9|2 name 9|3 lifecycle 9|4 turn_in_flight 8|5 last_terminal_turn_status 9|6 pr_url 9|7 last_activity_at_ms 4|8 prs #0*",
            re,
          ];
        }
      }
      class re extends Xs {
        constructor(t) {
          (super(), (this.url = ""), (this.state = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new re().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new re().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new re().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(re, t, r);
        }
        static $() {
          return ["GetAgentStatusPr|1 url 9|2 state 9"];
        }
      }
      class se extends Xs {
        constructor(t) {
          (super(), (this.workers = []), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new se().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new se().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new se().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(se, t, r);
        }
        static $() {
          return ["GetAgentStatusSuccess|1 workers #0*|2 message 9", te];
        }
      }
      class ee extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ee().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ee().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ee().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ee, t, r);
        }
        static $() {
          return ["GetAgentStatusError|1 error 9"];
        }
      }
      class ne extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ne().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ne().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ne().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ne, t, r);
        }
        static $() {
          return ["GetAgentStatusResult|1 success #0 result|2 error #1 result", se, ee];
        }
      }
      class ie extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ie().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ie().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ie().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ie, t, r);
        }
        static $() {
          return ["GetAgentStatusToolCall|1 args #0|2 result #1", Zs, ne];
        }
      }
      class oe extends Xs {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.agentId = ""),
            (this.message = ""),
            (this.delivery = ""),
            (this.title = ""),
            (this.trackedTaskKeys = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new oe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new oe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new oe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(oe, t, r);
        }
        static $() {
          return [
            "SendToAgentArgs|1 tool_call_id 9|2 agent_id 9|3 message 9|4 delivery 9|5 title 9|6 model 9?|7 tracked_task_keys 9*",
          ];
        }
      }
      class ae extends Xs {
        constructor(t) {
          (super(),
            (this.workerBcId = ""),
            (this.deliveredAs = ""),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ae().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ae().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ae().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ae, t, r);
        }
        static $() {
          return [
            "SendToAgentSuccess|1 worker_bc_id 9|2 delivered_as 9|3 message 9|4 recipient #0?",
            ue,
          ];
        }
      }
      class ue extends Xs {
        constructor(t) {
          (super(),
            (this.kind = ce.UNSPECIFIED),
            (this.id = ""),
            (this.displayName = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ue().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ue().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ue().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ue, t, r);
        }
        static $() {
          return ["SendToAgentRecipient|1 kind #0|2 id 9|3 display_name 9", ce];
        }
      }
      var ce = (0, a.QT)(
        e.C,
        Vs,
        "SendToAgentRecipient.Kind",
        [
          [0, "UNSPECIFIED"],
          [1, "MAIN_BOT"],
          [2, "PROJECT_SESSION"],
        ],
        1,
      );
      class le extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new le().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new le().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new le().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(le, t, r);
        }
        static $() {
          return ["SendToAgentError|1 error 9"];
        }
      }
      class me extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new me().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new me().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new me().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(me, t, r);
        }
        static $() {
          return ["SendToAgentResult|1 success #0 result|2 error #1 result", ae, le];
        }
      }
      class fe extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new fe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new fe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new fe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(fe, t, r);
        }
        static $() {
          return ["SendToAgentToolCall|1 args #0|2 result #1", oe, me];
        }
      }
      class de extends Xs {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.agentId = ""),
            (this.mode = ""),
            (this.maxTurns = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new de().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new de().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new de().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(de, t, r);
        }
        static $() {
          return ["ReadAgentTranscriptArgs|1 tool_call_id 9|2 agent_id 9|3 mode 9|4 max_turns 13"];
        }
      }
      class he extends Xs {
        constructor(t) {
          (super(), (this.transcript = ""), (this.truncated = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new he().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new he().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new he().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(he, t, r);
        }
        static $() {
          return ["ReadAgentTranscriptSuccess|1 transcript 9|2 truncated 8"];
        }
      }
      class _e extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _e().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _e().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _e().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_e, t, r);
        }
        static $() {
          return ["ReadAgentTranscriptError|1 error 9"];
        }
      }
      class ge extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ge().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ge().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ge().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ge, t, r);
        }
        static $() {
          return ["ReadAgentTranscriptResult|1 success #0 result|2 error #1 result", he, _e];
        }
      }
      class pe extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new pe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new pe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new pe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(pe, t, r);
        }
        static $() {
          return ["ReadAgentTranscriptToolCall|1 args #0|2 result #1", de, ge];
        }
      }
      class Je extends Xs {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.prompt = ""),
            (this.labels = {}),
            (this.trackedTaskKeys = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Je().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Je().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Je().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Je, t, r);
        }
        static $() {
          return [
            "CreateAgentArgs|1 tool_call_id 9|2 prompt 9|3 name 9?|4 model 9?|5 base_branch 9?|6 machine_type 9?|7 worker_id 9?|8 pool 9?|9 labels 9,9|10 environment_build_id 9?|11 environment_id 9?|12 repo_url 9?|13 tracked_task_keys 9*|14 fork_from 9?|15 fork_turns 13?|16 new_tracked_task #0?",
            mn,
          ];
        }
      }
      class we extends Xs {
        constructor(t) {
          (super(), (this.agentId = ""), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new we().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new we().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new we().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(we, t, r);
        }
        static $() {
          return ["CreateAgentSuccess|1 agent_id 9|2 message 9|3 tracked_task_created #0?", dn];
        }
      }
      class Ce extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ce().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ce().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ce().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ce, t, r);
        }
        static $() {
          return ["CreateAgentError|1 error 9|2 placement_approval_state #0?", Ys];
        }
      }
      class Se extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Se().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Se().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Se().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Se, t, r);
        }
        static $() {
          return ["CreateAgentResult|1 success #0 result|2 error #1 result", we, Ce];
        }
      }
      class ye extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ye().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ye().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ye().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ye, t, r);
        }
        static $() {
          return ["CreateAgentToolCall|1 args #0|2 result #1", Je, Se];
        }
      }
      class Be extends Xs {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.prompt = ""),
            (this.labels = {}),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Be().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Be().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Be().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Be, t, r);
        }
        static $() {
          return [
            "CreateProjectArgs|1 tool_call_id 9|2 prompt 9|3 name 9?|4 model 9?|5 base_branch 9?|6 machine_type 9?|7 worker_id 9?|8 pool 9?|9 labels 9,9|10 environment_build_id 9?|11 environment_id 9?|12 repo_url 9?",
          ];
        }
      }
      class qe extends Xs {
        constructor(t) {
          (super(), (this.agentId = ""), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qe, t, r);
        }
        static $() {
          return ["CreateProjectSuccess|1 agent_id 9|2 message 9"];
        }
      }
      class be extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new be().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new be().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new be().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(be, t, r);
        }
        static $() {
          return ["CreateProjectError|1 error 9|2 placement_approval_state #0?", Ys];
        }
      }
      class xe extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xe, t, r);
        }
        static $() {
          return ["CreateProjectResult|1 success #0 result|2 error #1 result", qe, be];
        }
      }
      class Pe extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Pe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Pe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Pe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Pe, t, r);
        }
        static $() {
          return ["CreateProjectToolCall|1 args #0|2 result #1", Be, xe];
        }
      }
      class ve extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.agentId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ve().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ve().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ve().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ve, t, r);
        }
        static $() {
          return ["StartProjectUpdatesArgs|1 tool_call_id 9|2 agent_id 9"];
        }
      }
      class $e extends Xs {
        constructor(t) {
          (super(),
            (this.agentId = ""),
            (this.untilMs = n.M.zero),
            (this.wasOn = !1),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $e().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $e().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $e().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($e, t, r);
        }
        static $() {
          return ["StartProjectUpdatesSuccess|1 agent_id 9|2 until_ms 3|3 was_on 8|4 message 9"];
        }
      }
      class Ee extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ee().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ee().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ee().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ee, t, r);
        }
        static $() {
          return ["StartProjectUpdatesError|1 error 9"];
        }
      }
      class Ie extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ie().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ie().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ie().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ie, t, r);
        }
        static $() {
          return ["StartProjectUpdatesResult|1 success #0 result|2 error #1 result", $e, Ee];
        }
      }
      class Te extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Te().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Te().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Te().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Te, t, r);
        }
        static $() {
          return ["StartProjectUpdatesToolCall|1 args #0|2 result #1", ve, Ie];
        }
      }
      class ke extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.agentId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ke().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ke().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ke().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ke, t, r);
        }
        static $() {
          return ["StopProjectUpdatesArgs|1 tool_call_id 9|2 agent_id 9"];
        }
      }
      class Re extends Xs {
        constructor(t) {
          (super(),
            (this.agentId = ""),
            (this.wasOn = !1),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Re().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Re().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Re().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Re, t, r);
        }
        static $() {
          return ["StopProjectUpdatesSuccess|1 agent_id 9|2 was_on 8|3 message 9"];
        }
      }
      class Ae extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ae().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ae().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ae().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ae, t, r);
        }
        static $() {
          return ["StopProjectUpdatesError|1 error 9"];
        }
      }
      class Ue extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ue().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ue().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ue().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ue, t, r);
        }
        static $() {
          return ["StopProjectUpdatesResult|1 success #0 result|2 error #1 result", Re, Ae];
        }
      }
      class De extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new De().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new De().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new De().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(De, t, r);
        }
        static $() {
          return ["StopProjectUpdatesToolCall|1 args #0|2 result #1", ke, Ue];
        }
      }
      class Ne extends Xs {
        constructor(t) {
          (super(), (this.kind = ""), (this.id = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ne().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ne().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ne().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ne, t, r);
        }
        static $() {
          return ["ManageAccessTarget|1 kind 9|2 id 9"];
        }
      }
      class Me extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.action = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Me().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Me().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Me().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Me, t, r);
        }
        static $() {
          return ["ManageAccessArgs|1 tool_call_id 9|2 action 9|3 target #0?", Ne];
        }
      }
      class Le extends Xs {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.grantedBy = ""),
            (this.grantedAtMs = n.M.zero),
            (this.scope = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Le().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Le().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Le().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Le, t, r);
        }
        static $() {
          return [
            "ManageAccessGrant|1 target #0|2 name 9|3 granted_by 9|4 granted_at_ms 4|5 scope 9",
            Ne,
          ];
        }
      }
      class je extends Xs {
        constructor(t) {
          (super(),
            (this.decision = ""),
            (this.grants = []),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new je().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new je().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new je().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(je, t, r);
        }
        static $() {
          return ["ManageAccessSuccess|1 decision 9|2 grants #0*|3 message 9", Le];
        }
      }
      class Fe extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Fe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Fe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Fe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Fe, t, r);
        }
        static $() {
          return ["ManageAccessError|1 error 9"];
        }
      }
      class Oe extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Oe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Oe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Oe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Oe, t, r);
        }
        static $() {
          return ["ManageAccessResult|1 success #0 result|2 error #1 result", je, Fe];
        }
      }
      class Ge extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ge().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ge().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ge().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ge, t, r);
        }
        static $() {
          return ["ManageAccessToolCall|1 args #0|2 result #1", Me, Oe];
        }
      }
      class He extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.agentId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new He().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new He().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new He().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(He, t, r);
        }
        static $() {
          return ["StopAgentArgs|1 tool_call_id 9|2 agent_id 9"];
        }
      }
      class Qe extends Xs {
        constructor(t) {
          (super(), (this.workerBcId = ""), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Qe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Qe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Qe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Qe, t, r);
        }
        static $() {
          return ["StopAgentSuccess|1 worker_bc_id 9|2 message 9"];
        }
      }
      class We extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new We().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new We().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new We().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(We, t, r);
        }
        static $() {
          return ["StopAgentError|1 error 9"];
        }
      }
      class ze extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ze().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ze().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ze().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ze, t, r);
        }
        static $() {
          return ["StopAgentResult|1 success #0 result|2 error #1 result", Qe, We];
        }
      }
      class Ke extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ke().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ke().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ke().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ke, t, r);
        }
        static $() {
          return ["StopAgentToolCall|1 args #0|2 result #1", He, ze];
        }
      }
      class Ve extends Xs {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ve().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ve().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ve().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ve, t, r);
        }
        static $() {
          return ["TrackedTaskDocumentInput|1 path 9|2 label 9?"];
        }
      }
      class Xe extends Xs {
        constructor(t) {
          (super(), (this.url = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Xe().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Xe().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Xe().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Xe, t, r);
        }
        static $() {
          return ["TrackedTaskUrlInput|1 url 9|2 label 9?"];
        }
      }
      class Ye extends Xs {
        constructor(t) {
          (super(), (this.target = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ye().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ye().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ye().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ye, t, r);
        }
        static $() {
          return [
            "TrackedTaskLinkInput|1 agent_id 9 target|2 pr_url 9 target|3 document #0 target|4 url #1 target",
            Ve,
            Xe,
          ];
        }
      }
      class Ze extends Xs {
        constructor(t) {
          (super(),
            (this.url = ""),
            (this.openedByAgentId = ""),
            (this.countsForCompletion = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ze().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ze().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ze().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ze, t, r);
        }
        static $() {
          return ["TrackedTaskPrLinkView|1 url 9|2 opened_by_agent_id 9|3 counts_for_completion 8"];
        }
      }
      class tn extends Xs {
        constructor(t) {
          (super(), (this.target = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new tn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new tn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new tn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(tn, t, r);
        }
        static $() {
          return [
            "TrackedTaskLinkView|1 agent_id 9 target|2 pr #0 target|3 document #1 target|4 url #2 target",
            Ze,
            Ve,
            Xe,
          ];
        }
      }
      class rn extends Xs {
        constructor(t) {
          (super(),
            (this.key = ""),
            (this.title = ""),
            (this.statusId = ""),
            (this.statusLabel = ""),
            (this.owner = ""),
            (this.parentKey = ""),
            (this.links = []),
            (this.updatedAtMs = n.M.zero),
            (this.ownerSessionId = ""),
            (this.version = n.M.zero),
            (this.tag = ""),
            (this.internalNotes = ""),
            (this.tags = []),
            (this.externalNotes = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new rn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new rn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new rn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(rn, t, r);
        }
        static $() {
          return [
            "TrackedTaskView|1 key 9|2 title 9|3 status_id 9|4 status_label 9|5 owner 9|6 parent_key 9|7 links #0*|8 updated_at_ms 4|9 owner_session_id 9|10 version 4|11 tag 9|12 internal_notes 9|13 tags 9*|14 external_notes 9",
            tn,
          ];
        }
      }
      class sn extends Xs {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.label = ""),
            (this.category = ""),
            (this.taskCount = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new sn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new sn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new sn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(sn, t, r);
        }
        static $() {
          return [
            "TrackedTaskStatusView|1 id 9|2 label 9|3 category 9|4 task_count 13|5 description 9?",
          ];
        }
      }
      class en extends Xs {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.label = ""),
            (this.color = ""),
            (this.taskCount = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new en().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new en().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new en().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(en, t, r);
        }
        static $() {
          return ["TrackedTaskTagView|1 id 9|2 label 9|3 color 9|4 task_count 13"];
        }
      }
      class nn extends Xs {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.sessionId = ""),
            (this.isYou = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new nn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new nn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new nn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(nn, t, r);
        }
        static $() {
          return ["TrackedTaskMemberView|1 name 9|2 session_id 9|3 is_you 8"];
        }
      }
      class on extends Xs {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.keys = []),
            (this.statusCategories = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new on().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new on().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new on().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(on, t, r);
        }
        static $() {
          return [
            "ListTrackedTasksArgs|1 tool_call_id 9|2 keys 9*|3 status_categories 9*|4 owner 9?|5 linked_agent_id 9?|6 cursor 9?|7 include_description 8?",
          ];
        }
      }
      class an extends Xs {
        constructor(t) {
          (super(),
            (this.tasks = []),
            (this.statuses = []),
            (this.members = []),
            (this.olderClosedCount = 0),
            (this.truncated = !1),
            (this.matchingCount = 0),
            (this.message = ""),
            (this.tags = []),
            (this.nextCursor = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new an().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new an().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new an().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(an, t, r);
        }
        static $() {
          return [
            "ListTrackedTasksSuccess|1 tasks #0*|2 statuses #1*|3 members #2*|4 older_closed_count 13|5 truncated 8|6 matching_count 13|7 message 9|8 tags #3*|9 next_cursor 9",
            rn,
            sn,
            nn,
            en,
          ];
        }
      }
      class un extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new un().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new un().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new un().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(un, t, r);
        }
        static $() {
          return ["ListTrackedTasksError|1 error 9"];
        }
      }
      class cn extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new cn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new cn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new cn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(cn, t, r);
        }
        static $() {
          return ["ListTrackedTasksResult|1 success #0 result|2 error #1 result", an, un];
        }
      }
      class ln extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ln().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ln().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ln().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ln, t, r);
        }
        static $() {
          return ["ListTrackedTasksToolCall|1 args #0|2 result #1", on, cn];
        }
      }
      class mn extends Xs {
        constructor(t) {
          (super(),
            (this.title = ""),
            (this.links = []),
            (this.tags = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new mn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new mn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new mn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(mn, t, r);
        }
        static $() {
          return [
            "NewTrackedTask|1 client_ref 9?|2 title 9|3 status 9?|4 owner 9?|5 parent 9?|6 links #0*|7 tag 9?|8 internal_notes 9?|9 tags 9*|10 description 9?|11 external_notes 9?",
            Ye,
          ];
        }
      }
      class fn extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.tasks = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new fn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new fn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new fn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(fn, t, r);
        }
        static $() {
          return ["CreateTrackedTasksArgs|1 tool_call_id 9|2 tasks #0*", mn];
        }
      }
      class dn extends Xs {
        constructor(t) {
          (super(),
            (this.clientRef = ""),
            (this.key = ""),
            (this.version = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new dn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new dn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new dn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(dn, t, r);
        }
        static $() {
          return ["TrackedTaskCreated|1 client_ref 9|2 key 9|3 version 4"];
        }
      }
      class hn extends Xs {
        constructor(t) {
          (super(), (this.created = []), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new hn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new hn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new hn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(hn, t, r);
        }
        static $() {
          return ["CreateTrackedTasksSuccess|1 created #0*|2 message 9", dn];
        }
      }
      class _n extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _n().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _n().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _n().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_n, t, r);
        }
        static $() {
          return ["CreateTrackedTasksError|1 error 9"];
        }
      }
      class gn extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new gn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new gn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new gn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(gn, t, r);
        }
        static $() {
          return ["CreateTrackedTasksResult|1 success #0 result|2 error #1 result", hn, _n];
        }
      }
      class pn extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new pn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new pn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new pn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(pn, t, r);
        }
        static $() {
          return ["CreateTrackedTasksToolCall|1 args #0|2 result #1", fn, gn];
        }
      }
      class Jn extends Xs {
        constructor(t) {
          (super(), (this.anchor = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Jn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Jn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Jn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Jn, t, r);
        }
        static $() {
          return ["TrackedTaskPosition|1 before_key 9 anchor|2 after_key 9 anchor"];
        }
      }
      class wn extends Xs {
        constructor(t) {
          (super(),
            (this.key = ""),
            (this.addLinks = []),
            (this.removeLinks = []),
            (this.version = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new wn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new wn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new wn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(wn, t, r);
        }
        static $() {
          return [
            "TrackedTaskUpdate|1 key 9|2 title 9?|3 status 9?|4 owner 9?|5 parent 9?|6 position #0?|7 add_links #1*|8 remove_links #1*|9 version 4|10 tag 9?|11 internal_notes 9?|12 tags #2?|13 description 9?|14 external_notes 9?",
            Jn,
            Ye,
            Cn,
          ];
        }
      }
      class Cn extends Xs {
        constructor(t) {
          (super(), (this.ids = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Cn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Cn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Cn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Cn, t, r);
        }
        static $() {
          return ["TrackedTaskTagIds|1 ids 9*"];
        }
      }
      class Sn extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.updates = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Sn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Sn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Sn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Sn, t, r);
        }
        static $() {
          return ["UpdateTrackedTasksArgs|1 tool_call_id 9|2 updates #0*", wn];
        }
      }
      class yn extends Xs {
        constructor(t) {
          (super(),
            (this.key = ""),
            (this.field = ""),
            (this.currentValue = ""),
            (this.changedBy = ""),
            (this.changedAtMs = n.M.zero),
            (this.currentVersion = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new yn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new yn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new yn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(yn, t, r);
        }
        static $() {
          return [
            "TrackedTaskConflict|1 key 9|2 field 9|3 current_value 9|4 changed_by 9|5 changed_at_ms 4|6 current_version 4",
          ];
        }
      }
      class Bn extends Xs {
        constructor(t) {
          (super(),
            (this.key = ""),
            (this.version = n.M.zero),
            (this.title = ""),
            (this.statusLabel = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Bn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Bn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Bn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Bn, t, r);
        }
        static $() {
          return ["TrackedTaskUpdated|1 key 9|2 version 4|3 title 9|4 status_label 9"];
        }
      }
      class qn extends Xs {
        constructor(t) {
          (super(),
            (this.updated = []),
            (this.conflicts = []),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qn, t, r);
        }
        static $() {
          return ["UpdateTrackedTasksSuccess|1 updated #0*|2 conflicts #1*|3 message 9", Bn, yn];
        }
      }
      class bn extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new bn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new bn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new bn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(bn, t, r);
        }
        static $() {
          return ["UpdateTrackedTasksError|1 error 9"];
        }
      }
      class xn extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xn, t, r);
        }
        static $() {
          return ["UpdateTrackedTasksResult|1 success #0 result|2 error #1 result", qn, bn];
        }
      }
      class Pn extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Pn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Pn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Pn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Pn, t, r);
        }
        static $() {
          return ["UpdateTrackedTasksToolCall|1 args #0|2 result #1", Sn, xn];
        }
      }
      class vn extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.keys = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new vn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new vn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new vn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(vn, t, r);
        }
        static $() {
          return ["DeleteTrackedTasksArgs|1 tool_call_id 9|2 keys 9*"];
        }
      }
      class $n extends Xs {
        constructor(t) {
          (super(),
            (this.deletedKeys = []),
            (this.unparentedKeys = []),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $n().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $n().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $n().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($n, t, r);
        }
        static $() {
          return ["DeleteTrackedTasksSuccess|1 deleted_keys 9*|2 unparented_keys 9*|3 message 9"];
        }
      }
      class En extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new En().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new En().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new En().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(En, t, r);
        }
        static $() {
          return ["DeleteTrackedTasksError|1 error 9"];
        }
      }
      class In extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new In().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new In().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new In().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(In, t, r);
        }
        static $() {
          return ["DeleteTrackedTasksResult|1 success #0 result|2 error #1 result", $n, En];
        }
      }
      class Tn extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Tn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Tn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Tn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Tn, t, r);
        }
        static $() {
          return ["DeleteTrackedTasksToolCall|1 args #0|2 result #1", vn, In];
        }
      }
      class kn extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new kn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new kn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new kn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(kn, t, r);
        }
        static $() {
          return ["TrackedTaskStatusInput|1 id 9?|2 label 9?|3 icon 9?|4 category 9?|5 description 9?"];
        }
      }
      class Rn extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.statuses = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Rn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Rn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Rn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Rn, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskStatusesArgs|1 tool_call_id 9|2 statuses #0*", kn];
        }
      }
      class An extends Xs {
        constructor(t) {
          (super(), (this.statuses = []), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new An().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new An().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new An().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(An, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskStatusesSuccess|1 statuses #0*|2 message 9", sn];
        }
      }
      class Un extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Un().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Un().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Un().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Un, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskStatusesError|1 error 9"];
        }
      }
      class Dn extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Dn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Dn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Dn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Dn, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskStatusesResult|1 success #0 result|2 error #1 result", An, Un];
        }
      }
      class Nn extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Nn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Nn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Nn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Nn, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskStatusesToolCall|1 args #0|2 result #1", Rn, Dn];
        }
      }
      class Mn extends Xs {
        constructor(t) {
          (super(), (this.label = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Mn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Mn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Mn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Mn, t, r);
        }
        static $() {
          return ["TrackedTaskTagInput|1 id 9?|2 label 9|3 color 9?"];
        }
      }
      class Ln extends Xs {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.tags = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ln().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ln().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ln().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ln, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskTagsArgs|1 tool_call_id 9|2 tags #0*", Mn];
        }
      }
      class jn extends Xs {
        constructor(t) {
          (super(), (this.tags = []), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new jn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new jn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new jn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(jn, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskTagsSuccess|1 tags #0*|2 message 9", en];
        }
      }
      class Fn extends Xs {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Fn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Fn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Fn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Fn, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskTagsError|1 error 9"];
        }
      }
      class On extends Xs {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new On().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new On().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new On().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(On, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskTagsResult|1 success #0 result|2 error #1 result", jn, Fn];
        }
      }
      class Gn extends Xs {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Gn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Gn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Gn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Gn, t, r);
        }
        static $() {
          return ["UpdateTrackedTaskTagsToolCall|1 args #0|2 result #1", Ln, On];
        }
      }
      const Hn = "agent.v1.";
      class Qn extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return Hn;
        }
      }
      var Wn = (0, a.QT)(
          e.C,
          Hn,
          "WriteCanvasFailReason",
          [
            [0, "UNSPECIFIED"],
            [1, "TYPECHECK_FAILED"],
            [2, "COMPILE_FAILED"],
            [3, "TOO_LARGE"],
            [4, "UNAVAILABLE"],
            [5, "NOT_FOUND"],
            [6, "REFUSED"],
          ],
          1,
        ),
        zn = (0, a.QT)(
          e.C,
          Hn,
          "ReadCanvasFailReason",
          [
            [0, "UNSPECIFIED"],
            [1, "NOT_FOUND"],
            [2, "UNAVAILABLE"],
            [3, "REFUSED"],
            [4, "INVALID_REFERENCE"],
          ],
          1,
        );
      class Kn extends Qn {
        constructor(t) {
          (super(), (this.line = 0), (this.character = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Kn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Kn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Kn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Kn, t, r);
        }
        static $() {
          return ["CloudCanvasToolDiagnosticPosition|1 line 5|2 character 5"];
        }
      }
      class Vn extends Qn {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Vn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Vn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Vn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Vn, t, r);
        }
        static $() {
          return ["CloudCanvasToolDiagnosticRange|1 start #0|2 end #0", Kn];
        }
      }
      class Xn extends Qn {
        constructor(t) {
          (super(), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Xn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Xn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Xn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Xn, t, r);
        }
        static $() {
          return ["CloudCanvasToolDiagnostic|1 message 9|2 code 9?|3 severity 5?|4 range #0?", Vn];
        }
      }
      class Yn extends Qn {
        constructor(t) {
          (super(), (this.contents = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Yn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Yn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Yn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Yn, t, r);
        }
        static $() {
          return ["WriteCanvasArgs|1 contents 9|2 canvas_id 9?|3 title 9?"];
        }
      }
      class Zn extends Qn {
        constructor(t) {
          (super(), (this.canvasId = ""), (this.url = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Zn().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Zn().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Zn().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Zn, t, r);
        }
        static $() {
          return [
            "WriteCanvasSuccess|1 canvas_id 9|2 title 9?|3 url 9|4 page_url 9?|5 audience_notice 9?|6 read_warning 9?",
          ];
        }
      }
      class ti extends Qn {
        constructor(t) {
          (super(),
            (this.reason = Wn.UNSPECIFIED),
            (this.diagnostics = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ti().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ti().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ti().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ti, t, r);
        }
        static $() {
          return ["WriteCanvasFailure|1 reason #0|2 diagnostics #1*|3 detail 9?", Wn, Xn];
        }
      }
      class ri extends Qn {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ri().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ri().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ri().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ri, t, r);
        }
        static $() {
          return ["WriteCanvasResult|1 success #0 result|2 failure #1 result", Zn, ti];
        }
      }
      class si extends Qn {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new si().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new si().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new si().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(si, t, r);
        }
        static $() {
          return ["WriteCanvasToolCall|1 args #0|2 result #1", Yn, ri];
        }
      }
      class ei extends Qn {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ei().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ei().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ei().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ei, t, r);
        }
        static $() {
          return ["ReadCanvasArgs|1 canvas_id 9?|2 url 9?"];
        }
      }
      class ni extends Qn {
        constructor(t) {
          (super(),
            (this.canvasId = ""),
            (this.url = ""),
            (this.source = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ni().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ni().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ni().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ni, t, r);
        }
        static $() {
          return ["ReadCanvasSuccess|1 canvas_id 9|2 title 9?|3 url 9|4 source 9"];
        }
      }
      class ii extends Qn {
        constructor(t) {
          (super(), (this.reason = zn.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ii().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ii().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ii().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ii, t, r);
        }
        static $() {
          return ["ReadCanvasFailure|1 reason #0|2 detail 9?", zn];
        }
      }
      class oi extends Qn {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new oi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new oi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new oi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(oi, t, r);
        }
        static $() {
          return ["ReadCanvasResult|1 success #0 result|2 failure #1 result", ni, ii];
        }
      }
      class ai extends Qn {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ai().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ai().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ai().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ai, t, r);
        }
        static $() {
          return ["ReadCanvasToolCall|1 args #0|2 result #1", ei, oi];
        }
      }
      class ui extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class ci extends ui {
        constructor(t) {
          (super(),
            (this.prompt = ""),
            (this.referenceImagePaths = []),
            (this.keyframes = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ci().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ci().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ci().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ci, t, r);
        }
        static $() {
          return [
            "GenerateVideoArgs|1 prompt 9|2 file_path 9?|3 image_path 9?|4 reference_image_paths 9*|5 duration_seconds 13?|6 aspect_ratio 9?|7 resolution 9?|8 last_frame_path 9?|9 keyframes #0*",
            li,
          ];
        }
      }
      class li extends ui {
        constructor(t) {
          (super(), (this.imagePath = ""), (this.timestampSeconds = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new li().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new li().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new li().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(li, t, r);
        }
        static $() {
          return ["GenerateVideoKeyframe|1 image_path 9|2 timestamp_seconds 1"];
        }
      }
      class mi extends ui {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new mi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new mi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new mi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(mi, t, r);
        }
        static $() {
          return [
            "GenerateVideoResult|1 success #0 result|2 error #1 result|1000 uploaded #2 result",
            fi,
            hi,
            di,
          ];
        }
      }
      class fi extends ui {
        constructor(t) {
          (super(), (this.filePath = ""), (this.durationSeconds = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new fi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new fi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new fi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(fi, t, r);
        }
        static $() {
          return ["GenerateVideoSuccess|1 file_path 9|2 duration_seconds 13"];
        }
      }
      class di extends ui {
        constructor(t) {
          (super(), (this.url = ""), (this.durationSeconds = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new di().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new di().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new di().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(di, t, r);
        }
        static $() {
          return ["GenerateVideoUploaded|1 url 9|2 duration_seconds 13"];
        }
      }
      class hi extends ui {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new hi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new hi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new hi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(hi, t, r);
        }
        static $() {
          return ["GenerateVideoError|1 error 9"];
        }
      }
      class _i extends ui {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _i().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _i().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _i().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_i, t, r);
        }
        static $() {
          return ["GenerateVideoToolCall|1 args #0|2 result #1", ci, mi];
        }
      }
      class gi extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class pi extends gi {
        constructor(t) {
          (super(),
            (this.query = ""),
            (this.allowedXHandles = []),
            (this.excludedXHandles = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new pi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new pi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new pi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(pi, t, r);
        }
        static $() {
          return [
            "XSearchArgs|1 query 9|2 from_date 9?|3 to_date 9?|4 allowed_x_handles 9*|5 excluded_x_handles 9*",
          ];
        }
      }
      class Ji extends gi {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ji().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ji().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ji().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ji, t, r);
        }
        static $() {
          return [
            "XSearchResult|1 success #0 result|2 error #1 result|3 rejected #2 result",
            wi,
            Si,
            yi,
          ];
        }
      }
      class wi extends gi {
        constructor(t) {
          (super(), (this.answer = ""), (this.citations = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new wi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new wi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new wi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(wi, t, r);
        }
        static $() {
          return ["XSearchSuccess|1 answer 9|2 citations #0*", Ci];
        }
      }
      class Ci extends gi {
        constructor(t) {
          (super(), (this.url = ""), (this.title = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ci().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ci().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ci().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ci, t, r);
        }
        static $() {
          return ["XSearchCitation|1 url 9|2 title 9"];
        }
      }
      class Si extends gi {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Si().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Si().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Si().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Si, t, r);
        }
        static $() {
          return ["XSearchError|1 error 9"];
        }
      }
      class yi extends gi {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new yi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new yi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new yi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(yi, t, r);
        }
        static $() {
          return ["XSearchRejected|1 reason 9"];
        }
      }
      class Bi extends gi {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Bi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Bi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Bi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Bi, t, r);
        }
        static $() {
          return ["XSearchToolCall|1 args #0|2 result #1", pi, Ji];
        }
      }
      class qi extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class bi extends qi {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new bi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new bi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new bi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(bi, t, r);
        }
        static $() {
          return [
            "GetPrCodeTourArgs|1 tool_call_id 9|2 revision_id 9?|3 section_id 9?|4 head_sha 9?|5 pr_url 9?",
          ];
        }
      }
      class xi extends qi {
        constructor(t) {
          (super(),
            (this.revisionId = ""),
            (this.status = ""),
            (this.headSha = ""),
            (this.feedback = ""),
            (this.updatedAtMs = n.M.zero),
            (this.isCurrent = !1),
            (this.markdown = ""),
            (this.source = ""),
            (this.prUrl = ""),
            (this.editedByBcId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xi, t, r);
        }
        static $() {
          return [
            "PrCodeTourRevisionSnapshot|1 revision_id 9|2 status 9|3 head_sha 9|4 feedback 9|5 updated_at_ms 3|6 is_current 8|7 markdown 9|8 source 9|9 pr_url 9|10 edited_by_bc_id 9",
          ];
        }
      }
      class Pi extends qi {
        constructor(t) {
          (super(), (this.revisions = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Pi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Pi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Pi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Pi, t, r);
        }
        static $() {
          return ["GetPrCodeTourSuccess|1 revisions #0*|2 section_id 9?", xi];
        }
      }
      class vi extends qi {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new vi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new vi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new vi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(vi, t, r);
        }
        static $() {
          return ["GetPrCodeTourError|1 error 9"];
        }
      }
      class $i extends qi {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $i().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $i().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $i().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($i, t, r);
        }
        static $() {
          return ["GetPrCodeTourResult|1 success #0 result|2 error #1 result", Pi, vi];
        }
      }
      class Ei extends qi {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ei().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ei().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ei().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ei, t, r);
        }
        static $() {
          return ["GetPrCodeTourToolCall|1 args #0|2 result #1", bi, $i];
        }
      }
      const Ii = "agent.v1.";
      class Ti extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return Ii;
        }
      }
      var ki = (0, a.QT)(
        e.C,
        Ii,
        "UpdatePrCodeTourExecutionMode",
        [
          [0, "UNSPECIFIED"],
          [1, "SERVER_SCHEDULED"],
          [2, "CLIENT_REQUIRED"],
          [3, "SKIPPED"],
          [4, "EDITED"],
        ],
        1,
      );
      class Ri extends Ti {
        constructor(t) {
          (super(),
            (this.feedback = ""),
            (this.toolCallId = ""),
            (this.scopeCommitHashes = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ri().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ri().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ri().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ri, t, r);
        }
        static $() {
          return [
            "UpdatePrCodeTourArgs|1 feedback 9|2 tool_call_id 9|3 base_sha 9?|4 head_sha 9?|5 source_revision_id 9?|6 revision_id 9?|7 markdown 9?|8 heading 9?|9 artifact_path 9?|10 artifact_alt 9?|11 scope_commit_hashes 9*|12 explicit_user_prompt 9?|13 pr_url 9?",
          ];
        }
      }
      class Ai extends Ti {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ai().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ai().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ai().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ai, t, r);
        }
        static $() {
          return ["UpdatePrCodeTourResult|1 success #0 result|2 error #1 result", Ui, Di];
        }
      }
      class Ui extends Ti {
        constructor(t) {
          (super(),
            (this.revisionId = ""),
            (this.message = ""),
            (this.executionMode = ki.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ui().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ui().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ui().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ui, t, r);
        }
        static $() {
          return ["UpdatePrCodeTourSuccess|1 revision_id 9|2 message 9|3 execution_mode #0", ki];
        }
      }
      class Di extends Ti {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Di().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Di().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Di().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Di, t, r);
        }
        static $() {
          return ["UpdatePrCodeTourError|1 error 9"];
        }
      }
      class Ni extends Ti {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ni().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ni().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ni().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ni, t, r);
        }
        static $() {
          return ["UpdatePrCodeTourToolCall|1 args #0|2 result #1", Ri, Ai];
        }
      }
      const Mi = "agent.v1.";
      class Li extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return Mi;
        }
      }
      var ji = (0, a.QT)(
        e.C,
        Mi,
        "ExecuteOutcome",
        [
          [0, "UNSPECIFIED"],
          [1, "COMPLETED"],
          [2, "FAILED"],
          [3, "CANCELLED"],
        ],
        1,
      );
      class Fi extends Li {
        constructor(t) {
          (super(), (this.code = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Fi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Fi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Fi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Fi, t, r);
        }
        static $() {
          return ["ExecuteArgs|1 code 9|2 tool_call_id 9"];
        }
      }
      class Oi extends Li {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Oi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Oi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Oi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Oi, t, r);
        }
        static $() {
          return [
            "ExecuteResult|1 success #0 result|2 error #1 result|3 rejected #2 result",
            Gi,
            Hi,
            Qi,
          ];
        }
      }
      class Gi extends Li {
        constructor(t) {
          (super(), (this.output = ""), (this.outcome = ji.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Gi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Gi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Gi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Gi, t, r);
        }
        static $() {
          return ["ExecuteSuccess|1 output 9|2 outcome #0", ji];
        }
      }
      class Hi extends Li {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Hi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Hi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Hi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Hi, t, r);
        }
        static $() {
          return ["ExecuteError|1 error 9"];
        }
      }
      class Qi extends Li {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Qi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Qi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Qi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Qi, t, r);
        }
        static $() {
          return ["ExecuteRejected|1 reason 9"];
        }
      }
      class Wi extends Li {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Wi().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Wi().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Wi().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Wi, t, r);
        }
        static $() {
          return ["ExecuteToolCall|1 args #0|2 result #1", Fi, Oi];
        }
      }
      var zi = s("../proto/dist/generated/agent/v1/hook_additional_context_pb.js"),
        Ki = s("../proto/dist/generated/agent/v1/request_context_exec_pb.js"),
        Vi = s("../proto/dist/generated/agent/v1/selected_context_pb.js"),
        Xi = s("../proto/dist/generated/agent/v1/requested_model_pb.js"),
        Yi = s("../proto/dist/generated/agent/v1/mcp_pb.js"),
        Zi = s("../proto/dist/generated/agent/v1/system_prompt_pb.js");
      const to = "agent.v1.";
      class ro extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return to;
        }
      }
      var so = (0, a.QT)(
          e.C,
          to,
          "AgentMode",
          [
            [0, "UNSPECIFIED"],
            [1, "AGENT"],
            [2, "ASK"],
            [3, "PLAN"],
            [4, "DEBUG"],
            [5, "TRIAGE"],
            [7, "MULTITASK"],
            [8, "CUSTOM"],
          ],
          1,
        ),
        eo = (0, a.QT)(
          e.C,
          to,
          "BackgroundTaskKind",
          [
            [0, "UNSPECIFIED"],
            [1, "SHELL"],
            [2, "SUBAGENT"],
          ],
          1,
        ),
        no = (0, a.QT)(
          e.C,
          to,
          "BackgroundTaskStatus",
          [
            [0, "UNSPECIFIED"],
            [1, "SUCCESS"],
            [2, "ERROR"],
            [3, "ABORTED"],
          ],
          1,
        ),
        io = (0, a.QT)(
          e.C,
          to,
          "BackgroundTaskNotificationContext",
          [
            [0, "UNSPECIFIED"],
            [1, "USER_DRIVEN_INTERACTIVE_CHILD"],
          ],
          1,
        ),
        oo = (0, a.QT)(
          e.C,
          to,
          "SubagentRunStatus",
          [
            [0, "UNSPECIFIED"],
            [1, "RUNNING"],
            [2, "BACKGROUNDED"],
            [3, "SUCCESS"],
            [4, "ERROR"],
            [5, "ABORTED"],
          ],
          1,
        ),
        ao = (0, a.QT)(
          e.C,
          to,
          "SubagentDispatchTool",
          [
            [0, "UNSPECIFIED"],
            [1, "TASK"],
            [2, "CREATE_AGENT"],
            [3, "SEND_TO_AGENT"],
            [4, "CREATE_PROJECT"],
          ],
          1,
        ),
        uo = (0, a.QT)(
          e.C,
          to,
          "CustomModeSource",
          [
            [0, "UNSPECIFIED"],
            [1, "AGENT_SKILL"],
            [2, "PLUGIN_SKILL"],
            [3, "REPO_SKILL"],
            [4, "MANAGED_SKILL"],
          ],
          1,
        ),
        co = (0, a.QT)(
          e.C,
          to,
          "SimulatedMsgReason",
          [
            [0, "UNSPECIFIED"],
            [1, "PLAN_EXECUTION"],
            [2, "COMMIT_REMINDER"],
            [3, "BACKGROUND_TASK_COMPLETION"],
            [4, "DIFF_TAB_COMMIT"],
            [5, "DIFF_TAB_COMMIT_AND_PUSH"],
            [6, "DIFF_TAB_PUSH"],
            [7, "DIFF_TAB_CREATE_PR"],
            [8, "DIFF_TAB_FIX_MERGE_CONFLICTS"],
            [9, "USER_SENT_TO_SUBAGENT"],
            [10, "USER_INTERRUPTED_SUBAGENT"],
            [11, "USER_QUEUED_TO_SUBAGENT"],
            [12, "BABYSIT_PR_IN_CLOUD"],
            [13, "CI_PANEL_INVESTIGATE_FAILURE"],
            [14, "MULTITASK"],
            [15, "BUILD_IN_PARALLEL"],
            [16, "MULTITASK_SPLIT_PRS"],
            [17, "APPLY_LOCALLY"],
            [18, "CHECKOUT_BRANCH"],
            [19, "DIFF_TAB_UPDATE_BRANCH"],
            [20, "PR_TAB_BUGBOT_FIX"],
            [22, "RUN_BUGBOT_REVIEW"],
            [23, "RUN_SECURITY_REVIEW"],
            [24, "FSD_APPLY_FINDING"],
            [25, "FSD_UNDO_FINDING"],
            [26, "FSD_START"],
            [27, "FSD_PR_INTERRUPT"],
            [28, "SUBSCRIPTION"],
            [29, "DIFF_TAB_CREATE_BRANCH"],
            [30, "AGENT_STORE_CONFLICT"],
            [31, "GOAL_CONTINUATION"],
            [32, "PROJECT_KICKOFF"],
            [33, "MARKDOWN_PROMPT_BUTTON"],
            [34, "USER_QUICK_ACTION"],
            [35, "INTERACTION_RESPONSE"],
            [36, "DESKTOP_CONTROL"],
          ],
          1,
        ),
        lo = (0, a.QT)(
          e.C,
          to,
          "SubscriptionSource",
          [
            [0, "UNSPECIFIED"],
            [1, "SLACK"],
            [2, "GITHUB"],
            [3, "LINEAR"],
            [4, "ORIGIN"],
            [5, "FACTORY"],
          ],
          1,
        ),
        mo = (0, a.QT)(
          e.C,
          to,
          "ReplyAudience",
          [
            [0, "UNSPECIFIED"],
            [1, "USER"],
            [2, "AGENT"],
          ],
          1,
        ),
        fo = (0, a.QT)(
          e.C,
          to,
          "TurnRunStatus",
          [
            [0, "UNSPECIFIED"],
            [1, "RUNNING"],
            [2, "COMPLETED"],
            [3, "FAILED"],
            [4, "INTERRUPTED"],
          ],
          1,
        ),
        ho = (0, a.QT)(
          e.C,
          to,
          "TurnInterruptReason",
          [
            [0, "UNSPECIFIED"],
            [1, "CANCELLED"],
            [2, "MAX_STEPS"],
          ],
          1,
        ),
        _o = (0, a.QT)(
          e.C,
          to,
          "ThinkingStyle",
          [
            [0, "UNSPECIFIED"],
            [1, "DEFAULT"],
            [2, "CODEX"],
            [3, "GPT5"],
          ],
          1,
        ),
        go = (0, a.QT)(
          e.C,
          to,
          "EstimatedCostSource",
          [
            [0, "UNSPECIFIED"],
            [1, "CATALOG"],
            [2, "USAGE"],
          ],
          1,
        ),
        po = (0, a.QT)(
          e.C,
          to,
          "ResponseComparisonDisplayOrder",
          [
            [0, "UNSPECIFIED"],
            [1, "PARENT_FIRST"],
            [2, "ALTERNATE_FIRST"],
          ],
          1,
        ),
        Jo = (0, a.QT)(
          e.C,
          to,
          "ResponseComparisonSkipReason",
          [
            [0, "UNSPECIFIED"],
            [1, "ALTERNATE_TOOL_CALL"],
            [2, "INFERENCE_ERROR"],
            [3, "TIMEOUT"],
            [4, "CANCELLED"],
          ],
          1,
        ),
        wo = (0, a.QT)(
          e.C,
          to,
          "PostRequestPromptButtonAction",
          [
            [0, "UNSPECIFIED"],
            [1, "UPDATE_CLIENT"],
          ],
          1,
        );
      class Co extends ro {
        constructor(t) {
          (super(),
            (this.description = ""),
            (this.prompt = ""),
            (this.attachments = []),
            (this.mode = i.FL.UNSPECIFIED),
            (this.respondingToMessageIds = []),
            (this.environment = i.dU.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Co().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Co().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Co().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Co, t, r);
        }
        static $() {
          return [
            "TaskArgs|1 description 9|2 prompt 9|3 subagent_type #0|4 model 9?|5 resume 9?|6 agent_id 9?|7 attachments 9*|8 mode #1|9 responding_to_message_ids 9*|10 environment #2|11 machine #3?",
            i._L,
            i.FL,
            i.dU,
            So,
          ];
        }
      }
      class So extends ro {
        constructor(t) {
          (super(), (this.machine = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new So().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new So().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new So().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(So, t, r);
        }
        static $() {
          return [
            "TargetMachine|1 same_machine #0 machine|2 new_cloud_vm #1 machine|3 self_hosted_worker #2 machine|4 self_hosted_pool #3 machine",
            yo,
            Bo,
            qo,
            bo,
          ];
        }
      }
      class yo extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new yo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new yo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new yo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(yo, t, r);
        }
        static $() {
          return ["SameMachineTarget"];
        }
      }
      class Bo extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Bo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Bo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Bo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Bo, t, r);
        }
        static $() {
          return [
            "NewCloudVmTarget|1 environment_build_id 9?|2 base_branch 9?|4 environment_id 9?|5 repo_url 9?",
          ];
        }
      }
      class qo extends ro {
        constructor(t) {
          (super(), (this.workerId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qo, t, r);
        }
        static $() {
          return ["SelfHostedWorkerTarget|1 worker_id 9"];
        }
      }
      class bo extends ro {
        constructor(t) {
          (super(), (this.labels = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new bo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new bo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new bo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(bo, t, r);
        }
        static $() {
          return ["SelfHostedPoolTarget|1 pool 9?|2 labels #0*", xo];
        }
      }
      class xo extends ro {
        constructor(t) {
          (super(), (this.key = ""), (this.value = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xo, t, r);
        }
        static $() {
          return ["SelfHostedWorkerLabel|1 key 9|2 value 9"];
        }
      }
      class Po extends ro {
        constructor(t) {
          (super(),
            (this.conversationSteps = []),
            (this.isBackground = !1),
            (this.backgroundReason = i.qL.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Po().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Po().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Po().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Po, t, r);
        }
        static $() {
          return [
            "TaskSuccess|1 conversation_steps #0*|2 agent_id 9?|3 is_background 8|4 duration_ms 4?|5 result_suffix 9?|6 background_reason #1|7 transcript_path 9?",
            Go,
            i.qL,
          ];
        }
      }
      class vo extends ro {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new vo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new vo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new vo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(vo, t, r);
        }
        static $() {
          return ["TaskError|1 error 9"];
        }
      }
      class $o extends ro {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($o, t, r);
        }
        static $() {
          return ["TaskResult|1 success #0 result|2 error #1 result", Po, vo];
        }
      }
      class Eo extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Eo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Eo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Eo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Eo, t, r);
        }
        static $() {
          return ["TaskToolCall|1 args #0|2 result #1|3 cloud_agent_bc_id 9?", Co, $o];
        }
      }
      class Io extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Io().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Io().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Io().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Io, t, r);
        }
        static $() {
          return ["TaskToolCallDelta|1 interaction_update #0", yc];
        }
      }
      class To extends ro {
        constructor(t) {
          (super(), (this.path = ""), (this.branchName = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new To().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new To().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new To().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(To, t, r);
        }
        static $() {
          return ["SetActiveBranchArgs|1 path 9|2 branch_name 9"];
        }
      }
      class ko extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ko().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ko().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ko().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ko, t, r);
        }
        static $() {
          return ["SetActiveBranchSuccess"];
        }
      }
      class Ro extends ro {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ro().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ro().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ro().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ro, t, r);
        }
        static $() {
          return ["SetActiveBranchError|1 error 9"];
        }
      }
      class Ao extends ro {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ao().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ao().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ao().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ao, t, r);
        }
        static $() {
          return ["SetActiveBranchResult|1 success #0 result|2 error #1 result", ko, Ro];
        }
      }
      class Uo extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Uo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Uo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Uo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Uo, t, r);
        }
        static $() {
          return ["SetActiveBranchToolCall|1 args #0|2 result #1", To, Ao];
        }
      }
      class Do extends ro {
        constructor(t) {
          (super(),
            (this.tool = { case: void 0 }),
            (this.hookAdditionalContexts = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Do().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Do().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Do().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Do, t, r);
        }
        static $() {
          return [
            "ToolCall|1 shell_tool_call #0 tool|3 delete_tool_call #1 tool|4 glob_tool_call #2 tool|5 grep_tool_call #3 tool|8 read_tool_call #4 tool|9 update_todos_tool_call #5 tool|10 read_todos_tool_call #6 tool|12 edit_tool_call #7 tool|13 ls_tool_call #8 tool|14 read_lints_tool_call #9 tool|15 mcp_tool_call #10 tool|16 sem_search_tool_call #11 tool|17 create_plan_tool_call #12 tool|18 web_search_tool_call #13 tool|19 task_tool_call #14 tool|20 list_mcp_resources_tool_call #15 tool|21 read_mcp_resource_tool_call #16 tool|22 apply_agent_diff_tool_call #17 tool|23 ask_question_tool_call #18 tool|24 fetch_tool_call #19 tool|25 switch_mode_tool_call #20 tool|28 generate_image_tool_call #21 tool|29 record_screen_tool_call #22 tool|30 computer_use_tool_call #23 tool|31 write_shell_stdin_tool_call #24 tool|32 reflect_tool_call #25 tool|33 setup_vm_environment_tool_call #26 tool|34 truncated_tool_call #27 tool|35 start_grind_execution_tool_call #28 tool|36 start_grind_planning_tool_call #29 tool|37 web_fetch_tool_call #30 tool|38 report_bugfix_results_tool_call #31 tool|39 ai_attribution_tool_call #32 tool|40 pr_management_tool_call #33 tool|41 mcp_auth_tool_call #34 tool|42 await_tool_call #35 tool|43 blame_by_file_path_tool_call #36 tool|44 get_mcp_tools_tool_call #37 tool|45 report_bug_tool_call #38 tool|46 set_active_branch_tool_call #39 tool|48 communicate_update_tool_call #40 tool|49 send_final_summary_tool_call #41 tool|51 replace_env_tool_call #42 tool|52 edit_pr_labels_tool_call #43 tool|53 record_ci_investigation_findings_tool_call #44 tool|55 send_message_tool_call #45 tool|56 fetch_cloud_agent_data_tool_call #46 tool|58 send_to_user_tool_call #47 tool|68 connect_scm_tool_call #48 tool|69 search_conversations_tool_call #49 tool|70 create_goal_tool_call #50 tool|71 update_goal_tool_call #51 tool|73 get_agent_status_tool_call #52 tool|74 send_to_agent_tool_call #53 tool|75 read_agent_transcript_tool_call #54 tool|76 create_agent_tool_call #55 tool|77 stop_agent_tool_call #56 tool|79 write_canvas_tool_call #57 tool|80 read_canvas_tool_call #58 tool|81 generate_video_tool_call #59 tool|82 x_search_tool_call #60 tool|83 get_origin_pr_code_tour_tool_call #61 tool|84 update_origin_pr_code_tour_tool_call #62 tool|85 list_tracked_tasks_tool_call #63 tool|86 create_tracked_tasks_tool_call #64 tool|87 update_tracked_tasks_tool_call #65 tool|88 delete_tracked_tasks_tool_call #66 tool|89 update_tracked_task_statuses_tool_call #67 tool|90 create_project_tool_call #68 tool|91 update_tracked_task_tags_tool_call #69 tool|93 stop_project_updates_tool_call #70 tool|94 start_project_updates_tool_call #71 tool|95 manage_access_tool_call #72 tool|1000 execute_tool_call #73 tool|54 hook_additional_contexts #74*|57 tool_call_id 9?|59 started_at_ms 4?|60 completed_at_ms 4?",
            c,
            _,
            S,
            q,
            P,
            k.bk,
            k.AJ,
            O,
            W,
            X,
            ct,
            ft,
            pt.Ih,
            Jt.pn,
            Eo,
            Ct,
            St,
            yt.JU,
            Bt.OU,
            xt,
            Pt.Cs,
            vt.r9,
            It,
            Tt.t8,
            At,
            jt,
            Ft.MU,
            Fo,
            zt,
            tr,
            rr.fd,
            sr.U_,
            er.ex,
            nr.AU,
            ir.NX,
            dr,
            wr,
            br,
            Ir,
            Uo,
            Dr,
            Or,
            Gr.us,
            Vr,
            ns,
            Ss,
            Ps,
            ks,
            Rs.iO,
            Ds,
            Hs,
            Ks,
            ie,
            fe,
            pe,
            ye,
            Ke,
            si,
            ai,
            _i,
            Bi,
            Ei,
            Ni,
            ln,
            pn,
            Pn,
            Tn,
            Nn,
            Pe,
            Gn,
            De,
            Te,
            Ge,
            Wi,
            zi.C,
          ];
        }
      }
      class No extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new No().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new No().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new No().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(No, t, r);
        }
        static $() {
          return ["TruncatedToolCallArgs"];
        }
      }
      class Mo extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Mo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Mo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Mo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Mo, t, r);
        }
        static $() {
          return ["TruncatedToolCallSuccess"];
        }
      }
      class Lo extends ro {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Lo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Lo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Lo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Lo, t, r);
        }
        static $() {
          return ["TruncatedToolCallError|1 error 9"];
        }
      }
      class jo extends ro {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new jo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new jo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new jo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(jo, t, r);
        }
        static $() {
          return ["TruncatedToolCallResult|1 success #0 result|2 error #1 result", Mo, Lo];
        }
      }
      class Fo extends ro {
        constructor(t) {
          (super(),
            (this.originalStepBlobId = new Uint8Array(0)),
            (this.originalStepSizeBytes = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Fo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Fo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Fo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Fo, t, r);
        }
        static $() {
          return [
            "TruncatedToolCall|1 original_step_blob_id 12|2 args #0|3 result #1|4 original_step_size_bytes 13|5 preview #2",
            No,
            jo,
            Do,
          ];
        }
      }
      class Oo extends ro {
        constructor(t) {
          (super(), (this.delta = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Oo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Oo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Oo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Oo, t, r);
        }
        static $() {
          return [
            "ToolCallDelta|1 shell_tool_call_delta #0 delta|2 task_tool_call_delta #1 delta|3 edit_tool_call_delta #2 delta|4 replace_env_tool_call_delta #3 delta",
            f,
            Io,
            G,
            Gr.km,
          ];
        }
      }
      class Go extends ro {
        constructor(t) {
          (super(), (this.message = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Go().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Go().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Go().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Go, t, r);
        }
        static $() {
          return [
            "ConversationStep|1 assistant_message #0 message|2 tool_call #1 message|3 thinking_message #2 message",
            Ya,
            Do,
            Za,
          ];
        }
      }
      class Ho extends ro {
        constructor(t) {
          (super(), (this.action = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ho().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ho().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ho().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ho, t, r);
        }
        static $() {
          return [
            "ConversationAction|1 user_message_action #0 action|2 resume_action #1 action|3 cancel_action #2 action|4 summarize_action #3 action|5 shell_command_action #4 action|6 start_plan_action #5 action|7 execute_plan_action #6 action|8 async_ask_question_completion_action #7 action|10 cancel_subagent_action #8 action|12 background_task_completion_action #9 action|13 background_shell_action #10 action|14 background_subagent_action #11 action|16 subscription_notification_action #12 action|18 goal_continuation_action #13 action|19 inject_context_action #14 action|11 triggering_auth_id 9?|15 triggering_user_info #15?|17 request_context_parts #16?",
            ga,
            Ra,
            ka,
            Ua,
            Da,
            Na,
            Ma,
            Aa,
            Yo,
            Wo,
            Zo,
            ta,
            pa,
            Ja,
            wa,
            Qo,
            Ki.sG,
          ];
        }
      }
      class Qo extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Qo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Qo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Qo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Qo, t, r);
        }
        static $() {
          return ["TriggeringUserInfo|1 auth_id 9?|2 user_id 5?|3 followup_id 9?"];
        }
      }
      class Wo extends ro {
        constructor(t) {
          (super(), (this.completions = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Wo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Wo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Wo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Wo, t, r);
        }
        static $() {
          return [
            "BackgroundTaskCompletionAction|1 completions #0*|2 system_reminder 9?|3 request_context #1",
            zo,
            Ki.bb,
          ];
        }
      }
      class zo extends ro {
        constructor(t) {
          (super(),
            (this.taskId = ""),
            (this.kind = eo.UNSPECIFIED),
            (this.status = no.UNSPECIFIED),
            (this.title = ""),
            (this.reason = i.U6.UNSPECIFIED),
            (this.notificationContext = io.UNSPECIFIED),
            (this.recordOnly = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new zo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new zo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new zo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(zo, t, r);
        }
        static $() {
          return [
            "BackgroundTaskCompletion|1 task_id 9|2 kind #0|3 status #1|4 title 9|5 detail 9?|6 output_path 9?|7 thread_id 9?|8 reason #2|9 subagent_id 9?|10 tool_call_id 9?|11 notification_context #3|12 completed_at_ms 4?|13 record_only 8|14 subagent_state #4?",
            eo,
            no,
            i.U6,
            io,
            Ko,
          ];
        }
      }
      class Ko extends ro {
        constructor(t) {
          (super(),
            (this.subagentId = ""),
            (this.blobId = new Uint8Array(0)),
            (this.recordedByParentTurn = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ko().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ko().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ko().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ko, t, r);
        }
        static $() {
          return ["SubagentStatePointer|1 subagent_id 9|2 blob_id 12|3 recorded_by_parent_turn 8"];
        }
      }
      class Vo extends ro {
        constructor(t) {
          (super(),
            (this.parentToolCallId = ""),
            (this.environment = i.dU.UNSPECIFIED),
            (this.status = oo.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Vo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Vo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Vo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Vo, t, r);
        }
        static $() {
          return [
            "SubagentRunState|1 parent_tool_call_id 9|2 subagent_id 9?|3 environment #0|4 status #1|5 title 9?|6 detail 9?|7 transcript_path 9?|8 output_path 9?|9 completed_timestamp_ms 4?|10 completion_reason #2?",
            i.dU,
            oo,
            i.U6,
          ];
        }
      }
      class Xo extends ro {
        constructor(t) {
          (super(),
            (this.stepIndex = 0),
            (this.toolCallId = ""),
            (this.tool = ao.UNSPECIFIED),
            (this.backgrounded = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Xo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Xo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Xo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Xo, t, r);
        }
        static $() {
          return [
            "SubagentDispatchStep|1 step_index 13|2 tool_call_id 9|3 tool #0|4 backgrounded 8",
            ao,
          ];
        }
      }
      class Yo extends ro {
        constructor(t) {
          (super(), (this.subagentId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Yo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Yo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Yo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Yo, t, r);
        }
        static $() {
          return ["CancelSubagentAction|1 subagent_id 9"];
        }
      }
      class Zo extends ro {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Zo().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Zo().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Zo().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Zo, t, r);
        }
        static $() {
          return ["BackgroundShellAction|1 tool_call_id 9"];
        }
      }
      class ta extends ro {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ta().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ta().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ta().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ta, t, r);
        }
        static $() {
          return ["BackgroundSubagentAction|1 tool_call_id 9"];
        }
      }
      class ra extends ro {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.resolution = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ra().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ra().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ra().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ra, t, r);
        }
        static $() {
          return [
            "InterruptedPendingToolCallResolution|1 tool_call_id 9|2 shell_result #0 resolution|3 task_result #1 resolution",
            o.W4,
            $o,
          ];
        }
      }
      class sa extends ro {
        constructor(t) {
          (super(), (this.resolutions = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new sa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new sa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new sa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(sa, t, r);
        }
        static $() {
          return ["InterruptedPendingToolCallResolutions|1 resolutions #0*", ra];
        }
      }
      class ea extends ro {
        constructor(t) {
          (super(), (this.messages = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ea().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ea().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ea().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ea, t, r);
        }
        static $() {
          return ["ConversationHistory|1 messages #0*|2 replace_user_info 8?", na];
        }
      }
      class na extends ro {
        constructor(t) {
          (super(), (this.message = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new na().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new na().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new na().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(na, t, r);
        }
        static $() {
          return [
            "ConversationHistoryMessage|1 user #0 message|2 assistant #1 message|3 tool #2 message",
            ia,
            ca,
            ha,
          ];
        }
      }
      class ia extends ro {
        constructor(t) {
          (super(), (this.content = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ia().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ia().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ia().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ia, t, r);
        }
        static $() {
          return ["ConversationHistoryUserMessage|1 content #0*", oa];
        }
      }
      class oa extends ro {
        constructor(t) {
          (super(), (this.content = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new oa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new oa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new oa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(oa, t, r);
        }
        static $() {
          return ["ConversationHistoryUserContent|1 text #0 content|2 image #1 content", aa, ua];
        }
      }
      class aa extends ro {
        constructor(t) {
          (super(), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new aa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new aa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new aa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(aa, t, r);
        }
        static $() {
          return ["ConversationHistoryTextContent|1 text 9"];
        }
      }
      class ua extends ro {
        constructor(t) {
          (super(), (this.data = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ua().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ua().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ua().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ua, t, r);
        }
        static $() {
          return ["ConversationHistoryImageContent|1 data 9|2 mime_type 9?"];
        }
      }
      class ca extends ro {
        constructor(t) {
          (super(), (this.content = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ca().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ca().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ca().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ca, t, r);
        }
        static $() {
          return ["ConversationHistoryAssistantMessage|1 content #0*", la];
        }
      }
      class la extends ro {
        constructor(t) {
          (super(), (this.content = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new la().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new la().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new la().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(la, t, r);
        }
        static $() {
          return [
            "ConversationHistoryAssistantContent|1 text #0 content|2 reasoning #1 content|3 redacted_reasoning #2 content|4 tool_call #3 content",
            aa,
            ma,
            fa,
            da,
          ];
        }
      }
      class ma extends ro {
        constructor(t) {
          (super(), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ma().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ma().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ma().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ma, t, r);
        }
        static $() {
          return ["ConversationHistoryReasoningContent|1 text 9|2 signature 9?"];
        }
      }
      class fa extends ro {
        constructor(t) {
          (super(), (this.data = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new fa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new fa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new fa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(fa, t, r);
        }
        static $() {
          return ["ConversationHistoryRedactedReasoningContent|1 data 9"];
        }
      }
      class da extends ro {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.toolName = ""),
            (this.argsJson = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new da().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new da().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new da().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(da, t, r);
        }
        static $() {
          return ["ConversationHistoryToolCall|1 tool_call_id 9|2 tool_name 9|3 args_json 9"];
        }
      }
      class ha extends ro {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.toolName = ""),
            (this.content = []),
            (this.hookAdditionalContexts = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ha().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ha().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ha().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ha, t, r);
        }
        static $() {
          return [
            "ConversationHistoryToolMessage|1 tool_call_id 9|2 tool_name 9|3 content #0*|4 is_error 8?|5 hook_additional_contexts #1*",
            _a,
            zi.C,
          ];
        }
      }
      class _a extends ro {
        constructor(t) {
          (super(), (this.content = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_a, t, r);
        }
        static $() {
          return ["ConversationHistoryToolResultContent|1 text #0 content|2 image #1 content", aa, ua];
        }
      }
      class ga extends ro {
        constructor(t) {
          (super(), (this.prependUserMessages = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ga().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ga().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ga().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ga, t, r);
        }
        static $() {
          return [
            "UserMessageAction|1 user_message #0|2 request_context #1|3 send_to_interaction_listener 8?|4 prepend_user_messages #0*|6 interrupted_pending_tool_call_resolutions #2?|7 conversation_history #3?|8 trailing_conversation_history #3?",
            za,
            Ki.bb,
            sa,
            ea,
          ];
        }
      }
      class pa extends ro {
        constructor(t) {
          (super(), (this.notifications = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new pa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new pa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new pa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(pa, t, r);
        }
        static $() {
          return [
            "SubscriptionNotificationAction|1 notifications #0*|2 request_context #1|3 send_to_interaction_listener 8?",
            za,
            Ki.bb,
          ];
        }
      }
      class Ja extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ja().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ja().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ja().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ja, t, r);
        }
        static $() {
          return ["GoalContinuationAction"];
        }
      }
      class wa extends ro {
        constructor(t) {
          (super(),
            (this.injectionId = ""),
            (this.expectedRunId = ""),
            (this.payload = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new wa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new wa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new wa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(wa, t, r);
        }
        static $() {
          return [
            "InjectContextAction|1 injection_id 9|2 expected_run_id 9|3 user_context #0 payload|4 system_context #1 payload",
            Ca,
            Sa,
          ];
        }
      }
      class Ca extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ca().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ca().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ca().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ca, t, r);
        }
        static $() {
          return ["UserContextInjection|1 user_message #0|2 request_context #1", za, Ki.bb];
        }
      }
      class Sa extends ro {
        constructor(t) {
          (super(), (this.producer = ""), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Sa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Sa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Sa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Sa, t, r);
        }
        static $() {
          return ["SystemContextInjection|1 producer 9|2 content 9"];
        }
      }
      class ya extends ro {
        constructor(t) {
          (super(), (this.state = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ya().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ya().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ya().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ya, t, r);
        }
        static $() {
          return [
            "ContextInjectionState|1 queued #0 state|2 delivered #1 state|3 queued_for_next_turn #2 state|4 cancelled #3 state|5 rejected #4 state",
            Ba,
            qa,
            ba,
            xa,
            Pa,
          ];
        }
      }
      class Ba extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ba().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ba().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ba().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ba, t, r);
        }
        static $() {
          return ["ContextInjectionQueued"];
        }
      }
      class qa extends ro {
        constructor(t) {
          (super(),
            (this.step = 0),
            (this.deliveryBatchId = ""),
            (this.deliveredAtMs = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qa, t, r);
        }
        static $() {
          return ["ContextInjectionDelivered|1 step 5|2 delivery_batch_id 9|3 delivered_at_ms 3"];
        }
      }
      class ba extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ba().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ba().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ba().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ba, t, r);
        }
        static $() {
          return ["ContextInjectionQueuedForNextTurn"];
        }
      }
      class xa extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xa, t, r);
        }
        static $() {
          return ["ContextInjectionCancelled"];
        }
      }
      class Pa extends ro {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Pa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Pa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Pa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Pa, t, r);
        }
        static $() {
          return ["ContextInjectionRejected|1 reason 9"];
        }
      }
      class va extends ro {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.label = ""),
            (this.source = uo.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new va().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new va().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new va().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(va, t, r);
        }
        static $() {
          return [
            "SubmittedCustomMode|1 id 9|2 label 9|5 source #0|6 source_path 9?|7 source_hash 9?|10 managed_skill_id 9?|11 plugin_id 9?|12 plugin_snapshot_token 9?",
            uo,
          ];
        }
      }
      class $a extends ro {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.label = ""),
            (this.source = uo.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($a, t, r);
        }
        static $() {
          return [
            "CustomModeDescriptor|1 id 9|2 label 9|3 description 9?|4 icon 9?|5 color 9?|6 source #0|7 source_path 9?|8 source_hash 9?|9 managed_skill_id 9?|10 plugin_id 9?|11 plugin_snapshot_token 9?",
            uo,
          ];
        }
      }
      class Ea extends ro {
        constructor(t) {
          (super(), (this.id = ""), (this.label = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ea().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ea().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ea().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ea, t, r);
        }
        static $() {
          return ["SubmittedExitedCustomMode|1 id 9|2 label 9"];
        }
      }
      class Ia extends ro {
        constructor(t) {
          (super(), (this.nextMode = so.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ia().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ia().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ia().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ia, t, r);
        }
        static $() {
          return ["CustomModeExitIntent|1 next_mode #0|2 exited_mode #1", so, Ea];
        }
      }
      class Ta extends ro {
        constructor(t) {
          (super(), (this.intent = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ta().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ta().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ta().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ta, t, r);
        }
        static $() {
          return ["CustomModeIntent|1 enter #0 intent|2 exit #1 intent", va, Ia];
        }
      }
      class ka extends ro {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ka().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ka().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ka().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ka, t, r);
        }
        static $() {
          return ["CancelAction|1 reason 9|3 interrupted_pending_tool_call_resolutions #0?", sa];
        }
      }
      class Ra extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ra().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ra().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ra().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ra, t, r);
        }
        static $() {
          return ["ResumeAction|2 request_context #0", Ki.bb];
        }
      }
      class Aa extends ro {
        constructor(t) {
          (super(), (this.originalToolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Aa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Aa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Aa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Aa, t, r);
        }
        static $() {
          return [
            "AsyncAskQuestionCompletionAction|1 original_tool_call_id 9|2 original_args #0|3 result #1|4 request_context #2|5 during_voice_call 8?|6 voice_calls_read_utterances 8?",
            Bt.ju,
            Bt.tz,
            Ki.bb,
          ];
        }
      }
      class Ua extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ua().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ua().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ua().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ua, t, r);
        }
        static $() {
          return ["SummarizeAction"];
        }
      }
      class Da extends ro {
        constructor(t) {
          (super(), (this.execId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Da().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Da().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Da().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Da, t, r);
        }
        static $() {
          return ["ShellCommandAction|1 shell_command #0|2 exec_id 9", tu];
        }
      }
      class Na extends ro {
        constructor(t) {
          (super(), (this.isSpec = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Na().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Na().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Na().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Na, t, r);
        }
        static $() {
          return ["StartPlanAction|1 user_message #0|2 request_context #1|3 is_spec 8", za, Ki.bb];
        }
      }
      class Ma extends ro {
        constructor(t) {
          (super(), (this.executionMode = so.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ma().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ma().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ma().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ma, t, r);
        }
        static $() {
          return [
            "ExecutePlanAction|1 request_context #0|2 plan #1?|3 plan_file_uri 9?|4 plan_file_content 9?|5 execution_mode #2|6 kickoff_message_id 9?|7 plan_id 9?|8 plan_file_path 9?|9 during_voice_call 8?|10 voice_calls_read_utterances 8?",
            Ki.bb,
            eu,
            so,
          ];
        }
      }
      class La extends ro {
        constructor(t) {
          (super(),
            (this.interactionId = ""),
            (this.skippedQuestionIds = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new La().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new La().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new La().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(La, t, r);
        }
        static $() {
          return [
            "InteractionResponseMetadata|1 interaction_id 9|2 response #0?|3 skipped_question_ids 9*",
            Pc,
          ];
        }
      }
      class ja extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ja().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ja().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ja().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ja, t, r);
        }
        static $() {
          return [
            "SubscriptionEventDisplay|1 display_label 9?|2 resource_url 9?|3 subscription_id 9?|5 headline_action 9?|6 headline_subject 9?",
          ];
        }
      }
      class Fa extends ro {
        constructor(t) {
          (super(),
            (this.sideChatBcId = ""),
            (this.counterpartLabel = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Fa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Fa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Fa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Fa, t, r);
        }
        static $() {
          return [
            "PeerSideChatMessage|1 side_chat_bc_id 9|2 counterpart_label 9|3 counterpart_root_bc_id 9?",
          ];
        }
      }
      class Oa extends ro {
        constructor(t) {
          (super(), (this.planId = ""), (this.planTitle = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Oa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Oa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Oa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Oa, t, r);
        }
        static $() {
          return ["ExecutePlanInfo|1 plan_id 9|2 plan_title 9"];
        }
      }
      class Ga extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ga().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ga().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ga().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ga, t, r);
        }
        static $() {
          return [
            "ProjectDetails|1 name 9?|2 subagent #0?|3 side_chat #1?|4 init_description 9?|5 local #2?",
            Qa,
            Wa,
            Ha,
          ];
        }
      }
      class Ha extends ro {
        constructor(t) {
          (super(), (this.projectId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ha().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ha().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ha().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ha, t, r);
        }
        static $() {
          return ["LocalProjectDetails|1 project_id 9"];
        }
      }
      class Qa extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Qa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Qa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Qa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Qa, t, r);
        }
        static $() {
          return ["ProjectSubagentDetails|2 store_dir 9?"];
        }
      }
      class Wa extends ro {
        constructor(t) {
          (super(), (this.storeDir = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Wa().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Wa().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Wa().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Wa, t, r);
        }
        static $() {
          return ["ProjectSideChatDetails|1 store_dir 9"];
        }
      }
      class za extends ro {
        constructor(t) {
          (super(),
            (this.text = ""),
            (this.messageId = ""),
            (this.mode = so.UNSPECIFIED),
            (this.conversationStateBlobId = new Uint8Array(0)),
            (this.hookAdditionalContexts = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new za().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new za().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new za().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(za, t, r);
        }
        static $() {
          return [
            "UserMessage|1 text 9|2 message_id 9|3 selected_context #0?|4 mode #1|5 is_simulated_msg 8?|6 best_of_n_group_id 9?|7 try_use_best_of_n_promotion 8?|8 rich_text 9?|9 simulated_msg_reason #2?|10 conversation_state_blob_id 12|11 subagent_system_reminder 9?|13 triggering_user_info #3?|14 execute_plan_info #4?|15 simulated_message_metadata #5?|16 prompt_reference_id 9?|17 thread_id 9?|18 text_blob_id 12?|19 rich_text_blob_id 12?|21 hook_additional_contexts #6*|22 custom_mode_intent #7?|23 project_details #8?|24 turn_steer 8?|25 started_at_ms 4?|26 completed_at_ms 4?|27 sent_by_agent_id 9?|28 sent_by_voice_call 8?|29 sender #9?|30 forked_context 9?|31 reply_to 9?|32 reply_audience #10?|33 reply_to_tool_call_id 9?|34 during_voice_call 8?|35 inherits_voice_call 8?|36 voice_calls_read_utterances 8?|37 summarized_tool_call_id 9?|38 sender_time_zone 9?|39 reply_quote 9?|40 system_written_kickoff 8?",
            Vi.xv,
            so,
            co,
            Qo,
            Oa,
            Ka,
            zi.C,
            Ta,
            Ga,
            Va,
            mo,
          ];
        }
      }
      class Ka extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ka().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ka().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ka().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ka, t, r);
        }
        static $() {
          return [
            "UserMessage.SimulatedMessageMetadata|1 title 9?|2 task_id 9?|3 fsd_finding_action 9?|4 url 9?|5 subscription_source #0?|6 subscription_event_display #1?|7 interaction_response #2?|8 tool_call_id 9?|9 peer_side_chat #3?",
            lo,
            ja,
            La,
            Fa,
          ];
        }
      }
      class Va extends ro {
        constructor(t) {
          (super(),
            (this.kind = Xa.UNSPECIFIED),
            (this.id = ""),
            (this.displayName = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Va().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Va().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Va().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Va, t, r);
        }
        static $() {
          return ["MessageSender|1 kind #0|2 id 9|3 display_name 9", Xa];
        }
      }
      var Xa = (0, a.QT)(
        e.C,
        to,
        "MessageSender.Kind",
        [
          [0, "UNSPECIFIED"],
          [1, "AGENT"],
          [2, "VOICE_CALL"],
          [3, "MAIN_BOT"],
          [4, "PROJECT"],
          [5, "PROJECT_SLACK"],
          [6, "PROJECT_TEAMMATE"],
        ],
        1,
      );
      class Ya extends ro {
        constructor(t) {
          (super(), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ya().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ya().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ya().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ya, t, r);
        }
        static $() {
          return ["AssistantMessage|1 text 9|2 started_at_ms 4?|3 completed_at_ms 4?"];
        }
      }
      class Za extends ro {
        constructor(t) {
          (super(), (this.text = ""), (this.durationMs = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Za().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Za().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Za().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Za, t, r);
        }
        static $() {
          return [
            "ThinkingMessage|1 text 9|2 duration_ms 13|3 started_at_ms 4?|4 completed_at_ms 4?|5 narration 8?",
          ];
        }
      }
      class tu extends ro {
        constructor(t) {
          (super(), (this.command = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new tu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new tu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new tu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(tu, t, r);
        }
        static $() {
          return ["ShellCommand|1 command 9"];
        }
      }
      class ru extends ro {
        constructor(t) {
          (super(),
            (this.stdout = ""),
            (this.stderr = ""),
            (this.exitCode = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ru().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ru().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ru().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ru, t, r);
        }
        static $() {
          return ["ShellOutput|1 stdout 9|2 stderr 9|3 exit_code 5"];
        }
      }
      class su extends ro {
        constructor(t) {
          (super(), (this.turn = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new su().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new su().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new su().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(su, t, r);
        }
        static $() {
          return [
            "ConversationTurn|1 agent_conversation_turn #0 turn|2 shell_conversation_turn #1 turn",
            au,
            lu,
          ];
        }
      }
      class eu extends ro {
        constructor(t) {
          (super(), (this.plan = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new eu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new eu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new eu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(eu, t, r);
        }
        static $() {
          return ["ConversationPlan|1 plan 9"];
        }
      }
      class nu extends ro {
        constructor(t) {
          (super(), (this.id = ""), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new nu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new nu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new nu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(nu, t, r);
        }
        static $() {
          return ["PlanRegistryEntry|1 id 9|2 path 9"];
        }
      }
      class iu extends ro {
        constructor(t) {
          (super(),
            (this.conversationId = ""),
            (this.goalId = ""),
            (this.objective = ""),
            (this.status = Ls.UNSPECIFIED),
            (this.idleContinuationsWithoutToolCalls = 0),
            (this.continuationCount = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new iu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new iu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new iu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(iu, t, r);
        }
        static $() {
          return [
            "GoalState|1 conversation_id 9|2 goal_id 9|3 objective 9|4 status #0|5 idle_continuations_without_tool_calls 13|6 active_duration_ms 4?|7 last_accrued_at_ms 4?|8 continuation_count 13|9 agent_session_id 9?|11 context_tokens_added 3?",
            Ls,
          ];
        }
      }
      class ou extends ro {
        constructor(t) {
          (super(), (this.turn = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ou().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ou().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ou().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ou, t, r);
        }
        static $() {
          return [
            "ConversationTurnStructure|1 agent_conversation_turn #0 turn|2 shell_conversation_turn #1 turn",
            uu,
            mu,
          ];
        }
      }
      class au extends ro {
        constructor(t) {
          (super(), (this.steps = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new au().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new au().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new au().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(au, t, r);
        }
        static $() {
          return ["AgentConversationTurn|1 user_message #0|2 steps #1*|3 request_id 9?", za, Go];
        }
      }
      class uu extends ro {
        constructor(t) {
          (super(),
            (this.userMessage = new Uint8Array(0)),
            (this.steps = []),
            (this.sendMessageStepIndices = []),
            (this.subagentDispatchSteps = []),
            (this.dynamicToolNames = []),
            (this.longReasoningReminderExposureLogged = !1),
            (this.assistantTextStepIndices = []),
            (this.appSecretsRequestStepIndices = []),
            (this.preferenceChangeStepIndices = []),
            (this.unfoldedStepIndices = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new uu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new uu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new uu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(uu, t, r);
        }
        static $() {
          return [
            "AgentConversationTurnStructure|1 user_message 12|2 steps 12*|3 request_id 9?|4 encrypted_model 9?|5 dynamic_tool_count 13?|6 send_message_step_indices 13*|7 routed_model_display_name 9?|8 subagent_dispatch_steps #0*|9 dynamic_tool_names 9*|10 user_message_id 9?|11 long_reasoning_reminder #1?|12 long_reasoning_reminder_exposure_logged 8|13 assistant_text_step_indices 13*|14 assistant_text_steps_recorded 8?|15 app_secrets_request_step_indices 13*|16 preference_change_step_indices 13*|17 run #2?|18 thread_id 9?|19 unfolded_step_indices 13*",
            Xo,
            cu,
            qu,
          ];
        }
      }
      class cu extends ro {
        constructor(t) {
          (super(), (this.remainingDelayCalls = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new cu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new cu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new cu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(cu, t, r);
        }
        static $() {
          return ["LongReasoningReminderState|1 remaining_delay_calls 13"];
        }
      }
      class lu extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new lu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new lu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new lu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(lu, t, r);
        }
        static $() {
          return ["ShellConversationTurn|1 shell_command #0|2 shell_output #1", tu, ru];
        }
      }
      class mu extends ro {
        constructor(t) {
          (super(),
            (this.shellCommand = new Uint8Array(0)),
            (this.shellOutput = new Uint8Array(0)),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new mu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new mu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new mu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(mu, t, r);
        }
        static $() {
          return ["ShellConversationTurnStructure|1 shell_command 12|2 shell_output 12"];
        }
      }
      class fu extends ro {
        constructor(t) {
          (super(), (this.summary = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new fu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new fu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new fu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(fu, t, r);
        }
        static $() {
          return ["ConversationSummary|1 summary 9"];
        }
      }
      class du extends ro {
        constructor(t) {
          (super(),
            (this.summarizedMessages = []),
            (this.summary = ""),
            (this.windowTail = 0),
            (this.summaryMessage = new Uint8Array(0)),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new du().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new du().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new du().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(du, t, r);
        }
        static $() {
          return [
            "ConversationSummaryArchive|1 summarized_messages 12*|2 summary 9|3 window_tail 13|4 summary_message 12",
          ];
        }
      }
      class hu extends ro {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.label = ""),
            (this.estimatedTokens = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new hu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new hu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new hu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(hu, t, r);
        }
        static $() {
          return [
            "PromptTokenBreakdownCategory|1 id 9|2 label 9|3 estimated_tokens 13|4 character_count 13?",
          ];
        }
      }
      class _u extends ro {
        constructor(t) {
          (super(),
            (this.totalUsedTokens = 0),
            (this.maxTokens = 0),
            (this.categories = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_u, t, r);
        }
        static $() {
          return [
            "PromptTokenBreakdownSnapshot|1 total_used_tokens 13|2 max_tokens 13|3 categories #0*",
            hu,
          ];
        }
      }
      class gu extends ro {
        constructor(t) {
          (super(),
            (this.sourceType = ""),
            (this.messageIndex = 0),
            (this.contentPath = ""),
            (this.startOffset = 0),
            (this.endOffset = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new gu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new gu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new gu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(gu, t, r);
        }
        static $() {
          return [
            "PromptContextSourceRef|1 source_type 9|3 message_index 13|4 content_path 9|5 start_offset 13|6 end_offset 13",
          ];
        }
      }
      class pu extends ro {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.kind = ""),
            (this.label = ""),
            (this.categoryId = ""),
            (this.estimatedTokens = 0),
            (this.characterCount = 0),
            (this.contentAvailable = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new pu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new pu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new pu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(pu, t, r);
        }
        static $() {
          return [
            "PromptContextNode|1 id 9|2 parent_id 9?|3 kind 9|4 label 9|5 category_id 9|6 estimated_tokens 13|7 character_count 13|9 content_available 8|11 source #0?|12 inline_content 9?",
            gu,
          ];
        }
      }
      class Ju extends ro {
        constructor(t) {
          (super(), (this.schemaVersion = 0), (this.nodes = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ju().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ju().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ju().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ju, t, r);
        }
        static $() {
          return ["PromptContextUsageTree|1 schema_version 13|2 nodes #0*", pu];
        }
      }
      class wu extends ro {
        constructor(t) {
          (super(), (this.usedTokens = 0), (this.maxTokens = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new wu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new wu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new wu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(wu, t, r);
        }
        static $() {
          return [
            "ConversationTokenDetails|1 used_tokens 13|2 max_tokens 13|3 breakdown #0?|4 prompt_context_usage_tree #1?",
            _u,
            Ju,
          ];
        }
      }
      class Cu extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Cu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Cu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Cu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Cu, t, r);
        }
        static $() {
          return ["FileState|1 content 9?|2 initial_content 9?"];
        }
      }
      class Su extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Su().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Su().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Su().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Su, t, r);
        }
        static $() {
          return ["FileStateStructure|1 content 12?|2 initial_content 12?"];
        }
      }
      class yu extends ro {
        constructor(t) {
          (super(),
            (this.durationMs = n.M.zero),
            (this.timestampMs = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new yu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new yu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new yu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(yu, t, r);
        }
        static $() {
          return ["StepTiming|1 duration_ms 4|2 timestamp_ms 4"];
        }
      }
      class Bu extends ro {
        constructor(t) {
          (super(), (this.completedTurnCountCapped = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Bu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Bu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Bu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Bu, t, r);
        }
        static $() {
          return [
            "TurnTelemetryState|1 completed_turn_count_capped 13|2 last_completed_turn_timestamp_ms 4?|3 last_non_sharing_commit_timestamp_ms 4?|4 privacy_recorded_since_ms 4?|5 privacy_recorded_root_prompt_count 13?|6 privacy_recorded_root_prompt_tail 4?",
          ];
        }
      }
      class qu extends ro {
        constructor(t) {
          (super(),
            (this.runId = ""),
            (this.status = fo.UNSPECIFIED),
            (this.startedAtMs = n.M.zero),
            (this.attemptCount = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qu, t, r);
        }
        static $() {
          return [
            "TurnRunRecord|1 run_id 9|2 status #0|3 started_at_ms 4|4 finished_at_ms 4?|5 attempt_count 13|6 interrupt_reason #1?",
            fo,
            ho,
          ];
        }
      }
      class bu extends ro {
        constructor(t) {
          (super(),
            (this.rootPromptMessagesJson = []),
            (this.turns = []),
            (this.todos = []),
            (this.pendingToolCalls = []),
            (this.fileStates = {}),
            (this.summaryArchives = []),
            (this.plans = {}),
            (this.communicateUpdateHistory = []),
            (this.communicateUpdateStatesByParentToolCallId = {}),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new bu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new bu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new bu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(bu, t, r);
        }
        static $() {
          return [
            "ConversationState|1 root_prompt_messages_json 9*|8 turns #0*|3 todos #1*|4 pending_tool_calls 9*|5 token_details #2|6 summary #3?|7 plan #4?|9 summary_archive #5?|10 file_states 9,#6|11 summary_archives #5*|12 plans 9,#7|13 communicate_update_history #8*|14 communicate_update_final_summary 9?|15 communicate_update_completed_subtitle 9?|16 communicate_update_states_by_parent_tool_call_id 9,#9",
            su,
            k.kW,
            wu,
            fu,
            eu,
            du,
            Cu,
            nu,
            xu,
            Pu,
          ];
        }
      }
      class xu extends ro {
        constructor(t) {
          (super(), (this.step = ""), (this.messageIndex = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xu, t, r);
        }
        static $() {
          return ["CommunicateUpdateHistoryEntry|1 step 9|3 message_index 13"];
        }
      }
      class Pu extends ro {
        constructor(t) {
          (super(), (this.history = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Pu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Pu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Pu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Pu, t, r);
        }
        static $() {
          return [
            "CommunicateUpdateTurnState|1 history #0*|2 final_summary 9?|3 completed_subtitle 9?",
            xu,
          ];
        }
      }
      class vu extends ro {
        constructor(t) {
          (super(),
            (this.createdTimestampMs = n.M.zero),
            (this.lastUsedTimestampMs = n.M.zero),
            (this.environment = i.dU.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new vu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new vu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new vu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(vu, t, r);
        }
        static $() {
          return [
            "SubagentPersistedState|1 conversation_state #0|2 created_timestamp_ms 4|3 last_used_timestamp_ms 4|4 subagent_type #1|5 model_id 9?|6 environment #2|7 cloud_subagent #3?|8 first_class_bc_id 9?|9 cloud_requested_environment_build_id 9?|10 machine #4?|11 attached_video_unavailable #5?",
            Tu,
            i._L,
            i.dU,
            Eu,
            So,
            $u,
          ];
        }
      }
      class $u extends ro {
        constructor(t) {
          (super(), (this.videoPaths = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($u, t, r);
        }
        static $() {
          return ["AttachedVideoUnavailable|1 video_paths 9*"];
        }
      }
      class Eu extends ro {
        constructor(t) {
          (super(), (this.bcId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Eu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Eu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Eu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Eu, t, r);
        }
        static $() {
          return ["CloudSubagentReference|1 bc_id 9|2 transcript_path 9?"];
        }
      }
      class Iu extends ro {
        constructor(t) {
          (super(), (this.repoPath = ""), (this.branchName = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Iu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Iu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Iu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Iu, t, r);
        }
        static $() {
          return ["TrackedGitRepo|1 repo_path 9|2 branch_name 9"];
        }
      }
      class Tu extends ro {
        constructor(t) {
          (super(),
            (this.rootPromptMessagesJson = []),
            (this.turns = []),
            (this.todos = []),
            (this.pendingToolCalls = []),
            (this.previousWorkspaceUris = []),
            (this.fileStates = {}),
            (this.fileStatesV2 = {}),
            (this.summaryArchives = []),
            (this.turnTimings = []),
            (this.subagentStates = {}),
            (this.selfSummaryCount = 0),
            (this.readPaths = []),
            (this.plans = {}),
            (this.trackedGitRepoBranches = []),
            (this.communicateUpdateHistory = []),
            (this.subagentThreads = {}),
            (this.communicateUpdateStatesByParentToolCallId = {}),
            (this.subagentRunsByParentToolCallId = {}),
            (this.subagentStateRefs = {}),
            (this.completedAskQuestionToolCallIds = []),
            (this.durableSkillBlocks = []),
            (this.recentUserMessageIds = []),
            (this.mentionedAgentIds = []),
            (this.voiceCallUtterances = []),
            (this.voiceCallTimeTaskIds = []),
            (this.writesVoiceCallUtterances = !1),
            (this.threadSummaries = {}),
            (this.recentThreadReplies = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Tu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Tu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Tu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Tu, t, r);
        }
        static $() {
          return [
            "ConversationStateStructure|1 root_prompt_messages_json 12*|8 turns 12*|3 todos 12*|4 pending_tool_calls 9*|5 token_details #0|6 summary 12?|7 plan 12?|9 previous_workspace_uris 9*|10 mode #1?|11 summary_archive 12?|12 file_states 9,12|15 file_states_v2 9,#2|13 summary_archives 12*|14 turn_timings #3*|16 subagent_states 9,#4|17 self_summary_count 13|18 read_paths 9*|19 active_branch_name 9?|20 plans 9,#5|21 tracked_git_repo_branches #6*|22 agent_type 9?|23 communicate_update_history #7*|24 subagent_threads 9,9|25 communicate_update_final_summary 9?|28 communicate_update_completed_subtitle 9?|29 communicate_update_states_by_parent_tool_call_id 9,#8|30 subagent_runs_by_parent_tool_call_id 9,#9|26 conversation_started_timestamp_ms 4?|27 conversation_started_time_zone 9?|31 subagent_state_refs 9,12|32 goal_state #10?|33 is_root_project_conversation 8?|34 completed_ask_question_tool_call_ids 9*|35 durable_skill_blocks 9*|36 durable_custom_mode_id 9?|37 message_count_at_last_compaction 13?|38 recent_user_message_ids 9*|39 recent_user_message_ids_older_turn_count 13?|40 turn_telemetry #11?|42 mentioned_agent_ids 9*|43 voice_call_utterances #12*|44 voice_call_pending_answer #13?|45 voice_call_time_task_ids 9*|46 writes_voice_call_utterances 8|47 voice_calls_read_utterances 8?|49 user_time_zone 9?|50 project_coordinator_system_section 9?|51 project_coordinator_system_section_communication_rules 8?|52 last_run #14?|53 thread_summaries 9,#15|54 recent_thread_replies #16*|55 turns_cleared 8?|56 project_prompt_turn_count 13?",
            wu,
            so,
            Su,
            yu,
            vu,
            nu,
            Iu,
            xu,
            Pu,
            Vo,
            iu,
            Bu,
            Au,
            Du,
            qu,
            Ru,
            ku,
          ];
        }
      }
      class ku extends ro {
        constructor(t) {
          (super(), (this.messageId = ""), (this.rootId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ku().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ku().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ku().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ku, t, r);
        }
        static $() {
          return ["ThreadReply|1 message_id 9|2 root_id 9"];
        }
      }
      class Ru extends ro {
        constructor(t) {
          (super(),
            (this.replyCount = 0),
            (this.lastReplyAtMs = n.M.zero),
            (this.preview = ""),
            (this.participantIds = []),
            (this.createdAtMs = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ru().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ru().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ru().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ru, t, r);
        }
        static $() {
          return [
            "ThreadSummary|1 reply_count 13|2 last_reply_at_ms 4|3 preview 9|4 participant_ids 9*|5 created_at_ms 4",
          ];
        }
      }
      class Au extends ro {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.kind = Uu.UNSPECIFIED),
            (this.text = ""),
            (this.answersMessageIds = []),
            (this.failed = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Au().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Au().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Au().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Au, t, r);
        }
        static $() {
          return [
            "VoiceCallUtterance|1 id 9|2 kind #0|3 text 9|4 answers_message_ids 9*|5 failed 8",
            Uu,
          ];
        }
      }
      var Uu = (0, a.QT)(
        e.C,
        to,
        "VoiceCallUtterance.Kind",
        [
          [0, "UNSPECIFIED"],
          [1, "SEND"],
          [2, "TERMINAL"],
        ],
        1,
      );
      class Du extends ro {
        constructor(t) {
          (super(),
            (this.messageIds = []),
            (this.readsUtterances = !1),
            (this.endedOnSend = !1),
            (this.reopenedTerminalId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Du().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Du().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Du().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Du, t, r);
        }
        static $() {
          return [
            "VoiceCallPendingAnswer|1 message_ids 9*|2 reads_utterances 8|3 ended_on_send 8|4 reopened_terminal_id 9",
          ];
        }
      }
      class Nu extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Nu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Nu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Nu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Nu, t, r);
        }
        static $() {
          return ["ThinkingDetails"];
        }
      }
      class Mu extends ro {
        constructor(t) {
          (super(), (this.bearerToken = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Mu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Mu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Mu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Mu, t, r);
        }
        static $() {
          return ["ClientLlmGatewayCredential|1 bearer_token 9"];
        }
      }
      class Lu extends ro {
        constructor(t) {
          (super(),
            (this.modelId = ""),
            (this.displayModelId = ""),
            (this.displayName = ""),
            (this.displayNameShort = ""),
            (this.aliases = []),
            (this.credentials = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Lu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Lu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Lu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Lu, t, r);
        }
        static $() {
          return [
            "ModelDetails|1 model_id 9|3 display_model_id 9|4 display_name 9|5 display_name_short 9|6 aliases 9*|2 thinking_details #0?|7 max_mode 8?|8 api_key_credentials #1 credentials|9 azure_credentials #2 credentials|10 bedrock_credentials #3 credentials",
            Nu,
            Xi.G0,
            Xi.ih,
            Xi.R4,
          ];
        }
      }
      class ju extends ro {
        constructor(t) {
          (super(),
            (this.subagentType = ""),
            (this.selection = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ju().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ju().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ju().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ju, t, r);
        }
        static $() {
          return [
            "SubagentModelOverride|1 subagent_type 9|2 model #0 selection|3 inherit 8 selection|4 disabled 8 selection",
            Xi.G4,
          ];
        }
      }
      class Fu extends ro {
        constructor(t) {
          (super(),
            (this.id = new Uint8Array(0)),
            (this.value = new Uint8Array(0)),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Fu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Fu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Fu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Fu, t, r);
        }
        static $() {
          return ["PreFetchedBlob|1 id 12|2 value 12"];
        }
      }
      class Ou extends ro {
        constructor(t) {
          (super(),
            (this.selectedSubagentModels = []),
            (this.selectedSubagentModelDetails = []),
            (this.preFetchedBlobs = []),
            (this.subagentModelOverrides = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ou().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ou().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ou().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ou, t, r);
        }
        static $() {
          return [
            "AgentRunRequest|1 conversation_state #0|2 action #1|3 model_details #2|9 requested_model #3?|4 mcp_tools #4|5 conversation_id 9?|6 mcp_file_system_options #5?|7 skill_options #6?|8 custom_system_prompt 9?|11 subagent_type_name 9?|12 exclude_workspace_context 8?|13 harness 9?|14 selected_subagent_models #3*|15 selected_subagent_model_details #2*|16 conversation_group_id 9?|17 pre_fetched_blobs #7*|18 dev_raw_model_slug 9?|19 client_supports_inline_images 8?|20 subagent_model_overrides #8*|21 can_create_cloud_subagents 8?|22 suppress_subagent_progress_update_tool 8?|23 client_supports_send_to_user 8?|24 computer_use_coordinate_mode 9?|25 run_id 9?|26 agent_session_id 9?|28 client_supports_routed_model_update 8?|29 system_prompt_spec #9?|30 client_llm_gateway_credential #10?|31 client_supports_preview_card 8?|32 started_as_new_project 8?|33 first_project_onboarding 8?|34 next_interaction_query_id 13?|35 voice_call_notes #11?|36 transcript_parent_conversation_id 9?|37 emit_model_call_usage 8?|38 run_limits #12?",
            Tu,
            Ho,
            Lu,
            Xi.G4,
            Yi.Or,
            Yi.Is,
            Ki.uw,
            Fu,
            ju,
            Zi.$,
            Mu,
            i.OT,
            Gu,
          ];
        }
      }
      class Gu extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Gu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Gu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Gu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Gu, t, r);
        }
        static $() {
          return [
            "RunLimits|1 max_steps 13?|2 max_output_tokens 4?|3 used_steps 13?|4 used_output_tokens 4?",
          ];
        }
      }
      class Hu extends ro {
        constructor(t) {
          (super(), (this.text = ""), (this.isServerNotice = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Hu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Hu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Hu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Hu, t, r);
        }
        static $() {
          return ["TextDeltaUpdate|1 text 9|2 is_server_notice 8"];
        }
      }
      class Qu extends ro {
        constructor(t) {
          (super(), (this.displayName = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Qu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Qu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Qu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Qu, t, r);
        }
        static $() {
          return ["RoutedModelUpdate|1 display_name 9"];
        }
      }
      class Wu extends ro {
        constructor(t) {
          (super(), (this.callId = ""), (this.modelCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Wu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Wu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Wu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Wu, t, r);
        }
        static $() {
          return ["ToolCallStartedUpdate|1 call_id 9|2 tool_call #0|3 model_call_id 9", Do];
        }
      }
      class zu extends ro {
        constructor(t) {
          (super(), (this.callId = ""), (this.modelCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new zu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new zu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new zu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(zu, t, r);
        }
        static $() {
          return ["ToolCallCompletedUpdate|1 call_id 9|2 tool_call #0|3 model_call_id 9", Do];
        }
      }
      class Ku extends ro {
        constructor(t) {
          (super(), (this.callId = ""), (this.modelCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ku().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ku().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ku().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ku, t, r);
        }
        static $() {
          return ["ToolCallDeltaUpdate|1 call_id 9|2 tool_call_delta #0|3 model_call_id 9", Oo];
        }
      }
      class Vu extends ro {
        constructor(t) {
          (super(),
            (this.callId = ""),
            (this.argsTextDelta = ""),
            (this.modelCallId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Vu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Vu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Vu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Vu, t, r);
        }
        static $() {
          return [
            "PartialToolCallUpdate|1 call_id 9|2 tool_call #0|3 args_text_delta 9|4 model_call_id 9",
            Do,
          ];
        }
      }
      class Xu extends ro {
        constructor(t) {
          (super(), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Xu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Xu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Xu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Xu, t, r);
        }
        static $() {
          return ["ThinkingDeltaUpdate|1 text 9|2 thinking_style #0?", _o];
        }
      }
      class Yu extends ro {
        constructor(t) {
          (super(), (this.thinkingDurationMs = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Yu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Yu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Yu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Yu, t, r);
        }
        static $() {
          return ["ThinkingCompletedUpdate|1 thinking_duration_ms 5|2 narration 8?"];
        }
      }
      class Zu extends ro {
        constructor(t) {
          (super(), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Zu().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Zu().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Zu().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Zu, t, r);
        }
        static $() {
          return ["ThinkingNoteUpdate|1 text 9|2 worker_id 9?|3 clear 8?"];
        }
      }
      class tc extends ro {
        constructor(t) {
          (super(), (this.tokens = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new tc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new tc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new tc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(tc, t, r);
        }
        static $() {
          return ["TokenDeltaUpdate|1 tokens 5"];
        }
      }
      class rc extends ro {
        constructor(t) {
          (super(), (this.summary = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new rc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new rc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new rc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(rc, t, r);
        }
        static $() {
          return ["SummaryUpdate|1 summary 9"];
        }
      }
      class sc extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new sc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new sc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new sc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(sc, t, r);
        }
        static $() {
          return ["SummaryStartedUpdate"];
        }
      }
      class ec extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ec().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ec().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ec().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ec, t, r);
        }
        static $() {
          return ["HeartbeatUpdate"];
        }
      }
      class nc extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new nc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new nc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new nc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(nc, t, r);
        }
        static $() {
          return ["SummaryCompletedUpdate|1 hook_message 9?|2 failed 8?|3 fallback 8?"];
        }
      }
      class ic extends ro {
        constructor(t) {
          (super(), (this.event = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ic().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ic().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ic().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ic, t, r);
        }
        static $() {
          return [
            "ShellOutputDeltaUpdate|1 stdout #0 event|2 stderr #1 event|3 exit #2 event|4 start #3 event",
            o.o0,
            o.Db,
            o.vb,
            o.tD,
          ];
        }
      }
      class oc extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new oc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new oc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new oc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(oc, t, r);
        }
        static $() {
          return [
            "TurnEndedUpdate|1 input_tokens 3?|2 output_tokens 3?|3 cache_read_tokens 3?|4 cache_write_tokens 3?|5 reasoning_tokens 3?|6 ended_at_ms 4?|7 estimated_cost #0?",
            ac,
          ];
        }
      }
      class ac extends ro {
        constructor(t) {
          (super(),
            (this.rawCostCents = 0),
            (this.chargedCents = 0),
            (this.source = go.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ac().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ac().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ac().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ac, t, r);
        }
        static $() {
          return ["EstimatedCost|1 raw_cost_cents 1|2 charged_cents 1|3 source #0", go];
        }
      }
      class uc extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new uc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new uc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new uc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(uc, t, r);
        }
        static $() {
          return ["UserMessageAppendedUpdate|1 user_message #0", za];
        }
      }
      class cc extends ro {
        constructor(t) {
          (super(), (this.stepId = n.M.zero), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new cc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new cc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new cc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(cc, t, r);
        }
        static $() {
          return ["StepStartedUpdate|1 step_id 4"];
        }
      }
      class lc extends ro {
        constructor(t) {
          (super(), (this.callCount = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new lc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new lc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new lc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(lc, t, r);
        }
        static $() {
          return ["ToolRequestsListedUpdate|1 call_count 13"];
        }
      }
      class mc extends ro {
        constructor(t) {
          (super(),
            (this.stepId = n.M.zero),
            (this.stepDurationMs = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new mc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new mc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new mc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(mc, t, r);
        }
        static $() {
          return ["StepCompletedUpdate|1 step_id 4|2 step_duration_ms 3"];
        }
      }
      class fc extends ro {
        constructor(t) {
          (super(),
            (this.modelCallId = ""),
            (this.inputTokens = n.M.zero),
            (this.outputTokens = n.M.zero),
            (this.cacheReadTokens = n.M.zero),
            (this.cacheWriteTokens = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new fc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new fc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new fc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(fc, t, r);
        }
        static $() {
          return [
            "ModelCallCompletedUpdate|1 model_call_id 9|2 input_tokens 3|3 output_tokens 3|4 cache_read_tokens 3|5 cache_write_tokens 3|6 reasoning_tokens 3?",
          ];
        }
      }
      class dc extends ro {
        constructor(t) {
          (super(), (this.path = ""), (this.branchName = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new dc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new dc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new dc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(dc, t, r);
        }
        static $() {
          return ["ActiveBranchChange|1 path 9|2 branch_name 9"];
        }
      }
      class hc extends ro {
        constructor(t) {
          (super(), (this.id = ""), (this.label = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new hc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new hc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new hc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(hc, t, r);
        }
        static $() {
          return ["FeedbackRequestCategory|1 id 9|2 label 9"];
        }
      }
      class _c extends ro {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.prompt = ""),
            (this.categories = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_c, t, r);
        }
        static $() {
          return ["FeedbackRequestCategoryGroup|1 id 9|2 prompt 9|3 categories #0*", hc];
        }
      }
      class gc extends ro {
        constructor(t) {
          (super(),
            (this.requestId = ""),
            (this.categories = []),
            (this.categoryGroups = []),
            (this.showFormImmediately = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new gc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new gc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new gc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(gc, t, r);
        }
        static $() {
          return [
            "FeedbackRequestUpdate|1 request_id 9|2 canonical_model_name 9?|3 categories #0*|4 category_groups #1*|5 show_form_immediately 8|6 title 9?|7 negative_title 9?|8 comment_placeholder 9?",
            hc,
            _c,
          ];
        }
      }
      class pc extends ro {
        constructor(t) {
          (super(),
            (this.displayOrder = po.UNSPECIFIED),
            (this.parentInvocationId = ""),
            (this.alternateInvocationId = ""),
            (this.parentResponse = ""),
            (this.comparisonConfigId = ""),
            (this.alternateModelId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new pc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new pc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new pc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(pc, t, r);
        }
        static $() {
          return [
            "ResponseComparisonStarted|1 display_order #0|2 parent_invocation_id 9|3 alternate_invocation_id 9|4 parent_response 9|5 comparison_config_id 9|6 alternate_model_id 9",
            po,
          ];
        }
      }
      class Jc extends ro {
        constructor(t) {
          (super(), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Jc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Jc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Jc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Jc, t, r);
        }
        static $() {
          return ["ResponseComparisonTextDelta|1 text 9"];
        }
      }
      class wc extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new wc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new wc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new wc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(wc, t, r);
        }
        static $() {
          return ["ResponseComparisonCompleted"];
        }
      }
      class Cc extends ro {
        constructor(t) {
          (super(), (this.reason = Jo.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Cc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Cc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Cc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Cc, t, r);
        }
        static $() {
          return ["ResponseComparisonSkipped|1 reason #0", Jo];
        }
      }
      class Sc extends ro {
        constructor(t) {
          (super(),
            (this.comparisonId = ""),
            (this.event = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Sc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Sc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Sc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Sc, t, r);
        }
        static $() {
          return [
            "ResponseComparisonUpdate|1 comparison_id 9|2 started #0 event|3 text_delta #1 event|4 completed #2 event|5 skipped #3 event",
            pc,
            Jc,
            wc,
            Cc,
          ];
        }
      }
      class yc extends ro {
        constructor(t) {
          (super(), (this.message = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new yc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new yc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new yc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(yc, t, r);
        }
        static $() {
          return [
            "InteractionUpdate|1 text_delta #0 message|7 partial_tool_call #1 message|15 tool_call_delta #2 message|2 tool_call_started #3 message|3 tool_call_completed #4 message|4 thinking_delta #5 message|5 thinking_completed #6 message|6 user_message_appended #7 message|8 token_delta #8 message|9 summary #9 message|10 summary_started #10 message|11 summary_completed #11 message|12 shell_output_delta #12 message|13 heartbeat #13 message|14 turn_ended #14 message|16 step_started #15 message|17 step_completed #16 message|27 tool_requests_listed #17 message|19 post_request_prompt #18 message|20 active_branch_change #19 message|21 feedback_request #20 message|22 response_comparison #21 message|23 context_injection_state #22 message|24 routed_model #23 message|26 grok_bot_nudge #24 message|28 thinking_note #25 message|30 voice_call_utterance #26 message|31 model_call_completed #27 message|25 message_started_at_ms 4?",
            Hu,
            Vu,
            Ku,
            Wu,
            zu,
            Xu,
            Yu,
            uc,
            tc,
            rc,
            sc,
            nc,
            ic,
            ec,
            oc,
            cc,
            mc,
            lc,
            qc,
            dc,
            gc,
            Sc,
            Bc,
            Qu,
            bc,
            Zu,
            Au,
            fc,
          ];
        }
      }
      class Bc extends ro {
        constructor(t) {
          (super(), (this.injectionId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Bc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Bc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Bc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Bc, t, r);
        }
        static $() {
          return ["ContextInjectionStateUpdate|1 injection_id 9|2 state #0", ya];
        }
      }
      class qc extends ro {
        constructor(t) {
          (super(),
            (this.title = ""),
            (this.message = ""),
            (this.buttonLabel = ""),
            (this.buttonUrl = ""),
            (this.buttonAction = wo.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qc, t, r);
        }
        static $() {
          return [
            "PostRequestPromptUpdate|1 title 9|2 message 9|3 button_label 9|4 button_url 9|5 button_action #0",
            wo,
          ];
        }
      }
      class bc extends ro {
        constructor(t) {
          (super(),
            (this.job = ""),
            (this.description = ""),
            (this.showNumber = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new bc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new bc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new bc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(bc, t, r);
        }
        static $() {
          return ["GrokBotNudgeUpdate|1 job 9|2 description 9|3 show_number 13"];
        }
      }
      class xc extends ro {
        constructor(t) {
          (super(), (this.id = 0), (this.query = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xc, t, r);
        }
        static $() {
          return [
            "InteractionQuery|1 id 13|2 web_search_request_query #0 query|3 ask_question_interaction_query #1 query|4 switch_mode_request_query #2 query|7 create_plan_request_query #3 query|8 setup_vm_environment_args #4 query|9 web_fetch_request_query #5 query|10 pr_management_request_query #6 query|11 mcp_auth_request_query #7 query|12 generate_image_request_query #8 query|13 replace_env_args #9 query|14 connect_scm_request_query #10 query",
            Jt.KL,
            vc,
            Pt.Nc,
            pt.vR,
            Ft.BI,
            rr.Un,
            nr.DY,
            ir.uL,
            vt.Uj,
            Gr.TO,
            Rs.$1,
          ];
        }
      }
      class Pc extends ro {
        constructor(t) {
          (super(), (this.id = 0), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Pc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Pc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Pc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Pc, t, r);
        }
        static $() {
          return [
            "InteractionResponse|1 id 13|2 web_search_request_response #0 result|3 ask_question_interaction_response #1 result|4 switch_mode_request_response #2 result|7 create_plan_request_response #3 result|8 setup_vm_environment_result #4 result|9 web_fetch_request_response #5 result|10 pr_management_result #6 result|11 mcp_auth_request_response #7 result|12 generate_image_request_response #8 result|13 replace_env_result #9 result|14 connect_scm_request_response #10 result|15 send_message_reply_response #11 result",
            Jt.lI,
            $c,
            Pt.w$,
            pt.gz,
            Ft.r$,
            rr.fS,
            nr.HL,
            ir.h,
            vt.vW,
            Gr.dV,
            Rs.qG,
            ps,
          ];
        }
      }
      class vc extends ro {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new vc().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new vc().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new vc().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(vc, t, r);
        }
        static $() {
          return ["AskQuestionInteractionQuery|1 args #0|2 tool_call_id 9", Bt.ju];
        }
      }
      class $c extends ro {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($c, t, r);
        }
        static $() {
          return ["AskQuestionInteractionResponse|1 result #0", Bt.tz];
        }
      }
    },
    "../proto/dist/generated/agent/v1/agent_skills_pb.js"(t, r, s) {
      s.d(r, { N: () => o });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(),
            (this.fullPath = ""),
            (this.content = ""),
            (this.description = ""),
            (this.environments = []),
            (this.disabledEnvironments = []),
            (this.disableModelInvocation = !1),
            (this.globs = []),
            (this.scopedTo = []),
            (this.argumentHint = ""),
            (this.disableUserInvocation = !1),
            (this.hostDeclared = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return [
            "AgentSkill|1 full_path 9|2 content 9|3 description 9|4 parse_error 9?|5 environments 9*|6 disabled_environments 9*|7 git_remote_origin 9?|8 disable_model_invocation 8|9 plugin 9?|10 marketplace 9?|11 plugin_id 9?|12 marketplace_id 9?|13 globs 9*|14 scoped_to 9*|15 argument_hint 9|16 disable_user_invocation 8|1000 host_declared 8",
          ];
        }
      }
    },
    "../proto/dist/generated/agent/v1/ai_attribution_tool_pb.js"(t, r, s) {
      s.d(r, { Zc: () => u, ex: () => m });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/generated/agent/v1/utils_pb.js"),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(), (this.filePaths = []), (this.commitHashes = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return [
            "AiAttributionArgs|5 file_paths 9*|2 start_line 5?|3 end_line 5?|6 commit_hashes 9*|7 output_mode 9?|9 max_commits 5?|10 include_line_ranges 8?",
          ];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["AiAttributionResult|1 success #0 result|2 error #1 result", c, l];
        }
      }
      class c extends o {
        constructor(t) {
          (super(), (this.attributionText = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["AiAttributionSuccess|1 attribution_text 9|2 output_location #0?", n.pV];
        }
      }
      class l extends o {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["AiAttributionError|1 error 9"];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["AiAttributionToolCall|1 args #0|2 result #1", a, u];
        }
      }
    },
    "../proto/dist/generated/agent/v1/apply_agent_diff_tool_pb.js"(t, r, s) {
      s.d(r, { JU: () => a, y$: () => c });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      const i = "agent.v1.";
      class o extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return i;
        }
      }
      class a extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["ApplyAgentDiffToolCall|1 args #0|2 result #1", u, c];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.agentId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["ApplyAgentDiffArgs|1 agent_id 9"];
        }
      }
      class c extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["ApplyAgentDiffResult|1 success #0 result|2 error #1 result", l, d];
        }
      }
      class l extends o {
        constructor(t) {
          (super(), (this.appliedChanges = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["ApplyAgentDiffSuccess|1 applied_changes #0*", m];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), (this.path = ""), (this.changeType = f.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return [
            "AppliedAgentChange|1 path 9|2 change_type #0|3 before_content 9?|4 after_content 9?|5 error 9?|6 message_for_model 9?",
            f,
          ];
        }
      }
      var f = (0, n.QT)(
        e.C,
        i,
        "AppliedAgentChange.ChangeType",
        [
          [0, "UNSPECIFIED"],
          [1, "CREATED"],
          [2, "MODIFIED"],
          [3, "DELETED"],
        ],
        1,
      );
      class d extends o {
        constructor(t) {
          (super(), (this.error = ""), (this.appliedChanges = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["ApplyAgentDiffError|1 error 9|2 applied_changes #0*", m];
        }
      }
    },
    "../proto/dist/generated/agent/v1/ask_question_tool_pb.js"(t, r, s) {
      s.d(r, { OU: () => o, ju: () => a, ox: () => _, tz: () => m });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return ["AskQuestionToolCall|1 args #0|2 result #1", a, m];
        }
      }
      class a extends i {
        constructor(t) {
          (super(),
            (this.title = ""),
            (this.questions = []),
            (this.runAsync = !1),
            (this.asyncOriginalToolCallId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return [
            "AskQuestionArgs|1 title 9|2 questions #0*|5 run_async 8|6 async_original_tool_call_id 9",
            u,
          ];
        }
      }
      class u extends i {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.prompt = ""),
            (this.options = []),
            (this.allowMultiple = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return [
            "AskQuestionArgs.Question|1 id 9|2 prompt 9|3 options #0*|4 allow_multiple 8|5 prompt_markdown 9?",
            c,
          ];
        }
      }
      class c extends i {
        constructor(t) {
          (super(), (this.id = ""), (this.label = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["AskQuestionArgs.Option|1 id 9|2 label 9"];
        }
      }
      class l extends i {
        constructor(t) {
          (super(), (this.interactionId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["AskQuestionAsync|1 interaction_id 9"];
        }
      }
      class m extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return [
            "AskQuestionResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 async #3 result",
            f,
            h,
            _,
            l,
          ];
        }
      }
      class f extends i {
        constructor(t) {
          (super(), (this.answers = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["AskQuestionSuccess|1 answers #0*", d];
        }
      }
      class d extends i {
        constructor(t) {
          (super(),
            (this.questionId = ""),
            (this.selectedOptionIds = []),
            (this.freeformText = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return [
            "AskQuestionSuccess.Answer|1 question_id 9|2 selected_option_ids 9*|3 freeform_text 9",
          ];
        }
      }
      class h extends i {
        constructor(t) {
          (super(), (this.errorMessage = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["AskQuestionError|1 error_message 9"];
        }
      }
      class _ extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["AskQuestionRejected|1 reason 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/background_shell_exec_pb.js"(t, r, s) {
      s.d(r, {
        $P: () => c,
        Gv: () => g,
        LL: () => d,
        Lt: () => l,
        Of: () => f,
        Po: () => m,
        nt: () => h,
        tR: () => _,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/generated/agent/v1/shell_exec_pb.js"),
        i = s("../proto/dist/generated/agent/v1/sandbox_pb.js"),
        o = s("../proto/dist/generated/agent/v1/utils_pb.js"),
        a = s("../proto/dist/runtime/compact.js");
      class u extends a.HL {
        static get runtime() {
          return (0, a.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class c extends u {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.toolCallId = ""),
            (this.enableWriteShellStdinTool = !1),
            (this.skipApproval = !1),
            (this.adminCommandDenylist = []),
            (this.suppressStdinLogging = !1),
            (this.smartModeClassifierAllowed = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return [
            "BackgroundShellSpawnArgs|1 command 9|2 working_directory 9|3 tool_call_id 9|4 parsing_result #0|5 sandbox_policy #1?|6 enable_write_shell_stdin_tool 8|7 description 9?|8 classifier_result #2?|9 output_notification #3?|10 smart_mode_approval #4?|11 hook_approval_requirement #5?|12 skip_approval 8|13 conversation_id 9?|14 admin_command_denylist 9*|15 request_id 9?|16 suppress_stdin_logging 8|17 secret_scope_id 9?|18 smart_mode_classifier_allowed 8|19 desktop_lease_actor_id 9?",
            n.HO,
            i.Mw,
            n.E4,
            n.$F,
            o.UC,
            n.In,
          ];
        }
      }
      class l extends u {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return [
            "BackgroundShellSpawnResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 permission_denied #3 result|5 sandbox_unsupported #4 result",
            m,
            f,
            n.pZ,
            n.jn,
            n.rI,
          ];
        }
      }
      class m extends u {
        constructor(t) {
          (super(),
            (this.shellId = 0),
            (this.command = ""),
            (this.workingDirectory = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return [
            "BackgroundShellSpawnSuccess|1 shell_id 13|2 command 9|3 working_directory 9|4 pid 13?",
          ];
        }
      }
      class f extends u {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.error = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["BackgroundShellSpawnError|1 command 9|2 working_directory 9|3 error 9"];
        }
      }
      class d extends u {
        constructor(t) {
          (super(), (this.shellId = 0), (this.chars = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["WriteShellStdinArgs|1 shell_id 13|2 chars 9"];
        }
      }
      class h extends u {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["WriteShellStdinResult|1 success #0 result|2 error #1 result", _, g];
        }
      }
      class _ extends u {
        constructor(t) {
          (super(),
            (this.shellId = 0),
            (this.terminalFileLengthBeforeInputWritten = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["WriteShellStdinSuccess|1 shell_id 13|2 terminal_file_length_before_input_written 13"];
        }
      }
      class g extends u {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["WriteShellStdinError|1 error 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/computer_use_tool_pb.js"(t, r, s) {
      s.d(r, {
        Dh: () => u,
        EB: () => c,
        Gx: () => _,
        Jb: () => k,
        K5: () => f,
        OT: () => h,
        Wd: () => E,
        Z8: () => l,
        ho: () => p,
        ks: () => $,
        qA: () => T,
        t8: () => R,
        w3: () => a,
        xp: () => m,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      const i = "agent.v1.";
      class o extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return i;
        }
      }
      var a = (0, n.QT)(
          e.C,
          i,
          "MouseButton",
          [
            [0, "UNSPECIFIED"],
            [1, "LEFT"],
            [2, "RIGHT"],
            [3, "MIDDLE"],
            [4, "BACK"],
            [5, "FORWARD"],
          ],
          1,
        ),
        u = (0, n.QT)(
          e.C,
          i,
          "ScrollDirection",
          [
            [0, "UNSPECIFIED"],
            [1, "UP"],
            [2, "DOWN"],
            [3, "LEFT"],
            [4, "RIGHT"],
          ],
          1,
        ),
        c = (0, n.QT)(
          e.C,
          i,
          "KeyStroke",
          [
            [0, "UNSPECIFIED"],
            [1, "TAP"],
            [2, "DOWN"],
            [3, "UP"],
          ],
          1,
        ),
        l = (0, n.QT)(
          e.C,
          i,
          "ComputerUseDriver",
          [
            [0, "UNSPECIFIED"],
            [1, "XDOTOOL"],
            [2, "NATIVE_X11"],
          ],
          1,
        );
      class m extends o {
        constructor(t) {
          (super(), (this.x = 0), (this.y = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["Coordinate|1 x 5|2 y 5"];
        }
      }
      class f extends o {
        constructor(t) {
          (super(), (this.toolCallId = ""), (this.actions = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "ComputerUseArgs|1 tool_call_id 9|2 actions #0*|3 description 9?|4 bind_unmapped_characters 8?|5 desktop_lease_actor_id 9?|6 screenshot_settle_ms 5?|10 native_x11_driver #1?|11 mark_monitor_busy 8?|9 full_resolution_screenshot 8?|12 capture_name_prefix 9?|13 omit_inline_screenshot 8?|14 batch #2?|15 stale_frame_check 8?|16 lossy_screenshot_quality 5?",
            p,
            g,
            d,
          ];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.expectChangeSteps = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["ComputerUseBatch|1 allow_destructive 8?|2 expect_change_steps 5*"];
        }
      }
      class h extends o {
        constructor(t) {
          (super(), (this.bcId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["ComputerUseEndTurnArgs|1 bc_id 9"];
        }
      }
      class _ extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["ComputerUseEndTurnResult"];
        }
      }
      class g extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return [
            "NativeX11Driver|1 typing_delay_ms 5?|2 allow_fallback 8?|3 interpolate 8?|4 typing_words_per_minute 5?|5 max_move_ms 5?",
          ];
        }
      }
      class p extends o {
        constructor(t) {
          (super(), (this.action = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return [
            "ComputerUseAction|1 mouse_move #0 action|2 click #1 action|3 mouse_down #2 action|4 mouse_up #3 action|5 drag #4 action|6 scroll #5 action|7 type #6 action|8 key #7 action|9 wait #8 action|10 screenshot #9 action|11 cursor_position #10 action",
            J,
            w,
            C,
            S,
            y,
            B,
            q,
            b,
            x,
            P,
            v,
          ];
        }
      }
      class J extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return ["MouseMoveAction|1 coordinate #0", m];
        }
      }
      class w extends o {
        constructor(t) {
          (super(), (this.button = a.UNSPECIFIED), (this.count = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["ClickAction|1 coordinate #0?|2 button #1|3 count 5|4 modifier_keys 9?", m, a];
        }
      }
      class C extends o {
        constructor(t) {
          (super(), (this.button = a.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return ["MouseDownAction|1 button #0", a];
        }
      }
      class S extends o {
        constructor(t) {
          (super(), (this.button = a.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return ["MouseUpAction|1 button #0", a];
        }
      }
      class y extends o {
        constructor(t) {
          (super(), (this.path = []), (this.button = a.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(y, t, r);
        }
        static $() {
          return ["DragAction|1 path #0*|2 button #1|3 modifier_keys 9?", m, a];
        }
      }
      class B extends o {
        constructor(t) {
          (super(), (this.direction = u.UNSPECIFIED), (this.amount = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new B().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new B().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new B().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(B, t, r);
        }
        static $() {
          return ["ScrollAction|1 coordinate #0?|2 direction #1|3 amount 5|4 modifier_keys 9?", m, u];
        }
      }
      class q extends o {
        constructor(t) {
          (super(), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return ["TypeAction|1 text 9"];
        }
      }
      class b extends o {
        constructor(t) {
          (super(), (this.key = ""), (this.stroke = c.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new b().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new b().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new b().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(b, t, r);
        }
        static $() {
          return ["KeyAction|1 key 9|2 hold_duration_ms 5?|3 stroke #0", c];
        }
      }
      class x extends o {
        constructor(t) {
          (super(), (this.durationMs = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new x().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new x().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new x().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(x, t, r);
        }
        static $() {
          return ["WaitAction|1 duration_ms 5"];
        }
      }
      class P extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return ["ScreenshotAction"];
        }
      }
      class v extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new v().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new v().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new v().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(v, t, r);
        }
        static $() {
          return ["CursorPositionAction"];
        }
      }
      class $ extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($, t, r);
        }
        static $() {
          return ["ComputerUseResult|1 success #0 result|2 error #1 result", E, k];
        }
      }
      class E extends o {
        constructor(t) {
          (super(),
            (this.actionCount = 0),
            (this.durationMs = 0),
            (this.typing = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new E().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new E().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new E().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(E, t, r);
        }
        static $() {
          return [
            "ComputerUseSuccess|1 action_count 5|2 duration_ms 5|3 screenshot 9?|4 log 9?|5 screenshot_path 9?|6 cursor_position #0?|7 settle_ms 5?|9 driver #1?|10 monitor_busy_marked 8?|11 full_resolution_screenshot #2?|12 typing #3*|13 batch_stopped 8?",
            m,
            l,
            I,
            T,
          ];
        }
      }
      class I extends o {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.sha256 = ""),
            (this.sizeBytes = 0),
            (this.width = 0),
            (this.height = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new I().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new I().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new I().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(I, t, r);
        }
        static $() {
          return [
            "ComputerUseFullResolutionScreenshot|1 path 9|2 sha256 9|3 size_bytes 13|4 width 5|5 height 5",
          ];
        }
      }
      class T extends o {
        constructor(t) {
          (super(),
            (this.method = ""),
            (this.chars = 0),
            (this.atoms = 0),
            (this.typedAtoms = 0),
            (this.aborted = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new T().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new T().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new T().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(T, t, r);
        }
        static $() {
          return [
            "ComputerUseTyping|1 method 9|2 chars 5|3 atoms 5|4 typed_atoms 5|5 aborted 8|6 check 9?|7 verified 5?|8 unchecked 9?|9 landing 9?",
          ];
        }
      }
      class k extends o {
        constructor(t) {
          (super(),
            (this.error = ""),
            (this.actionCount = 0),
            (this.durationMs = 0),
            (this.typing = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new k().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new k().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new k().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(k, t, r);
        }
        static $() {
          return [
            "ComputerUseError|1 error 9|2 action_count 5|3 duration_ms 5|4 log 9?|5 screenshot 9?|6 screenshot_path 9?|7 driver #0?|8 monitor_busy_marked 8?|9 typing #1*|10 action_count_unknown 8?",
            l,
            T,
          ];
        }
      }
      class R extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new R().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new R().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new R().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(R, t, r);
        }
        static $() {
          return ["ComputerUseToolCall|1 args #0|2 result #1", f, $];
        }
      }
    },
    "../proto/dist/generated/agent/v1/connect_scm_tool_pb.js"(t, r, s) {
      s.d(r, { $1: () => p, O9: () => w, iO: () => g, ik: () => S, lB: () => C, qG: () => J });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.target = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return [
            "ConnectScmArgs|1 tool_call_id 9|2 github #0 target|3 gitlab #1 target|4 bitbucket #2 target|5 azure_devops #3 target|6 reconnect 8?|7 repo_url 9?|8 instance_host 9?",
            l,
            a,
            u,
            c,
          ];
        }
      }
      class a extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["ConnectScmGitlab|1 instance_id 9?"];
        }
      }
      class u extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["ConnectScmBitbucket|1 instance_id 9?"];
        }
      }
      class c extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["ConnectScmAzureDevops"];
        }
      }
      class l extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["ConnectScmGithub|1 repository #0|2 ghe_application 9?", m];
        }
      }
      class m extends i {
        constructor(t) {
          (super(), (this.owner = ""), (this.repo = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["ConnectScmGithubRepository|1 owner 9|2 repo 9"];
        }
      }
      class f extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "ConnectScmResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 scm_target 9?",
            d,
            h,
            _,
          ];
        }
      }
      class d extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["ConnectScmSuccess"];
        }
      }
      class h extends i {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["ConnectScmError|1 error 9"];
        }
      }
      class _ extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["ConnectScmRejected|1 reason 9"];
        }
      }
      class g extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["ConnectScmToolCall|1 args #0|2 result #1", o, f];
        }
      }
      class p extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return ["ConnectScmRequestQuery|1 args #0", o];
        }
      }
      class J extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return [
            "ConnectScmRequestResponse|1 approved #0 result|2 rejected #1 result|3 failed #2 result",
            w,
            C,
            S,
          ];
        }
      }
      class w extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["ConnectScmRequestResponse.Approved|1 scm_target 9?"];
        }
      }
      class C extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return ["ConnectScmRequestResponse.Rejected|1 reason 9|2 recorded_args #0?", o];
        }
      }
      class S extends i {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return ["ConnectScmRequestResponse.Failed|1 error 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/conversation_search_exec_pb.js"(t, r, s) {
      s.d(r, { $m: () => c, pT: () => l });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/runtime/compact.js");
      const o = "agent.v1.";
      class a extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return o;
        }
      }
      var u = (0, i.QT)(
        e.C,
        o,
        "ConversationSearchSource",
        [
          [0, "UNSPECIFIED"],
          [1, "LOCAL"],
          [2, "CLOUD_CACHE"],
        ],
        1,
      );
      class c extends a {
        constructor(t) {
          (super(), (this.query = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["ConversationSearchArgs|1 query 9|2 tool_call_id 9|3 limit 5?"];
        }
      }
      class l extends a {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["ConversationSearchResult|1 success #0 result|2 error #1 result", m, d];
        }
      }
      class m extends a {
        constructor(t) {
          (super(),
            (this.hits = []),
            (this.truncated = !1),
            (this.partial = !1),
            (this.rebuilding = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["ConversationSearchSuccess|1 hits #0*|2 truncated 8|3 partial 8|4 rebuilding 8", f];
        }
      }
      class f extends a {
        constructor(t) {
          (super(),
            (this.conversationId = ""),
            (this.title = ""),
            (this.source = u.UNSPECIFIED),
            (this.updatedAtMs = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "ConversationSearchHit|1 conversation_id 9|2 title 9|3 source #0|4 updated_at_ms 3|5 snippet 9?",
            u,
          ];
        }
      }
      class d extends a {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["ConversationSearchError|1 error 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/create_plan_tool_pb.js"(t, r, s) {
      s.d(r, { Ih: () => a, Jo: () => m, bK: () => l, gz: () => h, iY: () => f, vR: () => d });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/generated/agent/v1/todo_tool_pb.js"),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["CreatePlanToolCall|1 args #0|2 result #1", c, l];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.name = ""), (this.todos = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["Phase|1 name 9|2 todos #0*", n.kW];
        }
      }
      class c extends o {
        constructor(t) {
          (super(),
            (this.plan = ""),
            (this.todos = []),
            (this.overview = ""),
            (this.name = ""),
            (this.isProject = !1),
            (this.phases = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return [
            "CreatePlanArgs|1 plan 9|2 todos #0*|3 overview 9|4 name 9|5 is_project 8|6 phases #1*",
            n.kW,
            u,
          ];
        }
      }
      class l extends o {
        constructor(t) {
          (super(),
            (this.result = { case: void 0 }),
            (this.planUri = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["CreatePlanResult|1 success #0 result|2 error #1 result|3 plan_uri 9", m, f];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["CreatePlanSuccess"];
        }
      }
      class f extends o {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["CreatePlanError|1 error 9"];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["CreatePlanRequestQuery|1 args #0|2 tool_call_id 9", c];
        }
      }
      class h extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["CreatePlanRequestResponse|1 result #0", l];
        }
      }
    },
    "../proto/dist/generated/agent/v1/cursor_rules_pb.js"(t, r, s) {
      s.d(r, {
        DX: () => d,
        Xo: () => l,
        _u: () => m,
        f5: () => f,
        gv: () => a,
        i9: () => u,
        uT: () => c,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      const i = "agent.v1.";
      class o extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return i;
        }
      }
      var a = (0, n.QT)(
        e.C,
        i,
        "CursorRuleSource",
        [
          [0, "UNSPECIFIED"],
          [1, "TEAM"],
          [2, "USER"],
        ],
        1,
      );
      class u extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["CursorRuleTypeGlobal"];
        }
      }
      class c extends o {
        constructor(t) {
          (super(), (this.globs = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["CursorRuleTypeFileGlobs|1 globs 9*"];
        }
      }
      class l extends o {
        constructor(t) {
          (super(), (this.description = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["CursorRuleTypeAgentFetched|1 description 9"];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["CursorRuleTypeManuallyAttached"];
        }
      }
      class f extends o {
        constructor(t) {
          (super(), (this.type = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "CursorRuleType|1 global #0 type|2 file_globbed #1 type|3 agent_fetched #2 type|4 manually_attached #3 type",
            u,
            c,
            l,
            m,
          ];
        }
      }
      class d extends o {
        constructor(t) {
          (super(),
            (this.fullPath = ""),
            (this.content = ""),
            (this.source = a.UNSPECIFIED),
            (this.environments = []),
            (this.disabledEnvironments = []),
            (this.scopedTo = []),
            (this.frontmatter = ""),
            (this.warnings = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return [
            "CursorRule|1 full_path 9|2 content 9|3 type #0|4 source #1|5 git_remote_origin 9?|6 parse_error 9?|7 environments 9*|8 disabled_environments 9*|9 plugin 9?|10 marketplace 9?|11 plugin_id 9?|12 marketplace_id 9?|13 scoped_to 9*|14 frontmatter 9|15 is_required 8?|16 warnings 9*|17 body_omitted 8?|18 is_saved_user_rule 8?",
            f,
            a,
          ];
        }
      }
    },
    "../proto/dist/generated/agent/v1/delete_exec_pb.js"(t, r, s) {
      s.d(r, {
        GU: () => _,
        LX: () => m,
        Pi: () => u,
        QG: () => f,
        dn: () => a,
        fl: () => c,
        iq: () => h,
        n0: () => l,
        vX: () => d,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(), (this.path = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["DeleteArgs|1 path 9|2 tool_call_id 9"];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return [
            "DeleteResult|1 success #0 result|2 file_not_found #1 result|3 not_file #2 result|4 permission_denied #3 result|5 file_busy #4 result|6 rejected #5 result|7 error #6 result",
            c,
            l,
            m,
            f,
            d,
            h,
            _,
          ];
        }
      }
      class c extends o {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.deletedFile = ""),
            (this.fileSize = n.M.zero),
            (this.prevContent = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["DeleteSuccess|1 path 9|2 deleted_file 9|3 file_size 3|4 prev_content 9"];
        }
      }
      class l extends o {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["DeleteFileNotFound|1 path 9"];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), (this.path = ""), (this.actualType = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["DeleteNotFile|1 path 9|2 actual_type 9"];
        }
      }
      class f extends o {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.clientVisibleError = ""),
            (this.isReadonly = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["DeletePermissionDenied|1 path 9|2 client_visible_error 9|3 is_readonly 8"];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["DeleteFileBusy|1 path 9"];
        }
      }
      class h extends o {
        constructor(t) {
          (super(), (this.path = ""), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["DeleteRejected|1 path 9|2 reason 9"];
        }
      }
      class _ extends o {
        constructor(t) {
          (super(), (this.path = ""), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["DeleteError|1 path 9|2 error 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/diagnostics_exec_pb.js"(t, r, s) {
      s.d(r, {
        Ek: () => l,
        Ho: () => d,
        J6: () => h,
        Mu: () => _,
        RP: () => g,
        _B: () => c,
        a1: () => m,
        h_: () => u,
        oQ: () => f,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/generated/agent/v1/utils_pb.js"),
        i = s("../proto/dist/runtime/compact.js");
      const o = "agent.v1.";
      class a extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return o;
        }
      }
      var u = (0, i.QT)(
        e.C,
        o,
        "DiagnosticSeverity",
        [
          [0, "UNSPECIFIED"],
          [1, "ERROR"],
          [2, "WARNING"],
          [3, "INFORMATION"],
          [4, "HINT"],
        ],
        1,
      );
      class c extends a {
        constructor(t) {
          (super(), (this.path = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["DiagnosticsArgs|1 path 9|2 tool_call_id 9"];
        }
      }
      class l extends a {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return [
            "DiagnosticsResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 file_not_found #3 result|5 permission_denied #4 result",
            m,
            d,
            h,
            _,
            g,
          ];
        }
      }
      class m extends a {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.diagnostics = []),
            (this.totalDiagnostics = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["DiagnosticsSuccess|1 path 9|2 diagnostics #0*|3 total_diagnostics 5", f];
        }
      }
      class f extends a {
        constructor(t) {
          (super(),
            (this.severity = u.UNSPECIFIED),
            (this.message = ""),
            (this.source = ""),
            (this.code = ""),
            (this.isStale = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "Diagnostic|1 severity #0|2 range #1|3 message 9|4 source 9|5 code 9|6 is_stale 8",
            u,
            n.Q6,
          ];
        }
      }
      class d extends a {
        constructor(t) {
          (super(), (this.path = ""), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["DiagnosticsError|1 path 9|2 error 9"];
        }
      }
      class h extends a {
        constructor(t) {
          (super(), (this.path = ""), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["DiagnosticsRejected|1 path 9|2 reason 9"];
        }
      }
      class _ extends a {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["DiagnosticsFileNotFound|1 path 9"];
        }
      }
      class g extends a {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["DiagnosticsPermissionDenied|1 path 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/fetch_exec_pb.js"(t, r, s) {
      s.d(r, { UM: () => o, Uk: () => u, fk: () => c, uN: () => a });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(), (this.url = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return ["FetchArgs|1 url 9|2 tool_call_id 9"];
        }
      }
      class a extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["FetchResult|1 success #0 result|2 error #1 result", u, c];
        }
      }
      class u extends i {
        constructor(t) {
          (super(),
            (this.url = ""),
            (this.content = ""),
            (this.statusCode = 0),
            (this.contentType = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["FetchSuccess|1 url 9|2 content 9|3 status_code 5|4 content_type 9"];
        }
      }
      class c extends i {
        constructor(t) {
          (super(), (this.url = ""), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["FetchError|1 url 9|2 error 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/generate_image_tool_pb.js"(t, r, s) {
      s.d(r, { Uj: () => m, Uq: () => h, k4: () => a, l3: () => d, r9: () => l, vW: () => f });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(),
            (this.description = ""),
            (this.referenceImagePaths = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return [
            "GenerateImageArgs|1 description 9|2 file_path 9?|5 reference_image_paths 9*|6 aspect_ratio 9?",
          ];
        }
      }
      class a extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["GenerateImageResult|1 success #0 result|2 error #1 result", u, c];
        }
      }
      class u extends i {
        constructor(t) {
          (super(), (this.filePath = ""), (this.imageData = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["GenerateImageSuccess|1 file_path 9|2 image_data 9"];
        }
      }
      class c extends i {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["GenerateImageError|1 error 9"];
        }
      }
      class l extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["GenerateImageToolCall|1 args #0|2 result #1", o, a];
        }
      }
      class m extends i {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["GenerateImageRequestQuery|1 args #0|2 tool_call_id 9", o];
        }
      }
      class f extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["GenerateImageRequestResponse|1 approved #0 result|2 rejected #1 result", d, h];
        }
      }
      class d extends i {
        constructor(t) {
          (super(), (this.description = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["GenerateImageRequestResponse.Approved|1 description 9"];
        }
      }
      class h extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["GenerateImageRequestResponse.Rejected|1 reason 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/grep_exec_pb.js"(t, r, s) {
      s.d(r, {
        Qj: () => a,
        T7: () => h,
        Ud: () => u,
        Zp: () => _,
        _0: () => l,
        dx: () => p,
        sS: () => d,
        ts: () => c,
        uI: () => g,
        vD: () => m,
        xA: () => f,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/generated/agent/v1/sandbox_pb.js"),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(), (this.pattern = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return [
            "GrepArgs|1 pattern 9|2 path 9?|3 glob 9?|4 output_mode 9?|5 context_before 5?|6 context_after 5?|7 context 5?|8 case_insensitive 8?|9 type 9?|10 head_limit 5?|11 multiline 8?|12 sort 9?|13 sort_ascending 8?|14 tool_call_id 9|15 sandbox_policy #0?|16 offset 5?",
            n.Mw,
          ];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["GrepResult|1 success #0 result|2 error #1 result", l, c];
        }
      }
      class c extends o {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["GrepError|1 error 9"];
        }
      }
      class l extends o {
        constructor(t) {
          (super(),
            (this.pattern = ""),
            (this.path = ""),
            (this.outputMode = ""),
            (this.workspaceResults = {}),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return [
            "GrepSuccess|1 pattern 9|2 path 9|3 output_mode 9|4 workspace_results 9,#0|5 active_editor_result #0?",
            m,
          ];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["GrepUnionResult|1 count #0 result|2 files #1 result|3 content #2 result", f, h, _];
        }
      }
      class f extends o {
        constructor(t) {
          (super(),
            (this.counts = []),
            (this.totalFiles = 0),
            (this.totalMatches = 0),
            (this.clientTruncated = !1),
            (this.ripgrepTruncated = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "GrepCountResult|1 counts #0*|2 total_files 5|3 total_matches 5|4 client_truncated 8|5 ripgrep_truncated 8|6 head_limit_applied 5?|7 offset_applied 5?",
            d,
          ];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.file = ""), (this.count = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["GrepFileCount|1 file 9|2 count 5"];
        }
      }
      class h extends o {
        constructor(t) {
          (super(),
            (this.files = []),
            (this.totalFiles = 0),
            (this.clientTruncated = !1),
            (this.ripgrepTruncated = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return [
            "GrepFilesResult|1 files 9*|2 total_files 5|3 client_truncated 8|4 ripgrep_truncated 8|5 head_limit_applied 5?|6 offset_applied 5?",
          ];
        }
      }
      class _ extends o {
        constructor(t) {
          (super(),
            (this.matches = []),
            (this.totalLines = 0),
            (this.totalMatchedLines = 0),
            (this.clientTruncated = !1),
            (this.ripgrepTruncated = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return [
            "GrepContentResult|1 matches #0*|2 total_lines 5|3 total_matched_lines 5|4 client_truncated 8|5 ripgrep_truncated 8|6 head_limit_applied 5?|7 offset_applied 5?",
            g,
          ];
        }
      }
      class g extends o {
        constructor(t) {
          (super(), (this.file = ""), (this.matches = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["GrepFileMatch|1 file 9|2 matches #0*", p];
        }
      }
      class p extends o {
        constructor(t) {
          (super(),
            (this.lineNumber = 0),
            (this.content = ""),
            (this.contentTruncated = !1),
            (this.isContextLine = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return [
            "GrepContentMatch|1 line_number 5|2 content 9|3 content_truncated 8|4 is_context_line 8",
          ];
        }
      }
    },
    "../proto/dist/generated/agent/v1/hook_additional_context_pb.js"(t, r, s) {
      s.d(r, { C: () => o });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(), (this.hookEventName = ""), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return ["HookAdditionalContext|1 hook_event_name 9|2 content 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/ls_exec_pb.js"(t, r, s) {
      s.d(r, {
        PC: () => c,
        Y$: () => _,
        fv: () => u,
        k2: () => d,
        uj: () => f,
        ur: () => m,
        vq: () => l,
        xe: () => a,
        ze: () => h,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/generated/agent/v1/sandbox_pb.js"),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.ignore = []),
            (this.toolCallId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return [
            "LsArgs|1 path 9|2 ignore 9*|3 tool_call_id 9|4 sandbox_policy #0?|5 timeout_ms 13?",
            n.Mw,
          ];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return [
            "LsResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 timeout #3 result",
            c,
            f,
            d,
            h,
          ];
        }
      }
      class c extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["LsSuccess|1 directory_tree_root #0", l];
        }
      }
      class l extends o {
        constructor(t) {
          (super(),
            (this.absPath = ""),
            (this.childrenDirs = []),
            (this.childrenFiles = []),
            (this.childrenWereProcessed = !1),
            (this.fullSubtreeExtensionCounts = {}),
            (this.numFiles = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return [
            "LsDirectoryTreeNode|1 abs_path 9|2 children_dirs #0*|3 children_files #1*|4 children_were_processed 8|5 full_subtree_extension_counts 9,5|6 num_files 5",
            l,
            m,
          ];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), (this.name = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["LsDirectoryTreeNode.File|1 name 9|2 terminal_metadata #0?", _];
        }
      }
      class f extends o {
        constructor(t) {
          (super(), (this.path = ""), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["LsError|1 path 9|2 error 9"];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.path = ""), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["LsRejected|1 path 9|2 reason 9"];
        }
      }
      class h extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["LsTimeout|1 directory_tree_root #0", l];
        }
      }
      class _ extends o {
        constructor(t) {
          (super(), (this.lastCommands = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return [
            "TerminalMetadata|1 cwd 9?|2 last_commands #0*|3 last_modified_ms 3?|4 current_command #0?",
            g,
          ];
        }
      }
      class g extends o {
        constructor(t) {
          (super(), (this.command = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return [
            "TerminalMetadata.Command|1 command 9|2 exit_code 5?|3 timestamp_ms 3?|4 duration_ms 3?",
          ];
        }
      }
    },
    "../proto/dist/generated/agent/v1/mcp_auth_tool_pb.js"(t, r, s) {
      s.d(r, { D5: () => h, NX: () => m, OI: () => _, h: () => d, uL: () => f });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(), (this.serverIdentifier = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return ["McpAuthArgs|1 server_identifier 9|2 tool_call_id 9|3 plugin_id 9?"];
        }
      }
      class a extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["McpAuthResult|1 success #0 result|2 error #1 result|3 rejected #2 result", u, c, l];
        }
      }
      class u extends i {
        constructor(t) {
          (super(), (this.serverIdentifier = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["McpAuthSuccess|1 server_identifier 9"];
        }
      }
      class c extends i {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["McpAuthError|1 error 9"];
        }
      }
      class l extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["McpAuthRejected|1 reason 9"];
        }
      }
      class m extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["McpAuthToolCall|1 args #0|2 result #1", o, a];
        }
      }
      class f extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["McpAuthRequestQuery|1 args #0", o];
        }
      }
      class d extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["McpAuthRequestResponse|1 approved #0 result|2 rejected #1 result", h, _];
        }
      }
      class h extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["McpAuthRequestResponse.Approved"];
        }
      }
      class _ extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["McpAuthRequestResponse.Rejected|1 reason 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/mcp_exec_pb.js"(t, r, s) {
      s.d(r, {
        $F: () => P,
        D0: () => R,
        DI: () => Q,
        Dh: () => V,
        E_: () => h,
        HQ: () => I,
        JL: () => w,
        Jx: () => K,
        KZ: () => z,
        Ke: () => p,
        Km: () => T,
        Kp: () => B,
        Nh: () => x,
        QW: () => q,
        T2: () => O,
        WV: () => J,
        X2: () => F,
        XE: () => U,
        ZD: () => W,
        Zl: () => m,
        _W: () => A,
        _Z: () => y,
        do: () => S,
        ew: () => f,
        iz: () => g,
        kP: () => j,
        kj: () => L,
        ov: () => X,
        pv: () => D,
        w2: () => G,
        xo: () => E,
        zN: () => C,
        zj: () => d,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/google/protobuf/struct_pb.js",
        ),
        o = s("../proto/dist/generated/agent/v1/utils_pb.js"),
        a = s("../proto/dist/generated/agent/v1/mcp_pb.js"),
        u = s("../proto/dist/runtime/compact.js");
      const c = "agent.v1.";
      class l extends u.HL {
        static get runtime() {
          return (0, u.kU)(this, "runtime", e.C);
        }
        static $p() {
          return c;
        }
      }
      var m = (0, u.QT)(
          e.C,
          c,
          "McpPolicyBlockedReason",
          [
            [0, "UNSPECIFIED"],
            [1, "MCP_SERVERS_OFF"],
            [2, "MCP_ALLOWLIST"],
            [3, "CLOUD_AGENT_ALLOWLIST"],
            [4, "DENYLIST"],
            [5, "APPLIES_TO"],
            [6, "TOOL_ACCESS"],
          ],
          1,
        ),
        f = (0, u.QT)(
          e.C,
          c,
          "McpRefreshPolicy",
          [
            [0, "UNSPECIFIED"],
            [1, "FORCE_IF_MISSING"],
            [2, "FORCE"],
          ],
          1,
        ),
        d = (0, u.QT)(
          e.C,
          c,
          "McpServerTransport",
          [
            [0, "UNSPECIFIED"],
            [1, "STDIO"],
            [2, "HTTP"],
          ],
          1,
        );
      class h extends l {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.args = {}),
            (this.toolCallId = ""),
            (this.providerIdentifier = ""),
            (this.toolName = ""),
            (this.smartModeApprovalOnly = !1),
            (this.skipApproval = !1),
            (this.serverIdentifier = ""),
            (this.symbolicPathArguments = []),
            (this.argumentsRepaired = !1),
            (this.refuseSavedSecrets = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return [
            "McpArgs|1 name 9|2 args 9,#0|3 tool_call_id 9|4 provider_identifier 9|5 tool_name 9|6 smart_mode_approval #1?|7 smart_mode_approval_only 8|8 skip_approval 8|9 server_identifier 9|10 symbolic_path_arguments #2*|11 arguments_repaired 8|12 refuse_saved_secrets 8",
            i.WT,
            o.UC,
            _,
          ];
        }
      }
      class _ extends l {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.sha256 = ""),
            (this.sizeBytes = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["McpSymbolicPathArgument|1 path 9|2 sha256 9|3 size_bytes 3"];
        }
      }
      class g extends l {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return [
            "McpResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 permission_denied #3 result|5 tool_not_found #4 result|6 server_not_found #5 result|7 approved #6 result",
            q,
            x,
            E,
            I,
            J,
            w,
            p,
          ];
        }
      }
      class p extends l {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return ["McpApproved"];
        }
      }
      class J extends l {
        constructor(t) {
          (super(), (this.name = ""), (this.availableTools = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return ["McpToolNotFound|1 name 9|2 available_tools 9*|3 recovery #0?", v];
        }
      }
      class w extends l {
        constructor(t) {
          (super(), (this.name = ""), (this.availableServers = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["McpServerNotFound|1 name 9|2 available_servers 9*"];
        }
      }
      class C extends l {
        constructor(t) {
          (super(), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return ["McpTextContent|1 text 9|2 output_location #0?", o.pV];
        }
      }
      class S extends l {
        constructor(t) {
          (super(),
            (this.data = new Uint8Array(0)),
            (this.mimeType = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return ["McpImageContent|1 data 12|2 mime_type 9"];
        }
      }
      class y extends l {
        constructor(t) {
          (super(), (this.content = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(y, t, r);
        }
        static $() {
          return ["McpToolResultContentItem|1 text #0 content|2 image #1 content", C, S];
        }
      }
      class B extends l {
        constructor(t) {
          (super(), (this.body = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new B().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new B().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new B().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(B, t, r);
        }
        static $() {
          return ["SystemReminder|1 body 9"];
        }
      }
      class q extends l {
        constructor(t) {
          (super(),
            (this.content = []),
            (this.isError = !1),
            (this.systemReminders = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return [
            "McpSuccess|1 content #0*|2 is_error 8|3 structured_content #1|4 system_reminders #2*|5 result_meta #1|6 mcp_app_document #3",
            y,
            i._k,
            B,
            b,
          ];
        }
      }
      class b extends l {
        constructor(t) {
          (super(),
            (this.uri = ""),
            (this.mimeType = ""),
            (this.text = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new b().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new b().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new b().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(b, t, r);
        }
        static $() {
          return ["McpAppDocument|1 uri 9|2 mime_type 9|3 text 9|4 meta_json 9?"];
        }
      }
      class x extends l {
        constructor(t) {
          (super(), (this.error = ""), (this.urlElicitations = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new x().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new x().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new x().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(x, t, r);
        }
        static $() {
          return [
            "McpError|1 error 9|2 needs_auth 8?|3 recovery #0?|4 http_status 5?|5 retry_after_ms 13?|6 not_dialed 8?|7 bearer_error 9?|8 policy_blocked_reason #1?|9 url_elicitations #2*",
            v,
            m,
            P,
          ];
        }
      }
      class P extends l {
        constructor(t) {
          (super(),
            (this.elicitationId = ""),
            (this.url = ""),
            (this.message = ""),
            (this.host = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return ["McpUrlElicitation|1 elicitation_id 9|2 url 9|3 message 9|4 host 9"];
        }
      }
      class v extends l {
        constructor(t) {
          (super(),
            (this.outcome = $.UNSPECIFIED),
            (this.availableTools = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new v().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new v().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new v().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(v, t, r);
        }
        static $() {
          return ["McpRecovery|1 outcome #0|2 fresh_input_schema_json 9?|3 available_tools 9*", $];
        }
      }
      var $ = (0, u.QT)(
        e.C,
        c,
        "McpRecovery.Outcome",
        [
          [0, "UNSPECIFIED"],
          [1, "CHANGED"],
          [2, "REMOVED"],
          [3, "UNCHANGED"],
          [4, "REFRESH_FAILED"],
        ],
        1,
      );
      class E extends l {
        constructor(t) {
          (super(), (this.reason = ""), (this.isReadonly = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new E().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new E().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new E().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(E, t, r);
        }
        static $() {
          return ["McpRejected|1 reason 9|2 is_readonly 8"];
        }
      }
      class I extends l {
        constructor(t) {
          (super(), (this.error = ""), (this.isReadonly = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new I().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new I().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new I().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(I, t, r);
        }
        static $() {
          return ["McpPermissionDenied|1 error 9|2 is_readonly 8"];
        }
      }
      class T extends l {
        constructor(t) {
          (super(), (this.serverIdentifiers = []), (this.kickOnly = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new T().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new T().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new T().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(T, t, r);
        }
        static $() {
          return [
            "McpStateExecArgs|1 server_identifiers 9*|2 kick_only 8|3 refresh_policy #0?|4 rule_subjects #1?",
            f,
            k,
          ];
        }
      }
      class k extends l {
        constructor(t) {
          (super(),
            (this.commandPatterns = []),
            (this.serverUrlPatterns = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new k().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new k().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new k().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(k, t, r);
        }
        static $() {
          return ["McpRuleSubjectsRequest|1 command_patterns 9*|2 server_url_patterns 9*"];
        }
      }
      class R extends l {
        constructor(t) {
          (super(), (this.transport = d.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new R().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new R().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new R().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(R, t, r);
        }
        static $() {
          return ["McpRuleSubject|1 transport #0|2 value 9?", d];
        }
      }
      class A extends l {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new A().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new A().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new A().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(A, t, r);
        }
        static $() {
          return [
            "McpStateExecResult|1 success #0 result|2 error #1 result|3 rejected #2 result",
            D,
            N,
            M,
          ];
        }
      }
      class U extends l {
        constructor(t) {
          (super(),
            (this.serverName = ""),
            (this.serverIdentifier = ""),
            (this.tools = []),
            (this.instructions = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new U().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new U().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new U().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(U, t, r);
        }
        static $() {
          return [
            "McpStateServer|1 server_name 9|2 server_identifier 9|3 plugin 9?|4 marketplace 9?|5 tools #0*|6 instructions #1*|7 status 9?|8 error_message 9?|9 pending_sign_in 8?|10 transport #2?|11 account_label 9?|12 rule_subject #3?",
            a.gd,
            a.I0,
            d,
            R,
          ];
        }
      }
      class D extends l {
        constructor(t) {
          (super(), (this.servers = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new D().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new D().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new D().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(D, t, r);
        }
        static $() {
          return ["McpStateSuccess|1 servers #0*", U];
        }
      }
      class N extends l {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new N().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new N().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new N().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(N, t, r);
        }
        static $() {
          return ["McpStateError|1 error 9"];
        }
      }
      class M extends l {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new M().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new M().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new M().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(M, t, r);
        }
        static $() {
          return ["McpStateRejected|1 reason 9"];
        }
      }
      class L extends l {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new L().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new L().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new L().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(L, t, r);
        }
        static $() {
          return ["ListMcpResourcesExecArgs|1 server 9?"];
        }
      }
      class j extends l {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new j().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new j().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new j().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(j, t, r);
        }
        static $() {
          return [
            "ListMcpResourcesExecResult|1 success #0 result|2 error #1 result|3 rejected #2 result",
            O,
            G,
            H,
          ];
        }
      }
      class F extends l {
        constructor(t) {
          (super(),
            (this.uri = ""),
            (this.server = ""),
            (this.annotations = {}),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new F().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new F().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new F().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(F, t, r);
        }
        static $() {
          return [
            "ListMcpResourcesExecResult.McpResource|1 uri 9|2 name 9?|3 description 9?|4 mime_type 9?|5 server 9|6 annotations 9,9",
          ];
        }
      }
      class O extends l {
        constructor(t) {
          (super(), (this.resources = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new O().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new O().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new O().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(O, t, r);
        }
        static $() {
          return ["ListMcpResourcesSuccess|1 resources #0*", F];
        }
      }
      class G extends l {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new G().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new G().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new G().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(G, t, r);
        }
        static $() {
          return ["ListMcpResourcesError|1 error 9"];
        }
      }
      class H extends l {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new H().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new H().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new H().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(H, t, r);
        }
        static $() {
          return ["ListMcpResourcesRejected|1 reason 9"];
        }
      }
      class Q extends l {
        constructor(t) {
          (super(),
            (this.server = ""),
            (this.uri = ""),
            (this.toolCallId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Q, t, r);
        }
        static $() {
          return [
            "ReadMcpResourceExecArgs|1 server 9|2 uri 9|3 download_path 9?|4 tool_call_id 9|5 smart_mode_approval #0?",
            o.UC,
          ];
        }
      }
      class W extends l {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new W().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new W().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new W().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(W, t, r);
        }
        static $() {
          return [
            "ReadMcpResourceExecResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 not_found #3 result",
            z,
            K,
            V,
            X,
          ];
        }
      }
      class z extends l {
        constructor(t) {
          (super(),
            (this.uri = ""),
            (this.content = { case: void 0 }),
            (this.annotations = {}),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new z().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new z().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new z().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(z, t, r);
        }
        static $() {
          return [
            "ReadMcpResourceSuccess|1 uri 9|2 name 9?|3 description 9?|4 mime_type 9?|5 text 9 content|6 blob 12 content|7 annotations 9,9|8 download_path 9?|9 output_location #0?|10 meta_json 9?",
            o.pV,
          ];
        }
      }
      class K extends l {
        constructor(t) {
          (super(), (this.uri = ""), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new K().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new K().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new K().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(K, t, r);
        }
        static $() {
          return ["ReadMcpResourceError|1 uri 9|2 error 9"];
        }
      }
      class V extends l {
        constructor(t) {
          (super(), (this.uri = ""), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new V().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new V().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new V().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(V, t, r);
        }
        static $() {
          return ["ReadMcpResourceRejected|1 uri 9|2 reason 9"];
        }
      }
      class X extends l {
        constructor(t) {
          (super(), (this.uri = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new X().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new X().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new X().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(X, t, r);
        }
        static $() {
          return ["ReadMcpResourceNotFound|1 uri 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/mcp_pb.js"(t, r, s) {
      s.d(r, {
        E$: () => m,
        I0: () => c,
        Is: () => f,
        Or: () => u,
        UC: () => l,
        U_: () => d,
        gd: () => a,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/google/protobuf/struct_pb.js",
        ),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.providerIdentifier = ""),
            (this.toolName = ""),
            (this.description = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return [
            "McpToolDefinition|1 name 9|4 provider_identifier 9|5 tool_name 9|2 description 9|3 input_schema #0|6 input_schema_json 9?|7 output_schema_json 9?|8 annotations_json 9?|9 meta_json 9?",
            n.WT,
          ];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.mcpTools = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["McpTools|1 mcp_tools #0*", a];
        }
      }
      class c extends o {
        constructor(t) {
          (super(),
            (this.serverName = ""),
            (this.instructions = ""),
            (this.serverIdentifier = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["McpInstructions|1 server_name 9|2 instructions 9|3 server_identifier 9"];
        }
      }
      class l extends o {
        constructor(t) {
          (super(),
            (this.serverName = ""),
            (this.serverIdentifier = ""),
            (this.tools = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return [
            "McpDescriptor|1 server_name 9|2 server_identifier 9|3 folder_path 9?|4 server_use_instructions 9?|5 tools #0*|7 plugin 9?|8 marketplace 9?|9 plugin_db_id 9?|10 marketplace_id 9?|11 account_label 9?|12 status 9?|13 status_detail 9?",
            m,
          ];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), (this.toolName = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return [
            "McpToolDescriptor|1 tool_name 9|2 definition_path 9?|3 description 9?|4 input_schema #0?|5 input_schema_json 9?|6 annotations_json 9?",
            n.WT,
          ];
        }
      }
      class f extends o {
        constructor(t) {
          (super(),
            (this.enabled = !1),
            (this.workspaceProjectDir = ""),
            (this.mcpDescriptors = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["McpFileSystemOptions|1 enabled 8|2 workspace_project_dir 9|3 mcp_descriptors #0*", l];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.enabled = !1), (this.mcpDescriptors = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["McpMetaToolOptions|1 enabled 8|2 mcp_descriptors #0*", l];
        }
      }
    },
    "../proto/dist/generated/agent/v1/pr_management_tool_pb.js"(t, r, s) {
      s.d(r, { AU: () => T, DY: () => k, HL: () => b, K$: () => v });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/runtime/compact.js");
      const o = "agent.v1.";
      class a extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return o;
        }
      }
      var u = (0, i.QT)(
          e.C,
          o,
          "MergePrMode",
          [
            [0, "UNSPECIFIED"],
            [1, "MERGE"],
            [2, "AUTO"],
            [3, "DISABLE_AUTO"],
          ],
          1,
        ),
        c = (0, i.QT)(
          e.C,
          o,
          "MergePrMethod",
          [
            [0, "UNSPECIFIED"],
            [1, "MERGE"],
            [2, "SQUASH"],
          ],
          1,
        ),
        l = (0, i.QT)(
          e.C,
          o,
          "PullRequestStatus",
          [
            [0, "UNSPECIFIED"],
            [1, "OPEN"],
            [2, "CLOSED"],
          ],
          1,
        );
      class m extends a {
        constructor(t) {
          (super(),
            (this.toolCallId = ""),
            (this.action = { case: void 0 }),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return [
            "PrManagementArgs|1 tool_call_id 9|2 create_pr #0 action|3 update_pr #1 action|4 post_comment #2 action|5 resolve_comment #3 action|6 get_ci_status #4 action|7 set_pr_status #5 action|8 merge_pr #6 action|9 list_prs #7 action|10 get_pr #8 action|11 get_comments #9 action|12 get_pr_details #10 action|13 list_open_prs #11 action|14 edit_comment #12 action",
            f,
            d,
            h,
            _,
            p,
            S,
            y,
            B,
            q,
            J,
            w,
            C,
            g,
          ];
        }
      }
      class f extends a {
        constructor(t) {
          (super(),
            (this.title = ""),
            (this.body = ""),
            (this.branchName = ""),
            (this.addLabels = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "CreatePrAction|1 title 9|2 body 9|3 base_branch 9?|4 draft 8?|5 branch_name 9|6 add_labels 9*|7 repo_url 9?|8 skip_branch_prefix_check 8?|9 stack_on_pr_number 3?",
          ];
        }
      }
      class d extends a {
        constructor(t) {
          (super(), (this.addLabels = []), (this.removeLabels = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return [
            "UpdatePrAction|1 pr_url 9?|2 title 9?|3 body 9?|4 base_branch 9?|5 branch_name 9?|6 add_labels 9*|7 remove_labels 9*|8 repo_url 9?|9 stack_on_pr_number 3?|10 clear_stack 8?|11 draft 8?",
          ];
        }
      }
      class h extends a {
        constructor(t) {
          (super(), (this.body = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return [
            "PostCommentAction|1 pr_url 9?|2 branch_name 9?|3 body 9|4 repo_url 9?|5 in_reply_to 3?|6 path 9?|7 line 5?|8 start_line 5?|9 side 9?|10 reply_to_reference 9?",
          ];
        }
      }
      class _ extends a {
        constructor(t) {
          (super(), (this.commentId = n.M.zero), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return [
            "ResolveCommentAction|1 pr_url 9?|2 branch_name 9?|3 comment_id 3|4 repo_url 9?|5 comment_reference 9?",
          ];
        }
      }
      class g extends a {
        constructor(t) {
          (super(), (this.commentReference = ""), (this.body = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return [
            "EditCommentAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?|4 comment_reference 9|5 body 9",
          ];
        }
      }
      class p extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return ["GetCiStatusAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?"];
        }
      }
      class J extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return ["GetCommentsAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?"];
        }
      }
      class w extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["GetPrDetailsAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?"];
        }
      }
      class C extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return ["ListOpenPrsAction|1 repo_url 9?|2 branch_name 9?|3 page 5?"];
        }
      }
      class S extends a {
        constructor(t) {
          (super(), (this.status = l.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return ["SetPrStatusAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?|4 status #0", l];
        }
      }
      class y extends a {
        constructor(t) {
          (super(),
            (this.mode = u.UNSPECIFIED),
            (this.method = c.UNSPECIFIED),
            (this.expectedMemberHeadShas = {}),
            (this.downstack = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(y, t, r);
        }
        static $() {
          return [
            "MergePrAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?|4 mode #0|5 method #1|6 expected_head_sha 9?|7 expected_member_head_shas 9,9|8 downstack 8",
            u,
            c,
          ];
        }
      }
      class B extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new B().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new B().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new B().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(B, t, r);
        }
        static $() {
          return ["ListPrsArgs|1 limit 5?"];
        }
      }
      class q extends a {
        constructor(t) {
          (super(), (this.prUrl = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return ["GetPrArgs|1 pr_url 9"];
        }
      }
      class b extends a {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new b().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new b().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new b().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(b, t, r);
        }
        static $() {
          return [
            "PrManagementResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 registered #3 result|5 needs_confirmation #4 result|6 read #5 result",
            P,
            v,
            $,
            E,
            I,
            x,
          ];
        }
      }
      class x extends a {
        constructor(t) {
          (super(), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new x().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new x().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new x().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(x, t, r);
        }
        static $() {
          return ["PrManagementRead|1 message 9"];
        }
      }
      class P extends a {
        constructor(t) {
          (super(),
            (this.prUrl = ""),
            (this.prNumber = 0),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return ["PrManagementSuccess|1 pr_url 9|2 pr_number 5|3 message 9"];
        }
      }
      class v extends a {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new v().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new v().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new v().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(v, t, r);
        }
        static $() {
          return ["PrManagementError|1 error 9"];
        }
      }
      class $ extends a {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($, t, r);
        }
        static $() {
          return ["PrManagementRejected|1 reason 9"];
        }
      }
      class E extends a {
        constructor(t) {
          (super(),
            (this.message = ""),
            (this.title = ""),
            (this.body = ""),
            (this.branchName = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new E().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new E().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new E().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(E, t, r);
        }
        static $() {
          return [
            "PrManagementRegistered|1 message 9|2 title 9|3 body 9|4 base_branch 9?|5 draft 8?|6 branch_name 9",
          ];
        }
      }
      class I extends a {
        constructor(t) {
          (super(),
            (this.message = ""),
            (this.discoveredPrUrl = ""),
            (this.discoveredPrNumber = 0),
            (this.discoveredPrTitle = ""),
            (this.branchName = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new I().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new I().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new I().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(I, t, r);
        }
        static $() {
          return [
            "PrManagementNeedsConfirmation|1 message 9|2 discovered_pr_url 9|3 discovered_pr_number 5|4 discovered_pr_title 9|5 branch_name 9",
          ];
        }
      }
      class T extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new T().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new T().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new T().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(T, t, r);
        }
        static $() {
          return ["PrManagementToolCall|1 args #0|2 result #1", m, b];
        }
      }
      class k extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new k().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new k().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new k().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(k, t, r);
        }
        static $() {
          return ["PrManagementRequestQuery|1 args #0", m];
        }
      }
    },
    "../proto/dist/generated/agent/v1/record_screen_exec_pb.js"(t, r, s) {
      s.d(r, {
        $u: () => u,
        N8: () => _,
        T4: () => d,
        Tj: () => f,
        Wg: () => l,
        ol: () => h,
        y: () => c,
        yH: () => g,
        zH: () => m,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/runtime/compact.js");
      const o = "agent.v1.";
      class a extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return o;
        }
      }
      var u = (0, i.QT)(
          e.C,
          o,
          "RecordingMode",
          [
            [0, "UNSPECIFIED"],
            [1, "START_RECORDING"],
            [2, "SAVE_RECORDING"],
            [3, "DISCARD_RECORDING"],
          ],
          1,
        ),
        c = (0, i.QT)(
          e.C,
          o,
          "RequestedFilePathRejectedReason",
          [
            [0, "UNSPECIFIED"],
            [1, "SLASHES_NOT_ALLOWED"],
          ],
          1,
        ),
        l = (0, i.QT)(
          e.C,
          o,
          "RecordScreenFailureKind",
          [
            [0, "UNSPECIFIED"],
            [1, "INVALID_MODE"],
            [2, "STAGING_IO"],
            [3, "DISPLAY_UNAVAILABLE"],
            [4, "FFMPEG_START_FAILED"],
            [5, "NO_ACTIVE_RECORDING"],
            [6, "SAVE_IN_PROGRESS"],
            [7, "FFMPEG_STOP_FAILED"],
            [8, "PROXY_MISSING"],
            [9, "PROXY_INVALID"],
            [10, "RENDERER_UNAVAILABLE"],
            [11, "RENDER_FAILED"],
            [12, "ARTIFACT_WRITE_FAILED"],
            [13, "INTERNAL"],
            [14, "DESKTOP_HELD"],
            [15, "HOOK_REJECTED"],
            [16, "EXEC_FAILED"],
          ],
          1,
        );
      class m extends a {
        constructor(t) {
          (super(), (this.mode = u.UNSPECIFIED), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return [
            "RecordScreenArgs|1 mode #0|2 tool_call_id 9|3 save_as_filename 9?|4 desktop_lease_actor_id 9?",
            u,
          ];
        }
      }
      class f extends a {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "RecordScreenResult|1 start_success #0 result|2 save_success #1 result|3 discard_success #2 result|4 failure #3 result",
            d,
            h,
            _,
            g,
          ];
        }
      }
      class d extends a {
        constructor(t) {
          (super(),
            (this.wasPriorRecordingCancelled = !1),
            (this.wasSaveAsFilenameIgnored = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return [
            "RecordScreenStartSuccess|1 was_prior_recording_cancelled 8|2 was_save_as_filename_ignored 8",
          ];
        }
      }
      class h extends a {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.recordingDurationMs = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return [
            "RecordScreenSaveSuccess|1 path 9|2 recording_duration_ms 3|3 requested_file_path_rejected_reason #0?",
            c,
          ];
        }
      }
      class _ extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["RecordScreenDiscardSuccess"];
        }
      }
      class g extends a {
        constructor(t) {
          (super(), (this.error = ""), (this.kind = l.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["RecordScreenFailure|1 error 9|2 kind #0", l];
        }
      }
    },
    "../proto/dist/generated/agent/v1/replace_env_tool_pb.js"(t, r, s) {
      s.d(r, { TO: () => l, dV: () => d, km: () => _, uq: () => f, us: () => h });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      const i = "agent.v1.";
      class o extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return i;
        }
      }
      var a = (0, n.QT)(
        e.C,
        i,
        "ReplaceEnvMode",
        [
          [0, "UNSPECIFIED"],
          [1, "CUSTOM"],
          [2, "CLEAN_SLATE"],
          [3, "DEFAULT"],
        ],
        1,
      );
      class u extends o {
        constructor(t) {
          (super(), (this.repoUrl = ""), (this.ref = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["RepoCheckoutRefOverride|1 repo_url 9|2 ref 9"];
        }
      }
      class c extends o {
        constructor(t) {
          (super(),
            (this.installScript = ""),
            (this.dockerfileContents = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["ReplaceEnvConfig|1 install_script 9|2 dockerfile_contents 9"];
        }
      }
      class l extends o {
        constructor(t) {
          (super(),
            (this.mode = a.UNSPECIFIED),
            (this.checkoutRefOverrides = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["ReplaceEnvArgs|1 config #0|2 mode #1|3 checkout_ref_overrides #2*", c, a, u];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), (this.setupLogs = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["ReplaceEnvSuccess|1 setup_logs 9"];
        }
      }
      class f extends o {
        constructor(t) {
          (super(), (this.errorMessage = ""), (this.setupLogs = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["ReplaceEnvFailure|1 error_message 9|2 setup_logs 9"];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["ReplaceEnvResult|1 success #0 result|2 failure #1 result", m, f];
        }
      }
      class h extends o {
        constructor(t) {
          (super(), (this.associatedPodKey = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["ReplaceEnvToolCall|1 args #0|2 result #1|3 associated_pod_key 9", l, d];
        }
      }
      class _ extends o {
        constructor(t) {
          (super(), (this.associatedPodKey = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["ReplaceEnvToolCallDelta|1 associated_pod_key 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/report_bugfix_results_tool_pb.js"(t, r, s) {
      s.d(r, { RH: () => l, U_: () => d, Y6: () => u, q3: () => m });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      const i = "agent.v1.";
      class o extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return i;
        }
      }
      var a = (0, n.QT)(
        e.C,
        i,
        "BugfixVerdict",
        [
          [0, "UNSPECIFIED"],
          [1, "FIXED"],
          [2, "FALSE_POSITIVE"],
          [3, "COULD_NOT_FIX"],
          [4, "RESOLVED_BY_OTHER_FIX"],
        ],
        1,
      );
      class u extends o {
        constructor(t) {
          (super(),
            (this.bugId = ""),
            (this.bugTitle = ""),
            (this.verdict = a.UNSPECIFIED),
            (this.explanation = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return [
            "BugfixResultItem|1 bug_id 9|2 bug_title 9|3 verdict #0|4 explanation 9|5 severity 9?",
            a,
          ];
        }
      }
      class c extends o {
        constructor(t) {
          (super(), (this.summary = ""), (this.results = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["ReportBugfixResultsArgs|1 summary 9|2 results #0*", u];
        }
      }
      class l extends o {
        constructor(t) {
          (super(), (this.results = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["ReportBugfixResultsSuccess|1 results #0*", u];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["ReportBugfixResultsError|1 error 9"];
        }
      }
      class f extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["ReportBugfixResultsResult|1 success #0 result|2 error #1 result", l, m];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["ReportBugfixResultsToolCall|1 args #0|2 result #1", c, f];
        }
      }
    },
    "../proto/dist/generated/agent/v1/request_context_exec_pb.js"(t, r, s) {
      s.d(r, {
        TT: () => $,
        DS: () => q,
        Jy: () => T,
        $q: () => J,
        bb: () => U,
        _K: () => w,
        GE: () => b,
        nf: () => y,
        vB: () => L,
        sG: () => j,
        _G: () => C,
        T3: () => D,
        CB: () => N,
        yb: () => M,
        yW: () => S,
        uw: () => I,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/google/protobuf/timestamp_pb.js",
        ),
        i = s("../proto/dist/runtime/compact.js");
      i.HL;
      var o = (0, i.QT)(
          e.C,
          "agent.v1.",
          "PackageType",
          [
            [0, "UNSPECIFIED"],
            [1, "CURSOR_PROJECT"],
            [2, "CURSOR_PERSONAL"],
            [3, "CLAUDE_SKILL"],
            [4, "CLAUDE_PLUGIN"],
          ],
          1,
        ),
        a = s("../proto/dist/generated/agent/v1/cursor_rules_pb.js");
      class u extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class c extends u {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.remoteUrls = []),
            (this.remoteNames = []),
            (this.repoName = ""),
            (this.repoOwner = ""),
            (this.isTracked = !1),
            (this.isLocal = !1),
            (this.workspaceUri = ""),
            (this.pathEncryptionKey = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return [
            "RepositoryIndexingInfo|1 relative_workspace_path 9|2 remote_urls 9*|3 remote_names 9*|4 repo_name 9|5 repo_owner 9|6 is_tracked 8|7 is_local 8|8 orthogonal_transform_seed 1?|9 workspace_uri 9|10 path_encryption_key 9",
          ];
        }
      }
      var l = s("../proto/dist/generated/agent/v1/mcp_pb.js"),
        m = s("../proto/dist/generated/agent/v1/ls_exec_pb.js"),
        f = s("../proto/dist/generated/agent/v1/subagents_pb.js"),
        d = s("../proto/dist/generated/agent/v1/agent_skills_pb.js"),
        h = s("../proto/dist/generated/agent/v1/system_prompt_pb.js");
      const _ = "agent.v1.";
      class g extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return _;
        }
      }
      var p = (0, i.QT)(
          e.C,
          _,
          "ComputerUseDesktopPlatform",
          [
            [0, "UNSPECIFIED"],
            [1, "LINUX"],
            [2, "MACOS"],
            [3, "WINDOWS"],
          ],
          1,
        ),
        J = (0, i.QT)(
          e.C,
          _,
          "MountedAgentStoreKind",
          [
            [0, "UNSPECIFIED"],
            [1, "SELF"],
            [2, "PEER"],
            [3, "SHARE"],
            [4, "PRINCIPAL"],
          ],
          1,
        );
      class w extends g {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return [
            "RequestContextArgs|2 notes_session_id 9?|3 workspace_id 9?|4 read_only_pinned_tree_sha 9?|5 read_only_plugin_cache_root 9?|7 use_cached 8?|8 wait_for_workspace_cache 8?",
          ];
        }
      }
      class C extends g {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return [
            "RequestContextResult|1 success #0 result|2 error #1 result|3 rejected #2 result",
            S,
            y,
            B,
          ];
        }
      }
      class S extends g {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return ["RequestContextSuccess|1 request_context #0|2 served_from_disk_cache 8?", U];
        }
      }
      class y extends g {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(y, t, r);
        }
        static $() {
          return ["RequestContextError|1 error 9"];
        }
      }
      class B extends g {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new B().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new B().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new B().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(B, t, r);
        }
        static $() {
          return ["RequestContextRejected|1 reason 9"];
        }
      }
      class q extends g {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.status = ""),
            (this.branchName = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return [
            "GitRepoInfo|1 path 9|2 status 9|3 branch_name 9|4 remote_url 9?|5 previous_branch_is_ancestor 8?|6 is_origin_backed 8?",
          ];
        }
      }
      class b extends g {
        constructor(t) {
          (super(),
            (this.osVersion = ""),
            (this.workspacePaths = []),
            (this.shell = ""),
            (this.sandboxEnabled = !1),
            (this.terminalsFolder = ""),
            (this.agentSharedNotesFolder = ""),
            (this.agentConversationNotesFolder = ""),
            (this.timeZone = ""),
            (this.projectFolder = ""),
            (this.agentTranscriptsFolder = ""),
            (this.sandboxNetworkExplicitAllowlist = []),
            (this.mountedAgentStores = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new b().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new b().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new b().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(b, t, r);
        }
        static $() {
          return [
            "RequestContextEnv|1 os_version 9|2 workspace_paths 9*|3 shell 9|5 sandbox_enabled 8|7 terminals_folder 9|8 agent_shared_notes_folder 9|9 agent_conversation_notes_folder 9|10 time_zone 9|11 project_folder 9|12 agent_transcripts_folder 9|13 artifacts_folder 9?|14 sandbox_supported 8?|16 sandbox_network_has_defaults 8?|17 sandbox_network_explicit_allowlist 9*|18 secret_redaction_enabled 8?|19 computer_use_supported 8?|20 is_working_dir_home_dir 8?|21 process_working_directory 9?|22 smart_mode_classifier_auto_mode_enabled 8?|23 dev_force_next_smart_mode_classifier_block_token 9?|24 dev_delay_next_smart_mode_classifier_token 9?|25 mounted_agent_stores #0*|31 mounted_agent_stores_reported 8?|26 user_agent_store_web_context #1?|27 dev_mock_prompt_time #2?|28 agent_store_dynamic_mount_enabled 8?|29 computer_use_desktop #3?|30 tmux_command_supported 8?",
            P,
            v,
            n.D,
            x,
          ];
        }
      }
      class x extends g {
        constructor(t) {
          (super(),
            (this.platform = p.UNSPECIFIED),
            (this.canvasWidth = 0),
            (this.canvasHeight = 0),
            (this.supportsBatch = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new x().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new x().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new x().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(x, t, r);
        }
        static $() {
          return [
            "ComputerUseDesktop|1 platform #0|2 canvas_width 5|3 canvas_height 5|4 supports_batch 8",
            p,
          ];
        }
      }
      class P extends g {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.kind = J.UNSPECIFIED),
            (this.readOnly = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return [
            "MountedAgentStore|1 path 9|2 kind #0|3 alias 9?|4 read_only 8|5 inherited_from_path 9?|6 target_id 9?",
            J,
          ];
        }
      }
      class v extends g {
        constructor(t) {
          (super(), (this.storeId = ""), (this.portalBaseUrl = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new v().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new v().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new v().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(v, t, r);
        }
        static $() {
          return ["UserAgentStoreWebContext|1 store_id 9|2 portal_base_url 9"];
        }
      }
      class $ extends g {
        constructor(t) {
          (super(),
            (this.logPath = ""),
            (this.serverEndpoint = ""),
            (this.sessionId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($, t, r);
        }
        static $() {
          return ["DebugModeConfig|1 log_path 9|2 server_endpoint 9|3 session_id 9"];
        }
      }
      class E extends g {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.description = ""),
            (this.folderPath = ""),
            (this.enabled = !1),
            (this.readmeFilePath = ""),
            (this.packageType = o.UNSPECIFIED),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new E().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new E().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new E().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(E, t, r);
        }
        static $() {
          return [
            "SkillDescriptor|1 name 9|2 description 9|3 folder_path 9|4 enabled 8|5 parse_error 9?|6 readme_file_path 9|7 package_type #0",
            o,
          ];
        }
      }
      class I extends g {
        constructor(t) {
          (super(), (this.skillDescriptors = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new I().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new I().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new I().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(I, t, r);
        }
        static $() {
          return ["SkillOptions|1 skill_descriptors #0*", E];
        }
      }
      class T extends g {
        constructor(t) {
          (super(), (this.configuredSteps = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new T().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new T().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new T().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(T, t, r);
        }
        static $() {
          return ["HooksConfigInfo|1 configured_steps 9*"];
        }
      }
      class k extends g {
        constructor(t) {
          (super(),
            (this.allowInstructions = []),
            (this.blockInstructions = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new k().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new k().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new k().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(k, t, r);
        }
        static $() {
          return ["PermissionsAutoRunInstructions|1 allow_instructions 9*|2 block_instructions 9*"];
        }
      }
      class R extends g {
        constructor(t) {
          (super(),
            (this.startLineNumber = 0),
            (this.endLineNumberExclusive = 0),
            (this.beforeContextLines = []),
            (this.removedLines = []),
            (this.addedLines = []),
            (this.afterContextLines = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new R().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new R().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new R().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(R, t, r);
        }
        static $() {
          return [
            "PrecomputedHumanChangeRenderedDiff|1 start_line_number 5|2 end_line_number_exclusive 5|3 before_context_lines 9*|4 removed_lines 9*|5 added_lines 9*|6 after_context_lines 9*",
          ];
        }
      }
      class A extends g {
        constructor(t) {
          (super(),
            (this.path = ""),
            (this.renderedDiffs = []),
            (this.isNewFile = !1),
            (this.isDeletedFile = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new A().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new A().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new A().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(A, t, r);
        }
        static $() {
          return [
            "PrecomputedHumanChange|1 path 9|2 rendered_diffs #0*|3 is_new_file 8|4 is_deleted_file 8",
            R,
          ];
        }
      }
      class U extends g {
        constructor(t) {
          (super(),
            (this.rules = []),
            (this.repositoryInfo = []),
            (this.tools = []),
            (this.gitRepos = []),
            (this.projectLayouts = []),
            (this.mcpInstructions = []),
            (this.fileContents = {}),
            (this.customSubagents = []),
            (this.agentSkills = []),
            (this.precomputedHumanChanges = []),
            (this.nonFileRules = []),
            (this.disabledTeamRules = []),
            (this.adminCommandDenylist = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new U().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new U().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new U().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(U, t, r);
        }
        static $() {
          return [
            "RequestContext|2 rules #0*|4 env #1|6 repository_info #2*|7 tools #3*|8 conversation_notes_listing 9?|9 shared_notes_listing 9?|11 git_repos #4*|13 project_layouts #5*|14 mcp_instructions #6*|15 debug_mode_config #7?|16 cloud_rule 9?|17 web_search_enabled 8?|18 skill_options #8?|19 repository_info_should_query_prod 8?|20 file_contents 9,9|21 user_intent_summary 9?|22 custom_subagents #9*|23 mcp_file_system_options #10?|24 web_fetch_enabled 8?|25 hooks_additional_context 9?|26 commit_attribution_message 9?|27 pr_attribution_message 9?|28 hooks_config #11?|29 agent_skills #12*|30 precomputed_human_changes #13*|31 recently_added_plugin #14?|32 supports_mcp_auth 8?|33 git_repo_info_complete 8?|34 mcp_meta_tool_options #15?|35 read_lints_enabled 8?|36 mcp_info_complete 8?|37 non_file_rules #0*|38 matched_installed_plugin #16?|39 rules_info_complete 8?|40 env_info_complete 8?|41 repository_info_complete 8?|42 custom_subagents_info_complete 8?|43 agent_skills_info_complete 8?|44 mcp_file_system_info_complete 8?|45 git_status_info_complete 8?|46 user_permissions_auto_run #17?|47 project_permissions_auto_run #17?|48 admin_permissions_auto_run #17?|49 disabled_team_rules 9*|50 search_conversations_enabled 8?|51 send_message_enabled 8?|52 admin_command_denylist 9*|53 system_prompt_override #18?",
            a.DX,
            b,
            c,
            l.gd,
            q,
            m.vq,
            l.I0,
            $,
            I,
            f.zz,
            l.Is,
            T,
            d.N,
            A,
            F,
            l.U_,
            G,
            k,
            h.$,
          ];
        }
      }
      class D extends g {
        constructor(t) {
          (super(), (this.rules = []), (this.nonFileRules = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new D().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new D().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new D().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(D, t, r);
        }
        static $() {
          return ["RequestContextRulesPart|1 rules #0*|2 non_file_rules #0*|3 cloud_rule 9?", a.DX];
        }
      }
      class N extends g {
        constructor(t) {
          (super(), (this.agentSkills = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new N().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new N().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new N().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(N, t, r);
        }
        static $() {
          return ["RequestContextSkillsPart|1 agent_skills #0*|2 skill_options #1?", d.N, I];
        }
      }
      class M extends g {
        constructor(t) {
          (super(), (this.customSubagents = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new M().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new M().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new M().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(M, t, r);
        }
        static $() {
          return ["RequestContextSubagentsPart|1 custom_subagents #0*", f.zz];
        }
      }
      class L extends g {
        constructor(t) {
          (super(), (this.tools = []), (this.mcpInstructions = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new L().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new L().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new L().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(L, t, r);
        }
        static $() {
          return [
            "RequestContextMcpsPart|1 tools #0*|2 mcp_instructions #1*|3 mcp_file_system_options #2?|4 mcp_meta_tool_options #3?",
            l.gd,
            l.I0,
            l.Is,
            l.U_,
          ];
        }
      }
      class j extends g {
        constructor(t) {
          (super(),
            (this.rulesBlobId = new Uint8Array(0)),
            (this.rulesByteLength = 0),
            (this.skillsBlobId = new Uint8Array(0)),
            (this.skillsByteLength = 0),
            (this.subagentsBlobId = new Uint8Array(0)),
            (this.subagentsByteLength = 0),
            (this.mcpsBlobId = new Uint8Array(0)),
            (this.mcpsByteLength = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new j().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new j().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new j().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(j, t, r);
        }
        static $() {
          return [
            "RequestContextPartReferences|1 rules_blob_id 12|2 rules_byte_length 13|3 skills_blob_id 12|4 skills_byte_length 13|5 subagents_blob_id 12|6 subagents_byte_length 13|7 mcps_blob_id 12|8 mcps_byte_length 13|9 dynamic_context #0",
            U,
          ];
        }
      }
      class F extends g {
        constructor(t) {
          (super(),
            (this.displayName = ""),
            (this.description = ""),
            (this.skills = []),
            (this.subagents = []),
            (this.hooks = []),
            (this.rules = []),
            (this.commands = []),
            (this.mcpServers = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new F().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new F().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new F().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(F, t, r);
        }
        static $() {
          return [
            "RecentlyAddedPlugin|1 display_name 9|2 description 9|3 skills #0*|4 subagents #0*|5 hooks #0*|6 rules #0*|7 commands #0*|8 mcp_servers 9*",
            O,
          ];
        }
      }
      class O extends g {
        constructor(t) {
          (super(), (this.name = ""), (this.description = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new O().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new O().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new O().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(O, t, r);
        }
        static $() {
          return ["RecentlyAddedPlugin.CapabilityDescriptor|1 name 9|2 description 9"];
        }
      }
      class G extends g {
        constructor(t) {
          (super(),
            (this.displayName = ""),
            (this.description = ""),
            (this.matchedKeyword = ""),
            (this.skills = []),
            (this.subagents = []),
            (this.hooks = []),
            (this.rules = []),
            (this.commands = []),
            (this.mcpServers = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new G().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new G().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new G().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(G, t, r);
        }
        static $() {
          return [
            "MatchedInstalledPlugin|1 display_name 9|2 description 9|3 matched_keyword 9|4 skills #0*|5 subagents #0*|6 hooks #0*|7 rules #0*|8 commands #0*|9 mcp_servers 9*",
            O,
          ];
        }
      }
    },
    "../proto/dist/generated/agent/v1/requested_model_pb.js"(t, r, s) {
      s.d(r, { G0: () => o, G4: () => c, R4: () => u, SR: () => l, ih: () => a });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(), (this.apiKey = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return ["ApiKeyCredentials|1 api_key 9|2 base_url 9?"];
        }
      }
      class a extends i {
        constructor(t) {
          (super(),
            (this.apiKey = ""),
            (this.baseUrl = ""),
            (this.deployment = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["AzureCredentials|1 api_key 9|2 base_url 9|3 deployment 9"];
        }
      }
      class u extends i {
        constructor(t) {
          (super(),
            (this.accessKey = ""),
            (this.secretKey = ""),
            (this.region = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["BedrockCredentials|1 access_key 9|2 secret_key 9|3 region 9|4 session_token 9?"];
        }
      }
      class c extends i {
        constructor(t) {
          (super(),
            (this.modelId = ""),
            (this.maxMode = !1),
            (this.parameters = []),
            (this.credentials = { case: void 0 }),
            (this.builtInModel = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return [
            "RequestedModel|1 model_id 9|2 max_mode 8|3 parameters #0*|4 api_key_credentials #1 credentials|5 azure_credentials #2 credentials|6 bedrock_credentials #3 credentials|7 built_in_model 8",
            l,
            o,
            a,
            u,
          ];
        }
      }
      class l extends i {
        constructor(t) {
          (super(), (this.id = ""), (this.value = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["RequestedModel.ModelParameterValue|1 id 9|2 value 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/sandbox_pb.js"(t, r, s) {
      s.d(r, { Mw: () => l, Qq: () => a, RB: () => u, Sz: () => f, h1: () => c, vc: () => m });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      const i = "agent.v1.";
      class o extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return i;
        }
      }
      class a extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["NetworkPolicyLoggingConfig|1 decision_log_path 9?|2 log_format 9?"];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.deny = []), (this.allow = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return [
            "NetworkPolicy|1 version 13?|2 default_action #0?|3 deny 9*|4 allow 9*|5 logging #1?",
            c,
            a,
          ];
        }
      }
      var c = (0, n.QT)(
        e.C,
        i,
        "NetworkPolicy.DefaultAction",
        [
          [0, "UNSPECIFIED"],
          [1, "ALLOW"],
          [2, "DENY"],
        ],
        1,
      );
      class l extends o {
        constructor(t) {
          (super(),
            (this.type = m.UNSPECIFIED),
            (this.additionalReadwritePaths = []),
            (this.additionalReadonlyPaths = []),
            (this.readBoundary = f.UNSPECIFIED),
            (this.additionalReadPaths = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return [
            "SandboxPolicy|1 type #0|2 network_access 8?|3 additional_readwrite_paths 9*|4 additional_readonly_paths 9*|5 debug_output_dir 9?|7 disable_tmp_write 8?|8 allowlist_escalated 8?|9 enable_shared_build_cache 8?|10 network_policy #1?|11 network_policy_strict 8?|12 capture_denies 8?|13 skip_statsig_defaults 8?|14 read_boundary #2|15 additional_read_paths 9*|16 allow_user_override_read_paths 8?|17 private_tmp 8?",
            m,
            u,
            f,
          ];
        }
      }
      var m = (0, n.QT)(
          e.C,
          i,
          "SandboxPolicy.Type",
          [
            [0, "UNSPECIFIED"],
            [1, "INSECURE_NONE"],
            [2, "WORKSPACE_READWRITE"],
            [3, "WORKSPACE_READONLY"],
          ],
          1,
        ),
        f = (0, n.QT)(
          e.C,
          i,
          "SandboxPolicy.ReadBoundaryMode",
          [
            [0, "UNSPECIFIED"],
            [1, "SYSTEM"],
            [2, "WORKSPACE"],
          ],
          1,
        );
    },
    "../proto/dist/generated/agent/v1/selected_context_pb.js"(t, r, s) {
      s.d(r, { AW: () => M, Ps: () => U, bf: () => K, d: () => d, uM: () => z, xv: () => ot });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/generated/agent/v1/utils_pb.js"),
        o = s("../proto/dist/generated/agent/v1/ls_exec_pb.js"),
        a = s("../proto/dist/generated/agent/v1/cursor_rules_pb.js"),
        u = s("../proto/dist/generated/agent/v1/agent_skills_pb.js"),
        c = s("../proto/dist/runtime/compact.js");
      const l = "agent.v1.";
      class m extends c.HL {
        static get runtime() {
          return (0, c.kU)(this, "runtime", e.C);
        }
        static $p() {
          return l;
        }
      }
      var f = (0, c.QT)(
        e.C,
        l,
        "SelectedPluginCapabilityType",
        [
          [0, "UNSPECIFIED"],
          [1, "COMMAND"],
          [2, "SKILL"],
          [3, "SUBAGENT"],
        ],
        1,
      );
      class d extends m {
        constructor(t) {
          (super(),
            (this.dataOrBlobId = { case: void 0 }),
            (this.uuid = ""),
            (this.path = ""),
            (this.mimeType = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return [
            "SelectedImage|1 blob_id 12 data_or_blob_id|8 data 12 data_or_blob_id|9 blob_id_with_data #0 data_or_blob_id|10 prompt_upload_ref #1 data_or_blob_id|2 uuid 9|3 path 9|4 dimension #2|7 mime_type 9",
            h,
            g,
            _,
          ];
        }
      }
      class h extends m {
        constructor(t) {
          (super(),
            (this.blobId = new Uint8Array(0)),
            (this.data = new Uint8Array(0)),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["SelectedImage.BlobIdWithData|1 blob_id 12|2 data 12"];
        }
      }
      class _ extends m {
        constructor(t) {
          (super(), (this.width = 0), (this.height = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["SelectedImage.Dimension|1 width 5|2 height 5"];
        }
      }
      class g extends m {
        constructor(t) {
          (super(), (this.uploadId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["PromptUploadRef|1 upload_id 9"];
        }
      }
      class p extends m {
        constructor(t) {
          (super(),
            (this.dataOrBlobId = { case: void 0 }),
            (this.uuid = ""),
            (this.filename = ""),
            (this.mimeType = ""),
            (this.path = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return [
            "SelectedDocument|1 blob_id 12 data_or_blob_id|8 data 12 data_or_blob_id|9 blob_id_with_data #0 data_or_blob_id|10 prompt_upload_ref #1 data_or_blob_id|2 uuid 9|3 filename 9|4 mime_type 9|7 path 9",
            J,
            g,
          ];
        }
      }
      class J extends m {
        constructor(t) {
          (super(),
            (this.blobId = new Uint8Array(0)),
            (this.data = new Uint8Array(0)),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return ["SelectedDocument.BlobIdWithData|1 blob_id 12|2 data 12"];
        }
      }
      class w extends m {
        constructor(t) {
          (super(),
            (this.dataOrBlobId = { case: void 0 }),
            (this.uuid = ""),
            (this.path = ""),
            (this.mimeType = ""),
            (this.filename = ""),
            (this.materializeToFilesystem = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return [
            "SelectedVideo|1 blob_id 12 data_or_blob_id|8 data 12 data_or_blob_id|9 blob_id_with_data #0 data_or_blob_id|11 signed_url #1 data_or_blob_id|13 prompt_upload_ref #2 data_or_blob_id|2 uuid 9|3 path 9|4 fps 2?|7 mime_type 9|10 filename 9|12 materialize_to_filesystem 8",
            C,
            S,
            g,
          ];
        }
      }
      class C extends m {
        constructor(t) {
          (super(),
            (this.blobId = new Uint8Array(0)),
            (this.data = new Uint8Array(0)),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return ["SelectedVideo.BlobIdWithData|1 blob_id 12|2 data 12"];
        }
      }
      class S extends m {
        constructor(t) {
          (super(),
            (this.url = ""),
            (this.key = ""),
            (this.expiresAtUnixMs = n.M.zero),
            (this.refreshAfterUnixMs = n.M.zero),
            (this.conversationId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return [
            "SelectedVideo.SignedUrl|1 url 9|2 key 9|3 expires_at_unix_ms 3|4 refresh_after_unix_ms 3|5 conversation_id 9",
          ];
        }
      }
      class y extends m {
        constructor(t) {
          (super(), (this.dataOrBlobId = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(y, t, r);
        }
        static $() {
          return ["ExtraContextEntry|1 data 9 data_or_blob_id|2 blob_id 12 data_or_blob_id"];
        }
      }
      class B extends m {
        constructor(t) {
          (super(), (this.content = ""), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new B().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new B().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new B().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(B, t, r);
        }
        static $() {
          return ["SelectedFile|1 content 9|2 path 9|3 relative_path 9?"];
        }
      }
      class q extends m {
        constructor(t) {
          (super(), (this.content = ""), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return ["SelectedCodeSelection|1 content 9|2 path 9|3 relative_path 9?|4 range #0", i.Q6];
        }
      }
      class b extends m {
        constructor(t) {
          (super(), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new b().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new b().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new b().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(b, t, r);
        }
        static $() {
          return ["SelectedTerminal|1 content 9|2 title 9?|3 path 9?"];
        }
      }
      class x extends m {
        constructor(t) {
          (super(), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new x().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new x().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new x().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(x, t, r);
        }
        static $() {
          return ["SelectedTerminalSelection|1 content 9|2 title 9?|3 path 9?|4 range #0", i.Q6];
        }
      }
      class P extends m {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return ["SelectedFolder|1 path 9|2 relative_path 9?|3 directory_tree #0", o.vq];
        }
      }
      class v extends m {
        constructor(t) {
          (super(), (this.url = ""), (this.uuid = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new v().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new v().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new v().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(v, t, r);
        }
        static $() {
          return [
            "SelectedExternalLink|1 url 9|2 uuid 9|3 pdf_content 9?|4 is_pdf 8?|5 filename 9?|6 blob_id 12?",
          ];
        }
      }
      class $ extends m {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($, t, r);
        }
        static $() {
          return ["SelectedCursorRule|1 rule #0", a.DX];
        }
      }
      class E extends m {
        constructor(t) {
          (super(),
            (this.content = ""),
            (this.fullContentLengthCharCount = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new E().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new E().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new E().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(E, t, r);
        }
        static $() {
          return ["SelectedGitDiff|1 content 9|2 full_content_length_char_count 5"];
        }
      }
      class I extends m {
        constructor(t) {
          (super(),
            (this.content = ""),
            (this.fullContentLengthCharCount = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new I().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new I().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new I().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(I, t, r);
        }
        static $() {
          return ["SelectedGitDiffFromBranchToMain|1 content 9|2 full_content_length_char_count 5"];
        }
      }
      class T extends m {
        constructor(t) {
          (super(),
            (this.sha = ""),
            (this.message = ""),
            (this.diff = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new T().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new T().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new T().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(T, t, r);
        }
        static $() {
          return ["SelectedGitCommit|1 sha 9|2 message 9|3 description 9?|4 diff 9"];
        }
      }
      class k extends m {
        constructor(t) {
          (super(),
            (this.number = 0),
            (this.url = ""),
            (this.folderPath = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new k().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new k().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new k().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(k, t, r);
        }
        static $() {
          return [
            "SelectedPullRequest|1 number 5|2 url 9|3 title 9?|4 folder_path 9|5 summary_json 9?|6 description 9?|7 blob_id 12?",
          ];
        }
      }
      class R extends m {
        constructor(t) {
          (super(),
            (this.prUrl = ""),
            (this.filePath = ""),
            (this.startLine = 0),
            (this.endLine = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new R().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new R().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new R().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(R, t, r);
        }
        static $() {
          return [
            "SelectedGitPRDiffSelection|1 pr_url 9|2 file_path 9|3 start_line 5|4 end_line 5|5 diff_content 9?|6 blob_id 12?",
          ];
        }
      }
      class A extends m {
        constructor(t) {
          (super(),
            (this.pluginId = ""),
            (this.capabilityType = f.UNSPECIFIED),
            (this.sourcePath = ""),
            (this.snapshotToken = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new A().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new A().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new A().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(A, t, r);
        }
        static $() {
          return [
            "SelectedPluginCapabilityRef|1 plugin_id 9|2 capability_type #0|3 source_path 9|4 snapshot_token 9|5 resolved_commit_sha 9?",
            f,
          ];
        }
      }
      class U extends m {
        constructor(t) {
          (super(), (this.name = ""), (this.content = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new U().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new U().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new U().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(U, t, r);
        }
        static $() {
          return [
            "SelectedCursorCommand|1 name 9|2 content 9|3 plugin_capability #0?|4 full_path 9?|5 display_name 9?|6 repo_source #1?",
            A,
            D,
          ];
        }
      }
      class D extends m {
        constructor(t) {
          (super(), (this.repoUrl = ""), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new D().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new D().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new D().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(D, t, r);
        }
        static $() {
          return ["SelectedRepoSlashSource|1 repo_url 9|2 path 9"];
        }
      }
      class N extends m {
        constructor(t) {
          (super(), (this.docId = ""), (this.name = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new N().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new N().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new N().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(N, t, r);
        }
        static $() {
          return ["SelectedDocumentation|1 doc_id 9|2 name 9"];
        }
      }
      class M extends m {
        constructor(t) {
          (super(), (this.agentId = ""), (this.name = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new M().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new M().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new M().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(M, t, r);
        }
        static $() {
          return ["SelectedPastChat|1 agent_id 9|2 name 9"];
        }
      }
      class L extends m {
        constructor(t) {
          (super(), (this.name = ""), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new L().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new L().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new L().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(L, t, r);
        }
        static $() {
          return ["RecentAgent|1 name 9|2 path 9|3 overview 9?"];
        }
      }
      class j extends m {
        constructor(t) {
          (super(), (this.recentAgents = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new j().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new j().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new j().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(j, t, r);
        }
        static $() {
          return ["RecentAgentsContext|1 recent_agents #0*", L];
        }
      }
      class F extends m {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new F().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new F().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new F().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(F, t, r);
        }
        static $() {
          return ["CallFrame|1 function_name 9?|2 url 9?|3 line_number 5?|4 column_number 5?"];
        }
      }
      class O extends m {
        constructor(t) {
          (super(), (this.callFrames = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new O().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new O().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new O().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(O, t, r);
        }
        static $() {
          return ["StackTrace|1 call_frames #0*|2 raw_stack_trace 9?", F];
        }
      }
      class G extends m {
        constructor(t) {
          (super(),
            (this.message = ""),
            (this.timestamp = 0),
            (this.level = ""),
            (this.clientName = ""),
            (this.sessionId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new G().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new G().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new G().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(G, t, r);
        }
        static $() {
          return [
            "SelectedConsoleLog|1 message 9|2 timestamp 1|3 level 9|4 client_name 9|5 session_id 9|6 stack_trace #0?|7 object_data_json 9?",
            O,
          ];
        }
      }
      class H extends m {
        constructor(t) {
          (super(),
            (this.element = ""),
            (this.xpath = ""),
            (this.textContent = ""),
            (this.extra = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new H().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new H().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new H().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(H, t, r);
        }
        static $() {
          return [
            "SelectedUIElement|1 element 9|2 xpath 9|3 text_content 9|4 extra 9|5 component 9?|6 component_props_json 9?",
          ];
        }
      }
      class Q extends m {
        constructor(t) {
          (super(), (this.name = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Q, t, r);
        }
        static $() {
          return ["SelectedSubagent|1 name 9"];
        }
      }
      class W extends m {
        constructor(t) {
          (super(), (this.browserId = ""), (this.url = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new W().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new W().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new W().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(W, t, r);
        }
        static $() {
          return ["SelectedBrowser|1 browser_id 9|2 url 9|3 page_title 9?"];
        }
      }
      class z extends m {
        constructor(t) {
          (super(), (this.repoUrl = ""), (this.label = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new z().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new z().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new z().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(z, t, r);
        }
        static $() {
          return ["SelectedRepository|1 repo_url 9|2 label 9"];
        }
      }
      class K extends m {
        constructor(t) {
          (super(), (this.environmentPublicId = ""), (this.label = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new K().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new K().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new K().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(K, t, r);
        }
        static $() {
          return ["SelectedEnvironment|1 environment_public_id 9|2 label 9"];
        }
      }
      class V extends m {
        constructor(t) {
          (super(),
            (this.filesToCommit = []),
            (this.filesToExcludeFromCommit = []),
            (this.shouldStageAllChanges = !1),
            (this.filesToCommitWithStatus = []),
            (this.filesToExcludeFromCommitWithStatus = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new V().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new V().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new V().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(V, t, r);
        }
        static $() {
          return [
            "SelectedAgenticGitActionCommitParams|1 files_to_commit 9*|2 files_to_exclude_from_commit 9*|3 should_stage_all_changes 8|4 create_pr_draft 8?|5 files_to_commit_with_status #0*|6 files_to_exclude_from_commit_with_status #0*",
            Y,
          ];
        }
      }
      class X extends m {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new X().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new X().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new X().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(X, t, r);
        }
        static $() {
          return ["SelectedAgenticGitActionCreateBranchParams"];
        }
      }
      class Y extends m {
        constructor(t) {
          (super(), (this.path = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Y, t, r);
        }
        static $() {
          return ["SelectedAgenticGitFileWithStatus|1 path 9|2 status 9?"];
        }
      }
      class Z extends m {
        constructor(t) {
          (super(), (this.filesToPush = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Z().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Z().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Z().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Z, t, r);
        }
        static $() {
          return ["SelectedAgenticGitActionPushParams|1 files_to_push 9*|2 create_pr_draft 8?"];
        }
      }
      class tt extends m {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new tt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new tt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new tt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(tt, t, r);
        }
        static $() {
          return ["SelectedAgenticGitActionFixMergeConflictsParams|1 base_branch 9?|2 pr_url 9?"];
        }
      }
      class rt extends m {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new rt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new rt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new rt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(rt, t, r);
        }
        static $() {
          return ["SelectedAgenticGitActionBabysitPrInCloudParams|1 base_branch 9?"];
        }
      }
      class st extends m {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new st().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new st().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new st().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(st, t, r);
        }
        static $() {
          return ["SelectedAgenticGitActionUpdateBranchParams|1 base_branch 9?"];
        }
      }
      class et extends m {
        constructor(t) {
          (super(), (this.remoteBranch = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new et().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new et().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new et().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(et, t, r);
        }
        static $() {
          return ["SelectedAgenticGitActionPullLocallyParams|1 remote_branch 9"];
        }
      }
      class nt extends m {
        constructor(t) {
          (super(), (this.params = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new nt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new nt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new nt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(nt, t, r);
        }
        static $() {
          return [
            "SelectedAgenticGitAction|2 commit_params #0 params|6 commit_and_push_params #0 params|3 push_params #1 params|7 create_pr_params #1 params|8 create_pr_with_changes_params #0 params|4 fix_merge_conflicts_params #2 params|11 babysit_pr_in_cloud_params #3 params|14 apply_locally_params #4 params|15 checkout_branch_params #4 params|12 create_branch_and_commit_params #0 params|13 create_branch_commit_and_push_params #0 params|16 update_branch_params #5 params|17 create_branch_params #6 params|5 branch_context #7?|9 path_to_template_file 9?|10 path_to_template_dir 9?",
            V,
            Z,
            tt,
            rt,
            et,
            st,
            X,
            it,
          ];
        }
      }
      class it extends m {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new it().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new it().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new it().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(it, t, r);
        }
        static $() {
          return [
            "SelectedGitBranchContext|1 current_branch 9?|2 base_branch 9?|3 agent_branch_prefix 9?",
          ];
        }
      }
      class ot extends m {
        constructor(t) {
          (super(),
            (this.selectedImages = []),
            (this.extraContext = []),
            (this.extraContextEntries = []),
            (this.files = []),
            (this.codeSelections = []),
            (this.terminals = []),
            (this.terminalSelections = []),
            (this.folders = []),
            (this.externalLinks = []),
            (this.cursorRules = []),
            (this.cursorCommands = []),
            (this.documentations = []),
            (this.uiElements = []),
            (this.consoleLogs = []),
            (this.gitCommits = []),
            (this.pastChats = []),
            (this.gitPrDiffSelections = []),
            (this.selectedPullRequests = []),
            (this.selectedSubagents = []),
            (this.selectedVideos = []),
            (this.selectedBrowsers = []),
            (this.selectedDocuments = []),
            (this.selectedSkills = []),
            (this.selectedRepositories = []),
            (this.selectedEnvironments = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ot().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ot().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ot().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ot, t, r);
        }
        static $() {
          return [
            "SelectedContext|1 selected_images #0*|2 invocation_context #1?|3 extra_context 9*|16 extra_context_entries #2*|4 files #3*|5 code_selections #4*|6 terminals #5*|7 terminal_selections #6*|8 folders #7*|9 external_links #8*|10 cursor_rules #9*|18 git_diff #10?|11 git_diff_from_branch_to_main #11?|12 cursor_commands #12*|13 documentations #13*|14 ui_elements #14*|15 console_logs #15*|17 git_commits #16*|19 past_chats #17*|20 git_pr_diff_selections #18*|21 selected_pull_requests #19*|22 selected_subagents #20*|23 selected_videos #21*|24 selected_browsers #22*|25 selected_documents #23*|26 selected_skills #24*|27 recent_agents_context #25?|34 selected_agentic_git_action #26?|35 selected_repositories #27*|36 selected_environments #28*",
            d,
            at,
            y,
            B,
            q,
            b,
            x,
            P,
            v,
            $,
            E,
            I,
            U,
            N,
            H,
            G,
            T,
            M,
            R,
            k,
            Q,
            w,
            W,
            p,
            u.N,
            j,
            nt,
            z,
            K,
          ];
        }
      }
      class at extends m {
        constructor(t) {
          (super(), (this.data = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new at().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new at().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new at().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(at, t, r);
        }
        static $() {
          return [
            "InvocationContext|1 slack_thread #0 data|2 github_pr #1 data|3 ide_state #2 data|4 microsoft_teams_thread #3 data|10 blob_id 12 data",
            ut,
            lt,
            ft,
            ct,
          ];
        }
      }
      class ut extends m {
        constructor(t) {
          (super(), (this.thread = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ut().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ut().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ut().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ut, t, r);
        }
        static $() {
          return [
            "InvocationContext.SlackThread|1 thread 9|2 channel_name 9?|3 channel_purpose 9?|4 channel_topic 9?|5 sender_name 9?|6 sender_id 9?|7 sender_type 9?|8 is_directly_addressed 8?|9 message_permalink 9?",
          ];
        }
      }
      class ct extends m {
        constructor(t) {
          (super(), (this.thread = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ct().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ct().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ct().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ct, t, r);
        }
        static $() {
          return [
            "InvocationContext.MicrosoftTeamsThread|1 thread 9|2 channel_name 9?|3 team_name 9?|4 channel_description 9?|5 team_description 9?",
          ];
        }
      }
      class lt extends m {
        constructor(t) {
          (super(),
            (this.title = ""),
            (this.description = ""),
            (this.comments = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new lt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new lt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new lt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(lt, t, r);
        }
        static $() {
          return [
            "InvocationContext.GithubPR|1 title 9|2 description 9|3 comments 9|4 ci_failures 9?|5 code_tour_view #0?",
            mt,
          ];
        }
      }
      class mt extends m {
        constructor(t) {
          (super(), (this.headSha = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new mt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new mt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new mt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(mt, t, r);
        }
        static $() {
          return [
            "InvocationContext.GithubPR.CodeTourView|1 head_sha 9|2 current_revision_id 9?|3 visible_section_id 9?|4 visible_step_id 9?|5 path_scope_prefix 9?",
          ];
        }
      }
      class ft extends m {
        constructor(t) {
          (super(),
            (this.visibleFiles = []),
            (this.recentlyViewedFiles = []),
            (this.currentlyViewedPrs = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ft().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ft().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ft().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ft, t, r);
        }
        static $() {
          return [
            "InvocationContext.IdeState|1 visible_files #0*|2 recently_viewed_files #0*|3 currently_viewed_prs #1*",
            dt,
            _t,
          ];
        }
      }
      class dt extends m {
        constructor(t) {
          (super(), (this.path = ""), (this.totalLines = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new dt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new dt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new dt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(dt, t, r);
        }
        static $() {
          return [
            "InvocationContext.IdeState.File|1 path 9|2 relative_path 9?|3 cursor_position #0?|4 total_lines 5|5 active_command 9?",
            ht,
          ];
        }
      }
      class ht extends m {
        constructor(t) {
          (super(), (this.line = 0), (this.text = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ht().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ht().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ht().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ht, t, r);
        }
        static $() {
          return ["InvocationContext.IdeState.File.CursorPosition|1 line 5|2 text 9"];
        }
      }
      class _t extends m {
        constructor(t) {
          (super(), (this.number = 0), (this.url = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _t().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _t().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _t().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_t, t, r);
        }
        static $() {
          return [
            "InvocationContext.IdeState.ViewedPullRequest|1 number 5|2 url 9|3 title 9?|4 folder_path 9?|5 summary_json 9?|6 description 9?",
          ];
        }
      }
    },
    "../proto/dist/generated/agent/v1/setup_vm_environment_tool_pb.js"(t, r, s) {
      s.d(r, { BI: () => o, JH: () => u, MU: () => c, r$: () => a });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(),
            (this.installCommand = ""),
            (this.startCommand = ""),
            (this.dockerfileContents = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return [
            "SetupVmEnvironmentArgs|2 install_command 9|3 start_command 9|4 dockerfile_contents 9",
          ];
        }
      }
      class a extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["SetupVmEnvironmentResult|1 success #0 result", u];
        }
      }
      class u extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["SetupVmEnvironmentSuccess"];
        }
      }
      class c extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["SetupVmEnvironmentToolCall|1 args #0|2 result #1", o, a];
        }
      }
    },
    "../proto/dist/generated/agent/v1/shell_exec_pb.js"(t, r, s) {
      s.d(r, {
        $F: () => y,
        Db: () => T,
        E4: () => w,
        FI: () => N,
        HO: () => _,
        Hu: () => B,
        In: () => b,
        Jg: () => f,
        Lv: () => h,
        Ng: () => U,
        Pv: () => p,
        QR: () => M,
        W4: () => v,
        Y9: () => A,
        _d: () => m,
        a: () => P,
        b: () => x,
        eG: () => j,
        iA: () => d,
        jK: () => q,
        jn: () => O,
        mJ: () => G,
        o0: () => I,
        pZ: () => F,
        r6: () => g,
        rI: () => D,
        tD: () => R,
        vb: () => k,
        xC: () => L,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/generated/agent/v1/sandbox_pb.js"),
        o = s("../proto/dist/generated/agent/v1/utils_pb.js"),
        a = s("../proto/dist/generated/agent/v1/hook_additional_context_pb.js"),
        u = s("../proto/dist/runtime/compact.js");
      const c = "agent.v1.";
      class l extends u.HL {
        static get runtime() {
          return (0, u.kU)(this, "runtime", e.C);
        }
        static $p() {
          return c;
        }
      }
      var m = (0, u.QT)(
          e.C,
          c,
          "TimeoutBehavior",
          [
            [0, "UNSPECIFIED"],
            [1, "CANCEL"],
            [2, "BACKGROUND"],
          ],
          1,
        ),
        f = (0, u.QT)(
          e.C,
          c,
          "ShellBackgroundReason",
          [
            [0, "UNSPECIFIED"],
            [1, "TIMEOUT"],
            [2, "USER_REQUEST"],
          ],
          1,
        ),
        d = (0, u.QT)(
          e.C,
          c,
          "ForceBackgroundShellStatus",
          [
            [0, "UNSPECIFIED"],
            [1, "ACCEPTED"],
            [2, "NOT_FOUND"],
          ],
          1,
        ),
        h = (0, u.QT)(
          e.C,
          c,
          "ShellAbortReason",
          [
            [0, "UNSPECIFIED"],
            [1, "USER_ABORT"],
            [2, "TIMEOUT"],
          ],
          1,
        );
      class _ extends l {
        constructor(t) {
          (super(),
            (this.parsingFailed = !1),
            (this.executableCommands = []),
            (this.hasRedirects = !1),
            (this.hasCommandSubstitution = !1),
            (this.redirects = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return [
            "ShellCommandParsingResult|1 parsing_failed 8|2 executable_commands #0*|3 has_redirects 8|4 has_command_substitution 8|5 all_redirects_are_dev_null 8?|6 redirects #1*",
            p,
            J,
          ];
        }
      }
      class g extends l {
        constructor(t) {
          (super(), (this.type = ""), (this.value = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["ShellCommandParsingResult.ExecutableCommandArg|1 type 9|2 value 9"];
        }
      }
      class p extends l {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.args = []),
            (this.fullText = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return ["ShellCommandParsingResult.ExecutableCommand|1 name 9|2 args #0*|3 full_text 9", g];
        }
      }
      class J extends l {
        constructor(t) {
          (super(),
            (this.operator = ""),
            (this.destinationFds = []),
            (this.targetNodeType = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return [
            "ShellCommandParsingResult.Redirect|1 operator 9|2 destination_fds 13*|3 target_node_type 9|4 target_text 9?",
          ];
        }
      }
      class w extends l {
        constructor(t) {
          (super(),
            (this.commands = []),
            (this.suggestedSandboxMode = C.UNSPECIFIED),
            (this.classificationFailed = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return [
            "CommandClassifierResult|1 commands #0*|2 suggested_sandbox_mode #1|3 classification_failed 8",
            S,
            C,
          ];
        }
      }
      var C = (0, u.QT)(
        e.C,
        c,
        "CommandClassifierResult.SuggestedSandboxMode",
        [
          [0, "UNSPECIFIED"],
          [1, "SANDBOX"],
          [2, "NO_SANDBOX"],
          [3, "UNDETERMINED"],
        ],
        1,
      );
      class S extends l {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.arguments = []),
            (this.subcommandTokens = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return [
            "CommandClassifierResult.ClassifiedCommand|1 name 9|2 arguments 9*|3 suggested_allowlist_entry 9?|4 subcommand_tokens 9*",
          ];
        }
      }
      class y extends l {
        constructor(t) {
          (super(), (this.pattern = ""), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(y, t, r);
        }
        static $() {
          return [
            "ShellOutputNotificationConfig|1 pattern 9|2 reason 9|3 debounce 1?|4 notification_limit 5?",
          ];
        }
      }
      class B extends l {
        constructor(t) {
          (super(), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new B().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new B().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new B().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(B, t, r);
        }
        static $() {
          return ["ForceBackgroundShellArgs|1 tool_call_id 9"];
        }
      }
      class q extends l {
        constructor(t) {
          (super(), (this.status = d.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return ["ForceBackgroundShellResult|1 status #0|2 shell_result #1?", d, v];
        }
      }
      class b extends l {
        constructor(t) {
          (super(), (this.kind = x.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new b().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new b().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new b().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(b, t, r);
        }
        static $() {
          return ["ShellHookApprovalRequirement|1 kind #0|2 reason 9?", x];
        }
      }
      var x = (0, u.QT)(
        e.C,
        c,
        "ShellHookApprovalRequirement.Kind",
        [
          [0, "UNSPECIFIED"],
          [1, "FORCE_PROMPT"],
        ],
        1,
      );
      class P extends l {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.timeout = 0),
            (this.toolCallId = ""),
            (this.simpleCommands = []),
            (this.hasInputRedirect = !1),
            (this.hasOutputRedirect = !1),
            (this.isBackground = !1),
            (this.skipApproval = !1),
            (this.timeoutBehavior = m.UNSPECIFIED),
            (this.closeStdin = !1),
            (this.adminCommandDenylist = []),
            (this.smartModeClassifierAllowed = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return [
            "ShellArgs|1 command 9|2 working_directory 9|3 timeout 5|4 tool_call_id 9|5 simple_commands 9*|6 has_input_redirect 8|7 has_output_redirect 8|8 parsing_result #0|9 requested_sandbox_policy #1?|10 file_output_threshold_bytes 4?|11 is_background 8|12 skip_approval 8|13 timeout_behavior #2|14 hard_timeout 5?|15 description 9?|16 classifier_result #3?|17 close_stdin 8|18 output_notification #4?|19 smart_mode_approval #5?|20 hook_approval_requirement #6?|21 conversation_id 9?|22 admin_command_denylist 9*|23 request_id 9?|24 secret_scope_id 9?|25 smart_mode_classifier_allowed 8|26 desktop_lease_actor_id 9?",
            _,
            i.Mw,
            m,
            w,
            y,
            o.UC,
            b,
          ];
        }
      }
      class v extends l {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new v().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new v().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new v().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(v, t, r);
        }
        static $() {
          return [
            "ShellResult|1 success #0 result|2 failure #1 result|3 timeout #2 result|4 rejected #3 result|5 spawn_error #4 result|7 permission_denied #5 result|101 sandbox_policy #6?|102 is_background 8?|103 terminals_folder 9?|104 pid 13?",
            M,
            L,
            j,
            F,
            G,
            O,
            i.Mw,
          ];
        }
      }
      class $ extends l {
        constructor(t) {
          (super(),
            (this.kind = E.UNSPECIFIED),
            (this.memoryLimitBytes = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($, t, r);
        }
        static $() {
          return ["ShellOomKill|1 kind #0|2 memory_limit_bytes 4", E];
        }
      }
      var E = (0, u.QT)(
        e.C,
        c,
        "ShellOomKill.Kind",
        [
          [0, "UNSPECIFIED"],
          [1, "COMMAND_KILLED"],
          [2, "COMMAND_FAILED"],
          [3, "UNCONFIRMED"],
        ],
        1,
      );
      class I extends l {
        constructor(t) {
          (super(), (this.data = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new I().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new I().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new I().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(I, t, r);
        }
        static $() {
          return ["ShellStreamStdout|1 data 9"];
        }
      }
      class T extends l {
        constructor(t) {
          (super(), (this.data = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new T().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new T().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new T().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(T, t, r);
        }
        static $() {
          return ["ShellStreamStderr|1 data 9"];
        }
      }
      class k extends l {
        constructor(t) {
          (super(),
            (this.code = 0),
            (this.cwd = ""),
            (this.aborted = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new k().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new k().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new k().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(k, t, r);
        }
        static $() {
          return [
            "ShellStreamExit|1 code 13|2 cwd 9|3 output_location #0?|4 aborted 8|5 abort_reason #1?|6 local_execution_time_ms 5?|7 oom_kill #2?",
            o.pV,
            h,
            $,
          ];
        }
      }
      class R extends l {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new R().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new R().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new R().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(R, t, r);
        }
        static $() {
          return ["ShellStreamStart|1 sandbox_policy #0?|2 command 9?", i.Mw];
        }
      }
      class A extends l {
        constructor(t) {
          (super(),
            (this.shellId = 0),
            (this.command = ""),
            (this.workingDirectory = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new A().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new A().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new A().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(A, t, r);
        }
        static $() {
          return [
            "ShellStreamBackgrounded|1 shell_id 13|2 command 9|3 working_directory 9|4 pid 13?|5 ms_to_wait 5?|6 reason #0?",
            f,
          ];
        }
      }
      class U extends l {
        constructor(t) {
          (super(), (this.hookAdditionalContexts = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new U().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new U().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new U().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(U, t, r);
        }
        static $() {
          return ["ShellStreamHookContext|1 hook_additional_contexts #0*", a.C];
        }
      }
      class D extends l {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.sandboxPolicyType = ""),
            (this.reason = ""),
            (this.isReadonly = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new D().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new D().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new D().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(D, t, r);
        }
        static $() {
          return [
            "ShellSandboxUnsupported|1 command 9|2 working_directory 9|3 sandbox_policy_type 9|4 reason 9|5 is_readonly 8",
          ];
        }
      }
      class N extends l {
        constructor(t) {
          (super(), (this.event = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new N().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new N().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new N().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(N, t, r);
        }
        static $() {
          return [
            "ShellStream|1 stdout #0 event|2 stderr #1 event|3 exit #2 event|4 start #3 event|5 rejected #4 event|6 permission_denied #5 event|7 backgrounded #6 event|8 hook_context #7 event|9 sandbox_unsupported #8 event",
            I,
            T,
            k,
            R,
            F,
            O,
            A,
            U,
            D,
          ];
        }
      }
      class M extends l {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.exitCode = 0),
            (this.signal = ""),
            (this.stdout = ""),
            (this.stderr = ""),
            (this.executionTime = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new M().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new M().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new M().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(M, t, r);
        }
        static $() {
          return [
            "ShellSuccess|1 command 9|2 working_directory 9|3 exit_code 5|4 signal 9|5 stdout 9|6 stderr 9|7 execution_time 5|8 output_location #0?|9 shell_id 13?|10 interleaved_output 9?|11 pid 13?|12 ms_to_wait 5?|13 local_execution_time_ms 5?|14 background_reason #1?|15 output_head 9?|16 output_tail 9?|17 elided_chars 13?",
            o.pV,
            f,
          ];
        }
      }
      class L extends l {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.exitCode = 0),
            (this.signal = ""),
            (this.stdout = ""),
            (this.stderr = ""),
            (this.executionTime = 0),
            (this.aborted = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new L().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new L().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new L().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(L, t, r);
        }
        static $() {
          return [
            "ShellFailure|1 command 9|2 working_directory 9|3 exit_code 5|4 signal 9|5 stdout 9|6 stderr 9|7 execution_time 5|8 output_location #0?|9 interleaved_output 9?|10 abort_reason #1?|11 aborted 8|12 local_execution_time_ms 5?|13 output_head 9?|14 output_tail 9?|15 elided_chars 13?|16 oom_kill #2?",
            o.pV,
            h,
            $,
          ];
        }
      }
      class j extends l {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.timeoutMs = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new j().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new j().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new j().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(j, t, r);
        }
        static $() {
          return ["ShellTimeout|1 command 9|2 working_directory 9|3 timeout_ms 5"];
        }
      }
      class F extends l {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.reason = ""),
            (this.isReadonly = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new F().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new F().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new F().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(F, t, r);
        }
        static $() {
          return ["ShellRejected|1 command 9|2 working_directory 9|3 reason 9|4 is_readonly 8"];
        }
      }
      class O extends l {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.error = ""),
            (this.isReadonly = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new O().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new O().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new O().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(O, t, r);
        }
        static $() {
          return ["ShellPermissionDenied|1 command 9|2 working_directory 9|3 error 9|4 is_readonly 8"];
        }
      }
      class G extends l {
        constructor(t) {
          (super(),
            (this.command = ""),
            (this.workingDirectory = ""),
            (this.error = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new G().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new G().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new G().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(G, t, r);
        }
        static $() {
          return ["ShellSpawnError|1 command 9|2 working_directory 9|3 error 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/subagents_pb.js"(t, r, s) {
      s.d(r, {
        FL: () => m,
        OT: () => P,
        U6: () => l,
        _L: () => f,
        b$: () => a,
        dU: () => u,
        qL: () => c,
        zz: () => x,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      const i = "agent.v1.";
      class o extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return i;
        }
      }
      var a = (0, n.QT)(
          e.C,
          i,
          "CustomSubagentPermissionMode",
          [
            [0, "UNSPECIFIED"],
            [1, "DEFAULT"],
            [2, "READONLY"],
            [3, "AGENT_ONLY"],
          ],
          1,
        ),
        u = (0, n.QT)(
          e.C,
          i,
          "SubagentExecutionEnvironment",
          [
            [0, "UNSPECIFIED"],
            [1, "LOCAL"],
            [2, "CLOUD"],
          ],
          1,
        ),
        c = (0, n.QT)(
          e.C,
          i,
          "SubagentBackgroundReason",
          [
            [0, "UNSPECIFIED"],
            [1, "AGENT_REQUEST"],
            [2, "USER_REQUEST"],
            [3, "QUEUED_FOLLOW_UP"],
          ],
          1,
        ),
        l = (0, n.QT)(
          e.C,
          i,
          "BackgroundTaskCompletionReason",
          [
            [0, "UNSPECIFIED"],
            [1, "TASK_FINISHED"],
            [2, "TASK_PROGRESS"],
            [3, "WORKER_REPARENTED"],
            [4, "WORKER_MESSAGE"],
            [5, "WORKER_NEEDS_ATTENTION"],
            [6, "PROJECT_SESSION_MESSAGE"],
          ],
          1,
        ),
        m = (0, n.QT)(
          e.C,
          i,
          "TaskMode",
          [
            [0, "UNSPECIFIED"],
            [1, "AGENT"],
            [2, "PLAN"],
          ],
          1,
        );
      class f extends o {
        constructor(t) {
          (super(), (this.type = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return [
            "SubagentType|1 unspecified #0 type|2 computer_use #1 type|3 custom #2 type|4 explore #3 type|5 media_review #4 type|6 bash #5 type|7 browser_use #6 type|8 shell #7 type|9 vm_setup_helper #8 type|10 debug #9 type|11 cursor_guide #10 type|12 watch_video #11 type|13 computer_use_v2 #12 type",
            d,
            h,
            b,
            _,
            g,
            p,
            w,
            J,
            C,
            S,
            y,
            B,
            q,
          ];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["SubagentTypeUnspecified"];
        }
      }
      class h extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["SubagentTypeComputerUse"];
        }
      }
      class _ extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["SubagentTypeExplore"];
        }
      }
      class g extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["SubagentTypeMediaReview"];
        }
      }
      class p extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return ["SubagentTypeBash"];
        }
      }
      class J extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return ["SubagentTypeShell"];
        }
      }
      class w extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["SubagentTypeBrowserUse"];
        }
      }
      class C extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return ["SubagentTypeVmSetupHelper"];
        }
      }
      class S extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return ["SubagentTypeDebug"];
        }
      }
      class y extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(y, t, r);
        }
        static $() {
          return ["SubagentTypeCursorGuide"];
        }
      }
      class B extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new B().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new B().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new B().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(B, t, r);
        }
        static $() {
          return ["SubagentTypeWatchVideo"];
        }
      }
      class q extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return ["SubagentTypeComputerUseV2"];
        }
      }
      class b extends o {
        constructor(t) {
          (super(), (this.name = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new b().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new b().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new b().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(b, t, r);
        }
        static $() {
          return ["SubagentTypeCustom|1 name 9"];
        }
      }
      class x extends o {
        constructor(t) {
          (super(),
            (this.fullPath = ""),
            (this.name = ""),
            (this.description = ""),
            (this.tools = []),
            (this.model = ""),
            (this.prompt = ""),
            (this.permissionMode = a.UNSPECIFIED),
            (this.isBackground = !1),
            (this.forceDefaultModel = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new x().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new x().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new x().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(x, t, r);
        }
        static $() {
          return [
            "CustomSubagent|1 full_path 9|2 name 9|3 description 9|4 tools 9*|5 model 9|6 prompt 9|7 permission_mode #0|8 is_background 8|9 plugin 9?|10 marketplace 9?|11 plugin_id 9?|12 marketplace_id 9?|13 force_default_model 8|14 source 9?",
            a,
          ];
        }
      }
      class P extends o {
        constructor(t) {
          (super(), (this.request = ""), (this.messageId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return ["VoiceCallNotes|1 request 9|2 message_id 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/switch_mode_tool_pb.js"(t, r, s) {
      s.d(r, { Cs: () => m, Nc: () => f, q5: () => h, rA: () => _, w$: () => d });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(), (this.targetModeId = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return ["SwitchModeArgs|1 target_mode_id 9|2 explanation 9?|3 tool_call_id 9"];
        }
      }
      class a extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return [
            "SwitchModeResult|1 success #0 result|2 error #1 result|3 rejected #2 result",
            u,
            c,
            l,
          ];
        }
      }
      class u extends i {
        constructor(t) {
          (super(), (this.fromModeId = ""), (this.toModeId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["SwitchModeSuccess|1 from_mode_id 9|2 to_mode_id 9"];
        }
      }
      class c extends i {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["SwitchModeError|1 error 9"];
        }
      }
      class l extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["SwitchModeRejected|1 reason 9"];
        }
      }
      class m extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["SwitchModeToolCall|1 args #0|2 result #1", o, a];
        }
      }
      class f extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["SwitchModeRequestQuery|1 args #0", o];
        }
      }
      class d extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["SwitchModeRequestResponse|1 approved #0 result|2 rejected #1 result", h, _];
        }
      }
      class h extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["SwitchModeRequestResponse.Approved"];
        }
      }
      class _ extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["SwitchModeRequestResponse.Rejected|1 reason 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/system_prompt_pb.js"(t, r, s) {
      s.d(r, { $: () => o });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(), (this.spec = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return ["SystemPromptSpec|1 replace 9 spec|2 append 9 spec"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/todo_tool_pb.js"(t, r, s) {
      s.d(r, { AJ: () => _, Vj: () => u, bk: () => l, kW: () => c });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/runtime/compact.js");
      const o = "agent.v1.";
      class a extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return o;
        }
      }
      var u = (0, i.QT)(
        e.C,
        o,
        "TodoStatus",
        [
          [0, "UNSPECIFIED"],
          [1, "PENDING"],
          [2, "IN_PROGRESS"],
          [3, "COMPLETED"],
          [4, "CANCELLED"],
        ],
        1,
      );
      class c extends a {
        constructor(t) {
          (super(),
            (this.id = ""),
            (this.content = ""),
            (this.status = u.UNSPECIFIED),
            (this.createdAt = n.M.zero),
            (this.updatedAt = n.M.zero),
            (this.dependencies = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return [
            "TodoItem|1 id 9|2 content 9|3 status #0|4 created_at 3|5 updated_at 3|6 dependencies 9*",
            u,
          ];
        }
      }
      class l extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["UpdateTodosToolCall|1 args #0|2 result #1", m, f];
        }
      }
      class m extends a {
        constructor(t) {
          (super(), (this.todos = []), (this.merge = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["UpdateTodosArgs|1 todos #0*|2 merge 8", c];
        }
      }
      class f extends a {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["UpdateTodosResult|1 success #0 result|2 error #1 result", d, h];
        }
      }
      class d extends a {
        constructor(t) {
          (super(),
            (this.todos = []),
            (this.totalCount = 0),
            (this.wasMerge = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["UpdateTodosSuccess|1 todos #0*|2 total_count 5|3 was_merge 8", c];
        }
      }
      class h extends a {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["UpdateTodosError|1 error 9"];
        }
      }
      class _ extends a {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["ReadTodosToolCall|1 args #0|2 result #1", g, p];
        }
      }
      class g extends a {
        constructor(t) {
          (super(), (this.statusFilter = []), (this.idFilter = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["ReadTodosArgs|1 status_filter #0*|2 id_filter 9*", u];
        }
      }
      class p extends a {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return ["ReadTodosResult|1 success #0 result|2 error #1 result", J, w];
        }
      }
      class J extends a {
        constructor(t) {
          (super(), (this.todos = []), (this.totalCount = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return ["ReadTodosSuccess|1 todos #0*|2 total_count 5", c];
        }
      }
      class w extends a {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["ReadTodosError|1 error 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/utils_pb.js"(t, r, s) {
      s.d(r, { Q6: () => a, UC: () => l, pV: () => c, yX: () => u });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["Range|1 start #0|2 end #0", u];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.line = 0), (this.column = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["Position|1 line 13|2 column 13"];
        }
      }
      class c extends o {
        constructor(t) {
          (super(),
            (this.filePath = ""),
            (this.sizeBytes = n.M.zero),
            (this.lineCount = n.M.zero),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["OutputLocation|1 file_path 9|2 size_bytes 3|3 line_count 3"];
        }
      }
      class l extends o {
        constructor(t) {
          (super(), (this.requestId = ""), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["SmartModeApproval|1 request_id 9|2 reason 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/web_fetch_tool_pb.js"(t, r, s) {
      s.d(r, { Hs: () => _, Un: () => d, fS: () => h, fd: () => f, m$: () => g });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/generated/agent/v1/utils_pb.js"),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(), (this.url = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["WebFetchArgs|1 url 9|2 tool_call_id 9"];
        }
      }
      class u extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["WebFetchResult|1 success #0 result|2 error #1 result|3 rejected #2 result", c, l, m];
        }
      }
      class c extends o {
        constructor(t) {
          (super(), (this.url = ""), (this.markdown = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["WebFetchSuccess|1 url 9|2 markdown 9|3 output_location #0?", n.pV];
        }
      }
      class l extends o {
        constructor(t) {
          (super(), (this.url = ""), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["WebFetchError|1 url 9|2 error 9"];
        }
      }
      class m extends o {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["WebFetchRejected|1 reason 9"];
        }
      }
      class f extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["WebFetchToolCall|1 args #0|2 result #1", a, u];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.skipApproval = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["WebFetchRequestQuery|1 args #0|2 skip_approval 8|3 smart_mode_approval #1", a, n.UC];
        }
      }
      class h extends o {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["WebFetchRequestResponse|1 approved #0 result|2 rejected #1 result", _, g];
        }
      }
      class _ extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["WebFetchRequestResponse.Approved"];
        }
      }
      class g extends o {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["WebFetchRequestResponse.Rejected|1 reason 9"];
        }
      }
    },
    "../proto/dist/generated/agent/v1/web_search_tool_pb.js"(t, r, s) {
      s.d(r, { KL: () => d, XJ: () => _, lI: () => h, pn: () => f, yc: () => g });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      class i extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "agent.v1.";
        }
      }
      class o extends i {
        constructor(t) {
          (super(), (this.searchTerm = ""), (this.toolCallId = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new o().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new o().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new o().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(o, t, r);
        }
        static $() {
          return ["WebSearchArgs|1 search_term 9|2 tool_call_id 9"];
        }
      }
      class a extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["WebSearchResult|1 success #0 result|2 error #1 result|3 rejected #2 result", u, c, l];
        }
      }
      class u extends i {
        constructor(t) {
          (super(), (this.references = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["WebSearchSuccess|1 references #0*", m];
        }
      }
      class c extends i {
        constructor(t) {
          (super(), (this.error = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new c().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new c().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new c().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(c, t, r);
        }
        static $() {
          return ["WebSearchError|1 error 9"];
        }
      }
      class l extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["WebSearchRejected|1 reason 9"];
        }
      }
      class m extends i {
        constructor(t) {
          (super(),
            (this.title = ""),
            (this.url = ""),
            (this.chunk = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["WebSearchReference|1 title 9|2 url 9|3 chunk 9"];
        }
      }
      class f extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["WebSearchToolCall|1 args #0|2 result #1", o, a];
        }
      }
      class d extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["WebSearchRequestQuery|1 args #0", o];
        }
      }
      class h extends i {
        constructor(t) {
          (super(), (this.result = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return ["WebSearchRequestResponse|1 approved #0 result|2 rejected #1 result", _, g];
        }
      }
      class _ extends i {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["WebSearchRequestResponse.Approved"];
        }
      }
      class g extends i {
        constructor(t) {
          (super(), (this.reason = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["WebSearchRequestResponse.Rejected|1 reason 9"];
        }
      }
    },
    "../proto/dist/generated/aiserver/v1/repository_pb.js"(t, r, s) {
      s.d(r, {
        PT: () => _,
        yX: () => g,
        bq: () => h,
        xq: () => d,
        bn: () => p,
        se: () => m,
        bD: () => C,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n =
          (s(
            "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
          ),
          s("../proto/dist/generated/aiserver/v1/utils_pb.js")),
        i = s("../proto/dist/runtime/compact.js");
      class o extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return "aiserver.v1.";
        }
      }
      class a extends o {
        constructor(t) {
          (super(),
            (this.indexId = ""),
            (this.id = ""),
            (this.summary = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new a().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new a().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new a().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(a, t, r);
        }
        static $() {
          return ["ReflectionData|1 index_id 9|2 id 9|3 summary 9"];
        }
      }
      class u extends o {
        constructor(t) {
          (super(),
            (this.nodeId = ""),
            (this.stage = ""),
            (this.content = ""),
            (this.summary = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new u().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new u().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new u().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(u, t, r);
        }
        static $() {
          return ["IndexFileData.NodeData|1 node_id 9|2 stage 9|3 content 9|4 summary 9"];
        }
      }
      e.C;
      const c = "aiserver.v1.";
      class l extends i.HL {
        static get runtime() {
          return (0, i.kU)(this, "runtime", e.C);
        }
        static $p() {
          return c;
        }
      }
      (e.C, e.C, e.C);
      var m =
          57 == s.j
            ? (0, i.QT)(
                e.C,
                c,
                "RerankerAlgorithm",
                [
                  [0, "UNSPECIFIED"],
                  [1, "LULEA"],
                  [2, "UMEA"],
                  [3, "NONE"],
                  [4, "LLAMA"],
                  [5, "STARCODER_V1"],
                  [6, "GPT_3_5_LOGPROBS"],
                  [7, "LULEA_HAIKU"],
                  [8, "COHERE"],
                  [9, "VOYAGE"],
                  [10, "VOYAGE_EMBEDS"],
                  [11, "IDENTITY"],
                  [12, "ADA_EMBEDS"],
                ],
                1,
              )
            : null,
        f = (0, i.QT)(
          e.C,
          c,
          "DatabaseProvider",
          [
            [0, "UNSPECIFIED"],
            [1, "AURORA"],
            [2, "PLANETSCALE"],
          ],
          1,
        ),
        d =
          57 == s.j
            ? (0, i.QT)(e.C, c, "RechunkerChoice", [
                [0, "RECHUNKER_CHOICE_UNSPECIFIED"],
                [1, "RECHUNKER_CHOICE_IDENTITY"],
                [2, "RECHUNKER_CHOICE_600_TOKS"],
                [3, "RECHUNKER_CHOICE_2400_TOKS"],
                [4, "RECHUNKER_CHOICE_4000_TOKS"],
              ])
            : null;
      (e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C, e.C);
      class h extends l {
        constructor(t) {
          (super(),
            (this.ownerAuthId = ""),
            (this.accessToken = ""),
            (this.userRepoOwner = ""),
            (this.userRepoName = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return [
            "QueryOnlyRepoAccess|1 owner_auth_id 9|2 access_token 9|3 user_repo_owner 9|4 user_repo_name 9",
          ];
        }
      }
      class _ extends l {
        constructor(t) {
          (super(), (this.score = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return ["CodeResult|1 code_block #0|2 score 2", n.NG];
        }
      }
      class g extends l {
        constructor(t) {
          (super(), (this.score = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return ["FileResult|1 file #0|2 score 2", n.ZH];
        }
      }
      (e.C, e.C, e.C);
      class p extends l {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.remoteUrls = []),
            (this.remoteNames = []),
            (this.repoName = ""),
            (this.repoOwner = ""),
            (this.isTracked = !1),
            (this.isLocal = !1),
            (this.workspaceUri = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new p().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new p().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new p().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(p, t, r);
        }
        static $() {
          return [
            "RepositoryInfo|1 relative_workspace_path 9|2 remote_urls 9*|3 remote_names 9*|4 repo_name 9|5 repo_owner 9|6 is_tracked 8|7 is_local 8|8 num_files 5?|9 orthogonal_transform_seed 1?|10 preferred_embedding_model #0?|11 workspace_uri 9|12 preferred_db_provider #1?",
            n.Nj,
            f,
          ];
        }
      }
      class J extends l {
        constructor(t) {
          (super(), (this.score = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return ["NodeResult|1 node #0|2 file #1|3 score 2", u, n.ZH];
        }
      }
      class w extends l {
        constructor(t) {
          (super(), (this.score = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["ReflectionResult|1 reflection #0|2 score 2", a];
        }
      }
      class C extends l {
        constructor(t) {
          (super(),
            (this.topNodes = []),
            (this.reflections = []),
            (this.indexId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return [
            "SearchRepositoryDeepContextResponse|1 top_nodes #0*|2 reflections #1*|3 index_id 9",
            J,
            w,
          ];
        }
      }
      (e.C, e.C, e.C, e.C, e.C, e.C, e.C);
    },
    "../proto/dist/generated/aiserver/v1/utils_pb.js"(t, r, s) {
      s.d(r, {
        Az: () => ot,
        Bo: () => ht,
        CX: () => Y,
        DX: () => et,
        EZ: () => Nt,
        Ei: () => q,
        FY: () => kt,
        Gm: () => z,
        LI: () => $t,
        M6: () => K,
        MT: () => I,
        NG: () => R,
        Nj: () => c,
        O2: () => _t,
        Q9: () => Et,
        QP: () => B,
        Se: () => f,
        U$: () => st,
        U1: () => F,
        UR: () => qt,
        Uf: () => T,
        Us: () => Tt,
        Vq: () => g,
        Wf: () => y,
        Wj: () => X,
        Xr: () => xt,
        Y1: () => nt,
        Yd: () => l,
        ZH: () => N,
        _u: () => b,
        bO: () => tt,
        bV: () => pt,
        c5: () => Mt,
        d7: () => k,
        df: () => J,
        e$: () => m,
        ej: () => mt,
        ek: () => p,
        fL: () => D,
        gO: () => h,
        l2: () => C,
        lo: () => u,
        n6: () => x,
        o$: () => S,
        oQ: () => M,
        ot: () => vt,
        qW: () => G,
        qv: () => It,
        sr: () => Pt,
        vj: () => ct,
        wZ: () => rt,
        x$: () => a,
        yM: () => lt,
        zH: () => _,
      });
      var e = s(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        n = s("../proto/dist/runtime/compact.js");
      const i = "aiserver.v1.";
      class o extends n.HL {
        static get runtime() {
          return (0, n.kU)(this, "runtime", e.C);
        }
        static $p() {
          return i;
        }
      }
      var a = (0, n.QT)(
          e.C,
          i,
          "LintSeverity",
          [
            [0, "UNSPECIFIED"],
            [1, "ERROR"],
            [2, "WARNING"],
            [3, "INFO"],
            [4, "HINT"],
            [5, "AI"],
          ],
          1,
        ),
        u =
          57 == s.j
            ? (0, n.QT)(
                e.C,
                i,
                "FeatureType",
                [
                  [0, "UNSPECIFIED"],
                  [1, "EDIT"],
                  [2, "GENERATE"],
                  [3, "INLINE_LONG_COMPLETION"],
                ],
                1,
              )
            : null,
        c = (0, n.QT)(
          e.C,
          i,
          "EmbeddingModel",
          [
            [0, "UNSPECIFIED"],
            [1, "VOYAGE_CODE_2"],
            [2, "TEXT_EMBEDDINGS_LARGE_3"],
            [3, "QWEN_1_5B_CUSTOM"],
            [4, "MOCK_CHUNKER_ERROR"],
            [5, "QWEN_1_5B_0618_CUSTOM"],
            [6, "QWEN_1_5B_0618_FP8_MM_CUSTOM"],
          ],
          1,
        );
      class l extends o {
        constructor(t) {
          (super(), (this.line = 0), (this.column = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new l().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new l().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new l().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(l, t, r);
        }
        static $() {
          return ["CursorPosition|1 line 5|2 column 5"];
        }
      }
      class m extends o {
        constructor(t) {
          (super(),
            (this.totalmem = 0),
            (this.freemem = 0),
            (this.loadavg = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new m().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new m().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new m().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(m, t, r);
        }
        static $() {
          return ["VscodeOSStatistics|1 totalmem 1|2 freemem 1|3 loadavg 1*"];
        }
      }
      class f extends o {
        constructor(t) {
          (super(),
            (this.type = ""),
            (this.release = ""),
            (this.arch = ""),
            (this.platform = ""),
            (this.cpus = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new f().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new f().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new f().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(f, t, r);
        }
        static $() {
          return ["VscodeOSProperties|1 type 9|2 release 9|3 arch 9|4 platform 9|5 cpus #0*", d];
        }
      }
      class d extends o {
        constructor(t) {
          (super(), (this.model = ""), (this.speed = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new d().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new d().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new d().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(d, t, r);
        }
        static $() {
          return ["VscodeCPUProperties|1 model 9|2 speed 1"];
        }
      }
      class h extends o {
        constructor(t) {
          (super(), (this.workspaceUris = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new h().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new h().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new h().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(h, t, r);
        }
        static $() {
          return [
            "EnvironmentInfo|1 exthost_platform 9?|2 exthost_arch 9?|3 exthost_release 9?|4 exthost_shell 9?|5 local_timestamp 9?|6 workspace_uris 9*|7 cursor_version 9?|8 is_remote 8?|9 local_os_type 9?|10 home_directory 9?|11 local_timezone 9?",
          ];
        }
      }
      class _ extends o {
        constructor(t) {
          (super(),
            (this.selectionStartLineNumber = 0),
            (this.selectionStartColumn = 0),
            (this.positionLineNumber = 0),
            (this.positionColumn = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_, t, r);
        }
        static $() {
          return [
            "SelectionWithOrientation|1 selection_start_line_number 5|2 selection_start_column 5|3 position_line_number 5|4 position_column 5",
          ];
        }
      }
      class g extends o {
        constructor(t) {
          (super(),
            (this.cwd = ""),
            (this.ref = ""),
            (this.baseRef = ""),
            (this.mergeBase = !1),
            (this.targetPaths = []),
            (this.maxUntrackedFiles = 0),
            (this.submoduleRecurseDepth = 0),
            (this.includeSpaceChanges = !1),
            (this.committedOnly = !1),
            (this.computePatchId = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new g().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new g().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new g().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(g, t, r);
        }
        static $() {
          return [
            "GetDiffRequest|1 cwd 9|2 ref 9|3 base_ref 9|4 merge_base 8|5 target_paths 9*|6 unified_context_lines 5?|7 max_untracked_files 5|9 submodule_recurse_depth 5|10 include_space_changes 8|11 committed_only 8|12 compute_patch_id 8|13 return_head_sha 8?|14 max_response_bytes 5?|15 max_files_with_contents 13?|16 max_content_bytes 13?|8 output_format #0?",
            p,
          ];
        }
      }
      var p = (0, n.QT)(
        e.C,
        i,
        "GetDiffRequest.OutputFormat",
        [
          [0, "UNSPECIFIED"],
          [1, "NAME_STATUS"],
          [2, "NAME_STATUS_AND_NUMSTAT"],
          [3, "FILE_DIFFS"],
          [4, "DIFFS_WITH_BEFORE_AND_AFTER"],
        ],
        1,
      );
      class J extends o {
        constructor(t) {
          (super(), (this.submoduleDiffs = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new J().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new J().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new J().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(J, t, r);
        }
        static $() {
          return [
            "GetDiffResponse|1 diff #0|2 submodule_diffs #1*|3 patch_id 9?|4 head_sha 9?|5 has_uncommitted_changes 8?",
            S,
            w,
          ];
        }
      }
      class w extends o {
        constructor(t) {
          (super(), (this.relativePath = ""), (this.errored = !1), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new w().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new w().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new w().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(w, t, r);
        }
        static $() {
          return ["GetDiffResponse.SubmoduleDiff|1 relative_path 9|2 diff #0|3 errored 8", S];
        }
      }
      class C extends o {
        constructor(t) {
          (super(), (this.startLine = 0), (this.endLineInclusive = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new C().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new C().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new C().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(C, t, r);
        }
        static $() {
          return ["SimplestRange|1 start_line 5|2 end_line_inclusive 5"];
        }
      }
      class S extends o {
        constructor(t) {
          (super(), (this.diffs = []), (this.diffType = y.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new S().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new S().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new S().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(S, t, r);
        }
        static $() {
          return ["GitDiff|1 diffs #0*|2 diff_type #1|3 file_contents_omitted 8?", B, y];
        }
      }
      var y = (0, n.QT)(
        e.C,
        i,
        "GitDiff.DiffType",
        [
          [0, "UNSPECIFIED"],
          [1, "DIFF_TO_HEAD"],
          [2, "DIFF_FROM_BRANCH_TO_MAIN"],
        ],
        1,
      );
      class B extends o {
        constructor(t) {
          (super(),
            (this.added = 0),
            (this.removed = 0),
            (this.from = ""),
            (this.to = ""),
            (this.chunks = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new B().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new B().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new B().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(B, t, r);
        }
        static $() {
          return [
            "FileDiff|4 added 5|5 removed 5|1 from 9|2 to 9|3 chunks #0*|6 before_file_contents 9?|7 after_file_contents 9?|8 is_generated 8?|9 old_mode 9?|10 new_mode 9?",
            q,
          ];
        }
      }
      class q extends o {
        constructor(t) {
          (super(),
            (this.content = ""),
            (this.lines = []),
            (this.oldStart = 0),
            (this.oldLines = 0),
            (this.newStart = 0),
            (this.newLines = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(q, t, r);
        }
        static $() {
          return [
            "FileDiff.Chunk|1 content 9|2 lines 9*|3 old_start 5|4 old_lines 5|5 new_start 5|6 new_lines 5",
          ];
        }
      }
      class b extends o {
        constructor(t) {
          (super(),
            (this.startLineNumber = 0),
            (this.startColumn = 0),
            (this.endLineNumberInclusive = 0),
            (this.endColumn = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new b().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new b().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new b().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(b, t, r);
        }
        static $() {
          return [
            "SimpleRange|1 start_line_number 5|2 start_column 5|3 end_line_number_inclusive 5|4 end_column 5",
          ];
        }
      }
      class x extends o {
        constructor(t) {
          (super(),
            (this.remoteUrl = ""),
            (this.commitId = ""),
            (this.gitPatch = ""),
            (this.unsavedFiles = []),
            (this.unixTimestampMs = 0),
            (this.openEditors = []),
            (this.fileDiffHistories = []),
            (this.branchName = ""),
            (this.branchNotes = ""),
            (this.branchNotesRich = ""),
            (this.globalNotes = ""),
            (this.pastThoughts = []),
            (this.baseBranchName = ""),
            (this.baseBranchCommitId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new x().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new x().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new x().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(x, t, r);
        }
        static $() {
          return [
            "CmdKDebugInfo|1 remote_url 9|2 commit_id 9|3 git_patch 9|4 unsaved_files #0*|5 unix_timestamp_ms 1|6 open_editors #1*|7 file_diff_histories #2*|8 branch_name 9|9 branch_notes 9|12 branch_notes_rich 9|10 global_notes 9|11 past_thoughts #3*|13 base_branch_name 9|14 base_branch_commit_id 9",
            P,
            v,
            $,
            E,
          ];
        }
      }
      class P extends o {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.contents = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new P().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new P().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new P().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(P, t, r);
        }
        static $() {
          return ["CmdKDebugInfo.UnsavedFiles|1 relative_workspace_path 9|2 contents 9"];
        }
      }
      class v extends o {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.editorGroupIndex = 0),
            (this.editorGroupId = 0),
            (this.isActive = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new v().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new v().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new v().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(v, t, r);
        }
        static $() {
          return [
            "CmdKDebugInfo.OpenEditor|1 relative_workspace_path 9|2 editor_group_index 5|3 editor_group_id 5|4 is_active 8",
          ];
        }
      }
      class $ extends o {
        constructor(t) {
          (super(), (this.fileName = ""), (this.diffHistory = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($, t, r);
        }
        static $() {
          return ["CmdKDebugInfo.CppFileDiffHistory|1 file_name 9|2 diff_history 9*"];
        }
      }
      class E extends o {
        constructor(t) {
          (super(), (this.text = ""), (this.timeInUnixSeconds = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new E().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new E().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new E().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(E, t, r);
        }
        static $() {
          return ["CmdKDebugInfo.PastThought|1 text 9|2 time_in_unix_seconds 1"];
        }
      }
      class I extends o {
        constructor(t) {
          (super(),
            (this.startLineNumber = 0),
            (this.endLineNumberInclusive = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new I().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new I().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new I().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(I, t, r);
        }
        static $() {
          return ["LineRange|1 start_line_number 5|2 end_line_number_inclusive 5"];
        }
      }
      class T extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new T().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new T().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new T().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(T, t, r);
        }
        static $() {
          return ["CursorRange|1 start_position #0|2 end_position #0", l];
        }
      }
      class k extends o {
        constructor(t) {
          (super(),
            (this.text = ""),
            (this.lineNumber = 0),
            (this.isSignature = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new k().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new k().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new k().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(k, t, r);
        }
        static $() {
          return ["DetailedLine|1 text 9|2 line_number 2|3 is_signature 8"];
        }
      }
      class R extends o {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.contents = ""),
            (this.detailedLines = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new R().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new R().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new R().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(R, t, r);
        }
        static $() {
          return [
            "CodeBlock|1 relative_workspace_path 9|2 file_contents 9?|9 file_contents_length 5?|3 range #0|4 contents 9|5 signatures #1|6 override_contents 9?|7 original_contents 9?|8 detailed_lines #2*|10 file_git_context #3",
            T,
            A,
            k,
            D,
          ];
        }
      }
      class A extends o {
        constructor(t) {
          (super(), (this.ranges = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new A().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new A().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new A().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(A, t, r);
        }
        static $() {
          return ["CodeBlock.Signatures|1 ranges #0*", T];
        }
      }
      class U extends o {
        constructor(t) {
          (super(),
            (this.commit = ""),
            (this.author = ""),
            (this.date = ""),
            (this.message = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new U().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new U().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new U().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(U, t, r);
        }
        static $() {
          return ["GitCommit|1 commit 9|2 author 9|3 date 9|4 message 9"];
        }
      }
      class D extends o {
        constructor(t) {
          (super(), (this.commits = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new D().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new D().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new D().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(D, t, r);
        }
        static $() {
          return ["FileGit|1 commits #0*", U];
        }
      }
      class N extends o {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.contents = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new N().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new N().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new N().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(N, t, r);
        }
        static $() {
          return ["File|1 relative_workspace_path 9|2 contents 9|3 file_git_context #0", D];
        }
      }
      class M extends o {
        constructor(t) {
          (super(),
            (this.message = ""),
            (this.severity = L.UNSPECIFIED),
            (this.relatedInformation = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new M().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new M().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new M().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(M, t, r);
        }
        static $() {
          return ["Diagnostic|1 message 9|2 range #0|3 severity #1|4 related_information #2*", T, L, j];
        }
      }
      var L = (0, n.QT)(
        e.C,
        i,
        "Diagnostic.DiagnosticSeverity",
        [
          [0, "UNSPECIFIED"],
          [1, "ERROR"],
          [2, "WARNING"],
          [3, "INFORMATION"],
          [4, "HINT"],
        ],
        1,
      );
      class j extends o {
        constructor(t) {
          (super(), (this.message = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new j().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new j().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new j().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(j, t, r);
        }
        static $() {
          return ["Diagnostic.RelatedInformation|1 message 9|2 range #0", T];
        }
      }
      class F extends o {
        constructor(t) {
          (super(), (this.message = ""), (this.severity = a.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new F().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new F().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new F().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(F, t, r);
        }
        static $() {
          return ["Lint|1 message 9|2 range #0|3 severity #1", b, a];
        }
      }
      class O extends o {
        constructor(t) {
          (super(),
            (this.content = ""),
            (this.score = 0),
            (this.relativePath = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new O().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new O().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new O().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(O, t, r);
        }
        static $() {
          return ["BM25Chunk|1 content 9|2 range #0|3 score 5|4 relative_path 9", C];
        }
      }
      class G extends o {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.contents = ""),
            (this.relyOnFilesync = !1),
            (this.cells = []),
            (this.topChunks = []),
            (this.contentsStartAtLine = 0),
            (this.dataframes = []),
            (this.totalNumberOfLines = 0),
            (this.languageId = ""),
            (this.diagnostics = []),
            (this.cellStartLines = []),
            (this.workspaceRootPath = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new G().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new G().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new G().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(G, t, r);
        }
        static $() {
          return [
            "CurrentFileInfo|1 relative_workspace_path 9|2 contents 9|18 rely_on_filesync 8|17 sha_256_hash 9?|16 cells #0*|10 top_chunks #1*|9 contents_start_at_line 5|3 cursor_position #2|4 dataframes #3*|8 total_number_of_lines 5|5 language_id 9|6 selection #4|11 alternative_version_id 5?|7 diagnostics #5*|14 file_version 5?|15 cell_start_lines 5*|19 workspace_root_path 9|20 line_ending 9?",
            H,
            O,
            l,
            Y,
            T,
            M,
          ];
        }
      }
      class H extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new H().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new H().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new H().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(H, t, r);
        }
        static $() {
          return ["CurrentFileInfo.NotebookCell"];
        }
      }
      class Q extends o {
        constructor(t) {
          (super(),
            (this.apiKey = ""),
            (this.baseUrl = ""),
            (this.deployment = ""),
            (this.useAzure = !1),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Q().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Q().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Q().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Q, t, r);
        }
        static $() {
          return ["AzureState|1 api_key 9|2 base_url 9|3 deployment 9|4 use_azure 8"];
        }
      }
      class W extends o {
        constructor(t) {
          (super(),
            (this.accessKey = ""),
            (this.secretKey = ""),
            (this.region = ""),
            (this.useBedrock = !1),
            (this.sessionToken = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new W().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new W().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new W().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(W, t, r);
        }
        static $() {
          return [
            "BedrockState|1 access_key 9|2 secret_key 9|3 region 9|4 use_bedrock 8|5 session_token 9",
          ];
        }
      }
      class z extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new z().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new z().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new z().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(z, t, r);
        }
        static $() {
          return [
            "ModelDetails|1 model_name 9?|2 api_key 9?|3 enable_ghost_mode 8?|4 azure_state #0?|5 enable_slow_pool 8?|6 openai_api_base_url 9?|7 bedrock_state #1?|8 max_mode 8?",
            Q,
            W,
          ];
        }
      }
      class K extends o {
        constructor(t) {
          (super(), (this.modelId = ""), (this.parameters = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new K().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new K().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new K().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(K, t, r);
        }
        static $() {
          return ["CloudAgentModelSelection|1 model_id 9|2 parameters #0*|3 max_mode 8?", V];
        }
      }
      class V extends o {
        constructor(t) {
          (super(), (this.id = ""), (this.value = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new V().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new V().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new V().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(V, t, r);
        }
        static $() {
          return ["CloudAgentModelSelection.ParameterValue|1 id 9|2 value 9"];
        }
      }
      class X extends o {
        constructor(t) {
          (super(), (this.modelName = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new X().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new X().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new X().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(X, t, r);
        }
        static $() {
          return ["ModelInfo|1 model_name 9"];
        }
      }
      class Y extends o {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.shape = ""),
            (this.dataDimensionality = 0),
            (this.columns = []),
            (this.rowCount = 0),
            (this.indexColumn = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Y().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Y().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Y().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Y, t, r);
        }
        static $() {
          return [
            "DataframeInfo|1 name 9|2 shape 9|3 data_dimensionality 5|6 columns #0*|7 row_count 5|8 index_column 9",
            Z,
          ];
        }
      }
      class Z extends o {
        constructor(t) {
          (super(), (this.key = ""), (this.type = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Z().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Z().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Z().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Z, t, r);
        }
        static $() {
          return ["DataframeInfo.Column|1 key 9|2 type 9"];
        }
      }
      class tt extends o {
        constructor(t) {
          (super(), (this.message = ""), (this.relatedInformation = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new tt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new tt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new tt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(tt, t, r);
        }
        static $() {
          return [
            "LinterError|1 message 9|2 range #0|3 source 9?|4 related_information #1*|5 severity #2?|6 is_stale 8?",
            T,
            j,
            L,
          ];
        }
      }
      class rt extends o {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.errors = []),
            (this.fileContents = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new rt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new rt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new rt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(rt, t, r);
        }
        static $() {
          return ["LinterErrors|1 relative_workspace_path 9|2 errors #0*|3 file_contents 9", tt];
        }
      }
      class st extends o {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.errors = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new st().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new st().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new st().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(st, t, r);
        }
        static $() {
          return ["LinterErrorsWithoutFileContents|1 relative_workspace_path 9|2 errors #0*", tt];
        }
      }
      class et extends o {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.description = ""),
            (this.environments = []),
            (this.disabledEnvironments = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new et().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new et().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new et().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(et, t, r);
        }
        static $() {
          return [
            "CursorRule|1 name 9|2 description 9|3 body 9?|4 is_from_glob 8?|5 always_apply 8?|6 attach_to_background_agents 8?|7 full_path 9?|8 environments 9*|9 disabled_environments 9*|10 plugin 9?|11 marketplace 9?",
          ];
        }
      }
      class nt extends o {
        constructor(t) {
          (super(),
            (this.context = ""),
            (this.rules = []),
            (this.mcpInstructions = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new nt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new nt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new nt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(nt, t, r);
        }
        static $() {
          return [
            "ExplicitContext|1 context 9|2 repo_context 9?|3 rules #0*|4 mode_specific_context 9?|5 mcp_instructions #1*",
            et,
            it,
          ];
        }
      }
      class it extends o {
        constructor(t) {
          (super(),
            (this.serverName = ""),
            (this.serverIdentifier = ""),
            (this.instructions = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new it().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new it().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new it().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(it, t, r);
        }
        static $() {
          return ["MCPInstructions|1 server_name 9|2 server_identifier 9|3 instructions 9"];
        }
      }
      e.C;
      class ot extends o {
        constructor(t) {
          (super(),
            (this.name = ""),
            (this.detail = ""),
            (this.kind = at.UNSPECIFIED),
            (this.containerName = ""),
            (this.children = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ot().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ot().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ot().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ot, t, r);
        }
        static $() {
          return [
            "DocumentSymbol|1 name 9|2 detail 9|3 kind #0|5 container_name 9|6 range #1|7 selection_range #1|8 children #2*",
            at,
            ut,
            ot,
          ];
        }
      }
      var at = (0, n.QT)(
        e.C,
        i,
        "DocumentSymbol.SymbolKind",
        [
          [0, "UNSPECIFIED"],
          [1, "FILE"],
          [2, "MODULE"],
          [3, "NAMESPACE"],
          [4, "PACKAGE"],
          [5, "CLASS"],
          [6, "METHOD"],
          [7, "PROPERTY"],
          [8, "FIELD"],
          [9, "CONSTRUCTOR"],
          [10, "ENUM"],
          [11, "INTERFACE"],
          [12, "FUNCTION"],
          [13, "VARIABLE"],
          [14, "CONSTANT"],
          [15, "STRING"],
          [16, "NUMBER"],
          [17, "BOOLEAN"],
          [18, "ARRAY"],
          [19, "OBJECT"],
          [20, "KEY"],
          [21, "NULL"],
          [22, "ENUM_MEMBER"],
          [23, "STRUCT"],
          [24, "EVENT"],
          [25, "OPERATOR"],
          [26, "TYPE_PARAMETER"],
        ],
        1,
      );
      class ut extends o {
        constructor(t) {
          (super(),
            (this.startLineNumber = 0),
            (this.startColumn = 0),
            (this.endLineNumber = 0),
            (this.endColumn = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ut().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ut().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ut().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ut, t, r);
        }
        static $() {
          return [
            "DocumentSymbol.Range|1 start_line_number 5|2 start_column 5|3 end_line_number 5|4 end_column 5",
          ];
        }
      }
      class ct extends o {
        constructor(t) {
          (super(), (this.error = lt.UNSPECIFIED), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ct().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ct().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ct().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ct, t, r);
        }
        static $() {
          return ["ErrorDetails|1 error #0|2 details #1|3 is_expected 8?", lt, mt];
        }
      }
      var lt = (0, n.QT)(
        e.C,
        i,
        "ErrorDetails.Error",
        [
          [0, "UNSPECIFIED"],
          [1, "BAD_API_KEY"],
          [42, "BAD_USER_API_KEY"],
          [2, "NOT_LOGGED_IN"],
          [3, "INVALID_AUTH_ID"],
          [4, "NOT_HIGH_ENOUGH_PERMISSIONS"],
          [18, "AGENT_REQUIRES_LOGIN"],
          [5, "BAD_MODEL_NAME"],
          [39, "NOT_FOUND"],
          [40, "DEPRECATED"],
          [6, "USER_NOT_FOUND"],
          [7, "FREE_USER_RATE_LIMIT_EXCEEDED"],
          [8, "PRO_USER_RATE_LIMIT_EXCEEDED"],
          [9, "FREE_USER_USAGE_LIMIT"],
          [10, "PRO_USER_USAGE_LIMIT"],
          [41, "RESOURCE_EXHAUSTED"],
          [11, "AUTH_TOKEN_NOT_FOUND"],
          [12, "AUTH_TOKEN_EXPIRED"],
          [13, "OPENAI"],
          [14, "OPENAI_RATE_LIMIT_EXCEEDED"],
          [20, "MAX_TOKENS"],
          [23, "PRO_USER_ONLY"],
          [21, "USER_ABORTED_REQUEST"],
          [25, "TIMEOUT"],
          [22, "GENERIC_RATE_LIMIT_EXCEEDED"],
          [28, "GPT_4_VISION_PREVIEW_RATE_LIMIT"],
          [29, "CUSTOM_MESSAGE"],
          [30, "OUTDATED_CLIENT"],
          [31, "CLAUDE_IMAGE_TOO_LARGE"],
          [33, "FILE_NOT_FOUND"],
          [34, "API_KEY_RATE_LIMIT"],
          [35, "DEBOUNCED"],
          [36, "BAD_REQUEST"],
          [37, "REPOSITORY_SERVICE_REPOSITORY_IS_NOT_INITIALIZED"],
          [38, "UNAUTHORIZED"],
          [43, "CONVERSATION_TOO_LONG"],
          [44, "USAGE_PRICING_REQUIRED"],
          [45, "USAGE_PRICING_REQUIRED_CHANGEABLE"],
          [46, "GITHUB_NO_USER_CREDENTIALS"],
          [47, "GITHUB_USER_NO_ACCESS"],
          [48, "GITHUB_APP_NO_ACCESS"],
          [49, "GITHUB_MULTIPLE_OWNERS"],
          [50, "RATE_LIMITED"],
          [51, "RATE_LIMITED_CHANGEABLE"],
          [52, "CUSTOM"],
          [53, "HOOKS_BLOCKED"],
          [54, "SUSPICIOUS_USAGE_BLOCKED"],
          [55, "EXTENSION_HOST_TIMEOUT"],
          [56, "NETWORK_ERROR"],
          [57, "PROVIDER_ERROR"],
          [58, "MODEL_BLOCKED"],
          [59, "INTERNAL"],
          [60, "MAX_MODE_REQUIRED"],
          [61, "MODEL_NO_LONGER_SUPPORTED"],
          [62, "PRICING_WARNING"],
          [63, "SLOW_POOL"],
          [64, "UNSUPPORTED_REGION"],
          [65, "ACCOUNT_CLOSED"],
          [66, "TENANT_RESTRICTION_VIOLATION"],
          [67, "FREE_TIER_UPGRADE_REQUIRED"],
          [68, "RUN_LIMIT_REACHED"],
        ],
        1,
      );
      class mt extends o {
        constructor(t) {
          (super(),
            (this.title = ""),
            (this.detail = ""),
            (this.buttons = []),
            (this.additionalInfo = {}),
            (this.planChoices = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new mt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new mt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new mt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(mt, t, r);
        }
        static $() {
          return [
            "CustomErrorDetails|1 title 9|2 detail 9|3 allow_command_links_potentially_unsafe_please_only_use_for_handwritten_trusted_markdown 8?|4 is_retryable 8?|5 show_request_id 8?|6 should_show_immediate_error 8?|8 buttons #0*|7 additional_info 9,9|9 plan_choices #1*|10 analytics_metadata #2?",
            ht,
            dt,
            ft,
          ];
        }
      }
      class ft extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ft().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ft().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ft().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ft, t, r);
        }
        static $() {
          return ["ErrorAnalyticsMetadata|1 action_required 9?"];
        }
      }
      class dt extends o {
        constructor(t) {
          (super(), (this.label = ""), (this.value = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new dt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new dt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new dt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(dt, t, r);
        }
        static $() {
          return ["PlanChoice|1 label 9|2 sublabel 9?|3 description 9?|4 value 9"];
        }
      }
      class ht extends o {
        constructor(t) {
          (super(), (this.label = ""), (this.action = { case: void 0 }), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new ht().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new ht().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new ht().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(ht, t, r);
        }
        static $() {
          return [
            "ErrorButton|1 label 9|2 upgrade #0 action|3 switch_model #1 action|4 configure_spend_limit #2 action|5 url #3 action|6 upgrade_choice #4 action|7 dashboard_action #5 action|8 reload_window #6 action|9 client_action #7 action",
            wt,
            Ct,
            yt,
            Bt,
            Jt,
            pt,
            gt,
            _t,
          ];
        }
      }
      class _t extends o {
        constructor(t) {
          (super(), (this.commandId = ""), (this.args = {}), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new _t().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new _t().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new _t().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(_t, t, r);
        }
        static $() {
          return ["ClientAction|1 command_id 9|2 args 9,9"];
        }
      }
      class gt extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new gt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new gt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new gt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(gt, t, r);
        }
        static $() {
          return ["ReloadWindowAction"];
        }
      }
      class pt extends o {
        constructor(t) {
          (super(), (this.action = ""), (this.args = {}), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new pt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new pt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new pt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(pt, t, r);
        }
        static $() {
          return ["DashboardAction|1 action 9|2 args 9,9|3 success_message 9?"];
        }
      }
      class Jt extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Jt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Jt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Jt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Jt, t, r);
        }
        static $() {
          return ["UpgradeChoice"];
        }
      }
      class wt extends o {
        constructor(t) {
          (super(), (this.membershipToUpgradeTo = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new wt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new wt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new wt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(wt, t, r);
        }
        static $() {
          return [
            "UpgradeAction|1 membership_to_upgrade_to 9|2 try_immediate_upgrade 8?|3 allow_trial 8?|4 dashboard_action #0?",
            pt,
          ];
        }
      }
      class Ct extends o {
        constructor(t) {
          (super(), (this.parameters = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ct().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ct().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ct().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ct, t, r);
        }
        static $() {
          return ["SwitchModelAction|1 suggested_model 9?|2 parameters #0*|3 max_mode 8?", St];
        }
      }
      class St extends o {
        constructor(t) {
          (super(), (this.id = ""), (this.value = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new St().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new St().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new St().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(St, t, r);
        }
        static $() {
          return ["SwitchModelAction.ModelParameterValue|1 id 9|2 value 9"];
        }
      }
      class yt extends o {
        constructor(t) {
          (super(), (this.confirmLabel = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new yt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new yt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new yt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(yt, t, r);
        }
        static $() {
          return ["ConfigureSpendLimitAction|1 confirm_label 9"];
        }
      }
      class Bt extends o {
        constructor(t) {
          (super(), (this.url = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Bt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Bt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Bt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Bt, t, r);
        }
        static $() {
          return ["UrlAction|1 url 9"];
        }
      }
      class qt extends o {
        constructor(t) {
          (super(), (this.data = new Uint8Array(0)), (this.uuid = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new qt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new qt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new qt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(qt, t, r);
        }
        static $() {
          return ["ImageProto|1 data 12|2 dimension #0|3 uuid 9|4 task_specific_description 9?", bt];
        }
      }
      class bt extends o {
        constructor(t) {
          (super(), (this.width = 0), (this.height = 0), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new bt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new bt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new bt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(bt, t, r);
        }
        static $() {
          return ["ImageProto.Dimension|1 width 5|2 height 5"];
        }
      }
      class xt extends o {
        constructor(t) {
          (super(),
            (this.markdown = ""),
            (this.bubbleId = ""),
            (this.sectionIndex = 0),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new xt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new xt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new xt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(xt, t, r);
        }
        static $() {
          return ["ChatQuote|1 markdown 9|2 bubble_id 9|3 section_index 5"];
        }
      }
      class Pt extends o {
        constructor(t) {
          (super(), (this.url = ""), (this.uuid = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Pt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Pt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Pt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Pt, t, r);
        }
        static $() {
          return ["ChatExternalLink|1 url 9|2 uuid 9|3 pdf_content 9?|4 is_pdf 8?|5 filename 9?"];
        }
      }
      class vt extends o {
        constructor(t) {
          (super(), (this.url = ""), (this.uuid = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new vt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new vt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new vt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(vt, t, r);
        }
        static $() {
          return ["ComposerExternalLink|1 url 9|2 uuid 9|3 pdf_content 9?|4 is_pdf 8?|5 filename 9?"];
        }
      }
      class $t extends o {
        constructor(t) {
          (super(), (this.url = ""), (this.uuid = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new $t().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new $t().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new $t().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals($t, t, r);
        }
        static $() {
          return ["CmdKExternalLink|1 url 9|2 uuid 9"];
        }
      }
      class Et extends o {
        constructor(t) {
          (super(), (this.note = ""), (this.commitHash = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Et().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Et().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Et().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Et, t, r);
        }
        static $() {
          return ["CommitNote|1 note 9|2 commit_hash 9"];
        }
      }
      class It extends o {
        constructor(t) {
          (super(),
            (this.note = ""),
            (this.commitHash = ""),
            (this.embeddings = []),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new It().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new It().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new It().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(It, t, r);
        }
        static $() {
          return ["CommitNoteWithEmbeddings|1 note 9|2 commit_hash 9|3 embeddings 1*"];
        }
      }
      class Tt extends o {
        constructor(t) {
          (super(), (this.diff = ""), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Tt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Tt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Tt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Tt, t, r);
        }
        static $() {
          return ["CommitDiffString|1 diff 9"];
        }
      }
      class kt extends o {
        constructor(t) {
          (super(),
            (this.relativeWorkspacePath = ""),
            (this.startLineNumber = 0),
            (this.lines = []),
            (this.languageIdentifier = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new kt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new kt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new kt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(kt, t, r);
        }
        static $() {
          return [
            "CodeChunk|1 relative_workspace_path 9|2 start_line_number 5|3 lines 9*|4 summarization_strategy #0?|5 language_identifier 9|6 intent #1?|7 is_final_version 8?|8 is_first_version 8?",
            At,
            Rt,
          ];
        }
      }
      var Rt = (0, n.QT)(
          e.C,
          i,
          "CodeChunk.Intent",
          [
            [0, "UNSPECIFIED"],
            [1, "COMPOSER_FILE"],
            [2, "COMPRESSED_COMPOSER_FILE"],
          ],
          1,
        ),
        At = (0, n.QT)(
          e.C,
          i,
          "CodeChunk.SummarizationStrategy",
          [
            [0, "NONE_UNSPECIFIED"],
            [1, "SUMMARIZED"],
            [2, "EMBEDDED"],
          ],
          1,
        );
      class Ut extends o {
        constructor(t) {
          (super(), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Ut().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Ut().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Ut().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Ut, t, r);
        }
        static $() {
          return ["RCPCallFrame|1 function_name 9?|2 url 9?|3 line_number 5?|4 column_number 5?"];
        }
      }
      class Dt extends o {
        constructor(t) {
          (super(), (this.callFrames = []), e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Dt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Dt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Dt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Dt, t, r);
        }
        static $() {
          return ["RCPStackTrace|1 call_frames #0*|2 raw_stack_trace 9?", Ut];
        }
      }
      class Nt extends o {
        constructor(t) {
          (super(),
            (this.message = ""),
            (this.timestamp = 0),
            (this.level = ""),
            (this.clientName = ""),
            (this.sessionId = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Nt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Nt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Nt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Nt, t, r);
        }
        static $() {
          return [
            "RCPLogEntry|1 message 9|2 timestamp 1|3 level 9|4 client_name 9|5 session_id 9|6 stack_trace #0?|7 object_data_json 9?",
            Dt,
          ];
        }
      }
      class Mt extends o {
        constructor(t) {
          (super(),
            (this.element = ""),
            (this.xpath = ""),
            (this.textContent = ""),
            (this.extra = ""),
            e.C.util.initPartial(t, this));
        }
        static fromBinary(t, r) {
          return new Mt().fromBinary(t, r);
        }
        static fromJson(t, r) {
          return new Mt().fromJson(t, r);
        }
        static fromJsonString(t, r) {
          return new Mt().fromJsonString(t, r);
        }
        static equals(t, r) {
          return e.C.util.equals(Mt, t, r);
        }
        static $() {
          return [
            "RCPUIElementPicked|1 element 9|2 xpath 9|3 text_content 9|4 extra 9|5 component 9?|6 component_props_json 9?",
          ];
        }
      }
    },
    "../proto/dist/runtime/compact.js"(t, r, s) {
      s.d(r, { HL: () => u, QT: () => l, kU: () => i });
      var e = s(
        "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/message.js",
      );
      const n = {};
      function i(t, r, s) {
        return (
          Object.defineProperty(t, r, { value: s, writable: !0, enumerable: !0, configurable: !0 }),
          s
        );
      }
      function o(t, r, s) {
        if ("#" !== s.charAt(0)) return { kind: "scalar", T: Number(s) };
        const e = r[Number(s.slice(1))];
        return "function" == typeof e
          ? { kind: "message", T: e }
          : { kind: "enum", T: t.getEnumType(e) };
      }
      function a(t) {
        return "?" === t ? { opt: !0 } : "*" === t ? { repeated: !0 } : void 0 === t ? n : { oneof: t };
      }
      class u extends e.Q {
        static get typeName() {
          const t = c(this);
          return i(
            t,
            "typeName",
            t.$p() +
              (function (t) {
                const r = t[0],
                  s = r.indexOf("|");
                return -1 === s ? r : r.slice(0, s);
              })(t.$()),
          );
        }
        static get fields() {
          const t = c(this),
            r = t.$(),
            s = t.runtime;
          return i(
            t,
            "fields",
            s.util.newFieldList(() =>
              (function (t, r) {
                const [s, ...e] = r,
                  n = s.split("|"),
                  i = [];
                for (let r = 1; r < n.length; r++) {
                  const s = n[r].split(" ");
                  let u;
                  const c = s[s.length - 1];
                  void 0 !== c && "=" === c.charAt(0) && ((u = c.slice(1)), s.pop());
                  const l = Number(s[0]),
                    m = s[1];
                  let f = s[2],
                    d = s[3];
                  const h = f.charAt(f.length - 1);
                  ("?" !== h && "*" !== h) || ((d = h), (f = f.slice(0, -1)));
                  const _ = f.indexOf(",");
                  if (-1 !== _) {
                    const r = {
                      no: l,
                      name: m,
                      kind: "map",
                      K: Number(f.slice(0, _)),
                      V: o(t, e, f.slice(_ + 1)),
                    };
                    (void 0 !== u && (r.jsonName = u), i.push(r));
                    continue;
                  }
                  const g = Object.assign({ no: l, name: m }, o(t, e, f), a(d));
                  (void 0 !== u && (g.jsonName = u), i.push(g));
                }
                return i;
              })(s, r),
            ),
          );
        }
      }
      function c(t) {
        if (
          !(function (t) {
            return "$" in t && "function" == typeof t.$ && "$p" in t && "function" == typeof t.$p;
          })(t)
        )
          throw new TypeError(`${t.name} has no compact message descriptor`);
        return t;
      }
      function l(t, r, s, e, n) {
        const i = s.slice(s.lastIndexOf(".") + 1);
        let o, a;
        if (1 === n) {
          const t = (function (t) {
            return (t.charAt(0) + t.slice(1).replace(/[A-Z]/g, (t) => "_" + t)).toUpperCase() + "_";
          })(i);
          ((a = e.map((t) => t[1])), (o = a.map((r) => t + r)));
        } else
          ((o = e.map((t) => t[1])),
            (a =
              void 0 === n
                ? (function (t, r) {
                    const s =
                        (t.charAt(0) + t.slice(1).replace(/[A-Z]/g, (t) => "_" + t)).toLowerCase() + "_",
                      e = [];
                    for (const t of r) {
                      if (!t.toLowerCase().startsWith(s)) return r.slice();
                      const n = t.slice(s.length);
                      if ("" === n || /^[0-9]/.test(n)) return r.slice();
                      e.push(n);
                    }
                    return e;
                  })(i, o)
                : n));
        const u = {},
          c = [];
        for (let t = 0; t < e.length; t++) {
          const r = e[t][0];
          ((u[a[t]] = r), (u[r] = a[t]), c.push({ no: r, name: o[t] }));
        }
        return (t.util.setEnumType(u, r + s, c), u);
      }
    },
    "../utils/dist/disposable.js"(t, r, s) {
      s.d(r, { j: () => e });
      class e {}
    },
    "../utils/dist/promise-extras.js"(t, r, s) {
      function e({ array: t, selector: r, max: s, settleRejections: e, onSettled: n }) {
        const i = Math.min(t.length, s >= 1 ? s : 1);
        return new Promise((s, o) => {
          let a = 0,
            u = 0,
            c = !1;
          const l = (t) => {
              ((c = !0), o(t));
            },
            m = () => {
              for (; !c && u < i && a < t.length; ) {
                const s = a++;
                let i;
                try {
                  i = Promise.resolve(r(t[s]));
                } catch (t) {
                  return void l(t);
                }
                (u++,
                  i.then(
                    (t) => {
                      (u--, c || (n(s, { status: "fulfilled", value: t }), m()));
                    },
                    (t) => {
                      (u--, c || (e ? (n(s, { status: "rejected", reason: t }), m()) : l(t)));
                    },
                  ));
              }
              c || 0 !== u || a !== t.length || s();
            };
          m();
        });
      }
      async function n(t, r, s) {
        const { max: n = 4 } = s ?? {},
          i = new Map();
        return (
          await e({
            array: t,
            selector: r,
            max: n,
            settleRejections: !1,
            onSettled: (r, s) => {
              "fulfilled" === s.status && i.set(t[r], s.value);
            },
          }),
          i
        );
      }
      async function i(t, r, s) {
        const { max: n = 4 } = s ?? {},
          i = [];
        return (
          await e({
            array: t,
            selector: r,
            max: n,
            settleRejections: !1,
            onSettled: (t, r) => {
              "fulfilled" === r.status && (i[t] = r.value);
            },
          }),
          i
        );
      }
      async function o(t, r, s) {
        const { max: n = 4 } = s ?? {},
          i = [];
        return (
          await e({
            array: t,
            selector: r,
            max: n,
            settleRejections: !0,
            onSettled: (t, r) => {
              i[t] = r;
            },
          }),
          i
        );
      }
      function a(t) {
        return new Promise((r) => {
          setTimeout(r, t);
        });
      }
      function u(t, r) {
        return new Promise((s) => {
          if (r.aborted) return void s();
          const e = () => {
              (clearTimeout(n), s());
            },
            n = setTimeout(() => {
              (r.removeEventListener("abort", e), s());
            }, t);
          r.addEventListener("abort", e, { once: !0 });
        });
      }
      s.d(r, {
        MU: () => c,
        O$: () => m,
        PH: () => i,
        TJ: () => f,
        cb: () => a,
        st: () => u,
        up: () => o,
        wj: () => l,
        xb: () => n,
      });
      class c extends Error {
        constructor(t) {
          (super(t), (this.name = "TimeoutError"));
        }
      }
      function l(t, r, s) {
        return new Promise((e, n) => {
          const i = setInterval(() => {
            (clearInterval(i), n(new c(s ?? `Promise timed out after ${r}ms`)));
          }, r);
          t.then(
            (t) => {
              (clearInterval(i), e(t));
            },
            (t) => {
              (clearInterval(i), n(t));
            },
          );
        });
      }
      async function m(t, r = 3) {
        for (let s = 0; ; s++)
          try {
            return await t();
          } catch (t) {
            if (s >= r) throw t;
          }
      }
      class f {
        constructor(t) {
          ((this.running = 0), (this.closed = !1), (this.idleWaiters = []));
          const { max: r = 4 } = t ?? {};
          this.max = r;
        }
        enqueue(t) {
          return this.closed
            ? Promise.reject(new Error("PromiseQueue is closed"))
            : new Promise((r, s) => {
                const e = () => {
                  let e;
                  this.running++;
                  try {
                    e = Promise.resolve(t());
                  } catch (t) {
                    e = Promise.reject(t);
                  }
                  e.then(
                    (t) => {
                      (this.settle(), r(t));
                    },
                    (t) => {
                      (this.settle(), s(t));
                    },
                  );
                };
                if (this.running < this.max) return void e();
                const n = { start: e, next: void 0 };
                (void 0 === this.waitingTail ? (this.waitingHead = n) : (this.waitingTail.next = n),
                  (this.waitingTail = n));
              });
        }
        async enqueueList(t, r) {
          const s = new Map();
          return (
            await Promise.all(
              t.map((t) =>
                this.enqueue(() => r(t)).then((r) => {
                  s.set(t, r);
                }),
              ),
            ),
            s
          );
        }
        close() {
          return (
            (this.closed = !0),
            0 === this.running && void 0 === this.waitingHead
              ? Promise.resolve()
              : new Promise((t) => {
                  this.idleWaiters.push(t);
                })
          );
        }
        settle() {
          this.running--;
          const t = this.waitingHead;
          if (void 0 !== t)
            return (
              (this.waitingHead = t.next),
              void 0 === this.waitingHead && (this.waitingTail = void 0),
              void t.start()
            );
          if (0 === this.running) for (const t of this.idleWaiters.splice(0)) t();
        }
      }
    },
  }));
