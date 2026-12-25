import { Logger, Q_, cue } from "../runtime.js";

var browserLogger = new Logger(`pencil-editor:browser`);
var fde = `persist:pencil-browser-view`;
var t1 = (function (arg1) {
  arg1[(arg1.Sidebar = 0)] = `Sidebar`;
  arg1[(arg1.Stage = 1)] = `Stage`;
  return arg1;
})({});
var n1 = class extends Error {
  constructor() {
    super(`The capture staging was aborted.`);
    this.name = `CaptureStagingAbortedError`;
  }
};
function pde(arg1) {
  return {
    width: Math.max(64, Math.floor(window.innerWidth / arg1)),
    height: Math.max(64, Math.floor(window.innerHeight / arg1)),
  };
}

function r1(arg1) {
  return !!arg1 && arg1 !== `about:blank`;
}

var mde = 2;
var hde = 4e6;
var gde = class {
  get isDOMReady() {
    return this.contentsId !== void 0;
  }
  constructor(arg1, arg2, arg3) {
    this.ipc = arg1;
    this.webview = void 0;
    this.contentsId = void 0;
    this.disposed = false;
    this.restoredScroll = false;
    this.pickerLabels = [];
    this.pickerLabelScale = 1;
    this.pickerLabelsVisible = false;
    this.lastClip = ``;
    this.lastTransform = ``;
    this.lastWidth = -1;
    this.lastHeight = -1;
    this.feedEnabled = false;
    this.loading = false;
    this.loadEndedAt = 0;
    this.loadFailed = false;
    this.handleStartNavigation = (arg12) => {
      let value = arg12;
      this.disposed ||
        value.isMainFrame === false ||
        value.isInPlace ||
        ((this.loading = true),
        (this.loadFailed = false),
        this.onLoadingChange(true),
        this.notifyState());
    };
    this.handleFailLoad = (arg12) => {
      let value = arg12;
      value.isMainFrame !== false &&
        ((this.loading = false),
        (this.loadEndedAt = Date.now()),
        value.errorCode !== -3 && (this.loadFailed = true),
        this.onLoadingChange(false),
        this.notifyState(),
        value.errorCode !== -3 &&
          (this.settleReady(),
          this.settleLoadWait({
            error: `Could not load ${value.validatedURL || `the page`} (${value.errorDescription || `unknown error`}).`,
          })));
    };
    this.handleDidFinishLoad = () => {
      this.loading = false;
      this.loadEndedAt = Date.now();
      this.onLoadingChange(false);
      this.notifyState();
      this.settleLoadWait({});
      this.settleReady();
    };
    this.handleDomReady = () => {
      if (this.disposed || !this.webview) return;
      try {
        this.contentsId = this.webview.getWebContentsId();
      } catch (error) {
        browserLogger.warn(`Failed to read browser webview webContents id:`, error);
        return;
      }
      this.ipc.notify(`browser-node:webview-ready`, {
        webContentsId: this.contentsId,
        opensLinksOnCanvas: this.opensLinksOnCanvas(),
      });
      this.syncZoomOwner();
      let result = Promise.resolve();
      if (!this.restoredScroll) {
        this.restoredScroll = true;
        let result2 = this.initialScroll();
        result2 &&
          (result2.x !== 0 || result2.y !== 0) &&
          (result = this.restoreScroll(result2.x, result2.y));
      }
      this.onDomReady(result);
      this.settleReady();
    };
    this.handleDidFrameNavigate = () => {
      this.disposed || this.syncZoomOwner();
    };
    this.handleDidNavigate = (arg12) => {
      this.setPickerLabels([]);
      let url = arg12.url;
      !this.disposed && r1(url) && (this.onNavigated(url), (this.pageUrl = url), this.notifyState());
    };
    this.handleDidNavigateInPage = (arg12) => {
      let value = arg12;
      value.isMainFrame !== false &&
        r1(value.url) &&
        (this.onNavigated(value.url), (this.pageUrl = value.url), this.notifyState());
    };
    this.handleWebviewMessage = (arg12) => {
      if (this.disposed) return;
      let value = arg12;
      if (value.channel) {
        if (value.channel === `browser-node:navigate`) {
          let value2 = (value.args ?? [])[0];
          (value2 === `back` || value2 === `forward`) && this.navigate(value2);
        } else this.onWebviewChannel(value.channel, (value.args ?? [])[0]);
      }
    };
    this.staged = false;
    this.stagingAborted = false;
    this.clipElement = document.createElement(`div`);
    let style = this.clipElement.style;
    style.position = `absolute`;
    style.left = `0`;
    style.top = `0`;
    style.overflow = `hidden`;
    style.pointerEvents = `none`;
    style.zIndex = String(arg3);
    this.stackLevel = arg3;
    this.container = document.createElement(`div`);
    let style2 = this.container.style;
    style2.position = `absolute`;
    style2.left = `0`;
    style2.top = `0`;
    style2.transformOrigin = `0 0`;
    style2.overflow = `hidden`;
    style2.pointerEvents = `none`;
    this.clipElement.appendChild(this.container);
    arg2.appendChild(this.clipElement);
  }
  get webContentsId() {
    return this.contentsId;
  }
  get isLoadingPage() {
    return this.loading;
  }
  get appliedDevice() {
    return this.appliedDeviceId;
  }
  awaitNextLoad(value = 2e4) {
    this.settleLoadWait({
      error: `The load was superseded.`,
    });
    return new Promise((arg1) => {
      let result = window.setTimeout(() => {
        this.settleLoadWait({
          error: `The page did not finish loading in time.`,
        });
      }, value);
      this.pendingLoad = {
        resolve: arg1,
        timer: result,
      };
    });
  }
  whenPageReady(value = 15e3) {
    return this.isPageReady
      ? Promise.resolve()
      : ((this.ready ??= Promise.withResolvers()),
        Promise.race([this.ready.promise, new Promise((arg1) => window.setTimeout(arg1, value))]));
  }
  get isPageReady() {
    return !this.webview || (this.contentsId != null && !this.loading);
  }
  settleReady() {
    this.isPageReady && (this.ready?.resolve(), (this.ready = void 0));
  }
  settleLoadWait(arg1) {
    let pendingLoad = this.pendingLoad;
    pendingLoad &&
      ((this.pendingLoad = void 0), window.clearTimeout(pendingLoad.timer), pendingLoad.resolve(arg1));
  }
  pickerState() {
    return {
      picking: false,
      pick: void 0,
    };
  }
  getPageState() {
    let value = this.isDOMReady ? this.webview : void 0,
      result = this.pickerState();
    return {
      url: this.pageUrl ?? ``,
      title: value?.getTitle() ?? ``,
      loading: this.loading,
      canGoBack: value?.canGoBack() ?? false,
      canGoForward: value?.canGoForward() ?? false,
      pickerActive: result.picking,
      pick: result.pick,
      capture: this.capture,
    };
  }
  notifyState() {
    this.stateListener?.(this.getPageState());
  }
  loadUrl(arg1) {
    r1(arg1) && this.navigateTo(arg1, false);
  }
  navigateTo(arg1, arg2) {
    this.pageUrl = arg1;
    this.webview
      ? ((this.webview.src = Q_(arg1)), (this.loading = true))
      : this.createWebview(arg1, arg2);
    this.notifyState();
  }
  navigate(arg1) {
    let webview = this.webview;
    webview &&
      (arg1 === `reload`
        ? webview.reload()
        : arg1 === `back` && webview.canGoBack()
          ? webview.goBack()
          : arg1 === `forward` && webview.canGoForward() && webview.goForward());
  }
  applyGeometry(arg1, arg2, arg3, arg4) {
    let text = `${arg1.x},${arg1.y},${arg1.width},${arg1.height}`;
    if (text !== this.lastClip) {
      this.lastClip = text;
      let style = this.clipElement.style;
      style.transform = `translate(${arg1.x}px, ${arg1.y}px)`;
      style.width = `${Math.max(0, arg1.width)}px`;
      style.height = `${Math.max(0, arg1.height)}px`;
    }
    (arg3 !== this.lastWidth || arg4 !== this.lastHeight) &&
      ((this.lastWidth = arg3),
      (this.lastHeight = arg4),
      (this.container.style.width = `${Math.max(0, arg3)}px`),
      (this.container.style.height = `${Math.max(0, arg4)}px`));
    arg2 !== this.lastTransform &&
      ((this.lastTransform = arg2),
      this.pickerLabelsVisible && this.updatePickerLabelScale(),
      this.shouldApplyGeometry && (this.container.style.transform = arg2));
  }
  setPickerLabels(arg1) {
    if (!this.disposed) {
      this.pickerLabelsVisible = arg1.length > 0;
      this.pickerLabelsVisible && this.updatePickerLabelScale();
      for (let number = 0; number < arg1.length; number++) {
        let value = this.pickerLabels[number];
        value ||
          ((value = document.createElement(`div`)),
          (value.style.cssText = `position:absolute;z-index:1;pointer-events:none;white-space:nowrap;color:#fff;transform:translate(-50%,-50%);font-family:Inter,-apple-system,BlinkMacSystemFont,system-ui,sans-serif;font-weight:500;font-variant-numeric:tabular-nums;`),
          value.setAttribute(`data-pencil-spacing-label`, ``),
          this.container.appendChild(value),
          this.pickerLabels.push(value));
        value.textContent = String(Math.round(arg1[number].value * 100) / 100);
        value.style.backgroundColor = cue(arg1[number].kind);
        value.style.left = `${arg1[number].x}px`;
        value.style.top = `${arg1[number].y}px`;
        value.style.display = `block`;
        this.stylePickerLabel(value);
      }
      for (let value = arg1.length; value < this.pickerLabels.length; value++)
        this.pickerLabels[value].style.display = `none`;
    }
  }
  updatePickerLabelScale() {
    let value = new DOMMatrix(this.lastTransform || void 0);
    this.pickerLabelScale = Math.hypot(value.a, value.b) || 1;
    for (let value2 of this.pickerLabels) this.stylePickerLabel(value2);
  }
  stylePickerLabel(arg1) {
    let pickerLabelScale = this.pickerLabelScale;
    arg1.style.fontSize = `${11 / pickerLabelScale}px`;
    arg1.style.lineHeight = `${12 / pickerLabelScale}px`;
    arg1.style.padding = `${1 / pickerLabelScale}px ${4 / pickerLabelScale}px`;
    arg1.style.borderRadius = `${3 / pickerLabelScale}px`;
  }
  setStackLevel(arg1) {
    this.stackLevel = arg1;
    this.stagingRestore || (this.clipElement.style.zIndex = String(arg1));
  }
  invalidateGeometry() {
    this.lastTransform = ``;
    this.lastClip = ``;
  }
  createWebview(arg1, arg2) {
    let result = document.createElement(`webview`);
    result.setAttribute(`partition`, fde);
    let value = arg2 ? this.pageStateKey() : void 0;
    result.setAttribute(
      `webpreferences`,
      `scrollBounce=yes,restore=${arg2 ? `yes` : `no`}${value ? `,pageStateKey=${encodeURIComponent(value)}` : ``}`,
    );
    result.setAttribute(`allowpopups`, ``);
    result.style.width = `100%`;
    result.style.height = `100%`;
    result.style.border = `none`;
    result.style.background = `#ffffff`;
    result.addEventListener(`dom-ready`, this.handleDomReady);
    result.addEventListener(`did-start-navigation`, this.handleStartNavigation);
    result.addEventListener(`did-fail-load`, this.handleFailLoad);
    result.addEventListener(`did-finish-load`, this.handleDidFinishLoad);
    result.addEventListener(`did-navigate`, this.handleDidNavigate);
    result.addEventListener(`did-frame-navigate`, this.handleDidFrameNavigate);
    result.addEventListener(`did-navigate-in-page`, this.handleDidNavigateInPage);
    result.addEventListener(`ipc-message`, this.handleWebviewMessage);
    this.pageUrl = arg1;
    result.src = Q_(arg1);
    this.loading = true;
    this.container.appendChild(result);
    this.webview = result;
  }
  dropWebview() {
    this.webview &&
      (this.settleLoadWait({
        error: `The page was closed.`,
      }),
      this.setSnapshotFeed(false),
      this.setPickerLabels([]),
      this.webview.remove(),
      (this.webview = void 0),
      this.settleReady(),
      (this.contentsId = void 0),
      (this.pageUrl = void 0),
      (this.appliedDeviceId = void 0),
      (this.restoredScroll = false));
  }
  applyWebviewSettings(arg1, arg2) {
    if (this.contentsId == null) return;
    let value = arg1 ?? `responsive`;
    (arg2 || value !== this.appliedDeviceId) &&
      ((this.appliedDeviceId = value),
      this.ipc.notify(`browser-node:set-device`, {
        webContentsId: this.contentsId,
        deviceId: value,
      }));
  }
  invalidateWebview() {
    this.contentsId != null &&
      this.ipc.notify(`browser-node:invalidate`, {
        webContentsId: this.contentsId,
      });
  }
  awaitPresented() {
    return this.contentsId == null || !this.canCapturePage()
      ? Promise.resolve()
      : this.ipc
          .request(`browser-node:await-presented`, {
            webContentsId: this.contentsId,
          })
          .catch(() => {});
  }
  awaitPainted() {
    return this.contentsId == null
      ? Promise.resolve()
      : this.ipc
          .request(`browser-node:await-painted`, {
            webContentsId: this.contentsId,
          })
          .catch(() => {});
  }
  setScroll(arg1, arg2) {
    this.contentsId != null &&
      this.ipc.notify(`browser-node:set-scroll`, {
        webContentsId: this.contentsId,
        x: arg1,
        y: arg2,
      });
  }
  async restoreScroll(arg1, arg2) {
    this.contentsId != null &&
      (await this.ipc
        .request(`browser-node:restore-scroll`, {
          webContentsId: this.contentsId,
          x: arg1,
          y: arg2,
        })
        .catch(() => void 0));
  }
  async readScroll(arg1) {
    if (this.contentsId == null) return arg1;
    try {
      return (
        (await this.ipc.request(`browser-node:get-scroll`, {
          webContentsId: this.contentsId,
        })) ?? arg1
      );
    } catch {
      return arg1;
    }
  }
  canCapturePage() {
    let value = this.visibleElementRect() ?? {
        width: this.lastWidth,
        height: this.lastHeight,
      },
      value2 = this.manager?.skiaRenderer.canvas.grContext?.maxTextureSize() ?? 8192;
    return Math.max(value.width, value.height) * (window.devicePixelRatio || 1) <= value2;
  }
  async capturePage(arg1) {
    if (this.contentsId == null || !this.canCapturePage()) return null;
    let value = await this.ipc.request(`browser-node:capture-page`, {
      webContentsId: this.contentsId,
      rect: arg1,
    });
    return value
      ? {
          pixels: await (await fetch(value.url)).arrayBuffer(),
          width: value.width,
          height: value.height,
          colorSpace: value.colorSpace,
        }
      : null;
  }
  async captureStillBand(arg1) {
    if (this.contentsId == null || !this.canCapturePage()) return null;
    let value = await this.ipc.request(`browser-node:capture-still-band`, {
      webContentsId: this.contentsId,
      rect: arg1,
    });
    if (!value) return null;
    let value2 = await (await fetch(value.url)).arrayBuffer();
    return {
      width: value.width,
      height: value.height,
      colorSpace: value.colorSpace,
      bytes: value2,
    };
  }
  visibleElementRect() {
    let value = this.container.style.transform
      .match(/matrix\(([^)]*)\)/)?.[1]
      .split(`,`)
      .map(Number);
    if (!value || value.length !== 6) return;
    let [value2, value3, value4, value5, value6, value7] = value,
      style = this.container.style,
      value8 = Number.parseFloat(style.width) || 0,
      value9 = Number.parseFloat(style.height) || 0;
    if (Math.abs(value3) * value9 >= 1 || Math.abs(value4) * value8 >= 1) return;
    let value10 = Number.parseFloat(this.clipElement.style.width) || 0,
      value11 = Number.parseFloat(this.clipElement.style.height) || 0,
      result = Math.floor(Math.max(0, -value6 / value2)),
      result2 = Math.floor(Math.max(0, -value7 / value5)),
      result3 = Math.ceil(Math.min(value8, (value10 - value6) / value2)),
      result4 = Math.ceil(Math.min(value9, (value11 - value7) / value5));
    if (!(result3 - result < 1 || result4 - result2 < 1))
      return {
        x: result,
        y: result2,
        width: result3 - result,
        height: result4 - result2,
      };
  }
  get shouldApplyGeometry() {
    return !this.staged;
  }
  abortCaptureStaging() {
    return this.staged ? ((this.stagingAborted = true), this.stagingAbort?.(), true) : false;
  }
  async abortableWait(arg1) {
    if (this.stagingAborted) throw new n1();
    let value = new Promise((arg12) => {
        this.stagingAbort = () => arg12(void 0);
      }),
      value2 = await Promise.race([arg1, value]);
    if (((this.stagingAbort = void 0), this.stagingAborted)) throw new n1();
    return value2;
  }
  async setAnimationClock(arg1, arg2) {
    if (arg1 != null)
      try {
        await this.ipc.request(`browser-node:animation-clock`, {
          webContentsId: arg1,
          stopped: arg2,
        });
      } catch (error) {
        browserLogger.warn(`Browser webview animation clock request failed:`, error);
      }
  }
  setCaptureProgress(arg1) {
    this.capture &&
      ((this.capture = {
        ...this.capture,
        progress: Math.min(1, Math.max(0, arg1)),
      }),
      this.notifyState());
  }
  presentedCaptureScale() {
    return this.captureCameraScale() * this.captureTransformZoom() || 1;
  }
  captureClipLimit() {
    return pde(this.presentedCaptureScale());
  }
  captureCameraScale() {
    return 1;
  }
  captureTransformZoom() {
    return 1;
  }
  onSnapshot(arg1) {}
  wantsCaptureBitmap() {
    return true;
  }
  async beforeCaptureStaging() {}
  afterCaptureStaging() {}
  async withCaptureStaging(arg1) {
    let value = window.devicePixelRatio || 1,
      value2 = mde / value,
      handleAction = (arg12) => pde(arg12),
      style = this.container.style,
      value3 = Number.parseFloat(style.width) || 1,
      value4 = Number.parseFloat(style.height) || 1,
      value5 = Number.parseFloat(this.clipElement.style.width) || value3,
      value6 = Number.parseFloat(this.clipElement.style.height) || value4,
      handleAction2 = (arg12) => value3 * arg12 > value5 + 1 || value4 * arg12 > value6 + 1;
    if (!this.webview || this.staged) {
      let result = this.presentedCaptureScale();
      await arg1(handleAction(result), result);
      return;
    }
    this.stagingRestore?.();
    this.staged = true;
    this.stagingAborted = false;
    let number = 0,
      handleAction3 = () => {
        this.manager?.requestFrame();
        number = requestAnimationFrame(handleAction3);
      };
    handleAction3();
    let value7,
      contentsId = this.contentsId,
      items = [],
      handleAction4 = async (arg12) => {
        if ((await this.onSnapshot(arg12), !this.wantsCaptureBitmap())) return;
        let value8 = new VideoFrame(new Uint8Array(arg12.pixels), {
            format: `BGRA`,
            codedWidth: arg12.width,
            codedHeight: arg12.height,
            timestamp: 0,
          }),
          value9;
        try {
          value9 = await this.abortableWait(createImageBitmap(value8));
        } finally {
          value8.close();
        }
        if (!value9) return;
        let rect = arg12.rect;
        items = [
          {
            snapshot: value9,
            region: rect && {
              x: rect.x / value3,
              y: rect.y / value4,
              width: rect.width / value3,
              height: rect.height / value4,
            },
          },
          ...items,
        ];
        this.capture = {
          overlays: items,
          progress: 0,
        };
        this.notifyState();
      };
    try {
      await this.setAnimationClock(contentsId, true);
      let value8,
        result = handleAction2(this.presentedCaptureScale()),
        value9 = result ? this.visibleElementRect() : void 0;
      if (!result || value9)
        try {
          value8 = (await this.capturePage(value9)) ?? void 0;
        } catch {}
      value8 && ((value8.rect = value9), await handleAction4(value8));
      await this.abortableWait(this.beforeCaptureStaging());
      value7 = style.transform;
      let result2 = this.presentedCaptureScale(),
        result3 = handleAction2(result2);
      if (((this.clipElement.style.zIndex = `0`), result3)) {
        let result4 = Math.min(value2, value5 / value3, value6 / value4);
        style.transform = `matrix(${result4}, 0, 0, ${result4}, 0, 0)`;
        this.invalidateWebview();
        await this.abortableWait(
          new Promise((arg12) => requestAnimationFrame(() => arg12())).then(() => this.awaitPresented()),
        );
        let result5 = Math.ceil(value3),
          result6 = Math.ceil(value4),
          result7 = Math.max(1, Math.floor(hde / (result5 * value * value)));
        for (let number2 = 0; number2 < result6; number2 += result7) {
          let options = {
              x: 0,
              y: number2,
              width: result5,
              height: Math.min(result7, result6 - number2),
            },
            value10 = await this.abortableWait(this.captureStillBand(options).catch(() => null));
          if (!value10) break;
          await handleAction4({
            pixels: value10.bytes,
            width: value10.width,
            height: value10.height,
            colorSpace: value10.colorSpace,
            rect: options,
          });
        }
      }
      (value2 !== result2 || result3) &&
        ((style.transform = `matrix(${value2}, 0, 0, ${value2}, 0, 0)`),
        this.invalidateWebview(),
        await this.abortableWait(
          new Promise((arg12) => requestAnimationFrame(() => arg12())).then(() => this.awaitPresented()),
        ));
      await arg1(handleAction(value2), value2);
    } finally {
      cancelAnimationFrame(number);
      this.stagingAbort = void 0;
      await this.setAnimationClock(contentsId, false);
      value7 !== void 0 && (style.transform = value7);
      this.staged = false;
      this.invalidateGeometry();
      this.manager?.requestFrame();
      this.invalidateWebview();
      let value8 = false,
        handleAction5 = () => {
          if (!value8) {
            value8 = true;
            this.stagingRestore = void 0;
            this.clipElement.style.zIndex = String(this.stackLevel);
            this.capture && ((this.capture = void 0), this.notifyState());
            for (let value9 of items) value9.snapshot.close();
            this.afterCaptureStaging();
          }
        };
      this.stagingRestore = handleAction5;
      new Promise((arg12) => requestAnimationFrame(() => arg12()))
        .then(() => this.awaitPresented())
        .then(handleAction5);
    }
  }
  setSnapshotFeed(arg1) {
    this.disposed ||
      this.feedEnabled === arg1 ||
      this.contentsId == null ||
      ((this.feedEnabled = arg1),
      this.ipc.notify(`browser-node:snapshot-feed`, {
        webContentsId: this.contentsId,
        enabled: arg1,
      }));
  }
  requestPicker(arg1) {
    return this.contentsId == null
      ? Promise.resolve()
      : this.ipc
          .request(`browser-node:picker`, {
            webContentsId: this.contentsId,
            ...arg1,
          })
          .catch((error) => {
            browserLogger.warn(`Browser webview picker request failed:`, error);
          });
  }
  notifyPickerZoom(arg1) {
    this.contentsId != null &&
      this.ipc.notify(`browser-node:picker-zoom`, {
        webContentsId: this.contentsId,
        zoom: arg1,
      });
  }
  destroy() {
    this.disposed ||
      (this.settleLoadWait({
        error: `The page was closed.`,
      }),
      (this.disposed = true),
      (this.webview = void 0),
      (this.contentsId = void 0),
      this.settleReady(),
      this.clipElement.remove());
  }
  captureZoom() {
    this.notifyZoomOwner(`browser-node:capture-zoom`);
  }
  releaseZoom() {
    this.notifyZoomOwner(`browser-node:release-zoom`);
  }
  notifyZoomOwner(arg1) {
    this.contentsId != null &&
      this.ipc.notify(arg1, {
        webContentsId: this.contentsId,
      });
  }
  onDomReady(arg1) {}
  pageStateKey() {}
};

export { gde, n1, r1, t1 };
