import {
  $E,
  $r,
  ATt,
  GTt,
  Gr,
  IpcSingleton,
  JEt,
  JTt,
  KTt,
  Logger,
  MTt,
  Mu,
  Oe,
  Q4,
  QE,
  Qe,
  Qj,
  Qr,
  XTt,
  Xr,
  YTt,
  Yr,
  Zr,
  apiHostName,
  cEt,
  defineMessages,
  e3,
  ei,
  iD,
  ii,
  j4,
  jTt,
  lEt,
  lin,
  n3,
  ni,
  platform,
  qTt,
  rD,
  ri,
  sEt,
  tD,
  ti,
  uEt,
  vD,
  xin,
} from "../runtime.js";

var agentFileAttachmentsLogger = new Logger(`editor:agent-file-attachments`);
async function Tin(arg1) {
  let result = Array.from(arg1),
    items = [];
  for (let value of result) {
    let value2 = value.name || `file`;
    try {
      items.push(await Ein(value, value2, false));
    } catch (error) {
      error instanceof Yr
        ? Qj.error(error.message)
        : (agentFileAttachmentsLogger.error(`Failed to attach file`, error),
          Mu(error),
          Qj.error(
            j4().formatMessage(
              {
                id: `agent.attachments.failed`,
                defaultMessage: `OpenCanvas couldn't attach {name}.`,
              },
              {
                name: value2,
              },
            ),
          ));
    }
  }
  return items;
}

async function Ein(arg1, arg2, arg3) {
  let value;
  if (arg1.size <= 20971520) {
    value = new Uint8Array(await arg1.arrayBuffer());
    let value2 = await Xr(arg2, value, (arg12, arg22, arg32) => Oin(arg1, arg12, arg22, arg32, arg3));
    if (value2 != null) return value2;
  }
  return Din(arg1, arg2, value);
}

async function Din(arg1, arg2, arg3) {
  let value = arg1.type || `application/octet-stream`;
  if (platform.isElectron && window.electronAPI) {
    let result = window.electronAPI.resolveFilePath(arg1);
    if (result)
      return {
        type: `path`,
        name: arg2,
        path: result,
        mime: value,
      };
  }
  if (!platform.isElectron) throw Zr(arg2);
  if (arg1.size > 0x6400000) throw Qr(arg2);
  let value2 = arg3 ?? new Uint8Array(await arg1.arrayBuffer()),
    { path } = await IpcSingleton.getIPC().request(`save-temp-file`, {
      bytes: value2.buffer,
      ext: `bin`,
      name: arg2,
    });
  return {
    type: `path`,
    name: arg2,
    path,
    mime: value,
    isTemp: true,
  };
}

async function Oin(arg1, arg2, arg3, arg4, arg5) {
  let value = await Ain(arg1, arg2, arg3, arg4),
    value2;
  arg5 ||
    (platform.isElectron && window.electronAPI
      ? value.bytes === arg3 && (value2 = window.electronAPI.resolveFilePath(arg1) || void 0)
      : (value2 = arg2));
  let value3 = false;
  if (!value2) {
    let { path } = await IpcSingleton.getIPC().request(`save-temp-file`, {
      bytes: value.bytes.buffer,
      ext: Gr(value.mime)?.ext ?? `png`,
      name: arg2,
    });
    value2 = path;
    value3 = !!path;
  }
  return {
    type: `image`,
    name: arg2,
    path: value2,
    isTemp: value3 ? true : void 0,
    source: {
      type: `base64`,
      media_type: value.mime,
      data: Oe(value.bytes),
    },
  };
}

async function kin(arg1, arg2) {
  let type = arg1.type;
  if (!ti(type)) throw $r(arg2);
  let value = await Ain(arg1, arg2, new Uint8Array(await arg1.arrayBuffer()), type);
  return {
    image: Oe(value.bytes),
    mimeType: value.mime,
  };
}

async function Ain(arg1, arg2, arg3, arg4) {
  let value;
  try {
    value = await createImageBitmap(arg1);
  } catch {
    throw $r(arg2);
  }
  try {
    if (ni(value.width, value.height, arg3.length))
      return {
        bytes: arg3,
        mime: arg4,
      };
    let result = ri(value.width, value.height),
      value2 = new OffscreenCanvas(result.width, result.height),
      context = value2.getContext(`2d`);
    if (context == null) throw Error(`Could not get canvas context`);
    context.imageSmoothingQuality = `high`;
    context.drawImage(value, 0, 0, result.width, result.height);
    let value3 = await value2.convertToBlob({
        type: ii(arg4),
      }),
      value4 = new Uint8Array(await value3.arrayBuffer());
    ei(arg2, value4.length);
    return {
      bytes: value4,
      mime: ti(value3.type) ? value3.type : `image/png`,
    };
  } finally {
    value.close();
  }
}

