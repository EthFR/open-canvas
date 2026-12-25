(function () {
  try {
    var e =
      typeof window < `u`
        ? window
        : typeof global < `u`
          ? global
          : typeof globalThis < `u`
            ? globalThis
            : typeof self < `u`
              ? self
              : {};
    e.SENTRY_RELEASE = { id: `desktop@2.0.6` };
    var t = new e.Error().stack;
    t &&
      ((e._sentryDebugIds = e._sentryDebugIds || {}),
      (e._sentryDebugIds[t] = `24a74979-c2b4-4e33-94c3-73e312e9bc6f`),
      (e._sentryDebugIdIdentifier = `sentry-dbid-24a74979-c2b4-4e33-94c3-73e312e9bc6f`));
  } catch {}
})();
import {
  a as e,
  c as t,
  d as n,
  i as r,
  l as i,
  n as a,
  o,
  s,
  t as c,
  u as l,
} from "./chunk-V2S4ZYJR.js";
var u = class extends a {
    async evalCodeAsync(e, t = `eval.js`, n) {
      let r = +(n === void 0),
        i = l(n),
        a = 0;
      try {
        a = await this.memory
          .newHeapCharPointer(e)
          .consume((e) =>
            this.ffi.QTS_Eval_MaybeAsync(this.ctx.value, e.value.ptr, e.value.strlen, t, r, i),
          );
      } catch (e) {
        throw (this.runtime.debugLog(`QTS_Eval_MaybeAsync threw`, e), e);
      }
      let o = this.ffi.QTS_ResolveException(this.ctx.value, a);
      return o
        ? (this.ffi.QTS_FreeValuePointer(this.ctx.value, a), this.fail(this.memory.heapValueHandle(o)))
        : this.success(this.memory.heapValueHandle(a));
    }
    newAsyncifiedFunction(e, t) {
      return this.newFunction(e, t);
    }
  },
  d = class extends e {
    constructor(e) {
      super(e);
    }
    newContext(e = {}) {
      let t = n(e.intrinsics),
        r = new c(this.ffi.QTS_NewContext(this.rt.value, t), void 0, (e) => {
          (this.contextMap.delete(e), this.callbacks.deleteContext(e), this.ffi.QTS_FreeContext(e));
        }),
        i = new u({
          module: this.module,
          ctx: r,
          ffi: this.ffi,
          rt: this.rt,
          ownedLifetimes: [],
          runtime: this,
          callbacks: this.callbacks,
        });
      return (this.contextMap.set(r.value, i), i);
    }
    setModuleLoader(e, t) {
      super.setModuleLoader(e, t);
    }
    setMaxStackSize(e) {
      return super.setMaxStackSize(e);
    }
  },
  f = class extends o {
    constructor(e, t) {
      (super(e, t), (this.ffi = t), (this.module = e));
    }
    newRuntime(e = {}) {
      let n = new c(this.ffi.QTS_NewRuntime(), void 0, (e) => {
          (this.callbacks.deleteRuntime(e), this.ffi.QTS_FreeRuntime(e));
        }),
        r = new d({ module: this.module, ffi: this.ffi, rt: n, callbacks: this.callbacks });
      return (t(r, e), e.moduleLoader && r.setModuleLoader(e.moduleLoader), r);
    }
    newContext(e = {}) {
      let t = this.newRuntime(),
        n = e.ownedLifetimes ? e.ownedLifetimes.concat([t]) : [t],
        r = t.newContext({ ...e, ownedLifetimes: n });
      return ((t.context = r), r);
    }
    evalCode() {
      throw new r(`QuickJSWASMModuleAsyncify.evalCode: use evalCodeAsync instead`);
    }
    evalCodeAsync(e, t) {
      return s.withScopeAsync(async (n) => {
        let r = n.manage(this.newContext());
        i(r.runtime, t);
        let a = await r.evalCodeAsync(e, `eval.js`);
        if ((t.memoryLimitBytes !== void 0 && r.runtime.setMemoryLimit(-1), a.error))
          throw r.dump(n.manage(a.error));
        return r.dump(n.manage(a.value));
      });
    }
  };
export { f as QuickJSAsyncWASMModule };
