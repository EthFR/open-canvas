import { useCanvasPrompt } from "./canvas-composer.jsx";
import {
  AgentActivityIcon,
  AgentEntry,
  AgentEntryAnimation,
  Alr,
  ArrowUpIcon,
  ChatComposer,
  CheckIcon,
  ChevronDownIcon,
  ChevronUpIcon,
  Clr,
  Cn,
  Cxn,
  Dlr,
  EllipsisIcon,
  Elr,
  EyeOffIcon,
  FE,
  FormattedMessage,
  GlobeIcon,
  IpcSingleton,
  LayoutGridIcon,
  LoaderCircleIcon,
  MenuCheckboxIndicator,
  MenuCheckboxItem,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  MenuSeparator,
  MenuTrigger,
  MessageContent,
  MessageSquareIcon,
  MinusIcon,
  Olr,
  PlusIcon,
  PromptGroup,
  PromptHistory,
  PromptLink,
  PromptQueue,
  RX,
  React,
  SaveLocationPicker,
  Slr,
  SquareDashedMousePointerIcon,
  Streamdown,
  Tlr,
  Tn,
  Tooltip,
  Ucr,
  VS,
  WorkspacePicker,
  WrenchIcon,
  _lr,
  blr,
  cM,
  cir,
  classNames,
  fF,
  glr,
  hlr,
  hmn,
  ik,
  jL,
  jsxRuntime,
  kJ,
  klr,
  kn,
  mF,
  mlr,
  nin,
  pgn,
  platform,
  plr,
  sir,
  t6,
  useAnalytics,
  useDocumentState,
  useIntl,
  useOptionalSceneManager,
  vH,
  vlr,
  wlr,
  wnr,
  wxn,
  xlr,
  ylr,
  z,
  zX,
} from "../runtime.js";

