"use strict";
((exports.id = 918),
  (exports.ids = [918]),
  (exports.modules = {
    "../../node_modules/.pnpm/@connectrpc+connect-web@1.6.1_@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff_a766c4a98b64d8f72a497f4e000a2a46/node_modules/@connectrpc/connect-web/dist/esm/index.js"(
      e,
      n,
      o,
    ) {
      o.d(n, { createConnectTransport: () => v });
      var t = o(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/service-type.js",
        ),
        a = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/context-values.js",
        ),
        c = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/http-headers.js",
        ),
        s = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/connect-error.js",
        ),
        r = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/code.js",
        ),
        d = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/serialization.js",
        ),
        i = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/run-call.js",
        ),
        f = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/create-method-url.js",
        ),
        p = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/envelope.js",
        ),
        u = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/compression.js",
        ),
        l = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/request-header.js",
        ),
        b = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/get-request.js",
        ),
        m = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/validate-response.js",
        ),
        h = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/error-json.js",
        ),
        _ = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/trailer-mux.js",
        ),
        y = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/end-stream.js",
        ),
        g = function (e) {
          return this instanceof g ? ((this.v = e), this) : new g(e);
        };
      function v(e) {
        var n;
        !(function () {
          try {
            new Headers();
          } catch (e) {
            throw new Error(
              "connect-web requires the fetch API. Are you running on an old version of Node.js? Node.js is not supported in Connect for Web - please stay tuned for Connect for Node.",
            );
          }
        })();
        const o = null !== (n = e.useBinaryFormat) && void 0 !== n && n;
        return {
          async unary(n, s, r, p, u, y, g) {
            var v;
            const { serialize: j, parse: w } = (0, d.Ef)(s, o, e.jsonOptions, e.binaryOptions);
            return (
              (p = void 0 === p ? e.defaultTimeoutMs : p <= 0 ? void 0 : p),
              await (0, i.L)({
                interceptors: e.interceptors,
                signal: r,
                timeoutMs: p,
                req: {
                  stream: !1,
                  service: n,
                  method: s,
                  url: (0, f.j)(e.baseUrl, n, s),
                  init: {
                    method: "POST",
                    credentials: null !== (v = e.credentials) && void 0 !== v ? v : "same-origin",
                    redirect: "error",
                    mode: "cors",
                  },
                  header: (0, l.L)(s.kind, o, p, u, !1),
                  contextValues: null != g ? g : (0, a.k)(),
                  message: y,
                },
                next: async (a) => {
                  var r;
                  let i = null;
                  !0 === e.useHttpGet && s.idempotency === t.p.NoSideEffects
                    ? (a = (0, b.l)(a, j(a.message), o))
                    : (i = j(a.message));
                  const f = null !== (r = e.fetch) && void 0 !== r ? r : globalThis.fetch,
                    p = await f(
                      a.url,
                      Object.assign(Object.assign({}, a.init), {
                        headers: a.header,
                        signal: a.signal,
                        body: i,
                      }),
                    ),
                    { isUnaryError: u, unaryError: l } = (0, m.k)(s.kind, o, p.status, p.headers);
                  if (u) throw (0, h.Nn)(await p.json(), (0, c.Pb)(...(0, _.z)(p.headers)), l);
                  const [y, g] = (0, _.z)(p.headers);
                  return {
                    stream: !1,
                    service: n,
                    method: s,
                    header: y,
                    message: o
                      ? w(new Uint8Array(await p.arrayBuffer()))
                      : s.O.fromJson(await p.json(), (0, d.B_)(e.jsonOptions)),
                    trailer: g,
                  };
                },
              })
            );
          },
          async stream(n, c, b, h, _, v, j) {
            var w;
            const { serialize: O, parse: x } = (0, d.Ef)(c, o, e.jsonOptions, e.binaryOptions);
            function k(e, n, o, t) {
              return (function (e, n, o) {
                if (!Symbol.asyncIterator) throw new TypeError("Symbol.asyncIterator is not defined.");
                var t,
                  a = o.apply(e, n || []),
                  c = [];
                return (
                  (t = {}),
                  s("next"),
                  s("throw"),
                  s("return", function (e) {
                    return function (n) {
                      return Promise.resolve(n).then(e, i);
                    };
                  }),
                  (t[Symbol.asyncIterator] = function () {
                    return this;
                  }),
                  t
                );
                function s(e, n) {
                  a[e] &&
                    ((t[e] = function (n) {
                      return new Promise(function (o, t) {
                        c.push([e, n, o, t]) > 1 || r(e, n);
                      });
                    }),
                    n && (t[e] = n(t[e])));
                }
                function r(e, n) {
                  try {
                    (o = a[e](n)).value instanceof g
                      ? Promise.resolve(o.value.v).then(d, i)
                      : f(c[0][2], o);
                  } catch (e) {
                    f(c[0][3], e);
                  }
                  var o;
                }
                function d(e) {
                  r("next", e);
                }
                function i(e) {
                  r("throw", e);
                }
                function f(e, n) {
                  (e(n), c.shift(), c.length && r(c[0][0], c[0][1]));
                }
              })(this, arguments, function* () {
                const a = (0, p.V0)(e).getReader();
                let c = !1;
                for (;;) {
                  const e = yield g(a.read());
                  if (e.done) break;
                  const { flags: t, data: d } = e.value;
                  if ((t & u.y) === u.y)
                    throw new s.T(
                      "protocol error: received unsupported compressed output",
                      r.C.Internal,
                    );
                  if ((t & y.Cu) !== y.Cu) yield yield g(x(d));
                  else {
                    c = !0;
                    const e = (0, y.mo)(d);
                    if (e.error) {
                      const n = e.error;
                      throw (
                        o.forEach((e, o) => {
                          n.metadata.append(o, e);
                        }),
                        n
                      );
                    }
                    e.metadata.forEach((e, o) => n.set(o, e));
                  }
                }
                if (("throwIfAborted" in t && t.throwIfAborted(), !c)) throw "missing EndStreamResponse";
              });
            }
            async function E(e) {
              if (c.kind != t.I.ServerStreaming)
                throw "The fetch API does not support streaming request bodies";
              const n = await e[Symbol.asyncIterator]().next();
              if (1 == n.done) throw "missing request message";
              return (0, p.zK)(0, O(n.value));
            }
            return (
              (h = void 0 === h ? e.defaultTimeoutMs : h <= 0 ? void 0 : h),
              await (0, i.u)({
                interceptors: e.interceptors,
                timeoutMs: h,
                signal: b,
                req: {
                  stream: !0,
                  service: n,
                  method: c,
                  url: (0, f.j)(e.baseUrl, n, c),
                  init: {
                    method: "POST",
                    credentials: null !== (w = e.credentials) && void 0 !== w ? w : "same-origin",
                    redirect: "error",
                    mode: "cors",
                  },
                  header: (0, l.L)(c.kind, o, h, _, !1),
                  contextValues: null != j ? j : (0, a.k)(),
                  message: v,
                },
                next: async (n) => {
                  var t;
                  const a = null !== (t = e.fetch) && void 0 !== t ? t : globalThis.fetch,
                    s = await a(
                      n.url,
                      Object.assign(Object.assign({}, n.init), {
                        headers: n.header,
                        signal: n.signal,
                        body: await E(n.message),
                      }),
                    );
                  if (((0, m.k)(c.kind, o, s.status, s.headers), null === s.body))
                    throw "missing response body";
                  const r = new Headers();
                  return Object.assign(Object.assign({}, n), {
                    header: s.headers,
                    trailer: r,
                    message: k(s.body, r, s.headers, n.signal),
                  });
                },
              })
            );
          },
        };
      }
    },
  }));
