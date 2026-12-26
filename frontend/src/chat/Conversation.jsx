import { ReviewSummary } from "./CanvasAgents.jsx";
import {
  ActivityTurn,
  AgentName,
  Button,
  ChatContext,
  ChatMessage,
  ChevronDownIcon,
  DialogDescriptionSlot,
  FJ,
  Fi,
  FormattedMessage,
  IJ,
  ModalContent,
  ModalDescription,
  ModalHeader,
  ModalTitle,
  PI,
  Qtr,
  React,
  Tr,
  UsageMessage,
  WorkspaceContext,
  _ir,
  air,
  classNames,
  fa,
  frr,
  gir,
  hir,
  i1,
  jsxRuntime,
  lir,
  pir,
  urr,
  useIntl,
  vir,
  xrr,
  yir,
  zE,
} from "../runtime.js";

function Conversation({
  ref,
  conversation,
  isVisible,
  runStartedAt,
  agentType,
  modelDisplayName,
  showWorkspaceTip,
  onQuestionSubmit,
  onPermissionResponse,
  onOpenTerminal,
  onSetWorkspaceFolder,
  fullscreen,
}) {
  let intl = useIntl(),
    ref2 = React.useRef(null),
    ref3 = React.useRef(true),
    ref4 = React.useRef(isVisible);
  ref4.current = isVisible;
  let messages = conversation.messages,
    context = React.useContext(ChatContext);
  if (context == null) throw Error(`MessageRowStatesContext is missing`);
  let [state] = React.useState(() => new Map()),
    [state2] = React.useState(() => new Map()),
    [state3, setState] = React.useState(0),
    result = pir(messages, conversation.isRunning, context, state, state3),
    key = result.findLast((arg1) => arg1.kind === 4)?.key,
    ref5 = React.useRef(key);
  ref5.current !== key &&
    ((ref5.current = key), key !== void 0 && state2.set(key, performance.now() + vir));
  let value = messages[messages.length - 1],
    callback = React.useCallback(
      (arg1) => {
        let result4 = air(arg1),
          value3 = context.get(result4) ?? xrr;
        value3.expanded || state2.set(arg1, performance.now() + vir);
        context.set(result4, {
          ...value3,
          expanded: !value3.expanded,
        });
        setState((arg12) => arg12 + 1);
      },
      [context, state2],
    ),
    ref6 = React.useRef(result);
  ref6.current = result;
  let callback2 = React.useCallback((arg1) => ref6.current[arg1].key, [result.length]),
    context2 = React.useContext(WorkspaceContext),
    result2 = PI({
      count: result.length,
      onChange: (event) => {
        let value3 = event.getVirtualItems()[0];
        context2 != null &&
          (event.scrollDirection === `backward` || yir(event)) &&
          value3 != null &&
          value3.index < _ir &&
          conversation.history.olderCursor != null &&
          context2.loadMessages(conversation.id);
      },
      getScrollElement: () => ref2.current,
      estimateSize: (arg1) => hir(result[arg1]),
      getItemKey: callback2,
      rangeExtractor: gir,
      overscan: 10,
      paddingStart: fullscreen ? urr : 12,
      paddingEnd: fullscreen ? 44 : 0,
      anchorTo: `end`,
      followOnAppend: true,
      scrollEndThreshold: 60,
      directDomUpdates: true,
      useFlushSync: false,
      useCachedMeasurements: !isVisible,
    });
  React.useLayoutEffect(() => {
    result2.scrollToEnd();
  }, [result2]);
  let olderCursor = conversation.history.olderCursor,
    id2 = conversation.id;
  React.useLayoutEffect(() => {
    context2 != null && isVisible && olderCursor != null && yir(result2) && context2.loadMessages(id2);
  }, [context2, id2, olderCursor, isVisible, result2]);
  React.useLayoutEffect(() => {
    let firstElementChild = ref2.current?.firstElementChild;
    if (!isVisible || firstElementChild == null) return;
    let result4 = Array.from(firstElementChild.children, (arg1) => ({
      index: result2.indexFromElement(arg1),
      height: arg1.offsetHeight,
    }));
    for (let { index, height } of result4) result2.resizeItem(index, height);
    ref3.current && result2.scrollToEnd();
  }, [isVisible, result2]);
  React.useEffect(() => {
    let value3 = ref2.current,
      value4;
    if (value3 != null) {
      let clientHeight = value3.clientHeight;
      value4 = new ResizeObserver(() => {
        if (!ref4.current || value3.clientHeight === 0) return;
        let value5 = clientHeight;
        clientHeight = value3.clientHeight;
        clientHeight !== value5 && ref3.current && result2.scrollToEnd();
      });
      value4.observe(value3);
    }
    return () => {
      value4?.disconnect();
    };
  }, [result2]);
  let [state4, setState2] = React.useState(true);
  React.useEffect(() => {
    let value3 = ref2.current;
    if (value3 == null) return;
    let handleAction3 = () => {
      ref4.current &&
        value3.clientHeight !== 0 &&
        ((ref3.current =
          value3.scrollHeight - value3.scrollTop - value3.clientHeight <=
          result2.options.scrollEndThreshold),
        setState2(ref3.current));
    };
    handleAction3();
    value3.addEventListener(`scroll`, handleAction3, {
      passive: true,
    });
    let value4 = new ResizeObserver(handleAction3);
    value4.observe(value3);
    value3.firstElementChild != null && value4.observe(value3.firstElementChild);
    return () => {
      value3.removeEventListener(`scroll`, handleAction3);
      value4.disconnect();
    };
  }, [result2]);
  React.useImperativeHandle(
    ref,
    () => ({
      scrollToEnd: () => result2.scrollToEnd(),
    }),
    [result2],
  );
  let value2 = messages.length - 1;
  for (; value2 > 0 && !lir(messages[value2]); ) value2--;
  let id3 = messages[value2]?.id,
    result3 = performance.now(),
    handleAction = (arg1, arg2) => (
      <ChatMessage
        message={arg1}
        isLastMessage={arg1 === value}
        canAnswerQuestion={arg2 === id3}
        onQuestionSubmit={onQuestionSubmit}
        onPermissionResponse={onPermissionResponse}
        onOpenTerminal={onOpenTerminal}
        agentType={agentType}
        showWorkspaceTip={showWorkspaceTip}
        onSetWorkspaceFolder={onSetWorkspaceFolder}
      />
    ),
    handleAction2 = (arg1, arg2) => {
      switch (arg1.kind) {
        case 2:
          return {
            content: (
              <AgentName
                name={conversation.profile.name}
                modelDisplayName={modelDisplayName}
                color={conversation.profile.color}
                runStartedAt={arg1.run.isRunning ? runStartedAt : void 0}
                isVisible={isVisible}
              />
            ),
            padding: arg2?.kind === 3 ? `pb-0.5 in-data-chat-fullscreen:pb-2` : `pb-1.5`,
          };
        case 4:
          return {
            content: (
              <div
                className={
                  (state2.get(arg1.key) ?? 0) > result3
                    ? `animate-in fade-in slide-in-from-top-1 duration-240 ease-(--acc-ease) motion-reduce:animate-none`
                    : void 0
                }
              >
                <UsageMessage
                  runKey={arg1.runKey}
                  conversationId={conversation.id}
                  usageMessage={arg1.usage}
                />
              </div>
            ),
            padding: `pb-3`,
          };
        case 3:
          return {
            content: <ActivityTurn turn={arg1.turn} onToggle={callback} />,
            padding: arg1.turn.expanded && arg1.turn.stepCount > 0 ? `pb-1` : `pb-2`,
          };
        case 1: {
          let value3 = (state2.get(arg1.turnKey) ?? 0) > result3;
          return {
            content: (
              <div
                className={classNames(
                  `ml-1.5 border-l border-foreground/10 pl-[13px]`,
                  !arg1.last && `pb-2`,
                )}
              >
                <div
                  className={
                    value3
                      ? `animate-in fade-in fill-mode-both duration-240 ease-(--acc-ease) motion-reduce:animate-none`
                      : void 0
                  }
                  style={
                    value3
                      ? {
                          animationDelay: `${Math.min(arg1.index, 8) * 24}ms`,
                        }
                      : void 0
                  }
                >
                  {handleAction(arg1.message)}
                </div>
              </div>
            ),
            padding: arg1.last ? `pb-3` : ``,
          };
        }
        case 0:
          return {
            content: handleAction(arg1.message, arg1.turnKey),
            padding: arg2?.kind === 4 ? `pb-1.5 in-data-chat-fullscreen:pb-3` : `pb-3`,
          };
        default:
          return arg1;
      }
    };
  return (
    <jsxRuntime.Fragment>
      <div
        ref={ref2}
        className={classNames(
          `overflow-y-auto overflow-x-hidden h-full select-text`,
          fullscreen
            ? `[scrollbar-gutter:stable_both-edges] px-1.5`
            : `[scrollbar-gutter:stable] mr-1 pl-3.5 pr-1`,
        )}
      >
        <div
          ref={result2.containerRef}
          className={classNames(`relative w-full`, fullscreen && `mx-auto`)}
          style={fullscreen ? IJ : void 0}
          data-pencil-allow-chat-clipboard
        >
          {result2.getVirtualItems().map((item) => {
            let { content, padding } = handleAction2(result[item.index], result[item.index + 1]);
            return (
              <div
                data-index={item.index}
                ref={result2.measureElement}
                className={classNames(`absolute left-0 top-0 flex w-full flex-col`, padding)}
                key={item.key}
              >
                {content}
              </div>
            );
          })}
        </div>
      </div>
      {isVisible && <ReviewSummary conversation={conversation} />}
      {fullscreen && (
        <div
          aria-hidden
          className="pointer-events-none absolute inset-x-0 bottom-0"
          style={{
            height: frr,
            background: `linear-gradient(to top, var(--canvas-bg), transparent)`,
          }}
        />
      )}
      {!state4 && (
        <button
          type="button"
          onClick={() => result2.scrollToEnd()}
          className={classNames(
            `absolute left-1/2 -translate-x-1/2 z-10 p-1 rounded-full bg-zinc-700/80 hover:bg-zinc-600 text-white shadow-md transition-colors`,
            fullscreen ? `bottom-4` : `bottom-2`,
          )}
          aria-label={intl.formatMessage({
            id: `agent.chat.scrollToBottom`,
            defaultMessage: `Scroll to bottom`,
          })}
        >
          <ChevronDownIcon className="w-3.5 h-3.5" />
        </button>
      )}
    </jsxRuntime.Fragment>
  );
}

