import { useAgentScope } from "../chat/canvas-composer.jsx";
import { getPreviewPage, navigateChat, subscribePreviewPage } from "../../preview/navigation.js";
import { SvgEditor } from "../canvas/SvgEditor.jsx";
import { useSvgDraft } from "../canvas/svg-draft.js";
import {
  $I,
  A_t,
  ActivationGate,
  AgentInputPanel,
  AgentSettingsManager,
  AgentWorkspaceProvider,
  Agn,
  AppDialogs,
  AppMenu,
  AppShell,
  B6,
  BS,
  BrowserLayer,
  BrowserView,
  Button,
  CL,
  C_t,
  CanvasTextEditor,
  CircleAlertIcon,
  CircleIcon,
  CloudEditLockBanner,
  CloudStatusBanner,
  CommandPalette,
  CommentsOverlay,
  ConfigProvider,
  CookieConsent,
  CrashBoundary,
  D_t,
  Dashboard,
  DashboardDialog,
  Dh,
  DialogHostContext,
  DocumentProvider,
  DropOverlay,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
  E_t,
  Ean,
  EditRejectedDialog,
  EditorErrorBoundary,
  EditorToaster,
  Ei,
  ExtractSnapshotDialog,
  Fgn,
  Fi,
  FigmaImportGuide,
  FloatingComposer,
  FormattedMessage,
  GiftIcon,
  GoodiesDialog,
  Hi,
  Ign,
  Inspector,
  IpcSingleton,
  Kan,
  LS,
  LayoutGridIcon,
  LocaleProvider,
  Logger,
  Mu,
  Ni,
  PNt,
  PanelLeftIcon,
  PresentationControls,
  PresentationMenu,
  PresentationProvider,
  Q4,
  QAt,
  Qj,
  RS,
  React,
  SL,
  ScanIcon,
  SceneManagerContext,
  SettingsIcon,
  ShareButton,
  ShareController,
  ShareModal,
  ShortcutsDialog,
  Sidebar,
  SidebarResizeHandle,
  SnapshotExportDialog,
  SquareDashedIcon,
  SquareIcon,
  StartupError,
  T_t,
  Ti,
  T6,
  Titlebar,
  Toolbar,
  Tooltip,
  TriangleAlertIcon,
  TypeIcon,
  U2t,
  VP,
  VS,
  VariablesPanel,
  WebHostProvider,
  Wmr,
  WorkspaceActions,
  WorkspaceContext,
  Xi,
  Zi,
  ZoomDivider,
  __t,
  _gn,
  _mn,
  _nn,
  b_t,
  bbt,
  cM,
  classNames,
  da,
  dmn,
  eLe,
  fF,
  fa,
  fgn,
  gmn,
  hNt,
  hgn,
  hx,
  ign,
  ik,
  j4,
  jgn,
  jsxRuntime,
  kL,
  lb,
  lft,
  mNt,
  mgn,
  mmn,
  oC,
  ok,
  oo,
  pF,
  pa,
  platform,
  po,
  qP,
  qgn,
  createEditorMount,
  rC,
  so,
  tjt,
  tlr,
  unmountEditor,
  useAnalytics,
  useAppShell,
  useConfig,
  useDocumentState,
  useIntl,
  useOptionalSceneManager,
  v_t,
  vmn,
  wL,
  w_t,
  xmn,
  xrn,
  y_t,
  z6,
  zi,
} from "../runtime.js";
var editorLogger2 = new Logger(`editor:editor`);
function CanvasComments() {
  return Ean() == null ? null : <CommentsOverlay />;
}
function hasBrokenDocuments(manager) {
  for (let value of manager.documents.values()) if (value.isBroken()) return true;
  return false;
}
function LayerListToggle({ hasBrokenImports, onToggleLayerList }) {
  let result = useIntl().formatMessage({
    id: `editor.chrome.sidebar`,
    defaultMessage: `Sidebar`,
  });
  return (
    <div className={classNames(`z-100 pointer-events-auto no-drag`, `tools-panel`)}>
      <Tooltip side="bottom" content={result} key={`toggle-layer-list`}>
        <Button
          variant="ghost"
          size="default"
          onClick={onToggleLayerList}
          aria-label={result}
          className={classNames(
            `flex gap-2 z-100 no-drag`,
            platform.isVSCode ? `flex-col w-7 h-auto py-1.5!` : `flex-row w-auto h-7 px-1.5!`,
          )}
          tabIndex={-1}
        >
          {hasBrokenImports ? (
            <TriangleAlertIcon className="w-3.5 h-3.5 text-red-500" />
          ) : (
            <PanelLeftIcon className="w-4 h-4" />
          )}
        </Button>
      </Tooltip>
    </div>
  );
}
function GoodiesButton({ pencilEditor }) {
  let intl = useIntl(),
    buttonRef = React.useRef(null);
  React.useEffect(() => {
    if (!pencilEditor) return;
    let handleAction = () => {
      let value = buttonRef.current;
      value &&
        (value.classList.remove(`goodies-pulse`),
        value.offsetWidth,
        value.classList.add(`goodies-pulse`));
    };
    pencilEditor.on(`style-requested`, handleAction);
    return () => {
      pencilEditor.off(`style-requested`, handleAction);
    };
  }, [pencilEditor]);
  let label = intl.formatMessage({
    id: `editor.chrome.goodies`,
    defaultMessage: `Goodies`,
  });
  return (
    <Tooltip side="bottom" content={label}>
      <Button
        ref={buttonRef}
        variant="ghost"
        size="icon"
        onClick={() => pencilEditor?.sceneManager?.actions.run(__t)}
        aria-label={label}
        className="w-7 h-7 no-drag"
        tabIndex={-1}
      >
        <GiftIcon className="w-3.5 h-3.5" />
      </Button>
    </Tooltip>
  );
}
function SidebarLayout(props) {
  let optionalSceneManager = useOptionalSceneManager(),
    [state, setState] = React.useState(false),
    [animationsEnabled] = cM(`animationsAndEffectsEnabled`),
    { lifted, fullscreenLayout, fading } = _mn(props.chatFullscreen, animationsEnabled),
    opacityTransition = animationsEnabled
      ? fading
        ? `opacity 180ms ease-in`
        : `opacity 360ms ${gmn}`
      : void 0,
    { onChatSurfaceLiftedChange } = props,
    value4 = !props.sidebarVisible,
    chatFullscreen = props.chatFullscreen,
    ref = React.useRef(props.sidebarProps?.onToggleChatFullscreen);
  fading || (ref.current = props.sidebarProps?.onToggleChatFullscreen);
  React.useEffect(
    () => (onChatSurfaceLiftedChange(lifted), () => onChatSurfaceLiftedChange(false)),
    [lifted, onChatSurfaceLiftedChange],
  );
  let sidebarToggle = !platform.isElectron && (
    <LayerListToggle
      hasBrokenImports={props.hasBrokenImports}
      onToggleLayerList={props.onToggleLayerList}
    />
  );
  return (
    <div
      className={classNames(
        `h-full flex-shrink-0 relative py-2 pointer-events-none`,
        lifted ? `z-[150]` : `z-10`,
        props.sidebarVisible
          ? !state && `transition-[width] duration-150 ease-out`
          : `[transition:width_150ms_ease-out,padding-bottom_0s_150ms]`,
      )}
      style={{
        width: `var(--left-panel-width)`,
        paddingTop: ok,
        paddingBottom: `var(--sidebar-bottom-offset)`,
        "--sidebar-bottom-offset": `${props.spotlightHeight === void 0 ? 8 : props.spotlightHeight + 16}px`,
      }}
      data-pencil-allow-canvas-clipboard
    >
      <div
        aria-hidden="true"
        className={classNames(
          `absolute inset-y-0 left-0 w-16 bg-[linear-gradient(to_right,var(--canvas-bg)_8px,transparent)] transition-opacity duration-150 ease-out`,
          !props.sidebarVisible && `opacity-0`,
        )}
      />
      {props.sidebarProps && (
        <jsxRuntime.Fragment>
          <div
            data-left-sidebar
            className={classNames(
              `relative ml-2 h-full w-[var(--sidebar-width)] transition-[left] duration-150 ease-out`,
              props.sidebarVisible ? `left-0` : `-left-[calc(var(--sidebar-width)+8px)]`,
              lifted && `z-[1]`,
            )}
          >
            <div
              aria-hidden="true"
              className={classNames(`fixed inset-0 bg-canvas-bg`, !lifted && `invisible`)}
              style={
                value4
                  ? {
                      opacity: +!!chatFullscreen,
                      transition: animationsEnabled ? `opacity 180ms ease-out` : void 0,
                    }
                  : {
                      transform: chatFullscreen ? `none` : `translateX(-100%)`,
                      transition: animationsEnabled
                        ? `transform 600ms cubic-bezier(0.32, 0.72, 0, 1)`
                        : void 0,
                    }
              }
            />
            <div
              className={classNames(
                `absolute inset-0 rounded-island island-shine bg-island shadow-island`,
                (fading || fullscreenLayout) && `opacity-0`,
              )}
              style={{
                transition: opacityTransition,
              }}
            />
            <div
              data-chat-fullscreen={props.chatFullscreen || void 0}
              className={classNames(
                `pointer-events-auto`,
                fullscreenLayout ? `fixed inset-0` : `absolute inset-0 overflow-hidden rounded-island`,
              )}
              style={{
                "--chat-fullscreen-duration": `${animationsEnabled ? 600 : 0}ms`,
                "--chat-fullscreen-easing": `cubic-bezier(0.32, 0.72, 0, 1)`,
              }}
            >
              <div
                className={classNames(`absolute inset-0 flex flex-col`, fading && `opacity-0`)}
                style={{
                  transition: opacityTransition,
                }}
              >
                <Sidebar
                  {...props.sidebarProps}
                  onToggleChatFullscreen={ref.current}
                  isVisible={props.sidebarVisible}
                  chatFullscreen={fullscreenLayout}
                />
              </div>
            </div>
          </div>
          {props.sidebarVisible && <SidebarResizeHandle onResizingChange={setState} />}
        </jsxRuntime.Fragment>
      )}
      <div className="absolute top-0 right-0 bottom-0 translate-x-full pointer-events-none">
        {sidebarToggle && props.hideToolsPanel && !props.hideSidebarButton && (
          <div
            className="relative ml-2 rounded-island island-shine bg-island p-1 shadow-island pointer-events-auto"
            style={{
              marginTop: ok,
            }}
          >
            {sidebarToggle}
          </div>
        )}
        {!props.hideToolsPanel && optionalSceneManager && (
          <Toolbar
            editingSvg={props.editingSvg}
            setToolbarHost={props.setToolbarHost}
            isReadonly={optionalSceneManager.scenegraph.isReadonly}
            onToggleDesignMode={props.onToggleDesignMode}
            userMenu={props.userMenu}
            sidebarButton={sidebarToggle}
            connectedAgents={props.connectedAgents}
            cursorMCPShouldHaveConnected={props.cursorMCPShouldHaveConnected}
          />
        )}
      </div>
    </div>
  );
}
var q3r = 12e4;
function CanvasOverlay({ geometry, children }) {
  let result = hgn(geometry);
  return (
    <div
      className="absolute inset-x-0 flex flex-col items-center gap-1.5 z-50 pointer-events-none"
      style={{
        bottom: result?.clearance ?? 16,
      }}
    >
      {children}
    </div>
  );
}
function EditorWorkspace(props) {
  React.useEffect(() => Wmr(localStorage), []);
  let analytics = useAnalytics(),
    iPC = IpcSingleton.getIPC(),
    hostIPC = IpcSingleton.getHostIPC(),
    appShell = useAppShell(),
    { agentsSupported } = appShell,
    context = React.useContext(CrashBoundary),
    [isCloudSharingEnabled, setIsCloudSharingEnabled] = React.useState(false),
    [isChatEntry, setIsChatEntry] = React.useState(false),
    canvasContainerRef = React.useRef(null),
    editorBoundsRef = React.useRef(null),
    [state, setState] = React.useState(null),
    [geometryStore] = React.useState(mgn),
    composerGeometry = hgn(geometryStore),
    [agentPanelRequest, setAgentPanelRequest] = React.useState(0),
    [showHistoryOnChatRequest, setShowHistoryOnChatRequest] = React.useState(false),
    [composerHeight, setComposerHeight] = React.useState(42),
    [composerDocked, setComposerDocked] = React.useState(false),
    intl = useIntl(),
    config = useConfig(),
    [sceneManager, setSceneManager] = React.useState(),
    svgDraft = useSvgDraft(sceneManager),
    [toolbarHost, setToolbarHost] = React.useState(null),
    [vectorInspectorHost, setVectorInspectorHost] = React.useState(null),
    editingSvg = svgDraft !== null,
    result = kL(sceneManager),
    [pencilEditor, setPencilEditor] = React.useState(),
    ref3 = React.useRef(pencilEditor);
  ref3.current = pencilEditor;
  let [browserManager] = React.useState(() => (platform.isElectron ? new bbt(iPC) : void 0)),
    result2 = vmn(),
    result3 = xmn(),
    [isCollapsed, setIsCollapsed] = React.useState(() => window.innerWidth < 768),
    [state4, setState4] = React.useState(() =>
      props.initParams.browserUrl !== void 0 && !platform.isBrowser ? `docked` : `closed`,
    ),
    ref4 = React.useRef(state4);
  ref4.current = state4;
  let [initialViewport, setInitialViewport] = React.useState(void 0),
    value2 = props.initParams.browserUrl || void 0,
    [state5, setState5] = React.useState(value2),
    ref5 = React.useRef(false),
    [browserPanel, setBrowserPanel] = React.useState(null),
    [isCodingMode, setIsCodingMode] = React.useState(
      () => localStorage.getItem(`browser-coding-mode`) === `1`,
    ),
    [state6, setState6] = React.useState(null),
    callback = React.useCallback((arg1) => {
      setState6(arg1);
    }, []),
    {
      sessionManager,
      sessionToken,
      signedIn,
      needsActiveSession,
      needsProfileCompletion,
      profileCompletionPending,
      billingEnabled,
      isOffline,
      markOffline,
      markOnline,
      colorScheme,
      applyTheme: applyTheme2,
      toggleTheme,
      updateReady,
      openSettings,
      showActivation,
      sendPromptWhenSignedIn,
      signedInForPrompt,
      claimUpgradeDialog,
      rearmUpgradeDialog,
      showUpgradeDialog,
      openUpgradeDialog,
      premiumImageModelsEnabled,
      markPremiumImageModelsUnavailable,
      userMenuProps,
      renderAccountMenu,
    } = appShell,
    { currentWorkspace } = appShell.account,
    organizationId = currentWorkspace?.organizationId,
    { fetchUsageStatus } = appShell.accountManager,
    effectEvent = React.useEffectEvent((arg1) => {
      arg1.featureKey === `premium_image_models` && markPremiumImageModelsUnavailable();
      po() &&
        claimUpgradeDialog() &&
        showUpgradeDialog({
          featureKey: arg1.featureKey,
          organizationId: arg1.organizationId,
          limit: arg1.limit,
          upgradeUrl: arg1.upgradeUrl,
        });
    }),
    [inferenceEnabled, setInferenceEnabled] = React.useState(!po()),
    [maxParallelAgents, setMaxParallelAgents] = React.useState(6),
    [showVariables, setShowVariables] = React.useState(false),
    documentState = useDocumentState(),
    hasDocument = documentState !== void 0,
    [state8, setState8] = React.useState(false),
    value4 = sceneManager !== void 0 && dmn(result);
  state8 && value4 && setState8(false);
  let value5 = state8 || (sceneManager ? value4 : pencilEditor !== void 0 && !hasDocument),
    value6 = documentState ? Fi.from(documentState.fileURI) : void 0,
    value7 = props.webHostName ?? `https://pen.dev`,
    value8 = documentState ? Xi(documentState.fileURI, value7)?.id : void 0,
    memo = React.useMemo(
      () =>
        value8
          ? {
              shareId: value8,
              link: Zi(platform.isBrowser ? window.location.origin : hNt, value8),
            }
          : void 0,
      [value8],
    ),
    value9 = memo !== void 0,
    result4 = xrn(),
    value10 =
      platform.isElectron &&
      signedIn &&
      documentState !== void 0 &&
      Ni(documentState.fileURI, documentState.kind) &&
      !result4.active.has(documentState.fileURI);
  React.useEffect(() => {
    if (!sceneManager || !memo || sceneManager.scenegraph.isReadonly) return;
    let value31 = false,
      value32;
    iPC.request(`cloud-document:preview-state`).then(
      (result14) => {
        !value31 &&
          result14.enabled &&
          ((value32 = new tlr({
            sceneManager,
            render: (arg1) => Kan(arg1),
            upload: (arg1) =>
              iPC.request(
                `cloud-document:set-preview`,
                {
                  bytes: arg1.slice().buffer,
                  contentType: `image/png`,
                },
                q3r,
              ),
          })),
          result14.stale && value32.markStale());
      },
      (result14) => {
        editorLogger2.warn(`Cloud document previews are unavailable`, result14);
      },
    );
    return () => {
      value31 = true;
      value32?.dispose();
    };
  }, [iPC, sceneManager, memo]);
  let value11 = value8 ?? props.cloudDocumentId,
    [cloudDocument, setCloudDocument] = React.useState();
  React.useEffect(() => {
    if ((setCloudDocument(void 0), !value11)) return;
    let value31 = false;
    iPC.request(`cloud-document:comments-state`).then(
      (result14) => {
        !value31 &&
          result14.canComment &&
          setCloudDocument({
            origin: value7,
            shareId: value11,
            canManage: result14.canManage,
          });
      },
      (result14) => {
        editorLogger2.warn(`Cloud document comments are unavailable`, result14);
      },
    );
    return () => {
      value31 = true;
    };
  }, [iPC, value7, value11]);
  let [ideName, setIdeName] = React.useState(void 0),
    [open, setOpen] = React.useState(false),
    [webMCPManager, setWebMCPManager] = React.useState(),
    [hostedMCPManager, setHostedMCPManager] = React.useState(),
    [value12] = cM(`isHostedMCPAllowed`),
    result5 = PNt(`hosted-mcp-server-access`),
    effectEvent2 = React.useEffectEvent((arg1, arg2, arg3) =>
      _gn(
        {
          ipc: iPC,
          sessionManager,
          apiHostName: props.apiHostName,
          markOffline,
          markOnline,
        },
        arg1,
        arg2,
        arg3,
      ),
    ),
    effectEvent3 = React.useEffectEvent((arg1, arg2) => {
      analytics.capture(arg1, lft(arg2));
    }),
    callback2 = React.useCallback(() => {
      setState4((arg1) => (arg1 === `closed` ? `docked` : `closed`));
    }, []),
    callback3 = React.useCallback(() => {
      ref4.current === `closed` && setState4(`docked`);
    }, []);
  React.useEffect(() => {
    browserPanel && value2 && (ref5.current || ((ref5.current = true), browserPanel.load(value2)));
  }, [browserPanel, value2]);
  let callback4 = React.useCallback(() => {
    setIsCodingMode((arg1) => !arg1);
  }, []);
  React.useEffect(() => {
    localStorage.setItem(`browser-coding-mode`, isCodingMode ? `1` : `0`);
    pencilEditor && (pencilEditor.isBrowserViewOpen = state4 !== `closed`);
  }, [state4, isCodingMode, pencilEditor]);
  let callback5 = React.useCallback(
    (arg1) => {
      setInitialViewport({
        deviceId: arg1.deviceId,
        zoom: arg1.zoom,
        url: arg1.url,
      });
      callback3();
      arg1.transplanted ||
        (browserPanel?.setViewport(arg1.zoom, arg1.deviceId), browserPanel?.load(arg1.url, arg1.scroll));
    },
    [browserPanel, callback3],
  );
  React.useEffect(() => {
    state4 !== `docked` && (setInitialViewport(void 0), setState5(void 0));
  }, [state4]);
  let [sidebarVisible, setSidebarVisible] = React.useState(false),
    [value13] = cM(`sidebarWidth`),
    [sidebarHasBrokenImports, setSidebarHasBrokenImports] = React.useState(() =>
      sceneManager ? hasBrokenDocuments(sceneManager.documentManager) : false,
    ),
    callback6 = React.useCallback(
      (arg1) =>
        sceneManager == null
          ? () => {}
          : (sceneManager.eventEmitter.on(`stateChange`, arg1),
            () => {
              sceneManager.eventEmitter.off(`stateChange`, arg1);
            }),
      [sceneManager],
    ),
    syncExternalStore = React.useSyncExternalStore(callback6, () => sceneManager?.stateManager.state),
    value14,
    value15;
  syncExternalStore instanceof RS
    ? (value14 = syncExternalStore)
    : syncExternalStore instanceof LS && (value15 = syncExternalStore);
  let inPresentation = value14 != null || value15 != null,
    [interfaceHidden, setInterfaceHidden] = React.useState(false),
    [state10, setState10] = React.useState(false),
    [selectedTab, setSelectedTab] = React.useState(`Agent`),
    [fullscreenRequested, setFullscreenRequested] = React.useState(false),
    previewPage = React.useSyncExternalStore(subscribePreviewPage, getPreviewPage),
    homeVisible = previewPage === "home",
    chatFullscreenRequested = __PEN_PREVIEW__ ? previewPage === "chat" : fullscreenRequested,
    setChatFullscreen = __PEN_PREVIEW__ ? navigateChat : setFullscreenRequested,
    [chatSurfaceLifted, setChatSurfaceLifted] = React.useState(false),
    [kind, setKind] = React.useState(void 0),
    [connectedAgents, setConnectedAgents] = React.useState(() => props.initParams.connectedAgents),
    [cursorMCPShouldHaveConnected, setCursorMCPShouldHaveConnected] = React.useState(false),
    result6 = mmn(value6),
    showEditorControls = !needsActiveSession && !inPresentation && !interfaceHidden;
  React.useLayoutEffect(() => {
    let value31 = canvasContainerRef.current,
      value32 = editorBoundsRef.current;
    if (value31 != null && value32 != null) {
      let handleAction = () => {
          let boundingClientRect = value31.getBoundingClientRect();
          if (boundingClientRect.width > 0 && boundingClientRect.height > 0) {
            let boundingClientRect2 = value32.getBoundingClientRect(),
              result14 = Math.max(
                0,
                (value32.parentElement?.getBoundingClientRect().width ?? boundingClientRect2.width) -
                  boundingClientRect2.width,
              );
            value32.style.setProperty(`--spotlight-panel-offset`, `${result14}px`);
            state &&
              (Object.assign(state.style, {
                top: `${boundingClientRect2.top - boundingClientRect.top}px`,
                height: `${boundingClientRect2.height}px`,
              }),
              state.style.setProperty(`--spotlight-panel-offset`, `${result14}px`));
            sceneManager?.setCanvasLayout(
              Q4.MakeXYWH(
                boundingClientRect.x,
                boundingClientRect.y,
                boundingClientRect.width,
                boundingClientRect.height,
              ),
              Q4.MakeXYWH(
                boundingClientRect2.x,
                boundingClientRect2.y,
                boundingClientRect2.width,
                boundingClientRect2.height,
              ),
              showEditorControls,
            );
          }
        },
        value33 = new ResizeObserver(handleAction);
      value33.observe(value31);
      value33.observe(value32);
      handleAction();
      return () => {
        value33.disconnect();
      };
    }
  }, [sceneManager, showEditorControls, state]);
  let text = `bottom-center`,
    isVSCode = platform.isVSCode,
    value18 = platform.isElectron && !platform.isVSCode && state4 === `docked` && !!pencilEditor,
    value19 = value18 && showEditorControls && isCodingMode,
    value20 = value19 && !sidebarVisible,
    supportsChat = platform.isElectron || platform.isBrowser;
  React.useEffect(() => {
    pencilEditor && (pencilEditor.isCanvasOpen = !value19);
  }, [value19, pencilEditor]);
  React.useEffect(() => {
    let handleAction = () => {
      setIsCloudSharingEnabled(true);
    };
    handleAction();
    return analytics.onFeatureFlags(handleAction);
  }, [analytics]);
  React.useEffect(() => {
    let text2 = `pencil-cursor-mcp-not-connected`,
      handleAction = () => {
        let result14 = j4();
        Qj.warning(
          result14.formatMessage({
            id: `agent.mcp.openSettingsFailed`,
            defaultMessage: `Failed to open MCP settings`,
          }),
          {
            id: `pencil-mcp-settings-failed-open`,
            description: result14.formatMessage(
              {
                id: `agent.mcp.openSettingsFailedDescription`,
                defaultMessage: `Open the MCP settings for {appName} to troubleshoot and reconnect the OpenCanvas MCP.`,
              },
              {
                appName: hx,
              },
            ),
            closeButton: true,
            duration: 1e4,
          },
        );
      };
    if (hx === `Cursor` && cursorMCPShouldHaveConnected && !connectedAgents.includes(`cursorIDE`)) {
      let result14 = j4();
      Qj.warning(
        result14.formatMessage({
          id: `agent.mcp.disconnected`,
          defaultMessage: `OpenCanvas MCP disconnected`,
        }),
        {
          id: text2,
          description: result14.formatMessage({
            id: `agent.mcp.disconnectedDescription`,
            defaultMessage: `Toggle it off/on to reconnect.`,
          }),
          position: `top-right`,
          closeButton: true,
          action: {
            label: result14.formatMessage({
              id: `agent.mcp.cursorSettings`,
              defaultMessage: `Cursor settings…`,
            }),
            onClick: async () => {
              try {
                (await iPC.request(`open-mcp-settings`)) || handleAction();
              } catch {
                handleAction();
              }
            },
          },
          duration: 1e4,
        },
      );
    } else Qj.dismiss(text2);
  }, [cursorMCPShouldHaveConnected, connectedAgents, iPC]);
  React.useEffect(() => {
    if (!sceneManager) return;
    let handleAction = () => {
      setSidebarHasBrokenImports(hasBrokenDocuments(sceneManager.documentManager));
    };
    sceneManager.documentManager.addListener(handleAction);
    return () => {
      sceneManager.documentManager.removeListener(handleAction);
    };
  }, [sceneManager]);
  React.useEffect(() => {
    let handleAction = (arg1) => {
      Qj.error(
        j4().formatMessage({
          id: `editor.toast.autoSaveFailed`,
          defaultMessage: `OpenCanvas can't save your changes`,
        }),
        {
          id: `auto-save-failed`,
          description: da(arg1),
        },
      );
    };
    iPC.on(`auto-save-failed`, handleAction);
    return () => {
      iPC.off(`auto-save-failed`, handleAction);
    };
  }, [iPC]);
  let callback7 = React.useCallback(() => {
      iPC.notify(`toggle-design-mode`);
    }, [iPC]),
    callback8 = React.useCallback(() => {
      setShowVariables((arg1) => !arg1);
    }, []),
    callback9 = React.useCallback(() => {
      setSidebarVisible((arg1) => {
        let value31 = !arg1;
        config.data.hideSidebarWhenLayersAreOpen &&
          iPC.notify(`set-left-sidebar-visible`, {
            visible: !value31,
          });
        return value31;
      });
    }, [config, iPC]),
    canShowAgent = !!(agentsSupported && pencilEditor?.chatManager) && showEditorControls && !value19,
    showFullscreenChat = canShowAgent && (chatFullscreenRequested || !hasDocument),
    isChatVisible = showFullscreenChat || (sidebarVisible && selectedTab === `Agent`),
    isChatLifted = showFullscreenChat || chatSurfaceLifted;
  React.useEffect(() => {
    if (!__PEN_PREVIEW__ && chatFullscreenRequested && !showFullscreenChat) setChatFullscreen(false);
  }, [chatFullscreenRequested, showFullscreenChat]);
  let [state13, setState13] = React.useState(hasDocument);
  state13 !== hasDocument &&
    (setState13(hasDocument), hasDocument && (setSidebarVisible(false), setState8(true)));
  let [location2, setLocation] = React.useState(() => config.data.newCanvasLocation),
    ref6 = React.useRef(location2);
  ref6.current = location2;
  let callback10 = React.useCallback(
      (arg1) => {
        setLocation(arg1);
        config.set(`newCanvasLocation`, arg1);
      },
      [config],
    ),
    [continuingToCanvas, setContinuingToCanvas] = React.useState(false),
    callback11 = React.useCallback(() => {
      setContinuingToCanvas(true);
      iPC
        .request(`attach-document`, {
          kind: Ti.New,
          location: location2,
        })
        .catch((error) => {
          editorLogger2.error(`Failed to open a canvas for the chat`, error);
          Mu(error);
          Qj.error(
            location2 === Ei.Cloud
              ? intl.formatMessage({
                  id: `agent.entry.createCloudFileFailed`,
                  defaultMessage: `OpenCanvas couldn't create the cloud file`,
                })
              : intl.formatMessage({
                  id: `agent.entry.openCanvasFailed`,
                  defaultMessage: `OpenCanvas couldn't open a canvas`,
                }),
          );
        })
        .finally(() => {
          setContinuingToCanvas(false);
        });
    }, [iPC, intl, location2]),
    callback12 = React.useCallback(() => {
      hasDocument &&
        (showFullscreenChat ? setChatFullscreen(false) : canShowAgent && setChatFullscreen(true));
    }, [showFullscreenChat, canShowAgent, hasDocument]),
    callback13 = React.useCallback(() => {
      showFullscreenChat && hasDocument
        ? (setChatFullscreen(false), sidebarVisible && callback9())
        : callback9();
    }, [showFullscreenChat, hasDocument, sidebarVisible, callback9]);
  React.useEffect(() => {
    let handleAction = () => {
        iPC.notify(`agent-text-size-changed`, {
          value: config.data.agentTextSize,
        });
      },
      handleAction2 = (arg1) => {
        platform.isElectron && arg1 === `agentTextSize` && handleAction();
        platform.isElectron &&
          arg1 === `computerUse` &&
          config.data.computerUse &&
          iPC.notify(`computer-use-enabled`);
      },
      handleAction3 = ({ value: value31 }) => {
        config.set(`agentTextSize`, value31);
      };
    config.on(`change`, handleAction2);
    platform.isElectron && (iPC.on(`set-agent-text-size`, handleAction3), handleAction());
    return () => {
      config.removeListener(`change`, handleAction2);
      platform.isElectron && iPC.off(`set-agent-text-size`, handleAction3);
    };
  }, [config, iPC]);
  React.useEffect(
    () => (
      iPC.handle(`reset-first-run-state`, () => {
        config.set(`examplePromptsDismissed`, false);
        setSidebarVisible(false);
      }),
      () => {
        iPC.unhandle(`reset-first-run-state`);
      }
    ),
    [config, iPC],
  );
  React.useEffect(() => {
    sceneManager && ((sceneManager.colorScheme = colorScheme), sceneManager.requestFrame());
  }, [colorScheme, sceneManager]);
  React.useEffect(() => {
    let handleAction = (arg1) => {
      let theme = arg1?.theme;
      (theme !== `dark` && theme !== `light`) ||
        (platform.isElectron && localStorage.getItem(`theme`)) ||
        applyTheme2(theme);
    };
    iPC.on(`color-theme-changed`, handleAction);
    return () => iPC.off(`color-theme-changed`, handleAction);
  }, [iPC, applyTheme2]);
  React.useEffect(() => {
    let handleAction = (arg1) => {
      setIdeName(arg1);
    };
    iPC.on(`ide-name-changed`, handleAction);
    return () => iPC.off(`ide-name-changed`, handleAction);
  }, [iPC]);
  React.useEffect(() => {
    platform.isVSCode &&
      !props.isEmbed &&
      signedIn &&
      !signedInForPrompt &&
      localStorage.getItem(`pencil-settings-opened`) !== `true` &&
      openSettings(agentsSupported && pencilEditor?.chatManager ? `agents` : `mcp`, `wizard`);
  }, [props.isEmbed, signedIn, signedInForPrompt, pencilEditor, openSettings, agentsSupported]);
  let callback14 = React.useCallback(
    (arg1) => {
      try {
        let value31 = window.electronAPI?.resolveFilePath(arg1);
        if (!value31) throw Error(`Dropped .pen file has no local path`);
        iPC.notify(`load-file`, {
          fileURI: Hi(value31).toString(),
        });
      } catch (error) {
        editorLogger2.error(`Failed to open a dropped document`, error);
        Mu(error);
        Qj.error(
          j4().formatMessage({
            id: `import.drop.readFailed`,
            defaultMessage: `Failed to read the selected files.`,
          }),
        );
      }
    },
    [iPC],
  );
  React.useEffect(() => {
    let handleAction = (arg1) => {
      let files = arg1.dataTransfer?.files;
      window.electronAPI &&
        files?.length === 1 &&
        fgn(files[0]) &&
        (arg1.preventDefault(), arg1.stopPropagation(), callback14(files[0]));
    };
    document.addEventListener(`drop`, handleAction);
    return () => document.removeEventListener(`drop`, handleAction);
  }, [callback14]);
  React.useEffect(() => {
    let handleAction = () => {
      FigmaImportGuide();
    };
    iPC.on(`show-figma-import-guide`, handleAction);
    return () => iPC.off(`show-figma-import-guide`, handleAction);
  }, [iPC]);
  React.useEffect(() => {
    if (!sceneManager) return;
    let handleAction = () => {
        sceneManager.actions.run(A_t);
      },
      handleAction2 = () => {
        sceneManager.actions.run(oC);
      },
      handleAction3 = () => {
        sceneManager.actions.run(y_t);
      },
      handleAction4 = () => {
        sceneManager.actions.run(b_t);
      },
      handleAction5 = (arg1) => {
        let value31;
        switch (arg1.format) {
          case `png`:
            value31 = C_t;
            break;
          case `jpeg`:
            value31 = w_t;
            break;
          case `webp`:
            value31 = T_t;
            break;
          case `pdf`:
            value31 = E_t;
            break;
          case `svg`:
            value31 = D_t;
            break;
          default:
            editorLogger2.error(`Unknown export format`, arg1.format);
            return;
        }
        sceneManager.selectionManager.selectedNodes.size === 0
          ? Qj.warning(
              j4().formatMessage({
                id: `editor.toast.nothingSelectedToExport`,
                defaultMessage: `Nothing selected to export`,
              }),
            )
          : sceneManager.actions.run(value31);
      };
    iPC.on(`import-images`, handleAction);
    iPC.on(`toggle-ui-visibility`, handleAction2);
    iPC.on(`open-export-snapshot-dialog`, handleAction3);
    iPC.on(`turn-into-cloud-file`, handleAction4);
    iPC.on(`export-selection`, handleAction5);
    return () => {
      iPC.off(`import-images`, handleAction);
      iPC.off(`toggle-ui-visibility`, handleAction2);
      iPC.off(`open-export-snapshot-dialog`, handleAction3);
      iPC.off(`turn-into-cloud-file`, handleAction4);
      iPC.off(`export-selection`, handleAction5);
    };
  }, [iPC, sceneManager]);
  React.useEffect(() => {
    let handleAction = (arg1) => {
      editorLogger2.debug(`[connected-agents] names`, arg1);
      setConnectedAgents(arg1);
    };
    iPC.on(`connected-agents-changed`, handleAction);
    return () => iPC.off(`connected-agents-changed`, handleAction);
  }, [iPC]);
  React.useEffect(() => {
    if (
      !sceneManager ||
      !pencilEditor?.chatManager ||
      !platform.isBrowser ||
      sceneManager.scenegraph.isReadonly ||
      !hostIPC ||
      !fF.isEnabled()
    )
      return;
    let value31 = new fF(hostIPC, sceneManager);
    setWebMCPManager(value31);
    value31.load();
    return () => {
      setWebMCPManager((arg1) => (arg1 === value31 ? void 0 : arg1));
      value31.dispose();
    };
  }, [sceneManager, hostIPC, pencilEditor]);
  React.useEffect(() => {
    if (
      !sceneManager ||
      !platform.isBrowser ||
      sceneManager.scenegraph.isReadonly ||
      !hostIPC ||
      !signedIn ||
      !result5 ||
      !value12
    )
      return;
    let fileURI = documentState?.fileURI;
    if (fileURI == null) return;
    let value31 = new qgn({
      ipc: hostIPC,
      sessionManager,
      apiHostName: props.apiHostName,
      socketUrl: mNt,
      document: {
        uri: fileURI,
        name: Fi.from(fileURI)?.decodedPath.split(`/`).pop() ?? fileURI,
      },
    });
    setHostedMCPManager(value31);
    value31.connect();
    return () => {
      setHostedMCPManager((arg1) => (arg1 === value31 ? void 0 : arg1));
      value31.dispose();
    };
  }, [
    sceneManager,
    hostIPC,
    signedIn,
    result5,
    value12,
    sessionManager,
    props.apiHostName,
    documentState?.fileURI,
    sessionToken,
  ]);
  let effectEvent4 = React.useEffectEvent((arg1, arg2) => {
      let handleAction = (arg12, arg22) => effectEvent3(arg12, arg22),
        value31 = new eLe({
          ipc: iPC,
          sendAPIRequest: (arg12, arg22, arg3) => effectEvent2(arg12, arg22, arg3),
          signal: arg2,
        }),
        value32 = new QAt({
          billingManager: value31,
          telemetry: handleAction,
          onLimitReached: (event) => effectEvent(event),
        });
      browserManager &&
        tjt({
          ipc: iPC,
          browserManager,
          telemetry: handleAction,
          usageGate: value32,
          whenDocumentOpened: async () => {
            await ref3.current?.whenDocumentOpened();
          },
          signal: arg2,
        });
      return createEditorMount(arg1, {
        ipc: iPC,
        api: {
          ipc: iPC,
          sessionManager,
          apiHostName: props.apiHostName,
          markOffline,
          markOnline,
        },
        analytics,
        sessionManager,
        config,
        colorScheme,
        initParams: {
          ...props.initParams,
          documentState,
        },
        supportChat: supportsChat && agentsSupported,
        applyTheme: applyTheme2,
        agentSettings: appShell.agentSettings,
        browserManager,
        usageGate: value32,
        billingManager: value31,
        canvasLocation: () => ref6.current,
        showWebEditRejected: () => setState10(true),
        onReady: (event) => {
          (0, Dh.flushSync)(() => setPencilEditor(event));
        },
        onCanvasReady: (event) => {
          event.documentLink = props.documentLink;
          (0, Dh.flushSync)(() => setSceneManager(event));
        },
        onRenderLoopFailed: context.report,
        onUsageLimitReached: effectEvent,
        onStartupError: setKind,
      });
    }),
    effectEvent5 = React.useEffectEvent((arg1, arg2) => {
      context.crashed ||
        (setPencilEditor(void 0), setSceneManager(void 0), unmountEditor(arg1), arg2.abort());
    });
  React.useEffect(() => {
    let value31 = canvasContainerRef.current;
    if (value31 == null) {
      editorLogger2.error(`mainRef.current is null during setup`);
      return;
    }
    let value32 = new AbortController(),
      result14 = effectEvent4(value31, value32.signal);
    return () => {
      effectEvent5(result14, value32);
    };
  }, []);
  let value26 = interfaceHidden || inPresentation,
    value27 = value15 == null ? (value26 ? 0 : ik) : 48;
  React.useEffect(() => {
    sceneManager?.setHostInset(U2t.Top, value27);
  }, [sceneManager, value27]);
  React.useEffect(() => {
    if (sceneManager == null) return;
    let handleAction = () => {
      sceneManager.setInputBlocked(editingSvg || VP() !== void 0);
    };
    handleAction();
    let result14 = _nn(handleAction);
    return () => {
      result14();
      sceneManager.setInputBlocked(false);
    };
  }, [sceneManager, editingSvg]);
  React.useEffect(() => {
    if (!sceneManager) return;
    let handleAction = (arg1) => {
      platform.isElectron
        ? (setState5(arg1), callback3(), browserPanel?.load(arg1))
        : platform.isVSCode &&
          iPC.notify(`open-external-url`, {
            url: arg1,
          });
    };
    sceneManager.eventEmitter.on(`openBrowserView`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`openBrowserView`, handleAction);
    };
  }, [browserPanel, iPC, callback3, sceneManager]);
  React.useEffect(() => {
    if (!sceneManager || !props.isEmbed) return;
    let value31 = new Fgn(sceneManager, iPC);
    value31.start();
    return () => value31.dispose();
  }, [sceneManager, iPC, props.isEmbed]);
  React.useEffect(() => {
    if (!sceneManager) return;
    let result14 = (0, pF.default)(
      () => {
        setSidebarHasBrokenImports(hasBrokenDocuments(sceneManager.documentManager));
        sceneManager.hasUnserializedChanges && iPC.notify(`file-changed`);
      },
      100,
      {
        leading: true,
      },
    );
    sceneManager.eventEmitter.on(`document-modified`, result14);
    return () => {
      sceneManager.eventEmitter.off(`document-modified`, result14);
    };
  }, [sceneManager, iPC]);
  React.useEffect(() => {
    if (!sceneManager) return;
    let handleAction = (arg1) => {
        let result15 = j4(),
          result16 = zi(arg1.uri);
        Qj(
          result15.formatMessage(
            {
              id: `libraries.toast.libraryChanged`,
              defaultMessage: `{name} changed`,
            },
            {
              name: result16,
            },
          ),
          {
            id: `library-changed:${arg1.id}`,
            description: result15.formatMessage({
              id: `libraries.toast.libraryChangedDescription`,
              defaultMessage: `Reload it to update its components, variables and themes. Your overrides are kept.`,
            }),
            duration: 1 / 0,
            closeButton: true,
            action: {
              label: result15.formatMessage({
                id: `libraries.toast.reload`,
                defaultMessage: `Reload`,
              }),
              onClick: () => Ign(sceneManager, arg1),
            },
          },
        );
      },
      value31 = new Set(),
      result14 = (0, pF.default)(() => {
        for (let value32 of value31)
          Ign(sceneManager, value32, true).then((result15) => {
            result15
              ? Qj.dismiss(`library-changed:${value32.id}`)
              : sceneManager.documentManager.documents.get(value32.id) === value32 &&
                handleAction(value32);
          });
        value31.clear();
      }, 1e3),
      handleAction2 = (arg1) => {
        value31.add(arg1);
        result14();
      };
    sceneManager.eventEmitter.on(`libraryFileChanged`, handleAction2);
    return () => {
      sceneManager.eventEmitter.off(`libraryFileChanged`, handleAction2);
      result14.cancel();
    };
  }, [sceneManager]);
  let callback15 = React.useCallback(async () => {
    if (!billingEnabled) setInferenceEnabled(true);
    else if (!sessionToken) setInferenceEnabled(false);
    else
      try {
        let value31 = await fetchUsageStatus(oo, organizationId);
        setInferenceEnabled(value31.allowed === true);
      } catch {
        setInferenceEnabled(false);
      }
  }, [billingEnabled, sessionToken, organizationId, fetchUsageStatus]);
  React.useEffect(() => {
    callback15();
  }, [callback15]);
  let callback16 = React.useCallback(async () => {
    if (!billingEnabled || !sessionToken) setMaxParallelAgents(6);
    else
      try {
        let limit = (await fetchUsageStatus(so, organizationId)).limit;
        setMaxParallelAgents(limit === void 0 || limit === `unlimited` ? 6 : Math.min(limit, 6));
      } catch {
        setMaxParallelAgents(6);
      }
  }, [billingEnabled, sessionToken, organizationId, fetchUsageStatus]);
  React.useEffect(() => {
    callback16();
  }, [callback16]);
  let value28 = props.webHostName ?? props.apiHostName,
    callback17 = React.useCallback(() => {
      props.shareToken &&
        (CL(analytics, SL.DownloadFileClicked, {
          source: `web-editor`,
        }),
        window.open(
          `${value28}/s/${encodeURIComponent(props.shareToken)}/download`,
          `_blank`,
          `noopener,noreferrer`,
        ));
    }, [analytics, value28, props.shareToken]);
  React.useEffect(() => {
    let chatManager = pencilEditor?.chatManager;
    if (chatManager)
      return (
        chatManager.setPencilInferenceSession(
          sessionToken
            ? {
                organizationId,
                token: sessionToken,
                inferenceEnabled,
              }
            : void 0,
        ),
        () => chatManager.setPencilInferenceSession(void 0)
      );
  }, [pencilEditor, sessionToken, organizationId, inferenceEnabled]);
  React.useEffect(() => {
    let chatManager = pencilEditor?.chatManager;
    if (!chatManager) return;
    let handleAction = async () => {
      if ((callback15(), !claimUpgradeDialog())) return;
      let value31 = await fetchUsageStatus(oo, organizationId).catch(() => ({}));
      showUpgradeDialog({
        featureKey: oo,
        organizationId,
        limit: typeof value31.limit == `number` ? value31.limit : void 0,
        upgradeUrl: value31.upgradeUrl,
      });
    };
    chatManager.on(`pencilInferenceBudgetExceeded`, handleAction);
    return () => {
      chatManager.off(`pencilInferenceBudgetExceeded`, handleAction);
    };
  }, [
    pencilEditor,
    callback15,
    fetchUsageStatus,
    organizationId,
    claimUpgradeDialog,
    showUpgradeDialog,
  ]);
  useAgentScope(sceneManager, pencilEditor?.chatManager, sessionManager, currentWorkspace?.workspaceId ?? currentWorkspace?.id ?? organizationId, documentState?.fileURI?.toString());
  let ref7 = React.useRef(void 0),
    ref8 = React.useRef(void 0),
    callback18 = React.useCallback(
      ({ showHistory: value31 = false } = {}) => {
        setInterfaceHidden(false);
        setShowHistoryOnChatRequest(value31);
        setAgentPanelRequest((arg1) => arg1 + 1);
        setSelectedTab(`Agent`);
        sidebarVisible || callback9();
      },
      [sidebarVisible, callback9],
    ),
    callback19 = React.useCallback(() => {
      setInterfaceHidden(false);
    }, []);
  React.useEffect(() => {
    let value31 = false,
      items = [],
      value32,
      chatManager = pencilEditor?.chatManager,
      handleAction = (arg1) => {
        if (!pencilEditor) return;
        analytics.capture(`handlePromptSubmit`);
        let { effortByModel, ...rest } = arg1;
        if (effortByModel)
          for (let [value33, value34] of Object.entries(effortByModel))
            value34 && chatManager?.setEffortForModel(value33, value34);
        chatManager?.sendMessage(rest);
        callback19();
      },
      handleAction2 = () => {
        if (!value31 && chatManager && chatManager.canSendActiveMessage()) {
          value32?.();
          value32 = void 0;
          for (let value33 of items.splice(0)) handleAction(value33);
        }
      };
    ref7.current = (arg1) => {
      items.push(arg1);
      handleAction2();
      items.length > 0 && !value32 && (value32 = chatManager?.subscribe(handleAction2));
    };
    let handleAction3 = (arg1) => {
      sendPromptWhenSignedIn(
        () => ref7.current?.(arg1),
        arg1?.modelID ?? chatManager?.getActiveModelIdWithFallback(),
      );
    };
    ref8.current = handleAction3;
    iPC.on(`prompt-agent`, handleAction3);
    platform.isBrowser &&
      agentsSupported &&
      pencilEditor &&
      iPC
        .request(`web:take-initial-prompt`)
        .then((result14) => {
          !value31 && result14 && handleAction3(result14);
        })
        .catch((error) => {
          editorLogger2.error(`Failed to read the initial prompt`, error);
          Mu(error);
        });
    return () => {
      value31 = true;
      value32?.();
      iPC.off(`prompt-agent`, handleAction3);
    };
  }, [iPC, pencilEditor, analytics, callback19, agentsSupported, sendPromptWhenSignedIn]);
  React.useEffect(() => {
    if (!sceneManager) return;
    let handleAction = (arg1) => {
      ref8.current?.(arg1);
    };
    sceneManager.eventEmitter.on(`promptAgent`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`promptAgent`, handleAction);
    };
  }, [sceneManager]);
  React.useEffect(() => {
    let chatManager = pencilEditor?.chatManager;
    if (!chatManager) return;
    let value31 = false;
    return chatManager.subscribe(() => {
      let result14 = chatManager.getSnapshot().conversations.some((item) => item.isRunning);
      value31 && !result14 && rearmUpgradeDialog();
      value31 = result14;
    });
  }, [pencilEditor, rearmUpgradeDialog]);
  let result7 = intl.formatMessage({
      id: `editor.chrome.dashboard`,
      defaultMessage: `Dashboard`,
    }),
    result8 = intl.formatMessage({
      id: `editor.chrome.settings`,
      defaultMessage: `Settings`,
    }),
    result9 = intl.formatMessage({
      id: `editor.chrome.showUI`,
      defaultMessage: `Show UI`,
    }),
    result10 = (
      <jsxRuntime.Fragment>
        <Tooltip side="bottom" content={result7} key={`add-object`}>
          <Button
            variant="ghost"
            size="icon"
            onClick={() => sceneManager?.actions.run(v_t)}
            aria-label={result7}
            className="w-7 h-7 no-drag"
            tabIndex={-1}
          >
            <LayoutGridIcon className="w-3.5 h-3.5" />
          </Button>
        </Tooltip>
      </jsxRuntime.Fragment>
    ),
    result11 = (
      <jsxRuntime.Fragment>
        {needsProfileCompletion ? (
          <DropdownMenu>
            <Tooltip side="bottom" content={result8} key={`open-settings`}>
              <DropdownMenuTrigger asChild>
                <Button
                  variant="ghost"
                  size="icon"
                  aria-label={result8}
                  className="relative w-7 h-7 no-drag"
                  tabIndex={-1}
                >
                  <SettingsIcon className="w-3.5 h-3.5" />
                  <span className="absolute -top-0.5 -right-0.5 flex h-2 w-2">
                    <span className="absolute inline-flex h-full w-full animate-ping rounded-full bg-amber-400 opacity-75" />
                    <span className="relative inline-flex h-2 w-2 rounded-full bg-gradient-to-br from-amber-400 to-orange-500" />
                  </span>
                </Button>
              </DropdownMenuTrigger>
            </Tooltip>
            <DropdownMenuContent
              align="end"
              className="w-64"
              onCloseAutoFocus={(event) => event.preventDefault()}
            >
              <DropdownMenuItem
                onClick={userMenuProps.onCompleteProfile}
                className="cursor-pointer gap-2 items-start text-xs text-amber-600 focus:text-amber-600 dark:text-amber-400 dark:focus:text-amber-400"
              >
                <CircleAlertIcon className="mt-0.5 w-3.5 h-3.5 shrink-0" />
                <span className="whitespace-normal leading-snug">
                  <FormattedMessage
                    id="editor.chrome.completeProfile"
                    defaultMessage="Please complete your profile to continue using OpenCanvas"
                  />
                </span>
              </DropdownMenuItem>
              <DropdownMenuItem
                onClick={() => openSettings(`general`)}
                className="cursor-pointer gap-2 text-xs"
              >
                <SettingsIcon className="w-3.5 h-3.5" />
                {result8}
              </DropdownMenuItem>
            </DropdownMenuContent>
          </DropdownMenu>
        ) : (
          <Tooltip side="bottom" content={result8} key={`open-settings`}>
            <Button
              variant="ghost"
              size="icon"
              onClick={() => openSettings(`general`)}
              aria-label={result8}
              className="w-7 h-7 no-drag"
              tabIndex={-1}
            >
              <SettingsIcon className="w-3.5 h-3.5" />
            </Button>
          </Tooltip>
        )}
      </jsxRuntime.Fragment>
    ),
    result12 = renderAccountMenu(),
    effectEvent6 = React.useEffectEvent((arg1) => {
      if (!sceneManager) return;
      if (
        interfaceHidden &&
        (arg1 === VS.NewAgent || arg1 === VS.ShowAgentChat || arg1 === VS.ToggleChatFullscreen)
      ) {
        (0, Dh.flushSync)(() => setInterfaceHidden(false));
        sceneManager.eventEmitter.emit(`uiCommand`, arg1);
        return;
      }
      let handleAction = (arg12) => {
        setInterfaceHidden(false);
        setSelectedTab(arg12);
        arg12 !== `Agent` && setChatFullscreen(false);
        sidebarVisible || callback9();
      };
      switch (arg1) {
        case VS.ToggleCommandPalette:
        case VS.Share:
        case VS.RenameFile:
        case VS.FocusBrowserUrl:
        case VS.ShowAgentChat:
          break;
        case VS.OpenSettings:
          openSettings(`general`);
          break;
        case VS.OpenAgentSettings:
          openSettings(`agents`);
          break;
        case VS.OpenAccount:
          openSettings(`account`);
          break;
        case VS.OpenUsage:
          openSettings(`usage`);
          break;
        case VS.OpenKeyboardShortcuts:
          wL.emit(`openModal`, <ShortcutsDialog />);
          break;
        case VS.OpenGoodies:
          wL.emit(`openModal`, <GoodiesDialog />);
          break;
        case VS.ToggleTheme:
          toggleTheme();
          break;
        case VS.ToggleLeftSidebar:
          (setInterfaceHidden(false), callback13());
          break;
        case VS.ToggleRightSidebar:
          (setInterfaceHidden(false), setIsCollapsed((arg12) => !arg12));
          break;
        case VS.ToggleInterface:
          setInterfaceHidden((arg12) => !arg12);
          break;
        case VS.ToggleVariablesPanel:
          callback8();
          break;
        case VS.ToggleBrowserPanel:
          (setInterfaceHidden(false), callback2());
          break;
        case VS.ShowLayers:
          handleAction(`Layers`);
          break;
        case VS.ShowSlides:
          handleAction(`Slides`);
          break;
        case VS.ShowComponents:
          handleAction(`Components`);
          break;
        case VS.ShowLibraries:
          handleAction(`Libraries`);
          break;
        case VS.ShowFind:
          (setInterfaceHidden(false), sceneManager.documentSearch.open());
          break;
        case VS.ImportImage:
          ign(sceneManager);
          break;
        case VS.OpenDashboard:
          if (__PEN_PREVIEW__) window.location.hash = "/home";
          else if (platform.isBrowser) setOpen(true);
          else iPC.notify("open-dashboard");
          break;
        case VS.SaveFile:
          iPC.notify(`desktop-save-file`, {
            saveAs: false,
          });
          break;
        case VS.SaveFileAs:
          iPC.notify(`desktop-save-file`, {
            saveAs: true,
          });
          break;
        case VS.NewFile:
          iPC.notify(`desktop-new-file`);
          break;
        case VS.OpenFile:
          iPC.notify(`desktop-open-file`);
          break;
        case VS.CloseTab:
          iPC.notify(`desktop-close-tab`);
          break;
        case VS.ExportSnapshot:
          wL.emit(`openModal`, <SnapshotExportDialog sceneManager={sceneManager} />);
          break;
        case VS.ImportSnapshot:
          wL.emit(`openModal`, <ExtractSnapshotDialog />);
          break;
        case VS.TurnIntoCloudFile:
          documentState &&
            result4.start({
              uri: documentState.fileURI,
              name: pa(fa(documentState.fileURI), documentState.kind),
            });
          break;
        case VS.ExportCodeFile:
          jgn(sceneManager);
          break;
        case VS.CopyAsCode:
          Agn(sceneManager);
          break;
        case VS.NewAgent:
          pencilEditor?.chatManager?.createConversation();
          break;
        case VS.UpdateApp:
          iPC.notify(`desktop-update-app`);
          break;
        case VS.SignIn:
          showActivation();
          break;
        case VS.ToggleChatFullscreen:
          callback12();
          break;
        default:
          throw Error(`Unknown UI command: ${arg1}`);
      }
    });
  React.useEffect(() => {
    if (sceneManager)
      return (
        sceneManager.eventEmitter.on(`uiCommand`, effectEvent6),
        () => {
          sceneManager.eventEmitter.off(`uiCommand`, effectEvent6);
        }
      );
  }, [sceneManager]);
  let ref9 = React.useRef(false);
  React.useEffect(() => {
    sceneManager &&
      props.openGoodiesOnReady &&
      !props.isEmbed &&
      !ref9.current &&
      ((ref9.current = true), sceneManager.actions.run(__t));
  }, [sceneManager, props.openGoodiesOnReady, props.isEmbed]);
  React.useEffect(() => {
    if (!sceneManager) return;
    let value31 = pencilEditor?.chatManager != null;
    sceneManager.actions.setUiFlag(BS.DesktopApp, platform.isElectron);
    sceneManager.actions.setUiFlag(BS.Dashboard, platform.isElectron || platform.isBrowser);
    sceneManager.actions.setUiFlag(
      BS.Sharing,
      signedIn && isCloudSharingEnabled && props.autoPublishShares !== true,
    );
    sceneManager.actions.setUiFlag(BS.AgentChat, agentsSupported && value31);
    sceneManager.actions.setUiFlag(BS.SignedIn, signedIn);
    sceneManager.actions.setUiFlag(BS.SignedOut, !signedIn);
    sceneManager.actions.setUiFlag(BS.Usage, signedIn && !!billingEnabled);
    sceneManager.actions.setUiFlag(BS.LeftSidebarOpen, sidebarVisible);
    sceneManager.actions.setUiFlag(BS.RightSidebarOpen, !isCollapsed);
    sceneManager.actions.setUiFlag(BS.InterfaceHidden, interfaceHidden);
    sceneManager.actions.setUiFlag(BS.VariablesPanelOpen, showVariables);
    sceneManager.actions.setUiFlag(BS.BrowserPanelOpen, state4 !== `closed`);
    sceneManager.actions.setUiFlag(BS.DarkMode, colorScheme === `dark`);
    sceneManager.actions.setUiFlag(BS.UpdateDownloaded, updateReady);
    sceneManager.actions.setUiFlag(BS.ChatFullscreen, showFullscreenChat);
    sceneManager.actions.setUiFlag(BS.CloudCopy, value10);
  }, [
    value10,
    showFullscreenChat,
    sceneManager,
    agentsSupported,
    signedIn,
    pencilEditor?.chatManager,
    sidebarVisible,
    isCollapsed,
    interfaceHidden,
    showVariables,
    state4,
    colorScheme,
    updateReady,
    billingEnabled,
    isCloudSharingEnabled,
    props.autoPublishShares,
  ]);
  let showTitlebar = supportsChat && !inPresentation && !interfaceHidden,
    value30 = platform.isElectron ? (
      <WorkspaceActions
        sceneManager={sceneManager}
        chatManager={pencilEditor?.chatManager}
        isChatEntry={isChatEntry}
        disabled={needsActiveSession || profileCompletionPending || !value5}
        isOffline={isOffline && !props.skipActivation}
        isReadonly={sceneManager?.scenegraph.isReadonly ?? false}
        browserViewOpen={state4 === `docked`}
        browserPanel={browserPanel}
        restoredBrowserUrl={value2}
        sidebarOpen={pencilEditor && showEditorControls ? sidebarVisible : void 0}
        sidebarHasBrokenImports={sidebarHasBrokenImports}
        covered={value26 || result3}
        onPresent={() => sceneManager?.actions.run(rC)}
        onToggleBrowserView={callback2}
        ideName={ideName}
      />
    ) : (
      void 0
    ),
    titlebar = (
      <Titlebar
        previewPage={previewPage}
        navigationControls={result10}
        settingsControls={result12 ? void 0 : result11}
        accountMenu={result12}
        isSignedIn={signedIn}
        onSave={
          __PEN_LOCAL__ && sceneManager
            ? () => iPC.notify("desktop-save-file", { saveAs: false })
            : undefined
        }
        onSignIn={__PEN_PREVIEW__ ? undefined : showActivation}
        isReadonly={sceneManager?.scenegraph.isReadonly ?? false}
        onDownloadFile={
          platform.isBrowser && props.shareToken && props.shareCapabilities?.download === true
            ? callback17
            : void 0
        }
        chatManager={pencilEditor?.chatManager}
        desktopDownloadUrl={
          platform.isBrowser && !platform.isMobileOS && !props.isEmbed && !__PEN_PREVIEW__
            ? `${qP.website.url}/downloads`
            : void 0
        }
        designKitsButton={<GoodiesButton pencilEditor={pencilEditor} />}
        disabled={needsActiveSession || profileCompletionPending}
        isOffline={isOffline && !props.skipActivation}
      />
    );
  return (
    <SceneManagerContext.Provider value={sceneManager}>
      <WorkspaceContext.Provider value={pencilEditor?.chatManager}>
        {kind == null ? (
          <DialogHostContext.Provider value={state6}>
            <ShareController
              sceneManager={sceneManager}
              needsActiveSession={needsActiveSession}
              isCloudSharingEnabled={isCloudSharingEnabled}
              currentWorkspace={currentWorkspace}
              autoPublishShares={props.autoPublishShares}
              shareRole={props.shareRole}
              cloudDocument={memo}
            >
              <WebHostProvider
                webHostName={value28}
                publicShareToken={
                  platform.isBrowser && props.shareToken && props.shareCapabilities?.comment === true
                    ? props.shareToken
                    : void 0
                }
                enableOwner={!platform.isBrowser && !value9}
                cloudDocument={cloudDocument}
                pencilEditor={pencilEditor}
                shareVersion={props.shareVersion}
                verifiedViewerEmail={props.shareViewerEmail}
              >
                <div
                  className={classNames(
                    `w-full h-full fixed top-0 left-0 flex flex-col`,
                    platform.isMac
                      ? `bg-background/25 dark:bg-background/40`
                      : `bg-[#e8e8e8] dark:bg-[#2e2d2d]`,
                  )}
                >
                  <div className="flex-1 flex relative min-h-0 z-0">
                    {browserManager && (
                      <BrowserLayer
                        browserManager={browserManager}
                        onRequestPanel={callback3}
                        onOpenPage={callback5}
                        onPanelReady={setBrowserPanel}
                      />
                    )}
                    {svgDraft && (
                      <div className="absolute inset-0" style={{
                        zIndex: 1,
                        "--svg-sidebar-width": sidebarVisible
                          ? `calc(min(${value13}px, var(--sidebar-max-width)) + 8px)` : "0px",
                      }}>
                        <SvgEditor key={svgDraft.draft.key} {...svgDraft}
                          onOpenAgent={canShowAgent ? callback18 : undefined}
                          toolbarHost={toolbarHost} inspectorHost={vectorInspectorHost} />
                      </div>
                    )}
                    <div inert={editingSvg} style={{ zIndex: editingSvg ? 0 : undefined }}
                      className={classNames(`absolute inset-0 overflow-hidden`, editingSvg && `svg-underlay`, value19 && `hidden`)}>
                      <PresentationProvider manager={sceneManager}>
                        <div
                          role="application"
                          ref={canvasContainerRef}
                          className="h-full w-full select-none touch-none [-webkit-touch-callout:none]"
                          data-pencil-canvas-container
                        >
                          {sceneManager && <CanvasTextEditor />}
                          {sceneManager && <EmptyCanvasState />}
                          {sceneManager && <CloudEditLockBanner containerRef={canvasContainerRef} />}
                          {sceneManager && <AppMenu containerRef={canvasContainerRef} />}
                          {sceneManager && showEditorControls && <CanvasComments />}
                        </div>
                      </PresentationProvider>
                      {!value5 && <DropOverlay />}
                      {sceneManager && value11 && <CloudStatusBanner top={value27 + 8} />}
                    </div>
                    <div
                      className={classNames(
                        `relative flex min-h-0 min-w-0 pointer-events-none`,
                        !value19 && `flex-1`,
                        isChatLifted && `z-[25] [contain:layout]`,
                      )}
                      style={{
                        zIndex: editingSvg ? 2 : undefined,
                        "--sidebar-width": `min(${value13}px, var(--sidebar-max-width))`,
                        "--left-panel-width": sidebarVisible
                          ? `calc(var(--sidebar-width) + 8px)`
                          : `0px`,
                      }}
                    >
                      <div
                        ref={setState}
                        className={classNames(
                          `absolute left-0 w-[calc(100%-var(--spotlight-panel-offset,0px))] pointer-events-none`,
                          isChatLifted ? `z-[160]` : `z-40`,
                          (!showEditorControls || (value19 && !composerDocked)) && `hidden`,
                          !value5 && `invisible`,
                        )}
                      />
                      {homeVisible && (
                        <div className="preview-home">
                          <Dashboard
                            className="workspace-entry-background absolute inset-0"
                            showHeader={false}
                            topInset={48}
                            hasDesignSystems={false}
                          />
                        </div>
                      )}
                      {value30 ?? ((homeVisible || (showTitlebar && !value19)) && titlebar)}
                      {pencilEditor && showEditorControls && (
                        <SidebarLayout
                          editingSvg={editingSvg}
                          setToolbarHost={setToolbarHost}
                          onToggleDesignMode={callback7}
                          onToggleLayerList={callback13}
                          sidebarVisible={sidebarVisible}
                          spotlightHeight={composerDocked ? composerHeight : void 0}
                          hasBrokenImports={sidebarHasBrokenImports}
                          isFullscreen={result2}
                          hideToolsPanel={value19}
                          hideSidebarButton={value20}
                          userMenu={userMenuProps}
                          sidebarProps={{
                            onAgentSubmit: callback19,
                            renderAgentInput: (arg1, arg2, { entry }) =>
                              state &&
                              (0, Dh.createPortal)(
                                <FloatingComposer
                                  chatManager={pencilEditor?.chatManager}
                                  inputProps={arg1}
                                  inputRef={arg2}
                                  sidebarVisible={sidebarVisible}
                                  chatVisible={isChatVisible}
                                  fullscreen={showFullscreenChat}
                                  entry={entry}
                                  onEntryChange={setIsChatEntry}
                                  onContinueToCanvas={callback11}
                                  continuingToCanvas={continuingToCanvas}
                                  canvasLocation={signedIn ? location2 : void 0}
                                  onCanvasLocationChange={callback10}
                                  onOpenDroppedPenFile={platform.isElectron ? callback14 : void 0}
                                  onOpenSideBrowser={
                                    platform.isElectron && !platform.isVSCode && state4 === `closed`
                                      ? callback2
                                      : void 0
                                  }
                                  agentPanelRequest={agentPanelRequest}
                                  onHeightChange={setComposerHeight}
                                  onDockedChange={setComposerDocked}
                                  boundsRef={editorBoundsRef}
                                  geometryStore={geometryStore}
                                  isWelcomeDocument={result6}
                                  position={text}
                                  onActivateAgent={callback18}
                                />,
                                state,
                              ),
                            selectedTab,
                            chatRequest: agentPanelRequest,
                            showHistoryOnChatRequest,
                            onSelectedTabChange: setSelectedTab,
                            chatManager: pencilEditor?.chatManager,
                            showPromptQueue: composerDocked && !showFullscreenChat,
                            agentsEnabled: agentsSupported,
                            billingEnabled,
                            isPencilInferenceEnabled: inferenceEnabled,
                            maxParallelAgents,
                            premiumImageModelsEnabled,
                            onUpgrade: openUpgradeDialog,
                            onRefreshPencilInference: callback15,
                            onOpenAgentSettings: () => openSettings(`agents`),
                            onOpenBrowserView: platform.isElectron ? callback3 : void 0,
                            isEditorMode: supportsChat,
                            onToggleChatFullscreen: canShowAgent && hasDocument ? callback12 : void 0,
                          }}
                          chatFullscreen={showFullscreenChat}
                          onChatSurfaceLiftedChange={setChatSurfaceLifted}
                          connectedAgents={connectedAgents}
                          cursorMCPShouldHaveConnected={cursorMCPShouldHaveConnected}
                        />
                      )}
                      <div
                        data-editor-chrome
                        className={classNames(
                          `flex flex-col flex-1 min-w-0 group/editor overflow-hidden pointer-events-none`,
                          value19 && `hidden`,
                          !value5 && `invisible`,
                        )}
                      >
                        <div className="relative flex flex-1 min-h-0">
                          {value14 != null && !needsActiveSession && (
                            <PresentationControls presentation={value14} />
                          )}
                          {value15 != null && !needsActiveSession && (
                            <PresentationMenu presentation={value15} />
                          )}
                          <div ref={editorBoundsRef} className="h-full flex-1 min-w-0 relative">
                            {sceneManager &&
                              interfaceHidden &&
                              !inPresentation &&
                              !needsActiveSession && (
                                <div className="absolute top-3 right-3 z-50 pointer-events-auto">
                                  <Tooltip side="bottom" content={result9} shortcut={$I(oC)}>
                                    <Button
                                      type="button"
                                      variant="ghost"
                                      size="icon"
                                      aria-label={result9}
                                      className="w-7 h-7 bg-background/60 backdrop-blur-xl backdrop-saturate-150 no-drag"
                                      onClick={() => sceneManager.actions.run(oC)}
                                    >
                                      <ScanIcon className="size-4" aria-hidden="true" />
                                    </Button>
                                  </Tooltip>
                                </div>
                              )}
                            <div className="h-full w-full overflow-hidden">
                              {sceneManager && showEditorControls && (
                                <jsxRuntime.Fragment>
                                  <ZoomDivider clearance={composerGeometry?.clearance} />
                                  {isVSCode && (
                                    <div
                                      className="absolute right-[8px] z-50 pointer-events-auto"
                                      style={{
                                        top: ok,
                                      }}
                                    >
                                      <ShareButton className="bg-secondary text-foreground hover:bg-[color-mix(in_srgb,var(--secondary),var(--foreground)_5%)] hover:text-foreground dark:bg-secondary dark:text-foreground dark:hover:bg-[color-mix(in_srgb,var(--secondary),var(--foreground)_5%)] dark:hover:text-foreground" />
                                    </div>
                                  )}
                                </jsxRuntime.Fragment>
                              )}
                              <CanvasOverlay geometry={geometryStore}>
                                {platform.isBrowser &&
                                  !__PEN_PREVIEW__ &&
                                  sceneManager &&
                                  showEditorControls && (
                                    <CookieConsent externalStore={props.cookieConsentStore} />
                                  )}
                              </CanvasOverlay>
                            </div>
                            {showVariables && sceneManager && (
                              <VariablesPanel onClose={callback8} boundsRef={editorBoundsRef} />
                            )}
                            <EditorToaster />
                            {sceneManager && showEditorControls && (
                              <AgentInputPanel
                                clearance={composerGeometry?.clearance}
                                chatManager={pencilEditor?.chatManager}
                                isWelcomeDocument={result6}
                                isAgentPanelVisible={isChatVisible}
                                promptsPosition={text}
                                onSubmitPrompt={callback19}
                              />
                            )}
                            {isVSCode &&
                              !pencilEditor?.chatManager &&
                              sceneManager &&
                              showEditorControls &&
                              state &&
                              (0, Dh.createPortal)(
                                <FloatingComposer
                                  sidebarVisible={sidebarVisible}
                                  onHeightChange={setComposerHeight}
                                  onDockedChange={setComposerDocked}
                                  boundsRef={editorBoundsRef}
                                  geometryStore={geometryStore}
                                  isWelcomeDocument={result6}
                                  position={text}
                                  onActivateAgent={callback18}
                                />,
                                state,
                              )}
                          </div>
                          {sceneManager && showEditorControls && (
                            <Inspector
                              vectorContentRef={editingSvg ? setVectorInspectorHost : undefined}
                              className={sidebarVisible ? `max-md:hidden` : void 0}
                              isCollapsed={isCollapsed}
                              setIsCollapsed={setIsCollapsed}
                              onToggleBrowserView={callback2}
                            />
                          )}
                        </div>
                      </div>
                      {pencilEditor && !needsActiveSession ? <ShareModal /> : null}
                      {sceneManager && !needsActiveSession ? <CommandPalette /> : null}
                      {platform.isBrowser && <DashboardDialog open={open} onOpenChange={setOpen} />}
                      <AppDialogs
                        agentSettings={pencilEditor?.chatManager?.agentSettings}
                        webMCPManager={webMCPManager}
                        hostedMCPManager={hostedMCPManager}
                        billingAnnouncementBlocked={open}
                        isAgentRunning={() =>
                          pencilEditor?.chatManager
                            ?.getSnapshot()
                            .conversations.some((arg1) => arg1.isRunning) ?? false
                        }
                      />
                    </div>
                    {platform.isElectron && pencilEditor && (
                      <BrowserView
                        open={value18}
                        hidden={!showEditorControls}
                        hasCanvas={hasDocument}
                        panel={browserPanel}
                        onToggleBrowserView={callback2}
                        isCodingMode={isCodingMode}
                        onToggleCodingMode={callback4}
                        sidebarWidth={sidebarVisible ? value13 : 0}
                        initialViewport={initialViewport}
                        initialUrl={initialViewport?.url ?? state5}
                      />
                    )}
                    {platform.isBrowser && props.shareToken && state10 && (
                      <EditRejectedDialog
                        pencilHost={value28}
                        shareToken={props.shareToken}
                        onSignInToEdit={props.onSignInToEdit}
                        onDismiss={() => setState10(false)}
                      />
                    )}
                    <div ref={callback} className="pointer-events-none absolute inset-0 z-[200]" />
                  </div>
                </div>
              </WebHostProvider>
            </ShareController>
          </DialogHostContext.Provider>
        ) : (
          <StartupError kind={kind} />
        )}
        <ActivationGate />
      </WorkspaceContext.Provider>
    </SceneManagerContext.Provider>
  );
}
function EmptyCanvasState() {
  let sceneManager = React.useContext(SceneManagerContext),
    isEmpty = React.useSyncExternalStore(
      React.useCallback(
        (onChange) => {
          if (!sceneManager) return () => {};
          let handlePropertyChange = (node, prop) => {
            node === sceneManager.activePage && prop === `children` && onChange();
          };
          sceneManager.eventEmitter.on(`activePageChange`, onChange);
          sceneManager.scenegraph.on(`pagesChange`, onChange);
          sceneManager.scenegraph.on(`nodeAdded`, onChange);
          sceneManager.scenegraph.on(`nodeRemoved`, onChange);
          sceneManager.scenegraph.on(`nodePropertyChange`, handlePropertyChange);
          return () => {
            sceneManager.eventEmitter.off(`activePageChange`, onChange);
            sceneManager.scenegraph.off(`pagesChange`, onChange);
            sceneManager.scenegraph.off(`nodeAdded`, onChange);
            sceneManager.scenegraph.off(`nodeRemoved`, onChange);
            sceneManager.scenegraph.off(`nodePropertyChange`, handlePropertyChange);
          };
        },
        [sceneManager],
      ),
      () => !(sceneManager?.activePage?.children.some((child) => !child.destroyed) ?? false),
    );
  if (!isEmpty) return null;
  let addElement = (kind) => {
      if (!sceneManager) return;
      let page = sceneManager.activePage;
      if (!page) return;
      let center = sceneManager.camera.toWorld(
          sceneManager.camera.screenWidth / 2,
          sceneManager.camera.screenHeight / 2,
        ),
        local = page.worldToLocal(center.x, center.y),
        type,
        options;
      switch (kind) {
        case `frame`:
          type = `frame`;
          options = {
            x: local.x - 320,
            y: local.y - 240,
            width: 640,
            height: 480,
            name: `Frame ${sceneManager.scenegraph.getNextFrameNumber(page)}`,
            fills: [
              {
                type: T6.Color,
                enabled: true,
                color: `#ffffff`,
              },
            ],
            clip: true,
            layoutMode: z6.None,
            horizontalSizing: B6.Fixed,
            verticalSizing: B6.Fixed,
          };
          break;
        case `rectangle`:
          type = `rectangle`;
          options = {
            x: local.x - 160,
            y: local.y - 100,
            width: 320,
            height: 200,
            fills: [
              {
                type: T6.Color,
                enabled: true,
                color: `#cccccc`,
              },
            ],
          };
          break;
        case `ellipse`:
          type = `ellipse`;
          options = {
            x: local.x - 100,
            y: local.y - 100,
            width: 200,
            height: 200,
            fills: [
              {
                type: T6.Color,
                enabled: true,
                color: `#cccccc`,
              },
            ],
          };
          break;
        case `text`:
          type = `text`;
          options = {
            x: local.x - 80,
            y: local.y - 18,
            textContent: `Text`,
            fontSize: 24,
            fills: [
              {
                type: T6.Color,
                enabled: true,
                color: `#000000`,
              },
            ],
          };
          break;
        default:
          return;
      }
      let block = sceneManager.scenegraph.beginUpdate();
      if (!block) return;
      let node = sceneManager.scenegraph.createAndInsertNode(
        block,
        void 0,
        type,
        lb(type, options),
        page,
      );
      if (!node) return;
      sceneManager.trackCreatedNodes([node], `tool`);
      sceneManager.scenegraph.commitBlock(block, {
        undo: true,
      });
      sceneManager.selectionManager.selectNode(node);
    },
    suggestions = [
      {
        kind: `frame`,
        icon: SquareDashedIcon,
        labelId: `canvas.empty.suggest.frame`,
        label: `Frame`,
      },
      {
        kind: `rectangle`,
        icon: SquareIcon,
        labelId: `canvas.empty.suggest.rectangle`,
        label: `Rectangle`,
      },
      {
        kind: `ellipse`,
        icon: CircleIcon,
        labelId: `canvas.empty.suggest.ellipse`,
        label: `Circle`,
      },
      {
        kind: `text`,
        icon: TypeIcon,
        labelId: `canvas.empty.suggest.text`,
        label: `Text`,
      },
    ];
  return (
    <div
      data-pencil-empty-canvas
      className="pointer-events-none select-none absolute inset-0 z-20 flex flex-col items-center justify-center gap-3 text-muted-foreground"
    >
      <SquareDashedIcon className="size-8 stroke-[1.5] opacity-60" aria-hidden="true" />
      <p className="text-sm font-medium">
        <FormattedMessage
          id="canvas.empty.title"
          defaultMessage="No design elements in this file"
        />
      </p>
      <p className="text-xs opacity-70">
        <FormattedMessage
          id="canvas.empty.subtitle"
          defaultMessage="Start with one of these suggestions:"
        />
      </p>
      <div className="pointer-events-auto flex flex-wrap items-center justify-center gap-2">
        {suggestions.map((item) => {
          let Icon = item.icon;
          return (
            <Button
              key={item.kind}
              type="button"
              variant="outline"
              size="sm"
              className="h-8 gap-1.5 bg-background px-3 text-xs text-foreground shadow-xs"
              onClick={() => addElement(item.kind)}
            >
              <Icon className="size-3.5" aria-hidden="true" />
              <FormattedMessage id={item.labelId} defaultMessage={item.label} />
            </Button>
          );
        })}
      </div>
    </div>
  );
}
function EditorLayout(props) {
  let supportsAgents = platform.isElectron || (platform.isBrowser && !props.isEmbed),
    [agentSettings] = React.useState(() =>
      supportsAgents ? new AgentSettingsManager(IpcSingleton.getIPC(), localStorage) : void 0,
    );
  React.useEffect(() => {
    if (__PEN_PREVIEW__ && agentSettings) {
      // The local host has no model catalog service.
      agentSettings.setAgentConfig({
        ...agentSettings.agentConfig,
        modelsLoading: false,
      });
    }
    return agentSettings?.start();
  }, [agentSettings]);
  return (
    <ConfigProvider>
      <LocaleProvider>
        <AppShell
          apiHostName={props.apiHostName}
          skipActivation={props.skipActivation}
          agentsSupported={supportsAgents}
          agentSettings={agentSettings}
        >
          <DocumentProvider initialState={props.initParams.documentState}>
            <AgentWorkspaceProvider initialWorkspace={props.initParams.agentWorkspace}>
              <EditorErrorBoundary>
                <EditorWorkspace {...props} />
              </EditorErrorBoundary>
            </AgentWorkspaceProvider>
          </DocumentProvider>
        </AppShell>
      </LocaleProvider>
    </ConfigProvider>
  );
}
var S$ = (arg1) => {
  if (!arg1 || typeof arg1 != `string`)
    return {
      r: 0,
      g: 0,
      b: 0,
      a: 1,
    };
  let value = arg1.startsWith(`#`) ? arg1.slice(1) : arg1;
  if (
    (value.length === 3 &&
      (value = value
        .split(``)
        .map((item) => item + item)
        .join(``)),
    value.length === 6)
  ) {
    let result = /^([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})$/i.exec(value);
    if (result)
      return {
        r: parseInt(result[1], 16),
        g: parseInt(result[2], 16),
        b: parseInt(result[3], 16),
        a: 1,
      };
  }
  if (value.length === 8) {
    let result = /^([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})$/i.exec(value);
    if (result)
      return {
        r: parseInt(result[1], 16),
        g: parseInt(result[2], 16),
        b: parseInt(result[3], 16),
        a: parseInt(result[4], 16) / 255,
      };
  }
  return {
    r: 0,
    g: 0,
    b: 0,
    a: 1,
  };
};
var Z3r = (arg1, value = false) => {
  let result = Math.round(arg1.r).toString(16).padStart(2, `0`),
    result2 = Math.round(arg1.g).toString(16).padStart(2, `0`),
    result3 = Math.round(arg1.b).toString(16).padStart(2, `0`);
  return value
    ? `#${result}${result2}${result3}${Math.round(arg1.a * 255)
        .toString(16)
        .padStart(2, `0`)}`
    : `#${result}${result2}${result3}`;
};
var Q3r = (arg1) =>
  `rgba(${Math.round(arg1.r)}, ${Math.round(arg1.g)}, ${Math.round(arg1.b)}, ${arg1.a})`;
