import {
  $8t,
  $Ie,
  $e,
  A2t,
  AgentCursorManager,
  AssetManager,
  Bht,
  C3,
  Cet,
  Evt,
  Ex,
  FS,
  FileManager,
  GWe,
  Hyt,
  J0t,
  K8t,
  LXe,
  L_t,
  Logger,
  Nnt,
  Ow,
  Pyt,
  Q4,
  R9,
  RS,
  Ryt,
  S3,
  SXe,
  SceneGraph,
  SelectionManager,
  SkiaRenderer,
  Svt,
  T6,
  U1t,
  Uvt,
  Vvt,
  W1t,
  Xw,
  Xyt,
  _x,
  _yt,
  a3,
  bet,
  byt,
  co,
  cyt,
  d3,
  d5,
  eyt,
  f3,
  ga,
  gyt,
  h0t,
  j2t,
  j4,
  lQe,
  lb,
  mx,
  nyt,
  pet,
  q,
  qyt,
  s3,
  snt,
  tvt,
  tyt,
  u6,
  v2,
  wQe,
  wyt,
  zS,
} from "../runtime.js";

var textEditorManagerLogger = new Logger(`pencil-editor:text-editor-manager`);
var N2t = class {
  constructor(arg1) {
    this.sm = arg1;
  }
  startTextEditing(arg1) {
    this.sm.scenegraph.isReadonly ||
      (this.sm.stateManager.transitionTo(new Xyt(this.sm)),
      this.sm.eventEmitter.emit(`startTextEdit`, arg1));
  }
  finishTextEditing(arg1) {
    this.sm.stateManager.state instanceof Xyt &&
      (this.sm.stateManager.transitionTo(new FS(this.sm)),
      this.sm.eventEmitter.emit(`finishTextEdit`),
      arg1?.keepTool || this.sm.setActiveTool(this.sm.defaultTool));
  }
  async createAndEditTextNode(arg1, arg2, arg3) {
    let sm2 = this.sm,
      result = sm2.camera.toScreen(arg1.x, arg1.y),
      result2 = sm2.camera.toScreen(arg2.x, arg2.y),
      result3 = a3(result.x, result.y, result2.x, result2.y),
      result4 = a3(arg1.x, arg1.y, arg2.x, arg2.y),
      result5 = sm2.scenegraph.beginUpdate();
    if (!result5) return;
    let value = arg3 ?? sm2.activePage,
      result6 = sm2.tileRenderer.readPixel(result.x, result.y),
      value2 = result6 ? lQe(result6[0] / 255, result6[1] / 255, result6[2] / 255) : `#ffffff`,
      value3 = sm2.didDrag && result3.width > 30 && result3.height > 10;
    try {
      let result7 = value.worldToLocal(value3 ? result4.x : arg1.x, value3 ? result4.y : arg1.y),
        options = {
          x: result7.x,
          y: result7.y,
          fills: [
            {
              type: T6.Color,
              enabled: true,
              color: value2,
            },
          ],
          textContent: ``,
          fontSize: 16,
        };
      if (value3) {
        let result9 = value.worldToLocal(result4.x + result4.width, result4.y + result4.height);
        options.width = Math.abs(result9.x - result7.x);
        options.height = Math.abs(result9.y - result7.y);
      }
      let result8 = sm2.scenegraph.createAndInsertNode(
        result5,
        void 0,
        `text`,
        lb(`text`, options),
        value,
      );
      sm2.trackCreatedNodes([result8], `tool`);
      this.startTextEditing(new LXe(result8, sm2));
      sm2.scenegraph.commitBlock(result5, {
        undo: true,
      });
    } catch (error) {
      textEditorManagerLogger.error(`Error during text node creation:`, error);
      sm2.stateManager.state instanceof Bht && sm2.stateManager.transitionTo(new FS(sm2));
    }
  }
};
var sceneManagerLogger = new Logger(`pencil-editor:scene-manager`);
var F2t = 0.17;
var I2t = 70;
var L2t = 24;
var R2t = 12;
var z2t = mx ? (arg1) => setTimeout(arg1, 1e3 / 60) : window.requestAnimationFrame.bind(window);
var B2t = {
  dark: u6(`#18181b`),
  light: u6(`#f6f6f6`),
};
var V2t = {
  dark: u6(`#ffffff`),
  light: u6(`#000000`),
};
var H2t = 15e3;
var lw = (function (arg1) {
  arg1[(arg1.Opening = 0)] = `Opening`;
  arg1[(arg1.Preparing = 1)] = `Preparing`;
  arg1[(arg1.Reopening = 2)] = `Reopening`;
  arg1[(arg1.Ready = 3)] = `Ready`;
  return arg1;
})({});
var U2t = (function (arg1) {
  arg1[(arg1.Top = 0)] = `Top`;
  arg1[(arg1.Right = 1)] = `Right`;
  arg1[(arg1.Bottom = 2)] = `Bottom`;
  arg1[(arg1.Left = 3)] = `Left`;
  return arg1;
})({});
var SceneManager = class {
  get handedOffBrowserNode() {
    return this._handedOffBrowserNode;
  }
  setHandedOffBrowserNode(arg1) {
    if (this._handedOffBrowserNode === arg1) return;
    let _handedOffBrowserNode = this._handedOffBrowserNode;
    this._handedOffBrowserNode = arg1;
    _handedOffBrowserNode && _handedOffBrowserNode.damage();
    arg1 && arg1.damage();
  }
  get activePage() {
    return this._activePage;
  }
  get documentLoadState() {
    return this._documentLoadState;
  }
  get isOpeningDocument() {
    switch (this._documentLoadState) {
      case 0:
      case 2:
        return true;
      case 1:
      case 3:
        return false;
      default: {
        let _documentLoadState = this._documentLoadState;
        throw Error(`Unhandled document load state: ${_documentLoadState}`);
      }
    }
  }
  get signal() {
    return this.lifetime.signal;
  }
  get destroyed() {
    return this.lifetime.signal.aborted;
  }
  get isCanvasUIVisible() {
    return this._isCanvasUIVisible;
  }
  constructor(
    arg1,
    arg2,
    arg3,
    arg4,
    arg5,
    arg6,
    arg7,
    arg8,
    arg9,
    arg10,
    arg11,
    arg12,
    arg13,
    arg14,
    arg15,
    arg16,
    arg17,
  ) {
    this.activeTool = `move`;
    this.defaultTool = `move`;
    this.didDrag = false;
    this.eventEmitter = new $e();
    this._documentLoadState = 0;
    this.inputBlocked = false;
    this.openCount = 0;
    this.documentLoad = void 0;
    this.openPath = void 0;
    this.reportedLinkPath = void 0;
    this.documentLink = void 0;
    this.hasUnserializedChanges = false;
    this.documentModifiedQueued = false;
    this._highlightedNode = void 0;
    this._canvasTooltip = void 0;
    this._canvasMenu = void 0;
    this.suppressedTooltipLabel = void 0;
    this.lifetime = new AbortController();
    this.openColorPickers = [];
    this.currentTime = performance.now();
    this.deltaTime = 0;
    this.activeRenderLoop = false;
    this.framesRequested = 0;
    this._renderLoopStopped = false;
    this.currentCursor = `default`;
    this.lockedCursor = void 0;
    this.queuedFrameEvents = new Set();
    this._isCanvasUIVisible = false;
    this.hostInsets = [0, 0, 0, 0];
    this.visualOffsetAnimations = [];
    this.browserShadow = 0;
    this.browserShadowShape = new Float32Array(12);
    this.animationDeltaTime = 0;
    this.animationTimeMs = 0;
    this.showAssetStats = false;
    this.tick = (arg18) => {
      if (!this.destroyed) {
        this.framesRequested > 0 && --this.framesRequested;
        this.deltaTime = d3(0, (arg18 - this.currentTime) / 1e3, 0.1);
        this.currentTime = arg18;
        try {
          this.beforeUpdate();
          this.afterUpdate();
          this.flushDebouncedEvents();
        } catch (error) {
          this.failRenderLoop(error);
          return;
        }
        this.framesRequested > 0 ? z2t(this.tick) : (this.activeRenderLoop = false);
      }
    };
    this.handleConfigChange = () => {
      this.requestFrame();
    };
    this.emitDocumentModified = () => {
      this.documentModifiedQueued = false;
      this.eventEmitter.emit(`document-modified`);
    };
    this.isSignedIn = arg16;
    this.telemetry = arg11;
    this.resolveVariableConflicts = arg13;
    this.variableManager = new $8t(this);
    this.browserManager = arg17;
    this.scenegraph = new SceneGraph(this);
    this.containerBounds = arg2;
    this.overlayBounds = arg2;
    this.colorScheme = arg3;
    this.ipc = arg4;
    this.resourceLoader = new GWe(arg4, this.signal, () => this.documentManager.document.uri);
    q.abortSignal.addEventListener(
      `abort`,
      () => {
        this.failRenderLoop(q.abortSignal.reason);
      },
      {
        signal: this.signal,
        once: true,
      },
    );
    this.camera = new wQe(SXe());
    this.damageTracker = new h0t(this);
    this.tileRenderer = new J0t(this);
    this.skiaRenderer = new SkiaRenderer(this, arg1);
    this.agentCursors = new AgentCursorManager(this);
    this.guidesGraph = new U1t(this);
    this.selectionManager = new SelectionManager(this, arg12);
    this.nodeManager = new wyt(this);
    this.textEditorManager = new N2t(this);
    this.fileManager = new FileManager(this);
    this.snapManager = new Evt(this);
    this.measurementManager = new byt(this);
    this.documentSearch = new cyt(this);
    this.canvasSpotlight = new eyt(this);
    this.assetStatsOverlay = new Vvt(this);
    this.scrollbars = new Pyt(this);
    this.commentManager = new tyt(this);
    this.undoManager = new W1t(this);
    this.scriptManager = new tvt();
    this.scriptNodeRunner = new Svt(this);
    this.stateManager = new A2t(this);
    this.assetManager = new AssetManager(this);
    this.shaderManager = new snt(this);
    this.sdfManager = new Ryt(this);
    this.backdropManager = new Uvt(this);
    this.documentManager = new K8t(this, arg9, arg10);
    this._activePage = this.documentManager.document.pages[0];
    this.deferredAPI = new nyt(arg4, this.signal, arg5, arg6);
    this.billingManager = arg7;
    this.pendingImages = new bet(this);
    this.generations = new Cet(this);
    this.imageGeneratorManager = new _yt(this, arg4, this.deferredAPI.sendAPIRequest);
    this.imageTransformManager = new pet(this, arg4, this.deferredAPI.sendAPIRequest);
    this.svgGeneratorManager = new j2t(this, this.deferredAPI.sendAPIStreamRequest);
    this.iconManager = new gyt(this);
    this.resizeHandles = new Nnt(this);
    this.slidesManager = new qyt(this);
    this.actions = new L_t(this);
    this.selectionProperties = new Hyt(this);
    this.isFeatureEnabled = arg15;
    this.config = arg8;
    this.config.on(`change`, this.handleConfigChange);
    this.camera.on(`change`, () => {
      this.queuedFrameEvents.add(`cameraChangeDebounced`);
      this.stateManager.handleCameraChange();
      this.requestFrame();
    });
    this.eventEmitter.on(`stateChange`, () => {
      this.applyInteractionsEnabled();
    });
    this.eventEmitter.on(`actionStateChangeDebounced`, () => {
      this.applyInteractionsEnabled();
    });
    let value = new Set();
    this.eventEmitter.on(`selectionChange`, (arg18) => {
      if (
        (this.queuedFrameEvents.add(`selectionChangeDebounced`),
        this.invalidateAnimatingNodes(),
        !this.browserManager)
      ) {
        let value2 = new Set();
        for (let value3 of arg18)
          value3.type === `browser` && (value2.add(value3), value.has(value3) || value3.damage());
        for (let value3 of value) value2.has(value3) || value3.damage();
        value = value2;
      }
    });
    this.scenegraph.on(`nodePropertyChange`, (arg18, arg22) => {
      switch (
        (this.selectionManager.selectedNodes.has(arg18) &&
          this.queuedFrameEvents.add(`selectedNodePropertyChangeDebounced`),
        arg22)
      ) {
        case `hasAnimations`:
        case `children`:
        case `parent`:
          this.invalidateAnimatingNodes();
      }
    });
    this.scenegraph.on(`rejectedUpdates`, arg14);
    this.resize(arg2);
    this.setActiveTool(this.defaultTool);
    this.stateManager.state.onEnter();
    this.browserManager?.setSceneManager(this);
  }
  setChatManager(arg1) {
    this.chatManager = arg1;
  }
  getCurrentOrganizationId() {
    return $Ie(this.ipc);
  }
  async open(arg1) {
    this.openCount += 1;
    let openCount = this.openCount;
    switch (this._documentLoadState) {
      case 0:
      case 1:
        (this.documentLink != null && (this.openPath = ga(this.documentLink())),
          this.setDocumentLoadState(0));
        break;
      case 2:
        break;
      case 3:
        ((this.openPath = this._activePage.getPath()), this.setDocumentLoadState(2));
        break;
      default: {
        let _documentLoadState = this._documentLoadState;
        throw Error(`Unhandled document load state: ${_documentLoadState}`);
      }
    }
    let value = false,
      value2;
    this.stateManager.transitionTo(new FS(this));
    let documentLoad = this.documentLoad,
      handleAction = () => {},
      value3 = new Promise((arg12) => {
        handleAction = arg12;
      });
    this.documentLoad = value3;
    try {
      if (
        (documentLoad != null && (await documentLoad),
        (value = await this.fileManager.open(arg1)),
        openCount === this.openCount && this.openPath != null)
      ) {
        let nodeByPath = this.scenegraph.getNodeByPath(this.openPath);
        nodeByPath?.page != null &&
          this.canBeActive(nodeByPath.page) &&
          (nodeByPath.page !== this._activePage && this.showOpenedPage(nodeByPath.page),
          nodeByPath.isPage || this.selectionManager.setSelection(new Set([nodeByPath])));
      }
      this.browserManager?.documentOpened();
    } finally {
      this.documentLoad === value3 && (this.documentLoad = void 0);
      handleAction();
      openCount === this.openCount && (value2 = this.finishOpening(openCount));
    }
    await value2;
    return value;
  }
  finishOpening(arg1) {
    switch (this._documentLoadState) {
      case 0:
        if (mx) {
          this.setDocumentLoadState(3);
          return;
        }
        return (this.setDocumentLoadState(1), this.prepareDocument(arg1));
      case 2:
        this.setDocumentLoadState(3);
        return;
      case 1:
      case 3:
        return;
      default: {
        let _documentLoadState = this._documentLoadState;
        throw Error(`Unhandled document load state: ${_documentLoadState}`);
      }
    }
  }
  prepareDocument(arg1) {
    return new Promise((arg12) => {
      let result = setTimeout(() => {
        this.showDocument(arg1);
        arg12();
      }, H2t);
      this.waitForRenderResources().then(() => {
        clearTimeout(result);
        this.showDocument(arg1);
        arg12();
      });
    });
  }
  showDocument(arg1) {
    if (this.destroyed || arg1 !== this.openCount || this._documentLoadState !== 1) return;
    let singleSelectedNode = this.selectionManager.getSingleSelectedNode();
    singleSelectedNode == null
      ? this.fitCameraToActivePage()
      : (this.scenegraph.updateLayout(),
        this.camera.zoomToBounds(singleSelectedNode.getWorldBounds(), 40, {
          maxZoom: 1,
        }));
    this.tileRenderer.paintScreen();
    this.setDocumentLoadState(3);
    this.requestFrame();
  }
  setDocumentLoadState(arg1) {
    this._documentLoadState !== arg1 &&
      ((this._documentLoadState = arg1),
      this.applyInteractionsEnabled(),
      this.eventEmitter.emit(`document-load-state-changed`),
      this.reportLinkedNode());
  }
  reportLinkedNode() {
    if (this._documentLoadState === 3) {
      let path = this.nodeToLink().getPath();
      path !== this.reportedLinkPath &&
        ((this.reportedLinkPath = path), this.ipc.notify(`linked-node-changed`, path));
    }
  }
  setInput(arg1) {
    this.input = arg1;
    this.applyInteractionsEnabled();
  }
  setCanvasLayout(arg1, arg2, arg3) {
    let value = !arg1.equals(this.containerBounds);
    value && ((this.containerBounds = arg1), this.resize(arg1));
    this.overlayBounds = arg2;
    this._isCanvasUIVisible = arg3;
    this.updateCameraInsets();
    value && this.eventEmitter.emit(`containerResize`);
    this.slidesManager.onCanvasLayoutChange();
  }
  setHostInset(arg1, arg2) {
    this.hostInsets[arg1] !== arg2 &&
      ((this.hostInsets[arg1] = arg2),
      this.updateCameraInsets(),
      this.slidesManager.onCanvasLayoutChange());
  }
  updateCameraInsets() {
    let containerBounds = this.containerBounds,
      overlayBounds = this.overlayBounds,
      number = 0,
      number2 = 0,
      number3 = 0;
    this.stateManager.state instanceof RS
      ? (number = 40)
      : this._isCanvasUIVisible && ((number2 = 58), (number3 = 52));
    let hostInsets = this.hostInsets,
      value = hostInsets[0],
      value2 = value > 0 && number2 > 0 ? 8 : number2;
    this.camera.setScreenInsets(
      value + Math.max(value2, overlayBounds.top - containerBounds.top - number),
      Math.max(0, containerBounds.right - overlayBounds.right - number) + hostInsets[1],
      Math.max(number2, containerBounds.bottom - overlayBounds.bottom - number, hostInsets[2]),
      Math.max(Math.max(0, overlayBounds.left - containerBounds.left - number) + number3, hostInsets[3]),
    );
  }
  resize(arg1) {
    this.camera.setScreenBounds(arg1.x, arg1.y, arg1.width, arg1.height, SXe());
    this.skiaRenderer.resize();
  }
  queueFrameEvent(arg1) {
    this.queuedFrameEvents.add(arg1);
    this.requestFrame();
  }
  flushDebouncedEvents() {
    this.queuedFrameEvents.has(`selectionChangeDebounced`) && this.reportLinkedNode();
    for (let value of this.queuedFrameEvents) this.eventEmitter.emit(value);
    this.queuedFrameEvents.clear();
    this.selectionProperties.flush();
  }
  get renderLoopStopped() {
    return this._renderLoopStopped;
  }
  failRenderLoop(arg1) {
    this._renderLoopStopped ||
      (sceneManagerLogger.error(`Error during frame update`, arg1),
      v2(arg1),
      (this._renderLoopStopped = true),
      this.eventEmitter.emit(`renderLoopFailed`));
  }
  hasPendingRenderResources() {
    return (
      this.scriptNodeRunner.hasPendingScripts ||
      this.skiaRenderer.fontManager.hasLoadingAssets ||
      this.shaderManager.hasLoadingAssets
    );
  }
  async waitForRenderResources() {
    do {
      if (
        (await this.scriptNodeRunner.waitForCompletion(),
        await this.skiaRenderer.fontManager.waitForAllFontsLoaded(),
        await this.shaderManager.waitForAllAssetsLoaded(),
        this.destroyed)
      )
        return;
      this.scenegraph.updateLayout();
    } while (this.hasPendingRenderResources());
  }
  requestFrame() {
    mx ||
      this._renderLoopStopped ||
      (this.activeRenderLoop ||
        ((this.currentTime = performance.now()), (this.activeRenderLoop = true), z2t(this.tick)),
      (this.framesRequested = 1));
  }
  get highlightedNode() {
    return this._highlightedNode;
  }
  get canvasTooltip() {
    return this._canvasTooltip;
  }
  hideCanvasTooltip() {
    this.suppressedTooltipLabel = this._canvasTooltip?.content.label;
    this.setCanvasTooltip(void 0);
  }
  clearCanvasHover() {
    this.guidesGraph.frameNamesManager?.clearHover();
    this.resizeHandles.clearHover();
    this.requestFrame();
  }
  setCanvasTooltip(arg1) {
    let _canvasTooltip = this._canvasTooltip;
    _canvasTooltip === arg1 ||
      (_canvasTooltip &&
        arg1 &&
        _canvasTooltip.content === arg1.content &&
        _canvasTooltip.anchor.equals(arg1.anchor)) ||
      ((this._canvasTooltip = arg1), this.eventEmitter.emit(`canvasTooltipChange`, arg1));
  }
  get canvasMenu() {
    return this._canvasMenu;
  }
  setCanvasMenu(arg1) {
    this._canvasMenu !== arg1 &&
      ((this._canvasMenu = arg1), this.eventEmitter.emit(`canvasMenuChange`, arg1));
  }
  closeCanvasMenu(arg1) {
    this._canvasMenu?.owner === arg1 && this.setCanvasMenu(void 0);
  }
  setHighlight(arg1) {
    this._highlightedNode !== arg1 &&
      ((this._highlightedNode = arg1),
      this.eventEmitter.emit(`nodeHighlightChange`),
      this.requestFrame());
  }
  revealNode(arg1) {
    arg1.destroyed ||
      (this.showPageOf(arg1),
      this.scenegraph.updateLayout(),
      this.selectionManager.setSelection(new Set([arg1])),
      this.camera.zoomToBounds(arg1.getWorldBounds(), 40, {
        animate: true,
        maxZoom: 1,
      }));
  }
  getBackgroundColor() {
    return this.colorScheme === `dark` ? B2t.dark : B2t.light;
  }
  clearDocument() {
    this.selectionManager.clearSelection();
    this.selectionManager.dismissReturnToInstance();
    this.undoManager.clear();
    this.variableManager.clear();
    this.pendingImages.clear();
    this.scenegraph.clear();
    this.damageTracker.clear();
    this.tileRenderer.invalidateAll();
    this.assetManager.clear();
    this.documentManager.clear();
    this.skiaRenderer.fontManager.setDocumentFontLibrary(void 0);
    this.agentCursors.pagesCleared();
    this.showOpenedPage(this.documentManager.document.pages[0]);
  }
  fitCameraToActivePage() {
    this.scenegraph.updateLayout();
    let worldBounds = this._activePage.getWorldBounds();
    worldBounds.isEmpty()
      ? (this.camera.setZoom(1, false), this.camera.setCenter(0, 0))
      : this.camera.zoomToBounds(worldBounds, 40, {
          maxZoom: 1,
        });
  }
  showPageOf(arg1) {
    let page = arg1.page;
    page != null && this.canBeActive(page) && this.setActivePage(page);
  }
  nodeToLink() {
    return this.selectionManager.getSingleSelectedNode() ?? this._activePage;
  }
  isOnActivePage(arg1) {
    return arg1.page === this._activePage;
  }
  cameraOf(arg1) {
    return arg1 === this._activePage
      ? {
          centerX: this.camera.centerX,
          centerY: this.camera.centerY,
          zoom: this.camera.zoom,
        }
      : arg1.savedCamera;
  }
  cameraBoundsOf(arg1) {
    let savedCamera = arg1.savedCamera;
    if (arg1 === this._activePage || savedCamera == null) return this.camera.bounds;
    let bounds = this.camera.bounds,
      result = s3(this.camera.zoom, savedCamera.zoom),
      value = bounds.width * result,
      value2 = bounds.height * result;
    return Q4.MakeXYWH(savedCamera.centerX - value / 2, savedCamera.centerY - value2 / 2, value, value2);
  }
  setActivePage(arg1) {
    if (!this.canBeActive(arg1))
      throw Error(
        `Page '${arg1.id}' can't be the active page: it was removed or belongs to another document.`,
      );
    this._activePage !== arg1 && (this.endInteraction(), this.showPage(arg1));
  }
  endInteraction() {
    this.textEditorManager.finishTextEditing({
      keepTool: true,
    });
    this.stateManager.transitionTo(new FS(this));
  }
  canBeActive(arg1) {
    return !arg1.destroyed && arg1.document === this.documentManager.document;
  }
  showOpenedPage(arg1) {
    this._activePage = arg1;
    this.activePageChanged();
  }
  showPage(arg1) {
    this.setHighlight(void 0);
    this.guidesGraph.clear();
    this._activePage.savedCamera = this.cameraOf(this._activePage);
    this._activePage = arg1;
    arg1.savedCamera == null
      ? this.fitCameraToActivePage()
      : (this.camera.setZoom(arg1.savedCamera.zoom, false),
        this.camera.setCenter(arg1.savedCamera.centerX, arg1.savedCamera.centerY));
    this.activePageChanged();
  }
  activePageChanged() {
    this.tileRenderer.clear();
    this.invalidateAnimatingNodes();
    this.eventEmitter.emit(`activePageChange`);
    this.selectionManager.notifySelectionChange();
  }
  async checkImageGenerationQuota() {
    let value = await this.billingManager.status(co);
    value.allowed ||
      (this.telemetry(`billing-limit-reached`, {
        featureKey: co,
        organizationId: value.organizationId,
        limit: value.limit,
        source: `image-generation-preflight`,
      }),
      this.eventEmitter.emit(`imageGenerationLimitReached`, value));
    return value;
  }
  destroy() {
    this.destroyed ||
      (this.lifetime.abort(),
      this.eventEmitter.removeAllListeners(),
      this.scenegraph.removeAllListeners(),
      this.config.off(`change`, this.handleConfigChange),
      this.input?.destroy(),
      (this.input = void 0),
      this.stateManager.state.onExit(),
      this.stateManager.destroy(),
      this.browserManager?.setSceneManager(void 0),
      this.actions.destroy(),
      this.selectionProperties.destroy(),
      this.resizeHandles.destroy(),
      this.measurementManager.destroy(),
      this.documentSearch.destroy(),
      this.assetStatsOverlay.destroy(),
      this.agentCursors.destroy(),
      this.clearDocument(),
      this.scriptNodeRunner.destroy(),
      this.guidesGraph.frameNamesManager?.destroy(),
      this.tileRenderer.destroy(),
      this.assetManager.destroy(),
      this.shaderManager.dispose(),
      this.backdropManager.clear(),
      this.sdfManager.clearTextures(),
      this.iconManager.destroy(),
      this.skiaRenderer.destroy());
  }
  animateVisualOffset(arg1, arg2, arg3, arg4) {
    mx ||
      (f3(arg2, 0, 0.5) && f3(arg3, 0, 0.5) && f3(arg4, 1, 0.05)
        ? (arg1.setVisualOffset(0, 0), (arg1.visualOpacity = 1))
        : (arg1.setVisualOffset(arg2, arg3),
          (arg1.visualOpacity = arg4),
          this.visualOffsetAnimations.includes(arg1) || this.visualOffsetAnimations.push(arg1)));
  }
  withoutAnimations(arg1) {
    let items = [];
    for (let value of this.visualOffsetAnimations)
      (items.push({
        node: value,
        x: value.visualOffset[0],
        y: value.visualOffset[1],
        opacity: value.visualOpacity,
      }),
        value.setVisualOffset(0, 0),
        (value.visualOpacity = 1));
    try {
      return arg1();
    } finally {
      for (let value of items)
        (value.node.setVisualOffset(value.x, value.y), (value.node.visualOpacity = value.opacity));
    }
  }
  removeAnimation(arg1) {
    let result = this.visualOffsetAnimations.indexOf(arg1);
    result !== -1 && this.removeAnimationForIndex(result);
  }
  collectAnimatedParents(arg1, arg2) {
    for (let parent = arg1.parent; parent != null && !parent.isPage; parent = parent.parent)
      if ((arg2.add(parent), !parent.resizesWithChildren())) return;
  }
  animateLayoutChange(arg1, arg2, arg3) {
    let value = new Map();
    for (let value2 of arg1)
      if (value2.hasLayout())
        for (let value3 of value2.children)
          arg2?.has(value3) ||
            (value.set(value3, [
              value3.properties.resolved.x + value3.visualOffset[0],
              value3.properties.resolved.y + value3.visualOffset[1],
            ]),
            value3.setVisualOffset(0, 0));
    this.scenegraph.updateLayout();
    arg3?.();
    for (let [value2, value3] of value) {
      let value4 = value3[0] - value2.properties.resolved.x,
        value5 = value3[1] - value2.properties.resolved.y;
      this.animateVisualOffset(value2, value4, value5, value2.visualOpacity);
    }
  }
  removeAnimationForIndex(arg1) {
    arg1 >= this.visualOffsetAnimations.length ||
      ((this.visualOffsetAnimations[arg1] =
        this.visualOffsetAnimations[this.visualOffsetAnimations.length - 1]),
      --this.visualOffsetAnimations.length);
  }
  invalidateAnimatingNodes() {
    this.animatingNodes = void 0;
    this.requestFrame();
  }
  beforeUpdate() {
    this.camera.isAnimating &&
      (this.camera.advanceAnimation(this.deltaTime), this.camera.isAnimating && this.requestFrame());
    this.stateManager.updatePointerAfterCameraMove();
    this.agentCursors.update();
    let singleSelectedNode = this.selectionManager.getSingleSelectedNode(),
      value =
        singleSelectedNode instanceof Xw && singleSelectedNode.hasPointer ? singleSelectedNode : void 0;
    value && (this.browserShadowNode = value);
    let value2 = +!!value;
    if (
      (this.browserShadow !== value2 &&
        ((this.browserShadow = C3(this.browserShadow, value2, R2t, this.deltaTime)),
        f3(this.browserShadow, value2, 0.01) ? (this.browserShadow = value2) : this.requestFrame()),
      this.browserShadow === 0 && (this.browserShadowNode = void 0),
      !this.animatingNodes)
    ) {
      this.animatingNodes = new Set();
      for (let value3 of this.selectionManager.selectedNodes) K2t(value3, this.animatingNodes);
      let state = this.stateManager.state;
      state instanceof RS &&
        !state.currentSlide.destroyed &&
        K2t(state.currentSlide, this.animatingNodes);
    }
    if (this.animatingNodes.size > 0 || this.visualOffsetAnimations.length > 0) {
      let deltaTime = this.deltaTime;
      for (let number = 0; number < this.visualOffsetAnimations.length; ) {
        let value3 = this.visualOffsetAnimations[number];
        !value3.destroyed &&
        (value3.setVisualOffset(
          C3(value3.visualOffset[0], 0, 20, deltaTime),
          C3(value3.visualOffset[1], 0, 20, deltaTime),
        ),
        (value3.visualOpacity = C3(value3.visualOpacity, 1, 5, deltaTime)),
        !f3(value3.visualOffset[0], 0, 0.5) ||
          !f3(value3.visualOffset[1], 0, 0.5) ||
          !f3(value3.visualOpacity, 1, 0.05))
          ? number++
          : (value3.setVisualOffset(0, 0),
            (value3.visualOpacity = 1),
            this.removeAnimationForIndex(number));
      }
    }
    if (this.tileRenderer.showsAllDamage) {
      let value3 = this.animationDeltaTime + this.deltaTime;
      this.animationDeltaTime = 0;
      this.animationTimeMs += value3 * 1e3;
      for (let value4 of this.animatingNodes)
        (value4.advanceAnimation(
          value3,
          this.input && value4.getWorldMatrix().applyInverse(this.input.worldMouse),
        ),
          value4.damage(value4.animatedShaderBinding));
      this.assetManager.repaintProducing();
    } else this.animationDeltaTime += this.deltaTime;
    this.measurementManager.update();
    this.documentSearch.update();
    this.scenegraph.notifyNameListeners();
    this.canvasSpotlight.update();
  }
  afterUpdate() {
    this.eventEmitter.emit(`afterUpdate`);
    this.skiaRenderer.render();
  }
  setInputBlocked(arg1) {
    this.inputBlocked !== arg1 && ((this.inputBlocked = arg1), this.applyInteractionsEnabled());
  }
  applyInteractionsEnabled() {
    if (this.input != null)
      switch (this._documentLoadState) {
        case 0:
        case 1:
          this.input.setEnabled(d5.None);
          break;
        case 2:
        case 3:
          this.input.setEnabled(this.inputBlocked ? d5.None : G2t(this.actions.scope()));
          break;
        default: {
          let _documentLoadState = this._documentLoadState;
          throw Error(`Unhandled document load state: ${_documentLoadState}`);
        }
      }
  }
  trackCreatedNodes(arg1, arg2) {
    let value = new Map();
    for (let value2 of arg1) value.set(value2.type, (value.get(value2.type) ?? 0) + 1);
    for (let [value2, value3] of value)
      this.telemetry(`node-created`, {
        type: value2,
        source: arg2,
        count: value3,
      });
  }
  setActiveTool(arg1, arg2) {
    if (this.activeTool === arg1 || (this.input != null && !(this.input.enabled() & d5.Editing))) return;
    arg2?.userInitiated &&
      this.telemetry(`set-active-tool`, {
        tool: arg1,
      });
    let activeTool = this.activeTool;
    this.activeTool = arg1;
    arg1 === `comment` &&
      !this.config.data.showCommentMarkers &&
      this.config.set(`showCommentMarkers`, true);
    this.guidesGraph.finishDrawingGuide();
    sceneManagerLogger.debug(`Active tool:`, this.activeTool);
    this.eventEmitter.emit(`toolChange`, this.activeTool);
    this.stateManager.onToolChange(activeTool, arg1);
  }
  getActiveTool() {
    return this.activeTool;
  }
  roundToPixelGrid(arg1, value = 1) {
    this.config.data.roundToPixels && ((arg1.x = S3(arg1.x, value)), (arg1.y = S3(arg1.y, value)));
  }
  roundToPixelGridAlongRay(arg1, arg2, value = 1) {
    if (!this.config.data.roundToPixels) return;
    let value2 = arg2.x - arg1.x,
      value3 = arg2.y - arg1.y,
      value4,
      number = 0,
      number2 = 0;
    if (Math.abs(value2) > 1e-6) {
      let result = S3(arg2.x, value),
        value5 = (result - arg1.x) / value2;
      value5 >= 0 && ((value4 = value5), (number = 0), (number2 = result));
    }
    if (Math.abs(value3) > 1e-6) {
      let result = S3(arg2.y, value),
        value5 = (result - arg1.y) / value3;
      value5 >= 0 &&
        (value4 == null || Math.abs(value5 - 1) < Math.abs(value4 - 1)) &&
        ((value4 = value5), (number = 1), (number2 = result));
    }
    value4 != null &&
      (number === 0
        ? ((arg2.x = number2), (arg2.y = arg1.y + value3 * value4))
        : ((arg2.x = arg1.x + value2 * value4), (arg2.y = number2)));
  }
  setCursor(arg1) {
    this.lockedCursor ?? this.applyCursor(arg1);
  }
  applyCursor(arg1) {
    this.currentCursor !== arg1 &&
      ((this.currentCursor = arg1), this.eventEmitter.emit(`didChangeCursor`, arg1));
  }
  lockCursor(arg1) {
    this.lockedCursor = arg1;
    this.applyCursor(arg1);
  }
  lockCurrentCursor() {
    this.lockedCursor = this.currentCursor;
  }
  unlockCursor() {
    this.lockedCursor = void 0;
  }
  renderBrowserShadow(arg1, arg2) {
    let items = [...(this.colorScheme === `dark` ? V2t.dark : V2t.light)];
    items[3] *= F2t * this.browserShadow;
    let browserShadowNode = this.browserShadowNode,
      analyticShadowRenderer = arg1.analyticShadowRenderer;
    if (
      this.browserShadow === 0 ||
      !browserShadowNode ||
      browserShadowNode.destroyed ||
      !this.isOnActivePage(browserShadowNode) ||
      !analyticShadowRenderer.isAvailable() ||
      !arg1.usesGpuEffects(Ow.Canvas) ||
      !browserShadowNode.silhouetteAsAnalyticShape(Ex.Full, this.browserShadowShape)
    )
      return;
    let zoom = this.camera.zoom;
    arg2.save();
    arg2.concat(browserShadowNode.getWorldMatrix().toArray(arg1.matrixArrayScratch));
    analyticShadowRenderer.drawDropShadow(
      arg2,
      this.browserShadowShape,
      0,
      L2t / zoom,
      I2t / 2 / zoom,
      items,
      q.BlendMode.SrcOver,
      true,
      zoom * this.camera.pixelRatio,
    );
    arg2.restore();
  }
  render(arg1, arg2) {
    if (!this.stateManager.state.hidesSelectionOutline) {
      let value = 1 / this.camera.zoom,
        selectedNodes = this.selectionManager.selectedNodes;
      if (selectedNodes.size <= 20000) {
        let view = this.camera.renderBounds,
          pad = 4 * value;
        for (let value2 of selectedNodes) {
          if (value2.destroyed || value2.isPage) continue;
          let bounds = value2.getVisualWorldBounds();
          bounds.maxX < view.minX - pad ||
            bounds.minX > view.maxX + pad ||
            bounds.maxY < view.minY - pad ||
            bounds.minY > view.maxY + pad ||
            arg1.renderNodeOutline(value2, value);
        }
      }
    }
    this.stateManager.render(arg1, arg2);
    this.snapManager.render(arg2);
  }
  renderScreenspace(arg1, arg2) {
    this.resizeHandles.render(arg1, arg2);
    this.guidesGraph.render(arg1, arg2);
    this.guidesGraph.frameNamesManager?.render(arg1, arg2);
    this.resizeHandles.renderTopEdgeView(arg1, arg2);
    this.measurementManager.render(arg1, arg2);
    this.showAssetStats && this.assetStatsOverlay.render(arg1, arg2);
    this.canvasSpotlight.render(arg2);
    let value =
      this.guidesGraph.frameNamesManager?.hoveredTooltip() ??
      this.resizeHandles.quickActions.hoveredTooltip() ??
      this.resizeHandles.hoveredTooltip();
    value && value.content.label === this.suppressedTooltipLabel
      ? (value = void 0)
      : (this.suppressedTooltipLabel = void 0);
    this.setCanvasTooltip(value);
  }
  documentModified() {
    this.hasUnserializedChanges = true;
    this.documentModifiedQueued ||
      ((this.documentModifiedQueued = true), queueMicrotask(this.emitDocumentModified));
  }
  serializeDocument(arg1) {
    if (arg1.userInitiated) {
      this.telemetry(`save-file`);
      for (let value of this.scenegraph.nodes)
        value.properties.placeholder &&
          this.scenegraph.components.unsafeApplyChanges(
            value,
            {
              placeholder: false,
            },
            null,
          );
    }
    try {
      let result = this.fileManager.export(arg1);
      this.hasUnserializedChanges = false;
      return result;
    } catch (error) {
      throw (
        this.telemetry(`save-file-failed`, {
          error: R9(error),
        }),
        sceneManagerLogger.error(`Error during save:`, error),
        v2(error),
        arg1.userInitiated &&
          _x.error(
            j4().formatMessage({
              id: `files.toast.saveFailed`,
              defaultMessage: `Failed to save file`,
            }),
            {
              description: error instanceof Error ? error.message : void 0,
            },
          ),
        error
      );
    }
  }
};
function G2t(arg1) {
  switch (arg1) {
    case zS.Canvas:
      return d5.Editing | d5.Navigation | d5.Shortcuts;
    case zS.SlidePresentation:
      return d5.Navigation | d5.Shortcuts;
    case zS.BrowserPresentation:
    case zS.ChatFullscreen:
      return d5.Shortcuts;
    default:
      throw Error(`Unhandled action scope ${arg1}`);
  }
}

