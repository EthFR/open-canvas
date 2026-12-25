"use strict";
((exports.id = 441),
  (exports.ids = [441]),
  (exports.modules = {
    "./src/agent/safe-connect-transport.ts"(e, n, o) {
      o.d(n, { createSafeConnectTransport: () => r });
      var t = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol/limit-io.js",
        ),
        s = o(
          "../../node_modules/.pnpm/@connectrpc+connect@1.6.1_patch_hash=0e16e6f01434f4a304388a8e3960d22768f821142a80afbfec_e3bba30f00e5a43b2a42a26fd541d30b/node_modules/@connectrpc/connect/dist/esm/protocol-connect/transport.js",
        ),
        c = o(
          "../../node_modules/.pnpm/@connectrpc+connect-node@1.6.1_patch_hash=14096d8d698ab76228fe9390db2573e3ca754fd3352c4_580bde3a9342f9190f825654ba942f11/node_modules/@connectrpc/connect-node/dist/esm/index.js",
        );
      function i(e) {
        const n = (0, c.Ec)(e);
        return (e) =>
          n(
            (function (e) {
              return void 0 !== e.signal ? e : { ...e, signal: new AbortController().signal };
            })(e),
          );
      }
      function r(e) {
        let n;
        if ("2" === e.httpVersion) {
          const o =
            e.sessionManager ??
            new c.gE(
              e.baseUrl,
              {
                pingIntervalMs: e.pingIntervalMs ?? 59e3,
                pingIdleConnection: e.pingIdleConnection,
                pingTimeoutMs: e.pingTimeoutMs,
                idleConnectionTimeoutMs: e.idleConnectionTimeoutMs ?? 29e3,
              },
              e.nodeOptions,
            );
          n = i({ httpVersion: "2", sessionProvider: () => o });
        } else n = i({ httpVersion: "1.1", nodeOptions: e.nodeOptions });
        return (0, s.o)({
          ...e,
          httpClient: n,
          useBinaryFormat: e.useBinaryFormat ?? !0,
          interceptors: e.interceptors ?? [],
          sendCompression: e.sendCompression ?? null,
          acceptCompression: e.acceptCompression ?? [c.JY, c.Pn],
          ...(0, t.NL)(e.readMaxBytes, e.writeMaxBytes, e.compressMinBytes),
        });
      }
    },
  }));
