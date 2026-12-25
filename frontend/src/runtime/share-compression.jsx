import encodedZstd from "../data/zstd-encoded.txt";
import workerSource from "../workers/share-compression.worker.js";
import { $5, Cjt, Djt, Tjt } from "../runtime.js";

var Ojt = encodedZstd;
var kjt;
function Ajt() {
  return kjt ??= Cjt(Djt(Ojt)), Tjt({
    wasmBinary: kjt,
    locateFile: () => ``
  });
}

function jjt() {
  kjt = void 0;
}

var Mjt = class {
  _module;
  constructor(e) {
    this._module = e;
  }
  malloc(e) {
    let t = this._module._malloc(e);
    return {
      ptr: t,
      size: e,
      dispose: () => this.free({
        ptr: t,
        size: e,
        dispose: () => {}
      })
    };
  }
  free(e) {
    this._module._free(e.ptr);
  }
  dataToHeap(e) {
    let t = this.malloc(e.byteLength);
    return this._module.HEAPU8.set(e, t.ptr), t;
  }
  heapView(e) {
    return this._module.HEAPU8.subarray(e.ptr, e.ptr + e.size);
  }
  heapToUint8Array(e) {
    return new Uint8Array([...this.heapView(e)]);
  }
  lengthBytes(e) {
    return this._module.lengthBytesUTF8(e);
  }
  stringToHeap(e) {
    let t = this.lengthBytes(e) + 1,
      n = this._module._malloc(t);
    return this._module.stringToUTF8(e, n, t), {
      ptr: n,
      size: t,
      dispose: () => this.free({
        ptr: n,
        size: t,
        dispose: () => {}
      })
    };
  }
  heapToString(e) {
    return this._module.UTF8ToString(e.ptr, e.size);
  }
  hasFilesystem() {
    let e = this._module;
    return e.FS_createPath !== void 0 && e.FS_createDataFile !== void 0 && e.FS_preloadFile !== void 0 && e.FS_unlink !== void 0;
  }
  createPath(e, t = true, n = true) {
    return this._module.FS_createPath(`/`, e, t, n);
  }
  createDataFile(e, t, n = true, r = true, i = true) {
    return this._module.FS_createDataFile(`/`, e, t, n, r, i);
  }
  preloadFile(e, t, n = true, r = true, i = false, a = true, o = false) {
    return this._module.FS_preloadFile(`/`, e, t, n, r, i, a, o);
  }
  unlink(e) {
    return this._module.FS_unlink(e);
  }
};
var AO;
var Njt = 0xffffffff;
function jO(e, t) {
  if (!Number.isInteger(e) || e < 0 || e > Njt) throw Error(`${t} length ${e} is outside the WASM32-safe range`);
}

function Pjt(e) {
  if (e.length === 0) return new Uint8Array();
  if (e.length === 1) return e[0];
  let t = 0;
  for (let n of e) t += n.length;
  let n = new Uint8Array(t),
    r = 0;
  for (let t of e) n.set(t, r), r += t.length;
  return n;
}

