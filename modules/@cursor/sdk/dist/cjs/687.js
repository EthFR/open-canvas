"use strict";
((exports.id = 687),
  (exports.ids = [687]),
  (exports.modules = {
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/context-values.js"(
      e,
      n,
      t,
    ) {
      function o() {
        return {
          get(e) {
            return e.id in this ? this[e.id] : e.defaultValue;
          },
          set(e, n) {
            return ((this[e.id] = n), this);
          },
          delete(e) {
            return (delete this[e.id], this);
          },
        };
      }
      function c(e, n) {
        return { id: Symbol(null == n ? void 0 : n.description), defaultValue: e };
      }
      t.d(n, { k: () => o, n: () => c });
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/http-headers.js"(
      e,
      n,
      t,
    ) {
      function o(...e) {
        const n = new Headers();
        for (const t of e)
          t.forEach((e, t) => {
            n.append(t, e);
          });
        return n;
      }
      t.d(n, { Pb: () => o });
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/content-type.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { Br: () => a, Sg: () => r, Vs: () => c, xk: () => d, yU: () => s });
      const o =
          /^application\/(connect\+)?(?:(json)(?:; ?charset=utf-?8)?|(proto))$|^text\/event-stream$/i,
        c = "application/proto",
        a = "application/json",
        r = "application/connect+proto",
        s = "application/connect+json";
      function d(e) {
        if ("text/event-stream" === e) return { stream: !0, binary: !0 };
        const n = null == e ? void 0 : e.match(o);
        return n ? { stream: !!n[1], binary: !!n[3] } : void 0;
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/end-stream.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { Cu: () => s, Q8: () => f, mo: () => d });
      var o = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/error-json.js",
        ),
        c = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/http-headers.js",
        ),
        a = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        ),
        r = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/code.js",
        );
      const s = 2;
      function d(e) {
        const n = new a.T("invalid end stream", r.C.Unknown);
        let t;
        try {
          t = JSON.parse("string" == typeof e ? e : new TextDecoder().decode(e));
        } catch (e) {
          throw n;
        }
        if ("object" != typeof t || null == t || Array.isArray(t)) throw n;
        const c = new Headers();
        if ("metadata" in t) {
          if ("object" != typeof t.metadata || null == t.metadata || Array.isArray(t.metadata)) throw n;
          for (const [e, o] of Object.entries(t.metadata)) {
            if (!Array.isArray(o) || o.some((e) => "string" != typeof e)) throw n;
            for (const n of o) c.append(e, n);
          }
        }
        return {
          metadata: c,
          error: "error" in t && null != t.error ? (0, o.Nn)(t.error, c, n) : void 0,
        };
      }
      function f(e) {
        const n = new TextEncoder();
        return {
          serialize(t) {
            try {
              const a = (function (e, n, t) {
                  const a = {};
                  void 0 !== n && ((a.error = (0, o.gO)(n, t)), (e = (0, c.Pb)(e, n.metadata)));
                  let r = !1;
                  const s = {};
                  return (
                    e.forEach((e, n) => {
                      ((r = !0), (s[n] = [e]));
                    }),
                    r && (a.metadata = s),
                    a
                  );
                })(t.metadata, t.error, e),
                r = JSON.stringify(a);
              return n.encode(r);
            } catch (e) {
              const n = e instanceof Error ? e.message : String(e);
              throw new a.T(`failed to serialize EndStreamResponse: ${n}`, r.C.Internal);
            }
          },
          parse(e) {
            try {
              return d(e);
            } catch (e) {
              const n = e instanceof Error ? e.message : String(e);
              throw new a.T(`failed to parse EndStreamResponse: ${n}`, r.C.InvalidArgument);
            }
          },
        };
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/error-json.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { Nn: () => r, O1: () => s, gO: () => d });
      var o = t(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-base64.js",
        ),
        c = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        ),
        a = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/code-string.js",
        );
      function r(e, n, t) {
        var r;
        if (
          (n && new Headers(n).forEach((e, n) => t.metadata.append(n, e)),
          "object" != typeof e || null == e || Array.isArray(e))
        )
          throw t;
        let s = t.code;
        "code" in e &&
          "string" == typeof e.code &&
          (s = null !== (r = (0, a.X)(e.code)) && void 0 !== r ? r : s);
        const d = e.message;
        if (null != d && "string" != typeof d) throw t;
        const f = new c.T(null != d ? d : "", s, n);
        if ("details" in e && Array.isArray(e.details))
          for (const n of e.details) {
            if (
              null === n ||
              "object" != typeof n ||
              Array.isArray(n) ||
              "string" != typeof n.type ||
              "string" != typeof n.value
            )
              throw t;
            try {
              f.details.push({ type: n.type, value: o.K.dec(n.value), debug: n.debug });
            } catch (e) {
              throw t;
            }
          }
        return f;
      }
      function s(e, n, t) {
        let o;
        try {
          o = JSON.parse(new TextDecoder().decode(e));
        } catch (e) {
          throw t;
        }
        return r(o, n, t);
      }
      function d(e, n) {
        const t = { code: (0, a.s)(e.code) };
        return (
          e.rawMessage.length > 0 && (t.message = e.rawMessage),
          e.details.length > 0 &&
            (t.details = e.details
              .map((e) => {
                if ("getType" in e) {
                  const t = { type: e.getType().typeName, value: e.toBinary() };
                  try {
                    t.debug = e.toJson(n);
                  } catch (e) {}
                  return t;
                }
                return e;
              })
              .map((e) => {
                var { value: n } = e,
                  t = (function (e, n) {
                    var t = {};
                    for (var o in e)
                      Object.prototype.hasOwnProperty.call(e, o) && n.indexOf(o) < 0 && (t[o] = e[o]);
                    if (null != e && "function" == typeof Object.getOwnPropertySymbols) {
                      var c = 0;
                      for (o = Object.getOwnPropertySymbols(e); c < o.length; c++)
                        n.indexOf(o[c]) < 0 &&
                          Object.prototype.propertyIsEnumerable.call(e, o[c]) &&
                          (t[o[c]] = e[o[c]]);
                    }
                    return t;
                  })(e, ["value"]);
                return Object.assign(Object.assign({}, t), { value: o.K.enc(n).replace(/=+$/, "") });
              })),
          t
        );
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/get-request.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { l: () => r });
      var o = t(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-base64.js",
        ),
        c = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/headers.js",
        ),
        a = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/version.js",
        );
      function r(e, n, t) {
        let r = `?connect=v${a.Xg}`;
        const s = e.header.get(c.Z_);
        0 === (null == s ? void 0 : s.indexOf("application/")) &&
          (r += "&encoding=" + encodeURIComponent(s.slice(12)));
        const d = e.header.get(c.kq);
        (null !== d && "identity" !== d && ((r += "&compression=" + encodeURIComponent(d)), (t = !0)),
          t && (r += "&base64=1"),
          (r +=
            "&message=" +
            (function (e, n) {
              return n
                ? o.K.enc(e).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "")
                : encodeURIComponent(new TextDecoder().decode(e));
            })(n, t)));
        const f = e.url + r,
          p = new Headers(e.header);
        return (
          [c._U, c.Z_, c.qs, c.kq, c.Eu].forEach((e) => p.delete(e)),
          Object.assign(Object.assign({}, e), {
            init: Object.assign(Object.assign({}, e.init), { method: "GET" }),
            url: f,
            header: p,
          })
        );
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/headers.js"(
      e,
      n,
      t,
    ) {
      t.d(n, {
        Eu: () => s,
        Z_: () => o,
        _U: () => p,
        dk: () => d,
        hR: () => f,
        jL: () => r,
        kq: () => a,
        qs: () => c,
        qy: () => i,
      });
      const o = "Content-Type",
        c = "Content-Length",
        a = "Content-Encoding",
        r = "Connect-Content-Encoding",
        s = "Accept-Encoding",
        d = "Connect-Accept-Encoding",
        f = "Connect-Timeout-Ms",
        p = "Connect-Protocol-Version",
        i = "User-Agent";
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/request-header.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { L: () => s, f: () => d });
      var o = t(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/service-type.js",
        ),
        c = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/headers.js",
        ),
        a = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/version.js",
        ),
        r = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/content-type.js",
        );
      function s(e, n, t, s, d) {
        const f = new Headers(null != s ? s : {});
        return (
          void 0 !== t && f.set(c.hR, `${t}`),
          f.set(c.Z_, e == o.I.Unary ? (n ? r.Vs : r.Br) : n ? r.Sg : r.yU),
          f.set(c._U, a.Xg),
          d && f.set(c.qy, "connect-es/1.6.1"),
          f
        );
      }
      function d(e, n, t, a, r, d, f) {
        const p = s(e, n, t, a, f);
        if (null != d) {
          const n = e == o.I.Unary ? c.kq : c.jL;
          p.set(n, d.name);
        }
        if (r.length > 0) {
          const n = e == o.I.Unary ? c.Eu : c.dk;
          p.set(n, r.map((e) => e.name).join(","));
        }
        return p;
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/trailer-mux.js"(
      e,
      n,
      t,
    ) {
      function o(e) {
        const n = new Headers(),
          t = new Headers();
        return (
          e.forEach((e, o) => {
            o.toLowerCase().startsWith("trailer-") ? t.append(o.substring(8), e) : n.append(o, e);
          }),
          [n, t]
        );
      }
      t.d(n, { z: () => o });
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/validate-response.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { k: () => d, q: () => f });
      var o = t(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/service-type.js",
        ),
        c = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/code.js",
        ),
        a = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        ),
        r = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/content-type.js",
        ),
        s = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/headers.js",
        );
      function d(e, n, t, d) {
        const f = d.get(s.Z_),
          p = (0, r.xk)(f);
        if (200 !== t) {
          const n = new a.T(
            `HTTP ${t}`,
            (function (e) {
              switch (e) {
                case 400:
                  return c.C.Internal;
                case 401:
                  return c.C.Unauthenticated;
                case 403:
                  return c.C.PermissionDenied;
                case 404:
                  return c.C.Unimplemented;
                case 429:
                case 502:
                case 503:
                case 504:
                  return c.C.Unavailable;
                default:
                  return c.C.Unknown;
              }
            })(t),
            d,
          );
          if (e == o.I.Unary && p && !p.binary) return { isUnaryError: !0, unaryError: n };
          throw n;
        }
        const i = n,
          l = e !== o.I.Unary;
        if ((null == p ? void 0 : p.binary) !== i || p.stream !== l)
          throw new a.T(`unsupported content type ${f}`, void 0 === p ? c.C.Unknown : c.C.Internal, d);
        return { isUnaryError: !1 };
      }
      function f(e, n, t, r, f) {
        let p;
        const i = f.get(e == o.I.Unary ? s.kq : s.jL);
        if (null != i && "identity" !== i.toLowerCase() && ((p = n.find((e) => e.name === i)), !p))
          throw new a.T(`unsupported response encoding "${i}"`, c.C.Internal, f);
        return Object.assign({ compression: p }, d(e, t, r, f));
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/version.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { Xg: () => o });
      const o = "1";
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/create-method-url.js"(
      e,
      n,
      t,
    ) {
      function o(e, n, t) {
        const o = "string" == typeof n ? n : n.typeName,
          c = "string" == typeof t ? t : t.name;
        return e.toString().replace(/\/?$/, `/${o}/${c}`);
      }
      t.d(n, { j: () => o });
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/run-call.js"(
      e,
      n,
      t,
    ) {
      function o(e, n) {
        var t;
        return null !==
          (t =
            null == n
              ? void 0
              : n
                  .concat()
                  .reverse()
                  .reduce((e, n) => n(e), e)) && void 0 !== t
          ? t
          : e;
      }
      t.d(n, { u: () => f, L: () => d });
      var c = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        ),
        a = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/signals.js",
        );
      function r(e, n) {
        return n instanceof e ? n : new e(n);
      }
      function s(e, n) {
        function t(n) {
          return !0 === n.done ? n : { done: n.done, value: r(e, n.value) };
        }
        return {
          [Symbol.asyncIterator]() {
            const e = n[Symbol.asyncIterator](),
              o = { next: () => e.next().then(t) };
            return (
              void 0 !== e.throw && (o.throw = (n) => e.throw(n).then(t)),
              void 0 !== e.return && (o.return = (n) => e.return(n).then(t)),
              o
            );
          },
        };
      }
      function d(e) {
        const n = o(e.next, e.interceptors),
          [t, c, a] = p(e);
        return n(
          Object.assign(Object.assign({}, e.req), {
            message: r(e.req.method.I, e.req.message),
            signal: t,
          }),
        ).then((e) => (a(), e), c);
      }
      function f(e) {
        const n = o(e.next, e.interceptors),
          [t, c, a] = p(e),
          r = Object.assign(Object.assign({}, e.req), {
            message: s(e.req.method.I, e.req.message),
            signal: t,
          });
        let d = !1;
        return (
          t.addEventListener("abort", function () {
            var n, t;
            const o = e.req.message[Symbol.asyncIterator]();
            (d || null === (n = o.throw) || void 0 === n || n.call(o, this.reason).catch(() => {}),
              null === (t = o.return) || void 0 === t || t.call(o).catch(() => {}));
          }),
          n(r).then(
            (e) =>
              Object.assign(Object.assign({}, e), {
                message: {
                  [Symbol.asyncIterator]() {
                    const n = e.message[Symbol.asyncIterator]();
                    return { next: () => n.next().then((e) => (1 == e.done && ((d = !0), a()), e), c) };
                  },
                },
              }),
            c,
          )
        );
      }
      function p(e) {
        const { signal: n, cleanup: t } = (0, a.p2)(e.timeoutMs),
          o = (0, a.Ch)(e.signal, n);
        return [
          o.signal,
          function (e) {
            const r = c.T.from(n.aborted ? (0, a.xz)(n) : e);
            return (o.abort(r), t(), Promise.reject(r));
          },
          function () {
            (t(), o.abort());
          },
        ];
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/serialization.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { B_: () => r, Ef: () => d, Qg: () => s });
      var o = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        ),
        c = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/code.js",
        ),
        a = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/limit-io.js",
        );
      function r(e) {
        var n;
        const t = Object.assign({}, e);
        return (
          (null !== (n = t.ignoreUnknownFields) && void 0 !== n) || (t.ignoreUnknownFields = !0),
          t
        );
      }
      function s(e, n, t, o) {
        const c = f(p(e.I, n), o),
          a = f(i(e.I, t), o),
          r = f(p(e.O, n), o),
          s = f(i(e.O, t), o);
        return { getI: (e) => (e ? c : a), getO: (e) => (e ? r : s) };
      }
      function d(e, n, t, o) {
        const c = n ? p(e.I, o) : i(e.I, t);
        return { parse: (n ? p(e.O, o) : i(e.O, t)).parse, serialize: c.serialize };
      }
      function f(e, n) {
        return {
          serialize(t) {
            const o = e.serialize(t);
            return ((0, a.Tw)(n.writeMaxBytes, o.byteLength), o);
          },
          parse: (t) => ((0, a.kk)(n.readMaxBytes, t.byteLength, !0), e.parse(t)),
        };
      }
      function p(e, n) {
        return {
          parse(t) {
            try {
              return e.fromBinary(t, n);
            } catch (e) {
              const n = e instanceof Error ? e.message : String(e);
              throw new o.T(`parse binary: ${n}`, c.C.Internal);
            }
          },
          serialize(e) {
            try {
              return e.toBinary(n);
            } catch (e) {
              const n = e instanceof Error ? e.message : String(e);
              throw new o.T(`serialize binary: ${n}`, c.C.Internal);
            }
          },
        };
      }
      function i(e, n) {
        var t, a;
        const s =
            null !== (t = null == n ? void 0 : n.textEncoder) && void 0 !== t ? t : new TextEncoder(),
          d = null !== (a = null == n ? void 0 : n.textDecoder) && void 0 !== a ? a : new TextDecoder(),
          f = r(n);
        return {
          parse(n) {
            try {
              const t = d.decode(n);
              return e.fromJsonString(t, f);
            } catch (e) {
              throw o.T.from(e, c.C.InvalidArgument);
            }
          },
          serialize(e) {
            try {
              const n = e.toJsonString(f);
              return s.encode(n);
            } catch (e) {
              throw o.T.from(e, c.C.Internal);
            }
          },
        };
      }
    },
    "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/signals.js"(
      e,
      n,
      t,
    ) {
      t.d(n, { Ch: () => a, p2: () => r, xz: () => s });
      var o = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        ),
        c = t(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/code.js",
        );
      function a(...e) {
        const n = new AbortController(),
          t = e.filter((e) => void 0 !== e).concat(n.signal);
        for (const e of t) {
          if (e.aborted) {
            o.apply(e);
            break;
          }
          e.addEventListener("abort", o);
        }
        function o() {
          n.signal.aborted || n.abort(s(this));
          for (const e of t) e.removeEventListener("abort", o);
        }
        return n;
      }
      function r(e) {
        const n = new AbortController(),
          t = () => {
            n.abort(new o.T("the operation timed out", c.C.DeadlineExceeded));
          };
        let a;
        return (
          void 0 !== e && (e <= 0 ? t() : (a = setTimeout(t, e))),
          { signal: n.signal, cleanup: () => clearTimeout(a) }
        );
      }
      function s(e) {
        if (!e.aborted) return;
        if (void 0 !== e.reason) return e.reason;
        const n = new Error("This operation was aborted");
        return ((n.name = "AbortError"), n);
      }
    },
  }));
