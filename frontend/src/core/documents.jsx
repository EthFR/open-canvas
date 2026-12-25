import { Dr, Er, Fi, Logger, zi } from "../runtime.js";

new Logger(`share-pen-bytes`);
var ta = `application/zstd`;
var na = class {
  buckets = [];
  concurrency;
  running = 0;
  pendingCount = 0;
  idleWaiters = [];
  constructor(value = 1) {
    this.concurrency = value;
  }
  add(arg1, arg2) {
    if (!Number.isInteger(arg1) || arg1 < 0) throw Error(`Task priority must be a non-negative integer`);
    let value = this.buckets[arg1];
    value ?? ((value = []), (this.buckets[arg1] = value));
    return new Promise((arg12, arg22) => {
      value.push({
        run: async () => {
          try {
            arg12(await arg2());
          } catch (error) {
            arg22(error);
          }
        },
      });
      this.pendingCount++;
      queueMicrotask(() => {
        this.drain();
      });
    });
  }
  waitUntilIdle() {
    return this.running === 0 && this.pendingCount === 0
      ? Promise.resolve()
      : new Promise((arg1) => {
          this.idleWaiters.push(arg1);
        });
  }
  drain() {
    for (; this.running < this.concurrency; ) {
      let value;
      for (let number = 0; number < this.buckets.length; number++) {
        let value2 = this.buckets[number];
        if (value2 != null && value2.length > 0) {
          value = value2.shift();
          break;
        }
      }
      if (value == null) break;
      this.pendingCount--;
      this.running++;
      value.run().then(() => {
        this.running--;
        this.drain();
      });
    }
    if (this.running === 0 && this.pendingCount === 0) {
      let idleWaiters = this.idleWaiters;
      this.idleWaiters = [];
      for (let value of idleWaiters) value();
    }
  }
};
var ra = 0x6400000;
var ia = (function (arg1) {
  arg1[(arg1.None = 0)] = `None`;
  arg1[(arg1.Snapshot = 1)] = `Snapshot`;
  arg1[(arg1.Artwork = 2)] = `Artwork`;
  return arg1;
})({});
var aa = (function (arg1) {
  arg1[(arg1.FromRecents = 0)] = `FromRecents`;
  arg1[(arg1.Delete = 1)] = `Delete`;
  return arg1;
})({});
var oa = (function (arg1) {
  arg1[(arg1.NewFile = 0)] = `NewFile`;
  arg1[(arg1.Document = 1)] = `Document`;
  arg1[(arg1.OpenDialog = 2)] = `OpenDialog`;
  arg1[(arg1.Chat = 3)] = `Chat`;
  arg1[(arg1.NewCloudFile = 4)] = `NewCloudFile`;
  return arg1;
})({});
var sa = (function (arg1) {
  arg1[(arg1.Share = 0)] = `Share`;
  arg1[(arg1.Goodies = 1)] = `Goodies`;
  arg1[(arg1.Settings = 2)] = `Settings`;
  arg1[(arg1.Account = 3)] = `Account`;
  arg1[(arg1.Present = 4)] = `Present`;
  arg1[(arg1.BrowserView = 5)] = `BrowserView`;
  arg1[(arg1.SignIn = 6)] = `SignIn`;
  arg1[(arg1.WorkspaceMenu = 7)] = `WorkspaceMenu`;
  arg1[(arg1.Rename = 8)] = `Rename`;
  arg1[(arg1.AddToIDE = 9)] = `AddToIDE`;
  arg1[(arg1.ToggleSidebar = 10)] = `ToggleSidebar`;
  return arg1;
})({});
var ca = (function (arg1) {
  arg1[(arg1.Hidden = 0)] = `Hidden`;
  arg1[(arg1.Idle = 1)] = `Idle`;
  arg1[(arg1.Uploading = 2)] = `Uploading`;
  arg1[(arg1.Failed = 3)] = `Failed`;
  return arg1;
})({});
var la = (function (arg1) {
  arg1[(arg1.None = 0)] = `None`;
  arg1[(arg1.Dialog = 1)] = `Dialog`;
  arg1[(arg1.SignIn = 2)] = `SignIn`;
  arg1[(arg1.Hidden = 3)] = `Hidden`;
  return arg1;
})({});
var ua = {
  3: {
    cause: `The disk is full.`,
    advice: `Free up space and try again.`,
  },
  4: {
    cause: `You don't have permission to save here.`,
    advice: `Use File > Save As to pick another location.`,
  },
  5: {
    cause: `This disk is read only.`,
    advice: `Use File > Save As to pick another location.`,
  },
  6: {
    cause: `This folder no longer exists.`,
    advice: `Use File > Save As to pick another location.`,
  },
  7: {
    cause: `Another program is using this file.`,
    advice: `Close that program and try again.`,
  },
  8: {
    cause: `Something went wrong while preparing your document.`,
    advice: `Try saving again.`,
  },
  9: {
    cause: `Something went wrong while writing the file.`,
    advice: `Try saving again.`,
  },
  0: {
    cause: `Something went wrong while writing the file.`,
    advice: `Try saving again.`,
  },
  2: {
    cause: `Something went wrong while writing the file.`,
    advice: `Try saving again.`,
  },
  1: {
    cause: `Something went wrong while writing the file.`,
    advice: `Try saving again.`,
  },
};
function da(arg1) {
  return ua[arg1].cause;
}