function TF(arg1, arg2) {
  return {
    baseUrl: arg1.webHostName,
    authToken: arg1.authToken,
    credentials: arg1.credentials,
    signal: arg2,
  };
}

var jin = `pencil.comment-attachment-draft.`;
function Min(arg1) {
  let text = `${jin}${arg1}`;
  try {
    let item = sessionStorage.getItem(text);
    if (item) return item;
    let result = crypto.randomUUID();
    sessionStorage.setItem(text, result);
    return result;
  } catch {
    return crypto.randomUUID();
  }
}

function Nin(arg1) {
  try {
    sessionStorage.removeItem(`${jin}${arg1}`);
  } catch {}
}

function Pin(arg1) {
  return ATt.includes(arg1);
}

var Fin = defineMessages({
  unsupportedType: {
    id: `comments.attachment.unsupportedType`,
    defaultMessage: `Only PNG, JPEG, WebP and GIF images can be attached`,
  },
  empty: {
    id: `comments.attachment.empty`,
    defaultMessage: `That image is empty`,
  },
});
function Iin(arg1) {
  let result = j4();
  if (!Pin(arg1.type)) return result.formatMessage(Fin.unsupportedType);
  if (arg1.size === 0) return result.formatMessage(Fin.empty);
  if (arg1.size > 0xa00000)
    return result.formatMessage(
      {
        id: `comments.attachment.tooLarge`,
        defaultMessage: `Images must be under {size}`,
      },
      {
        size: result.formatNumber(Math.round(jTt / 1048576), {
          style: `unit`,
          unit: `megabyte`,
        }),
      },
    );
}

async function Lin(arg1) {
  try {
    let value = await createImageBitmap(arg1, {
        imageOrientation: `from-image`,
      }),
      options = {
        width: value.width,
        height: value.height,
      };
    value.close();
    return options;
  } catch {
    return;
  }
}

function Rin(arg1) {
  if (arg1 && (arg1.width > 8192 || arg1.height > 8192))
    throw Error(
      j4().formatMessage(
        {
          id: `comments.attachment.tooManyPixels`,
          defaultMessage: `Images must be at most {size}px on each side`,
        },
        {
          size: MTt,
        },
      ),
    );
}

function zin(arg1) {
  return new Promise((arg12, arg2) => {
    let value = new XMLHttpRequest();
    value.open(`PUT`, arg1.url, true);
    for (let [value2, value3] of Object.entries(arg1.headers)) value.setRequestHeader(value2, value3);
    let handleAction = () => value.abort();
    arg1.signal?.addEventListener(`abort`, handleAction);
    let handleAction2 = (arg13) => {
      arg1.signal?.removeEventListener(`abort`, handleAction);
      arg13();
    };
    value.upload.onprogress = (arg13) => {
      arg13.lengthComputable && arg13.total > 0 && arg1.onProgress?.(arg13.loaded / arg13.total);
    };
    value.onload = () => {
      value.status >= 200 && value.status < 300
        ? (arg1.onProgress?.(1), handleAction2(arg12))
        : handleAction2(() => arg2(Error(`Upload failed (${value.status})`)));
    };
    value.onerror = () => handleAction2(() => arg2(Error(`Upload failed`)));
    value.onabort = () => handleAction2(() => arg2(new DOMException(`Aborted`, `AbortError`)));
    value.send(arg1.file);
  });
}

