import {
  Button,
  ChatContext,
  ChatHistoryIsland,
  ChevronDownIcon,
  CircleCheckIcon,
  ConfirmDialog,
  Conversation,
  ConversationList,
  Dh,
  Di,
  FE,
  FormattedMessage,
  IJ,
  IpcSingleton,
  Jnr,
  LoaderCircleIcon,
  ModelLabel,
  Mu,
  NewConversationButton,
  PJ,
  PlusIcon,
  Popover,
  PopoverContent,
  PopoverTrigger,
  PromptButton,
  ProviderStatus,
  Qj,
  React,
  Sir,
  Ti,
  Tir,
  Tooltip,
  VS,
  WorkspaceContext,
  agentLogger,
  bH,
  cM,
  classNames,
  drr,
  fa,
  grr,
  hrr,
  jL,
  jsxRuntime,
  mF,
  ok,
  platform,
  pn,
  t6,
  tin,
  urr,
  useAnalytics,
  useDocumentState,
  useIntl,
  useOptionalSceneManager,
  vH,
  vrr,
  wi,
  xir,
  zE,
} from "../runtime.js";

var ChatPanel = (0, React.memo)(function ({
  renderInput,
  onSubmit,
  chatManager,
  isVisible,
  billingEnabled,
  isPencilInferenceEnabled,
  maxParallelAgents,
  premiumImageModelsEnabled,
  onUpgrade,
  onRefreshPencilInference,
  onOpenAgentSettings,
  onOpenBrowserView,
  isConversationListOpen,
  onConversationListOpenChange,
  fullscreen = false,
  fullscreenButton,
  fullscreenIslandButton,
}) {
  let optionalSceneManager = useOptionalSceneManager(),
    intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    analytics = useAnalytics(),
    documentState = useDocumentState(),
    result = mF();
  React.useEffect(() => {
    platform.hasNotificationAPI &&
      Notification.permission === "default" &&
      Notification.requestPermission();
  }, []);
  let {
      conversations,
      historyConversations,
      activeConversationId,
      displayedConversationId,
      canSendMessage,
      isLoadingConversations,
      agentConfig,
    } = React.useSyncExternalStore(chatManager.subscribe, () => chatManager.getSnapshot()),
    [state, setState] = React.useState(() => new Set()),
    callback = React.useCallback(() => {
      activeConversationId &&
        setState((arg1) => {
          let value20 = new Set(arg1);
          value20.add(activeConversationId);
          return value20;
        });
    }, [activeConversationId]),
    activeModelIdWithFallback = chatManager.getActiveModelIdWithFallback(),
    value = activeModelIdWithFallback ? pn(activeModelIdWithFallback).agentType : void 0;
  React.useSyncExternalStore(chatManager.statusManager.subscribe, () =>
    value ? chatManager.statusManager.getSnapshot(value) : void 0,
  );
  let value2 =
      value && activeConversationId && !state.has(activeConversationId)
        ? chatManager.getProviderStatusNoticeForAgentType(value)
        : void 0,
    [state2] = React.useState(() => new Map()),
    callback2 = React.useCallback(
      (arg1) => {
        chatManager.stopConversation(arg1);
      },
      [chatManager],
    ),
    callback3 = React.useCallback(
      (arg1) => {
        isLoadingConversations ||
          (chatManager.selectConversation(arg1),
          onConversationListOpenChange(false),
          platform.isMobileOS || requestAnimationFrame(() => ref.current?.focus()));
      },
      [chatManager, isLoadingConversations, onConversationListOpenChange],
    ),
    callback4 = React.useCallback(() => {
      isLoadingConversations ||
        (chatManager.createConversation(),
        onConversationListOpenChange(false),
        platform.isMobileOS || requestAnimationFrame(() => ref.current?.focus()));
    }, [chatManager, isLoadingConversations, onConversationListOpenChange]),
    callback5 = React.useCallback(
      (arg1) => {
        if (!isLoadingConversations) {
          state2.delete(arg1);
          for (let value20 of chatManager.getSnapshot().conversations)
            value20.parentConversationId === arg1 && state2.delete(value20.id);
          chatManager.closeConversation(arg1);
        }
      },
      [chatManager, isLoadingConversations, state2],
    ),
    callback6 = React.useCallback(
      (arg1, arg2) => {
        chatManager.renameConversation(arg1, arg2);
      },
      [chatManager],
    ),
    callback7 = React.useCallback(() => {
      isLoadingConversations || (state2.clear(), chatManager.closeAllConversations());
    }, [chatManager, isLoadingConversations, state2]),
    ref = React.useRef(null),
    ref2 = React.useRef(-1),
    ref3 = React.useRef(``),
    ref4 = React.useRef(null),
    [open, setOpen] = React.useState(false),
    [open2, setOpen2] = React.useState(false),
    [open3, setOpen3] = React.useState(false),
    value3 = jL(isConversationListOpen, xir) || isConversationListOpen,
    [value4] = cM(`agentTextSize`),
    result2 = conversations.find((item) => item.id === activeConversationId),
    value5 = displayedConversationId === activeConversationId ? void 0 : displayedConversationId,
    callback8 = React.useCallback(
      (arg1) => {
        chatManager.setSubAgentView(activeConversationId, arg1);
      },
      [chatManager, activeConversationId],
    ),
    result3 = tin(),
    memo = React.useMemo(
      () => Tir(intl, conversations, historyConversations, result3),
      [intl, conversations, historyConversations, result3],
    ),
    handleClearHistory = () => {
      memo.length <= 1 ? callback7() : setOpen(true);
    },
    memo2 = React.useMemo(
      () => conversations.filter((item) => item.parentConversationId === activeConversationId),
      [conversations, activeConversationId],
    ),
    memo3 = React.useMemo(() => (result2 ? [result2, ...memo2] : []), [result2, memo2]),
    memo4 = React.useMemo(() => {
      if (value5) {
        let result5 = memo2.find((item) => item.id === value5);
        if (result5) return result5;
      }
      return result2;
    }, [value5, memo2, result2]),
    value6;
  memo4 != null &&
    ((value6 = state2.get(memo4.id)), value6 ?? ((value6 = new Map()), state2.set(memo4.id, value6)));
  let value7 = memo4 && zE(memo4) > 0,
    state3 = memo4?.history.state,
    value8 =
      documentState === void 0 &&
      fullscreen &&
      !value7 &&
      (isLoadingConversations || (state3 !== FE.Unloaded && state3 !== FE.Failed)),
    [state4, setState2] = React.useState(false),
    value9 = value8 || (state4 && fullscreen && !value7 && documentState !== void 0);
  state4 !== value9 && setState2(value9);
  let [value10] = cM(`animationsAndEffectsEnabled`),
    handleAction = (arg1) => {
      iPC
        .request(`attach-document`, {
          kind: Ti.Existing,
          uri: arg1,
        })
        .catch((error) => {
          agentLogger.error(`Failed to open the file a chat started in`, error);
          Mu(error);
          Qj.error(
            intl.formatMessage(
              {
                id: `agent.history.openFileFailed`,
                defaultMessage: `OpenCanvas couldn't open {name}`,
                description: `Toast shown when the file a chat started in fails to open`,
              },
              {
                name: fa(arg1),
              },
            ),
          );
        });
    },
    handleAction2 = (arg1) => {
      if (isLoadingConversations) return;
      let startingFile = historyConversations.find((item) => item.id === arg1)?.startingFile;
      documentState === void 0 && !value7
        ? (callback3(arg1), startingFile != null && handleAction(startingFile))
        : platform.isElectron
          ? iPC.notify(`chat-open-conversation`, {
              conversationId: arg1,
              fileURI: startingFile,
            })
          : callback3(arg1);
    },
    handleCreateInFolder = (arg1) => {
      isLoadingConversations ||
        (arg1 === result.folder
          ? callback4()
          : documentState === void 0 && !value7
            ? (iPC.notify(
                `change-workspace-folder`,
                arg1 == null
                  ? {
                      kind: Di.Clear,
                    }
                  : {
                      kind: Di.Recent,
                      path: arg1,
                    },
              ),
              onConversationListOpenChange(false),
              platform.isMobileOS || requestAnimationFrame(() => ref.current?.focus()))
            : iPC.notify(`chat-open-conversation`, {
                workspace: {
                  folder: arg1,
                },
              }));
    },
    handleClick = () => {
      memo4 != null && chatManager.loadMessages(memo4.id);
    },
    value11 = memo4?.modelID ? pn(memo4.modelID).agentType : void 0,
    result4 = bH(memo4?.pendingModelID ?? memo4?.modelID, agentConfig.allSupportedModels),
    value12 = memo4?.isRunning ? chatManager.getRunStartedAt(memo4.id) : void 0,
    ref5 = React.useRef(activeConversationId);
  ref5.current = activeConversationId;
  React.useEffect(() => {
    let handleAction3 = ({ body, conversationId }) => {
      let value20 = !document.hasFocus() || ref5.current !== conversationId,
        value21 = localStorage.getItem(`pencil-chat-notifications`) !== `false`;
      value20 &&
        value21 &&
        platform.hasNotificationAPI &&
        Notification.permission === `granted` &&
        new Notification(`OpenCanvas`, {
          body,
        });
    };
    chatManager.on(`notification`, handleAction3);
    return () => {
      chatManager.off(`notification`, handleAction3);
    };
  }, [chatManager]);
  let callback9 = React.useCallback(
      (arg1, arg2) => {
        chatManager.questionResponse(memo4?.id ?? activeConversationId, arg1, arg2);
      },
      [activeConversationId, chatManager, memo4],
    ),
    callback10 = React.useCallback(
      (arg1) => {
        iPC.notify(`desktop-open-terminal`, {
          workspaceFolder: result.folder,
          agentType: arg1,
        });
      },
      [iPC, result.folder],
    ),
    callback11 = React.useCallback(
      (arg1, arg2) => {
        memo4 && chatManager.permissionResponse(memo4.id, arg1, arg2);
      },
      [chatManager, memo4],
    ),
    callback12 = React.useCallback(() => {
      chatManager.chooseWorkspaceFolder();
    }, [chatManager]),
    ref6 = React.useRef(isVisible);
  React.useLayoutEffect(() => {
    isVisible && !ref6.current && !platform.isMobileOS && ref.current?.focus();
    ref6.current = isVisible;
  }, [isVisible]);
  let value13 = (fullscreen || value9) && isVisible && !platform.isMobileOS;
  React.useEffect(() => {
    if (!value13) return;
    let handleAction3 = (arg1) => {
      if (
        !(
          (arg1.key.length === 1 && arg1.key !== ` `) ||
          arg1.key === `Process` ||
          arg1.key === `Dead`
        ) ||
        arg1.defaultPrevented ||
        arg1.metaKey ||
        ((arg1.ctrlKey || arg1.altKey) && !arg1.getModifierState(`AltGraph`))
      )
        return;
      let activeElement = document.activeElement;
      (activeElement instanceof HTMLElement &&
        (activeElement.isContentEditable || activeElement.matches(`input, textarea, select`))) ||
        (document.querySelector(`[role="dialog"], [role="alertdialog"], [role="menu"]`) ??
          ref.current?.focusNow());
    };
    window.addEventListener(`keydown`, handleAction3, true);
    return () => {
      window.removeEventListener(`keydown`, handleAction3, true);
    };
  }, [value13]);
  let callback13 = React.useCallback(
      async (arg1) => {
        if (isLoadingConversations || !activeConversationId) return;
        let text = arg1.text;
        vrr(arg1.text);
        ref2.current = -1;
        analytics.capture(`handlePromptSubmit`);
        (0, Dh.flushSync)(() => {
          chatManager.sendMessage({
            prompt: text,
            conversationId: activeConversationId,
            files: arg1.files,
            agentMultiplier: arg1.agentMultiplier,
            parallelMode: arg1.parallelMode,
            agentModels: arg1.agentModels,
            designCount: arg1.designCount,
            iterateMode: arg1.iterateMode,
            skillNames: arg1.skillNames,
          });
        });
        ref4.current?.scrollToEnd();
        onSubmit();
      },
      [activeConversationId, onSubmit, analytics, isLoadingConversations, chatManager],
    ),
    callback14 = React.useCallback((arg1) => {
      let value20 = ref.current?.getValue() ?? ``;
      if (
        arg1.key === `ArrowUp` &&
        !arg1.metaKey &&
        !arg1.ctrlKey &&
        !arg1.shiftKey &&
        (value20 === `` || ref2.current >= 0)
      ) {
        let result5 = grr();
        if (result5.length > 0) {
          ref2.current === -1 && (ref3.current = value20);
          let result6 = Math.min(ref2.current + 1, result5.length - 1);
          result6 !== ref2.current &&
            ((ref2.current = result6), ref.current?.setValue(result5[result6].text));
          arg1.preventDefault();
        }
      }
      if (
        arg1.key === `ArrowDown` &&
        !arg1.metaKey &&
        !arg1.ctrlKey &&
        !arg1.shiftKey &&
        ref2.current >= 0
      ) {
        if ((--ref2.current, ref2.current < 0)) ref.current?.setValue(ref3.current);
        else {
          let result5 = grr();
          ref.current?.setValue(result5[ref2.current].text);
        }
        arg1.preventDefault();
      }
    }, []);
  React.useEffect(() => {
    let handleAction3 = (arg1) => {
      arg1 === VS.NewAgent && onConversationListOpenChange(false);
    };
    optionalSceneManager?.eventEmitter.on(`uiCommand`, handleAction3);
    return () => {
      optionalSceneManager?.eventEmitter.off(`uiCommand`, handleAction3);
    };
  }, [onConversationListOpenChange, optionalSceneManager]);
  let callback15 = React.useCallback(() => {
      ref2.current = -1;
    }, []),
    modelID = result2?.modelID,
    value14 =
      value7 &&
      activeModelIdWithFallback &&
      modelID &&
      pn(activeModelIdWithFallback).agentType !== pn(modelID).agentType,
    memo5 = React.useMemo(() => memo3.filter((item) => item.isRunning), [memo3]),
    value15 = memo5.length,
    value16 = value15 > 0,
    callback16 = React.useCallback(() => {
      value15 > 1 ? setOpen3(true) : value15 === 1 && callback2(memo5[0].id);
    }, [value15, memo5, callback2]),
    callback17 = React.useCallback(() => {
      onConversationListOpenChange(false);
      platform.isMobileOS || requestAnimationFrame(() => ref.current?.focus());
    }, [onConversationListOpenChange]);
  React.useEffect(() => {
    fullscreen && onConversationListOpenChange(false);
  }, [fullscreen, onConversationListOpenChange]);
  let value17 = result2 != null && zE(result2) > 0 ? Sir(intl, result2) : void 0,
    value18 = value15 === 0,
    value19 =
      memo2.length > 0 && result2 && memo4 ? (
        <jsxRuntime.Fragment>
          <div className="flex shrink-0 items-center gap-1.5 whitespace-nowrap text-foreground/50">
            {value18 ? (
              <jsxRuntime.Fragment>
                <CircleCheckIcon className="w-3 h-3 text-green-500 flex-shrink-0" />
                <span>
                  <FormattedMessage id="agent.panel.finished" defaultMessage="Finished" />
                </span>
              </jsxRuntime.Fragment>
            ) : (
              <span>
                <FormattedMessage
                  id="agent.panel.agentsRunningOfTotal"
                  defaultMessage="{running, number}/{total, number} agents running"
                  values={{
                    running: value15,
                    total: memo3.length,
                  }}
                />
              </span>
            )}
          </div>
          <Popover open={open2} onOpenChange={setOpen2}>
            <PopoverTrigger asChild>
              <button
                type="button"
                className="flex min-w-0 items-center gap-1 px-1.5 py-0.5 rounded hover:bg-black/5 dark:hover:bg-white/10 transition-colors text-foreground/60 hover:text-foreground"
              >
                <span className="text-[11px] flex items-center gap-1 min-w-0">
                  <span
                    className="inline-block w-2 h-2 rounded-full flex-shrink-0"
                    style={{
                      backgroundColor: t6([...memo4.profile.color, 1]),
                    }}
                  />
                  <ModelLabel name={memo4.profile.name} modelDisplayName={result4} />
                </span>
                <ChevronDownIcon className="w-3 h-3 shrink-0" />
              </button>
            </PopoverTrigger>
            <PopoverContent
              align="end"
              side="bottom"
              className="w-auto min-w-[140px] p-1 rounded-md text-xs"
              sideOffset={4}
            >
              <button
                type="button"
                onClick={() => {
                  callback8(void 0);
                  setOpen2(false);
                }}
                className={classNames(
                  `w-full px-3 py-1 text-left rounded-sm hover:bg-zinc-100 dark:hover:bg-zinc-700 whitespace-nowrap flex items-center gap-1.5`,
                  value5 ? `text-foreground/70` : `text-foreground font-medium`,
                )}
              >
                <span
                  className="inline-block w-2 h-2 rounded-full flex-shrink-0"
                  style={{
                    backgroundColor: t6([...result2.profile.color, 1]),
                  }}
                />
                <ModelLabel
                  name={result2.profile.name}
                  modelDisplayName={bH(
                    result2.pendingModelID ?? result2.modelID,
                    agentConfig.allSupportedModels,
                  )}
                />
              </button>
              {memo2.map((item) => (
                <button
                  type="button"
                  onClick={() => {
                    callback8(item.id);
                    setOpen2(false);
                  }}
                  className={classNames(
                    `w-full px-3 py-1 text-left rounded-sm hover:bg-zinc-100 dark:hover:bg-zinc-700 whitespace-nowrap flex items-center gap-1.5`,
                    value5 === item.id ? `text-foreground font-medium` : `text-foreground/70`,
                  )}
                  key={item.id}
                >
                  <span
                    className="inline-block w-2 h-2 rounded-full flex-shrink-0"
                    style={{
                      backgroundColor: t6([...item.profile.color, 1]),
                    }}
                  />
                  <ModelLabel
                    name={item.profile.name}
                    modelDisplayName={bH(
                      item.pendingModelID ?? item.modelID,
                      agentConfig.allSupportedModels,
                    )}
                  />
                  {item.isRunning && (
                    <span className="inline-block w-1.5 h-1.5 rounded-full bg-current flex-shrink-0 ml-1" />
                  )}
                </button>
              ))}
              {!value18 && (
                <jsxRuntime.Fragment>
                  <div className="my-1 border-t border-zinc-200 dark:border-zinc-700" />
                  <button
                    type="button"
                    onClick={() => {
                      callback2(activeConversationId);
                      for (let value20 of memo2) callback2(value20.id);
                      setOpen2(false);
                    }}
                    className="w-full px-3 py-1 text-left rounded-sm hover:bg-zinc-100 dark:hover:bg-zinc-700 whitespace-nowrap text-red-400/80 dark:text-red-400/70"
                  >
                    <FormattedMessage id="agent.panel.stopAllAgents" defaultMessage="Stop all agents" />
                  </button>
                </jsxRuntime.Fragment>
              )}
            </PopoverContent>
          </Popover>
        </jsxRuntime.Fragment>
      ) : (
        void 0
      );
  return (
    <section
      aria-label={intl.formatMessage({
        id: `agent.panel.label`,
        defaultMessage: `Chat`,
      })}
      className={classNames(`relative flex flex-col flex-1 overflow-hidden`, fullscreen && `isolate`)}
    >
      {fullscreen && (
        <div
          aria-hidden="true"
          className={classNames(
            `workspace-entry-background pointer-events-none absolute inset-0 -z-10`,
            value10 && `transition-opacity duration-700 ease-out starting:opacity-0`,
            !value9 && `opacity-0`,
          )}
        >
          <div
            className={classNames(
              `agent-entry-dot-grid absolute top-[48%] left-1/2 aspect-square w-[min(1400px,112%)] -translate-1/2`,
              !value9 && `opacity-0`,
            )}
          />
        </div>
      )}
      {fullscreen && (
        <ChatHistoryIsland
          entry={value9}
          besideBubble={value9 ? void 0 : fullscreenButton}
          abovePanel={value9 ? void 0 : fullscreenIslandButton}
        >
          {({ onPicked, onClose, hideButton }) => (
            <ConversationList
              layout={Jnr.Island}
              titleClassName={value9 ? `text-[15px]` : void 0}
              headerAction={hideButton}
              items={memo}
              activeConversationId={activeConversationId}
              onSelectConversation={(event) => {
                handleAction2(event);
                onPicked();
              }}
              onCreateConversation={() => {
                callback4();
                onPicked();
              }}
              onCreateInFolder={(event) => {
                handleCreateInFolder(event);
                onPicked();
              }}
              onCloseConversation={callback5}
              onRenameConversation={callback6}
              onCopyReference={platform.isElectron ? PJ : void 0}
              onClearHistory={value9 ? void 0 : handleClearHistory}
              onClose={onClose}
              key={value9 ? `entry` : `history`}
            />
          )}
        </ChatHistoryIsland>
      )}
      {fullscreen && (
        <div
          className="relative z-10 grid h-16 flex-shrink-0 grid-cols-[minmax(11rem,1fr)_minmax(0,auto)_minmax(11rem,1fr)] items-center"
          style={{
            marginTop: ok - 11,
            background: value9
              ? void 0
              : `linear-gradient(to bottom, var(--canvas-bg) calc(100% - ${drr}px), transparent 0)`,
          }}
          role="toolbar"
          aria-label={intl.formatMessage({
            id: `agent.panel.controls`,
            defaultMessage: `Chat panel controls`,
          })}
        >
          {value17 != null && (
            <span
              className="col-start-2 min-w-0 truncate text-[15px] font-medium text-foreground"
              style={IJ}
              title={value17}
            >
              {value17}
            </span>
          )}
          {value19 && (
            <div className="col-start-3 flex min-w-0 items-center justify-end gap-2 pl-2 pr-4 text-xs">
              {value19}
            </div>
          )}
          {!value9 && (
            <div
              aria-hidden
              className="pointer-events-none absolute inset-x-0 top-full"
              style={{
                height: urr,
                marginTop: -20,
                background: `linear-gradient(to bottom, var(--canvas-bg), transparent)`,
              }}
            />
          )}
        </div>
      )}
      <div
        className="relative flex-1 min-h-0 overflow-hidden"
        style={
          fullscreen
            ? {
                marginTop: -20,
              }
            : void 0
        }
      >
        <div
          inert={isConversationListOpen}
          className={classNames(
            `absolute inset-0 flex flex-col transition-transform duration-200 ease-out motion-reduce:transition-none`,
            isConversationListOpen && `translate-x-full`,
          )}
          style={
            fullscreen
              ? {
                  paddingBottom: `var(--sidebar-bottom-offset)`,
                }
              : void 0
          }
        >
          {!fullscreen && (value17 != null || fullscreenButton) && (
            <div
              className="flex h-12 pb-1 flex-shrink-0 items-center gap-3 pl-2.5 @min-[240px]:pl-4 pr-3 border-b border-zinc-200 dark:border-zinc-700/50"
              role="toolbar"
              aria-label={intl.formatMessage({
                id: `agent.panel.controls`,
                defaultMessage: `Chat panel controls`,
              })}
            >
              <div className="flex flex-1 min-w-0 items-center gap-2">
                <h2 className="min-w-0 truncate text-[13px] font-medium text-foreground/80 dark:text-foreground">
                  {value17 == null ? (
                    <FormattedMessage
                      id="agent.panel.newChatTitle"
                      defaultMessage="New chat"
                      description="Header of the chat panel before the chat has a title"
                    />
                  ) : (
                    <button
                      type="button"
                      className="block h-8 max-w-full truncate rounded-sm text-left outline-none hover:text-foreground hover:underline underline-offset-2 focus-visible:ring-[3px] focus-visible:ring-ring/50"
                      title={value17}
                      aria-label={intl.formatMessage({
                        id: `agent.panel.showHistory`,
                        defaultMessage: `Show chat history`,
                      })}
                      onClick={() => onConversationListOpenChange(true)}
                    >
                      {value17}
                    </button>
                  )}
                </h2>
                {value16 && (
                  <Tooltip
                    side="bottom"
                    content={
                      value15 > 1
                        ? intl.formatMessage(
                            {
                              id: `agent.panel.agentsRunning`,
                              defaultMessage: `{count, plural, one {# agent running} other {# agents running}}`,
                            },
                            {
                              count: value15,
                            },
                          )
                        : intl.formatMessage({
                            id: `agent.panel.generationInProgress`,
                            defaultMessage: `Design generation in progress…`,
                          })
                    }
                  >
                    <span className="inline-block w-1.5 h-1.5 rounded-full bg-blue-400 flex-shrink-0 shadow-[0_0_4px_rgba(96,165,250,0.9)]" />
                  </Tooltip>
                )}
              </div>
              <div className="flex shrink-0 items-center gap-1.5">
                {value17 != null && (
                  <NewConversationButton onClick={callback4} disabled={isLoadingConversations} />
                )}
                {fullscreenButton}
              </div>
            </div>
          )}
          {!fullscreen && value19 && (
            <div className="flex-shrink-0 flex items-center justify-between px-2 py-1 border-b border-zinc-200 dark:border-zinc-700/50 text-xs">
              {value19}
            </div>
          )}
          <div
            className="agent-chat-text relative flex-1 min-h-0"
            style={{
              "--agent-text-scale": hrr[value4],
            }}
          >
            {value9 ? null : !isLoadingConversations && value7 && memo4 && state3 === FE.Loaded ? (
              <ChatContext.Provider value={value6}>
                <WorkspaceContext.Provider value={chatManager}>
                  <Conversation
                    conversation={memo4}
                    ref={ref4}
                    isVisible={isVisible}
                    runStartedAt={value12}
                    agentType={value11}
                    modelDisplayName={result4}
                    showWorkspaceTip={documentState?.kind === wi.File && !result.chosen}
                    onQuestionSubmit={callback9}
                    onPermissionResponse={callback11}
                    onOpenTerminal={callback10}
                    onSetWorkspaceFolder={callback12}
                    fullscreen={fullscreen}
                    key={memo4.id}
                  />
                </WorkspaceContext.Provider>
              </ChatContext.Provider>
            ) : (
              <div
                className={classNames(
                  `overflow-y-auto overflow-x-hidden h-full select-text`,
                  fullscreen ? `px-4` : `mr-1 pl-3.5 pr-3.5`,
                )}
              >
                {isLoadingConversations || state3 === FE.Unloaded ? (
                  <div className="flex h-full flex-col items-center justify-center gap-2 text-foreground/60">
                    <LoaderCircleIcon className="h-4 w-4 animate-spin" />
                    <span className="text-xxs font-medium">
                      {isLoadingConversations ? (
                        <FormattedMessage
                          id="agent.panel.loadingConversations"
                          defaultMessage="Loading chats…"
                        />
                      ) : (
                        <FormattedMessage
                          id="agent.panel.loadingConversation"
                          defaultMessage="Loading conversation…"
                        />
                      )}
                    </span>
                  </div>
                ) : state3 === FE.Failed ? (
                  <div className="flex h-full flex-col items-center justify-center gap-2 text-foreground/60">
                    <span className="text-xxs font-medium">
                      <FormattedMessage
                        id="agent.panel.loadFailed"
                        defaultMessage="Couldn’t load this conversation."
                      />
                    </span>
                    <Button variant="outline" size="sm" className="text-xs" onClick={handleClick}>
                      <FormattedMessage id="agent.panel.tryAgain" defaultMessage="Try again" />
                    </Button>
                  </div>
                ) : (
                  <div
                    className={classNames(
                      `flex min-h-full flex-col justify-center py-3`,
                      fullscreen && `mx-auto`,
                    )}
                    style={fullscreen ? IJ : void 0}
                  >
                    <div className="flex flex-col text-foreground text-xs mb-3 items-left justify-center w-full">
                      <span className="font-medium text-[13px]">
                        <FormattedMessage
                          id="agent.empty.title"
                          defaultMessage="Ask me to design anything"
                        />
                      </span>
                    </div>
                    <PromptButton
                      className="flex flex-col items-start gap-2"
                      buttonClassName="max-w-full"
                      limit={6}
                      onSelectPrompt={(event) => {
                        ref.current?.submitText(event);
                      }}
                    />
                    {!platform.isBrowser &&
                      (documentState?.kind === wi.Managed || documentState?.kind === wi.Bundled) && (
                        <div className="flex flex-col text-foreground text-xs mt-5 items-left justify-center w-full">
                          <span className="font-medium text-[13px]">
                            <FormattedMessage
                              id="agent.empty.saveTitle"
                              defaultMessage="Save your design"
                            />
                          </span>
                          <p className="mt-1 text-foreground/60">
                            <FormattedMessage
                              id="agent.empty.saveBody"
                              defaultMessage="Use “Save As…” to save your .pen file in a local folder or project."
                            />
                          </p>
                        </div>
                      )}
                    <div className="flex flex-col text-foreground text-xs mt-5 items-left justify-center w-full">
                      <span className="font-medium text-[13px]">
                        <FormattedMessage id="agent.empty.codeTitle" defaultMessage="Generate code" />
                      </span>
                      {platform.isBrowser ? (
                        <p className="mt-1 text-foreground/60">
                          <FormattedMessage
                            id="agent.empty.codeBodyWeb"
                            defaultMessage="Ask the agent to generate code you can copy into your project."
                          />
                        </p>
                      ) : (
                        <p className="mt-1 text-foreground/60">
                          <FormattedMessage
                            id="agent.empty.codeBody"
                            defaultMessage="Ask the agent to build your design with React, Tailwind, Next.js, or your preferred stack."
                          />
                        </p>
                      )}
                      <p className="mt-1 text-foreground/60">
                        <FormattedMessage
                          id="agent.empty.htmlExport"
                          defaultMessage="For an HTML file, select a frame and click “Export HTML” in the properties panel."
                        />
                      </p>
                    </div>
                    <div className="flex flex-col text-foreground text-xs mt-5 items-left justify-center w-full">
                      <span className="font-medium text-[13px]">
                        <FormattedMessage
                          id="agent.empty.attachTitle"
                          defaultMessage="Attach context files"
                        />
                      </span>
                      <p className="mt-1 text-foreground/60">
                        <FormattedMessage
                          id="agent.empty.attachBody"
                          defaultMessage="Drop a PNG/JPG, DESIGN.md or any text file here or attach via {plusIcon}"
                          values={{
                            plusIcon: (
                              <PlusIcon
                                className="w-3 h-3 inline-block"
                                style={{
                                  marginTop: `-2px`,
                                }}
                              />
                            ),
                          }}
                        />
                      </p>
                    </div>
                  </div>
                )}
              </div>
            )}
          </div>
          {value2 && <ProviderStatus {...value2} fullscreen={fullscreen} onDismiss={callback} />}
          {renderInput(
            {
              chatManager,
              agentConfig,
              activeConversationId,
              canSendMessage,
              billingEnabled,
              isPencilInferenceEnabled,
              maxParallelAgents,
              premiumImageModelsEnabled,
              onUpgrade,
              onRefreshPencilInference,
              onSubmit: callback13,
              onKeyDown: callback14,
              onChange: callback15,
              isRunning: value16,
              onStop: callback16,
              placeholder:
                isLoadingConversations && !value9
                  ? intl.formatMessage({
                      id: `agent.panel.loadingConversationsPlaceholder`,
                      defaultMessage: `Loading conversations…`,
                    })
                  : intl.formatMessage(vH.createPlaceholder),
              modelChangeWarning: !!value14,
              modelPickerDisabled: isLoadingConversations || result2?.isRunning,
              onOpenAgentSettings,
              onOpenBrowser: onOpenBrowserView,
            },
            ref,
            {
              entry: value9,
            },
          )}
        </div>
        {value3 && !fullscreen && (
          <div
            inert={!isConversationListOpen}
            className={classNames(
              `absolute inset-0 transition-transform duration-200 ease-out motion-reduce:transition-none starting:-translate-x-full`,
              !isConversationListOpen && `-translate-x-full`,
            )}
          >
            <ConversationList
              items={memo}
              activeConversationId={activeConversationId}
              onSelectConversation={callback3}
              onCreateConversation={callback4}
              onCreateInFolder={handleCreateInFolder}
              onCloseConversation={callback5}
              onRenameConversation={callback6}
              onCopyReference={platform.isElectron ? PJ : void 0}
              onClearHistory={handleClearHistory}
              onClose={callback17}
            />
          </div>
        )}
      </div>
      <ConfirmDialog
        open={open}
        onOpenChange={setOpen}
        title={<FormattedMessage id="agent.removeHistory.title" defaultMessage="Remove Chat History" />}
        description={
          <FormattedMessage
            id="agent.removeHistory.description"
            defaultMessage="This will permanently delete all chat history and cannot be undone."
          />
        }
      >
        <Button
          variant="destructive"
          size="sm"
          className="text-xs"
          onClick={() => {
            callback7();
            setOpen(false);
          }}
        >
          <FormattedMessage id="agent.removeHistory.confirm" defaultMessage="Remove all" />
        </Button>
      </ConfirmDialog>
      <ConfirmDialog
        open={open3}
        onOpenChange={setOpen3}
        title={<FormattedMessage id="agent.stopDialog.title" defaultMessage="Stop agents" />}
        description={
          <FormattedMessage
            id="agent.stopDialog.description"
            defaultMessage="There are {count, number} agents running. Stop all of them, or just the current one?"
            values={{
              count: value15,
            }}
          />
        }
      >
        {memo4?.isRunning && (
          <Button
            variant="default"
            size="sm"
            className="text-xs"
            onClick={() => {
              callback2(memo4.id);
              setOpen3(false);
            }}
          >
            <FormattedMessage id="agent.stopDialog.stopCurrent" defaultMessage="Stop current" />
          </Button>
        )}
        <Button
          variant="default"
          size="sm"
          className="text-xs bg-zinc-800 dark:bg-zinc-200 text-zinc-200 dark:text-zinc-800"
          onClick={() => {
            for (let value20 of memo3) callback2(value20.id);
            setOpen3(false);
          }}
        >
          <FormattedMessage
            id="agent.stopDialog.stopAll"
            defaultMessage="Stop all {count, number}"
            values={{
              count: value15,
            }}
          />
        </Button>
      </ConfirmDialog>
    </section>
  );
});

export { ChatPanel };