var Fjt = class e {
  _mainModule;
  _zstdClass;
  _zstd;
  _compressionLevel;
  _decompressFrameCompleted = false;
  _decompressRemaining = 0;
  _decompressSawInput = false;
  constructor(e) {
    this._mainModule = new Mjt(e), this._zstdClass = e.zstd, this._zstd = new this._zstdClass(), this._compressionLevel = this._zstdClass.defaultCLevel();
  }
  static load() {
    return AO ||= Ajt().then(t => new e(t)), AO;
  }
  static unload() {
    jjt(), AO?.then(e => {
      e?._zstd?.delete();
    }), AO = void 0;
  }
  copyHeap(e) {
    return this._mainModule.heapView(e).slice();
  }
  mallocChecked(e, t) {
    jO(e, t);
    let n = this._mainModule.malloc(e);
    if (!n.ptr) throw this._mainModule.free(n), Error(`Failed to allocate ${e} bytes for ${t}`);
    return n;
  }
  throwStreamError(e, t) {
    throw Error(`${e} failed: ${t.errorName || `unknown error`}`);
  }
  ensureStreamOk(e, t) {
    t.error && this.throwStreamError(e, t);
  }
  version() {
    return this._zstdClass.version();
  }
  reset() {
    let e = this._zstd.reset();
    this.ensureStreamOk(`reset`, e), this._decompressFrameCompleted = false, this._decompressRemaining = 0, this._decompressSawInput = false;
  }
  resetCompression(e) {
    e !== void 0 && (this._compressionLevel = e);
    let t = this._zstd.resetCompression(this._compressionLevel);
    this.ensureStreamOk(`resetCompression`, t);
  }
  resetDecompression() {
    let e = this._zstd.resetDecompression();
    this.ensureStreamOk(`resetDecompression`, e), this._decompressFrameCompleted = false, this._decompressRemaining = 0, this._decompressSawInput = false;
  }
  setCompressionLevel(e) {
    let t = this._zstd.setCompressionLevel(e);
    this.ensureStreamOk(`setCompressionLevel`, t), this._compressionLevel = e;
  }
  compress(e, t = this.defaultCLevel()) {
    jO(e.length, `compress input`);
    let n = this._mainModule.dataToHeap(e);
    try {
      if (!n.ptr && e.length > 0) throw Error(`Failed to allocate compress input buffer`);
      let r = this._zstdClass.compressBound(e.length),
        i = this.mallocChecked(r, `compress output`);
      try {
        if (i.size = this._zstdClass.compress(i.ptr, r, n.ptr, n.size, t), this._zstdClass.isError(i.size)) throw Error(`compress failed: ${this._zstdClass.getErrorName(i.size)}`);
        return this.copyHeap(i);
      } finally {
        this._mainModule.free(i);
      }
    } finally {
      this._mainModule.free(n);
    }
  }
  compressChunk(e) {
    if (jO(e.length, `compressChunk input`), e.length === 0) return new Uint8Array();
    let t = this._mainModule.dataToHeap(e);
    try {
      if (!t.ptr) throw Error(`Failed to allocate compressChunk input buffer`);
      let n = this._zstdClass.CStreamOutSize(),
        r = [],
        i = 0;
      for (; i < e.length;) {
        let a = this.mallocChecked(n, `compressChunk output`);
        try {
          let o = this._zstd.compressChunk(a.ptr, n, t.ptr + i, e.length - i);
          if (this.ensureStreamOk(`compressChunk`, o), o.consumed === 0 && o.produced === 0) throw Error(`compressChunk failed: no progress while consuming input`);
          i += o.consumed, o.produced > 0 && (a.size = o.produced, r.push(this.copyHeap(a)));
        } finally {
          this._mainModule.free(a);
        }
      }
      return Pjt(r);
    } finally {
      this._mainModule.free(t);
    }
  }
  compressEnd() {
    let e = this._zstdClass.CStreamOutSize(),
      t = [],
      n = 1;
    for (; n !== 0;) {
      let r = this.mallocChecked(e, `compressEnd output`);
      try {
        let i = this._zstd.compressEnd(r.ptr, e);
        if (this.ensureStreamOk(`compressEnd`, i), i.produced === 0 && i.remaining !== 0) throw Error(`compressEnd failed: no progress while finishing stream`);
        n = i.remaining, i.produced > 0 && (r.size = i.produced, t.push(this.copyHeap(r)));
      } finally {
        this._mainModule.free(r);
      }
    }
    return Pjt(t);
  }
  frameContentSize(e) {
    return this._zstdClass.getFrameContentSize(e.ptr, e.size);
  }
  decompress(e) {
    jO(e.length, `decompress input`);
    let t = this._mainModule.dataToHeap(e);
    try {
      if (!t.ptr && e.length > 0) throw Error(`Failed to allocate decompress input buffer`);
      let n = this.frameContentSize(t);
      if (n.error) throw Error(`Failed to get frame content size: ${n.errorName}`);
      let r = n.known;
      if (r) {
        let e = this._zstdClass.findFrameCompressedSize(t.ptr, t.size);
        if (this._zstdClass.isError(e)) throw Error(`Failed to find frame compressed size: ${this._zstdClass.getErrorName(e)}`);
        e < t.size && (r = false);
      }
      if (r) {
        let e = this.mallocChecked(n.size, `decompress output`);
        try {
          if (e.size = this._zstdClass.decompress(e.ptr, n.size, t.ptr, t.size), this._zstdClass.isError(e.size)) throw Error(`decompress failed: ${this._zstdClass.getErrorName(e.size)}`);
          return this.copyHeap(e);
        } finally {
          this._mainModule.free(e);
        }
      }
    } finally {
      this._mainModule.free(t);
    }
    return this.decompressViaStreaming(e);
  }
  decompressViaStreaming(e) {
    this.resetDecompression();
    let t = this.decompressChunk(e);
    return this.decompressEnd(), t;
  }
  decompressChunk(e) {
    if (jO(e.length, `decompressChunk input`), e.length === 0) return new Uint8Array();
    this._decompressSawInput = true;
    let t = this._mainModule.dataToHeap(e);
    try {
      if (!t.ptr) throw Error(`Failed to allocate decompressChunk input buffer`);
      let n = this._zstdClass.DStreamOutSize(),
        r = [],
        i = 0,
        a = false;
      for (; i < e.length || a;) {
        let o = this.mallocChecked(n, `decompressChunk output`);
        try {
          let s = i < e.length ? e.length - i : 0,
            c = s > 0 ? t.ptr + i : 0,
            l = this._zstd.decompressChunk(o.ptr, n, c, s);
          if (this.ensureStreamOk(`decompressChunk`, l), l.consumed === 0 && l.produced === 0) {
            if (s === 0) {
              l.remaining > 0 && (this._decompressRemaining = l.remaining);
              break;
            }
            throw Error(`decompressChunk failed: no progress while consuming input`);
          }
          i += l.consumed, a = l.produced === n && l.remaining !== 0, l.produced > 0 && (o.size = l.produced, r.push(this.copyHeap(o))), l.remaining === 0 ? (this._decompressFrameCompleted = true, this._decompressRemaining = 0) : this._decompressRemaining = l.remaining;
        } finally {
          this._mainModule.free(o);
        }
      }
      return Pjt(r);
    } finally {
      this._mainModule.free(t);
    }
  }
  decompressEnd() {
    if (!this._decompressSawInput) throw Error(`decompressEnd failed: empty compressed input is not a completed frame`);
    if (!this._decompressFrameCompleted || this._decompressRemaining !== 0) throw Error(`decompressEnd failed: truncated Zstandard input`);
  }
  defaultCLevel() {
    return this._zstdClass.defaultCLevel();
  }
  minCLevel() {
    return this._zstdClass.minCLevel();
  }
  maxCLevel() {
    return this._zstdClass.maxCLevel();
  }
};
var Ijt = function (e) {
  return e[e.Compress = 0] = `Compress`, e;
}({});
var Ljt;
function Rjt() {
  return Ljt ??= Fjt.load(), Ljt;
}

async function zjt(e) {
  let t = (await Rjt()).compress(new Uint8Array(e.bytes)),
    n = new Uint8Array(t.byteLength);
  return n.set(t), {
    bytes: n.buffer
  };
}

var Bjt = $5({
  name: `share-pen-compress`,
  handlers: {
    0: {
      run: zjt,
      transferParams: e => [e.bytes],
      transferResult: e => [e.bytes]
    }
  }
}, workerSource);

export { Bjt, Ijt };
