import {
  $I,
  ArrowLeftIcon,
  Button,
  ChatPanel,
  ComponentBrowser,
  ComponentIcon,
  FilesPanel,
  FolderIcon,
  IIn,
  KCn,
  LayersIcon,
  LibrariesPanel,
  LibraryIcon,
  Maximize2Icon,
  MessageCircleIcon,
  MessagesCircleIcon,
  Nw,
  PageLayers,
  PagePanel,
  PagesPanel,
  PanelSection,
  PresentationIcon,
  PromptQueue,
  React,
  Tooltip,
  TriangleAlertIcon,
  UCn,
  cM,
  classNames,
  defineMessages,
  jsxRuntime,
  ok,
  pF,
  platform,
  sC,
  useIntl,
  useOptionalSceneManager,
  useSceneManager,
} from "../runtime.js";

function SidebarContent({
  item,
  offsetTop,
  height,
  slideNumber,
  observeVisibility,
  unobserveVisibility,
  onExclusiveSelect,
}) {
  let intl = useIntl(),
    itemData = item.getItemData(),
    sceneManager = useSceneManager(),
    [state, setState] = React.useState(itemData.thumbnail),
    ref = React.useRef(void 0),
    [src, setSrc] = React.useState(ref.current),
    ref2 = React.useRef(false),
    [state2, setState2] = React.useState(ref2.current),
    [state3, setState3] = React.useState();
  React.useEffect(() => {
    if (state)
      return (
        (ref.current = state && URL.createObjectURL(state.blob)),
        setSrc(ref.current),
        () => {
          ref.current &&= (URL.revokeObjectURL(ref.current), void 0);
        }
      );
  }, [state]);
  React.useEffect(() => {
    if (state3)
      return (
        observeVisibility(state3, (arg1) => {
          ref2.current = arg1;
          setState2(arg1);
        }),
        () => unobserveVisibility(state3)
      );
  }, [state3, observeVisibility, unobserveVisibility]);
  let callback = React.useCallback(() => {
      itemData.destroyed || itemData.getThumbnail().then(setState);
    }, [itemData]),
    memo = React.useMemo(
      () =>
        (0, pF.default)(callback, 1e3, {
          leading: true,
          trailing: true,
        }),
      [callback],
    );
  React.useEffect(() => () => memo.cancel(), [memo]);
  React.useEffect(() => {
    state2 && !state && callback();
  }, [state2, state, callback]);
  React.useEffect(() => {
    let handleAction = () => {
      ref2.current ? memo() : setState(void 0);
    };
    sceneManager.eventEmitter.on(`document-modified`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`document-modified`, handleAction);
    };
  }, [sceneManager, memo]);
  let value = itemData.properties.resolved.name ?? intl.formatMessage(Nw(itemData.type)),
    callback2 = React.useCallback(
      (arg1) => {
        arg1.getModifierState(`Control`) ||
          arg1.getModifierState(`Meta`) ||
          arg1.getModifierState(`Shift`) ||
          onExclusiveSelect(itemData);
        item.getProps().onClick(arg1);
      },
      [item, itemData, onExclusiveSelect],
    );
  return (
    <div
      {...item.getProps()}
      onClick={callback2}
      ref={(element) => {
        setState3(element);
        item.registerElement(element);
      }}
      className={classNames(
        `flex place-content-center absolute top-0 left-0 gap-1 p-1 rounded-[calc(var(--spacing)+0.375rem)] cursor-pointer focus:outline-none bg-background/30 w-full`,
        item.isSelected() ? `bg-blue-500/18` : `hover:bg-foreground/6`,
      )}
      style={{
        height: `${height}px`,
        transform: `translateY(${offsetTop}px)`,
      }}
    >
      <div className="absolute top-2 left-2 text-[13px] z-10 bg-background rounded-md px-1.5">
        {slideNumber}
      </div>
      <img
        className={classNames(
          `max-w-full h-full object-contain rounded-md transition-opacity duration-250`,
          !src && `opacity-0`,
        )}
        src={src}
        alt={value}
        draggable={false}
      />
    </div>
  );
}

var HJ = defineMessages({
  agent: {
    id: `sidebar.tabs.chat`,
    defaultMessage: `Chat`,
  },
  history: {
    id: `sidebar.tabs.history`,
    defaultMessage: `Chat history`,
    description: `Sidebar tab that lists past chats`,
  },
  layers: {
    id: `sidebar.tabs.layers`,
    defaultMessage: `Layers`,
  },
  slides: {
    id: `sidebar.tabs.slides`,
    defaultMessage: `Slides`,
  },
  components: {
    id: `sidebar.tabs.components`,
    defaultMessage: `Components`,
  },
  libraries: {
    id: `sidebar.tabs.libraries`,
    defaultMessage: `Libraries`,
  },
  files: {
    id: `sidebar.tabs.files`,
    defaultMessage: `Files`,
    description: `Sidebar tab that shows the workspace files`,
  },
});
function Zir(arg1) {
  for (let value of arg1.documents.values()) if (value.isBroken()) return true;
  return false;
}