function fa(arg1) {
  let result = Er(arg1);
  if (result != null && !result.includes(`/`)) return result;
  let result2 = Fi.from(arg1);
  return result2 == null ? arg1 : zi(result2);
}

function pa(arg1, arg2) {
  switch (arg2) {
    case 2: {
      let result = Dr(arg1);
      return result == null ? arg1 : result.title;
    }
    case 1:
    case 0:
      return arg1;
    default:
      throw Error(`Unhandled document kind: ${arg2}`);
  }
}

function ma(arg1, arg2) {
  return !(
    arg1.includes(`/`) ||
    arg1.includes(`\\`) ||
    !arg1.toLowerCase().endsWith(`.pen`) ||
    arg1.length === 4 ||
    arg1.length > 255 ||
    (arg2 &&
      (/[:*?"<>|]/.test(arg1) ||
        /^(con|prn|aux|clock\$|nul|lpt[0-9]|com[0-9])(\..*)?$/i.test(arg1) ||
        arg1.length !== arg1.trim().length))
  );
}

function ha(arg1, arg2) {
  let value = new URL(arg1);
  value.searchParams.set(`node`, arg2);
  return value.href;
}

function ga(arg1) {
  return new URL(arg1).searchParams.get(`node`) ?? void 0;
}

function _a(arg1) {
  if (arg1 == null) return;
  let result = arg1
      .normalize(`NFC`)
      .toLowerCase()
      .replace(/\.pen$/, ``)
      .replace(/[^\p{L}\p{N}]+/gu, `-`)
      .replace(/^-+|-+$/g, ``),
    result2 = Array.from(result).slice(0, 60).join(``).replace(/-+$/, ``);
  return result2 ? `${result2}.pen` : void 0;
}

function va(arg1) {
  let result = arg1.trim();
  if (!result) return;
  let result2 = result.replace(/\\/g, `/`);
  (/^[a-zA-Z]:\//.test(result2) ||
    result2.startsWith(`//`) ||
    (typeof navigator < `u` && navigator.userAgent.includes(`Windows`))) &&
    (result2 = result2.toLowerCase());
  return result2;
}

var ya = (function (arg1) {
  arg1[(arg1.Chat = 0)] = `Chat`;
  arg1[(arg1.Document = 1)] = `Document`;
  return arg1;
})({});
var ba = new Map([
  [
    `//shaders`,
    {
      folder: `shader-library/assets`,
      extension: `.glsl`,
    },
  ],
  [
    `//scripts`,
    {
      folder: `scripts`,
      extension: `.js`,
    },
  ],
]);
var xa = /^[a-z0-9-]+\.[a-z]+$/;
function Sa(arg1) {
  let result = Fi.from(arg1),
    value =
      result?.scheme === `pencil:` && result.authority !== void 0 ? ba.get(result.authority) : void 0;
  if (!result || !value || result.query !== void 0 || result.fragment !== void 0) return;
  let result2 = result.path.substring(1);
  return xa.test(result2) && result2.endsWith(value.extension) ? `${value.folder}/${result2}` : void 0;
}

var Ca = {
  autoSaveFiles: true,
};
function wa(arg1) {
  for (let value in Ca) if (value === arg1) return true;
  return false;
}

var Ta = [
  `nano_banana`,
  `nano_banana_lite`,
  `nano_banana_3`,
  `openai_gpt_image_2_6_flare`,
  `openai_gpt_image_2_6_sunburst`,
];
var Ea = `nano_banana_lite`;
var Da = `nano_banana_3`;
var Oa = [`nano_banana_lite`];
function ka(arg1) {
  return !Oa.includes(arg1);
}

var Aa = [...Ta, `openai`, `openai_gpt_image_2`, `openai_gpt_image_flare`, `openai_gpt_image_sunburst`];
function ja(arg1) {
  switch (arg1) {
    case `openai`:
    case `openai_gpt_image_2`:
    case `openai_gpt_image_sunburst`:
      return `openai_gpt_image_2_6_sunburst`;
    case `openai_gpt_image_flare`:
      return `openai_gpt_image_2_6_flare`;
    default:
      return arg1;
  }
}

var Ma = `recraft`;
var Na = [`ai`, `svg`, `stock`];
var Pa = [`remove-background`, `vectorize-image`];
var Fa = [`replace-background`];
var Ia = [...Pa, ...Fa];
var La = [`image/jpeg`, `image/png`, `image/webp`];
var Ra = {
  recraft: {
    "remove-background": {
      maxByteSize: 16e6,
      minDimension: 256,
      maxDimension: 4096,
      allowedMimeTypes: La,
    },
    "vectorize-image": {
      maxByteSize: 16e6,
      minDimension: 256,
      maxDimension: 4096,
      allowedMimeTypes: La,
    },
    "replace-background": {
      maxByteSize: 16e6,
      minDimension: 256,
      maxDimension: 4096,
      allowedMimeTypes: La,
    },
  },
};
function za(arg1, arg2) {
  return Ra[arg1][arg2];
}

function Ba(arg1, arg2, arg3) {
  return arg3 <= za(arg1, arg2).maxByteSize;
}

function Va(arg1, arg2, { width, height }) {
  let { minDimension, maxDimension } = za(arg1, arg2);
  return (
    width <= maxDimension && height <= maxDimension && width >= minDimension && height >= minDimension
  );
}

var Ha = (function (arg1) {
  arg1[(arg1.Sent = 0)] = `Sent`;
  arg1[(arg1.Unreachable = 1)] = `Unreachable`;
  return arg1;
})({});
var Ua = class extends Error {
  code;
  constructor(arg1, arg2, arg3) {
    super(arg2);
    this.code = arg1;
    this.name = `IPCError`;
    arg3 && (this.stack = arg3);
  }
};
var ipcHostLogger = new Logger(`ipc-host`);
var Ga = class {
  requestHandlers = new Map();
  notificationHandlers = new Map();
  pendingRequests = new Map();
  messageIdCounter = 0;
  disposed = false;
  onMessageReceivedHandler;
  sendMessageHandler;
  removeMessageListener = void 0;
  constructor(arg1, arg2) {
    this.onMessageReceivedHandler = arg1;
    this.sendMessageHandler = arg2;
    this.setupMessageListener();
  }
  setupMessageListener() {
    let result = this.onMessageReceivedHandler((arg1) => {
      this.handleMessage(arg1).catch((error) => {
        ipcHostLogger.error(`Error handling IPC message:`, error);
      });
    });
    result && (this.removeMessageListener = result);
  }
  async handleMessage(arg1) {
    switch (arg1.type) {
      case `notification`:
        this.handleNotification(arg1);
        break;
      case `request`:
        return this.handleRequest(arg1);
      case `response`:
        this.handleResponse(arg1);
    }
  }
  handleNotification(arg1) {
    (this.notificationHandlers.get(arg1.method) || []).forEach((item) => {
      try {
        item(arg1.payload);
      } catch (error) {
        ipcHostLogger.error(`Error in notification handler for '${arg1.method}':`, error);
      }
    });
  }
  async handleRequest(arg1) {
    let result = this.requestHandlers.get(arg1.method);
    if (!result) {
      ipcHostLogger.warn(`[IPC] received request '${arg1.method}' but nothing handles it`);
      this.sendResponse(arg1.id, arg1.method, void 0, {
        code: `METHOD_NOT_FOUND`,
        message: `No handler found for method '${arg1.method}'`,
      });
      return;
    }
    let result2 = Date.now();
    try {
      let value = await result(arg1.payload);
      ipcHostLogger.debug(`[IPC] handled request '${arg1.method}' in ${Date.now() - result2}ms`);
      this.sendResponse(arg1.id, arg1.method, value);
    } catch (error) {
      ipcHostLogger.warn(
        `[IPC] request '${arg1.method}' failed after ${Date.now() - result2}ms:`,
        error,
      );
      let value =
        error instanceof Ua
          ? error
          : new Ua(
              `HANDLER_ERROR`,
              error instanceof Error ? error.message : `Unknown error`,
              error instanceof Error ? error.stack : `Unknown stack trace`,
            );
      this.sendResponse(arg1.id, arg1.method, void 0, {
        code: value.code,
        message: value.message,
        stack: value.stack,
      });
    }
  }
  handleResponse(arg1) {
    let result = this.pendingRequests.get(arg1.id);
    if (!result) {
      ipcHostLogger.warn(`Received response for unknown request ID: ${arg1.id}`);
      return;
    }
    this.pendingRequests.delete(arg1.id);
    clearTimeout(result.timeout);
    let value = Date.now() - result.sentAt;
    if (arg1.error) {
      ipcHostLogger.warn(
        `[IPC] sent request '${result.method}' was rejected after ${value}ms: ${arg1.error.code} ${arg1.error.message}`,
      );
      let value2 = new Ua(arg1.error.code, arg1.error.message, arg1.error.stack);
      result.reject(value2);
    } else
      (ipcHostLogger.debug(`[IPC] sent request '${result.method}' was answered in ${value}ms`),
        result.resolve(arg1.payload));
  }
  generateMessageId() {
    return `ext-${++this.messageIdCounter}-${Date.now()}`;
  }
  sendMessage(arg1) {
    return this.disposed ? 1 : this.sendMessageHandler(arg1);
  }
  sendResponse(arg1, arg2, arg3, arg4) {
    this.sendMessage({
      id: arg1,
      type: `response`,
      method: arg2,
      payload: arg3,
      error: arg4,
    });
  }
  notify(arg1, arg2) {
    let options = {
      id: this.generateMessageId(),
      type: `notification`,
      method: arg1,
      payload: arg2,
    };
    this.sendMessage(options);
  }
  async request(arg1, arg2, value = 6e4) {
    return new Promise((arg12, arg22) => {
      if (this.disposed) {
        let text = `Request '${arg1}' was not sent, the connection was closed`;
        ipcHostLogger.warn(text);
        arg22(new Ua(`DISPOSED`, text));
      } else {
        let result = this.generateMessageId(),
          result2 = this.sendMessage({
            id: result,
            type: `request`,
            method: arg1,
            payload: arg2,
          });
        switch (result2) {
          case 0: {
            let value2 =
              value >= 0
                ? setTimeout(() => {
                    this.pendingRequests.delete(result);
                    ipcHostLogger.warn(`Request '${arg1}' timed out after ${value}ms`);
                    arg22(new Ua(`TIMEOUT`, `Request '${arg1}' timed out after ${value}ms`));
                  }, value)
                : void 0;
            this.pendingRequests.set(result, {
              method: arg1,
              sentAt: Date.now(),
              resolve: arg12,
              reject: arg22,
              timeout: value2,
            });
            break;
          }
          case 1: {
            let text = `Request '${arg1}' was not sent, the connection is gone`;
            ipcHostLogger.warn(text);
            arg22(new Ua(`UNREACHABLE`, text));
            break;
          }
          default: {
            let value2 = result2;
            ipcHostLogger.error(`Unhandled IPC send result: ${value2}`);
            arg22(new Ua(`UNREACHABLE`, `Request '${arg1}' was not sent, the connection is gone`));
            break;
          }
        }
      }
    });
  }
  on(arg1, arg2, arg3) {
    let signal = arg3?.signal;
    if (signal?.aborted) return;
    let result = this.notificationHandlers.get(arg1);
    result ?? ((result = []), this.notificationHandlers.set(arg1, result));
    result.push(arg2);
    signal?.addEventListener(
      `abort`,
      () => {
        this.off(arg1, arg2);
      },
      {
        once: true,
      },
    );
  }
  off(arg1, arg2) {
    let result = this.notificationHandlers.get(arg1);
    if (result) {
      let result2 = result.indexOf(arg2);
      result2 >= 0 && result.splice(result2, 1);
      result.length === 0 && this.notificationHandlers.delete(arg1);
    }
  }
  handle(arg1, arg2, arg3) {
    let signal = arg3?.signal;
    signal?.aborted ||
      (this.requestHandlers.set(arg1, arg2),
      signal?.addEventListener(
        `abort`,
        () => {
          this.requestHandlers.get(arg1) === arg2 && this.requestHandlers.delete(arg1);
        },
        {
          once: true,
        },
      ));
  }
  unhandle(arg1) {
    this.requestHandlers.delete(arg1);
  }
  rejectPendingRequests(arg1) {
    if (this.pendingRequests.size > 0) {
      let value, value2;
      switch (arg1) {
        case 0:
          ((value = `DISPOSED`), (value2 = `the connection was closed`));
          break;
        case 1:
          ((value = `UNREACHABLE`), (value2 = `the connection is gone`));
          break;
        default: {
          let value3 = arg1;
          ipcHostLogger.error(`Unhandled IPC disconnect reason: ${value3}`);
          value = `UNREACHABLE`;
          value2 = `the connection is gone`;
          break;
        }
      }
      ipcHostLogger.warn(`Failing ${this.pendingRequests.size} pending request(s), ${value2}`);
      for (let { method, reject, timeout } of this.pendingRequests.values())
        (clearTimeout(timeout),
          reject(new Ua(value, `Request '${method}' will not be answered, ${value2}`)));
      this.pendingRequests.clear();
    }
  }
  clearHandlers() {
    this.requestHandlers.clear();
    this.notificationHandlers.clear();
  }
  dispose() {
    this.disposed ||
      ((this.disposed = true),
      (this.removeMessageListener &&= (this.removeMessageListener(), void 0)),
      this.rejectPendingRequests(0),
      this.clearHandlers());
  }
};
var Ka = (function (arg1) {
  arg1[(arg1.DocumentFile = 0)] = `DocumentFile`;
  arg1[(arg1.BackupFile = 1)] = `BackupFile`;
  arg1[(arg1.None = 2)] = `None`;
  return arg1;
})({});
var qa = (function (arg1) {
  arg1.NotFound = `FILE_NOT_FOUND`;
  arg1.NotPermitted = `FILE_NOT_PERMITTED`;
  arg1.IsFolder = `FILE_IS_FOLDER`;
  return arg1;
})({});
(new Logger(`share-live-update`), new Logger(`shared-document-provider`));
function Ja(arg1) {
  let value,
    items = [];
  for (let value2 of arg1.split(`
`)) {
    if (!value2 || value2.startsWith(`:`)) continue;
    let result = value2.indexOf(`:`),
      value3 = result === -1 ? value2 : value2.slice(0, result),
      value4 = result === -1 ? `` : value2.slice(result + 1);
    value4.startsWith(` `) && (value4 = value4.slice(1));
    value3 === `data` ? items.push(value4) : value3 === `event` && (value = value4);
  }
  if (items.length !== 0)
    return {
      event: value,
      data: items.join(`
`),
    };
}

async function* Ya(arg1) {
  let reader = arg1.getReader(),
    value = new TextDecoder(),
    text = ``;
  try {
    for (;;) {
      let { done, value: value2 } = await reader.read();
      if (done) break;
      text += value
        .decode(value2, {
          stream: true,
        })
        .replace(
          /\r\n/g,
          `
`,
        );
      let result2 = text.indexOf(`

`);
      for (; result2 !== -1; ) {
        let result3 = Ja(text.slice(0, result2));
        result3 && (yield result3);
        text = text.slice(result2 + 2);
        result2 = text.indexOf(`

`);
      }
    }
    let result = Ja(text);
    result && (yield result);
  } finally {
    await reader.cancel().catch(() => {});
  }
}

export {
  Aa,
  Ba,
  Da,
  Ea,
  Fa,
  Ga,
  Ha,
  Ia,
  Ka,
  Ma,
  Na,
  Oa,
  Sa,
  Ta,
  Ua,
  Va,
  Ya,
  _a,
  aa,
  ca,
  da,
  fa,
  ga,
  ha,
  ia,
  ja,
  ka,
  la,
  ma,
  na,
  oa,
  pa,
  qa,
  ra,
  sa,
  ta,
  va,
  wa,
  ya,
  za,
};