function K2t(arg1, value = new Set()) {
  arg1.hasAnimations && value.add(arg1);
  for (let value2 of arg1.children) K2t(value2, value);
  return value;
}

var uw = `
  float ditherNoise() {
    return fract(52.9829189 * fract(dot(floor(sk_FragCoord.xy), float2(0.06711056, 0.00583715)))) * 2.0 - 1.0;
  }

  float dither(float value, float amplitude) {
    float limit = min(value, 1.0 - value);
    return value + clamp(ditherNoise() * amplitude, -limit, limit);
  }

  half4 dither4(half4 value, half amplitude) {
    half4 limit = min(value, half4(1) - value);
    return value + clamp(half4(half(ditherNoise()) * amplitude), -limit, limit);
  }
`;
var q2t = `
  float roundedRectangleCornerDepth(float depth, float2 pastArcCenter, float2 radius) {
    if (pastArcCenter.x > 0.0 && pastArcCenter.y > 0.0 && radius.x > 0.0 && radius.y > 0.0) {
      float2 onUnitCircle = pastArcCenter / radius;
      float slope = length(2.0 * onUnitCircle / radius);
      depth = min(depth, (1.0 - dot(onUnitCircle, onUnitCircle)) / slope);
    }
    return depth;
  }

  float roundedRectangleCoverage(float2 p, float4 rectangle, float4 radiiX, float4 radiiY, float pixelsPerUnit) {
    float2 fromLeftTop = p - rectangle.xy;
    float2 fromRightBottom = rectangle.zw - p;

    float2 edgeDepth = min(fromLeftTop, fromRightBottom);
    float depth = min(edgeDepth.x, edgeDepth.y);

    float2 radius = float2(radiiX.x, radiiY.x);
    depth = roundedRectangleCornerDepth(depth, radius - fromLeftTop, radius);

    radius = float2(radiiX.y, radiiY.y);
    depth = roundedRectangleCornerDepth(depth, radius - float2(fromRightBottom.x, fromLeftTop.y), radius);

    radius = float2(radiiX.z, radiiY.z);
    depth = roundedRectangleCornerDepth(depth, radius - fromRightBottom, radius);

    radius = float2(radiiX.w, radiiY.w);
    depth = roundedRectangleCornerDepth(depth, radius - float2(fromLeftTop.x, fromRightBottom.y), radius);

    return clamp(depth * pixelsPerUnit + 0.5, 0.0, 1.0);
  }
`;

export { SceneManager, U2t, lw, q2t, uw };