function FloatingComposer({
  chatManager,
  inputProps,
  inputRef,
  sidebarVisible = false,
  chatVisible = false,
  fullscreen = false,
  entry = false,
  onEntryChange,
  onContinueToCanvas,
  continuingToCanvas = false,
  canvasLocation,
  onCanvasLocationChange,
  onOpenSideBrowser,
  onOpenDroppedPenFile,
  agentPanelRequest = 0,
  onHeightChange,
  onDockedChange,
  boundsRef,
  geometryStore,
  isWelcomeDocument,
  position = `default`,
  onActivateAgent,
}) {
  let optionalSceneManager = useOptionalSceneManager(),
    documentState = useDocumentState(),
    { folder, key } = mF(),
    result = nin(key),
    intl = useIntl(),
    analytics = useAnalytics(),
    ref = React.useRef(null),
    value = inputRef ?? ref,
    ref2 = React.useRef(void 0),
    ref3 = React.useRef(agentPanelRequest),
    ref4 = React.useRef(sidebarVisible),
    ref5 = React.useRef(void 0),
    ref6 = React.useRef(null),
    ref7 = React.useRef(null),
    ref8 = React.useRef(null),
    ref9 = React.useRef(null),
    ref10 = React.useRef(null),
    ref11 = React.useRef(void 0),
    iPC = IpcSingleton.getIPC(),
    value2 = platform.isElectron || (platform.isBrowser && !!chatManager),
    value3 = value2 || platform.canSendToExternalIDEChat,
    syncExternalStore = React.useSyncExternalStore(
      React.useCallback((arg1) => chatManager?.subscribe(arg1) ?? (() => {}), [chatManager]),
      () => chatManager?.getSnapshot(),
    ),
    value4 = syncExternalStore?.conversations ?? [],
    value5 = syncExternalStore?.historyConversations ?? [],
    activeConversationId = syncExternalStore?.activeConversationId,
    value6 = activeConversationId ? chatManager?.conversations.get(activeConversationId) : void 0,
    memo = React.useMemo(
      () =>
        value6
          ? value6.isRunning
            ? true
            : value4.some((item) => item.parentConversationId === activeConversationId && item.isRunning)
          : false,
      [value6, value4, activeConversationId],
    ),
    callback = React.useCallback(() => {
      if (chatManager) {
        let value38 = activeConversationId ? wxn(activeConversationId) : void 0,
          value39 = value.current?.getValue() ?? value38?.text ?? ``;
        chatManager.createConversation();
        let activeConversationId3 = chatManager.getSnapshot().activeConversationId;
        activeConversationId3 &&
          (value39 || value38?.files.length) &&
          Cxn(activeConversationId3, value39, value38?.files ?? []);
      }
      platform.isMobileOS ||
        requestAnimationFrame(() => {
          value.current?.focus();
          ref6.current?.focus();
        });
    }, [chatManager, activeConversationId, value]),
    callback2 = React.useCallback(() => {
      let value38 = ref6.current;
      if (!value38) return;
      let result10 = value38.value.trim();
      result10 &&
        (analytics.capture(`handlePromptSubmit`),
        iPC.notify(`submit-prompt`, {
          prompt: result10,
          model: void 0,
          files: void 0,
        }),
        (value38.value = ``),
        setState7(false));
    }, [iPC, analytics]),
    [state, setState] = React.useState(plr() || (platform.isBrowser && fF.isEnabled())),
    ref12 = React.useRef(state),
    ref13 = React.useRef(false);
  React.useLayoutEffect(() => {
    ref12.current && !state && !ref13.current && (value.current?.focus(), ref6.current?.focus());
    ref13.current = false;
    ref12.current = state;
  }, [state, value]);
  let [state2, setState2] = React.useState(false),
    [state3, setState3] = React.useState(false),
    [state4, setState4] = React.useState(false),
    [state5, setState5] = React.useState(false),
    [defaultWidth] = React.useState(Olr),
    [value7] = cM(`animationsAndEffectsEnabled`),
    [value8, value9] = cM(`hideAgentTopBar`),
    value10 = Alr(fullscreen, 600) && value7,
    value11 = fullscreen && entry;
  React.useLayoutEffect(() => {
    if (value11 && onEntryChange) return (onEntryChange(true), () => onEntryChange(false));
  }, [value11, onEntryChange]);
  let result2 = wnr(),
    value12 = value11 && inputProps != null && result2,
    value13 = Alr(value11, 600) && value7 && !value11,
    [state6, setState6] = React.useState(0),
    value14 = value11 && !state && inputProps != null;
  React.useEffect(() => {
    if (value14) return pgn((arg1) => value.current?.attachFiles(arg1), onOpenDroppedPenFile);
  }, [value14, value, onOpenDroppedPenFile]);
  let value15 = Alr(sidebarVisible, Slr) && value7 && !fullscreen,
    [state7, setState7] = React.useState(false),
    [state8, setState8] = React.useState({
      left: false,
      right: false,
    }),
    value16 = sidebarVisible || fullscreen,
    value17 = value16 || ref5.current !== void 0,
    result3 = hmn({
      isWelcomeDocument,
      position,
    }),
    callback3 = React.useCallback((arg1) => {
      mlr(arg1);
      setState(arg1);
    }, []);
  React.useEffect(() => {
    let handleAction = (arg1) => {
      (arg1 === VS.NewAgent || arg1 === VS.ShowAgentChat) &&
        (callback3(false),
        platform.isMobileOS ||
          requestAnimationFrame(() => {
            value.current?.focus();
            ref6.current?.focus();
          }));
    };
    optionalSceneManager?.eventEmitter.on(`uiCommand`, handleAction);
    return () => {
      optionalSceneManager?.eventEmitter.off(`uiCommand`, handleAction);
    };
  }, [callback3, value, optionalSceneManager]);
  let callback4 = React.useCallback(
      (arg1, arg2) => {
        let value38 = arg1 === `bottom-center` || arg1 === `top-center`;
        return state
          ? Elr
          : arg1 === `bottom-left` && value17
            ? {
                width: `var(--sidebar-width)`,
                height: `auto`,
                left: 8,
                bottom: 8,
                transform: `none`,
              }
            : {
                "--spotlight-width": value38
                  ? `min(${arg2}px, max(0px, 100% - var(--left-panel-width) - 32px))`
                  : `min(${arg2}px, 100% - 32px)`,
                width: `var(--spotlight-width)`,
                height: `auto`,
                transform: `none`,
                ...(value38 && {
                  left: `clamp(calc(var(--left-panel-width) + 16px), calc((100% - var(--spotlight-width)) / 2), calc(100% - var(--spotlight-width) - 16px))`,
                }),
              };
      },
      [state, value17],
    ),
    { panelRef, panelWidth, positionStyle, corner, targetCorner, resizeHandleProps, moveToCorner } = Ucr(
      {
        defaultWidth,
        minWidth: RX.min,
        maxWidth: RX.max,
        defaultCorner: position === "default" ? `bottom-center` : position,
        manageDimensions: true,
        resizeAxes: `width`,
        boundsRef,
        getCornerStyle: callback4,
        leftOffset: 2,
        toolbarWidth: hlr,
        bottomOffset: 2 + (!(value16 && value17) && result3 ? 42 : 0),
      },
    );
  const promptAnchor = useCanvasPrompt(optionalSceneManager, panelRef, value, inputProps?.activeConversationId, fullscreen);
  React.useLayoutEffect(() => {
    if (!value16) {
      ref2.current = void 0;
      ref4.current = false;
      let value41 = ref5.current;
      value41 &&
        ((ref5.current = void 0),
        moveToCorner(value41, {
          animate: false,
        }));
      return;
    }
    if (ref2.current === agentPanelRequest) return;
    let value38 = targetCorner ?? corner,
      value39 = value38 === `bottom-center` || value38 === `top-center`;
    if ((callback3(false), state)) return;
    ref2.current = agentPanelRequest;
    value39 && (ref5.current = value38);
    let value40 = ref4.current;
    moveToCorner(`bottom-left`, {
      animate: false,
    });
    ref4.current = false;
    ref3.current !== agentPanelRequest &&
      ((ref3.current = agentPanelRequest), !value40 && !platform.isMobileOS && value.current?.focus());
  }, [value16, agentPanelRequest, state, moveToCorner, callback3, value, corner, targetCorner]);
  let value18 = targetCorner ?? corner,
    value19 = value18 === `bottom-center` || value18 === `top-center`,
    value20 = value16 && value17 && value18 === `bottom-left`;
  React.useLayoutEffect(() => {
    let value38 = panelRef.current;
    if (!value38) return;
    let handleAction = () => {
      let { width, height } = value38.getBoundingClientRect();
      setState5(width < 360);
      setState6(height);
      value20 && onHeightChange?.(height);
    };
    handleAction();
    let value39 = new ResizeObserver(handleAction);
    value39.observe(value38);
    return () => value39.disconnect();
  }, [panelRef, onHeightChange, value20]);
  React.useEffect(() => {
    try {
      localStorage.setItem(Dlr, String(panelWidth));
    } catch {}
  }, [panelWidth]);
  React.useLayoutEffect(() => {
    fullscreen && callback3(false);
  }, [fullscreen, callback3]);
  React.useEffect(() => {
    fullscreen && !platform.isMobileOS && value.current?.focus();
  }, [fullscreen, value]);
  let activeConversationId2 = inputProps?.activeConversationId;
  React.useEffect(() => {
    if (!value11 || platform.isMobileOS || activeConversationId2 == null) return;
    let result10 = requestAnimationFrame(() => value.current?.focus());
    return () => cancelAnimationFrame(result10);
  }, [value11, activeConversationId2, value]);
  React.useEffect(() => {
    onDockedChange?.(value20);
  }, [value20, onDockedChange]);
  let callback5 = React.useCallback(() => {
      activeConversationId &&
        chatManager &&
        (chatManager.showConversation(activeConversationId), onActivateAgent());
    }, [chatManager, activeConversationId, onActivateAgent]),
    [state9, setState9] = React.useState(value6);
  state9 !== value6 && value6?.history.state !== FE.Unloaded && setState9(value6);
  let id2 = state9?.id,
    result4 = Llr(state9?.messages ?? []),
    message = result4.message,
    value21 = result4.needsAttention ? `${id2}:${message?.id}:${message?.agentError ?? ``}` : void 0,
    ref14 = React.useRef(new Set());
  React.useEffect(() => {
    !value21 ||
      value16 ||
      state2 ||
      ref14.current.has(value21) ||
      (ref14.current.add(value21),
      state && ((ref13.current = true), callback3(false)),
      setState3(false),
      setState4(false));
  }, [value21, value16, state2, state, callback3]);
  let value22 = !(!state9?.isRunning || result4.latestIsUser || result4.needsAttention),
    value23 = !!(value22 || (message && (message.text || result4.needsAttention))) && !value16,
    value24 = !state3 && value23 && !state4,
    result5 = intl.formatMessage(value24 ? zX.collapseMessage : zX.expandMessage),
    result6 = jL(value24, value24 || !value7 ? 0 : xlr),
    value25 = value24 || result6,
    value26 =
      value23 && (message || value22) ? (
        <AgentSpotlight
          text={Ilr(message?.text ?? ``)}
          toolCount={value22 ? 0 : result4.toolCount}
          isUserMessage={!value22 && message?.role === `user`}
          onOpen={callback5}
          key={`${id2}:${value22 ? `progress` : message?.id}`}
        >
          {value22 && chatManager && id2 ? (
            <AgentActivityIcon chatManager={chatManager} id={id2} />
          ) : (
            (result4.needsAttention || message?.role === `user`) &&
            message &&
            chatManager &&
            id2 && <SpotlightMessage chatManager={chatManager} conversationId={id2} message={message} />
          )}
        </AgentSpotlight>
      ) : (
        void 0
      ),
    ref15 = React.useRef(value26);
  value26 ? (ref15.current = value26) : value25 || (ref15.current = void 0);
  React.useLayoutEffect(() => {
    let value38 = ref9.current,
      value39 = ref10.current;
    if (!value38 || !value39) return;
    if (!value24 || !value25) {
      value38.style.height = `0px`;
      return;
    }
    let handleAction = () => {
      value38.style.height = `${value39.getBoundingClientRect().height}px`;
    };
    handleAction();
    let value40 = new ResizeObserver(handleAction);
    value40.observe(value39);
    return () => value40.disconnect();
  }, [value24, value25]);
  let value27 = !value20 && value2 && (!value8 || (!state3 && (state2 || value24)));
  React.useEffect(() => {
    let value38 = panelRef.current;
    if (!value38 || !value27) return;
    let handleAction = (arg1) => {
      arg1 === ref11.current ||
        arg1.composedPath().includes(value38) ||
        (setState3(true), setState2(false));
    };
    value38.ownerDocument.addEventListener(`pointerdown`, handleAction);
    return () => {
      value38.ownerDocument.removeEventListener(`pointerdown`, handleAction);
    };
  }, [panelRef, value27]);
  let result7 = jL(value27, value7 ? blr : 0),
    value28 = value6?.queuedMessages ?? [],
    value29 = value28.length > 0,
    value30 = value20 && !fullscreen,
    memo2 = React.useMemo(() => {
      let result10 = value5.filter((item) => result == null || result.has(item.id)).slice(0, vlr);
      value6 &&
        !result10.includes(value6) &&
        ((result10.length = Math.min(result10.length, 6)), result10.push(value6));
      return result10;
    }, [value5, value6, result]);
  React.useLayoutEffect(() => {
    let value38 = ref7.current,
      value39 = ref8.current;
    if (!value27 || state || !value38 || !value39) return;
    let handleAction = () => {
        let value41 = value38.scrollLeft > 0.5,
          value42 = value38.scrollWidth - value38.clientWidth - value38.scrollLeft > 0.5;
        setState8((arg1) =>
          arg1.left === value41 && arg1.right === value42
            ? arg1
            : {
                left: value41,
                right: value42,
              },
        );
      },
      handleAction2 = (arg1) => {
        Math.abs(arg1.deltaY) <= Math.abs(arg1.deltaX) ||
          value38.scrollWidth <= value38.clientWidth ||
          (arg1.preventDefault(), (value38.scrollLeft += arg1.deltaY));
      };
    handleAction();
    value38.addEventListener(`scroll`, handleAction, {
      passive: true,
    });
    value38.addEventListener(`wheel`, handleAction2, {
      passive: false,
    });
    let value40 = new ResizeObserver(handleAction);
    value40.observe(value38);
    value40.observe(value39);
    return () => {
      value38.removeEventListener(`scroll`, handleAction);
      value38.removeEventListener(`wheel`, handleAction2);
      value40.disconnect();
    };
  }, [value27, state]);
  let ref16 = React.useRef(false);
  React.useLayoutEffect(() => {
    !value27 || state || !activeConversationId
      ? (ref16.current = false)
      : (ref8.current
          ?.querySelector(`[data-conversation-id="${CSS.escape(activeConversationId)}"]`)
          ?.scrollIntoView({
            block: `nearest`,
            inline: `nearest`,
            behavior: ref16.current && value7 ? `smooth` : `instant`,
          }),
        (ref16.current = true));
  }, [activeConversationId, state, value27, value7]);
  let value31 = !state && (fullscreen || value18 === `bottom-center`);
  React.useLayoutEffect(() => {
    let value38 = panelRef.current,
      parentElement = value38?.parentElement;
    if (!value38 || !parentElement || !value31) return;
    let handleAction = () => {
      geometryStore.set({
        clearance:
          parentElement.getBoundingClientRect().bottom - value38.getBoundingClientRect().top + 8,
      });
    };
    handleAction();
    let value39 = new ResizeObserver(handleAction);
    value39.observe(value38);
    value39.observe(parentElement);
    let value40 = new MutationObserver(handleAction);
    value40.observe(value38, {
      attributes: true,
      attributeFilter: [`style`],
    });
    return () => {
      value39.disconnect();
      value40.disconnect();
      geometryStore.set(void 0);
    };
  }, [panelRef, geometryStore, value31]);
  let result8 = intl.formatMessage(vH.createPlaceholder),
    value32 = inputProps?.placeholder ?? result8,
    value33 =
      state5 && value32 === result8
        ? intl.formatMessage({
            id: `agent.spotlight.shortPlaceholder`,
            defaultMessage: `Create, plan or research...`,
          })
        : value32,
    value34 = value12 ? 68 : 0,
    value35 = platform.isElectron && documentState == null,
    value36 = value35 ? 64 : 38,
    value37 = (value34 + _lr - glr - value36 - state6 - ik) / 2,
    result9 = (
      <div
        ref={panelRef}
        data-agent-spotlight
        style={
          state
            ? Elr
            : {
                ...(fullscreen ? wlr : positionStyle),
                ...(value11 && {
                  ...Tlr,
                  bottom: `calc(50% + ${value37}px - clamp(74px, 16vh, 112px) / 2)`,
                }),
                ...((value10 || value13) && Clr),
                ...promptAnchor,
              }
        }
        className={classNames(
          `absolute z-40 pointer-events-auto`,
          !state &&
            (value10 || value13 || value15) &&
            `transition-[left,width,bottom] duration-150 ease-out motion-reduce:transition-none`,
        )}
      >
        {value11 && (
          <div
            className="pointer-events-none absolute inset-x-0 bottom-full flex flex-col items-center gap-[34px] text-center"
            style={{
              paddingBottom: value36,
            }}
          >
            <AgentEntryAnimation animationsEnabled={value7} />
            <h1 className="max-w-[526px] font-display text-[28px] leading-[1.15] font-normal text-balance text-foreground">
              <FormattedMessage id="agent.entry.title" defaultMessage="design. build. create." />
            </h1>
            {value35 && (
              <div className="absolute inset-x-0 bottom-4 flex items-center justify-center gap-3 px-3">
                {canvasLocation !== void 0 && onCanvasLocationChange && (
                  <SaveLocationPicker location={canvasLocation} onChange={onCanvasLocationChange} />
                )}
                <div className="flex min-w-0 items-center gap-1 text-[13px] font-medium text-muted-foreground">
                  <WorkspacePicker />
                </div>
              </div>
            )}
          </div>
        )}
        {chatManager && !(value24 && !state) && (
          <AgentEntry
            chatManager={chatManager}
            chatVisible={chatVisible}
            onOpenChat={onActivateAgent}
            className={state ? Nlr : fullscreen ? Flr : value20 ? Plr : Mlr}
          />
        )}
        {value2 && state && (
          <button
            type="button"
            onClick={() => callback3(false)}
            aria-label={intl.formatMessage({
              id: `agent.spotlight.expand`,
              defaultMessage: `Expand chat`,
            })}
            className="outline-none focus-visible:ring-2 focus-visible:ring-ring w-9 h-9 flex items-center justify-center rounded-full bg-island border border-zinc-200 dark:border-zinc-700 shadow-xl text-foreground/60 hover:text-foreground/90 transition-colors"
          >
            {memo ? (
              <LoaderCircleIcon className="w-4 h-4 animate-spin" />
            ) : (
              <MessageSquareIcon className="w-4 h-4" />
            )}
          </button>
        )}
        <div
          className={classNames(
            `group flex flex-col rounded-3xl`,
            (!value20 || value11) && `border p-[3px]`,
            value7 &&
              !value20 &&
              `transition-[background-color,border-color,box-shadow] duration-100 ease-out motion-reduce:transition-none`,
            value27
              ? `border-border dark:border-input/50 bg-canvas-bg shadow-[0_4px_16px_#0000000d]`
              : `border-transparent`,
            state && `hidden`,
          )}
          onPointerDownCapture={(event) => {
            ref11.current = event.nativeEvent;
            setState3(false);
          }}
          onFocusCapture={(event) => {
            setState3(false);
            setState2(!event.target.closest(`[data-agent-spotlight-message]`));
          }}
          onBlurCapture={(event) => {
            event.currentTarget.contains(event.relatedTarget) || setState2(false);
          }}
          onMouseMove={value20 ? void 0 : resizeHandleProps.onMouseMove}
          onMouseDown={value20 ? void 0 : resizeHandleProps.onMouseDown}
          onMouseLeave={resizeHandleProps.onMouseLeave}
        >
          {value2 && !value20 && (
            <div
              data-agent-spotlight-header
              inert={!value27}
              aria-hidden={!value27}
              className={classNames(
                !(value27 || result7) && `hidden`,
                value27 ? `opacity-100 starting:opacity-0` : `opacity-0`,
                value7 && `transition-opacity duration-100 ease-out motion-reduce:transition-none`,
              )}
            >
              <div className="min-h-0 overflow-hidden">
                <div className="flex min-w-0 items-center gap-3 py-1 pl-[9px] pr-3">
                  <Tooltip content={result5}>
                    <button
                      type="button"
                      disabled={!value23}
                      aria-expanded={value24}
                      aria-controls="agent-spotlight-message"
                      aria-label={result5}
                      onMouseDown={(event) => event.preventDefault()}
                      onClick={() => setState4((arg1) => !arg1)}
                      className="-mr-2 flex size-5 shrink-0 items-center justify-center rounded text-muted-foreground outline-none enabled:hover:bg-foreground/5 focus-visible:ring-2 focus-visible:ring-ring disabled:opacity-40"
                    >
                      {value24 ? (
                        <ChevronDownIcon className="size-3" />
                      ) : (
                        <ChevronUpIcon className="size-3" />
                      )}
                    </button>
                  </Tooltip>
                  <div
                    ref={ref7}
                    data-agent-conversation-scroll
                    className={classNames(
                      `scrollbar-hidden min-w-0 flex-1 overflow-x-auto overscroll-x-contain`,
                      state8.left && state8.right && `scroll-fade-x`,
                      state8.left && !state8.right && `scroll-fade-left`,
                      !state8.left && state8.right && `scroll-fade-right`,
                    )}
                  >
                    <div ref={ref8} className="flex w-max items-center gap-3">
                      {memo2.map((item) => {
                        let value38 = item.id === activeConversationId,
                          value39 = item.title || intl.formatMessage(zX.newAgent);
                        return (
                          <Tooltip content={value39} key={item.id}>
                            <button
                              type="button"
                              aria-pressed={value38}
                              data-conversation-id={item.id}
                              onMouseDown={(event) => event.preventDefault()}
                              onClick={() => {
                                value38
                                  ? callback5()
                                  : (chatManager?.showConversation(item.id),
                                    platform.isMobileOS || value.current?.focus());
                              }}
                              className={classNames(
                                `flex h-5 max-w-40 shrink-0 items-center gap-1.5 rounded-md px-1 text-[11px] outline-none transition-colors hover:bg-foreground/5 focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-ring`,
                                value38 ? `text-foreground` : `text-muted-foreground`,
                              )}
                            >
                              <span
                                className={classNames(
                                  `size-[7px] shrink-0 rounded-full`,
                                  !value38 && `opacity-60`,
                                )}
                                style={{
                                  backgroundColor: t6([...item.profile.color, 1]),
                                }}
                              />
                              <span className="grid min-w-0">
                                <span
                                  aria-hidden
                                  className="invisible col-start-1 row-start-1 truncate font-medium"
                                >
                                  {value39}
                                </span>
                                <span
                                  className={classNames(
                                    `col-start-1 row-start-1 truncate`,
                                    value38 && `font-medium`,
                                  )}
                                >
                                  {value39}
                                </span>
                              </span>
                              {item.isRunning && (
                                <LoaderCircleIcon className="size-3 shrink-0 animate-spin" />
                              )}
                            </button>
                          </Tooltip>
                        );
                      })}
                      {!chatManager && (
                        <span className="px-1 text-[11px] text-muted-foreground">
                          <FormattedMessage
                            id="agent.spotlight.cursorAgent"
                            defaultMessage="Cursor Agent"
                          />
                        </span>
                      )}
                    </div>
                  </div>
                  <div className="flex shrink-0 items-center gap-2">
                    {chatManager && (
                      <button
                        type="button"
                        onMouseDown={(event) => event.preventDefault()}
                        onClick={callback}
                        aria-label={intl.formatMessage(zX.newAgent)}
                        className="flex h-5 items-center gap-1 rounded-md px-1 text-[11px] font-medium text-muted-foreground outline-none hover:bg-foreground/5 hover:text-foreground focus-visible:ring-2 focus-visible:ring-ring"
                      >
                        <PlusIcon className="size-3" />
                        <FormattedMessage {...zX.newChat} />
                      </button>
                    )}
                    <MenuRoot>
                      <MenuTrigger
                        aria-label={intl.formatMessage(zX.menu)}
                        onMouseDown={(event) => event.preventDefault()}
                        className="flex size-5 items-center justify-center rounded-md text-muted-foreground outline-none hover:bg-foreground/5 data-[popup-open]:bg-foreground/5 focus-visible:ring-2 focus-visible:ring-ring"
                      >
                        <EllipsisIcon className="size-3" />
                      </MenuTrigger>
                      <MenuPortal>
                        <MenuPositioner
                          side="top"
                          align="end"
                          sideOffset={6}
                          className="z-250 outline-none"
                        >
                          <MenuPopup
                            finalFocus={(arg1) => arg1 === `keyboard`}
                            className="min-w-40 rounded-md bg-popover p-1 text-popover-foreground shadow-lg ring-1 ring-black/5 outline-none dark:ring-white/10"
                          >
                            {chatManager && (
                              <MenuItem
                                onClick={() =>
                                  onActivateAgent({
                                    showHistory: true,
                                  })
                                }
                                className={klr}
                              >
                                <LayoutGridIcon className="size-3" />
                                <FormattedMessage {...zX.allChats} />
                              </MenuItem>
                            )}
                            <MenuItem onClick={() => callback3(true)} className={klr}>
                              <MinusIcon className="size-3" />
                              <FormattedMessage {...zX.minimize} />
                            </MenuItem>
                            <MenuSeparator className="mx-2 my-1 h-px bg-border dark:bg-foreground/10" />
                            <MenuCheckboxItem
                              checked={value8}
                              onCheckedChange={(event) => value9(event)}
                              className={klr}
                            >
                              <EyeOffIcon className="size-3" />
                              <FormattedMessage {...zX.hideAgentTopBar} />
                              <MenuCheckboxIndicator
                                keepMounted
                                className="ml-auto flex size-3 items-center justify-center data-[unchecked]:invisible"
                              >
                                <CheckIcon className="size-3" />
                              </MenuCheckboxIndicator>
                            </MenuCheckboxItem>
                          </MenuPopup>
                        </MenuPositioner>
                      </MenuPortal>
                    </MenuRoot>
                  </div>
                </div>
              </div>
            </div>
          )}
          <div
            ref={ref9}
            data-agent-message-drawer
            inert={!value24}
            aria-hidden={!value24}
            className={classNames(
              `h-0 shrink-0 overflow-hidden`,
              value7 &&
                !value16 &&
                `transition-[height] duration-180 ease-out motion-reduce:transition-none`,
            )}
          >
            <div ref={ref10} className="flow-root">
              {value25 && (value26 || ref15.current)}
            </div>
          </div>
          {chatManager && activeConversationId && value29 && !value30 && (
            <div className="min-w-0 overflow-hidden px-2 pb-1">
              <PromptQueue
                chatManager={chatManager}
                conversationId={activeConversationId}
                messages={value28}
                layout={value19 ? `inline` : `list`}
                canSteer={chatManager.supportsSteering(activeConversationId)}
                key={activeConversationId}
              />
            </div>
          )}
          {value3 && (
            <div
              className={classNames(
                `relative flex flex-col justify-center border border-border bg-island py-[7px] pl-2 pr-2.5 antialiased dark:border-input/50`,
                `z-10`,
                value11
                  ? `rounded-[22px] p-3 shadow-[0_4px_16px_#00000008]`
                  : `min-h-11 has-[[data-multiline]]:min-h-10 rounded-full has-[[data-multiline]]:rounded-[20px]`,
              )}
            >
              {inputProps ? (
                jsxRuntime.jsx(
                  ChatComposer,
                  {
                    ...inputProps,
                    placeholder: value33,
                    ref: value,
                    variant: `compact`,
                    forceMultiline: value20 || value11,
                    inputSize: value11 ? `large` : `default`,
                    gitWorkspaceKey:
                      platform.isElectron && fullscreen
                        ? `${folder ?? ``}\n${documentState?.fileURI ?? ``}`
                        : void 0,
                  },
                  inputProps.activeConversationId,
                )
              ) : (
                <div className="flex items-center gap-2">
                  <textarea
                    ref={ref6}
                    rows={1}
                    className="font-chat block field-sizing-content min-w-0 max-h-32 flex-1 resize-none border-none bg-transparent py-0 pl-0.5 pr-0.5 text-[13px] leading-[1.35] text-foreground placeholder:text-foreground/50 outline-none focus:outline-none"
                    placeholder={value33}
                    onChange={(event) => {
                      setState7(event.target.value.trim().length > 0);
                    }}
                    onKeyDown={(event) => {
                      event.nativeEvent.isComposing ||
                        (event.key === `Enter` &&
                          !event.shiftKey &&
                          (event.preventDefault(), callback2()),
                        event.key === `Escape` && ref6.current?.blur());
                    }}
                  />
                  <button
                    type="button"
                    onClick={callback2}
                    disabled={!state7}
                    className={classNames(
                      `flex h-5 w-5 flex-shrink-0 self-end items-center justify-center rounded-xl transition-colors`,
                      state7
                        ? `bg-zinc-600 text-white hover:bg-zinc-700 dark:bg-zinc-300 dark:hover:bg-zinc-500`
                        : `bg-zinc-200 text-zinc-400 dark:bg-zinc-700 dark:text-zinc-500`,
                    )}
                    aria-label={intl.formatMessage({
                      id: `agent.spotlight.send`,
                      defaultMessage: `Send message to agent`,
                    })}
                  >
                    <ArrowUpIcon className="w-3.5 h-3.5 text-background stroke-[1.5]" />
                  </button>
                </div>
              )}
            </div>
          )}
        </div>
        {value11 && (onContinueToCanvas || onOpenSideBrowser) && (
          <div className="absolute inset-x-0 top-full flex justify-center gap-2 pt-4">
            {onContinueToCanvas && (
              <button
                type="button"
                className={`inline-flex h-10 min-w-0 items-center justify-center gap-2 rounded-lg border border-border bg-island pr-[18px] pl-3.5 text-[13px] font-medium whitespace-nowrap text-foreground/85 outline-none transition-colors hover:bg-[color-mix(in_srgb,var(--island-bg),var(--foreground)_5%)] hover:text-foreground focus-visible:ring-2 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 dark:border-input [&_svg]:size-4 [&_svg]:shrink-0 [&_svg]:text-foreground/70`}
                onClick={onContinueToCanvas}
                disabled={continuingToCanvas}
              >
                {continuingToCanvas ? (
                  <LoaderCircleIcon aria-hidden="true" className="animate-spin" />
                ) : (
                  <SquareDashedMousePointerIcon aria-hidden="true" />
                )}
                <FormattedMessage id="agent.entry.openCanvas" defaultMessage="Go to Canvas" />
              </button>
            )}
            {onOpenSideBrowser && (
              <button
                type="button"
                className={`inline-flex h-10 min-w-0 items-center justify-center gap-2 rounded-lg border border-border bg-island pr-[18px] pl-3.5 text-[13px] font-medium whitespace-nowrap text-foreground/85 outline-none transition-colors hover:bg-[color-mix(in_srgb,var(--island-bg),var(--foreground)_5%)] hover:text-foreground focus-visible:ring-2 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 dark:border-input [&_svg]:size-4 [&_svg]:shrink-0 [&_svg]:text-foreground/70`}
                onClick={onOpenSideBrowser}
              >
                <GlobeIcon aria-hidden="true" />
                <FormattedMessage id="agent.entry.openBrowser" defaultMessage="Open Browser" />
              </button>
            )}
          </div>
        )}
      </div>
    );
  return (
    <jsxRuntime.Fragment>
      {result9}
      {value12 && (
        <div
          data-agent-entry-prompts
          className="pointer-events-auto fixed inset-x-4 z-40"
          style={{
            bottom: 16,
          }}
        >
          <PromptHistory onSelectPrompt={(event) => value.current?.submitText(event)} />
        </div>
      )}
    </jsxRuntime.Fragment>
  );
}

