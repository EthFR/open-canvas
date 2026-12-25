"use strict";
((exports.id = 18),
  (exports.ids = [18]),
  (exports.modules = {
    "../cursor-sdk-local-runtime/dist/run-store/sqlite-blob-store.js"(e, t, s) {
      s.d(t, { B_: () => f, SQLiteBlobStoreWithMetadata: () => g, hI: () => v, rZ: () => u });
      var r = s("node:fs"),
        i = s("node:path"),
        n = s("../agent-kv/dist/agent-store.js"),
        o = s("../agent-kv/dist/serde.js"),
        a = s("../utils/dist/disposable.js"),
        d = s("../cursor-sdk-local-runtime/dist/utils/logger.js"),
        l = s("../cursor-sdk-local-runtime/dist/run-store/sqlite/open-sqlite-driver.js"),
        c = s("../cursor-sdk-local-runtime/dist/run-store/sqlite/sqlite-driver.js");
      const h = new n.aY(),
        u =
          "Local agent storage could not open its database, so this run is continuing in memory. Its checkpoint may be unavailable after the process exits.",
        m = "unable to open database file";
      function v(e) {
        const t = new Set();
        let s = e;
        for (; null != s && !t.has(s); ) {
          if ((t.add(s), "object" != typeof s))
            return "string" == typeof s && s.toLowerCase().includes(m);
          const e = s;
          if ("SQLITE_CANTOPEN" === e.code) return !0;
          if ("ERR_SQLITE_ERROR" === e.code && "number" == typeof e.errcode && 14 == (255 & e.errcode))
            return !0;
          if ("string" == typeof e.message && e.message.toLowerCase().includes(m)) return !0;
          s = e.cause;
        }
        return !1;
      }
      function f(e, t) {
        const s = e;
        return "function" != typeof s.onLocalStoreDegraded ? () => {} : s.onLocalStoreDegraded(t);
      }
      class g extends a.j {
        static async initAndLoad(e, t) {
          const s = new g(e, t);
          return (await s.getDriver(), s);
        }
        constructor(e, t) {
          (super(),
            (this.dbPath = e),
            (this.openDisabled = !1),
            (this.memoryBlobs = new Map()),
            (this.deletedBlobIds = new Set()),
            (this.degradationListeners = new Set()),
            (this.listeners = {
              agentId: new Set(),
              latestRootBlobId: new Set(),
              name: new Set(),
              createdAt: new Set(),
              mode: new Set(),
              isRunEverything: new Set(),
              approvalMode: new Set(),
              lastUsedModel: new Set(),
              lastDebugServerPort: new Set(),
              currentPlanUri: new Set(),
              subagentInfo: new Set(),
            }),
            (this.persistScheduled = !1),
            (this.metadataUnpersisted = !1),
            (this.isDisposing = !1),
            (this.openDriver = t?.openDriver ?? l.d),
            (this.keepOtherFiles = t?.keepOtherFiles ?? !1));
          const s = (0, i.basename)((0, i.dirname)(this.dbPath));
          this.metadata = (0, n.sh)(s);
        }
        onLocalStoreDegraded(e) {
          return (
            this.degradationListeners.add(e),
            void 0 !== this.degradationWarning &&
              this.notifyDegradationListener(e, this.degradationWarning),
            () => {
              this.degradationListeners.delete(e);
            }
          );
        }
        get isDegraded() {
          return void 0 !== this.degradationWarning;
        }
        async getDriver() {
          if (!this.openDisabled) {
            if (this.driver) return this.driver;
            if (!this.driverPromise) {
              const e = (async () => {
                const e = (0, i.dirname)(this.dbPath);
                (0, r.existsSync)(e) || (0, r.mkdirSync)(e, { recursive: !0 });
                const t = await this.openDriver(this.dbPath);
                try {
                  this.initializeDriver(t);
                } catch (e) {
                  throw (t.close(), e);
                }
                return ((this.driver = t), t);
              })().catch((t) => {
                throw (this.driverPromise === e && (this.driverPromise = void 0), t);
              });
              this.driverPromise = e;
            }
            try {
              return await this.driverPromise;
            } catch (e) {
              if (v(e)) return ((this.openDisabled = !0), void this.degrade(e));
              throw e;
            }
          }
        }
        degrade(e) {
          if (void 0 === this.degradationWarning) {
            ((this.degradationWarning = u), d.Jz.warn(u, e instanceof Error ? e.message : String(e)));
            for (const e of this.degradationListeners)
              this.notifyDegradationListener(e, this.degradationWarning);
          }
        }
        notifyDegradationListener(e, t) {
          try {
            e(t);
          } catch {}
        }
        rememberBlob(e, t) {
          this.memoryBlobs.set(e, Uint8Array.from(t));
        }
        readRememberedBlob(e) {
          const t = this.memoryBlobs.get(e);
          return void 0 === t ? void 0 : Uint8Array.from(t);
        }
        async withDriver(e, t) {
          try {
            const s = await this.getDriver();
            return s ? t(s) : e();
          } catch (t) {
            if (!v(t)) throw t;
            return (this.degrade(t), e());
          }
        }
        initializeDriver(e) {
          ((0, c.tL)(e),
            e.exec(
              "PRAGMA synchronous = NORMAL;\n       PRAGMA user_version = 1;\n       CREATE TABLE IF NOT EXISTS blobs (id TEXT PRIMARY KEY, data BLOB);\n       CREATE TABLE IF NOT EXISTS meta (key TEXT PRIMARY KEY, value TEXT);",
            ));
          const t = e.get("SELECT value FROM meta WHERE key = ?", ["0"]);
          if (t?.value)
            ((this.metadata = h.deserialize((0, o.aD)(t.value))), (this.storedMetadataHex = t.value));
          else {
            const t = (0, o.nj)(h.serialize(this.metadata));
            (e.run("INSERT OR REPLACE INTO meta (key, value) VALUES (?, ?)", ["0", t]),
              (this.storedMetadataHex = t));
          }
          this.metadataUnpersisted = !1;
        }
        async getBlob(e, t) {
          if (this.isDisposing) return;
          const s = (0, o.nj)(t);
          if (this.deletedBlobIds.has(s)) return;
          const r = this.readRememberedBlob(s);
          return void 0 !== r
            ? r
            : this.withDriver(
                () => {},
                (e) => {
                  const t = e.get("SELECT data FROM blobs WHERE id = ?", [s]);
                  return null == t?.data ? void 0 : new Uint8Array(t.data);
                },
              );
        }
        async listBlobIds() {
          if (this.isDisposing) return [];
          const e = new Set(this.memoryBlobs.keys()),
            t = await this.withDriver(
              () => [],
              (e) => e.all("SELECT id FROM blobs ORDER BY id ASC").map((e) => e.id),
            );
          for (const s of t) e.add(s);
          return [...e].filter((e) => !this.deletedBlobIds.has(e)).sort();
        }
        async deleteBlob(e) {
          this.isDisposing ||
            (this.memoryBlobs.delete(e),
            await this.withDriver(
              () => {
                this.deletedBlobIds.add(e);
              },
              (t) => {
                (t.run("DELETE FROM blobs WHERE id = ?", [e]), this.deletedBlobIds.delete(e));
              },
            ));
        }
        async setBlob(e, t, s) {
          if (this.isDisposing) return;
          const r = (0, o.nj)(t);
          await this.withDriver(
            () => {
              (this.deletedBlobIds.delete(r), this.rememberBlob(r, s));
            },
            (e) => {
              (e.run("INSERT OR REPLACE INTO blobs (id, data) VALUES (?, ?)", [r, Buffer.from(s)]),
                this.memoryBlobs.delete(r),
                this.deletedBlobIds.delete(r));
            },
          );
        }
        async setBlobLocallyOnly(e, t, s) {
          return Promise.resolve();
        }
        async compareAndSetRoot({ expected: e, next: t, blobs: s = [], metadata: r = {} }) {
          if (this.isDisposing) return !1;
          const i = await this.withDriver(
            () => {},
            (i) =>
              (0, c.Rn)(i, () => {
                const n = i.get("SELECT value FROM meta WHERE key = ?", ["0"]),
                  a = n?.value ? h.deserialize((0, o.aD)(n.value)) : this.metadata;
                if ((0, o.nj)(a.latestRootBlobId) !== (0, o.nj)(e)) return;
                const d = [];
                for (const [e, t] of s)
                  (i.run("INSERT OR IGNORE INTO blobs (id, data) VALUES (?, ?)", [e, Buffer.from(t)]),
                    d.push(e));
                const l = { ...a, ...r, latestRootBlobId: t },
                  c = (0, o.nj)(h.serialize(l));
                return (
                  i.run("INSERT OR REPLACE INTO meta (key, value) VALUES (?, ?)", ["0", c]),
                  { updated: l, hex: c, ids: d }
                );
              }),
          );
          if (void 0 === i) return !1;
          for (const e of i.ids) this.deletedBlobIds.delete(e);
          return (
            (this.metadata = i.updated),
            (this.storedMetadataHex = i.hex),
            (this.metadataUnpersisted = !1),
            !0
          );
        }
        async flush(e) {
          return Promise.resolve();
        }
        get(e) {
          return this.metadata[e];
        }
        reloadMetadata() {
          const e = this.driver;
          if (void 0 === e || this.isDisposing || this.metadataUnpersisted) return;
          const t = e.get("SELECT value FROM meta WHERE key = ?", ["0"]);
          t?.value &&
            t.value !== this.storedMetadataHex &&
            ((this.metadata = h.deserialize((0, o.aD)(t.value))), (this.storedMetadataHex = t.value));
        }
        valuesEqual(e, t, s) {
          if ("latestRootBlobId" === e) {
            if (!(t instanceof Uint8Array && s instanceof Uint8Array)) return t === s;
            const e = t,
              r = s;
            if (e === r) return !0;
            if (!e || !r) return !1;
            if (e.length !== r.length) return !1;
            for (let t = 0; t < e.length; t++) if (e[t] !== r[t]) return !1;
            return !0;
          }
          return t === s;
        }
        schedulePersist() {
          !this.isDisposing &&
            this.driver &&
            (this.persistScheduled ||
              ((this.persistScheduled = !0),
              queueMicrotask(() => {
                ((this.persistScheduled = !1),
                  !this.isDisposing && this.driver && this.persistMetadata());
              })));
        }
        set(e, t) {
          const s = this.metadata[e];
          if (this.valuesEqual(e, s, t)) return;
          ((this.metadata = { ...this.metadata, [e]: t }),
            (this.metadataUnpersisted = !0),
            this.driver && this.schedulePersist());
          const r = this.listeners[e];
          r &&
            r.size > 0 &&
            queueMicrotask(() => {
              r.forEach((e) => {
                e();
              });
            });
        }
        persistMetadata() {
          const e = this.driver;
          if (!e) return;
          const t = (0, o.nj)(h.serialize(this.metadata));
          try {
            (e.run("INSERT OR REPLACE INTO meta (key, value) VALUES (?, ?)", ["0", t]),
              (this.storedMetadataHex = t),
              (this.metadataUnpersisted = !1));
          } catch (e) {
            if (!v(e)) throw e;
            this.degrade(e);
          }
        }
        subscribe(e, t) {
          const s = this.listeners[e];
          return s ? (s.add(t), () => s.delete(t)) : () => {};
        }
        async dispose() {
          return this.disposePromise
            ? this.disposePromise
            : this.driverPromise
              ? ((this.disposePromise = this.cleanup().then(() => {
                  ((this.driverPromise = void 0), (this.driver = void 0));
                })),
                this.disposePromise)
              : void 0;
        }
        async cleanup() {
          if (!this.driverPromise) return;
          const e = await this.driverPromise.catch(() => {});
          if (!e) return ((this.driverPromise = void 0), void (this.driver = void 0));
          ((this.persistScheduled = !1),
            this.metadataUnpersisted && this.persistMetadata(),
            (this.isDisposing = !0));
          const t = e.get("SELECT value FROM meta WHERE key = ?", ["0"]);
          let s = 0;
          if (t?.value) {
            const e = (0, o.aD)(t.value);
            s = h.deserialize(e).latestRootBlobId.length;
          }
          const n = e.get("SELECT COUNT(*) AS count FROM blobs"),
            a = n?.count ?? 0;
          if ((e.close(), 0 === s && 0 === a)) {
            ((this.driverPromise = void 0), (this.driver = void 0));
            const e = (0, i.dirname)(this.dbPath);
            try {
              if (this.keepOtherFiles && (0, r.lstatSync)(e).isDirectory()) {
                for (const e of ["", "-wal", "-shm", "-journal"])
                  (0, r.rmSync)(`${this.dbPath}${e}`, { recursive: !0, force: !0 });
                (0, r.rmdirSync)(e);
              } else (0, r.rmSync)(e, { recursive: !0, force: !0 });
            } catch {}
          }
        }
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/sqlite/open-sqlite-driver.js"(e, t, s) {
      s.d(t, { d: () => n });
      var r = s("../cursor-sdk-local-runtime/dist/run-store/sqlite/sqlite-driver.js"),
        i = s("node:path");
      async function n(e) {
        const t = (function (e, t = process.platform) {
          if ("win32" !== t) return e;
          const s = i.win32.resolve(e);
          return e.length + 8 > 259 || s.length + 8 > 259 ? i.win32.toNamespacedPath(s) : e;
        })(e);
        if ("Bun" in globalThis)
          return (
            await s
              .e(914)
              .then(s.bind(s, "../cursor-sdk-local-runtime/dist/run-store/sqlite/bun-sqlite-driver.js"))
          ).openBunSqliteDriver(t);
        let n;
        try {
          n = await s
            .e(343)
            .then(s.bind(s, "../cursor-sdk-local-runtime/dist/run-store/sqlite/node-sqlite-driver.js"));
        } catch (e) {
          if (
            (function (e) {
              return (
                "ERR_UNKNOWN_BUILTIN_MODULE" ===
                  ("object" == typeof e && null !== e && "code" in e && "string" == typeof e.code
                    ? e.code
                    : void 0) ||
                (e instanceof Error ? e.message.toLowerCase() : String(e).toLowerCase()).includes(
                  "node:sqlite",
                )
              );
            })(e)
          )
            throw new r.Y2(
              "node:sqlite is not available in this runtime. The default local agent store requires Node >= 22.13 (or another runtime that implements node:sqlite). Configure a JsonlLocalAgentStore instead.",
              { cause: e },
            );
          throw e;
        }
        return n.openNodeSqliteDriver(t);
      }
    },
    "../cursor-sdk-local-runtime/dist/run-store/sqlite/sqlite-driver.js"(e, t, s) {
      s.d(t, { Rn: () => o, Y2: () => r, tL: () => n });
      class r extends Error {
        constructor(e, t) {
          (super(e, t), (this.name = "NoSqliteDriverError"));
        }
      }
      function i(e) {
        if ("object" != typeof e || null === e) return !1;
        const { code: t, errcode: s, errno: r } = e;
        return (
          !("string" != typeof t || !t.startsWith("SQLITE_BUSY")) ||
          [s, r].some((e) => "number" == typeof e && 5 == (255 & e))
        );
      }
      function n(e) {
        const t = Date.now() + 5e3,
          s = () => t - Date.now(),
          r = () => e.exec(`PRAGMA busy_timeout = ${Math.max(1, s())}`);
        for (let t = 1; ; t++)
          try {
            r();
            const t = e.get("PRAGMA journal_mode")?.journal_mode;
            return (
              "wal" !== t && (r(), e.exec("PRAGMA journal_mode = WAL")),
              void e.exec("PRAGMA busy_timeout = 5000")
            );
          } catch (e) {
            const r = s();
            if (!i(e) || r <= 0 || t >= 8) throw e;
            const n = Math.min(r, 10 * 2 ** (t - 1));
            Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, n);
          }
      }
      function o(e, t) {
        e.exec("BEGIN IMMEDIATE");
        try {
          const s = t();
          return (e.exec("COMMIT"), s);
        } catch (t) {
          try {
            e.exec("ROLLBACK");
          } catch {}
          throw t;
        }
      }
    },
    "../cursor-sdk-local-runtime/dist/utils/logger.js"(e, t, s) {
      s.d(t, { Jz: () => d, ni: () => o });
      var r = s("node:async_hooks");
      let i = { warn: console.warn.bind(console), error: console.error.bind(console) };
      const n = new r.AsyncLocalStorage();
      function o(e, t) {
        return n.run(e, t);
      }
      function a() {
        return n.getStore() ?? i;
      }
      const d = {
        warn(...e) {
          a().warn(...e);
        },
        error(...e) {
          a().error(...e);
        },
      };
    },
  }));