async function Bin(arg1) {
  let options = {
    draftToken: arg1.draftToken,
    contentType: arg1.file.type,
    size: arg1.file.size,
    width: arg1.dimensions?.width,
    height: arg1.dimensions?.height,
    fileName: arg1.file.name ? arg1.file.name.slice(0, 255) : void 0,
  };
  return arg1.auth.kind === `cloud`
    ? iD(
        await tD({
          api: sEt,
          pathParams: {
            id: arg1.auth.shareId,
          },
          body: {
            ...options,
            authorToken: arg1.auth.authorToken,
          },
          config: TF(arg1.auth, arg1.signal),
        }),
        QE,
      )
    : iD(
        arg1.auth.kind === `anonymous`
          ? await tD({
              api: GTt,
              pathParams: {
                token: arg1.auth.shareToken,
              },
              body: {
                ...options,
                authorToken: arg1.auth.authorToken,
              },
              config: {
                baseUrl: arg1.auth.webHostName,
                credentials: `include`,
                signal: arg1.signal,
              },
            })
          : await tD({
              api: JTt,
              body: {
                ...options,
                fileToken: arg1.auth.fileToken,
              },
              config: {
                baseUrl: apiHostName,
                authToken: arg1.auth.authToken,
                signal: arg1.signal,
              },
            }),
        QE,
      );
}

async function Vin(arg1) {
  if (arg1.auth.kind === `cloud`) {
    let { reference: reference2 } = await iD(
      await tD({
        api: cEt,
        pathParams: {
          id: arg1.auth.shareId,
          referenceId: arg1.attachmentId,
        },
        body: {
          draftToken: arg1.draftToken,
        },
        config: TF(arg1.auth, arg1.signal),
      }),
      $E,
    );
    return reference2;
  }
  let { reference } = await iD(
    arg1.auth.kind === `anonymous`
      ? await tD({
          api: KTt,
          pathParams: {
            token: arg1.auth.shareToken,
            referenceId: arg1.attachmentId,
          },
          body: {
            draftToken: arg1.draftToken,
          },
          config: {
            baseUrl: arg1.auth.webHostName,
            credentials: `include`,
            signal: arg1.signal,
          },
        })
      : await tD({
          api: YTt,
          pathParams: {
            referenceId: arg1.attachmentId,
          },
          body: {
            draftToken: arg1.draftToken,
          },
          config: {
            baseUrl: apiHostName,
            authToken: arg1.auth.authToken,
            signal: arg1.signal,
          },
        }),
    $E,
  );
  return reference;
}

async function Hin(arg1) {
  let result = Iin(arg1.file);
  if (result) throw Error(result);
  let value = await Lin(arg1.file);
  Rin(value);
  let value2 = await arg1.backend.resolveAttachmentAuth(),
    { reference, upload } = await Bin({
      auth: value2,
      draftToken: arg1.draftToken,
      file: arg1.file,
      dimensions: value,
      signal: arg1.signal,
    });
  await zin({
    url: upload.url,
    file: arg1.file,
    headers: upload.headers,
    onProgress: arg1.onProgress,
    signal: arg1.signal,
  });
  return Vin({
    auth: value2,
    draftToken: arg1.draftToken,
    attachmentId: reference.id,
    signal: arg1.signal,
  });
}

function Uin(arg1, arg2) {
  let options = {
    draftToken: arg2.draftToken,
  };
  switch (arg1.kind) {
    case `cloud`:
      return tD({
        api: lEt,
        pathParams: {
          id: arg1.shareId,
          referenceId: arg2.attachmentId,
        },
        body: options,
        config: TF(arg1),
      });
    case `anonymous`:
      return tD({
        api: qTt,
        pathParams: {
          token: arg1.shareToken,
          referenceId: arg2.attachmentId,
        },
        body: options,
        config: {
          baseUrl: arg1.webHostName,
          credentials: `include`,
        },
      });
    case `owner`:
      return tD({
        api: XTt,
        pathParams: {
          referenceId: arg2.attachmentId,
        },
        body: options,
        config: {
          baseUrl: apiHostName,
          authToken: arg1.authToken,
        },
      });
  }
}

async function Win(arg1) {
  let value = await Uin(await arg1.backend.resolveAttachmentAuth(), arg1);
  if (!value.ok && value.status !== 404)
    throw new rD(`Failed to remove attachment (${value.status})`, value.status);
}

async function Gin(arg1) {
  let value = await arg1.backend.resolveAttachmentAuth();
  if (value.kind === `anonymous`) {
    let value2 = arg1.size === void 0 ? `` : `?size=${arg1.size}`;
    return `${value.webHostName}/s/${encodeURIComponent(value.shareToken)}/references/${arg1.attachmentId}${value2}`;
  }
  if (value.kind === `cloud`) {
    let { url } = await iD(
      await tD({
        api: uEt,
        pathParams: {
          id: value.shareId,
          referenceId: arg1.attachmentId,
        },
        queryParams: {
          format: `url`,
          size: arg1.size,
        },
        body: void 0,
        config: TF(value, arg1.signal),
      }),
      uEt.responseSchema,
    );
    return url;
  }
  return JEt(
    {
      baseUrl: apiHostName,
      authToken: value.authToken,
      signal: arg1.signal,
    },
    {
      referenceId: arg1.attachmentId,
      size: arg1.size,
    },
  );
}