var Mlr = `inset-x-0 bottom-full mb-2 items-center`;
var Nlr = `bottom-full left-0 mb-2 w-[28rem] max-w-[calc(100vw-1rem)] items-start`;
var Plr = `bottom-0 left-full ml-2 w-[28rem] max-w-[calc(100vw-var(--left-panel-width)-1rem)] items-start`;
var Flr = classNames(
  Mlr,
  `min-[1232px]:fixed min-[1232px]:inset-x-auto min-[1232px]:bottom-2 min-[1232px]:left-2 min-[1232px]:mb-0 min-[1232px]:w-[28rem] min-[1232px]:max-w-[calc(50vw-376px)] min-[1232px]:items-start`,
);
function Ilr(arg1) {
  return arg1.length <= ylr
    ? arg1
    : `${arg1
        .slice(0, ylr)
        .replace(/[\uD800-\uDBFF]$/u, ``)
        .trimEnd()}\n\n…`;
}

function Llr(arg1) {
  let value,
    number = 0,
    value2 = false;
  for (let value3 = arg1.length - 1; value3 >= 0; value3--) {
    let value4 = arg1[value3];
    if (value4.role === `user`) {
      value ??= value4;
      break;
    }
    value4.toolUse && number++;
    value || (sir(value4) ? ((value = value4), (value2 = true)) : cir(value4) && (value = value4));
  }
  return {
    message: value,
    toolCount: number,
    needsAttention: value2,
    latestIsUser: arg1.findLast((arg12) => !arg12.usage)?.role === `user`,
  };
}