var Qir = {
  min: 280,
  max: 700,
  default: 320,
};
function SidebarResizeHandle({ onResizingChange }) {
  let [value, value2] = cM(`sidebarWidth`),
    { getHandleProps, isResizing } = IIn(
      value,
      Qir,
      React.useCallback(
        (arg1) => {
          let result = document.querySelector(`[data-browser-view-panel]`),
            result2 = document.querySelector(`[data-left-sidebar]`);
          if (result && result2) {
            let value3 = result.getBoundingClientRect().left - result2.getBoundingClientRect().left;
            arg1 = Math.min(arg1, Math.max(Qir.min, value3));
          }
          value2(arg1);
        },
        [value2],
      ),
    );
  React.useEffect(() => {
    onResizingChange?.(isResizing);
  }, [isResizing, onResizingChange]);
  return (
    <div
      data-sidebar-resize-handle
      data-sidebar-resizing={isResizing || void 0}
      className="absolute bottom-2 right-0 w-2 translate-x-full cursor-ew-resize pointer-events-auto"
      style={{
        top: ok,
        bottom: `var(--sidebar-bottom-offset, 8px)`,
      }}
      {...getHandleProps()}
    />
  );
}

function Sidebar({
  isVisible = true,
  renderAgentInput,
  onAgentSubmit,
  selectedTab,
  chatRequest,
  showHistoryOnChatRequest = false,
  onSelectedTabChange,
  chatManager,
  showPromptQueue = false,
  agentsEnabled,
  billingEnabled,
  isPencilInferenceEnabled,
  maxParallelAgents,
  premiumImageModelsEnabled,
  onUpgrade,
  onRefreshPencilInference,
  onOpenAgentSettings,
  onOpenBrowserView,
  chatFullscreen = false,
  onToggleChatFullscreen,
}) {
  let intl = useIntl(),
    optionalSceneManager = useOptionalSceneManager(),
    [state, setState] = React.useState(
      optionalSceneManager && Zir(optionalSceneManager.documentManager),
    ),
    [isConversationListOpen, setIsConversationListOpen] = React.useState(showHistoryOnChatRequest),
    [state2, setState2] = React.useState(chatRequest);
  state2 !== chatRequest &&
    (setState2(chatRequest), setIsConversationListOpen(showHistoryOnChatRequest));
  let value = !!(chatManager && (agentsEnabled ?? platform.isElectron)),
    value2 = chatFullscreen && value,
    value3 = value2 ? `Agent` : !value && selectedTab === `Agent` ? `Layers` : selectedTab,
    value4 = value3 === `Agent` && isConversationListOpen ? `History` : value3,
    callback = React.useCallback(
      (arg1) => {
        arg1 === `History` || arg1 === `Agent`
          ? (setIsConversationListOpen(arg1 === `History`), onSelectedTabChange(`Agent`))
          : onSelectedTabChange(arg1);
      },
      [onSelectedTabChange],
    ),
    memo = React.useMemo(
      () =>
        onToggleChatFullscreen ? (
          <ChatFullscreenToggle fullscreen={value2} onClick={onToggleChatFullscreen} />
        ) : (
          void 0
        ),
      [value2, onToggleChatFullscreen],
    ),
    memo2 = React.useMemo(
      () =>
        onToggleChatFullscreen ? (
          <ChatFullscreenToggle fullscreen={value2} onClick={onToggleChatFullscreen} island />
        ) : (
          void 0
        ),
      [value2, onToggleChatFullscreen],
    );
  React.useEffect(() => {
    if (!optionalSceneManager) return;
    let handleAction = () => setState(Zir(optionalSceneManager.documentManager));
    optionalSceneManager.documentManager.addListener(handleAction);
    return () => optionalSceneManager.documentManager.removeListener(handleAction);
  }, [optionalSceneManager]);
  return (
    <div
      className={classNames(
        `@container text-card-foreground relative select-none shadow-none z-10 h-full rounded-none antialiased flex flex-col`,
      )}
      style={{
        width: value2 ? `100%` : `var(--sidebar-width)`,
      }}
    >
      <SidebarTabs
        value={value4}
        onValueChange={callback}
        hidden={value2}
        primaryTabs={
          value
            ? [
                {
                  value: `History`,
                  label: intl.formatMessage(HJ.history),
                  icon: <MessagesCircleIcon className="size-[15px]" />,
                  iconOnly: true,
                },
                {
                  value: `Agent`,
                  label: intl.formatMessage(HJ.agent),
                  icon: <MessageCircleIcon className="size-[15px]" />,
                  isLabelDefault: true,
                },
              ]
            : []
        }
        tabs={[
          {
            value: `Layers`,
            label: intl.formatMessage(HJ.layers),
            icon: <LayersIcon className="size-[15px]" />,
          },
          {
            value: `Slides`,
            label: intl.formatMessage(HJ.slides),
            icon: <PresentationIcon className="size-[15px]" />,
          },
          {
            value: `Components`,
            label: intl.formatMessage(HJ.components),
            icon: <ComponentIcon className="size-[15px]" />,
          },
          {
            value: `Libraries`,
            label: intl.formatMessage(HJ.libraries),
            icon: state ? (
              <TriangleAlertIcon className="size-[15px] text-red-500" />
            ) : (
              <LibraryIcon className="size-[15px]" />
            ),
          },
          {
            value: `Files`,
            label: intl.formatMessage(HJ.files),
            icon: <FolderIcon className="size-[15px]" />,
          },
        ]}
      />
      <div className="h-full flex flex-col flex-grow-1 overflow-hidden">
        {value && chatManager && (
          <div className={classNames(`flex min-h-0 flex-1 flex-col`, value3 !== `Agent` && `hidden`)}>
            <ChatPanel
              isVisible={value2 || (isVisible && value3 === `Agent`)}
              renderInput={renderAgentInput}
              onSubmit={onAgentSubmit}
              chatManager={chatManager}
              billingEnabled={billingEnabled}
              isPencilInferenceEnabled={isPencilInferenceEnabled}
              maxParallelAgents={maxParallelAgents}
              premiumImageModelsEnabled={premiumImageModelsEnabled}
              onUpgrade={onUpgrade}
              onRefreshPencilInference={onRefreshPencilInference}
              onOpenAgentSettings={onOpenAgentSettings}
              onOpenBrowserView={onOpenBrowserView}
              isConversationListOpen={isConversationListOpen}
              onConversationListOpenChange={setIsConversationListOpen}
              fullscreen={value2}
              fullscreenButton={memo}
              fullscreenIslandButton={memo2}
            />
          </div>
        )}
        {value3 !== `Agent` && optionalSceneManager && (
          <div className="flex min-h-0 flex-1 flex-col">
            {value3 === `Layers` ? (
              <jsxRuntime.Fragment>
                <PagesPanel placement={KCn.Sidebar} />
                <div className="flex min-h-0 flex-1 flex-col border-t border-zinc-200 dark:border-zinc-700/50">
                  <PanelSection kind={UCn.Section} title={intl.formatMessage(HJ.layers)} />
                  <div className="min-h-0 flex-1">
                    <PageLayers />
                  </div>
                </div>
              </jsxRuntime.Fragment>
            ) : value3 === `Files` ? (
              <FilesPanel />
            ) : (
              <jsxRuntime.Fragment>
                <PanelSection
                  kind={UCn.Panel}
                  title={intl.formatMessage(
                    value3 === `Slides`
                      ? HJ.slides
                      : value3 === `Components`
                        ? HJ.components
                        : HJ.libraries,
                  )}
                />
                <div className="min-h-0 flex-1">
                  {value3 === `Slides` ? (
                    <PagePanel />
                  ) : value3 === `Components` ? (
                    <ComponentBrowser />
                  ) : (
                    <LibrariesPanel />
                  )}
                </div>
              </jsxRuntime.Fragment>
            )}
          </div>
        )}
        {value && chatManager && showPromptQueue && <ChatSidebar chatManager={chatManager} />}
      </div>
    </div>
  );
}