var Kin = 64;
var EF = new Map();
var qin = new Map();
function Jin(arg1, arg2) {
  return `${arg1}:${arg2 ?? `full`}`;
}

function Yin(arg1, arg2) {
  EF.delete(arg1);
  EF.set(arg1, arg2);
}

function Xin(arg1) {
  for (let value of EF.values()) if (value === arg1) return true;
  return false;
}

function Zin(arg1, arg2) {
  let result = EF.get(arg1);
  for (
    EF.delete(arg1),
      result !== void 0 && result !== arg2 && !Xin(result) && URL.revokeObjectURL(result),
      EF.set(arg1, arg2);
    EF.size > Kin;

  ) {
    let value = EF.keys().next().value;
    if (value === void 0) break;
    let result2 = EF.get(value);
    EF.delete(value);
    result2 !== void 0 && !Xin(result2) && URL.revokeObjectURL(result2);
  }
  return arg2;
}

function Qin(arg1, arg2) {
  let result = Jin(arg1, arg2),
    result2 = EF.get(result);
  if (result2 !== void 0) return (Yin(result, result2), result2);
}

async function $in(arg1) {
  let result = Jin(arg1.attachmentId, arg1.size),
    result2 = EF.get(result);
  if (result2 !== void 0) return (Yin(result, result2), result2);
  let result3 = qin.get(result);
  if (result3) return result3;
  let result4 = (async () => {
    try {
      let value = await Gin({
          backend: arg1.backend,
          attachmentId: arg1.attachmentId,
          size: arg1.size,
          signal: arg1.signal,
        }),
        value2 = await fetch(value, {
          signal: arg1.signal,
        });
      if (!value2.ok) throw new rD(`Failed to download attachment (${value2.status})`, value2.status);
      let value3 = await value2.blob(),
        result5 = URL.createObjectURL(value3);
      return Zin(result, result5);
    } catch (error) {
      if (arg1.size === void 0) throw error;
      let value = await $in({
        backend: arg1.backend,
        attachmentId: arg1.attachmentId,
        signal: arg1.signal,
      });
      return Zin(result, value);
    }
  })().finally(() => {
    qin.delete(result);
  });
  qin.set(result, result4);
  return result4;
}

async function ean(arg1) {
  let value = await Gin({
      backend: arg1.backend,
      attachmentId: arg1.attachment.id,
    }),
    value2 = await fetch(value);
  if (!value2.ok) throw new rD(`Failed to download attachment (${value2.status})`, value2.status);
  let value3 = await value2.blob();
  return new File([value3], arg1.fileName, {
    type: arg1.attachment.mimeType || value3.type,
  });
}

var tan = 340;
var DF = 12;
var nan = 24;
var ran = 24;
var ian = 5;
var OF = 8;
var aan = class {
  constructor(arg1) {
    this.number = 0;
    this.mounted = false;
    this.element = void 0;
    this.dragHit = void 0;
    this.layerX = NaN;
    this.layerY = NaN;
    this.placedX = NaN;
    this.placedY = NaN;
    this.thread = arg1;
    this.key = arg1.key;
  }
  get isDraft() {
    return this.thread.comments.length === 0;
  }
  attach(arg1) {
    this.element !== arg1 &&
      ((this.element = arg1), (this.placedX = NaN), (this.placedY = NaN), this.applyTransform());
  }
  place(arg1, arg2) {
    this.layerX = arg1;
    this.layerY = arg2;
    this.applyTransform();
  }
  applyTransform() {
    this.element &&
      !Number.isNaN(this.layerX) &&
      (this.placedX !== this.layerX || this.placedY !== this.layerY) &&
      ((this.placedX = this.layerX),
      (this.placedY = this.layerY),
      (this.element.style.transform = `translate3d(${this.layerX - 12}px, ${this.layerY - 12}px, 0)`));
  }
};
function oan(arg1) {
  return {
    parent: arg1.node.path,
    x: arg1.x,
    y: arg1.y,
  };
}