var SpotlightMessage = (0, React.memo)(function ({ chatManager, conversationId, message }) {
  let result = Ilr(message.text),
    value = message.displayText && Ilr(message.displayText);
  return (
    <MessageContent
      message={
        result === message.text && value === message.displayText
          ? message
          : {
              ...message,
              text: result,
              displayText: value,
            }
      }
      onQuestionSubmit={(event, arg2) => chatManager.questionResponse(conversationId, event, arg2)}
      onPermissionResponse={(event, arg2) => chatManager.permissionResponse(conversationId, event, arg2)}
      onSetWorkspaceFolder={() => chatManager.chooseWorkspaceFolder()}
    />
  );
});
var zlr = [kJ.raw, kJ.sanitize];
var SpotlightContent = {
  a: PromptLink,
  ...PromptGroup(`rounded bg-muted px-1.5 py-0.5 font-mono text-sm`),
  p: ({ children }) => <p className="mb-2 last:mb-0">{children}</p>,
  ul: ({ children }) => <ul className="mb-2 list-disc pl-4">{children}</ul>,
  ol: ({ children }) => <ol className="mb-2 list-decimal pl-4">{children}</ol>,
  li: ({ children }) => <li className="mb-1 last:mb-0">{children}</li>,
};
var AgentSpotlight = (0, React.memo)(function ({
  text,
  toolCount,
  onOpen,
  children,
  isUserMessage = false,
}) {
  let intl = useIntl(),
    [isClamped, setIsClamped] = React.useState(false),
    [state, setState] = React.useState(),
    value = state === text,
    value2 = !children && isClamped && !value,
    handleAction = () => {
      value2 ? setState(text) : onOpen();
    };
  return (
    <div
      id="agent-spotlight-message"
      data-agent-spotlight-message
      role="button"
      tabIndex={0}
      aria-label={
        value2
          ? intl.formatMessage({
              id: `agent.spotlight.expandPreview`,
              defaultMessage: `Show full message`,
            })
          : intl.formatMessage({
              id: `agent.spotlight.openMessage`,
              defaultMessage: `Open message in chat sidebar`,
            })
      }
      onClick={(event) => {
        if (event.currentTarget.contains(event.target)) {
          if (event.target instanceof Element) {
            let result = event.target.closest(`a, button, input, select, textarea, [role="button"]`);
            if (result != null && result !== event.currentTarget) return;
          }
          event.currentTarget.ownerDocument.getSelection()?.isCollapsed !== false && handleAction();
        }
      }}
      onKeyDown={(event) => {
        event.target === event.currentTarget &&
          (event.key === `Enter` || event.key === ` `) &&
          (event.preventDefault(), handleAction());
      }}
      className={classNames(
        `font-chat mx-1 mb-1 overflow-y-auto overscroll-contain rounded-[20px] px-3 pb-2.5 pt-2.5 text-[13px] leading-[1.5] text-foreground/80 outline-none focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-ring [overflow-wrap:anywhere]`,
        !children && value ? `max-h-[min(480px,50vh)]` : `max-h-[min(240px,30vh)]`,
        !isUserMessage && `hover:bg-foreground/[0.03] dark:hover:bg-foreground/5`,
      )}
    >
      {toolCount > 0 && (
        <div className="mb-2 flex items-center gap-1.5 text-xs text-muted-foreground">
          <WrenchIcon aria-hidden className="size-3 text-muted-foreground/70" />
          <FormattedMessage
            id="agent.activity.toolCalls"
            defaultMessage="{count, plural, one {# tool call} other {# tool calls}}"
            values={{
              count: toolCount,
            }}
          />
        </div>
      )}
      {children || (
        <SpotlightText
          text={text}
          isClamped={isClamped}
          isExpanded={value}
          onClampedChange={setIsClamped}
          onExpandedChange={(event) => setState(event ? text : void 0)}
        />
      )}
    </div>
  );
});
function SpotlightText({ text, isClamped, isExpanded, onClampedChange, onExpandedChange }) {
  let ref = React.useRef(null);
  React.useLayoutEffect(() => {
    let value2 = ref.current;
    if (!value2 || isExpanded) return;
    let handleAction = () => {
      let value4 = Number.parseFloat(getComputedStyle(value2).fontSize) * 4.5;
      onClampedChange(value2.scrollHeight > value4 + 1);
    };
    handleAction();
    let value3 = new ResizeObserver(handleAction);
    value3.observe(value2);
    value2.firstElementChild && value3.observe(value2.firstElementChild);
    return () => value3.disconnect();
  }, [isExpanded, onClampedChange]);
  let value = isClamped && !isExpanded;
  return (
    <div className={classNames(`relative`, value && `-mb-2.5`)}>
      <div
        ref={ref}
        className={classNames(
          value &&
            `max-h-[calc(4.5em+2.5rem)] overflow-hidden [mask-image:linear-gradient(to_top,transparent,rgb(0_0_0/0.04)_0.5rem,rgb(0_0_0/0.15)_1rem,rgb(0_0_0/0.33)_1.5rem,rgb(0_0_0/0.55)_2rem,rgb(0_0_0/0.76)_2.5rem,rgb(0_0_0/0.92)_3rem,black_3.5rem)]`,
        )}
      >
        <Streamdown
          rehypePlugins={zlr}
          components={SpotlightContent}
          mode="static"
          className="space-y-0"
        >
          {text}
        </Streamdown>
      </div>
      {isClamped && (
        <button
          type="button"
          onClick={() => onExpandedChange(!isExpanded)}
          className={classNames(
            `mx-auto flex items-center gap-1 rounded-full border border-border bg-island py-1 pr-2 pl-2.5 text-xs text-muted-foreground outline-none hover:text-foreground focus-visible:ring-2 focus-visible:ring-ring dark:border-input/50`,
            value ? `absolute inset-x-0 bottom-2.5 w-fit` : `mt-1`,
          )}
        >
          {isExpanded ? (
            <jsxRuntime.Fragment>
              <FormattedMessage id="agent.spotlight.showLess" defaultMessage="Show less" />
              <ChevronUpIcon aria-hidden className="size-3" />
            </jsxRuntime.Fragment>
          ) : (
            <jsxRuntime.Fragment>
              <FormattedMessage id="agent.spotlight.showMore" defaultMessage="Show more" />
              <ChevronDownIcon aria-hidden className="size-3" />
            </jsxRuntime.Fragment>
          )}
        </button>
      )}
    </div>
  );
}

