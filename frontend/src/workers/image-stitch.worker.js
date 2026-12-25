(() => {
  function T(e) {
    return e instanceof Error ? e.message : String(e);
  }
  function h(e, t) {
    let n = t;
    e.onmessage = (o) => {
      let s = o.data,
        r = n[s.method];
      if (r == null) {
        let a = { id: s.id, result: void 0, error: `Unknown worker method ${s.method}` };
        e.postMessage(a, []);
        return;
      }
      r.run(s.params).then(
        (a) => {
          let p = { id: s.id, result: a };
          e.postMessage(p, r.transferResult(a));
        },
        (a) => {
          let p = { id: s.id, result: void 0, error: T(a) };
          e.postMessage(p, []);
        },
      );
    };
  }
  var u = new Uint8Array(65536);
  for (let e = 1; e < 256; e++)
    for (let t = 0; t < 256; t++) u[(e << 8) | t] = Math.min(255, Math.round((t * 255) / e));
  var m = 16384,
    d = new Map();
  async function A(e) {
    let t = d.get(e.id);
    if (!t) return;
    let n = Math.min(e.width / e.rect.width, m / t.width, m / t.height);
    if (
      !t.context &&
      ((t.canvas = new OffscreenCanvas(
        Math.max(1, Math.round(t.width * n)),
        Math.max(1, Math.round(t.height * n)),
      )),
      (t.context = t.canvas.getContext("2d") ?? void 0),
      !t.context)
    )
      return;
    let o = new Uint32Array(e.pixels);
    for (let c = 0; c < o.length; c++) {
      let i = o[c],
        f = i >>> 24;
      if (f === 0 || f === 255) o[c] = (i & 4278255360) | ((i & 16711680) >>> 16) | ((i & 255) << 16);
      else {
        let l = f << 8,
          g = u[l | ((i >>> 16) & 255)],
          R = u[l | ((i >>> 8) & 255)],
          M = u[l | (i & 255)];
        o[c] = ((f << 24) | (M << 16) | (R << 8) | g) >>> 0;
      }
    }
    let s = await createImageBitmap(
        new ImageData(new Uint8ClampedArray(e.pixels), e.width, e.height, { colorSpace: e.colorSpace }),
      ),
      { rect: r } = e,
      a = Math.round(r.x * n),
      p = Math.round(r.y * n);
    try {
      t.context.drawImage(
        s,
        a,
        p,
        Math.round((r.x + r.width) * n) - a,
        Math.round((r.y + r.height) * n) - p,
      );
    } finally {
      s.close();
    }
  }
  async function b(e) {
    let t = d.get(e);
    return (
      d.delete(e),
      !t?.canvas || !t.context
        ? null
        : ((t.context.globalCompositeOperation = "destination-over"),
          (t.context.fillStyle = "#ffffff"),
          t.context.fillRect(0, 0, t.canvas.width, t.canvas.height),
          {
            bytes: await (
              await t.canvas.convertToBlob({ type: "image/jpeg", quality: 0.85 })
            ).arrayBuffer(),
          })
    );
  }
  var x = {
    name: "image-stitch",
    handlers: {
      0: {
        run: async ({ id: e, width: t, height: n }) => {
          d.set(e, { width: t, height: n });
        },
        transferParams: () => [],
        transferResult: () => [],
      },
      1: {
        run: async (e) => {
          await A(e);
        },
        transferParams: (e) => [e.pixels],
        transferResult: () => [],
      },
      2: {
        run: ({ id: e }) => b(e),
        transferParams: () => [],
        transferResult: (e) => (e ? [e.bytes] : []),
      },
      3: {
        run: async ({ id: e }) => {
          d.delete(e);
        },
        transferParams: () => [],
        transferResult: () => [],
      },
    },
  };
  h(globalThis, x.handlers);
})();