var $3r = (arg1) => {
  let value = arg1.r / 255,
    value2 = arg1.g / 255,
    value3 = arg1.b / 255,
    result = Math.max(value, value2, value3),
    result2 = Math.min(value, value2, value3),
    number = 0,
    number2 = 0,
    value4 = result;
  if (result !== result2) {
    let value5 = result - result2;
    switch (((number2 = result === 0 ? 0 : value5 / result), result)) {
      case value:
        number = (value2 - value3) / value5 + (value2 < value3 ? 6 : 0);
        break;
      case value2:
        number = (value3 - value) / value5 + 2;
        break;
      case value3:
        number = (value - value2) / value5 + 4;
    }
    number /= 6;
  }
  return {
    h: Math.round(number * 360),
    s: Math.round(number2 * 100),
    b: Math.round(value4 * 100),
    a: arg1.a,
  };
};
var e6r = (arg1) => {
  let value = arg1.h / 60,
    value2 = arg1.s / 100,
    value3 = arg1.b / 100,
    value4 = (5 + value) % 6,
    value5 = (3 + value) % 6,
    value6 = (1 + value) % 6;
  return {
    r: Math.round((value3 - value3 * value2 * Math.max(0, Math.min(value4, 4 - value4, 1))) * 255),
    g: Math.round((value3 - value3 * value2 * Math.max(0, Math.min(value5, 4 - value5, 1))) * 255),
    b: Math.round((value3 - value3 * value2 * Math.max(0, Math.min(value6, 4 - value6, 1))) * 255),
    a: arg1.a,
  };
};
var t6r = (function (arg1) {
  arg1[(arg1.Rgba = 1)] = `Rgba`;
  arg1[(arg1.Hex = 2)] = `Hex`;
  arg1[(arg1.Css = 3)] = `Css`;
  arg1[(arg1.Hsl = 4)] = `Hsl`;
  arg1[(arg1.Hsb = 5)] = `Hsb`;
  return arg1;
})({});
var n6r = [
  {
    value: 1,
    label: `RGBA`,
  },
  {
    value: 2,
    label: `HEX`,
  },
  {
    value: 3,
    label: `CSS`,
  },
  {
    value: 4,
    label: `HSL`,
  },
];
var r6r = `linear-gradient(to right, #f00 0%, #ff0 17%, #0f0 33%, #0ff 50%, #00f 67%, #f0f 83%, #f00 100%)`;
var i6r = `linear-gradient(to top, #000, transparent), linear-gradient(to right, #fff, transparent)`;
function a6r() {
  let item = localStorage.getItem(`color-picker-format`);
  if (item) {
    let result = Number(item);
    if (Object.values(t6r).includes(result)) return result;
  }
  return 1;
}
function o6r(arg1) {
  localStorage.setItem(`color-picker-format`, arg1.toString());
}
export { $3r, EditorLayout, Q3r, S$, Z3r, a6r, e6r, i6r, n6r, o6r, r6r };