var BrowserLayer = ({ browserManager, onOpenPage, onPanelReady, onRequestPanel }) => {
  let ref = React.useRef(null),
    ref2 = React.useRef(onOpenPage);
  ref2.current = onOpenPage;
  let ref3 = React.useRef(onPanelReady);
  ref3.current = onPanelReady;
  let ref4 = React.useRef(onRequestPanel);
  ref4.current = onRequestPanel;
  React.useEffect(() => {
    if (!ref.current) return;
    let result = browserManager.mount(ref.current, {
      openPage: (arg1) => ref2.current(arg1),
      requestPanel: () => ref4.current(),
    });
    ref3.current(result);
    return () => {
      ref3.current(null);
      browserManager.unmount();
    };
  }, [browserManager]);
  return <div ref={ref} data-pencil-browser-layer className="absolute inset-0 pointer-events-none" />;
};
var BX = `pencil.browser-history.v1`;
var Wlr = 50;
var Glr = new Set();
var VX = [];
var HX;
function Klr() {
  for (let value of Glr) value();
}

function qlr(arg1) {
  Glr.add(arg1);
  return () => Glr.delete(arg1);
}

function Jlr() {
  HX ??= Ylr();
  return HX;
}

window.addEventListener(`storage`, (arg1) => {
  (arg1.key === null || arg1.key === BX) && ((HX = void 0), Klr());
});
function Ylr() {
  try {
    let item = localStorage.getItem(BX);
    if (!item) return VX;
    let result = JSON.parse(item);
    if (!Array.isArray(result)) return VX;
    let items = [];
    for (let value of result)
      typeof value == `object` &&
        value &&
        typeof value.url == `string` &&
        typeof value.visitedAt == `number` &&
        items.push({
          url: value.url,
          visitedAt: value.visitedAt,
        });
    return items;
  } catch {
    return VX;
  }
}

