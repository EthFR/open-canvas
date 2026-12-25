(() => {
  function b(e) {
    return e instanceof Error ? e.message : String(e);
  }
  function f(e, t) {
    let n = t;
    e.onmessage = (s) => {
      let r = s.data,
        i = n[r.method];
      if (i == null) {
        let a = { id: r.id, result: void 0, error: `Unknown worker method ${r.method}` };
        e.postMessage(a, []);
        return;
      }
      i.run(r.params).then(
        (a) => {
          let o = { id: r.id, result: a };
          e.postMessage(o, i.transferResult(a));
        },
        (a) => {
          let o = { id: r.id, result: void 0, error: b(a) };
          e.postMessage(o, []);
        },
      );
    };
  }
  var d = new Uint8Array(65536);
  for (let e = 1; e < 256; e++)
    for (let t = 0; t < 256; t++) d[(e << 8) | t] = Math.min(255, Math.round((t * 255) / e));
  var x = 512,
    p = { premultiplyAlpha: "premultiply", colorSpaceConversion: "default" };
  function u(e, t, n, s) {
    let r = Math.max(e, t),
      a = Math.min(Math.max(r, n), s) / r;
    return { width: Math.max(1, Math.round(e * a)), height: Math.max(1, Math.round(t * a)) };
  }
  function R(e, t) {
    let n = Math.max(e, t);
    for (; n > x; ) n /= 2;
    return n;
  }
  function T(e) {
    (e.base != null && (e.base.close(), (e.base = void 0)),
      e.detail != null && (e.detail.close(), (e.detail = void 0)));
  }
  async function h(e, t) {
    return t.width === e.width && t.height === e.height
      ? e
      : createImageBitmap(e, {
          ...p,
          resizeWidth: t.width,
          resizeHeight: t.height,
          resizeQuality: "high",
        });
  }
  async function M(e) {
    let t =
        e.format.type === "raw"
          ? await I(e.bytes, e.format)
          : await createImageBitmap(new Blob([e.bytes]), p),
      n = { width: t.width, height: t.height },
      s = Math.max(t.width, t.height),
      r = R(t.width, t.height),
      i = Math.min(s, e.detailMaxDimension),
      a = !e.wantBase || (i > r && e.requestedDimension > r),
      o = t;
    try {
      (a &&
        ((n.detail = await h(t, u(t.width, t.height, 0, i))),
        n.detail !== t && (t.close(), (o = n.detail))),
        e.wantBase &&
          ((n.base = await h(o, u(o.width, o.height, 0, r))),
          n.base === n.detail && (n.detail = void 0)));
    } catch (c) {
      let m = n.base,
        l = n.detail;
      throw (T(n), o !== m && o !== l && o.close(), c);
    }
    return (o !== n.base && o !== n.detail && o.close(), n);
  }
  function y(e) {
    switch (e) {
      case 0:
        return "image/png";
      case 1:
        return "image/jpeg";
      case 2:
        return "image/webp";
      default: {
        let t = e;
        throw new Error(`Unsupported transcode format ${t}`);
      }
    }
  }
  async function A(e) {
    let t = await createImageBitmap(new Blob([e.bytes]), p),
      n = u(t.width, t.height, e.minDimension, e.maxDimension),
      s = t;
    try {
      ((s = await h(t, n)), s !== t && t.close());
      let r = new OffscreenCanvas(n.width, n.height),
        i = r.getContext("2d");
      if (i == null) throw new Error("Failed to create a 2d context for the resized image");
      i.drawImage(s, 0, 0);
      let a;
      return (
        e.quality != null && (a = e.quality / 100),
        {
          bytes: await (await r.convertToBlob({ type: y(e.format), quality: a })).arrayBuffer(),
          width: n.width,
          height: n.height,
        }
      );
    } finally {
      s.close();
    }
  }
  async function I(e, t) {
    switch (t.pixelFormat) {
      case 0: {
        let r = new Uint32Array(e);
        for (let i = 0; i < r.length; i++) {
          let a = r[i],
            o = a >>> 24;
          if (o === 0 || o === 255)
            r[i] = (a & 4278255360) | ((a & 16711680) >>> 16) | ((a & 255) << 16);
          else {
            let c = o << 8,
              m = d[c | ((a >>> 16) & 255)],
              l = d[c | ((a >>> 8) & 255)],
              w = d[c | (a & 255)];
            r[i] = ((o << 24) | (w << 16) | (l << 8) | m) >>> 0;
          }
        }
        break;
      }
      default: {
        let r = t.pixelFormat;
        throw new Error(`Unsupported pixel format: ${r}`);
      }
    }
    let n = new OffscreenCanvas(t.width, t.height),
      s = n.getContext("2d", { colorSpace: t.colorSpace });
    if (!s) throw new Error("Failed to create 2d context for raw bitmap");
    return (
      s.putImageData(
        new ImageData(new Uint8ClampedArray(e), t.width, t.height, { colorSpace: t.colorSpace }),
        0,
        0,
      ),
      createImageBitmap(n, p)
    );
  }
  var g = {
    name: "image-decode",
    handlers: {
      0: {
        run: M,
        transferParams: (e) => [e.bytes],
        transferResult: (e) => {
          let t = [];
          return (e.base != null && t.push(e.base), e.detail != null && t.push(e.detail), t);
        },
      },
      1: { run: A, transferParams: (e) => [e.bytes], transferResult: (e) => [e.bytes] },
    },
  };
  f(globalThis, g.handlers);
})();
