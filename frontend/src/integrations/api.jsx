import {
  Bi,
  F$e,
  Ib,
  Lb,
  Logger,
  Mu,
  Pw,
  Qj,
  V$e,
  Ya,
  clientType,
  fKe,
  j4,
  jw,
  l5,
  platform,
  u5,
  wi,
  zi,
} from "../runtime.js";

var apiClientLogger = new Logger(`editor:api-client`);
async function _gn(arg1, arg2, arg3, arg4) {
  let value = await (await ygn(arg1, arg2, arg3, arg4, `application/json`)).json();
  if (value.error) throw Error(`API error: ${value.error}`);
  return value;
}

async function* vgn(arg1, arg2, arg3, arg4, arg5) {
  let value = await ygn(arg1, arg2, arg3, arg4, `text/event-stream`, arg5);
  if (!value.body) throw Error(`API error ${arg3}: response has no body to stream`);
  yield* Ya(value.body);
}

async function ygn(arg1, arg2, arg3, arg4, arg5, arg6) {
  let session = arg1.sessionManager.session;
  if (session == null) throw Error(`No session credentials available`);
  let email = session.user.email,
    token = session.token,
    value = arg4 instanceof FormData,
    text = `${arg1.apiHostName}/public/${arg3}`,
    result = token.includes(`.`),
    options = {
      Accept: arg5,
    };
  value || (options[`Content-Type`] = `application/json`);
  let value2;
  if (
    (apiClientLogger.debug(
      `Sending API request to ${text} with method ${arg2} and payload ${JSON.stringify(arg4)}`,
    ),
    result)
  ) {
    options.Authorization = `Bearer ${token}`;
    try {
      let { deviceId } = await arg1.ipc.request(`get-device-id`);
      deviceId && (options[`X-Device-Id`] = deviceId);
    } catch {}
    value
      ? (arg4.set(`client`, clientType), (value2 = arg4))
      : (value2 = JSON.stringify({
          ...arg4,
          client: clientType,
        }));
  } else
    value2 = JSON.stringify({
      ...arg4,
      email,
      token,
      client: clientType,
    });
  let value3;
  try {
    value3 = await fetch(text, {
      method: arg2,
      headers: options,
      body: value2,
      signal: arg6,
    });
  } catch (error) {
    throw arg6?.aborted
      ? error
      : (arg1.markOffline(),
        Error(`Request failed: ${error instanceof Error ? error.message : `unknown error`}`));
  }
  if (!value3.ok) {
    value3.status === 401 &&
      (apiClientLogger.warn(`Session revoked (401 from API request)`), arg1.ipc.notify(`sign-out`));
    let value4 = await value3.text();
    throw new V$e(`API error ${text} (${value3.status}): ${value4}`, value3.status, value4);
  }
  arg1.markOnline();
  return value3;
}

var bgn = `pencil-export.html`;
var xgn = `.pen`;
async function Sgn(arg1, arg2) {
  let result = wgn(arg2);
  if (platform.isElectron || platform.isVSCode) return Cgn(arg1, result, arg2);
  let value = new Blob([arg1], {
      type: `text/html;charset=utf-8`,
    }),
    value2 = window;
  if (value2.showSaveFilePicker)
    try {
      let value3 = await (
        await value2.showSaveFilePicker({
          suggestedName: result,
          types: [
            {
              description: `HTML Files`,
              accept: {
                "text/html": [`.html`],
              },
            },
          ],
        })
      ).createWritable();
      await value3.write(value);
      await value3.close();
      return {
        status: `downloaded`,
      };
    } catch (error) {
      if (error instanceof Error && error.name === `AbortError`)
        return {
          status: `cancelled`,
        };
    }
  let result2 = URL.createObjectURL(value),
    result3 = document.createElement(`a`);
  result3.href = result2;
  result3.download = result;
  result3.click();
  URL.revokeObjectURL(result2);
  return {
    status: `downloaded`,
  };
}