function Xlr(arg1) {
  HX = arg1.length === 0 ? VX : arg1;
  try {
    arg1.length === 0 ? localStorage.removeItem(BX) : localStorage.setItem(BX, JSON.stringify(arg1));
  } catch {}
  Klr();
}

function Zlr(arg1) {
  let result = Jlr();
  if (result[0]?.url === arg1) return;
  let result2 = result.filter((item) => item.url !== arg1);
  result2.unshift({
    url: arg1,
    visitedAt: Date.now(),
  });
  result2.length > Wlr && (result2.length = Wlr);
  Xlr(result2);
}

function Qlr(arg1) {
  Xlr(Jlr().filter((item) => item.url !== arg1));
}

function $lr() {
  Xlr([]);
}

var eur = 16;
function UX(arg1, arg2) {
  let result = Cn(arg1);
  if (!z(result)) return arg2;
  for (let number = 0; number <= 1e3; number++) {
    let value = arg2 - number / 1e4;
    if (value < 0.1) break;
    let result2 = Math.floor(Math.round(result.width * value) / value + 1e-6),
      result3 = Math.floor(Math.round(result.height * value) / value + 1e-6);
    if (result2 === result.width && result3 === result.height) return value;
  }
  return arg2;
}

function tur(arg1, arg2, arg3) {
  let result = Cn(arg1);
  return !z(result) || arg3.width <= 0 || arg3.height <= 0
    ? kn(arg1, arg2)
    : Math.max(
        Tn,
        Math.min(arg2, (arg3.width - eur) / result.width, (arg3.height - eur) / result.height),
      );
}

export { $lr, BrowserLayer, FloatingComposer, Jlr, Qlr, UX, Zlr, qlr, tur };
