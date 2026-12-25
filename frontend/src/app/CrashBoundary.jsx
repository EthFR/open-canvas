import {
  Button,
  Ci,
  FormattedMessage,
  GS,
  IpcSingleton,
  Logger,
  Mu,
  Qht,
  React,
  T5,
  TriangleAlertIcon,
  Yht,
  a7,
  agn,
  classNames,
  clientType,
  d3,
  d5,
  da,
  fC,
  h7,
  hQe,
  i1,
  j_t,
  jsxRuntime,
  k2t,
  pC,
  platform,
  s3,
  useIntl,
} from "../runtime.js";

var editorCrashBoundaryLogger = new Logger(`editor:editor-crash-boundary`);
var _pr = class {
  constructor(arg1) {
    this.crashed = false;
    this.report = arg1;
  }
};
var CrashBoundary = (0, React.createContext)(new _pr(() => {}));
var EditorErrorBoundary = class extends React.Component {
  constructor(...value) {
    super(...value);
    this.state = {
      crashed: false,
    };
    this.reportCrash = () => {
      this.setState({
        crashed: true,
      });
    };
    this.crash = new _pr(this.reportCrash);
  }
  static getDerivedStateFromError() {
    return {
      crashed: true,
    };
  }
  componentDidCatch(arg1, arg2) {
    editorCrashBoundaryLogger.error(`Editor crashed`, arg1, arg2.componentStack);
    Mu(arg1, {
      extra: {
        componentStack: arg2.componentStack,
      },
    });
  }
  render() {
    return this.state.crashed ? (
      ((this.crash.crashed = true), (<CrashScreen />))
    ) : (
      <CrashBoundary.Provider value={this.crash}>{this.props.children}</CrashBoundary.Provider>
    );
  }
};
function CrashScreen() {
  return (
    <div className="w-full h-full fixed top-0 left-0 z-40 flex items-center justify-center bg-background p-6">
      <div
        className="absolute top-0 left-0 right-0 drag"
        style={{
          height: 36,
        }}
      />
      <div className="max-w-2xl text-center">
        <TriangleAlertIcon className="mx-auto h-10 w-10 text-red-500 mb-3 stroke-[1.5]" />
        <h1 className="text-lg font-semibold mb-2">
          <FormattedMessage id="crash.title" defaultMessage="OpenCanvas ran into a problem" />
        </h1>
        <p className="text-sm text-muted-foreground text-balance">
          <FormattedMessage id="crash.reported" defaultMessage="The error was reported automatically." />
        </p>
        <UnsavedChangesNotice />
      </div>
    </div>
  );
}

function UnsavedChangesNotice() {
  switch (clientType) {
    case `desktop`:
      return <CrashActions />;
    case `extension`:
      return (
        <p className="mt-3 text-sm text-muted-foreground text-balance">
          <FormattedMessage
            id="crash.extension.unsaved"
            defaultMessage="Your unsaved changes are still here. Press {shortcut} to save them, then close and reopen this file."
            values={{
              shortcut: `${platform.cmdKey}S`,
            }}
          />
        </p>
      );
    case `web`:
      return (
        <jsxRuntime.Fragment>
          <p className="mt-3 text-sm text-muted-foreground text-balance">
            <FormattedMessage id="crash.web.reloadHint" defaultMessage="Reload to keep working." />
          </p>
          <div className="mt-5 flex items-center justify-center">
            <Button variant="outline" onClick={() => window.location.reload()}>
              <FormattedMessage id="crash.reload" defaultMessage="Reload" />
            </Button>
          </div>
        </jsxRuntime.Fragment>
      );
    default: {
      let value = clientType;
      editorCrashBoundaryLogger.error(`Unhandled client type: ${value}`);
      return null;
    }
  }
}

function CrashActions() {
  let [result, setResult] = React.useState(void 0);
  React.useEffect(() => {
    let value = false;
    IpcSingleton.getIPC()
      .request(`editor-crashed`)
      .then((result2) => {
        value || setResult(result2);
      })
      .catch((error) => {
        editorCrashBoundaryLogger.error(`Failed to back up the document after a crash`, error);
        value || setResult(Ci.WriteFailed);
      });
    return () => {
      value = true;
    };
  }, []);
  return (
    <jsxRuntime.Fragment>
      <BackupStatus result={result} />
      <div className="mt-5 flex items-center justify-center">
        <Button
          onClick={() => {
            IpcSingleton.getIPC().notify(`reload-window`);
          }}
        >
          <FormattedMessage id="crash.reload" defaultMessage="Reload" />
        </Button>
      </div>
    </jsxRuntime.Fragment>
  );
}