async function Cgn(arg1, arg2, arg3) {
  let result = j4(),
    value = await arg3.ipc.request(`pick-save-path`, {
      title: result.formatMessage({
        id: `codeExport.saveDialog.title`,
        defaultMessage: `Export HTML`,
      }),
      defaultPath: arg2,
      askUser: arg3.config.data.codeExportAskUserWhereToExport,
      buttonLabel: result.formatMessage({
        id: `codeExport.saveDialog.button`,
        defaultMessage: `Export`,
      }),
      filters: [
        {
          name: result.formatMessage({
            id: `codeExport.saveDialog.htmlFiles`,
            defaultMessage: `HTML Files`,
          }),
          extensions: [`html`],
        },
      ],
    });
  if (!value)
    return {
      status: `cancelled`,
    };
  let value2 = value.toLowerCase().endsWith(`.html`) ? value : `${value}.html`,
    value3 = await arg3.ipc.request(`stat-file`, value2);
  if (value3.exists && !value3.isFile) throw Error(`${value2} exists and is not a file`);
  let result2 = new TextEncoder().encode(arg1),
    value4 =
      result2.byteLength === result2.buffer.byteLength
        ? result2.buffer
        : result2.buffer.slice(result2.byteOffset, result2.byteOffset + result2.byteLength);
  await arg3.ipc.request(`write-file`, {
    uri: value2,
    data: value4,
  });
  return {
    status: `saved`,
    fileURI: value2,
  };
}

function wgn(arg1) {
  let value;
  switch (arg1.documentManager.document.kind) {
    case wi.File:
    case wi.Bundled:
      value = Tgn(arg1.documentManager.document.uri);
      break;
    case wi.Managed:
      break;
    default: {
      let kind = arg1.documentManager.document.kind;
      throw Error(`Unhandled document kind: ${kind}`);
    }
  }
  value ??= Egn(arg1);
  return value ? `${value}-export.html` : bgn;
}

function Tgn(arg1) {
  if (!arg1) return;
  let result = zi(arg1);
  if (result) return result.toLowerCase().endsWith(xgn) ? result.slice(0, -4) : result;
}

function Egn(arg1) {
  let result = Array.from(arg1.selectionManager.selectedNodes);
  if (result.length === 0) return;
  let value = result.length === 1 ? Dgn(result[0]) : result.map(Dgn).find((item) => item.length > 0);
  return (value ? fKe(value).trim() : ``) || void 0;
}

function Dgn(arg1) {
  return arg1.properties.resolved.name || Pw(arg1.type);
}

function Ogn(arg1) {
  let codeExportFormatter = arg1.config.data.codeExportFormatter;
  return l5.find((item) => item.id === codeExportFormatter)?.label ?? l5[0].label;
}

function kgn(arg1) {
  arg1.length !== 0 &&
    Qj.warning(
      j4().formatMessage(
        {
          id: `codeExport.toast.warnings`,
          defaultMessage: `Export completed with {count, plural, one {# warning} other {# warnings}}`,
        },
        {
          count: arg1.length,
        },
      ),
      {
        description: arg1[0].message,
      },
    );
}

async function Agn(arg1) {
  let result = Array.from(arg1.selectionManager.selectedNodes);
  if (result.length === 0) return;
  let result2 = Qj.loading(
    j4().formatMessage({
      id: `codeExport.toast.copying`,
      defaultMessage: `Copying HTML…`,
    }),
  );
  try {
    let data = arg1.config.data,
      { code, warnings } = await u5(arg1, result, data.codeExportFormatter, F$e(data));
    await navigator.clipboard.writeText(code);
    Qj.dismiss(result2);
    Qj.success(
      j4().formatMessage(
        {
          id: `codeExport.toast.copied`,
          defaultMessage: `Copied {format}`,
        },
        {
          format: Ogn(arg1),
        },
      ),
    );
    kgn(warnings);
  } catch (error) {
    Qj.dismiss(result2);
    Mu(error);
    Qj.error(
      j4().formatMessage({
        id: `codeExport.toast.copyFailed`,
        defaultMessage: `Copy HTML failed`,
      }),
    );
  }
}

async function jgn(arg1) {
  let result = Array.from(arg1.selectionManager.selectedNodes);
  if (result.length === 0) return;
  let result2 = Qj.loading(
    j4().formatMessage({
      id: `codeExport.toast.exporting`,
      defaultMessage: `Exporting HTML…`,
    }),
  );
  try {
    let data = arg1.config.data,
      { code, warnings } = await u5(arg1, result, data.codeExportFormatter, F$e(data)),
      value = await Sgn(code, arg1);
    if ((Qj.dismiss(result2), value.status === `cancelled`)) return;
    let value2 = value.status === `saved` ? value.fileURI : void 0,
      result3 = j4().formatMessage(
        {
          id: `codeExport.toast.exported`,
          defaultMessage: `Exported {format}`,
        },
        {
          format: Ogn(arg1),
        },
      );
    value2
      ? Qj.success(result3, {
          duration: 5e3,
          action: {
            label: j4().formatMessage({
              id: `codeExport.toast.openFolder`,
              defaultMessage: `Open Folder`,
            }),
            onClick: () => {
              arg1.ipc.notify(`open-external-url`, {
                url: value2,
                options: {
                  showInFolder: true,
                },
              });
            },
          },
        })
      : Qj.success(result3, {
          duration: 5e3,
        });
    kgn(warnings);
    value2 &&
      data.codeExportOpenInBrowserAfterExport &&
      arg1.eventEmitter.emit(`openBrowserView`, value2);
    return value2;
  } catch (error) {
    Qj.dismiss(result2);
    Mu(error);
    Qj.error(
      j4().formatMessage({
        id: `codeExport.toast.exportFailed`,
        defaultMessage: `Export HTML failed`,
      }),
    );
  }
}

