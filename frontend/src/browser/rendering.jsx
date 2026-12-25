import {
  FS,
  Logger,
  Q4,
  Q6t,
  Q_,
  Xw,
  Zw,
  _de,
  _x,
  e1,
  e7,
  eT,
  gde,
  h7,
  ibt,
  j4,
  lb,
  lw,
  n1,
  nbt,
  r1,
  t1,
  vde,
} from "../runtime.js";

var browserNodeRendererLogger = new Logger(`pencil-editor:browser-node-renderer`);
var abt = 500;
var obt = 300;
var sbt = 3e5;
var cbt = 3e4;
var lbt = 5;
var ubt = 100;
var dbt = 0;
var fbt = 2e4;
var pbt = 5e3;
var mbt = new Set([`url`, `scrollX`, `scrollY`, `pageZoom`, `deviceId`, `width`, `height`]);
var hbt = {
  Escape: h7.Escape,
  Enter: h7.Enter,
  r: h7.R,
  R: h7.R,
  l: h7.L,
  L: h7.L,
};
function gbt(arg1) {
  (arg1.kind === 1 || arg1.kind === 2) && window.clearTimeout(arg1.timer);
}

var _bt = class extends gde {
  panelScale() {
    let placement = this.placement;
    return placement?.viewport && placement.viewport.width > 0
      ? placement.rect.width / placement.viewport.width
      : this.panelZoom;
  }
  constructor(arg1, arg2, arg3, arg4, arg5, arg6) {
    super(arg2.ipc, arg3, 1);
    this.node = arg1;
    this.imageStitcher = arg4;
    this.onParked = arg5;
    this.onReady = arg6;
    this.lastPickerZoom = 1;
    this.revealPending = false;
    this.panelZoom = 1;
    this.holds = 0;
    this.writingBack = 0;
    this.manager = arg2;
  }
  enter(arg1) {
    this.phase && (gbt(this.phase), (this.phase = arg1), this.applyStackLevel());
  }
  applyStackLevel() {
    this.setStackLevel(
      this.placement?.host === t1.Sidebar ? 30 : this.placement?.host === t1.Stage ? 2 : +!this.warming,
    );
    this.invalidateGeometry();
  }
  get warming() {
    let phase = this.phase;
    return phase?.kind === 2 || (phase?.kind === 3 && phase.warmUp);
  }
  focus() {
    this.webview?.focus();
  }
  place(arg1, arg2) {
    let placement = this.placement;
    if (
      arg1 &&
      placement &&
      arg1.host === placement.host &&
      arg1.rect.width === placement.rect.width &&
      arg1.rect.height === placement.rect.height &&
      arg1.viewport?.width === placement.viewport?.width &&
      arg1.viewport?.height === placement.viewport?.height
    )
      ((this.placement = arg1),
        (this.container.style.visibility = ``),
        arg1.interactive !== placement.interactive &&
          (this.container.style.pointerEvents = arg1.interactive ? `auto` : `none`),
        this.sync(arg2));
    else {
      if (
        (arg1 && !placement && arg1.host === t1.Stage && this.wake(),
        (this.placement = arg1),
        (arg1 === void 0) != (placement === void 0) && this.syncZoomOwner(),
        this.invalidateGeometry(),
        arg1)
      )
        ((this.container.style.visibility = ``),
          (this.container.style.pointerEvents = arg1.interactive ? `auto` : `none`),
          this.applyStackLevel(),
          (this.node.isLive = false),
          placement || (this.setMuted(false), this.resumeMedia()));
      else if (placement)
        switch (
          ((this.container.style.pointerEvents = `none`),
          this.applyStackLevel(),
          this.syncWebviewSettings(true),
          placement.host)
        ) {
          case t1.Sidebar:
            ((this.revealPending = this.webview !== void 0),
              this.revealPending || this.clearHandedOff(),
              (this.node.isLive = false));
            break;
          case t1.Stage:
            this.webview?.blur();
            break;
          default: {
            let host = placement.host;
            throw Error(`Unhandled browser host ${host}`);
          }
        }
      this.sync(arg2);
      placement?.host === t1.Stage && !arg1 && this.canShowLive && (this.node.isLive = true);
      this.settlePlacement(arg2);
    }
  }
  hideInSidebar() {
    this.container.style.visibility = `hidden`;
  }
  get isInPanel() {
    return this.placement?.host === t1.Sidebar;
  }
  get isPlaced() {
    return this.placement !== void 0;
  }
  clearHandedOff() {
    this.manager.handedOffBrowserNode === this.node && this.manager.setHandedOffBrowserNode(void 0);
  }
  settlePlacement(arg1) {
    this.settleFrame !== void 0 && cancelAnimationFrame(this.settleFrame);
    this.settleFrame = requestAnimationFrame(() => {
      this.settleFrame = void 0;
      this.disposed ||
        (this.invalidateGeometry(),
        this.sync(arg1),
        this.invalidateWebview(),
        this.revealPending
          ? new Promise((arg12) => requestAnimationFrame(() => arg12()))
              .then(() => this.awaitPresented())
              .then(() => {
                this.disposed ||
                  (this.invalidateWebview(),
                  (this.revealPending = false),
                  this.placement ||
                    (this.clearHandedOff(), this.canShowLive && (this.node.isLive = true)));
              })
          : window.setTimeout(() => {
              this.disposed || this.invalidateWebview();
            }, 150));
    });
  }
  get isLive() {
    return this.node.isLive;
  }
  get pagePainted() {
    return this.isDOMReady && this.pendingPaint === void 0;
  }
  get shouldApplyGeometry() {
    return !this.staged || this.node.isLive;
  }
  sync(arg1) {
    let placement = this.placement,
      value = this.node.properties.resolved.pageZoom ?? 1,
      value2 = placement ? this.panelScale() : value,
      viewport = this.node.viewport,
      result = Math.max(
        0,
        placement ? (placement.viewport?.width ?? placement.rect.width / value2) : viewport.width,
      ),
      result2 = Math.max(
        0,
        placement ? (placement.viewport?.height ?? placement.rect.height / value2) : viewport.height,
      ),
      value3 = placement ? placement.clip : arg1,
      value4;
    if (placement)
      value4 = `matrix(${value2}, 0, 0, ${value2}, ${placement.rect.x - value3.x}, ${placement.rect.y - value3.y})`;
    else if (this.warming) {
      let value5 = this.warmUpScale(value3) * value;
      value4 = `matrix(${value5}, 0, 0, ${value5}, 0, 0)`;
    } else {
      let result3 = this.manager.camera.worldTransform.clone().append(this.node.getWorldMatrix());
      value4 = `matrix(${result3.a * value}, ${result3.b * value}, ${result3.c * value}, ${result3.d * value}, ${result3.tx}, ${result3.ty})`;
    }
    this.applyGeometry(value3, value4, result, result2);
    this.syncWebviewSettings(false);
    this.syncPickerZoom();
  }
  wake() {
    if (this.disposed || this.placement) return Promise.resolve();
    let properties = this.node.properties;
    this.session ??= {
      url: properties.url,
      scroll: {
        x: properties.scrollX ?? 0,
        y: properties.scrollY ?? 0,
      },
    };
    this.node.setCapturing(false);
    let phase = this.phase;
    if (!phase) {
      let url = properties.resolved.url;
      r1(url) && this.createWebview(url, true);
      return Promise.resolve();
    }
    switch (phase.kind) {
      case 0:
        return (this.show(), Promise.resolve());
      case 5:
        return ((phase.deselected = false), phase.shown);
      case 4: {
        let options = {
          kind: 5,
          shown: this.setLifecycleFrozen(false).then(() => this.finishWaking(options)),
          edited: false,
          deselected: false,
        };
        this.enter(options);
        return options.shown;
      }
      case 1:
      case 2:
      case 3:
        return (
          phase.kind === 3 && this.abortCaptureStaging(),
          this.enter({
            kind: 0,
          }),
          this.followUrl(),
          this.show(),
          Promise.resolve()
        );
      default:
        throw Error(`Unhandled page phase ${phase}`);
    }
  }
  finishWaking(arg1) {
    if (!(this.disposed || this.phase !== arg1)) {
      if ((this.resumeMedia(), this.placement))
        this.enter({
          kind: 0,
        });
      else {
        if ((this.followUrl(), arg1.edited)) {
          let resolved = this.node.properties.resolved;
          this.setScroll(resolved.scrollX ?? 0, resolved.scrollY ?? 0);
        }
        this.container.style.visibility = ``;
        arg1.deselected
          ? this.wait(false)
          : (this.enter({
              kind: 0,
            }),
            this.show(),
            this.invalidateWebview());
      }
    }
  }
  show() {
    this.container.style.visibility = ``;
    this.setMuted(false);
    this.canShowLive && (this.node.isLive = true);
  }
  get canShowLive() {
    return (
      this.pagePainted &&
      !this.placement &&
      this.phase?.kind === 0 &&
      !this.revealPending &&
      !this.isStaging
    );
  }
  get isStaging() {
    return this.staged || this.stagingRestore !== void 0;
  }
  freeze(arg1) {
    if (this.disposed || this.placement || this.holds > 0) return;
    let phase = this.phase;
    if (!phase) this.commitSession(void 0);
    else if (phase.kind === 0)
      (arg1 || (this.setSnapshotFeed(false), this.setMuted(true), this.wait(false)),
        this.commitSessionAtPageScroll());
    else if (phase.kind === 5) {
      if ((this.commitSession(void 0), arg1)) return;
      phase.edited ? (phase.deselected = true) : this.park();
    }
  }
  async commitSessionAtPageScroll() {
    let session = this.session;
    if (!session) return;
    this.session = void 0;
    let value =
        this.contentsId == null
          ? null
          : await this.ipc.request(`browser-node:get-scroll`, {
              webContentsId: this.contentsId,
            }),
      value2 = this.session !== void 0;
    this.session = session;
    value2 || this.commitSession(value ?? void 0);
  }
  wait(arg1) {
    let value = this.loading ? fbt : arg1 ? this.loadEndedAt + pbt - Date.now() : pbt,
      handleAction = () => {
        arg1 && this.loadFailed ? this.park() : this.makeStill(arg1);
      };
    if (value <= 0 && !this.isStaging) {
      handleAction();
      return;
    }
    let result = window.setTimeout(() => {
      this.isStaging || handleAction();
    }, value);
    this.enter({
      kind: arg1 ? 2 : 1,
      timer: result,
    });
  }
  park() {
    this.enter({
      kind: 4,
      since: Date.now(),
    });
    this.node.isLive = false;
    this.node.setCapturing(false);
    this.container.style.visibility = `hidden`;
    this.setLifecycleFrozen(true);
    this.onParked();
  }
  get isParked() {
    let kind = this.phase?.kind;
    return kind === 4 || kind === 5;
  }
  unpark() {
    return this.isParked ? this.setLifecycleFrozen(false) : Promise.resolve();
  }
  async setLifecycleFrozen(arg1) {
    if (this.contentsId != null)
      try {
        await this.ipc.request(`browser-node:set-parked`, {
          webContentsId: this.contentsId,
          parked: arg1,
        });
      } catch (error) {
        browserNodeRendererLogger.warn(`Failed to update browser node lifecycle:`, error);
      }
  }
  get isWritingBack() {
    return this.writingBack > 0;
  }
  showsEdits(arg1) {
    if (this.placement) return true;
    let phase = this.phase;
    if (!phase) return arg1 || this.holds > 0;
    switch (phase.kind) {
      case 0:
      case 1:
      case 5:
        return true;
      case 2:
      case 4:
      case 3:
        return false;
      default:
        throw Error(`Unhandled page phase ${phase}`);
    }
  }
  onEdited() {
    let phase = this.phase;
    if (phase?.kind === 3 && !phase.warmUp) (this.abortCaptureStaging(), this.wait(false));
    else if (phase?.kind === 5) phase.edited = true;
    else if (phase?.kind === 1) {
      let resolved = this.node.properties.resolved;
      this.setScroll(resolved.scrollX ?? 0, resolved.scrollY ?? 0);
    }
  }
  writeOwn(arg1) {
    this.writingBack++;
    try {
      arg1();
    } finally {
      this.writingBack--;
    }
  }
  applyEditedUrl(arg1) {
    if (this.disposed || !this.showsEdits(arg1)) return false;
    let url = this.node.properties.resolved.url;
    r1(url)
      ? this.webview
        ? this.showsUrl(url) || ((this.pageUrl = url), (this.webview.src = Q_(url)))
        : this.createWebview(url, false)
      : (this.dropWebview(), this.node.clearSnapshot());
    return true;
  }
  markStillStale(arg1) {
    return this.disposed || this.showsEdits(false)
      ? false
      : (arg1 && this.phase?.kind === 4 && this.dropWebview(), r1(this.node.properties.resolved.url));
  }
  commitSession(arg1) {
    let session = this.session;
    if (this.node.destroyed || !session) return;
    this.session = void 0;
    let properties = this.node.properties,
      url = properties.url,
      value = arg1 ?? {
        x: properties.scrollX ?? 0,
        y: properties.scrollY ?? 0,
      },
      url2 = session.url,
      scroll = session.scroll;
    (url !== url2 || value.x !== scroll.x || value.y !== scroll.y) &&
      this.writeOwn(() => {
        let result = this.manager.scenegraph.beginUpdate();
        if (!result) return;
        result.update(this.node, {
          url: url2,
          scrollX: scroll.x || void 0,
          scrollY: scroll.y || void 0,
        });
        this.manager.scenegraph.commitBlock(result, {
          undo: false,
        });
        let result2 = this.manager.scenegraph.beginUpdate();
        result2 &&
          (result2.update(this.node, {
            url,
            scrollX: value.x || void 0,
            scrollY: value.y || void 0,
          }),
          this.manager.scenegraph.commitBlock(result2, {
            undo: true,
          }));
      });
  }
  createWebview(arg1, arg2) {
    super.createWebview(arg1, arg2);
    this.container.style.visibility = ``;
    this.phase = {
      kind: 0,
    };
    this.node.hasPage = true;
  }
  dropWebview() {
    this.phase &&
      (gbt(this.phase),
      (this.pendingPaint = void 0),
      super.dropWebview(),
      (this.phase = void 0),
      this.applyStackLevel(),
      this.node.clearPageState());
  }
  get frozenSince() {
    let phase = this.phase;
    return phase?.kind === 4 ? phase.since : void 0;
  }
  dropIfIdle(arg1, arg2) {
    let frozenSince = this.frozenSince;
    frozenSince !== void 0 && arg1 - frozenSince >= arg2 && this.dropWebview();
  }
  dropFrozen() {
    this.frozenSince !== void 0 && this.dropWebview();
  }
  retain() {
    this.holds++;
    return this.wake();
  }
  release() {
    this.holds = Math.max(0, this.holds - 1);
  }
  warmUpScale(arg1) {
    let resolved = this.node.properties.resolved;
    return Math.min(
      1,
      arg1.width / Math.max(1, resolved.width),
      arg1.height / Math.max(1, resolved.height),
    );
  }
  async warmUp(arg1) {
    let phase = this.phase;
    if (!this.warmUpUrl()) {
      this.clearQueuedRing();
      return;
    }
    phase?.kind === 3 ? this.abortCaptureStaging() : phase && (await this.unpark());
    let result = this.warmUpUrl();
    result
      ? (arg1 && (this.node.setCapturing(true), this.node.setCaptureProgress(0)),
        (this.phase && this.showsUrl(result)) || this.navigateTo(result, true),
        (this.container.style.visibility = ``),
        this.wait(true),
        this.manager.requestFrame(),
        await this.whenPageReady(fbt))
      : this.clearQueuedRing();
  }
  warmUpUrl() {
    let url = this.node.properties.resolved.url,
      phase = this.phase,
      value = !phase || phase.kind === 4 || (phase.kind === 3 && phase.warmUp);
    return !this.disposed && !this.placement && r1(url) && value ? url : void 0;
  }
  clearQueuedRing() {
    this.warming || this.node.setCapturing(false);
  }
  abortWarmUp(arg1) {
    let phase = this.phase;
    this.warming &&
      phase &&
      (arg1
        ? (this.abortCaptureStaging(), this.dropWebview(), this.node.setCapturing(false))
        : phase.kind === 3
          ? this.abortCaptureStaging()
          : this.wait(true));
  }
  resumeMedia() {
    this.contentsId != null &&
      this.ipc.notify(`browser-node:resume-media`, {
        webContentsId: this.contentsId,
      });
  }
  setMuted(arg1) {
    this.contentsId != null &&
      this.ipc.notify(`browser-node:set-muted`, {
        webContentsId: this.contentsId,
        muted: arg1,
      });
  }
  presentedZoom() {
    if (this.placement) return this.panelScale();
    let value = this.node.properties.resolved.pageZoom ?? 1;
    return this.manager.camera.zoom * value;
  }
  captureCameraScale() {
    return this.placement
      ? 1
      : this.warming
        ? this.warmUpScale(this.canvasClip())
        : this.manager.camera.zoom;
  }
  canvasClip() {
    let parentElement = this.container.parentElement;
    return {
      x: 0,
      y: 0,
      width: parentElement?.clientWidth ?? window.innerWidth,
      height: parentElement?.clientHeight ?? window.innerHeight,
    };
  }
  captureTransformZoom() {
    return this.placement ? this.panelScale() : (this.node.properties.resolved.pageZoom ?? 1);
  }
  wantsCaptureBitmap() {
    return this.isInPanel;
  }
  onSnapshot(arg1) {
    if (this.disposed || this.isInPanel) return Promise.resolve();
    let value = this.node.properties.resolved.pageZoom ?? 1,
      rect = arg1.rect;
    return this.node.updateSnapshotPixels(
      arg1.pixels,
      arg1.width,
      arg1.height,
      arg1.colorSpace,
      rect && Q4.MakeXYWH(rect.x * value, rect.y * value, rect.width * value, rect.height * value),
    );
  }
  async beforeCaptureStaging() {
    let isLive = this.node.isLive;
    this.node.isLive = false;
    isLive && (await this.stillPresented());
  }
  stillPresented() {
    return new Promise((arg1) => {
      let handleAction = () => {
        this.manager.eventEmitter.off(`afterUpdate`, handleAction);
        requestAnimationFrame(() => arg1());
      };
      this.manager.eventEmitter.on(`afterUpdate`, handleAction);
      this.manager.requestFrame();
    });
  }
  afterCaptureStaging() {
    let phase = this.phase;
    if (!(this.disposed || this.placement || this.staged || !phase))
      switch (phase.kind) {
        case 3:
          this.park();
          return;
        case 0:
          this.canShowLive && ((this.node.isLive = true), this.invalidateWebview());
          return;
        case 1:
        case 2:
          this.wait(phase.kind === 2);
          return;
        case 4:
        case 5:
          return;
        default:
          throw Error(`Unhandled page phase ${phase}`);
      }
  }
  setCaptureProgress(arg1) {
    super.setCaptureProgress(arg1);
    this.isInPanel || this.node.setCaptureProgress(arg1);
  }
  pickerState() {
    return {
      picking: this.node.isPicking,
      pick: this.node.pick,
    };
  }
  async stopPicker() {
    this.node.isPickerEngaged &&
      (this.node.setPickerState(false, void 0),
      await this.requestPicker({
        action: `stop`,
      }));
  }
  startPicker() {
    return this.requestPicker({
      action: `start`,
      zoom: this.pickerZoom(),
    });
  }
  selectPickerPath(arg1) {
    return this.requestPicker({
      action: `select-path`,
      index: arg1,
    });
  }
  pickerZoom() {
    return this.presentedZoom();
  }
  syncPickerZoom() {
    if (this.contentsId == null || !this.node.isPickerEngaged) return;
    let result = this.pickerZoom();
    Math.abs(result - this.lastPickerZoom) < this.lastPickerZoom * 0.02 ||
      ((this.lastPickerZoom = result),
      this.ipc.notify(`browser-node:picker-zoom`, {
        webContentsId: this.contentsId,
        zoom: result,
      }));
  }
  async captureStill() {
    if (this.webview)
      try {
        let value = await this.capturePage();
        return !value || this.disposed
          ? void 0
          : await this.manager.assetManager.imageFromRawPixels(
              value.pixels,
              value.width,
              value.height,
              value.colorSpace,
            );
      } catch (error) {
        browserNodeRendererLogger.warn(`Failed to capture the presented page:`, error);
        return;
      }
  }
  async refreshSnapshot() {
    if (!this.webview) return;
    this.revealPending &&
      (await new Promise((arg1) => requestAnimationFrame(() => arg1())), await this.awaitPresented());
    let result = this.visibleElementRect(),
      value = Number.parseFloat(this.container.style.width) || 0,
      value2 = Number.parseFloat(this.container.style.height) || 0;
    if (
      result != null &&
      result.x <= 1 &&
      result.y <= 1 &&
      result.x + result.width >= value - 1 &&
      result.y + result.height >= value2 - 1 &&
      this.canCapturePage()
    ) {
      try {
        let value4 = await this.capturePage();
        value4 && !this.disposed && (await this.onSnapshot(value4));
      } catch (error) {
        browserNodeRendererLogger.warn(`Failed to capture browser node snapshot:`, error);
      }
      return;
    }
    if (this.isStaging || this.isParked) return;
    let value3;
    await this.stillFreeze(true);
    try {
      await this.withCaptureStaging(async (arg1, arg2) => {
        value3 = (await this.sweepStill(arg2))?.bytes;
      });
    } catch (error) {
      error instanceof n1 ||
        browserNodeRendererLogger.warn(`Failed to capture browser node snapshot:`, error);
    } finally {
      await this.stillFreeze(false);
    }
    this.disposed || (await this.persist(value3));
  }
  async makeStill(arg1) {
    let options = {
      kind: 3,
      warmUp: arg1,
    };
    this.enter(options);
    let handleAction = () => this.phase === options;
    if ((await Promise.all([arg1 && this.stillPresented(), this.stopPicker()]), !handleAction())) return;
    let resolved = this.node.properties.resolved;
    if (
      (this.setScroll(resolved.scrollX ?? 0, resolved.scrollY ?? 0),
      await new Promise((arg12) => window.setTimeout(arg12, 50)),
      !handleAction())
    )
      return;
    if (this.isStaging) {
      this.wait(arg1);
      return;
    }
    let value;
    await this.stillFreeze(true);
    try {
      handleAction() &&
        (await this.withCaptureStaging(async (arg12, arg2) => {
          value = (await this.sweepStill(arg2))?.bytes;
        }),
        handleAction() && !this.placement && this.persist(value));
    } catch (error) {
      error instanceof n1 ||
        browserNodeRendererLogger.warn(`Failed to capture browser node snapshot:`, error);
    } finally {
      await this.stillFreeze(false);
    }
  }
  syncWebviewSettings(arg1) {
    this.isInPanel || this.applyWebviewSettings(this.node.properties.resolved.deviceId, arg1);
  }
  setPanelViewport(arg1, arg2) {
    this.panelZoom = arg1;
    this.applyWebviewSettings(arg2, false);
    this.placement && this.sync(this.placement.clip);
  }
  opensLinksOnCanvas() {
    return true;
  }
  initialScroll() {
    let resolved = this.node.properties.resolved;
    return {
      x: resolved.scrollX ?? 0,
      y: resolved.scrollY ?? 0,
    };
  }
  onDomReady(arg1) {
    if ((this.syncWebviewSettings(true), this.setMuted(this.phase?.kind !== 0), this.node.isLive))
      return;
    let result = Promise.all([arg1, this.awaitPainted()]);
    this.pendingPaint = result;
    result.then(() => {
      this.disposed ||
        this.pendingPaint !== result ||
        ((this.pendingPaint = void 0),
        this.canShowLive && (this.node.isLive = true),
        this.onReady(this));
    });
  }
  syncZoomOwner() {
    this.placement ? this.releaseZoom() : this.captureZoom();
  }
  onLoadingChange(arg1) {
    this.node.isLoading = arg1;
    let phase = this.phase;
    phase?.kind === 1 || phase?.kind === 2
      ? this.wait(phase.kind === 2)
      : arg1 && phase?.kind === 3 && (this.abortCaptureStaging(), this.wait(phase.warmUp));
  }
  notifyState() {
    super.notifyState();
    let pageState = this.getPageState();
    this.node.setNavigationState(pageState.canGoBack, pageState.canGoForward);
  }
  onNavigated(arg1) {
    let url = this.node.properties.resolved.url;
    url !== void 0 && this.showsUrl(url) && this.writeBackUrl(arg1);
  }
  onWebviewChannel(arg1, arg2) {
    if (this.placement) return;
    let result = document.querySelector(`[data-pencil-canvas-container]`),
      input = this.manager.input;
    if (result && input) {
      if (arg1 === `browser-node:zoom-wheel`) {
        let value = arg2;
        if (!value) return;
        let result2 = input.screenPositionToPage(value.screenX, value.screenY);
        result.dispatchEvent(
          new WheelEvent(`wheel`, {
            bubbles: true,
            cancelable: true,
            ctrlKey: value.ctrlKey,
            metaKey: value.metaKey,
            deltaX: value.deltaX,
            deltaY: value.deltaY,
            clientX: result2.x,
            clientY: result2.y,
          }),
        );
      } else if (arg1 === `browser-node:context-menu`) {
        let value = arg2;
        if (!value) return;
        let result2 = input.screenPositionToPage(value.screenX, value.screenY);
        result.dispatchEvent(
          new MouseEvent(`contextmenu`, {
            bubbles: true,
            cancelable: true,
            button: 2,
            clientX: result2.x,
            clientY: result2.y,
          }),
        );
      }
    }
  }
  followUrl() {
    let url = this.node.properties.resolved.url;
    r1(url) && !this.showsUrl(url) && this.navigateTo(url, false);
  }
  showsUrl(arg1) {
    return this.pageUrl !== void 0 && e1(this.pageUrl) === e1(arg1);
  }
  writeBackUrl(arg1) {
    !this.disposed &&
      r1(arg1) &&
      ((this.pageUrl = arg1),
      this.node.properties.url !== arg1 &&
        this.writeOwn(() => {
          let result = this.manager.scenegraph.beginUpdate();
          result &&
            (result.update(this.node, {
              url: arg1,
            }),
            this.manager.scenegraph.commitBlock(result, {
              undo: false,
            }));
        }));
  }
  stillFreeze(arg1) {
    return this.contentsId == null
      ? Promise.resolve()
      : this.ipc.request(`browser-node:still-freeze`, {
          webContentsId: this.contentsId,
          frozen: arg1,
        });
  }
  async sweepStill(arg1) {
    let style = this.container.style,
      result = Math.ceil(Number.parseFloat(style.width) || 0),
      result2 = Math.ceil(Number.parseFloat(style.height) || 0),
      result3 = this.canvasClip(),
      result4 = Math.max(1, Math.floor(result3.width / arg1)),
      result5 = Math.max(1, Math.floor(result3.height / arg1));
    if (result < 1 || result2 < 1) return null;
    let imageStitcher = this.imageStitcher,
      value = ++dbt;
    await imageStitcher.call(Zw.Begin, {
      id: value,
      width: result,
      height: result2,
    });
    let items = [];
    try {
      for (let number = 0; number < result2; number += result5)
        for (let number2 = 0; number2 < result; number2 += result4) {
          let options = {
            x: number2,
            y: number,
            width: Math.min(result4, result - number2),
            height: Math.min(result5, result2 - number),
          };
          style.transform = `matrix(${arg1}, 0, 0, ${arg1}, ${-number2 * arg1}, ${-number * arg1})`;
          await this.abortableWait(
            new Promise((arg12) => requestAnimationFrame(() => requestAnimationFrame(() => arg12()))),
          );
          let value2 = await this.captureStillBand(options);
          if (!value2)
            return (
              await imageStitcher.call(Zw.Abort, {
                id: value,
              }),
              null
            );
          items.push(
            imageStitcher.call(Zw.Blit, {
              id: value,
              rect: options,
              width: value2.width,
              height: value2.height,
              colorSpace: value2.colorSpace,
              pixels: value2.bytes,
            }),
          );
        }
      await Promise.all(items);
      return await imageStitcher.call(Zw.Finish, {
        id: value,
      });
    } catch (error) {
      throw (
        imageStitcher.call(Zw.Abort, {
          id: value,
        }),
        error
      );
    }
  }
  async persist(arg1) {
    let result = eT(this.node);
    if (!this.disposed && arg1 && result) {
      try {
        await this.ipc.request(`write-file`, {
          uri: result,
          data: arg1,
        });
        this.manager.assetManager.invalidateAsset(result);
        this.node.markSnapshotPersisted();
      } catch (error) {
        browserNodeRendererLogger.warn(`Failed to persist browser node still:`, error);
      }
      this.persistPageState();
    }
  }
  persistPageState() {
    let url = this.node.properties.resolved.url,
      result = this.pageStateKey();
    !this.disposed &&
      url &&
      result &&
      this.contentsId != null &&
      this.ipc.notify(`browser-node:save-page-state`, {
        webContentsId: this.contentsId,
        key: result,
        src: Q_(url),
      });
  }
  pageStateKey() {
    return this.node.parent ? this.node.path : void 0;
  }
  destroy() {
    this.disposed ||
      ((this.phase &&= (gbt(this.phase), void 0)),
      this.node.clearPageState(),
      this.clearHandedOff(),
      super.destroy());
  }
};
var vbt = class {
  constructor(arg1, arg2, arg3, arg4) {
    this.ipc = arg1;
    this.root = arg2;
    this.openPage = arg3;
    this.requestPanel = arg4;
    this.browsers = new Map();
    this.active = null;
    this.focusOnActivation = false;
    this.desired = null;
    this.kept = null;
    this.presentations = new Set();
    this.panelOccupant = null;
    this.pendingTransplant = null;
    this.panelState = _de;
    this.panelListeners = new Set();
    this.presenceNavListeners = new Set();
    this.imageStitcher = new e7(nbt);
    this.wheelLatchZooming = false;
    this.wheelLatchHeldByHover = false;
    this.lastPointerX = 0;
    this.lastPointerY = 0;
    this.destroyed = false;
    this.warmUpGeneration = 0;
    this.warmUpQueue = [];
    this.warmUpRunning = false;
    this.pendingRefresh = new Map();
    this.handleNodeAdded = (arg12) => {
      if (!(arg12 instanceof Xw) || this.browsers.has(arg12)) return;
      this.addNode(arg12);
      let result = this.browsers.get(arg12);
      result && !this.manager?.isOpeningDocument && this.warmUpIfMissing(result);
    };
    this.handleNodePropertyChange = (arg12, arg22) => {
      if (!(arg12 instanceof Xw) || !mbt.has(arg22)) return;
      let result = this.browsers.get(arg12);
      if (!result || result.isWritingBack || this.manager?.isOpeningDocument) return;
      result.onEdited();
      let value = result === this.desired;
      if ((arg22 === `url` && result.applyEditedUrl(value)) || result.showsEdits(value)) return;
      let value2 = arg22 === `deviceId` || arg22 === `url`,
        result2 = this.pendingRefresh.get(result);
      if (result2) {
        result2.reload ||= value2;
        return;
      }
      let options = {
        reload: value2,
      };
      this.pendingRefresh.set(result, options);
      queueMicrotask(() => {
        this.pendingRefresh.get(result) === options &&
          (this.pendingRefresh.delete(result), this.refreshStill(result, options.reload));
      });
    };
    this.handleNodeRemoved = (arg12) => {
      if (!(arg12 instanceof Xw)) return;
      let result = this.browsers.get(arg12);
      if (result) {
        this.pendingRefresh.delete(result);
        let result2 = this.warmUpQueue.findIndex((item) => item.browser === result);
        result2 >= 0 && this.warmUpQueue.splice(result2, 1);
        let value = this.panelOccupant === result;
        value && (this.panelOccupant = null);
        this.pendingTransplant === result && this.setPendingTransplant(null);
        this.desired === result && (this.desired = null);
        this.kept === result && (this.kept = null);
        this.active === result && this.deactivate();
        for (let value2 of this.presentations)
          value2.browser === result && (value2.onStop(), this.presentations.delete(value2));
        result.destroy();
        this.browsers.delete(arg12);
        value && this.showGlobalBrowserInPanel();
      }
    };
    this.publishPanelState = (arg12) => {
      this.panelState = arg12;
      for (let value of this.panelListeners) value(arg12);
    };
    this.panel = {
      setRect: (arg12, arg22, arg32) => {
        let boundingClientRect = this.root.getBoundingClientRect(),
          handleAction = (arg13) =>
            arg13 && {
              x: arg13.x - boundingClientRect.left,
              y: arg13.y - boundingClientRect.top,
              width: arg13.width,
              height: arg13.height,
            };
        this.panelRect = handleAction(arg12);
        this.panelClip = handleAction(arg22);
        this.panelViewport = arg32;
        this.panelRect && (this.panelMounted?.resolve(true), (this.panelMounted = void 0));
        let pendingTransplant = this.pendingTransplant;
        if (pendingTransplant && this.panelRect)
          (this.setPendingTransplant(null), this.adoptIntoPanel(pendingTransplant));
        else if (this.panelOccupant) {
          if (!this.panelRect) {
            this.panelOccupant.hideInSidebar();
            return;
          }
          this.panelOccupant.place(this.panelPlacement(this.panelRect), this.canvasClip());
        } else this.globalBrowser?.setRect(this.panelRect, this.panelClip, this.panelViewport);
      },
      load: (arg12, arg22) => {
        this.panelOccupant
          ? this.panelOccupant.loadUrl(arg12)
          : this.ensureGlobalBrowser().load(arg12, arg22);
      },
      loadAndWait: (arg12) => {
        let result = (this.panelOccupant ?? this.ensureGlobalBrowser()).awaitNextLoad();
        this.panel.load(arg12);
        return result;
      },
      navigate: (arg12) => this.sidebarBrowser().navigate(arg12),
      setViewport: (arg12, arg22) => {
        this.panelOccupant
          ? this.panelOccupant.setPanelViewport(arg12, arg22)
          : this.pendingTransplant || this.ensureGlobalBrowser().setViewport(arg12, arg22);
      },
      getState: () => this.panelState,
      subscribe: (arg12) => (
        this.panelListeners.add(arg12),
        arg12((this.panelOccupant ?? this.globalBrowser)?.getPageState() ?? this.panelState),
        () => {
          this.panelListeners.delete(arg12);
        }
      ),
      withCaptureStaging: (arg12) => {
        let value = this.panelOccupant ?? this.globalBrowser;
        return value
          ? value.withCaptureStaging(arg12)
          : Promise.reject(Error(`The sidebar has no page.`));
      },
      close: () => {
        this.pendingTransplant && (this.setPendingTransplant(null), this.reapplySelection());
        this.releasePanelOccupant(true);
      },
      dismiss: () => {
        this.panelOccupant || this.pendingTransplant
          ? this.releasePanelOccupant(true)
          : (this.globalBrowser?.closePage(),
            this.publishPanelState(this.globalBrowser?.getPageState() ?? _de));
      },
      webContentsId: () => (this.panelOccupant ?? this.globalBrowser)?.webContentsId ?? null,
      subscribePresenceNav: (arg12) => (
        this.presenceNavListeners.add(arg12),
        () => {
          this.presenceNavListeners.delete(arg12);
        }
      ),
    };
    this.handleAfterUpdate = () => {
      let result = this.canvasClip();
      for (let value of this.browsers.values()) value.sync(result);
      this.reconcileActive();
    };
    this.handleSelectionChange = (arg12) => {
      let [value] = arg12,
        value2 = arg12.size === 1 && value instanceof Xw ? (this.browsers.get(value) ?? null) : null,
        value3 = value2 && !value2.isPlaced ? value2 : null;
      this.kept = value3 ? null : (this.desired ?? this.kept);
      for (let value4 of this.browsers.values())
        value4 === value3 ? value4.wake() : value4.freeze(value4 === this.kept);
      this.desired && this.desired !== value3 && (this.desired.node.isInteracting = false);
      this.desired = value3;
      this.reconcileActive();
    };
    this.evictFrozenBrowsers = () => {
      let items = [];
      for (let value of this.browsers.values()) {
        let frozenSince = value.frozenSince;
        frozenSince !== void 0 &&
          items.push({
            browser: value,
            since: frozenSince,
          });
      }
      items.sort((left, right) => right.since - left.since);
      for (let { browser } of items.slice(lbt)) browser.dropFrozen();
    };
    this.handleStartInteraction = (arg12, arg22) => {
      let result = this.browsers.get(arg12);
      if (!result || result !== this.desired) return;
      let manager = this.manager;
      if (!arg12.isInteracting && manager?.config.data.panAndZoomToBrowserOnActivation) {
        let worldMouse = manager.input?.worldMouse,
          value =
            worldMouse && arg12.containsPointInBoundingBox(worldMouse.x, worldMouse.y)
              ? {
                  x: worldMouse.x,
                  y: worldMouse.y,
                }
              : void 0;
        clearTimeout(this.panAndZoomTimer);
        this.panAndZoomTimer = setTimeout(() => {
          this.panAndZoomTimer = void 0;
          this.desired === result &&
            arg12.isInteracting &&
            !result.isPlaced &&
            ibt(manager.camera, arg12.getWorldBounds(), value);
        }, ubt);
      }
      arg12.isInteracting = true;
      this.focusOnActivation = arg22;
      this.reconcileActive();
    };
    this.handleStopInteraction = (arg12) => {
      arg12.isInteracting = false;
      this.desired?.node === arg12 && (this.focusOnActivation = false);
      arg12.isPickerEngaged && this.browsers.get(arg12)?.stopPicker();
      this.reconcileActive();
    };
    this.handleNavigate = (arg12, arg22) => {
      this.browsers.get(arg12)?.navigate(arg22);
    };
    this.handleReload = (arg12) => {
      let result = this.browsers.get(arg12);
      if (result) {
        if (result.isParked) this.refreshStill(result, true);
        else if (result.webview)
          try {
            result.webview.reload();
          } catch (error) {
            browserNodeRendererLogger.warn(`Failed to reload browser node:`, error);
          }
        else result.wake();
      }
    };
    this.handleOpenPanel = async (arg12) => {
      let resolved = arg12.properties.resolved,
        url = resolved.url;
      if (!url) return;
      let result = this.browsers.get(arg12),
        options = {
          x: resolved.scrollX ?? 0,
          y: resolved.scrollY ?? 0,
        };
      await result?.unpark();
      let [value] = await Promise.all([
        result?.readScroll(options) ?? options,
        result?.refreshSnapshot(),
      ]);
      this.browsers.has(arg12) &&
        (result?.wake(),
        this.openPage({
          url,
          deviceId: resolved.deviceId ?? `responsive`,
          zoom: resolved.pageZoom ?? 1,
          scroll: value,
          transplanted: result?.webview != null,
        }),
        result?.webview &&
          (this.panelRect ? this.adoptIntoPanel(result) : this.setPendingTransplant(result)),
        this.manager?.selectionManager.setSelection(new Set()));
    };
    this.handleTogglePicker = (arg12) => {
      let result = this.browsers.get(arg12);
      result &&
        (arg12.isPickerEngaged
          ? result.stopPicker()
          : (this.handleStartInteraction(arg12, true), result.startPicker()));
    };
    this.handleCancelPicker = (arg12) => {
      this.browsers.get(arg12)?.stopPicker();
    };
    this.handleSelectPickerPath = (arg12, arg22) => {
      this.browsers.get(arg12)?.selectPickerPath(arg22);
    };
    this.handleImport = (arg12) => {
      let result = this.browsers.get(arg12),
        webContentsId = result?.webContentsId;
      if (!result || webContentsId === void 0) return;
      let value = arg12.pick !== void 0,
        result2 = result.retain();
      arg12.setCapturing(true);
      let value2;
      result2
        .then(() =>
          result.withCaptureStaging(async () => {
            value2 = await this.ipc.request(`browser-node:import`, {
              webContentsId,
              pageId: arg12.page?.id ?? ``,
            });
          }),
        )
        .finally(() => {
          arg12.setCapturing(false);
          result.release();
          this.reapplySelection();
        })
        .then(() => {
          if (!value2?.success)
            _x.error(
              value2?.error ??
                (value
                  ? j4().formatMessage({
                      id: `browser.toast.importElementFailed`,
                      defaultMessage: `Failed to import the element.`,
                    })
                  : j4().formatMessage({
                      id: `browser.toast.importFailed`,
                      defaultMessage: `Failed to import.`,
                    })),
            );
          else for (let value3 of value2.warnings ?? []) _x.warning(value3);
        })
        .catch((error) => {
          browserNodeRendererLogger.warn(`Browser node import failed:`, error);
          _x.error(
            j4().formatMessage({
              id: `browser.toast.importFailed`,
              defaultMessage: `Failed to import.`,
            }),
          );
        });
    };
    this.handleScreenshot = (arg12, arg22) => {
      let result = this.browsers.get(arg12),
        webContentsId = result?.webContentsId;
      if (!result || webContentsId === void 0) return;
      let result2 = result.retain();
      arg12.setCapturing(true);
      let value;
      result2
        .then(() =>
          result.withCaptureStaging(async (arg13) => {
            value = await this.ipc.request(`browser-node:screenshot`, {
              webContentsId,
              target: arg22,
              clipLimit: arg13,
              pageId: arg12.page?.id ?? ``,
            });
          }),
        )
        .finally(() => {
          arg12.setCapturing(false);
          result.release();
          this.reapplySelection();
        })
        .then(() => {
          value?.success ||
            _x.error(
              value?.error ??
                j4().formatMessage({
                  id: `browser.toast.screenshotFailed`,
                  defaultMessage: `Failed to capture the screenshot.`,
                }),
            );
        })
        .catch((error) => {
          browserNodeRendererLogger.warn(`Browser node screenshot failed:`, error);
          _x.error(
            j4().formatMessage({
              id: `browser.toast.screenshotFailed`,
              defaultMessage: `Failed to capture the screenshot.`,
            }),
          );
        });
    };
    this.handlePickerLabels = (arg12) => {
      this.pickerLabelBrowser?.webContentsId !== arg12.webContentsId &&
        (this.pickerLabelBrowser =
          this.globalBrowser?.webContentsId === arg12.webContentsId
            ? this.globalBrowser
            : this.browserForWebContents(arg12.webContentsId));
      this.pickerLabelBrowser?.setPickerLabels(arg12.labels);
    };
    this.handleElementDragStart = ({ webContentsId, x, y }) => {
      let manager = this.manager,
        value =
          this.browserForWebContents(webContentsId) ??
          (this.globalBrowser?.webContentsId === webContentsId ? this.globalBrowser : void 0);
      manager &&
        value &&
        !manager.scenegraph.isReadonly &&
        manager.stateManager.state instanceof FS &&
        manager.stateManager.transitionTo(
          new Q6t(manager, {
            pressX: x,
            pressY: y,
            pickedElement: () => value.getPageState().pick?.element,
            drop: (arg12, arg22, arg32, arg42) => {
              this.importElement(value, arg12, arg22, arg32, arg42);
            },
          }),
        );
    };
    this.handleElementDragCancel = () => {
      let state = this.manager?.stateManager.state;
      state instanceof Q6t && state.cancel();
    };
    this.handlePickerState = (arg12) => {
      this.browserForWebContents(arg12?.webContentsId)?.node.setPickerState(arg12.picking, arg12.pick);
      this.globalBrowser?.webContentsId === arg12?.webContentsId &&
        this.globalBrowser.setPickerState(arg12.picking, arg12.pick);
    };
    this.handlePickerAction = (arg12) => {
      let result = this.browserForWebContents(arg12?.webContentsId);
      result &&
        (arg12.action === `import`
          ? this.handleImport(result.node)
          : this.handleScreenshot(result.node, `element`));
    };
    this.handleSecondPress = (arg12) => {
      let result = this.browserForWebContents(arg12.webContentsId);
      result && this.manager?.stateManager.presentBrowsers([result.node]);
    };
    this.handleBrowserReady = (arg12) => {
      arg12 === this.active && (this.applyActivePointerEvents(), this.listenForSecondPress());
    };
    this.handleWindowWheel = (arg12) => {
      this.lastPointerX = arg12.clientX;
      this.lastPointerY = arg12.clientY;
      this.active &&
        (this.wheelLatchTimer === void 0 && (this.wheelLatchZooming = false),
        (this.wheelLatchZooming ||= arg12.ctrlKey || arg12.metaKey),
        (this.wheelLatchHeldByHover = false),
        this.wheelLatchTimer !== void 0 && window.clearTimeout(this.wheelLatchTimer),
        (this.wheelLatchTimer = window.setTimeout(() => {
          this.wheelLatchTimer = void 0;
          this.wheelLatchHeldByHover = !this.wheelLatchZooming && this.pointerOverActiveNode();
          this.applyActivePointerEvents();
        }, obt)),
        this.applyActivePointerEvents());
    };
    this.handleWindowPointerMove = (arg12) => {
      this.lastPointerX = arg12.clientX;
      this.lastPointerY = arg12.clientY;
      let active = this.active;
      active?.node.hasPointer &&
        !this.isInteractingPage(arg12.target) &&
        (active.node.hasPointer = false);
      this.wheelLatchHeldByHover &&
        ((this.wheelLatchHeldByHover = false), this.applyActivePointerEvents());
    };
    this.handlePointerEnter = (arg12) => {
      this.active &&
        this.active.webContentsId === arg12?.webContentsId &&
        ((this.active.node.hasPointer = true),
        this.manager?.setHighlight(this.active.node),
        this.manager?.clearCanvasHover());
    };
    this.handlePointerLeave = (arg12) => {
      let result = this.browserForWebContents(arg12?.webContentsId);
      result &&
        ((result.node.hasPointer = false),
        this.manager?.highlightedNode === result.node && this.manager.setHighlight());
    };
    this.handleWebviewKey = (arg12) => {
      document.querySelector(`[data-pencil-canvas-container]`)?.dispatchEvent(
        new KeyboardEvent(`keydown`, {
          bubbles: true,
          cancelable: true,
          key: arg12.key,
          code: arg12.key,
          keyCode: hbt[arg12.key],
          metaKey: arg12.meta,
          ctrlKey: arg12.control,
          shiftKey: arg12.shift,
          altKey: arg12.alt,
        }),
      );
    };
    this.handleOpenUrlOnCanvas = (arg12) => {
      let node = this.browserForWebContents(arg12?.webContentsId)?.node,
        manager = this.manager;
      if (!node || !manager) return;
      let { width, height } = node.getParentSpaceBounds(),
        result = manager.scenegraph.findEmptySpaceOnCanvas(node, width, height, 40, `right`),
        result2 = manager.scenegraph.beginUpdate();
      if (!result2) return;
      let options = {
        x: result.x,
        y: result.y,
        width,
        height,
        url: arg12.url,
      };
      node.properties.deviceId && (options.deviceId = node.properties.deviceId);
      node.properties.pageZoom !== void 0 && (options.pageZoom = node.properties.pageZoom);
      let result3 = manager.scenegraph.createAndInsertNode(
        result2,
        void 0,
        `browser`,
        lb(`browser`, options),
        result.parent,
      );
      manager.trackCreatedNodes([result3], `browser-link`);
      manager.scenegraph.commitBlock(result2, {
        undo: true,
      });
    };
    this.handleDocumentLoadStateChanged = () => {
      let documentLoadState = this.manager?.documentLoadState;
      if (documentLoadState !== void 0)
        switch (documentLoadState) {
          case lw.Ready:
            this.warmUpMissingStills();
            break;
          case lw.Opening:
          case lw.Preparing:
          case lw.Reopening:
            break;
          default:
            throw Error(`Unhandled document load state: ${documentLoadState}`);
        }
    };
    this.handleSnapshotTick = () => {
      for (let value of this.browsers.values()) {
        let nodesWithFilteringShaders = value.node.page?.nodesWithFilteringShaders,
          value2 = false;
        if (value.isLive && nodesWithFilteringShaders != null && nodesWithFilteringShaders.size > 0) {
          let visualWorldBounds = value.node.getVisualWorldBounds();
          for (let value3 of nodesWithFilteringShaders)
            if (value3.getVisualWorldBounds().intersects(visualWorldBounds)) {
              value2 = true;
              break;
            }
        }
        value.setSnapshotFeed(value2);
      }
    };
    this.handleIdleTick = () => {
      let result = Date.now();
      for (let value of this.browsers.values()) value.dropIfIdle(result, sbt);
    };
    this.handleCaptureProgress = (arg12) => {
      (
        this.browserForWebContents(arg12?.webContentsId) ??
        (this.globalBrowser?.webContentsId === arg12?.webContentsId ? this.globalBrowser : void 0)
      )?.setCaptureProgress(arg12.progress);
    };
    this.handleSnapshotFrame = (arg12) => {
      for (let value of this.browsers.values())
        if (value.webContentsId === arg12?.webContentsId) {
          value.node.isLive && value.node.updateSnapshot(new Uint8Array(arg12.bytes));
          return;
        }
    };
    arg1.on(`browser-node:picker-labels`, this.handlePickerLabels);
    arg1.on(`browser-node:picker-state`, this.handlePickerState);
    arg1.on(`browser-node:capture-progress`, this.handleCaptureProgress);
    arg1.on(`browser-node:element-drag-start`, this.handleElementDragStart);
    arg1.on(`browser-node:element-drag-cancel`, this.handleElementDragCancel);
  }
  setSceneManager(arg1) {
    if (this.manager === arg1 || this.destroyed) return;
    let value = this.panelOccupant !== null;
    if (
      (this.detachSceneManager(), value && this.showGlobalBrowserInPanel(), (this.manager = arg1), arg1)
    ) {
      for (let value2 of arg1.scenegraph.getNodes()) value2 instanceof Xw && this.addNode(value2);
      arg1.scenegraph.on(`nodeAdded`, this.handleNodeAdded);
      arg1.scenegraph.on(`nodeRemoved`, this.handleNodeRemoved);
      arg1.scenegraph.on(`nodePropertyChange`, this.handleNodePropertyChange);
      arg1.eventEmitter.on(`afterUpdate`, this.handleAfterUpdate);
      arg1.eventEmitter.on(`selectionChange`, this.handleSelectionChange);
      arg1.eventEmitter.on(`startBrowserInteraction`, this.handleStartInteraction);
      arg1.eventEmitter.on(`stopBrowserInteraction`, this.handleStopInteraction);
      arg1.eventEmitter.on(`reloadBrowserNode`, this.handleReload);
      arg1.eventEmitter.on(`navigateBrowserNode`, this.handleNavigate);
      arg1.eventEmitter.on(`openBrowserNodePanel`, this.handleOpenPanel);
      arg1.eventEmitter.on(`toggleBrowserNodePicker`, this.handleTogglePicker);
      arg1.eventEmitter.on(`cancelBrowserNodePicker`, this.handleCancelPicker);
      arg1.eventEmitter.on(`selectBrowserNodePickerPath`, this.handleSelectPickerPath);
      arg1.eventEmitter.on(`importBrowserNode`, this.handleImport);
      arg1.eventEmitter.on(`screenshotBrowserNode`, this.handleScreenshot);
      arg1.eventEmitter.on(`document-load-state-changed`, this.handleDocumentLoadStateChanged);
      this.ipc.on(`browser-node:second-press`, this.handleSecondPress);
      this.ipc.on(`browser-node:picker-action`, this.handlePickerAction);
      this.ipc.on(`browser-node:key`, this.handleWebviewKey);
      this.ipc.on(`browser-node:open-url`, this.handleOpenUrlOnCanvas);
      this.ipc.on(`browser-node:pointer-enter`, this.handlePointerEnter);
      this.ipc.on(`browser-node:pointer-leave`, this.handlePointerLeave);
      this.ipc.on(`browser-node:snapshot-frame`, this.handleSnapshotFrame);
      window.addEventListener(`wheel`, this.handleWindowWheel, {
        capture: true,
        passive: true,
      });
      window.addEventListener(`pointermove`, this.handleWindowPointerMove, {
        capture: true,
        passive: true,
      });
      this.snapshotTimer = setInterval(this.handleSnapshotTick, abt);
      this.idleTimer = setInterval(this.handleIdleTick, cbt);
      this.handleSelectionChange(arg1.selectionManager.selectedNodes);
      arg1.documentLoadState === lw.Ready && this.warmUpMissingStills();
    }
  }
  detachSceneManager() {
    let manager = this.manager;
    if (manager) {
      for (let value of this.presentations) value.onStop();
      this.presentations.clear();
      this.warmUpGeneration++;
      this.warmUpQueue.length = 0;
      this.pendingRefresh.clear();
      clearInterval(this.snapshotTimer);
      clearInterval(this.idleTimer);
      this.wheelLatchTimer !== void 0 &&
        (window.clearTimeout(this.wheelLatchTimer), (this.wheelLatchTimer = void 0));
      clearTimeout(this.panAndZoomTimer);
      this.panAndZoomTimer = void 0;
      window.removeEventListener(`wheel`, this.handleWindowWheel, {
        capture: true,
      });
      window.removeEventListener(`pointermove`, this.handleWindowPointerMove, {
        capture: true,
      });
      this.deactivate();
      manager.scenegraph.off(`nodeAdded`, this.handleNodeAdded);
      manager.scenegraph.off(`nodeRemoved`, this.handleNodeRemoved);
      manager.scenegraph.off(`nodePropertyChange`, this.handleNodePropertyChange);
      manager.eventEmitter.off(`afterUpdate`, this.handleAfterUpdate);
      manager.eventEmitter.off(`selectionChange`, this.handleSelectionChange);
      manager.eventEmitter.off(`startBrowserInteraction`, this.handleStartInteraction);
      manager.eventEmitter.off(`stopBrowserInteraction`, this.handleStopInteraction);
      manager.eventEmitter.off(`reloadBrowserNode`, this.handleReload);
      manager.eventEmitter.off(`navigateBrowserNode`, this.handleNavigate);
      manager.eventEmitter.off(`openBrowserNodePanel`, this.handleOpenPanel);
      manager.eventEmitter.off(`toggleBrowserNodePicker`, this.handleTogglePicker);
      manager.eventEmitter.off(`cancelBrowserNodePicker`, this.handleCancelPicker);
      manager.eventEmitter.off(`selectBrowserNodePickerPath`, this.handleSelectPickerPath);
      manager.eventEmitter.off(`importBrowserNode`, this.handleImport);
      manager.eventEmitter.off(`screenshotBrowserNode`, this.handleScreenshot);
      manager.eventEmitter.off(`document-load-state-changed`, this.handleDocumentLoadStateChanged);
      this.ipc.off(`browser-node:second-press`, this.handleSecondPress);
      this.ipc.off(`browser-node:picker-action`, this.handlePickerAction);
      this.ipc.off(`browser-node:key`, this.handleWebviewKey);
      this.ipc.off(`browser-node:open-url`, this.handleOpenUrlOnCanvas);
      this.ipc.off(`browser-node:pointer-enter`, this.handlePointerEnter);
      this.ipc.off(`browser-node:pointer-leave`, this.handlePointerLeave);
      this.ipc.off(`browser-node:snapshot-frame`, this.handleSnapshotFrame);
      this.setPendingTransplant(null);
      this.panelOccupant = null;
      this.desired = null;
      this.kept = null;
      this.pickerLabelBrowser !== this.globalBrowser && (this.pickerLabelBrowser = void 0);
      for (let value of this.browsers.values()) value.setSnapshotFeed(false);
      for (let value of this.browsers.values()) value.destroy();
      this.browsers.clear();
      this.manager = void 0;
    }
  }
  destroy() {
    this.destroyed ||
      ((this.destroyed = true),
      this.detachSceneManager(),
      this.presenceNavListeners.clear(),
      this.panelMounted?.resolve(false),
      (this.panelMounted = void 0),
      (this.pickerLabelBrowser = void 0),
      this.globalBrowser?.destroy(),
      (this.globalBrowser = void 0),
      this.imageStitcher.terminate(),
      this.panelListeners.clear(),
      this.ipc.off(`browser-node:picker-labels`, this.handlePickerLabels),
      this.ipc.off(`browser-node:picker-state`, this.handlePickerState),
      this.ipc.off(`browser-node:capture-progress`, this.handleCaptureProgress),
      this.ipc.off(`browser-node:element-drag-start`, this.handleElementDragStart),
      this.ipc.off(`browser-node:element-drag-cancel`, this.handleElementDragCancel));
  }
  renderCaptureIndicators(arg1, arg2) {
    let activePage = this.manager?.activePage;
    if (activePage != null)
      for (let value of activePage.browserNodes) value.renderCaptureIndicator(arg1, arg2);
  }
  addNode(arg1) {
    let manager = this.manager;
    manager &&
      !this.browsers.has(arg1) &&
      this.browsers.set(
        arg1,
        new _bt(
          arg1,
          manager,
          this.root,
          this.imageStitcher,
          this.evictFrozenBrowsers,
          this.handleBrowserReady,
        ),
      );
  }
  refreshStill(arg1, arg2) {
    arg1.abortWarmUp(arg2);
    arg1.markStillStale(arg2) && this.enqueueWarmUp(arg1, false);
  }
  canvasClip() {
    let result = document.querySelector(`[data-pencil-canvas-container]`),
      boundingClientRect = this.root.getBoundingClientRect();
    if (!result)
      return {
        x: 0,
        y: 0,
        width: boundingClientRect.width,
        height: boundingClientRect.height,
      };
    let boundingClientRect2 = result.getBoundingClientRect();
    return {
      x: boundingClientRect2.left - boundingClientRect.left,
      y: boundingClientRect2.top - boundingClientRect.top,
      width: boundingClientRect2.width,
      height: boundingClientRect2.height,
    };
  }
  ensureGlobalBrowser() {
    this.globalBrowser ||
      ((this.globalBrowser = new vde(this.ipc, this.root)),
      this.globalBrowser.setRect(this.panelRect, this.panelClip, this.panelViewport));
    this.panelOccupant || (this.globalBrowser.stateListener = this.publishPanelState);
    return this.globalBrowser;
  }
  sidebarBrowser() {
    return this.panelOccupant ?? this.ensureGlobalBrowser();
  }
  get isSidebarFocused() {
    let webview = (this.panelOccupant ?? this.globalBrowser)?.webview;
    return webview !== void 0 && webview === document.activeElement;
  }
  setPendingTransplant(arg1) {
    this.pendingTransplant !== arg1 &&
      (this.pendingTransplant?.release(), arg1?.retain(), (this.pendingTransplant = arg1));
  }
  panelPlacement(arg1) {
    return {
      host: t1.Sidebar,
      interactive: true,
      rect: arg1,
      clip: this.panelClip ?? arg1,
      viewport: this.panelViewport,
    };
  }
  adoptIntoPanel(arg1) {
    this.panelOccupant !== arg1 &&
      (this.releasePanelOccupant(),
      this.panelRect &&
        (this.active === arg1 && this.deactivate(),
        this.globalBrowser?.setRect(void 0, void 0, this.panelViewport),
        this.globalBrowser && (this.globalBrowser.stateListener = void 0),
        (this.panelOccupant = arg1),
        (arg1.stateListener = this.publishPanelState),
        this.manager?.setHandedOffBrowserNode(arg1.node),
        arg1.setPanelViewport(
          arg1.node.properties.resolved.pageZoom ?? 1,
          arg1.node.properties.resolved.deviceId,
        ),
        arg1.place(this.panelPlacement(this.panelRect), this.canvasClip()),
        this.publishPanelState(arg1.getPageState())));
  }
  releasePanelOccupant(value = false) {
    this.setPendingTransplant(null);
    let panelOccupant = this.panelOccupant;
    panelOccupant &&
      ((this.panelOccupant = null),
      (panelOccupant.stateListener = void 0),
      panelOccupant.place(void 0, this.canvasClip()),
      value && !panelOccupant.node.destroyed
        ? this.manager?.selectionManager.selectNode(panelOccupant.node)
        : this.reapplySelection(),
      this.showGlobalBrowserInPanel());
  }
  showGlobalBrowserInPanel() {
    this.globalBrowser?.setRect(this.panelRect, this.panelClip, this.panelViewport);
    this.globalBrowser && (this.globalBrowser.stateListener = this.publishPanelState);
    this.publishPanelState(this.globalBrowser?.getPageState() ?? _de);
  }
  whenPanelMounted(arg1) {
    return this.panelRect
      ? Promise.resolve(true)
      : ((this.panelMounted ??= Promise.withResolvers()),
        Promise.race([
          this.panelMounted.promise,
          new Promise((arg12) => window.setTimeout(() => arg12(false), arg1)),
        ]));
  }
  pageFor(arg1, arg2) {
    let value = arg2?.retain() ?? Promise.resolve(),
      value2 = false,
      handleAction = () => arg1 === this.globalBrowser || arg1 === this.panelOccupant;
    return {
      webContentsId: () => arg1.webContentsId,
      pageState: () => {
        let pageState = arg1.getPageState();
        return {
          url: pageState.url,
          title: pageState.title,
        };
      },
      overlayZoom: () =>
        arg1 instanceof _bt ? arg1.presentedZoom() : arg1 instanceof vde ? arg1.pageZoom : 1,
      loadPage: async (arg12, arg22) => {
        let result = arg12.trim();
        if (!result)
          return {
            error: `action 'load-page' requires a 'url'.`,
          };
        let result2 = arg1.awaitNextLoad();
        arg1 instanceof vde ? arg1.load(result) : arg1.loadUrl(result);
        let value3 = await result2;
        if (!value3.error && handleAction()) for (let value4 of this.presenceNavListeners) value4(arg22);
        return value3;
      },
      waitForPage: async () => {
        if (arg1.webview) return (await value, await arg1.whenPageReady(), arg1.webContentsId);
      },
      captureGeometry: () => ({
        clipLimit: arg1.captureClipLimit(),
      }),
      withCaptureStaging: async (arg12) => {
        let value3 = arg2 && !arg2.isInPanel ? arg2.node : void 0;
        value3?.setCapturing(true);
        try {
          await arg1.withCaptureStaging((arg13) =>
            arg12({
              clipLimit: arg13,
            }),
          );
        } finally {
          value3?.setCapturing(false);
        }
      },
      release: () => {
        value2 || ((value2 = true), arg2 && (arg2.release(), this.reapplySelection()));
      },
    };
  }
  isInteractingPage(arg1) {
    return this.active !== null && arg1 instanceof Node && this.active.container.contains(arg1);
  }
  openPanel() {
    this.requestPanel();
  }
  pageForNode(arg1) {
    let result = this.browsers.get(arg1);
    if (result) return (result.sync(this.canvasClip()), this.pageFor(result, result));
  }
  async sidebarPage() {
    if ((this.requestPanel(), !(await this.whenPanelMounted(1e4)))) return;
    let panelOccupant = this.panelOccupant;
    return this.pageFor(panelOccupant ?? this.ensureGlobalBrowser(), panelOccupant ?? void 0);
  }
  sidebarState() {
    let value = (this.panelOccupant ?? this.globalBrowser)?.getPageState();
    if (value && r1(value.url))
      return {
        url: value.url,
        pick: value.pick,
      };
  }
  reapplySelection() {
    this.manager && this.handleSelectionChange(this.manager.selectionManager.selectedNodes);
  }
  captureStill(arg1) {
    return this.browsers.get(arg1)?.captureStill() ?? Promise.resolve(void 0);
  }
  async refreshSnapshot(arg1) {
    let result = this.browsers.get(arg1);
    result && !result.isParked && (await result.refreshSnapshot());
  }
  present(arg1, arg2) {
    let result = this.browsers.get(arg1);
    if (!result) return;
    this.panelOccupant === result && this.releasePanelOccupant();
    this.pendingTransplant === result && this.setPendingTransplant(null);
    this.desired === result && (this.desired = null);
    this.active === result && this.deactivate();
    let options = {
      browser: result,
      onStop: arg2,
    };
    this.presentations.add(options);
    return {
      place: (arg12) => {
        if (!this.presentations.has(options)) return;
        let result2 = this.canvasClip(),
          handleAction = (arg13) => ({
            x: result2.x + arg13.x,
            y: result2.y + arg13.y,
            width: arg13.width,
            height: arg13.height,
          });
        result.place(
          {
            ...arg12,
            rect: handleAction(arg12.rect),
            clip: handleAction(arg12.clip),
          },
          result2,
        );
      },
      focus: () => {
        this.presentations.has(options) && result.focus();
      },
      end: () => {
        this.presentations.delete(options) &&
          (result.place(void 0, this.canvasClip()), this.reapplySelection());
      },
    };
  }
  browserForWebContents(arg1) {
    for (let value of this.browsers.values()) if (value.webContentsId === arg1) return value;
  }
  async importElement(arg1, arg2, arg3, arg4, arg5) {
    let id2 = this.manager?.activePage.id;
    if (id2 === void 0) return;
    let result = this.pageFor(arg1, arg1 instanceof _bt ? arg1 : void 0),
      value;
    try {
      let value2 = await result.waitForPage();
      value2 !== void 0 &&
        (await result.withCaptureStaging(async () => {
          value = await this.ipc.request(`browser-node:import-element`, {
            webContentsId: value2,
            pageId: id2,
            parentId: arg2?.path,
            x: arg3,
            y: arg4,
            index: arg5,
          });
        }));
    } catch (error) {
      browserNodeRendererLogger.warn(`Browser element import failed:`, error);
    } finally {
      result.release();
    }
    if (!value?.success)
      (value?.error && browserNodeRendererLogger.warn(`Browser element import failed:`, value.error),
        _x.error(
          j4().formatMessage({
            id: `browser.toast.importElementFailed`,
            defaultMessage: `Failed to import the element.`,
          }),
        ));
    else for (let value2 of value.warnings ?? []) _x.warning(value2);
  }
  reconcileActive() {
    let value =
      this.desired?.webview &&
      this.desired.node.isInteracting &&
      (this.desired.isLive || !this.desired.pagePainted)
        ? this.desired
        : null;
    this.active !== value &&
      (this.deactivate(),
      (this.active = value),
      this.applyActivePointerEvents(),
      this.listenForSecondPress());
    this.active &&
      this.focusOnActivation &&
      ((this.focusOnActivation = false), this.active.webview?.focus());
  }
  listenForSecondPress() {
    let webContentsId = this.active?.webContentsId,
      value = this.manager?.stateManager.pressTracker.doublePressDeadline();
    !this.focusOnActivation &&
      webContentsId !== void 0 &&
      value !== void 0 &&
      value > Date.now() &&
      this.ipc.notify(`browser-node:listen-for-second-press`, {
        webContentsId,
        deadline: value,
      });
  }
  applyActivePointerEvents() {
    let active = this.active;
    if (!active) return;
    let value = !active.isLive || this.wheelLatchTimer !== void 0 || this.wheelLatchHeldByHover;
    active.container.style.pointerEvents = value ? `none` : `auto`;
    let value2 =
      !value && this.isInteractingPage(document.elementFromPoint(this.lastPointerX, this.lastPointerY));
    active.node.hasPointer = value2;
    value2 && this.manager?.setHighlight(active.node);
  }
  pointerOverActiveNode() {
    if (!this.active) return false;
    let boundingClientRect = this.active.container.getBoundingClientRect();
    return (
      this.lastPointerX >= boundingClientRect.left &&
      this.lastPointerX <= boundingClientRect.right &&
      this.lastPointerY >= boundingClientRect.top &&
      this.lastPointerY <= boundingClientRect.bottom
    );
  }
  deactivate() {
    let active = this.active;
    active &&
      ((this.active = null),
      this.wheelLatchTimer !== void 0 &&
        (window.clearTimeout(this.wheelLatchTimer), (this.wheelLatchTimer = void 0)),
      (this.wheelLatchHeldByHover = false),
      (active.container.style.pointerEvents = `none`),
      (active.node.hasPointer = false),
      active.webview?.blur());
  }
  async warmUpMissingStills() {
    let value = ++this.warmUpGeneration,
      items = [];
    for (let value2 of this.browsers.values()) {
      let result = eT(value2.node);
      if (!result || value2.webview || !r1(value2.node.properties.resolved.url)) continue;
      let value3 = await this.ipc.request(`stat-file`, result).catch(() => void 0);
      if (value !== this.warmUpGeneration) return;
      value3?.exists || items.push(value2);
    }
    let bounds = this.manager?.camera.bounds;
    if (!bounds) return;
    let handleAction = (arg1) => +!arg1.node.getVisualWorldBounds().intersects(bounds);
    items.sort((left, right) => handleAction(left) - handleAction(right));
    for (let value2 of items) this.enqueueWarmUp(value2, true);
  }
  async warmUpIfMissing(arg1) {
    let result = eT(arg1.node);
    if (!result || !r1(arg1.node.properties.resolved.url)) return;
    arg1.node.setCapturing(true);
    let value = await this.ipc.request(`stat-file`, result).catch(() => void 0);
    this.browsers.get(arg1.node) === arg1 &&
      (value?.exists ? arg1.node.setCapturing(false) : this.enqueueWarmUp(arg1, true));
  }
  enqueueWarmUp(arg1, arg2) {
    this.destroyed ||
      this.warmUpQueue.some((item) => item.browser === arg1) ||
      (this.warmUpQueue.push({
        browser: arg1,
        showProgress: arg2,
      }),
      arg2 && (arg1.node.setCapturing(true), arg1.node.setCaptureProgress(0)),
      this.runWarmUpQueue());
  }
  async runWarmUpQueue() {
    if (!this.warmUpRunning) {
      this.warmUpRunning = true;
      try {
        for (; !this.destroyed && this.warmUpQueue.length > 0; ) {
          let { browser, showProgress } = this.warmUpQueue.shift();
          await browser.warmUp(showProgress);
        }
      } finally {
        this.warmUpRunning = false;
      }
    }
  }
};

export { vbt };