function ChatSidebar({ chatManager }) {
  let { activeConversationId } = React.useSyncExternalStore(chatManager.subscribe, () =>
      chatManager.getSnapshot(),
    ),
    value = activeConversationId
      ? chatManager.conversations.get(activeConversationId)?.queuedMessages
      : void 0;
  return !activeConversationId || !value?.length ? null : (
    <div className="min-w-0 shrink-0 overflow-hidden px-2 pb-1">
      <PromptQueue
        chatManager={chatManager}
        conversationId={activeConversationId}
        messages={value}
        canSteer={chatManager.supportsSteering(activeConversationId)}
        key={activeConversationId}
      />
    </div>
  );
}

function ChatFullscreenToggle({ fullscreen, onClick, island }) {
  let intl = useIntl(),
    result = intl.formatMessage((fullscreen && sC.activeLabel?.label) || sC.label);
  if (fullscreen) {
    let result2 = intl.formatMessage({
      id: `sidebar.chatFullscreen.backToCanvas`,
      defaultMessage: `Back to canvas`,
      description: `Button that leaves full screen chat`,
    });
    return (
      <Tooltip side="bottom" shortcut={$I(sC)}>
        <button
          type="button"
          onClick={onClick}
          className={classNames(
            `flex items-center gap-1.5 whitespace-nowrap text-[12px] font-medium outline-none no-drag transition-colors hover:text-foreground dark:hover:text-white/85 focus-visible:ring-[3px] focus-visible:ring-ring/50`,
            island
              ? `rounded-md px-2 text-foreground/80`
              : `rounded-md px-2 text-foreground/50 dark:text-foreground/70`,
          )}
          style={{
            height: 36,
          }}
        >
          <ArrowLeftIcon className="size-4 shrink-0" />
          {result2}
        </button>
      </Tooltip>
    );
  }
  return (
    <Tooltip side="bottom" content={result} shortcut={$I(sC)}>
      <Button
        variant="outline"
        aria-label={result}
        onClick={onClick}
        className="size-[28px] p-0 no-drag border-zinc-300/80 text-muted-foreground hover:text-foreground dark:bg-transparent"
      >
        <Maximize2Icon className="size-[14px]" />
      </Button>
    </Tooltip>
  );
}

