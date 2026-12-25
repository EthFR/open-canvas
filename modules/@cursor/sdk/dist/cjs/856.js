"use strict";
((exports.id = 856),
  (exports.ids = [856]),
  (exports.modules = {
    "../cursor-sdk-local-runtime/dist/run-store/id.js"(t, e, n) {
      n.d(e, { M2: () => a, WQ: () => s, nq: () => o });
      var r = n("../utils/dist/fresh-uuid.js");
      function s() {
        return `agent-${(0, r.C)()}`;
      }
      function a() {
        return `bc-${(0, r.C)()}`;
      }
      function o() {
        return `run-${(0, r.C)()}`;
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/private-directory.js"(t, e, n) {
      n.d(e, { V: () => s });
      var r = n("node:fs");
      function s(t) {
        (0, r.existsSync)(t) || (0, r.mkdirSync)(t, { recursive: !0, mode: 448 });
        try {
          (0, r.chmodSync)(t, 448);
        } catch {}
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/sqlite-agent-run-store.js"(t, e, n) {
      n.d(e, { SqliteAgentRunStore: () => w });
      var r = n("node:path"),
        s = n("../cursor-sdk-local-runtime/dist/run-store/id.js"),
        a = n("../cursor-sdk-local-runtime/dist/run-store/local-run-owner.js"),
        o = n("../cursor-sdk-local-runtime/dist/run-store/private-directory.js"),
        u = n("../cursor-sdk-local-runtime/dist/run-store/sqlite/open-sqlite-driver.js"),
        i = n("../cursor-sdk-local-runtime/dist/run-store/sqlite/sqlite-driver.js"),
        d = n("../cursor-sdk-local-runtime/dist/run-store/status.js");
      function l(t) {
        if (0 === t.length) return [];
        const e = [];
        for (let n = 0; n < t.length; n += 100) e.push(t.slice(n, n + 100));
        return e;
      }
      function c() {
        return new Date().toISOString();
      }
      function _(t) {
        return t ? new Date(t) : null;
      }
      function E(t, e) {
        return t ? JSON.parse(t) : e;
      }
      function m(t) {
        return JSON.stringify(t);
      }
      function g(t) {
        return t ? m(t) : null;
      }
      function h(t) {
        return null === t.model
          ? null
          : {
              id: t.model,
              ...(null !== t.model_params_json ? { params: E(t.model_params_json, []) } : {}),
              ...(1 === t.model_max_mode ? { maxMode: !0 } : {}),
            };
      }
      function f(t) {
        const e = t?.params;
        return e && e.length > 0 ? m(e) : null;
      }
      function R(t) {
        return !0 === t?.maxMode ? 1 : null;
      }
      function T(t) {
        return null == t || (!t.includes("\0") && t.isWellFormed()) ? null : JSON.stringify(t);
      }
      function A(t) {
        return {
          agentId: t.agent_id,
          workspaceRef: t.workspace_ref,
          status: t.status,
          activeRunId: t.active_run_id,
          latestCheckpointRef: E(t.latest_checkpoint_ref_json, null),
          name: t.name,
          createdAt: new Date(t.created_at),
          updatedAt: new Date(t.updated_at),
          metadata: E(t.metadata_json, {}),
        };
      }
      function p(t) {
        return {
          runId: t.run_id,
          requestId: t.request_id,
          agentId: t.agent_id,
          turnNumber: t.turn_number,
          status: t.status,
          model: h(t),
          startCheckpointRef: E(t.start_checkpoint_ref_json, null),
          latestCheckpointRef: E(t.latest_checkpoint_ref_json, null),
          errorCode: t.error_code,
          usageRef: t.usage_ref,
          usage: E(t.usage_json ?? null, null),
          result: E(t.result_json, t.result),
          resume: t.resume ?? null,
          createdAt: new Date(t.created_at),
          updatedAt: new Date(t.updated_at),
          startedAt: _(t.started_at),
          finishedAt: _(t.finished_at),
          cancelledAt: _(t.cancelled_at),
          expiredAt: _(t.expired_at),
        };
      }
      function D(t) {
        const e = t?.limit ?? 50,
          n = t?.cursor ? Number.parseInt(t.cursor, 10) : 0;
        return { limit: e, offset: Number.isFinite(n) && n > 0 ? n : 0 };
      }
      class w {
        static async open(t) {
          const e = new w(t);
          return (await e.getDriver(), e);
        }
        constructor(t) {
          ((this.options = t), (this.disposed = !1), (this.resumeColumn = !1));
        }
        get stateRoot() {
          return this.options.stateRoot;
        }
        get dbPath() {
          return (0, r.join)(this.options.stateRoot, "index.db");
        }
        async createAgent(t) {
          const e = await this.getDriver();
          return (0, i.Rn)(e, () => {
            const n = t.agentId ?? (0, s.WQ)(),
              r = (0, s.nq)(),
              a = c();
            (e.run(
              "INSERT INTO agents (\n          agent_id, workspace_ref, status, active_run_id,\n          latest_checkpoint_ref_json, name,\n          metadata_json, created_at, updated_at\n        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
              [n, t.workspaceRef, "IDLE", r, null, t.name ?? null, m(t.metadata ?? {}), a, a],
            ),
              e.run(
                "INSERT INTO runs (\n          run_id, request_id, agent_id, turn_number, status, model, model_params_json,\n          start_checkpoint_ref_json, latest_checkpoint_ref_json,\n          error_code, usage_ref, usage_json, result,\n          created_at, updated_at, started_at, finished_at,\n          cancelled_at, expired_at, model_max_mode\n        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                [
                  r,
                  t.requestId ?? null,
                  n,
                  1,
                  "QUEUED",
                  t.model?.id ?? null,
                  f(t.model),
                  null,
                  null,
                  null,
                  null,
                  null,
                  null,
                  a,
                  a,
                  null,
                  null,
                  null,
                  null,
                  R(t.model),
                ],
              ));
            const o = this.getAgentFromDb(e, n),
              u = this.getRunFromDb(e, n, r);
            if (!o || !u) throw new Error(`Failed to create agent ${n}`);
            return { agent: o, run: u };
          });
        }
        async createFollowUpRun(t, e) {
          const n = await this.getAgent(t);
          if (!n) throw new Error(`Agent ${t} not found`);
          if ("ARCHIVED" === n.status)
            throw new Error(`Cannot create follow-up run on archived agent ${t}. Unarchive it first.`);
          const r = await (0, a.b6)(this, t);
          if (void 0 !== r.busy) throw new a.bp({ agentId: t, runId: r.busy.runId });
          let s;
          try {
            s = await this.insertFollowUpRun(t, e);
          } catch (t) {
            throw (0, a.rf)(t, r.closedRunId);
          }
          return void 0 === r.closedRunId ? s : { ...s, closedOrphanRunId: r.closedRunId };
        }
        async insertFollowUpRun(t, e) {
          const n = await this.getDriver();
          return (0, i.Rn)(n, () => {
            const r = this.getAgentFromDb(n, t);
            if (!r) throw new Error(`Agent ${t} not found`);
            if ("ARCHIVED" === r.status)
              throw new Error(`Cannot create follow-up run on archived agent ${t}. Unarchive it first.`);
            if (r.activeRunId) {
              const e = this.getRunFromDb(n, t, r.activeRunId);
              if (e && !(0, d.Qb)(e.status)) throw new a.bp({ agentId: t, runId: r.activeRunId });
            }
            const o =
              void 0 === e.resumeAfterTurn
                ? void 0
                : n.get(
                    "SELECT run_id FROM runs WHERE agent_id = ? AND turn_number > ? AND started_at IS NOT NULL LIMIT 1",
                    [t, e.resumeAfterTurn],
                  );
            if (o) throw new a.bp({ agentId: t, runId: o.run_id, message: (0, a.VJ)(o.run_id) });
            const u = n.get("SELECT COUNT(*) as count FROM runs WHERE agent_id = ?", [t]),
              i = (0, s.nq)(),
              l = c();
            (n.run(
              "INSERT INTO runs (\n          run_id, request_id, agent_id, turn_number, status, model, model_params_json,\n          start_checkpoint_ref_json, latest_checkpoint_ref_json,\n          error_code, usage_ref, usage_json, result,\n          created_at, updated_at, started_at, finished_at,\n          cancelled_at, expired_at, model_max_mode\n        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
              [
                i,
                e.requestId ?? null,
                t,
                (u?.count ?? 0) + 1,
                "QUEUED",
                e.model?.id ?? null,
                f(e.model),
                g(r.latestCheckpointRef),
                r.latestCheckpointRef ? g(r.latestCheckpointRef) : null,
                null,
                null,
                null,
                null,
                l,
                l,
                null,
                null,
                null,
                null,
                R(e.model),
              ],
            ),
              n.run(
                "UPDATE agents SET active_run_id = ?, status = ?, metadata_json = ?, updated_at = ? WHERE agent_id = ?",
                [i, "IDLE", m((0, a.U_)({ ...r.metadata, ...e.metadata })), l, t],
              ));
            const _ = this.getRunFromDb(n, t, i);
            if (!_) throw new Error(`Failed to create run ${i}`);
            return _;
          });
        }
        async listAgents(t) {
          const e = await this.getDriver(),
            { limit: n, offset: r } = D(t),
            s = e.all("SELECT * FROM agents ORDER BY updated_at DESC LIMIT ? OFFSET ?", [n + 1, r]),
            a = s.slice(0, n),
            o = s.length > n ? String(r + n) : void 0;
          return { items: a.map(A), ...(o ? { nextCursor: o } : {}) };
        }
        async getAgent(t) {
          const e = await this.getDriver();
          return this.getAgentFromDb(e, t);
        }
        async listRuns(t, e) {
          const n = await this.getDriver(),
            { limit: r, offset: s } = D(e),
            a = n.all(
              "SELECT * FROM runs WHERE agent_id = ? ORDER BY turn_number ASC LIMIT ? OFFSET ?",
              [t, r + 1, s],
            ),
            o = a.slice(0, r),
            u = a.length > r ? String(s + r) : void 0;
          return { items: o.map(p), ...(u ? { nextCursor: u } : {}) };
        }
        async getRun(t, e) {
          const n = await this.getDriver();
          return this.getRunFromDb(n, t, e);
        }
        async markRunStarting(t, e, n) {
          const r = n?.resume ?? null,
            s = await this.getDriver();
          ((0, i.Rn)(s, () => {
            this.addResumeColumn(s);
            const o = this.requireRunFromDb(s, t, e);
            if ((0, d.Qb)(o.status)) throw new Error(`Cannot start terminal run ${e}`);
            const u = this.getAgentFromDb(s, t);
            if (!u) throw new Error(`Agent ${t} not found`);
            if (u.activeRunId !== e)
              throw new Error(`Cannot start run ${e}: agent ${t} has moved to another run`);
            const i = c();
            (s.run(
              "UPDATE agents\n          SET active_run_id = ?,\n              status = CASE\n                WHEN status = 'ARCHIVED' THEN status\n                ELSE 'RUNNING'\n              END,\n              metadata_json = ?,\n              updated_at = ?\n          WHERE agent_id = ?",
              [e, m((0, a.Mh)(u.metadata, e)), i, t],
            ),
              s.run(
                "UPDATE runs SET request_id = COALESCE(?, request_id), resume = COALESCE(?, resume), status = ?, started_at = COALESCE(started_at, ?), updated_at = ? WHERE run_id = ? AND agent_id = ?",
                [n?.requestId ?? null, r, "RUNNING", i, i, e, t],
              ));
          }),
            (this.resumeColumn = !0));
        }
        async patchCheckpoint(t, e, n) {
          const r = await this.getDriver();
          (0, i.Rn)(r, () => {
            this.requireRunFromDb(r, t, e);
            const s = c();
            (r.run(
              "UPDATE runs\n          SET latest_checkpoint_ref_json = ?,\n              updated_at = ?\n          WHERE run_id = ? AND agent_id = ?",
              [g(n), s, e, t],
            ),
              r.run(
                "UPDATE agents\n          SET latest_checkpoint_ref_json = ?,\n              updated_at = ?\n          WHERE agent_id = ?",
                [g(n), s, t],
              ));
          });
        }
        async markRunTerminal(t, e, n) {
          const r = await this.getDriver();
          (0, i.Rn)(r, () => {
            const s = this.requireRunFromDb(r, t, e);
            if ((0, d.Qb)(s.status)) {
              if (void 0 !== n.usage && (null === s.usage || void 0 === s.usage)) {
                const s = null === n.usage ? null : JSON.stringify(n.usage);
                r.run("UPDATE runs SET usage_json = ? WHERE run_id = ? AND agent_id = ?", [s, e, t]);
              }
              return;
            }
            const o = c(),
              u = void 0 !== n.usage ? n.usage : (s.usage ?? null),
              i = null == u ? null : JSON.stringify(u),
              l = n.result ?? s.result;
            r.run(
              "UPDATE runs\n          SET status = ?,\n              error_code = COALESCE(?, error_code),\n              usage_ref = COALESCE(?, usage_ref),\n              usage_json = ?,\n              result = ?,\n              result_json = ?,\n              updated_at = ?,\n              finished_at = CASE WHEN ? = 'FINISHED' THEN ? ELSE finished_at END,\n              cancelled_at = CASE WHEN ? = 'CANCELLED' THEN ? ELSE cancelled_at END,\n              expired_at = CASE WHEN ? = 'EXPIRED' THEN ? ELSE expired_at END\n          WHERE run_id = ? AND agent_id = ?",
              [
                n.status,
                n.errorCode ?? null,
                n.usageRef ?? null,
                i,
                l,
                T(l),
                o,
                n.status,
                o,
                n.status,
                o,
                n.status,
                o,
                e,
                t,
              ],
            );
            const _ = this.getAgentFromDb(r, t);
            if (!_) throw new Error(`Agent ${t} not found`);
            (0, a.SO)(_.activeRunId, e) &&
              r.run(
                "UPDATE agents\n          SET active_run_id = NULL,\n              status = CASE\n                WHEN status = 'ARCHIVED' THEN status\n                WHEN ? = 'ERROR' THEN 'ERROR'\n                ELSE 'IDLE'\n              END,\n              metadata_json = ?,\n              updated_at = ?\n          WHERE agent_id = ?",
                [n.status, m((0, a.U_)(_.metadata)), o, t],
              );
          });
        }
        async cancelRun(t, e) {
          await this.markRunTerminal(t, e, { status: "CANCELLED" });
        }
        async archiveAgent(t) {
          const e = await this.getDriver();
          (0, i.Rn)(e, () => {
            if (!this.getAgentFromDb(e, t)) throw new Error(`Agent ${t} not found`);
            const n = c();
            e.run("UPDATE agents SET status = 'ARCHIVED', updated_at = ? WHERE agent_id = ?", [n, t]);
          });
        }
        async unarchiveAgent(t) {
          const e = await this.getDriver();
          (0, i.Rn)(e, () => {
            if (!this.getAgentFromDb(e, t)) throw new Error(`Agent ${t} not found`);
            const n = c();
            e.run("UPDATE agents SET status = 'IDLE', updated_at = ? WHERE agent_id = ?", [n, t]);
          });
        }
        async deleteAgent(t) {
          const e = await this.getDriver();
          (0, i.Rn)(e, () => {
            const n = this.getAgentFromDb(e, t);
            if (!n) throw new Error(`Agent ${t} not found`);
            if (n.activeRunId) {
              const r = this.getRunFromDb(e, t, n.activeRunId);
              if (r && !(0, d.Qb)(r.status))
                throw new Error(
                  `Cannot delete agent ${t}: active run ${n.activeRunId} is not terminal. Call run.cancel() first.`,
                );
            }
            (e.run("DELETE FROM runs WHERE agent_id = ?", [t]),
              e.run("DELETE FROM agents WHERE agent_id = ?", [t]));
          });
        }
        async upsertAgentRecord(t) {
          const e = await this.getDriver();
          (0, i.Rn)(e, () => {
            const n = this.getAgentFromDb(e, t.agentId),
              r = t.createdAt.toISOString(),
              s = t.updatedAt.toISOString();
            n
              ? e.run(
                  "UPDATE agents SET\n            workspace_ref = ?,\n            status = ?,\n            active_run_id = ?,\n            latest_checkpoint_ref_json = ?,\n            name = ?,\n            metadata_json = ?,\n            updated_at = ?\n          WHERE agent_id = ?",
                  [
                    t.workspaceRef,
                    t.status,
                    t.activeRunId,
                    g(t.latestCheckpointRef),
                    t.name,
                    m(t.metadata),
                    s,
                    t.agentId,
                  ],
                )
              : e.run(
                  "INSERT INTO agents (\n          agent_id, workspace_ref, status, active_run_id,\n          latest_checkpoint_ref_json, name,\n          metadata_json, created_at, updated_at\n        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
                  [
                    t.agentId,
                    t.workspaceRef,
                    t.status,
                    t.activeRunId,
                    g(t.latestCheckpointRef),
                    t.name,
                    m(t.metadata),
                    r,
                    s,
                  ],
                );
          });
        }
        async upsertRunRecord(t) {
          const e = await this.getDriver();
          ((0, i.Rn)(e, () => {
            this.addResumeColumn(e);
            const n = this.getRunFromDb(e, t.agentId, t.runId),
              r = t.createdAt.toISOString(),
              s = t.updatedAt.toISOString(),
              a = t.startedAt?.toISOString() ?? null,
              o = t.finishedAt?.toISOString() ?? null,
              u = t.cancelledAt?.toISOString() ?? null,
              i = t.expiredAt?.toISOString() ?? null,
              d = null === t.usage || void 0 === t.usage ? null : JSON.stringify(t.usage),
              l = [
                t.requestId ?? null,
                t.turnNumber,
                t.status,
                t.model?.id ?? null,
                f(t.model),
                g(t.startCheckpointRef),
                g(t.latestCheckpointRef),
                t.errorCode,
                t.usageRef,
                d,
                t.result,
                s,
                a,
                o,
                u,
                i,
                R(t.model),
                T(t.result),
                t.resume ?? null,
              ];
            n
              ? e.run(
                  "UPDATE runs SET\n            request_id = ?,\n            turn_number = ?,\n            status = ?,\n            model = ?,\n            model_params_json = ?,\n            start_checkpoint_ref_json = ?,\n            latest_checkpoint_ref_json = ?,\n            error_code = ?,\n            usage_ref = ?,\n            usage_json = ?,\n            result = ?,\n            updated_at = ?,\n            started_at = ?,\n            finished_at = ?,\n            cancelled_at = ?,\n            expired_at = ?,\n            model_max_mode = ?,\n            result_json = ?,\n            resume = ?\n          WHERE run_id = ? AND agent_id = ?",
                  [...l, t.runId, t.agentId],
                )
              : e.run(
                  "INSERT INTO runs (\n          run_id, request_id, agent_id, turn_number, status, model, model_params_json,\n          start_checkpoint_ref_json, latest_checkpoint_ref_json,\n          error_code, usage_ref, usage_json, result,\n          created_at, updated_at, started_at, finished_at,\n          cancelled_at, expired_at, model_max_mode, result_json, resume\n        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                  [t.runId, ...l.slice(0, 1), t.agentId, ...l.slice(1, 11), r, ...l.slice(11)],
                );
          }),
            (this.resumeColumn = !0));
        }
        async listAllAgentRecords() {
          return (await this.getDriver()).all("SELECT * FROM agents", []).map(A);
        }
        async listAllRunRecords(t) {
          const e = await this.getDriver();
          if (t && t.length > 0) {
            const n = [];
            for (const r of l(t)) {
              const t = r.map(() => "?").join(", "),
                s = e.all(`SELECT * FROM runs WHERE agent_id IN (${t})`, [...r]);
              n.push(...s.map(p));
            }
            return n;
          }
          return e.all("SELECT * FROM runs", []).map(p);
        }
        async deleteRunRecordsForAgents(t) {
          if (0 === t.length) return;
          const e = await this.getDriver();
          (0, i.Rn)(e, () => {
            for (const n of l(t)) {
              const t = n.map(() => "?").join(", ");
              e.run(`DELETE FROM runs WHERE agent_id IN (${t})`, [...n]);
            }
          });
        }
        async deleteRunRecordsByKeys(t) {
          if (0 === t.length) return;
          const e = await this.getDriver();
          (0, i.Rn)(e, () => {
            for (const { agentId: n, runId: r } of t)
              e.run("DELETE FROM runs WHERE agent_id = ? AND run_id = ?", [n, r]);
          });
        }
        async dispose() {
          if (((this.disposed = !0), !this.driverPromise)) return;
          const t = await this.driverPromise.catch(() => {});
          (t && t.close(), (this.driverPromise = void 0));
        }
        async getDriver() {
          if (this.disposed) throw new Error("SqliteAgentRunStore has been disposed");
          if (this.driverPromise) return this.driverPromise;
          const t = (async () => {
            const t = (0, r.dirname)(this.dbPath);
            (0, o.V)(t);
            const e = await (0, u.d)(this.dbPath);
            try {
              this.resumeColumn = (function (t) {
                ((0, i.tL)(t),
                  t.exec(
                    "PRAGMA synchronous = NORMAL;\n     PRAGMA foreign_keys = ON;\n     CREATE TABLE IF NOT EXISTS agents (\n       agent_id TEXT PRIMARY KEY,\n       workspace_ref TEXT NOT NULL,\n       status TEXT NOT NULL,\n       active_run_id TEXT,\n       latest_checkpoint_ref_json TEXT,\n       name TEXT,\n       metadata_json TEXT NOT NULL DEFAULT '{}',\n       created_at TEXT NOT NULL,\n       updated_at TEXT NOT NULL\n     );\n     CREATE TABLE IF NOT EXISTS runs (\n       run_id TEXT PRIMARY KEY,\n       request_id TEXT,\n       agent_id TEXT NOT NULL REFERENCES agents(agent_id),\n       turn_number INTEGER NOT NULL,\n       status TEXT NOT NULL,\n       model TEXT,\n       model_params_json TEXT,\n       start_checkpoint_ref_json TEXT,\n       latest_checkpoint_ref_json TEXT,\n       error_code TEXT,\n       usage_ref TEXT,\n       usage_json TEXT,\n       result TEXT,\n       created_at TEXT NOT NULL,\n       updated_at TEXT NOT NULL,\n       started_at TEXT,\n       finished_at TEXT,\n       cancelled_at TEXT,\n       expired_at TEXT,\n       model_max_mode INTEGER,\n       result_json TEXT,\n       resume TEXT,\n       UNIQUE(agent_id, turn_number)\n     );",
                  ));
                const e = t.all("PRAGMA table_info(runs)");
                return (
                  e.some((t) => "request_id" === t.name) ||
                    t.exec("ALTER TABLE runs ADD COLUMN request_id TEXT"),
                  e.some((t) => "model_params_json" === t.name) ||
                    t.exec("ALTER TABLE runs ADD COLUMN model_params_json TEXT"),
                  e.some((t) => "result" === t.name) ||
                    t.exec("ALTER TABLE runs ADD COLUMN result TEXT"),
                  e.some((t) => "usage_json" === t.name) ||
                    t.exec("ALTER TABLE runs ADD COLUMN usage_json TEXT"),
                  e.some((t) => "model_max_mode" === t.name) ||
                    t.exec("ALTER TABLE runs ADD COLUMN model_max_mode INTEGER"),
                  e.some((t) => "result_json" === t.name) ||
                    t.exec("ALTER TABLE runs ADD COLUMN result_json TEXT"),
                  e.some((t) => "resume" === t.name)
                );
              })(e);
            } catch (t) {
              throw (e.close(), t);
            }
            return e;
          })().catch((e) => {
            throw (this.driverPromise === t && (this.driverPromise = void 0), e);
          });
          return ((this.driverPromise = t), t);
        }
        addResumeColumn(t) {
          if (!this.resumeColumn)
            try {
              t.exec("ALTER TABLE runs ADD COLUMN resume TEXT");
            } catch (t) {
              if (!String(t).includes("duplicate column name")) throw t;
            }
        }
        getAgentFromDb(t, e) {
          const n = t.get("SELECT * FROM agents WHERE agent_id = ?", [e]);
          return n ? A(n) : null;
        }
        getRunFromDb(t, e, n) {
          const r = t.get("SELECT * FROM runs WHERE run_id = ? AND agent_id = ?", [n, e]);
          return r ? p(r) : null;
        }
        requireRunFromDb(t, e, n) {
          const r = this.getRunFromDb(t, e, n);
          if (!r) throw new Error(`Run ${n} not found for agent ${e}`);
          return r;
        }
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/sqlite/open-sqlite-driver.js"(t, e, n) {
      n.d(e, { d: () => a });
      var r = n("../cursor-sdk-local-runtime/dist/run-store/sqlite/sqlite-driver.js"),
        s = n("node:path");
      async function a(t) {
        const e = (function (t, e = process.platform) {
          if ("win32" !== e) return t;
          const n = s.win32.resolve(t);
          return t.length + 8 > 259 || n.length + 8 > 259 ? s.win32.toNamespacedPath(n) : t;
        })(t);
        if ("Bun" in globalThis)
          return (
            await n
              .e(914)
              .then(n.bind(n, "../cursor-sdk-local-runtime/dist/run-store/sqlite/bun-sqlite-driver.js"))
          ).openBunSqliteDriver(e);
        let a;
        try {
          a = await n
            .e(343)
            .then(n.bind(n, "../cursor-sdk-local-runtime/dist/run-store/sqlite/node-sqlite-driver.js"));
        } catch (t) {
          if (
            (function (t) {
              return (
                "ERR_UNKNOWN_BUILTIN_MODULE" ===
                  ("object" == typeof t && null !== t && "code" in t && "string" == typeof t.code
                    ? t.code
                    : void 0) ||
                (t instanceof Error ? t.message.toLowerCase() : String(t).toLowerCase()).includes(
                  "node:sqlite",
                )
              );
            })(t)
          )
            throw new r.Y2(
              "node:sqlite is not available in this runtime. The default local agent store requires Node >= 22.13 (or another runtime that implements node:sqlite). Configure a JsonlLocalAgentStore instead.",
              { cause: t },
            );
          throw t;
        }
        return a.openNodeSqliteDriver(e);
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/sqlite/sqlite-driver.js"(t, e, n) {
      n.d(e, { Rn: () => o, Y2: () => r, tL: () => a });
      class r extends Error {
        constructor(t, e) {
          (super(t, e), (this.name = "NoSqliteDriverError"));
        }
      }
      function s(t) {
        if ("object" != typeof t || null === t) return !1;
        const { code: e, errcode: n, errno: r } = t;
        return (
          !("string" != typeof e || !e.startsWith("SQLITE_BUSY")) ||
          [n, r].some((t) => "number" == typeof t && 5 == (255 & t))
        );
      }
      function a(t) {
        const e = Date.now() + 5e3,
          n = () => e - Date.now(),
          r = () => t.exec(`PRAGMA busy_timeout = ${Math.max(1, n())}`);
        for (let e = 1; ; e++)
          try {
            r();
            const e = t.get("PRAGMA journal_mode")?.journal_mode;
            return (
              "wal" !== e && (r(), t.exec("PRAGMA journal_mode = WAL")),
              void t.exec("PRAGMA busy_timeout = 5000")
            );
          } catch (t) {
            const r = n();
            if (!s(t) || r <= 0 || e >= 8) throw t;
            const a = Math.min(r, 10 * 2 ** (e - 1));
            Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, a);
          }
      }
      function o(t, e) {
        t.exec("BEGIN IMMEDIATE");
        try {
          const n = e();
          return (t.exec("COMMIT"), n);
        } catch (e) {
          try {
            t.exec("ROLLBACK");
          } catch {}
          throw e;
        }
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/status.js"(t, e, n) {
      n.d(e, { Qb: () => s });
      const r = new Set(["FINISHED", "ERROR", "CANCELLED", "EXPIRED"]);
      function s(t) {
        return r.has(t);
      }
    },
    "../utils/dist/fresh-uuid.js"(t, e, n) {
      n.d(e, { C: () => u });
      var r = n("node:crypto"),
        s = n("node:fs");
      let a,
        o = !1;
      function u() {
        const t = (function () {
          if (!o)
            try {
              void 0 === a && (a = (0, s.openSync)("/dev/urandom", "r"));
              const t = Buffer.alloc(16);
              let e = 0;
              for (; e < 16; ) {
                const n = (0, s.readSync)(a, t, e, 16 - e, null);
                if (n <= 0) return;
                e += n;
              }
              return t;
            } catch {
              if (((o = !0), void 0 !== a)) {
                try {
                  (0, s.closeSync)(a);
                } catch {}
                a = void 0;
              }
              return;
            }
        })();
        return void 0 === t
          ? (0, r.randomUUID)({ disableEntropyCache: !0 })
          : (function (t) {
              const e = t[6] ?? 0,
                n = t[8] ?? 0;
              ((t[6] = (15 & e) | 64), (t[8] = (63 & n) | 128));
              const r = t.toString("hex");
              return `${r.slice(0, 8)}-${r.slice(8, 12)}-${r.slice(12, 16)}-${r.slice(16, 20)}-${r.slice(20)}`;
            })(t);
      }
    },
  }));