function san(arg1, arg2) {
  let value = arg1;
  for (; value && value !== arg2; ) {
    if (value instanceof HTMLElement) {
      let overflowY = getComputedStyle(value).overflowY;
      if ((overflowY === `auto` || overflowY === `scroll`) && value.scrollHeight > value.clientHeight)
        return true;
    }
    value = value.parentElement;
  }
  return false;
}

var can = class extends Qe.default {
  constructor(arg1, arg2) {
    super();
    this.state = {
      mountedMarkers: [],
      draggingThreadKey: void 0,
    };
    this.markers = new Map();
    this.threads = [];
    this.mountedDirty = false;
    this.visibleBounds = new Q4();
    this.overlayRoot = void 0;
    this.worldLayer = void 0;
    this.popover = void 0;
    this.popoverX = NaN;
    this.popoverY = NaN;
    this.popoverOffsetY = 0;
    this.enabled = true;
    this.selectedThreadKey = void 0;
    this.gesture = void 0;
    this.subscribe = (arg12) => (
      this.on(`change`, arg12),
      () => {
        this.off(`change`, arg12);
      }
    );
    this.getState = () => this.state;
    this.onCreateDraft = (arg12) => {
      let result = lin(this.store.backend.shareStatus);
      result == null ? this.store.setDraft(oan(arg12)) : Qj(result);
    };
    this.onDismiss = () => {
      this.store.select(void 0);
    };
    this.onToolChange = () => {
      this.store.select(void 0);
    };
    this.onStoreChange = () => {
      let state = this.store.state,
        value = false;
      this.threads !== state.canvasThreads && (this.setThreads(state.canvasThreads), (value = true));
      this.selectedThreadKey !== state.selectedThreadKey &&
        ((this.selectedThreadKey = state.selectedThreadKey),
        (this.sceneManager.commentManager.open = state.selectedThreadKey != null),
        (this.popoverOffsetY = 0),
        (value = true));
      value && this.sync();
    };
    this.onWheel = (arg12) => {
      let overlayRoot = this.overlayRoot,
        target = arg12.target;
      overlayRoot &&
        !arg12.ctrlKey &&
        !arg12.metaKey &&
        target instanceof Element &&
        san(target, overlayRoot) &&
        arg12.stopPropagation();
    };
    this.onClick = (arg12) => {
      this.markerAt(arg12.target) && (arg12.stopPropagation(), arg12.preventDefault());
    };
    this.onPointerDown = (arg12) => {
      let result = this.markerAt(arg12.target),
        input = this.sceneManager.input;
      if (!result || !input || arg12.button !== 0) return;
      arg12.stopPropagation();
      arg12.preventDefault();
      result.element?.setPointerCapture(arg12.pointerId);
      let result2 = input.pagePositionToCanvas(arg12.clientX, arg12.clientY),
        result3 = this.worldPoint(result),
        value = result3 ? this.sceneManager.camera.toScreen(result3.x, result3.y) : result2;
      this.gesture = {
        marker: result,
        pointerId: arg12.pointerId,
        start: {
          x: arg12.clientX,
          y: arg12.clientY,
        },
        grabOffset: n3(result2, value),
        draggable: this.canDrag(result),
        dragging: false,
      };
    };
    this.onPointerMove = (arg12) => {
      let gesture = this.gesture,
        input = this.sceneManager.input;
      if (!gesture || !input || gesture.pointerId !== arg12.pointerId || !gesture.draggable) return;
      if (!gesture.dragging) {
        if (
          e3(
            {
              x: arg12.clientX,
              y: arg12.clientY,
            },
            gesture.start,
          ) <
          ian ** 2
        )
          return;
        gesture.dragging = true;
        this.setState({
          draggingThreadKey: gesture.marker.key,
        });
      }
      arg12.stopPropagation();
      arg12.preventDefault();
      let result = n3(input.pagePositionToCanvas(arg12.clientX, arg12.clientY), gesture.grabOffset),
        result2 = this.sceneManager.camera.toWorld(result.x, result.y),
        result3 = this.sceneManager.commentManager.hitTest(result2.x, result2.y);
      gesture.marker.dragHit = result3;
      this.sceneManager.setHighlight(result3.node);
      this.sync();
    };
    this.onPointerUp = (arg12) => {
      let gesture = this.gesture;
      if (!gesture || gesture.pointerId !== arg12.pointerId) return;
      this.gesture = void 0;
      arg12.stopPropagation();
      let marker = gesture.marker,
        key = marker.key;
      try {
        marker.element?.releasePointerCapture(arg12.pointerId);
      } catch {}
      if (!gesture.dragging) {
        this.selectedThreadKey === key ? this.store.select(void 0) : this.store.select(key);
        return;
      }
      this.sceneManager.setHighlight();
      this.setState({
        draggingThreadKey: void 0,
      });
      let dragHit = marker.dragHit;
      if (dragHit == null) {
        this.sync();
        return;
      }
      let result = oan(dragHit);
      marker.isDraft
        ? ((marker.dragHit = void 0), this.store.moveDraft(result))
        : this.store.moveThread({
            threadKey: key,
            target: result,
          });
    };
    this.sync = () => {
      let camera = this.sceneManager.camera,
        zoom = camera.zoom;
      if (
        (this.overlayRoot && ((this.overlayRoot.scrollTop = 0), (this.overlayRoot.scrollLeft = 0)),
        this.worldLayer)
      ) {
        let worldTransform = camera.worldTransform;
        this.worldLayer.style.transform = `translate3d(${worldTransform.tx}px, ${worldTransform.ty}px, 0)`;
      }
      this.visibleBounds.copyFrom(camera.renderBounds);
      this.visibleBounds.inflate(ran / zoom);
      let value = false,
        value2;
      for (let value3 of this.markers.values()) {
        let result = this.worldPoint(value3),
          value4 = false;
        if (result && this.enabled) {
          let value5 = value3.key === this.selectedThreadKey;
          value4 = value5 || this.visibleBounds.containsPoint(result.x, result.y);
          value3.place(result.x * zoom, result.y * zoom);
          value5 && (value2 = result);
        }
        value3.mounted !== value4 && ((value3.mounted = value4), (value = true));
      }
      if ((value2 && this.placePopover(value2), value || this.mountedDirty)) {
        this.mountedDirty = false;
        let items = [];
        for (let value3 of this.markers.values()) value3.mounted && items.push(value3);
        this.setState({
          mountedMarkers: items,
        });
      }
    };
    this.sceneManager = arg1;
    this.store = arg2;
  }
  mount(arg1) {
    this.overlayRoot = arg1.overlayRoot;
    this.worldLayer = arg1.worldLayer;
    this.popover = arg1.popover;
    this.popoverX = NaN;
    this.popoverY = NaN;
    let overlayRoot = arg1.overlayRoot;
    overlayRoot.addEventListener(`pointerdown`, this.onPointerDown);
    overlayRoot.addEventListener(`pointermove`, this.onPointerMove);
    overlayRoot.addEventListener(`pointerup`, this.onPointerUp);
    overlayRoot.addEventListener(`pointercancel`, this.onPointerUp);
    overlayRoot.addEventListener(`click`, this.onClick);
    overlayRoot.addEventListener(`wheel`, this.onWheel);
    this.sceneManager.eventEmitter.on(`afterUpdate`, this.sync);
    this.sceneManager.eventEmitter.on(`containerResize`, this.sync);
    this.sceneManager.eventEmitter.on(`activePageChange`, this.sync);
    this.sceneManager.eventEmitter.on(`comments:createDraft`, this.onCreateDraft);
    this.sceneManager.eventEmitter.on(`comments:dismiss`, this.onDismiss);
    this.sceneManager.eventEmitter.on(`toolChange`, this.onToolChange);
    this.store.on(`change`, this.onStoreChange);
    this.onStoreChange();
  }
  unmount() {
    let overlayRoot = this.overlayRoot;
    overlayRoot &&
      (overlayRoot.removeEventListener(`pointerdown`, this.onPointerDown),
      overlayRoot.removeEventListener(`pointermove`, this.onPointerMove),
      overlayRoot.removeEventListener(`pointerup`, this.onPointerUp),
      overlayRoot.removeEventListener(`pointercancel`, this.onPointerUp),
      overlayRoot.removeEventListener(`click`, this.onClick),
      overlayRoot.removeEventListener(`wheel`, this.onWheel));
    this.sceneManager.commentManager.open = false;
    this.sceneManager.eventEmitter.off(`afterUpdate`, this.sync);
    this.sceneManager.eventEmitter.off(`containerResize`, this.sync);
    this.sceneManager.eventEmitter.off(`activePageChange`, this.sync);
    this.sceneManager.eventEmitter.off(`comments:createDraft`, this.onCreateDraft);
    this.sceneManager.eventEmitter.off(`comments:dismiss`, this.onDismiss);
    this.sceneManager.eventEmitter.off(`toolChange`, this.onToolChange);
    this.store.off(`change`, this.onStoreChange);
    this.overlayRoot = void 0;
    this.worldLayer = void 0;
    this.popover = void 0;
  }
  setEnabled(arg1) {
    this.enabled !== arg1 && ((this.enabled = arg1), arg1 || this.store.select(void 0), this.sync());
  }
  markerFor(arg1) {
    if (arg1 != null) return this.markers.get(arg1);
  }
  worldPoint(arg1) {
    let commentManager = this.sceneManager.commentManager,
      dragHit = arg1.dragHit;
    if (dragHit) return commentManager.worldPoint(dragHit.node, dragHit.x, dragHit.y);
    let target = arg1.thread.target,
      result = vD(this.sceneManager, target);
    if (result != null && this.sceneManager.isOnActivePage(result))
      return commentManager.worldPoint(result, target.x, target.y);
  }
  revealThread(arg1) {
    this.store.select(arg1);
    let result = this.markers.get(arg1);
    if (result == null) return;
    let result2 = vD(this.sceneManager, result.thread.target);
    result2 != null && this.sceneManager.showPageOf(result2);
    this.sceneManager.scenegraph.updateLayout();
    let result3 = this.worldPoint(result);
    result3 != null &&
      this.sceneManager.camera.ensureVisible(new Q4(result3.x, result3.y, result3.x, result3.y), {
        padding: 36,
        animate: true,
      });
  }
  anchorPopover() {
    let result = this.markerFor(this.selectedThreadKey),
      firstElementChild = this.popover?.firstElementChild;
    if (!result || !(firstElementChild instanceof HTMLElement)) return;
    let result2 = this.worldPoint(result);
    if (!result2) return;
    let camera = this.sceneManager.camera,
      result3 = camera.toScreen(result2.x, result2.y),
      offsetHeight = firstElementChild.offsetHeight,
      value = result3.y - nan,
      value2 = camera.screenHeight - OF - offsetHeight,
      number = 0;
    value > value2 && (number = value2 - value);
    value + number < OF && (number = OF - value);
    this.popoverOffsetY = number;
    this.placePopover(result2);
  }
  setState(arg1) {
    this.state = {
      ...this.state,
      ...arg1,
    };
    this.emit(`change`);
  }
  setThreads(arg1) {
    let value = new Map();
    for (let number = 0; number < arg1.length; number++) {
      let value2 = arg1[number],
        result = this.markers.get(value2.key);
      result ??= new aan(value2);
      result.thread = value2;
      result.number = number + 1;
      result.dragHit &&
        value2.key !== this.state.draggingThreadKey &&
        xin(value2.target, oan(result.dragHit)) &&
        (result.dragHit = void 0);
      value.set(value2.key, result);
    }
    this.threads = arg1;
    this.markers = value;
    this.mountedDirty = true;
  }
  markerAt(arg1) {
    if (!(arg1 instanceof Element)) return;
    let value = arg1.closest(`[data-thread-id]`)?.getAttribute(`data-thread-id`);
    if (value != null) return this.markers.get(value);
  }
  canDrag(arg1) {
    let value = arg1.thread.comments[0];
    if (value === void 0) return arg1.isDraft;
    let backend = this.store.backend;
    return backend.canManageThreads || backend.isOwnComment(value);
  }
  placePopover(arg1) {
    if (!this.popover) return;
    let camera = this.sceneManager.camera,
      zoom = camera.zoom,
      result = camera.toScreen(arg1.x, arg1.y),
      value = arg1.x * zoom,
      value2 = arg1.y * zoom,
      value3 = result.x + 12 + DF + tan <= camera.screenWidth - OF,
      value4 = result.x - 12 - DF - tan >= OF,
      value5 = value3 || !value4 ? value + 12 + DF : value - 12 - DF - tan,
      value6 = value2 - nan + this.popoverOffsetY;
    (this.popoverX !== value5 || this.popoverY !== value6) &&
      ((this.popoverX = value5),
      (this.popoverY = value6),
      (this.popover.style.transform = `translate3d(${value5}px, ${value6}px, 0)`));
  }
};

export { $in, Ein, Hin, Iin, Min, Nin, Qin, Tin, Win, can, ean, kin };
