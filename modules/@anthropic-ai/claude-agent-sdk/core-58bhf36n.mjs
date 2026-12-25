// (c) Anthropic PBC. All rights reserved. Use is subject to the Legal Agreements outlined here: https://code.claude.com/docs/en/legal-and-compliance.

// Version: 0.3.354

//! symbol-dispose-prelude: defines Symbol.dispose and Symbol.asyncDispose if missing, for this bundle's `using`.
if (typeof Symbol.dispose !== "symbol") {
  try {
    Symbol.dispose = Symbol.for("Symbol.dispose");
  } catch {}
}
if (typeof Symbol.asyncDispose !== "symbol") {
  try {
    Symbol.asyncDispose = Symbol.for("Symbol.asyncDispose");
  } catch {}
}
import { u, o, y, ae, os, i, h, a, t } from "./core-8et0tpj6.mjs";
import { readdir as ie, readFile as D } from "fs/promises";
import { release as R } from "os";
import { homedir as L } from "os";
import { join as c } from "path";
var f = L();
function d(e) {
  if (typeof e !== "string") throw TypeError("Expected a string");
  if (/[/\\\0]/.test(e)) throw Error("Expected a folder name");
  let { env: r, platform: s } = process,
    n = `${e}-nodejs`;
  return {
    cache:
      s === "darwin"
        ? c(f, "Library", "Caches", n)
        : s === "win32"
          ? c(r.LOCALAPPDATA || c(f, "AppData", "Local"), n, "Cache")
          : c(r.XDG_CACHE_HOME || c(f, ".cache"), n),
  };
}
var U = d("claude-cli");
h();
i();
h();
var jo = new Set(["CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC", "DISABLE_TELEMETRY", "DO_NOT_TRACK"]);
function _() {
  if (process.env.CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC) return "essential-traffic";
  if (process.env.DISABLE_TELEMETRY) return "no-telemetry";
  if (u(process.env.DO_NOT_TRACK)) return "no-telemetry";
  return "default";
}
function Go(e) {
  return Boolean(e.CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC || e.DISABLE_TELEMETRY || u(e.DO_NOT_TRACK));
}
function m() {
  return _() === "essential-traffic";
}
var P = 100,
  x = 1000;