function SidebarTabs({ primaryTabs, tabs, value, onValueChange, hidden }) {
  let handleAction = (arg1, arg2) => {
    let value2 = value === arg1.value,
      value3 = arg2 && !arg1.iconOnly && (value2 || arg1.isLabelDefault === true),
      result = (
        <button
          type="button"
          aria-label={arg1.label}
          aria-pressed={value2}
          className={classNames(
            `tab group flex h-[29px] min-w-[29px] items-center rounded-md text-[13px] font-medium leading-none select-none shrink-0 outline-none focus-visible:ring-[3px] focus-visible:ring-ring/50`,
            arg2 && `primary`,
            value3 && `pinned`,
            arg1.iconOnly && `icon-only`,
            value2
              ? `selected text-foreground bg-black/5 dark:bg-white/10`
              : `text-muted-foreground hover:text-foreground hover:bg-black/5 dark:hover:bg-white/10`,
          )}
          onClick={() => onValueChange(arg1.value)}
          key={arg1.value}
        >
          {arg1.icon}
          {!arg1.iconOnly && <span className="tab-label whitespace-nowrap">{arg1.label}</span>}
        </button>
      );
    return value3 ? (
      result
    ) : (
      <Tooltip side="bottom" content={arg1.label} key={arg1.value}>
        {result}
      </Tooltip>
    );
  };
  return (
    <jsxRuntime.Fragment>
      <style>{`
        .tab {
          padding-left: 7px;
          padding-right: 7px;
          transition: background-color 150ms, color 150ms, padding 150ms, gap 150ms;
        }
        .tab.primary {
          padding-left: 8px;
          padding-right: 8px;
        }
        .tab-label {
          display: block;
          overflow: hidden;
          opacity: 0;
          width: 0;
          line-height: 16px;
          transition: opacity 150ms, width 150ms;
        }
        @container (min-width: 280px) {
          .tab.primary.pinned:not(.icon-only) {
            gap: 6px;
          }
          .tab.primary.pinned .tab-label {
            opacity: 1;
            width: calc-size(auto, size);
          }
        }
        @container (min-width: 340px) {
          .tab.primary:not(.icon-only) {
            gap: 6px;
          }
          .tab.primary .tab-label {
            opacity: 1;
            width: calc-size(auto, size);
          }
        }
        @container (max-width: 239px) {
          .sidebar-tab-switcher {
            gap: 2px;
            padding-left: 6px;
            padding-right: 6px;
          }
          .sidebar-tab-switcher .tab {
            min-width: 25px;
            padding-left: 5px;
            padding-right: 5px;
          }
        }
      `}</style>
      <div
        className={classNames(
          `sidebar-tab-switcher flex flex-row items-center gap-1 px-3 pt-3 pb-0.5`,
          hidden && `hidden`,
        )}
      >
        <div className="flex items-center gap-px">
          {primaryTabs.map((item) => handleAction(item, true))}
        </div>
        <div className="flex-1" />
        <div className="flex items-center gap-px">{tabs.map((item) => handleAction(item, false))}</div>
      </div>
    </jsxRuntime.Fragment>
  );
}

export { Sidebar, SidebarContent, SidebarResizeHandle };
