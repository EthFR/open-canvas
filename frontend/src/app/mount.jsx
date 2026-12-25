import {
  ImportLibraryDialog,
  Logger,
  Mu,
  PencilEditor,
  Ppr,
  Q4,
  Qj,
  Upr,
  VariableConflictDialog,
  Wpr,
  _gn,
  aT,
  j4,
  pF,
  platform,
  vgn,
  wL,
  zbt,
} from "../runtime.js";
var editorMountLogger = new Logger(`editor:editor-mount`);
function createEditorMount(container, options) {
  let pencilEditor = new PencilEditor(),
    canvasElement = document.createElement(`canvas`);
  canvasElement.style.width = `100%`;
  canvasElement.style.height = `100%`;
  canvasElement.style.position = `absolute`;
  canvasElement.style.top = `0px`;
  canvasElement.style.left = `0px`;
  canvasElement.style.zIndex = `3`;
  canvasElement.style.pointerEvents = `none`;
  container.appendChild(canvasElement);
  let canvas = new zbt(canvasElement),
    onSetupError = (arg12) => {
      editorMountLogger.error(`Editor setup failed`, {
        error: arg12,
      });
      pencilEditor.destroyed ||
        (pencilEditor.destroy(),
        canvas.destroy(),
        canvasElement.remove(),
        arg12 instanceof aT
          ? (options.analytics.capture(`editor-setup-failed-hardware-acceleration`, {
              stage: arg12.message,
              ...Upr(),
            }),
            options.onStartupError(Wpr.HardwareAcceleration))
          : (Mu(arg12), options.onStartupError(Wpr.Unknown)));
    };
  pencilEditor.on(`canvas-failed`, onSetupError);
  mountEditor(pencilEditor, canvas, container, options).catch(onSetupError);
  return {
    editor: pencilEditor,
    canvas: canvasElement,
  };
}
function unmountEditor(mount) {
  mount.editor.destroy();
  mount.canvas.remove();
}
async function mountEditor(editor, canvas, container, options) {
  let api = options.api,
    initParams = options.initParams,
    boundingClientRect = container.getBoundingClientRect(),
    bounds = Q4.MakeXYWH(
      boundingClientRect.x,
      boundingClientRect.y,
      boundingClientRect.width,
      boundingClientRect.height,
    ),
    result2 = (0, pF.default)(
      () => {
        let result3 = j4();
        Qj.error(
          result3.formatMessage({
            id: `editor.readonly.toastTitle`,
            defaultMessage: `Can't edit this document`,
          }),
          {
            description: result3.formatMessage({
              id: `editor.readonly.toastDescription`,
              defaultMessage: `This document cannot be edited. Make a copy via "Save As" to edit it.`,
            }),
          },
        );
      },
      3e3,
      {
        leading: true,
        trailing: false,
      },
    );
  editor.on(`canvas-ready`, (arg12) => {
    platform.isMobileOS && ((arg12.defaultTool = `hand`), arg12.setActiveTool(arg12.defaultTool));
    editor.setInput(new Ppr(arg12, container));
    arg12.eventEmitter.on(`renderLoopFailed`, options.onRenderLoopFailed);
  });
  await editor.setup({
    canvas: canvas,
    containerBounds: bounds,
    agentSettings: options.agentSettings,
    colorScheme: options.colorScheme,
    ipc: options.ipc,
    sendAPIRequest: (arg12, arg22, arg32) => _gn(api, arg12, arg22, arg32),
    sendAPIStreamRequest: (arg12, arg22, arg32, arg42) => vgn(api, arg12, arg22, arg32, arg42),
    config: options.config,
    supportChat: options.supportChat,
    isSignedIn: () => options.sessionManager.session != null,
    canvasLocation: options.canvasLocation,
    storage: localStorage,
    initParams,
    pencilInferenceBaseUrl: `${api.apiHostName}/inference`,
    browserManager: options.browserManager,
    usageGate: options.usageGate,
    billingManager: options.billingManager,
    errorReportCallback: (arg12) => {
      Mu(arg12);
    },
    toastCallback: (arg12) => {
      switch (arg12.type) {
        case `info`:
          Qj.info(arg12.message, arg12.options);
          return;
        case `warning`:
          Qj.warning(arg12.message, arg12.options);
          return;
        case `error`:
          Qj.error(arg12.message, arg12.options);
          return;
      }
    },
    confirmNewImport: (arg12) =>
      new Promise((arg13) => {
        wL.emit(
          `openModal`,
          <ImportLibraryDialog
            libraryURI={arg12}
            onApprove={() => arg13(true)}
            onReject={() => arg13(false)}
          />,
          {
            onClose: () => arg13(false),
          },
        );
      }),
    resolveVariableConflicts: (arg12) =>
      new Promise((arg13) => {
        wL.emit(`openModal`, <VariableConflictDialog conflicts={arg12} onResolve={arg13} />, {
          onClose: () => arg13(void 0),
        });
      }),
    isFeatureEnabled: (arg12) => options.analytics.isFeatureEnabled(arg12),
    reportRejectedUpdates: () => {
      platform.isBrowser ? options.showWebEditRejected() : result2();
    },
  });
  editor.destroyed ||
    (editor.on(`did-change-cursor`, (arg12) => {
      container.style.cursor = arg12;
    }),
    options.onReady(editor),
    editor.sceneManager && options.onCanvasReady(editor.sceneManager),
    editor.on(`canvas-ready`, options.onCanvasReady),
    editor.on(`telemetry`, (arg12) => {
      options.analytics.capture(arg12.name, arg12.args);
    }),
    editor.on(`usage-limit-reached`, options.onUsageLimitReached),
    platform.isBrowser
      ? localStorage.getItem(`theme`) || options.applyTheme(initParams.theme)
      : (platform.isElectron && localStorage.getItem(`theme`)) || options.applyTheme(initParams.theme),
    editorMountLogger.debug(`PencilEditor is ready, sending initialized message.`),
    options.ipc.notify(`initialized`));
}
var bZ = class extends Error {
  constructor(arg1, arg2, arg3) {
    super(arg2);
    this.name = `SnapshotImportError`;
    this.code = arg1;
    this.cause = arg3?.cause;
  }
};
var Xpr = 9e4;
async function Zpr(arg1, arg2) {
  let value = new AbortController(),
    result = setTimeout(() => {
      value.abort();
    }, Xpr);
  try {
    return await fetch(arg1, {
      ...arg2,
      signal: value.signal,
    });
  } finally {
    clearTimeout(result);
  }
}
async function Qpr(arg1) {
  try {
    let value = await Zpr(arg1);
    if (!value.ok)
      throw value.status === 404
        ? new bZ(`NotFound`, `Snapshot not found or no longer available`)
        : new bZ(`DownloadFailed`, `Failed to download snapshot (${value.status})`);
    let value2;
    try {
      value2 = await value.json();
    } catch (error) {
      throw new bZ(
        `UnexpectedResponse`,
        `Snapshot service did not return JSON with a signed download URL`,
        {
          cause: error,
        },
      );
    }
    let url = value2?.url;
    if (!url)
      throw new bZ(`UnexpectedResponse`, `Snapshot service did not return a signed download URL`);
    let value3 = await Zpr(url);
    if (!value3.ok)
      throw value3.status === 404
        ? new bZ(`NotFound`, `Snapshot not found or no longer available`)
        : new bZ(`DownloadFailed`, `Failed to download snapshot (${value3.status})`);
    let value4 = await value3.arrayBuffer();
    return new Uint8Array(value4);
  } catch (error) {
    throw error instanceof bZ
      ? error
      : error instanceof Error && error.name === `AbortError`
        ? new bZ(`Timeout`, `Snapshot server took too long to respond`, {
            cause: error,
          })
        : new bZ(`DownloadFailed`, `Failed to download snapshot`, {
            cause: error,
          });
  }
}
export { Qpr, bZ, createEditorMount, unmountEditor };