var xir = 200;
function Sir(arg1, arg2) {
  return arg2.title || arg1.formatMessage(zE(arg2) === 0 ? FJ.newAgent : FJ.designAgent);
}

function Cir(arg1) {
  if (Tr(arg1)) return;
  let result = Fi.from(arg1);
  if (result?.scheme !== `file:`) return;
  let result2 = i1.default.basename(i1.default.dirname(result.path));
  if (!(result2 === `` || Qtr(result2))) return decodeURIComponent(result2);
}

function wir(arg1) {
  let result = fa(arg1),
    result2 = Cir(arg1);
  return result2 == null ? result : `${result2} · ${result}`;
}

function Tir(arg1, arg2, arg3, arg4) {
  let value = new Set();
  for (let value2 of arg2)
    value2.isRunning && value2.parentConversationId && value.add(value2.parentConversationId);
  let items = [];
  for (let value2 of arg3)
    zE(value2) > 0 &&
      items.push({
        id: value2.id,
        title: Sir(arg1, value2),
        subtitle: value2.startingFile == null ? void 0 : wir(value2.startingFile),
        fileURI: value2.startingFile,
        folder: arg4[value2.id],
        lastUpdatedAt: value2.lastUpdatedAt,
        isRunning: value2.isRunning || value.has(value2.id),
      });
  return items;
}

function ConfirmDialog({ open, onOpenChange, title, description, children }) {
  return (
    <DialogDescriptionSlot open={open} onOpenChange={onOpenChange}>
      <ModalContent
        className="sm:max-w-sm !slide-in-from-top-0 !slide-in-from-left-0 !slide-out-to-top-0 !slide-out-to-left-0"
        onOpenAutoFocus={(event) => event.preventDefault()}
      >
        <ModalHeader className="space-y-0">
          <ModalTitle className="text-base">{title}</ModalTitle>
          <ModalDescription className="text-[13px] leading-snug mt-1">{description}</ModalDescription>
        </ModalHeader>
        <div className="flex items-center gap-2 pt-2">
          <Button variant="outline" size="sm" className="text-xs" onClick={() => onOpenChange(false)}>
            <FormattedMessage id="agent.dialog.cancel" defaultMessage="Cancel" />
          </Button>
          <div className="flex-1" />
          {children}
        </div>
      </ModalContent>
    </DialogDescriptionSlot>
  );
}

export { ConfirmDialog, Conversation, Sir, Tir, xir };