var Mgn = 4e3;
var Ngn = 6e4;
var Pgn = 512;
var rR = () => (typeof performance < `u` ? performance.now() : Date.now());
var Fgn = class {
  constructor(arg1, arg2) {
    this.sceneManager = arg1;
    this.ipc = arg2;
    this.running = false;
    this.dirty = false;
    this.disposed = false;
    this.lastModifiedAt = 0;
    this.lastExportAt = -1 / 0;
    this.onModified = () => {
      this.dirty = true;
      this.lastModifiedAt = rR();
      this.schedule();
    };
  }
  start() {
    this.sceneManager.eventEmitter.on(`document-modified`, this.onModified);
    this.dirty = true;
    this.lastModifiedAt = rR();
    this.schedule();
  }
  dispose() {
    this.disposed = true;
    this.sceneManager.eventEmitter.off(`document-modified`, this.onModified);
    this.timer && clearTimeout(this.timer);
  }
  schedule() {
    if (this.timer || this.disposed || !this.dirty) return;
    let result = Math.max(this.lastModifiedAt + Mgn, this.lastExportAt + Ngn);
    this.timer = setTimeout(() => this.tick(), Math.max(0, result - rR()));
  }
  tick() {
    if (((this.timer = void 0), this.disposed || !this.dirty || this.running)) return;
    let result = rR();
    result - this.lastModifiedAt < Mgn || result - this.lastExportAt < Ngn
      ? this.schedule()
      : this.run();
  }
  async run() {
    this.running = true;
    let dirty = this.dirty;
    this.dirty = false;
    try {
      await this.exportPreview();
    } catch {
      this.dirty = dirty;
    } finally {
      this.lastExportAt = rR();
      this.running = false;
      this.dirty && !this.disposed && this.schedule();
    }
  }
  async exportPreview() {
    let sceneManager = this.sceneManager;
    sceneManager.scenegraph.updateLayout();
    let result = sceneManager.documentManager.document.coverPage.children.filter((item) => !!item);
    if (result.length === 0) return;
    let { data } = await jw(sceneManager, result, {
      type: Ib.PNG,
      scale: 1,
      resolution: Pgn,
      resolutionMode: Lb.Fit,
    });
    this.disposed ||
      this.ipc.notify(`save-preview`, {
        image: data,
      });
  }
};
async function Ign(arg1, arg2, value = false) {
  if (arg1.documentManager.documents.get(arg2.id) !== arg2) return;
  let result = arg1.scenegraph.beginUpdate();
  if (!result) return;
  let result2 = j4(),
    uri = arg2.uri,
    result3 = zi(uri);
  try {
    let value2 = await arg1.fileManager.loadFile(result, uri, arg2.id, value);
    if (!value2) {
      arg1.scenegraph.rollbackBlock(result);
      return;
    }
    if (value2.isBroken()) throw Error(`Cannot read ${Bi(uri)}`);
    arg1.scenegraph.commitBlock(result, {
      undo: true,
    });
    Qj.success(
      result2.formatMessage(
        {
          id: `libraries.toast.reloaded`,
          defaultMessage: `Reloaded {name}`,
        },
        {
          name: result3,
        },
      ),
    );
    return true;
  } catch (error) {
    arg1.scenegraph.rollbackBlock(result);
    Qj.error(
      result2.formatMessage(
        {
          id: `libraries.toast.reloadFailed`,
          defaultMessage: `Couldn't reload {name}`,
        },
        {
          name: result3,
        },
      ),
      {
        description: error instanceof Error ? error.message : void 0,
      },
    );
  }
}

var Lgn = `pen-editor`;
var Rgn = 33554432;
var iR = {
  InvalidMessage: 4400,
  Unauthorized: 4401,
  InitializeTimeout: 4408,
  ProtocolOutdated: 4426,
  ServerShutdown: 1001,
  ServerError: 1011,
};
var zgn = [`execute`, `get_style`, `import_website`, `read_skill`];
function Bgn(arg1) {
  return zgn.includes(arg1);
}

export { Agn, Bgn, Fgn, Ign, Lgn, Rgn, _gn, iR, jgn, vgn };