class E {
  recentErrors = [];
  queue = [];
  droppedBeforeSink = 0;
  sink = null;
  hardFailMode = void 0;
  maxRememberedChars = void 0;
  remember(e) {
    if (this.recentErrors.length >= P) this.recentErrors.shift();
    let r = this.maxRememberedChars;
    this.recentErrors.push(
      r === void 0 || e.error.length <= r
        ? e
        : {
            ...e,
            error: `error text not remembered: it has ${e.error.length} characters, over this process's fixed limit of ${r} per error`,
          },
    );
  }
  dispatch(e) {
    if (this.sink === null) {
      if (this.queue.length >= x) {
        this.droppedBeforeSink++;
        return;
      }
      this.queue.push(e);
      return;
    }
    switch (e.type) {
      case "error":
        this.sink.logError(e.error);
        break;
      case "mcpError":
        this.sink.logMCPError(e.serverName, e.error, e.logEvent);
        break;
      case "mcpDebug":
        this.sink.logMCPDebug(e.serverName, e.message, e.logEvent);
        break;
    }
  }
  attachSink(e) {
    if (this.sink !== null) return;
    this.sink = e;
    let r = this.queue;
    this.queue = [];
    for (let s of r) this.dispatch(s);
  }
  isHardFailMode() {
    return ((this.hardFailMode ??= process.argv.includes("--hard-fail")), this.hardFailMode);
  }
  reset() {
    ((this.recentErrors = []),
      (this.queue = []),
      (this.droppedBeforeSink = 0),
      (this.sink = null),
      (this.hardFailMode = void 0),
      (this.maxRememberedChars = void 0));
  }
}
var g = new E();
function nt(e) {
  let r = ae(e);
  try {
    if (
      u(process.env.CLAUDE_CODE_USE_BEDROCK) ||
      u(process.env.CLAUDE_CODE_USE_VERTEX) ||
      u(process.env.CLAUDE_CODE_USE_FOUNDRY) ||
      u(process.env.CLAUDE_CODE_USE_ANTHROPIC_AWS) ||
      u(process.env.CLAUDE_CODE_USE_ANTHROPIC_GOOGLE_CLOUD) ||
      u(process.env.CLAUDE_CODE_USE_MANTLE) ||
      process.env.DISABLE_ERROR_REPORTING ||
      m()
    )
      return;
    let n = { error: os(r), timestamp: new Date().toISOString() };
    (g.remember(n), g.dispatch({ type: "error", error: r }));
  } catch {}
}
y();
var A = o({ value: !1 }, (e) => {
  e.value = !1;
});
function S() {
  return A.value;
}
function Zn() {
  if (S()) return;
  try {
    return a().readFileSync("/proc/version", { encoding: "utf8" }).toLowerCase();
  } catch {
    return;
  }
}
function Ut(e) {
  return e.includes("microsoft") || e.includes("wsl");
}
class v {
  sources;
  primedProcVersion;
  fallbackProcVersion;
  fallbackProcVersionRead = !1;
  platform;
  wslVersion = null;
  macOSMajorVersion = null;
  linuxDistroInfo;
  constructor(e) {
    this.sources = e;
  }
  kernelString() {
    if (this.primedProcVersion !== void 0) return this.primedProcVersion;
    if (!this.fallbackProcVersionRead)
      ((this.fallbackProcVersion = this.sources.readProcVersionSync()),
        (this.fallbackProcVersionRead = !0));
    return this.fallbackProcVersion;
  }
  getPlatform() {
    if (this.platform !== void 0) return this.platform;
    try {
      if (this.sources.platform === "darwin") this.platform = "macos";
      else if (this.sources.platform === "win32") this.platform = "windows";
      else if (this.sources.platform === "linux")
        if (this.sources.env.WSL_DISTRO_NAME || this.sources.env.WSL_INTEROP) this.platform = "wsl";
        else {
          let e = this.kernelString();
          this.platform = e !== void 0 && Ut(e) ? "wsl" : "linux";
        }
      else this.platform = "unknown";
    } catch (e) {
      (nt(e), (this.platform = "unknown"));
    }
    return this.platform;
  }
  getWslVersion() {
    if (this.wslVersion !== null) return this.wslVersion;
    if (this.sources.platform !== "linux") {
      this.wslVersion = void 0;
      return;
    }
    let e = this.kernelString();
    if (e === void 0) {
      this.wslVersion = void 0;
      return;
    }
    let r = e.match(/wsl(\d+)/);
    if (r && r[1]) this.wslVersion = r[1];
    else if (e.includes("microsoft")) this.wslVersion = "1";
    else this.wslVersion = void 0;
    return this.wslVersion;
  }
  getMacOSMajorVersion() {
    if (this.macOSMajorVersion !== null) return this.macOSMajorVersion;
    if (this.sources.platform !== "darwin") {
      this.macOSMajorVersion = void 0;
      return;
    }
    let e = this.sources.osRelease().match(/^(\d+)\./);
    if (!e || !e[1]) {
      this.macOSMajorVersion = void 0;
      return;
    }
    let r = parseInt(e[1], 10);
    return ((this.macOSMajorVersion = r <= 24 ? r - 9 : Math.max(r, 26)), this.macOSMajorVersion);
  }
  getLinuxDistroInfo() {
    return (this.linuxDistroInfo ??= this.readLinuxDistroInfo());
  }
  async readLinuxDistroInfo() {
    if (this.sources.platform !== "linux") return;
    let e = { linuxKernel: this.sources.osRelease() };
    try {
      let r = await this.sources.readOsRelease();
      for (let s of r.split(`
`)) {
        let n = s.match(/^(ID|VERSION_ID)=(.*)$/);
        if (n && n[1] && n[2]) {
          let p = n[2].replace(/^"|"$/g, "");
          if (n[1] === "ID") e.linuxDistroId = p;
          else e.linuxDistroVersion = p;
        }
      }
    } catch {}
    return e;
  }
  async prime() {
    if (this.primedProcVersion !== void 0 || this.sources.platform !== "linux") return;
    try {
      let e = await this.sources.readProcVersion();
      this.primedProcVersion = e.toLowerCase();
    } catch (e) {
      t(`Failed to read /proc/version for WSL detection: ${e}`, { level: "error" });
      return;
    }
    ((this.platform = void 0), (this.wslVersion = null));
  }
}
var O;
function I() {
  return (O ??= new v({
    platform: process.platform,
    env: process.env,
    readProcVersionSync: Zn,
    readProcVersion: () => D("/proc/version", { encoding: "utf8" }),
    osRelease: R,
    readOsRelease: () => D("/etc/os-release", "utf8"),
  }));
}
function l() {
  return I().getPlatform();
}
export { jo, Go, nt, Zn, Ut, l };
