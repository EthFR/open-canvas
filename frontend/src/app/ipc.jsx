import { Ga, Ha, Logger, platform } from "../runtime.js";

var ipcBrowserLogger = new Logger(`editor:ipc-browser`);
var IBt = class extends Ga {
  constructor(arg1, arg2, arg3) {
    super(arg1, arg2);
    this.disposeBrowserHost = arg3;
  }
  dispose() {
    super.dispose();
    this.disposeBrowserHost();
  }
};
var LBt = class extends Ga {
  constructor() {
    let value,
      value2,
      handleAction = (arg1) => (
        (value = arg1),
        () => {
          value === arg1 && (value = void 0);
        }
      ),
      handleAction2 = (arg1) =>
        value2 == null
          ? Ha.Unreachable
          : (queueMicrotask(() => {
              value2?.(arg1);
            }),
            Ha.Sent),
      handleAction3 = (arg1) => (
        (value2 = arg1),
        () => {
          value2 === arg1 && (value2 = void 0);
        }
      ),
      handleAction4 = (arg1) =>
        value == null
          ? Ha.Unreachable
          : (queueMicrotask(() => {
              value?.(arg1);
            }),
            Ha.Sent);
    super(handleAction, handleAction2);
    this.clientIPC = new IBt(handleAction3, handleAction4, () => this.disposeBrowserHost());
    ipcBrowserLogger.info(`[BrowserIPCHost] Initialized in-process IPC`);
  }
  getClientIPC() {
    return this.clientIPC;
  }
  dispose() {
    this.clientIPC.dispose();
    super.dispose();
  }
  disposeBrowserHost() {
    super.dispose();
  }
};
var ipcWebviewLogger = new Logger(`editor:ipc-webview`);
function zBt() {
  let value = null,
    value2 = null;
  if (platform.isBrowser) {
    let value3 = new LBt();
    return {
      client: value3.getClientIPC(),
      host: value3,
    };
  }
  if (window.vscodeapi) {
    let vscodeapi = window.vscodeapi;
    value = (arg1) => {
      let handleAction = (arg12) => {
        if (arg12.data && typeof arg12.data == `object`) {
          let data = arg12.data;
          data.id && data.type && data.method && arg1(data);
        }
      };
      window.addEventListener(`message`, handleAction);
      return () => window.removeEventListener(`message`, handleAction);
    };
    value2 = (arg1) => (vscodeapi.postMessage(arg1), Ha.Sent);
  } else
    window.electronAPI &&
      (ipcWebviewLogger.debug(`createIPC() using Electron API`),
      (value = (arg1) => {
        ipcWebviewLogger.debug(`setting up onMessage callback`);
        window.electronAPI?.onMessageReceived(arg1);
      }),
      (value2 = (arg1) => (
        ipcWebviewLogger.debug(`sending message:`, arg1.id),
        window.electronAPI?.sendMessage(arg1),
        Ha.Sent
      )));
  if (!value || !value2) throw Error(`Could not create IPCHost`);
  return {
    client: new Ga(value, value2),
    host: null,
  };
}

var ipcSingletonLogger = new Logger(`editor:ipc-singleton`);
var IpcSingleton = class value {
  constructor() {
    ipcSingletonLogger.info(`[IPCSingleton] constructor`);
    let { client, host } = zBt();
    this.ipc = client;
    this.hostIPC = host;
  }
  static getInstance() {
    value.instance ||= new value();
    return value.instance;
  }
  getIPC() {
    return this.ipc;
  }
  getHostIPC() {
    return this.hostIPC;
  }
}.getInstance();
function VBt(arg1) {
  return arg1.trim().toLowerCase();
}

export { IpcSingleton, VBt };
