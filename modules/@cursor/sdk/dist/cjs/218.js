"use strict";
((exports.id = 218),
  (exports.ids = [218]),
  (exports.modules = {
    "../../node_modules/.pnpm/@connectrpc+connect-node@1.6.1_patch_hash=14096d8d698ab76228fe9390db2573e3ca754fd3352c4_580bde3a9342f9190f825654ba942f11/node_modules/@connectrpc/connect-node/dist/esm/index.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { gE: () => g, Pn: () => _, JY: () => m, Ec: () => N });
      var o,
        s = n("zlib"),
        r = n("util"),
        a = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/code.js",
        ),
        c = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        );
      function i(e) {
        let t = a.C.Internal;
        const n = d(e).map(l);
        n.some((e) => "ERR_STREAM_WRITE_AFTER_END" == e.code) ||
        n.some(
          (e) =>
            "ERR_STREAM_DESTROYED" == e.code ||
            "ERR_HTTP2_INVALID_STREAM" == e.code ||
            "ECONNRESET" == e.code,
        )
          ? (t = a.C.Aborted)
          : n.some(
              (e) =>
                "ETIMEDOUT" == e.code ||
                "ENOTFOUND" == e.code ||
                "EAI_AGAIN" == e.code ||
                "ECONNREFUSED" == e.code,
            ) && (t = a.C.Unavailable);
        const o = c.T.from(e, t);
        return (o !== e && (o.cause = e), o);
      }
      function d(e) {
        const t = [];
        for (; e instanceof Error && !t.includes(e) && (t.push(e), "cause" in e); ) e = e.cause;
        return t;
      }
      function l(e) {
        const t = {};
        return (
          e instanceof Error &&
            ("code" in e && "string" == typeof e.code && (t.code = e.code),
            "syscall" in e && "string" == typeof e.syscall && (t.syscall = e.syscall)),
          t
        );
      }
      !(function (e) {
        ((e[(e.PROTOCOL_ERROR = 1)] = "PROTOCOL_ERROR"),
          (e[(e.INTERNAL_ERROR = 2)] = "INTERNAL_ERROR"),
          (e[(e.FLOW_CONTROL_ERROR = 3)] = "FLOW_CONTROL_ERROR"),
          (e[(e.SETTINGS_TIMEOUT = 4)] = "SETTINGS_TIMEOUT"),
          (e[(e.STREAM_CLOSED = 5)] = "STREAM_CLOSED"),
          (e[(e.FRAME_SIZE_ERROR = 6)] = "FRAME_SIZE_ERROR"),
          (e[(e.REFUSED_STREAM = 7)] = "REFUSED_STREAM"),
          (e[(e.CANCEL = 8)] = "CANCEL"),
          (e[(e.COMPRESSION_ERROR = 9)] = "COMPRESSION_ERROR"),
          (e[(e.CONNECT_ERROR = 10)] = "CONNECT_ERROR"),
          (e[(e.ENHANCE_YOUR_CALM = 11)] = "ENHANCE_YOUR_CALM"),
          (e[(e.INADEQUATE_SECURITY = 12)] = "INADEQUATE_SECURITY"),
          (e[(e.HTTP_1_1_REQUIRED = 13)] = "HTTP_1_1_REQUIRED"));
      })(o || (o = {}));
      const u = (0, r.promisify)(s.gzip),
        f = (0, r.promisify)(s.gunzip),
        h = (0, r.promisify)(s.brotliCompress),
        p = (0, r.promisify)(s.brotliDecompress),
        m = {
          name: "gzip",
          compress: (e) => u(e, {}),
          decompress: (e, t) =>
            0 == e.length ? Promise.resolve(new Uint8Array(0)) : b(f(e, { maxOutputLength: t }), t),
        },
        _ = {
          name: "br",
          compress: (e) => h(e, {}),
          decompress: (e, t) =>
            0 == e.length ? Promise.resolve(new Uint8Array(0)) : b(p(e, { maxOutputLength: t }), t),
        };
      function b(e, t) {
        return e.catch((e) => {
          const n = l(e);
          let o = a.C.Internal,
            s = "decompression failed";
          switch (n.code) {
            case "ERR_BUFFER_TOO_LARGE":
              ((o = a.C.ResourceExhausted),
                (s = `message is larger than configured readMaxBytes ${t} after decompression`));
              break;
            case "Z_DATA_ERROR":
            case "ERR_PADDING_2":
              o = a.C.InvalidArgument;
              break;
            default:
              void 0 !== n.code && n.code.startsWith("ERR__ERROR_FORMAT_") && (o = a.C.InvalidArgument);
          }
          return Promise.reject(new c.T(s, o, void 0, void 0, e));
        });
      }
      var y = n("http2"),
        E = n("http"),
        R = n("https");
      function v(e) {
        const t = new Headers();
        for (const [n, o] of Object.entries(e))
          if (!n.startsWith(":") && void 0 !== o)
            if ("string" == typeof o) t.append(n, o);
            else if ("number" == typeof o) t.append(n, String(o));
            else for (const e of o) t.append(n, e);
        return t;
      }
      function w(e, t) {
        if (void 0 === e && void 0 === t) return;
        const n = Object.create(null);
        if (void 0 !== t)
          for (const [e, o] of Object.entries(t))
            Array.isArray(o) ? (n[e] = o.concat()) : void 0 !== o && (n[e] = o);
        if (void 0 !== e)
          if (Array.isArray(e)) for (const [t, o] of e) T(n, t, o);
          else if ("forEach" in e)
            "function" == typeof e.forEach &&
              e.forEach((e, t) => {
                T(n, t, e);
              });
          else for (const [t, o] of Object.entries(e)) T(n, t, o);
        return n;
      }
      function T(e, t, n) {
        const o = e[(t = t.toLowerCase())];
        Array.isArray(o) ? o.push(n) : (e[t] = void 0 === o ? n : [o.toString(), n]);
      }
      var C = n(
        "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/signals.js",
      );
      class g {
        state() {
          return "ready" == this.s.t
            ? void 0 !== this.verifying
              ? "verifying"
              : this.s.streamCount() > 0
                ? "open"
                : "idle"
            : this.s.t;
        }
        error() {
          if ("error" == this.s.t) return this.s.reason;
        }
        constructor(e, t, n) {
          var o, s, r, a, c;
          ((this.s = { t: "closed" }),
            (this.shuttingDown = []),
            (this.authority = new URL(e).origin),
            (this.http2SessionOptions = n),
            (this.options = {
              pingIntervalMs:
                null !== (o = null == t ? void 0 : t.pingIntervalMs) && void 0 !== o
                  ? o
                  : Number.POSITIVE_INFINITY,
              pingTimeoutMs:
                null !== (s = null == t ? void 0 : t.pingTimeoutMs) && void 0 !== s ? s : 15e3,
              pingIdleConnection:
                null !== (r = null == t ? void 0 : t.pingIdleConnection) && void 0 !== r && r,
              idleConnectionTimeoutMs:
                null !== (a = null == t ? void 0 : t.idleConnectionTimeoutMs) && void 0 !== a ? a : 9e5,
              tolerateEventLoopStalls:
                null !== (c = null == t ? void 0 : t.tolerateEventLoopStalls) && void 0 !== c && c,
            }));
        }
        async connect() {
          try {
            return (await this.gotoReady()).streamCount() > 0 ? "open" : "idle";
          } catch (e) {
            return "error";
          }
        }
        async request(e, t, n, o) {
          for (;;) {
            const s = await this.gotoReady();
            try {
              const r = s.conn.request(
                Object.assign(Object.assign({}, n), { ":method": e, ":path": t }),
                o,
              );
              return (s.registerRequest(r), r);
            } catch (e) {
              if (s.conn.closed || s.conn.destroyed) continue;
              throw e;
            }
          }
        }
        notifyResponseByteRead(e) {
          "ready" == this.s.t && this.s.responseByteRead(e);
          for (const t of this.shuttingDown) t.responseByteRead(e);
        }
        abort(e) {
          var t, n, o;
          const s = null != e ? e : new c.T("connection aborted", a.C.Canceled);
          ((this.lastAbort = { reason: s }),
            null === (n = (t = this.s).abort) || void 0 === n || n.call(t, s));
          for (const e of this.shuttingDown) null === (o = e.abort) || void 0 === o || o.call(e, s);
          this.setState(S(s));
        }
        abortCurrent(e) {
          var t, n;
          const o = this.s;
          if ("ready" === o.t && o.isShuttingDown()) return;
          const s = null != e ? e : new c.T("connection aborted", a.C.Canceled);
          null === (n = (t = o).abort) || void 0 === n || n.call(t, s);
        }
        captureSessions() {
          const e = [];
          "function" == typeof this.s.abort && e.push(this.s);
          for (const t of this.shuttingDown) -1 === e.indexOf(t) && e.push(t);
          return e;
        }
        async gotoReady() {
          var e;
          const t = this.lastAbort;
          for (
            "ready" == this.s.t
              ? this.s.isShuttingDown() || this.s.conn.closed || this.s.conn.destroyed
                ? this.setState(I(this.authority, this.http2SessionOptions))
                : this.s.requiresVerify() && (await this.verify(this.s))
              : ("closed" != this.s.t && "error" != this.s.t) ||
                this.setState(I(this.authority, this.http2SessionOptions));
            ;

          ) {
            if (this.lastAbort !== t) throw this.lastAbort.reason;
            if ("ready" === this.s.t) return this.s;
            if ("error" === this.s.t) throw this.s.reason;
            if ("unavailable" === this.s.t)
              throw new c.T(
                "expected h2 session, but ALPN protocol failed to negotiate",
                a.C.Unavailable,
                {
                  authority: this.authority,
                  issuer: null !== (e = this.s.issuer) && void 0 !== e ? e : "unknown",
                },
              );
            if ("connecting" !== this.s.t) {
              if ("closed" !== this.s.t)
                throw new c.T(`unexpected connection state "${this.s.t}"`, a.C.Unavailable);
              this.setState(I(this.authority, this.http2SessionOptions));
            } else {
              const e = this.s;
              if ((await e.conn, this.s === e))
                throw new c.T(
                  "the connection settled without leaving the connecting state",
                  a.C.Unavailable,
                );
            }
          }
        }
        setState(e) {
          var t, n;
          if (
            (null === (n = (t = this.s).onExitState) || void 0 === n || n.call(t),
            "ready" == this.s.t && this.s.isShuttingDown())
          ) {
            const e = this.s;
            (this.shuttingDown.push(e),
              (e.onClose = e.onError =
                () => {
                  const t = this.shuttingDown.indexOf(e);
                  -1 !== t && this.shuttingDown.splice(t, 1);
                }));
          }
          switch (e.t) {
            case "connecting":
              e.conn.then(
                (t) => {
                  if (this.s !== e) return (t.on("error", () => {}), void t.destroy());
                  let n;
                  try {
                    n = (function (e, t) {
                      var n, o;
                      if (
                        ((function (e) {
                          if (e.connecting)
                            throw new c.T("expected open session, but it is connecting", a.C.Internal);
                          if (e.destroyed)
                            throw new c.T("expected open session, but it is destroyed", a.C.Internal);
                          if (e.closed)
                            throw new c.T("expected open session, but it is closed", a.C.Internal);
                        })(e),
                        !0 === e.encrypted && "h2" !== e.alpnProtocol)
                      ) {
                        var s = e.socket,
                          r = null == s ? void 0 : s.getPeerCertificate,
                          d =
                            "function" == typeof r
                              ? null ===
                                  (o = null === (n = r.call(s)) || void 0 === n ? void 0 : n.issuer) ||
                                void 0 === o
                                ? void 0
                                : o.CN
                              : void 0;
                        return (e.destroyed || e.destroy(), { t: "unavailable", issuer: d });
                      }
                      e.unref();
                      let l,
                        u,
                        f = Date.now(),
                        h = 0,
                        p = () => {},
                        m = !1,
                        _ = !1,
                        b = !1;
                      (O(), R());
                      const E = {
                        t: "ready",
                        conn: e,
                        streamCount: () => h,
                        requiresVerify: () => Date.now() - f > t.pingIntervalMs,
                        isShuttingDown: () => m,
                        onClose: void 0,
                        onError: void 0,
                        registerRequest(t) {
                          (h++,
                            1 == h && (e.ref(), R(), g()),
                            t.once("response", () => {
                              ((f = Date.now()), R());
                            }),
                            t.once("close", () => {
                              (h--, 0 == h && (e.unref(), R(), O()));
                            }));
                        },
                        responseByteRead(t) {
                          t.session === e &&
                            (e.closed || e.destroyed || h <= 0 || ((f = Date.now()), R()));
                        },
                        verify: () => (
                          e.ref(),
                          new Promise((t) => {
                            let n = !1;
                            const o = (o) => {
                                n ||
                                  ((n = !0),
                                  r(),
                                  e.off("error", s),
                                  e.off("close", s),
                                  o && 0 == h && e.unref(),
                                  t(o));
                              },
                              s = () => o(!1);
                            (e.on("error", s), e.on("close", s));
                            const r = T(() => {
                              (E.abort(new c.T("PING timed out", a.C.Unavailable)), o(!1));
                            });
                            C(() => o(!0));
                          })
                        ),
                        abort(t) {
                          e.destroyed ||
                            (e.once("error", () => {}), e.destroy(t, y.constants.NGHTTP2_CANCEL));
                        },
                        onExitState() {
                          E.isShuttingDown() ||
                            (e.on("error", () => {}),
                            M(),
                            (this.onError = void 0),
                            (this.onClose = void 0));
                        },
                      };
                      function R() {
                        (v(),
                          b ||
                            e.destroyed ||
                            ((h > 0 || t.pingIdleConnection) && (l = A(w, t.pingIntervalMs))));
                      }
                      function v() {
                        (clearTimeout(l), p());
                      }
                      function w() {
                        C(R);
                      }
                      function T(e) {
                        if (!t.tolerateEventLoopStalls) {
                          const n = A(e, t.pingTimeoutMs);
                          return () => clearTimeout(n);
                        }
                        let n,
                          o = setImmediate(() => {
                            n = A(() => {
                              o = setImmediate(e);
                            }, t.pingTimeoutMs);
                          });
                        return () => {
                          (clearImmediate(o), clearTimeout(n));
                        };
                      }
                      function C(n) {
                        if ((p(), !e.destroyed)) {
                          p = T(() => {
                            e.destroy(
                              new c.T("PING timed out", a.C.Unavailable),
                              y.constants.NGHTTP2_CANCEL,
                            );
                          });
                          try {
                            !(function (n) {
                              e.ping((o, s) => {
                                (p(),
                                  null === o &&
                                    (s > t.pingTimeoutMs && !t.tolerateEventLoopStalls
                                      ? e.destroy(
                                          new c.T("PING timed out", a.C.Unavailable),
                                          y.constants.NGHTTP2_CANCEL,
                                        )
                                      : ((f = Date.now()), n())));
                              });
                            })(n);
                          } catch (e) {
                            p();
                          }
                        }
                      }
                      function g() {
                        clearTimeout(u);
                      }
                      function O() {
                        b || e.destroyed || (u = A(S, t.idleConnectionTimeoutMs));
                      }
                      function S() {
                        (e.close(), N());
                      }
                      function I(n, o, s) {
                        m = !0;
                        const r = Buffer.from("too_many_pings", "ascii");
                        if (
                          (n === y.constants.NGHTTP2_ENHANCE_YOUR_CALM &&
                            null != s &&
                            s.equals(r) &&
                            ((t.pingIntervalMs = 2 * t.pingIntervalMs), (_ = !0)),
                          n === y.constants.NGHTTP2_NO_ERROR)
                        ) {
                          const t = parseInt(process.versions.node.split(".")[0], 10);
                          0 == h &&
                            t >= 18 &&
                            e.destroy(
                              new c.T("received GOAWAY without any open streams", a.C.Canceled),
                              y.constants.NGHTTP2_NO_ERROR,
                            );
                        }
                      }
                      function N() {
                        var e;
                        (M(), null === (e = E.onClose) || void 0 === e || e.call(E));
                      }
                      function j(e) {
                        var t, n;
                        if ((M(), _)) {
                          const e = new c.T(
                            `http/2 connection closed with error code ENHANCE_YOUR_CALM (0x${y.constants.NGHTTP2_ENHANCE_YOUR_CALM.toString(16)}), too_many_pings, doubled the interval`,
                            a.C.ResourceExhausted,
                          );
                          null === (t = E.onError) || void 0 === t || t.call(E, e);
                        } else null === (n = E.onError) || void 0 === n || n.call(E, i(e));
                      }
                      function M() {
                        ((b = !0), v(), g(), e.off("error", j), e.off("close", N), e.off("goaway", I));
                      }
                      return (e.on("error", j), e.on("close", N), e.on("goaway", I), E);
                    })(t, this.options);
                  } catch (e) {
                    return (
                      t.on("error", () => {}),
                      void this.setState(
                        O(
                          new c.T(
                            "the connection closed as it opened",
                            a.C.Unavailable,
                            void 0,
                            void 0,
                            e,
                          ),
                        ),
                      )
                    );
                  }
                  this.setState(n);
                },
                (t) => {
                  this.s === e && this.setState(S(t));
                },
              );
              break;
            case "ready":
              ((e.onClose = () => this.setState({ t: "closed" })),
                (e.onError = (e) => this.setState(S(e))));
          }
          this.s = e;
        }
        verify(e) {
          return (
            void 0 !== this.verifying ||
              (this.verifying = e
                .verify()
                .then(
                  (t) => {
                    t || this.s !== e || this.setState(I(this.authority, this.http2SessionOptions));
                  },
                  (t) => {
                    this.s === e && this.setState(S(t));
                  },
                )
                .finally(() => {
                  this.verifying = void 0;
                })),
            this.verifying
          );
        }
      }
      function O(e) {
        return { t: "error", reason: e };
      }
      function S(e) {
        return e instanceof c.T && c.T.from(e).code == a.C.Canceled ? { t: "closed" } : O(e);
      }
      function I(e, t) {
        let n, o;
        const s = new Promise((e, t) => {
            ((n = e), (o = t));
          }),
          r = y.connect(e, t);
        function a() {
          (null == n || n(r), d());
        }
        function c(e) {
          (null == o || o(i(e)), d());
        }
        function d() {
          (r.off("connect", a), r.off("error", c));
        }
        return (
          r.on("connect", a),
          r.on("error", c),
          {
            t: "connecting",
            conn: s,
            abort(e) {
              (r.destroyed || r.destroy(void 0, y.constants.NGHTTP2_CANCEL), null == o || o(e));
            },
            onExitState() {
              d();
            },
          }
        );
      }
      function A(e, t) {
        if (!(t > 2147483647)) return setTimeout(e, t).unref();
      }
      function N(e) {
        var t, n, s;
        return "1.1" == e.httpVersion
          ? ((n = e.nodeOptions),
            async function (e) {
              const t = L(e.signal);
              return new Promise((o, s) => {
                (t.catch((e) => {
                  s(e);
                }),
                  (function (e, t, n, o) {
                    let s;
                    ((s = new URL(t).protocol.startsWith("https") ? R.request(t, n) : E.request(t, n)),
                      e.catch((e) => s.destroy(i(e))),
                      s.flushHeaders(),
                      s.on("error", e.reject),
                      s.on("socket", function (e) {
                        "open" === e.readyState
                          ? o(s)
                          : e.on("connect", function t() {
                              (e.off("connect", t), o(s));
                            });
                      }));
                  })(
                    t,
                    e.url,
                    Object.assign(Object.assign({}, n), {
                      headers: w(e.header, null == n ? void 0 : n.headers),
                      method: e.method,
                    }),
                    (n) => {
                      (P(e, n, t),
                        n.on("response", (e) => {
                          var n;
                          (e.on("error", t.reject), t.catch((t) => e.destroy(i(t))));
                          const s = new Headers();
                          o({
                            status: null !== (n = e.statusCode) && void 0 !== n ? n : 0,
                            header: v(e.headers),
                            body: j(t, e, s),
                            trailer: s,
                          });
                        }));
                    },
                  ));
              });
            })
          : ((s = null !== (t = e.sessionProvider) && void 0 !== t ? t : (e) => new g(e)),
            function (e) {
              const t = L(e.signal),
                n = s(e.url);
              return new Promise((s, r) => {
                (t.catch((e) => {
                  r(e);
                }),
                  (function (e, t, n, s, r, i, u) {
                    const f = new URL(n);
                    if (f.origin === t.authority)
                      t.request(s, f.pathname + f.search, r, {}).then(
                        (t) => {
                          (e.catch((e) => {
                            if (t.closed) return void t.destroy();
                            const n =
                              e instanceof c.T && e.code == a.C.Canceled ? o.CANCEL : o.INTERNAL_ERROR;
                            (t.close(n), t.destroy());
                          }),
                            t.on("error", function (n) {
                              (t.writableEnded &&
                                d(n)
                                  .map(l)
                                  .some((e) => "ERR_STREAM_WRITE_AFTER_END" == e.code)) ||
                                e.reject(n);
                            }));
                          let n = !1;
                          (t.once("response", () => {
                            n = !0;
                          }),
                            t.on("close", function () {
                              const s = (function (e) {
                                switch (e) {
                                  case o.PROTOCOL_ERROR:
                                  case o.INTERNAL_ERROR:
                                  case o.FLOW_CONTROL_ERROR:
                                  case o.SETTINGS_TIMEOUT:
                                  case o.FRAME_SIZE_ERROR:
                                  case o.COMPRESSION_ERROR:
                                  case o.CONNECT_ERROR:
                                    return new c.T(
                                      `http/2 stream closed with error code ${o[e]} (0x${e.toString(16)})`,
                                      a.C.Internal,
                                    );
                                  case o.REFUSED_STREAM:
                                    return new c.T(
                                      `http/2 stream closed with error code ${o[e]} (0x${e.toString(16)})`,
                                      a.C.Unavailable,
                                    );
                                  case o.CANCEL:
                                    return new c.T(
                                      `http/2 stream closed with error code ${o[e]} (0x${e.toString(16)})`,
                                      a.C.Canceled,
                                    );
                                  case o.ENHANCE_YOUR_CALM:
                                    return new c.T(
                                      `http/2 stream closed with error code ${o[e]} (0x${e.toString(16)})`,
                                      a.C.ResourceExhausted,
                                    );
                                  case o.INADEQUATE_SECURITY:
                                  case o.HTTP_1_1_REQUIRED:
                                    return new c.T(
                                      `http/2 stream closed with error code ${o[e]} (0x${e.toString(16)})`,
                                      a.C.PermissionDenied,
                                    );
                                  case o.STREAM_CLOSED:
                                }
                              })(t.rstCode);
                              s
                                ? e.reject(s)
                                : n ||
                                  setImmediate(() =>
                                    e.reject(
                                      new c.T(
                                        "http/2 stream closed without a response",
                                        a.C.Unavailable,
                                      ),
                                    ),
                                  );
                            }),
                            u(t));
                        },
                        (t) => {
                          e.reject(t);
                        },
                      );
                    else {
                      const n = `cannot make a request to ${f.origin}: the http2 session is connected to ${t.authority}`;
                      e.reject(new c.T(n, a.C.Internal));
                    }
                  })(t, n, e.url, e.method, w(e.header), 0, (o) => {
                    (P(e, o, t),
                      o.on("response", (e) => {
                        var r;
                        const a = {
                          status: null !== (r = e[":status"]) && void 0 !== r ? r : 0,
                          header: v(e),
                          body: x(t, o, n),
                          trailer: M(o),
                        };
                        s(a);
                      }));
                  }));
              });
            });
      }
      function j(e, t, n) {
        const o = t[Symbol.asyncIterator]();
        return {
          [Symbol.asyncIterator]: () => ({
            async next() {
              let s;
              try {
                s = await o.next();
              } catch (t) {
                throw (e.isRejected() && (await e), t);
              }
              return (
                !0 === s.done &&
                  (v(t.trailers).forEach((e, t) => {
                    n.set(t, e);
                  }),
                  e.resolve(),
                  await e),
                s
              );
            },
            throw(t) {
              throw (e.reject(t), t);
            },
          }),
        };
      }
      function M(e) {
        const t = new Headers();
        return (
          e.on("trailers", (e) => {
            v(e).forEach((e, n) => {
              t.set(n, e);
            });
          }),
          t
        );
      }
      function x(e, t, n) {
        const o = t[Symbol.asyncIterator]();
        let s;
        return {
          [Symbol.asyncIterator]: () => ({
            async next() {
              let r;
              if (
                (void 0 === s &&
                  (s =
                    t.closed && 0 === t.rstCode && !t.destroyed
                      ? (function (e) {
                          const t = [];
                          for (let n = e.read(); null !== n; n = e.read()) t.push(n);
                          return t;
                        })(t)
                      : null),
                null !== s)
              ) {
                const e = s.shift();
                r = void 0 === e ? { done: !0, value: void 0 } : { done: !1, value: e };
              } else
                try {
                  r = await o.next();
                } catch (t) {
                  throw (e.isRejected() && (await e), t);
                }
              return (
                !0 === r.done && (e.resolve(), await e),
                null == n || n.notifyResponseByteRead(t),
                r
              );
            },
            throw(t) {
              throw (e.reject(t), t);
            },
          }),
        };
      }
      async function P(e, t, n) {
        if (void 0 === e.body) return void (await new Promise((e) => t.end(e)));
        const o = e.body[Symbol.asyncIterator]();
        return new Promise((e) => {
          !(function s() {
            n.isRejected() ||
              o.next().then(
                (r) => {
                  !0 !== r.done
                    ? t.write(r.value, "binary", function (e) {
                        null != e
                          ? (void 0 !== o.throw && o.throw(i(e)).catch(() => {}),
                            (t.writableEnded &&
                              d(e)
                                .map(l)
                                .some((e) => "ERR_STREAM_WRITE_AFTER_END" == e.code)) ||
                              n.reject(e))
                          : s();
                      })
                    : t.end(e);
                },
                (e) => {
                  n.reject(e);
                },
              );
          })();
        });
      }
      function L(e) {
        let t,
          n,
          o = !1,
          s = !1;
        const r = new Promise((e, o) => {
            ((t = e), (n = o));
          }),
          d = {
            resolve() {
              o || s || ((o = !0), null == t || t());
            },
            isResolved: () => o,
            reject(e) {
              o || s || ((s = !0), null == n || n(i(e)));
            },
            isRejected: () => s,
            async race(e) {
              const t = await Promise.race([e, r]);
              if (void 0 === t && o) throw new c.T("sentinel completed early", a.C.Internal);
              return t;
            },
          },
          l = Object.assign(r, d);
        function u() {
          d.reject((0, C.xz)(this));
        }
        return (
          e &&
            (e.aborted ? d.reject((0, C.xz)(e)) : e.addEventListener("abort", u),
            r.finally(() => e.removeEventListener("abort", u)).catch(() => {})),
          l
        );
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/transport.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { o: () => R });
      var o = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/service-type.js",
        ),
        s = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/request-header.js",
        ),
        r = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/headers.js",
        ),
        a = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/validate-response.js",
        ),
        c = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/trailer-mux.js",
        ),
        i = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/error-json.js",
        ),
        d = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/end-stream.js",
        ),
        l = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/get-request.js",
        ),
        u = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/code.js",
        ),
        f = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        ),
        h = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/http-headers.js",
        ),
        p = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/async-iterable.js",
        ),
        m = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/create-method-url.js",
        ),
        _ = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/run-call.js",
        ),
        b = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/serialization.js",
        ),
        y = n(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/context-values.js",
        ),
        E = function (e) {
          return this instanceof E ? ((this.v = e), this) : new E(e);
        };
      function R(e) {
        return {
          async unary(t, n, d, u, f, E, R) {
            const v = (0, b.Qg)(n, e.binaryOptions, e.jsonOptions, e);
            return (
              (u = void 0 === u ? e.defaultTimeoutMs : u <= 0 ? void 0 : u),
              await (0, _.L)({
                interceptors: e.interceptors,
                signal: d,
                timeoutMs: u,
                req: {
                  stream: !1,
                  service: t,
                  method: n,
                  url: (0, m.j)(e.baseUrl, t, n),
                  init: {},
                  header: (0, s.f)(
                    n.kind,
                    e.useBinaryFormat,
                    u,
                    f,
                    e.acceptCompression,
                    e.sendCompression,
                    !0,
                  ),
                  contextValues: null != R ? R : (0, y.k)(),
                  message: E,
                },
                next: async (s) => {
                  var d;
                  let u,
                    f = v.getI(e.useBinaryFormat).serialize(s.message);
                  (e.sendCompression && f.byteLength > e.compressMinBytes
                    ? ((f = await e.sendCompression.compress(f)),
                      s.header.set(r.kq, e.sendCompression.name))
                    : s.header.delete(r.kq),
                    !0 === e.useHttpGet && n.idempotency === o.p.NoSideEffects
                      ? (s = (0, l.l)(s, f, e.useBinaryFormat))
                      : ((u = (0, p.T$)([f])), 0 === f.length && s.header.set("Content-Length", "0")));
                  const m = await e.httpClient({
                      url: s.url,
                      method: null !== (d = s.init.method) && void 0 !== d ? d : "POST",
                      header: s.header,
                      signal: s.signal,
                      body: u,
                    }),
                    {
                      compression: _,
                      isUnaryError: b,
                      unaryError: y,
                    } = (0, a.q)(n.kind, e.acceptCompression, e.useBinaryFormat, m.status, m.header),
                    [E, R] = (0, c.z)(m.header);
                  let w = await (0, p.WK)(m.body, (0, p.SM)(e.readMaxBytes, m.header.get(r.qs)), {
                    propagateDownStreamError: !1,
                  });
                  if ((_ && (w = await _.decompress(w, e.readMaxBytes)), b))
                    throw (0, i.O1)(w, (0, h.Pb)(E, R), y);
                  return {
                    stream: !1,
                    service: t,
                    method: n,
                    header: E,
                    message: v.getO(e.useBinaryFormat).parse(w),
                    trailer: R,
                  };
                },
              })
            );
          },
          async stream(t, n, o, r, c, i, l) {
            const h = (0, b.Qg)(n, e.binaryOptions, e.jsonOptions, e),
              R = (0, d.Q8)(e.jsonOptions);
            return (
              (r = void 0 === r ? e.defaultTimeoutMs : r <= 0 ? void 0 : r),
              (0, _.u)({
                interceptors: e.interceptors,
                signal: o,
                timeoutMs: r,
                req: {
                  stream: !0,
                  service: t,
                  method: n,
                  url: (0, m.j)(e.baseUrl, t, n),
                  init: { method: "POST", redirect: "error", mode: "cors" },
                  header: (0, s.f)(
                    n.kind,
                    e.useBinaryFormat,
                    r,
                    c,
                    e.acceptCompression,
                    e.sendCompression,
                    !0,
                  ),
                  contextValues: null != l ? l : (0, y.k)(),
                  message: i,
                },
                next: async (t) => {
                  const o = await e.httpClient({
                      url: t.url,
                      method: "POST",
                      header: t.header,
                      signal: t.signal,
                      body: (0, p.Fs)(
                        t.message,
                        (0, p.XO)(h.getI(e.useBinaryFormat)),
                        (0, p.fM)(e.sendCompression, e.compressMinBytes),
                        (0, p.yQ)(),
                        { propagateDownStreamError: !0 },
                      ),
                    }),
                    { compression: s } = (0, a.q)(
                      n.kind,
                      e.acceptCompression,
                      e.useBinaryFormat,
                      o.status,
                      o.header,
                    ),
                    r = Object.assign(Object.assign({}, t), {
                      header: o.header,
                      trailer: new Headers(),
                      message: (0, p.Fs)(
                        o.body,
                        (0, p.pY)(e.readMaxBytes),
                        (0, p.ew)(null != s ? s : null, e.readMaxBytes),
                        (0, p.uv)(h.getO(e.useBinaryFormat), d.Cu, R),
                        function (e) {
                          return (function (e, t, n) {
                            if (!Symbol.asyncIterator)
                              throw new TypeError("Symbol.asyncIterator is not defined.");
                            var o,
                              s = n.apply(e, t || []),
                              r = [];
                            return (
                              (o = {}),
                              a("next"),
                              a("throw"),
                              a("return", function (e) {
                                return function (t) {
                                  return Promise.resolve(t).then(e, d);
                                };
                              }),
                              (o[Symbol.asyncIterator] = function () {
                                return this;
                              }),
                              o
                            );
                            function a(e, t) {
                              s[e] &&
                                ((o[e] = function (t) {
                                  return new Promise(function (n, o) {
                                    r.push([e, t, n, o]) > 1 || c(e, t);
                                  });
                                }),
                                t && (o[e] = t(o[e])));
                            }
                            function c(e, t) {
                              try {
                                (n = s[e](t)).value instanceof E
                                  ? Promise.resolve(n.value.v).then(i, d)
                                  : l(r[0][2], n);
                              } catch (e) {
                                l(r[0][3], e);
                              }
                              var n;
                            }
                            function i(e) {
                              c("next", e);
                            }
                            function d(e) {
                              c("throw", e);
                            }
                            function l(e, t) {
                              (e(t), r.shift(), r.length && c(r[0][0], r[0][1]));
                            }
                          })(this, arguments, function* () {
                            var t, n, s, a;
                            let c = !1;
                            try {
                              for (
                                var i,
                                  d = !0,
                                  l = (function (e) {
                                    if (!Symbol.asyncIterator)
                                      throw new TypeError("Symbol.asyncIterator is not defined.");
                                    var t,
                                      n = e[Symbol.asyncIterator];
                                    return n
                                      ? n.call(e)
                                      : ((e =
                                          "function" == typeof __values
                                            ? __values(e)
                                            : e[Symbol.iterator]()),
                                        (t = {}),
                                        o("next"),
                                        o("throw"),
                                        o("return"),
                                        (t[Symbol.asyncIterator] = function () {
                                          return this;
                                        }),
                                        t);
                                    function o(n) {
                                      t[n] =
                                        e[n] &&
                                        function (t) {
                                          return new Promise(function (o, s) {
                                            !(function (e, t, n, o) {
                                              Promise.resolve(o).then(function (t) {
                                                e({ value: t, done: n });
                                              }, t);
                                            })(o, s, (t = e[n](t)).done, t.value);
                                          });
                                        };
                                    }
                                  })(e);
                                !(t = (i = yield E(l.next())).done);
                                d = !0
                              ) {
                                ((a = i.value), (d = !1));
                                const e = a;
                                if (e.end) {
                                  if (c)
                                    throw new f.T(
                                      "protocol error: received extra EndStreamResponse",
                                      u.C.InvalidArgument,
                                    );
                                  if (((c = !0), e.value.error)) {
                                    const t = e.value.error;
                                    throw (
                                      o.header.forEach((e, n) => {
                                        t.metadata.append(n, e);
                                      }),
                                      t
                                    );
                                  }
                                  e.value.metadata.forEach((e, t) => r.trailer.set(t, e));
                                } else {
                                  if (c)
                                    throw new f.T(
                                      "protocol error: received extra message after EndStreamResponse",
                                      u.C.InvalidArgument,
                                    );
                                  yield yield E(e.value);
                                }
                              }
                            } catch (e) {
                              n = { error: e };
                            } finally {
                              try {
                                d || t || !(s = l.return) || (yield E(s.call(l)));
                              } finally {
                                if (n) throw n.error;
                              }
                            }
                            if (!c)
                              throw new f.T(
                                "protocol error: missing EndStreamResponse",
                                u.C.InvalidArgument,
                              );
                          });
                        },
                        { propagateDownStreamError: !0 },
                      ),
                    });
                  return r;
                },
              })
            );
          },
        };
      }
    },
  }));