function BackupStatus({ result }) {
  let intl = useIntl(),
    value,
    value2 = false;
  switch (result) {
    case void 0:
      value = intl.formatMessage({
        id: `crash.backup.inProgress`,
        defaultMessage: `Backing up your changes…`,
      });
      break;
    case Ci.Saved:
      value = intl.formatMessage({
        id: `crash.backup.saved`,
        defaultMessage: `Your changes are safe. Reload to keep working.`,
      });
      break;
    case Ci.NothingToSave:
      value = intl.formatMessage({
        id: `crash.backup.nothingToSave`,
        defaultMessage: `You have no unsaved changes. Reload to keep working.`,
      });
      break;
    default:
      ((value = intl.formatMessage(
        {
          id: `crash.backup.failed`,
          defaultMessage: `{cause} Reload to bring your changes back, then save your document.`,
          description: `{cause} is a sentence explaining why the backup failed`,
        },
        {
          cause: da(result),
        },
      )),
        (value2 = true));
  }
  return (
    <p
      className={classNames(
        `mt-3 text-sm text-balance`,
        value2 ? `text-red-500` : `text-muted-foreground`,
      )}
    >
      {value}
    </p>
  );
}

var wpr = class {
  constructor() {
    this.window = {
      x: 0,
      y: 0,
    };
    this.canvas = {
      x: 0,
      y: 0,
    };
    this.pointerDown = false;
  }
};
var Tpr = class {
  constructor() {
    this.id = -1;
    this.x = 0;
    this.y = 0;
  }
};
var Epr = 10;
var Dpr = 20;
var Opr = 80;
var kpr = 500;
var Apr = 7200;
var jpr = 40;
var Mpr = 1800;
var Npr = 900;
var Ppr = class {
  constructor(arg1, arg2) {
    this.activeMouseDownEvents = new Set();
    this.adoptedPress = false;
    this._enabled = d5.Editing | d5.Navigation | d5.Shortcuts;
    this._mouse = new wpr();
    this.screenOffset = void 0;
    this.pointerOverCanvas = false;
    this._pressedKeys = new Set();
    this.modifiers = {
      shift: false,
      ctrl: false,
      alt: false,
      meta: false,
      platformMod: false,
    };
    this.dragSourceId = crypto.randomUUID();
    this.lastWheelTime = 0;
    this.touchGesture = 0;
    this.touchPointers = new Set();
    this.touchPendingDown = void 0;
    this.touchPressEvent = void 0;
    this.touchCaughtGlide = false;
    this.touchPanEngaged = false;
    this.touchZoomEngaged = false;
    this.touchOriginX = 0;
    this.touchOriginY = 0;
    this.touchOriginSpread = 0;
    this.touchLongPressTimer = void 0;
    this.touchA = new Tpr();
    this.touchB = new Tpr();
    this.touchCenterX = 0;
    this.touchCenterY = 0;
    this.touchSpread = 0;
    this.windowTouchPointers = new Set();
    this.trackpadPinchScale = void 0;
    this.preventHostUndoCaptureInTextInputs = (arg12) => {
      this.updateModifiers(arg12);
      arg12.keyCode === h7.Z &&
        this.modifiers.platformMod &&
        !arg12.altKey &&
        T5() &&
        arg12.stopPropagation();
    };
    this.handleDragEnter = (arg12) => {
      arg12.preventDefault();
      this.abortPressForExternalDrag();
    };
    this.handleDragOver = (arg12) => {
      arg12.preventDefault();
      arg12.stopPropagation();
      this.updateMousePosition(arg12);
      this.abortPressForExternalDrag();
    };
    this.handleDragLeave = (arg12) => {
      arg12.preventDefault();
      arg12.stopPropagation();
    };
    this.handleDragEnd = (arg12) => {
      arg12.preventDefault();
      arg12.stopPropagation();
      this.updateMousePosition(arg12);
    };
    this.handleDrop = (arg12) => {
      if (arg12.dataTransfer?.files) {
        for (let value of arg12.dataTransfer.files)
          if (i1.default.extname(value.name).toLowerCase() === `.pen`) return;
      }
      if (
        (arg12.preventDefault(),
        arg12.stopPropagation(),
        this.updateMousePosition(arg12),
        this._enabled & d5.Editing)
      ) {
        if (arg12.dataTransfer?.types.includes(`application/x-ha`)) {
          let result = JSON.parse(arg12.dataTransfer.getData(`application/x-ha`));
          if (result.dragSourceId !== this.dragSourceId) return;
          let nodeByPath = this.manager.scenegraph.getNodeByPath(result.componentId);
          if (!nodeByPath) return;
          let result2 = this.manager.scenegraph.components.insertInstance(
            nodeByPath,
            this.manager.activePage,
            this.worldMouse,
          );
          if (!result2) return;
          this.manager.selectionManager.selectNode(result2);
          this.manager.setActiveTool(this.manager.defaultTool);
        } else
          agn(
            this.manager,
            arg12.dataTransfer?.files ?? null,
            arg12.dataTransfer?.items ?? null,
            this.worldMouse.x,
            this.worldMouse.y,
          );
      }
    };
    this.handleContextMenuEvent = () => {
      this.reset();
    };
    this.handlePointerMove = (arg12) => {
      if (
        (this.updateMousePosition(arg12),
        arg12.pointerType === `touch` && this.touchPointers.has(arg12.pointerId))
      )
        switch (this.touchGesture) {
          case 1:
            this.handleTouchPendingMove(arg12);
            return;
          case 2:
            if (!this.activeMouseDownEvents.has(arg12.pointerId)) return;
            this.touchPressEvent = arg12;
            break;
          case 3:
            this.moveTouchSlot(arg12);
            return;
          case 0:
          case 4:
            return;
        }
      if (this._enabled & (d5.Editing | d5.Navigation) && arg12.target === this.containerElement) {
        if (((this.pointerOverCanvas = true), arg12.getCoalescedEvents == null))
          this.manager.stateManager.handlePointerMove(arg12);
        else {
          let coalescedEvents = arg12.getCoalescedEvents();
          coalescedEvents.length &&
            this.manager.stateManager.handlePointerMove(coalescedEvents[coalescedEvents.length - 1]);
        }
      }
    };
    this.handlePointerDown = (arg12) => {
      this.updateMousePosition(arg12);
      this._enabled & (d5.Editing | d5.Navigation) &&
        arg12.target === this.containerElement &&
        ((document.activeElement instanceof HTMLInputElement ||
          document.activeElement instanceof HTMLTextAreaElement ||
          (document.activeElement instanceof HTMLElement &&
            document.activeElement.isContentEditable &&
            !document.activeElement.closest(`[data-pencil-canvas-text-editor]`))) &&
          document.activeElement.blur(),
        window.getSelection()?.removeAllRanges(),
        arg12.pointerType === `touch`
          ? this.handleTouchDown(arg12)
          : (this.manager.camera.stopGlide() &&
              this.manager.stateManager.navigationPress(arg12) === k2t.None) ||
            (arg12.button !== 2 &&
              (this.containerElement.setPointerCapture(arg12.pointerId),
              (this._mouse.pointerDown = true),
              (this.adoptedPress = false),
              this.activeMouseDownEvents.add(arg12.pointerId),
              this.manager.stateManager.handlePointerDown(arg12))));
    };
    this.handleLostPointerCapture = (arg12) => {
      this.activeMouseDownEvents.has(arg12.pointerId) &&
        ((this._mouse.pointerDown = false),
        this.activeMouseDownEvents.clear(),
        this._enabled & (d5.Editing | d5.Navigation) &&
          this.manager.stateManager.handlePointerUp(arg12));
    };
    this.handlePointerUp = (arg12) => {
      this.updateMousePosition(arg12);
      arg12.pointerType === `touch` && this.touchPointers.has(arg12.pointerId)
        ? this.handleTouchEnd(arg12, true)
        : this.releasePress(arg12);
    };
    this.handlePointerCancel = (arg12) => {
      arg12.pointerType === `touch` &&
        this.touchPointers.has(arg12.pointerId) &&
        this.handleTouchEnd(arg12, false);
    };
    this.handleTouchContextMenuCapture = (arg12) => {
      arg12.isTrusted &&
        this.touchPointers.size > 0 &&
        (arg12.preventDefault(), arg12.stopImmediatePropagation());
    };
    this.handleTouchLongPress = () => {
      this.touchLongPressTimer = void 0;
      let touchPendingDown = this.touchPendingDown;
      touchPendingDown != null &&
        ((this.touchPendingDown = void 0),
        (this.touchGesture = 4),
        this.containerElement.dispatchEvent(
          new MouseEvent(`contextmenu`, {
            bubbles: true,
            cancelable: true,
            button: 2,
            clientX: touchPendingDown.clientX,
            clientY: touchPendingDown.clientY,
            screenX: touchPendingDown.screenX,
            screenY: touchPendingDown.screenY,
          }),
        ));
    };
    this.handleCopy = (arg12) => {
      this.isClipboardEventAllowed() && this.manager.selectionManager.handleCopy(arg12);
    };
    this.handleCut = (arg12) => {
      this.isClipboardEventAllowed() &&
        !this.manager.scenegraph.isReadonly &&
        this.manager.selectionManager.handleCut(arg12);
    };
    this.handlePaste = (arg12) => {
      this.isClipboardEventAllowed() &&
        !this.manager.scenegraph.isReadonly &&
        this.manager.selectionManager.handlePaste(arg12);
    };
    this.preventPageZoom = (arg12) => {
      arg12.preventDefault();
    };
    this.handleWindowWheel = (arg12) => {
      this.updateMousePosition(arg12);
      arg12.ctrlKey && arg12.preventDefault();
    };
    this.handleWindowTouchDown = (arg12) => {
      arg12.pointerType === `touch` && this.windowTouchPointers.add(arg12.pointerId);
    };
    this.handleWindowTouchEnd = (arg12) => {
      arg12.pointerType === `touch` && this.windowTouchPointers.delete(arg12.pointerId);
    };
    this.handleContainerGestureStart = (arg12) => {
      let value = arg12;
      this.updateMousePosition(value);
      arg12.preventDefault();
      this.trackpadPinchScale = value.scale;
    };
    this.handleContainerGestureChange = (arg12) => {
      let value = arg12;
      this.updateMousePosition(value);
      arg12.preventDefault();
      let trackpadPinchScale = this.trackpadPinchScale,
        scale = value.scale;
      if (
        ((this.trackpadPinchScale = scale),
        trackpadPinchScale == null ||
          !(this._enabled & d5.Navigation) ||
          this.windowTouchPointers.size > 0)
      )
        return;
      let camera = this.manager.camera,
        worldMouse = this.worldMouse;
      camera.zoomTowardsPoint(worldMouse.x, worldMouse.y, camera.zoom * s3(scale, trackpadPinchScale));
    };
    this.handleContainerGestureEnd = (arg12) => {
      arg12.preventDefault();
      this.trackpadPinchScale = void 0;
    };
    this.handleContainerWheel = (arg12) => {
      this.updateMousePosition(arg12);
      arg12.preventDefault();
      let result = d3(1 / 240, (arg12.timeStamp - this.lastWheelTime) / 1e3, 1 / 60);
      if (((this.lastWheelTime = arg12.timeStamp), !(this._enabled & d5.Navigation))) return;
      let deltaX = arg12.deltaX,
        deltaY = arg12.deltaY;
      switch (arg12.deltaMode) {
        case WheelEvent.DOM_DELTA_PIXEL:
          break;
        case WheelEvent.DOM_DELTA_LINE:
          ((deltaX *= jpr), (deltaY *= jpr));
          break;
        case WheelEvent.DOM_DELTA_PAGE:
          ((deltaX *= this.manager.camera.visibleScreenWidth),
            (deltaY *= this.manager.camera.visibleScreenHeight));
      }
      let ctrlKey = arg12.ctrlKey,
        metaKey = arg12.metaKey;
      if (!(ctrlKey && this.trackpadPinchScale != null)) {
        if (ctrlKey || metaKey || this.manager.config.data.scrollWheelZoom) {
          let value = Npr * result,
            number = 1;
          ctrlKey
            ? (value = Mpr * result)
            : this.manager.config.data.invertZoomDirection && (number = -1);
          let result2 = Math.exp((-d3(-value, deltaY, value) * number) / 100),
            worldMouse = this.worldMouse,
            camera = this.manager.camera;
          camera.zoomTowardsPoint(worldMouse.x, worldMouse.y, camera.zoom * result2);
        } else {
          let value = Apr * result,
            result2 = Math.hypot(deltaX, deltaY);
          if (
            (result2 > value && ((deltaX *= value / result2), (deltaY *= value / result2)),
            !platform.isMac && arg12.shiftKey)
          ) {
            let value2 = deltaY;
            deltaY = deltaX;
            deltaX = value2;
          }
          this.manager.camera.translate(
            deltaX / this.manager.camera.zoom,
            deltaY / this.manager.camera.zoom,
          );
        }
      }
    };
    this.handleWindowBlur = () => {
      this.windowTouchPointers.clear();
      this.trackpadPinchScale = void 0;
      this.resetTouches();
      this.reset();
    };
    this.handlePointerTarget = (arg12) => {
      arg12.target !== this.containerElement &&
        !this.manager.browserManager?.isInteractingPage(arg12.target) &&
        this.leaveCanvas();
    };
    this.handleDocumentLeave = () => {
      this.leaveCanvas();
    };
    this.handleKeydown = async (arg12) => {
      this.updateModifiers(arg12);
      let platformMod = this.modifiers.platformMod;
      if (
        ((arg12.keyCode === h7.Minus ||
          arg12.keyCode === h7.Equal ||
          arg12.keyCode === h7.Digit0 ||
          arg12.keyCode === h7.NumpadAdd ||
          arg12.keyCode === h7.NumpadSubtract ||
          arg12.keyCode === h7.Numpad0) &&
          platformMod &&
          (arg12.preventDefault(), arg12.stopPropagation()),
        !(this._enabled & d5.Shortcuts))
      )
        return;
      let value =
        document.activeElement instanceof Node &&
        (document.activeElement.nodeName === `INPUT` ||
          document.activeElement.nodeName === `TEXTAREA` ||
          document.activeElement.getAttribute(`contenteditable`) === `true` ||
          document.activeElement.getAttribute(`role`) === `option` ||
          document.activeElement.closest(`[role="menu"]`) != null);
      if (
        !value &&
        this._enabled & d5.Editing &&
        (this._pressedKeys.add(arg12.code),
        this.manager.stateManager.handleKeydown(arg12) === a7.Consumed)
      )
        return;
      let None = GS.None;
      platformMod && (None |= GS.Mod);
      arg12.shiftKey && (None |= GS.Shift);
      arg12.altKey && (None |= GS.Alt);
      arg12.ctrlKey && (None |= GS.Ctrl);
      let value2 =
          arg12.keyCode === h7.Escape &&
          document.querySelector(
            `[role="dialog"]:is([data-state="open"], [data-open]), [role="menu"]:is([data-state="open"], [data-open])`,
          ) != null,
        value3 = value && !platform.isMac && arg12.getModifierState(`AltGraph`),
        result = j_t(arg12.keyCode);
      if (result != null && !value2)
        for (let value4 of result) {
          if (
            (value4.platform === Qht.Mac && !platform.isMac) ||
            !this.manager.actions.isOffered(value4.action) ||
            (value && ((value4.action.flags & Yht.ShortcutWorksInTextFields) === 0 || value3))
          )
            continue;
          let value5 = None;
          if (
            (platform.isMac ||
              ((value4.modifiers & GS.Ctrl) === 0 ? (value5 &= ~GS.Ctrl) : (value5 &= ~GS.Mod)),
            (value5 & ~value4.ignoredModifiers) === value4.modifiers)
          ) {
            let action = value4.action;
            if (
              (arg12.preventDefault(), this.manager.actions.getAvailability(action) !== pC.Unavailable)
            ) {
              (action.flags & Yht.StopsEventPropagation) !== 0 && arg12.stopPropagation();
              this.manager.actions.run(action, {
                source: fC.Shortcut,
              });
              break;
            }
          }
        }
    };
    this.handleKeyup = (arg12) => {
      this.updateModifiers(arg12);
      let result = this._pressedKeys.delete(arg12.code);
      this._enabled & d5.Editing && result && this.manager.stateManager.handleKeyup(arg12);
    };
    this.manager = arg1;
    this.containerElement = arg2;
    document.addEventListener(`keydown`, this.preventHostUndoCaptureInTextInputs);
    window.addEventListener(`keydown`, this.handleKeydown, {
      capture: true,
    });
    window.addEventListener(`keyup`, this.handleKeyup);
    window.addEventListener(`wheel`, this.handleWindowWheel, {
      passive: false,
    });
    window.addEventListener(`gesturestart`, this.preventPageZoom);
    window.addEventListener(`gesturechange`, this.preventPageZoom);
    window.addEventListener(`pointerdown`, this.handleWindowTouchDown, {
      capture: true,
    });
    window.addEventListener(`pointerup`, this.handleWindowTouchEnd, {
      capture: true,
    });
    window.addEventListener(`pointercancel`, this.handleWindowTouchEnd, {
      capture: true,
    });
    this.containerElement.addEventListener(`wheel`, this.handleContainerWheel, {
      passive: false,
    });
    this.containerElement.addEventListener(`gesturestart`, this.handleContainerGestureStart);
    this.containerElement.addEventListener(`gesturechange`, this.handleContainerGestureChange);
    this.containerElement.addEventListener(`gestureend`, this.handleContainerGestureEnd);
    window.addEventListener(`copy`, this.handleCopy);
    window.addEventListener(`cut`, this.handleCut);
    window.addEventListener(`paste`, this.handlePaste);
    window.addEventListener(`pointerup`, this.handlePointerUp);
    window.addEventListener(`pointermove`, this.handlePointerMove);
    window.addEventListener(`pointermove`, this.handlePointerTarget, {
      capture: true,
    });
    document.documentElement.addEventListener(`pointerleave`, this.handleDocumentLeave);
    window.addEventListener(`pointercancel`, this.handlePointerCancel);
    this.containerElement.addEventListener(`pointerdown`, this.handlePointerDown);
    window.addEventListener(`blur`, this.handleWindowBlur);
    window.addEventListener(`contextmenu`, this.handleContextMenuEvent);
    window.addEventListener(`contextmenu`, this.handleTouchContextMenuCapture, {
      capture: true,
    });
    this.containerElement.addEventListener(`drop`, this.handleDrop);
    this.containerElement.addEventListener(`dragover`, this.handleDragOver);
    this.containerElement.addEventListener(`dragleave`, this.handleDragLeave);
    this.containerElement.addEventListener(`dragend`, this.handleDragEnd);
    this.containerElement.addEventListener(`dragenter`, this.handleDragEnter);
    this.containerElement.addEventListener(`lostpointercapture`, this.handleLostPointerCapture);
  }
  destroy() {
    document.removeEventListener(`keydown`, this.preventHostUndoCaptureInTextInputs);
    window.removeEventListener(`keydown`, this.handleKeydown, {
      capture: true,
    });
    window.removeEventListener(`keyup`, this.handleKeyup);
    window.removeEventListener(`wheel`, this.handleWindowWheel);
    window.removeEventListener(`gesturestart`, this.preventPageZoom);
    window.removeEventListener(`gesturechange`, this.preventPageZoom);
    window.removeEventListener(`pointerdown`, this.handleWindowTouchDown, {
      capture: true,
    });
    window.removeEventListener(`pointerup`, this.handleWindowTouchEnd, {
      capture: true,
    });
    window.removeEventListener(`pointercancel`, this.handleWindowTouchEnd, {
      capture: true,
    });
    this.containerElement.removeEventListener(`wheel`, this.handleContainerWheel);
    this.containerElement.removeEventListener(`gesturestart`, this.handleContainerGestureStart);
    this.containerElement.removeEventListener(`gesturechange`, this.handleContainerGestureChange);
    this.containerElement.removeEventListener(`gestureend`, this.handleContainerGestureEnd);
    window.removeEventListener(`copy`, this.handleCopy);
    window.removeEventListener(`cut`, this.handleCut);
    window.removeEventListener(`paste`, this.handlePaste);
    window.removeEventListener(`pointerup`, this.handlePointerUp);
    window.removeEventListener(`pointermove`, this.handlePointerMove);
    window.removeEventListener(`pointermove`, this.handlePointerTarget, {
      capture: true,
    });
    document.documentElement.removeEventListener(`pointerleave`, this.handleDocumentLeave);
    window.removeEventListener(`pointercancel`, this.handlePointerCancel);
    this.containerElement.removeEventListener(`pointerdown`, this.handlePointerDown);
    window.removeEventListener(`blur`, this.handleWindowBlur);
    window.removeEventListener(`contextmenu`, this.handleContextMenuEvent);
    window.removeEventListener(`contextmenu`, this.handleTouchContextMenuCapture, {
      capture: true,
    });
    this.clearTouchLongPress();
    this.containerElement.removeEventListener(`drop`, this.handleDrop);
    this.containerElement.removeEventListener(`dragover`, this.handleDragOver);
    this.containerElement.removeEventListener(`dragleave`, this.handleDragLeave);
    this.containerElement.removeEventListener(`dragend`, this.handleDragEnd);
    this.containerElement.removeEventListener(`dragenter`, this.handleDragEnter);
    this.containerElement.removeEventListener(`lostpointercapture`, this.handleLostPointerCapture);
  }
  abortPressForExternalDrag() {
    (this._mouse.pointerDown || this.activeMouseDownEvents.size !== 0) &&
      ((this._mouse.pointerDown = false),
      (this.adoptedPress = false),
      this.activeMouseDownEvents.clear(),
      this.manager.stateManager.handleWindowBlur());
  }
  handleTouchDown(arg1) {
    switch (
      (this.touchPointers.add(arg1.pointerId),
      this.containerElement.setPointerCapture(arg1.pointerId),
      this.touchGesture)
    ) {
      case 0:
        ((this.touchGesture = 1),
          (this.touchPendingDown = arg1),
          (this.touchCaughtGlide = this.manager.camera.stopGlide()),
          (this.touchA.id = arg1.pointerId),
          (this.touchA.x = arg1.clientX),
          (this.touchA.y = arg1.clientY),
          (this.touchB.id = -1),
          this.clearTouchLongPress(),
          this._enabled & d5.Editing &&
            !this.touchCaughtGlide &&
            (this.touchLongPressTimer = setTimeout(this.handleTouchLongPress, kpr)));
        break;
      case 1:
        (this.clearTouchLongPress(),
          (this.touchPendingDown = void 0),
          (this.touchGesture = 3),
          (this.touchB.id = arg1.pointerId),
          (this.touchB.x = arg1.clientX),
          (this.touchB.y = arg1.clientY),
          this.beginTouchNavigation(arg1.timeStamp));
        break;
      case 3:
        this.touchA.id === -1
          ? ((this.touchA.id = arg1.pointerId),
            (this.touchA.x = arg1.clientX),
            (this.touchA.y = arg1.clientY),
            this.updateTouchNavigation(true, arg1.timeStamp))
          : this.touchB.id === -1 &&
            ((this.touchB.id = arg1.pointerId),
            (this.touchB.x = arg1.clientX),
            (this.touchB.y = arg1.clientY),
            this.updateTouchNavigation(true, arg1.timeStamp));
        break;
      case 2: {
        let touchPressEvent = this.touchPressEvent;
        if (touchPressEvent == null || !this.manager.stateManager.handState.canvasDragging) break;
        this.touchPressEvent = void 0;
        this.updateMousePosition(touchPressEvent);
        this.releasePress(touchPressEvent);
        this.manager.stateManager.handlePointerLeave();
        this.containerElement.setPointerCapture(touchPressEvent.pointerId);
        this.touchGesture = 3;
        this.touchA.id = touchPressEvent.pointerId;
        this.touchA.x = touchPressEvent.clientX;
        this.touchA.y = touchPressEvent.clientY;
        this.touchB.id = arg1.pointerId;
        this.touchB.x = arg1.clientX;
        this.touchB.y = arg1.clientY;
        this.beginTouchNavigation(arg1.timeStamp);
        break;
      }
    }
  }
  handleTouchPendingMove(arg1) {
    let touchPendingDown = this.touchPendingDown;
    if (touchPendingDown == null || touchPendingDown.pointerId !== arg1.pointerId) return;
    this.touchA.x = arg1.clientX;
    this.touchA.y = arg1.clientY;
    let value = arg1.clientX - touchPendingDown.clientX,
      value2 = arg1.clientY - touchPendingDown.clientY;
    value * value + value2 * value2 <= 36 ||
      (!(this._enabled & d5.Editing) || this.touchCaughtGlide
        ? ((this.touchPendingDown = void 0),
          (this.touchGesture = 3),
          (this.touchA.x = touchPendingDown.clientX),
          (this.touchA.y = touchPendingDown.clientY),
          this.beginTouchNavigation(touchPendingDown.timeStamp),
          (this.touchPanEngaged = true),
          this.moveTouchSlot(arg1))
        : arg1.timeStamp - touchPendingDown.timeStamp < Opr ||
          (this.beginTouchPress(touchPendingDown),
          this.updateMousePosition(arg1),
          (this.pointerOverCanvas = true),
          this.manager.stateManager.handlePointerMove(arg1)));
  }
  beginTouchPress(arg1) {
    this.clearTouchLongPress();
    this.touchPendingDown = void 0;
    this.touchPressEvent = arg1;
    this.touchGesture = 2;
    this.updateMousePosition(arg1);
    this._mouse.pointerDown = true;
    this.activeMouseDownEvents.add(arg1.pointerId);
    this.manager.stateManager.handlePointerDown(arg1);
  }
  handleTouchEnd(arg1, arg2) {
    switch ((this.touchPointers.delete(arg1.pointerId), this.touchGesture)) {
      case 1: {
        let touchPendingDown = this.touchPendingDown;
        arg2 &&
        touchPendingDown != null &&
        touchPendingDown.pointerId === arg1.pointerId &&
        !this.touchCaughtGlide &&
        this._enabled & d5.Editing
          ? (this.beginTouchPress(touchPendingDown),
            this.updateMousePosition(arg1),
            this.releasePress(arg1),
            this.manager.stateManager.handlePointerLeave())
          : (this.clearTouchLongPress(), (this.touchPendingDown = void 0));
        this.touchGesture = 4;
        break;
      }
      case 2:
        this.activeMouseDownEvents.has(arg1.pointerId) &&
          ((this.touchPressEvent = void 0),
          this.releasePress(arg1),
          this.manager.stateManager.handlePointerLeave(),
          (this.touchGesture = 4));
        break;
      case 3:
        (this.touchA.id === arg1.pointerId
          ? (this.touchA.id = -1)
          : this.touchB.id === arg1.pointerId && (this.touchB.id = -1),
          this.updateTouchNavigation(true, arg1.timeStamp),
          this.touchPointers.size === 0 &&
            arg2 &&
            this.manager.config.data.canvasMomentum &&
            this.manager.camera.endGesture(arg1.timeStamp, hQe.Touch));
    }
    this.touchPointers.size === 0 && (this.touchGesture = 0);
  }
  clearTouchLongPress() {
    this.touchLongPressTimer != null &&
      (clearTimeout(this.touchLongPressTimer), (this.touchLongPressTimer = void 0));
  }
  moveTouchSlot(arg1) {
    this.touchA.id === arg1.pointerId
      ? ((this.touchA.x = arg1.clientX),
        (this.touchA.y = arg1.clientY),
        this.updateTouchNavigation(false, arg1.timeStamp))
      : this.touchB.id === arg1.pointerId &&
        ((this.touchB.x = arg1.clientX),
        (this.touchB.y = arg1.clientY),
        this.updateTouchNavigation(false, arg1.timeStamp));
  }
  beginTouchNavigation(arg1) {
    this.touchPanEngaged = false;
    this.touchZoomEngaged = false;
    this.manager.camera.beginGesture(arg1);
    this.updateTouchNavigation(true, arg1);
  }
  updateTouchNavigation(arg1, arg2) {
    let touchA = this.touchA,
      touchB = this.touchB,
      number = 0,
      number2 = 0,
      number3 = 0;
    if (touchA.id !== -1 && touchB.id !== -1)
      ((number = (touchA.x + touchB.x) / 2),
        (number2 = (touchA.y + touchB.y) / 2),
        (number3 = Math.hypot(touchA.x - touchB.x, touchA.y - touchB.y)));
    else if (touchA.id !== -1) ((number = touchA.x), (number2 = touchA.y));
    else if (touchB.id !== -1) ((number = touchB.x), (number2 = touchB.y));
    else return;
    if (arg1)
      ((this.touchOriginX = number), (this.touchOriginY = number2), (this.touchOriginSpread = number3));
    else if (
      this._enabled & d5.Navigation &&
      (!this.touchZoomEngaged &&
        number3 > 0 &&
        this.touchOriginSpread > 0 &&
        Math.abs(number3 - this.touchOriginSpread) > Dpr &&
        (this.touchPanEngaged ||
          ((this.touchCenterX = this.touchOriginX), (this.touchCenterY = this.touchOriginY)),
        (this.touchSpread = this.touchOriginSpread),
        (this.touchZoomEngaged = true),
        (this.touchPanEngaged = true)),
      !this.touchPanEngaged &&
        Math.hypot(number - this.touchOriginX, number2 - this.touchOriginY) > Epr &&
        (this.touchPanEngaged = true),
      this.touchPanEngaged)
    ) {
      let number4 = 1;
      this.touchZoomEngaged &&
        number3 > 0 &&
        this.touchSpread > 0 &&
        (number4 = s3(number3, this.touchSpread));
      let boundingClientRect = this.containerElement.getBoundingClientRect();
      this.manager.camera.moveGesture(
        arg2,
        this.touchCenterX - number,
        this.touchCenterY - number2,
        number4,
        number - boundingClientRect.left,
        number2 - boundingClientRect.top,
      );
    }
    this.touchCenterX = number;
    this.touchCenterY = number2;
    this.touchSpread = number3;
  }
  resetTouches() {
    this.clearTouchLongPress();
    this.touchPointers.clear();
    this.touchPendingDown = void 0;
    this.touchPressEvent = void 0;
    this.touchGesture = 0;
    this.touchA.id = -1;
    this.touchB.id = -1;
  }
  releasePress(arg1) {
    this.containerElement.releasePointerCapture(arg1.pointerId);
    this._mouse.pointerDown = false;
    let value = this.adoptedPress && arg1.pointerType === `mouse`;
    this.adoptedPress = false;
    (this.activeMouseDownEvents.has(arg1.pointerId) || value) &&
      (this.activeMouseDownEvents.clear(),
      this._enabled & (d5.Editing | d5.Navigation) && this.manager.stateManager.handlePointerUp(arg1));
  }
  isClipboardEventAllowed() {
    if (!(this._enabled & d5.Editing)) return false;
    let activeElement = document.activeElement,
      selection = window.getSelection();
    if (selection?.anchorNode && !selection.isCollapsed) {
      let anchorNode = selection.anchorNode;
      if (
        (anchorNode instanceof Element ? anchorNode : anchorNode.parentElement)?.closest(
          `[data-pencil-allow-chat-clipboard]`,
        )
      )
        return false;
    }
    return activeElement instanceof Element &&
      (activeElement.nodeName === `INPUT` ||
        activeElement.nodeName === `TEXTAREA` ||
        (activeElement instanceof HTMLElement && activeElement.isContentEditable))
      ? false
      : !!(
          activeElement instanceof Element &&
          (activeElement.nodeName === `BODY` ||
            activeElement.closest(`[data-pencil-allow-canvas-clipboard]`))
        );
  }
  leaveCanvas() {
    this.pointerOverCanvas &&
      ((this.pointerOverCanvas = false), this.manager.stateManager.handlePointerLeave());
  }
  reset() {
    this._pressedKeys.clear();
    this.modifiers.shift = false;
    this.modifiers.ctrl = false;
    this.modifiers.alt = false;
    this.modifiers.meta = false;
    this.modifiers.platformMod = false;
    this.manager.stateManager.handleWindowBlur();
  }
  updateModifiers(arg1) {
    this.modifiers.shift = arg1.shiftKey;
    this.modifiers.ctrl = arg1.ctrlKey;
    this.modifiers.alt = arg1.altKey;
    this.modifiers.meta = arg1.metaKey;
    this.modifiers.platformMod = platform.isMac ? arg1.metaKey : arg1.ctrlKey;
  }
  updateMousePosition(arg1) {
    this.updateModifiers(arg1);
    let boundingClientRect = this.containerElement.getBoundingClientRect();
    this._mouse.window.x = arg1.clientX;
    this._mouse.window.y = arg1.clientY;
    this._mouse.canvas.x = arg1.clientX - boundingClientRect.left;
    this._mouse.canvas.y = arg1.clientY - boundingClientRect.top;
    arg1.isTrusted &&
      (this.screenOffset = {
        x: arg1.screenX - arg1.clientX,
        y: arg1.screenY - arg1.clientY,
      });
  }
  get worldMouse() {
    return this.manager.camera.toWorld(this._mouse.canvas.x, this._mouse.canvas.y);
  }
  get mouse() {
    return this._mouse;
  }
  get pressedKeys() {
    return this._pressedKeys;
  }
  pagePositionToCanvas(arg1, arg2) {
    let boundingClientRect = this.containerElement.getBoundingClientRect();
    return {
      x: arg1 - boundingClientRect.left,
      y: arg2 - boundingClientRect.top,
    };
  }
  pagePositionToWorld(arg1, arg2) {
    let result = this.pagePositionToCanvas(arg1, arg2);
    return this.manager.camera.toWorld(result.x, result.y);
  }
  screenPositionToPage(arg1, arg2) {
    let value = this.screenOffset ?? {
      x: window.screenX,
      y: window.screenY,
    };
    return {
      x: arg1 - value.x,
      y: arg2 - value.y,
    };
  }
  adoptPress() {
    this._mouse.pointerDown = true;
    this.adoptedPress = true;
  }
  dropAdoptedPress() {
    this.adoptedPress && ((this.adoptedPress = false), (this._mouse.pointerDown = false));
  }
  setEnabled(arg1) {
    this._enabled = arg1;
  }
  enabled() {
    return this._enabled;
  }
  addDragDataForComponent(arg1, arg2, arg3, arg4, arg5) {
    arg1.setData(
      `application/x-ha`,
      JSON.stringify({
        dragSourceId: this.dragSourceId,
        componentId: arg2.id,
      }),
    );
    arg1.setDragImage(arg3, arg4, arg5);
  }
};

export { CrashBoundary, EditorErrorBoundary, Ppr };
