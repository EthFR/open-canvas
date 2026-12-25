import {
  ActivityIndicator,
  Attachments,
  Axn,
  ChatContext,
  ChatMarkdown,
  CheckIcon,
  ChevronRightIcon,
  CircleIcon,
  CopyIcon,
  Eqt,
  FormattedMessage,
  IJ,
  MJ,
  Mu,
  PermissionRequest,
  PromptHistoryList,
  Qj,
  React,
  TextChip,
  ThinkingBlock,
  ToolMessage,
  ToolNames,
  Tooltip,
  WrenchIcon,
  XIcon,
  brr,
  classNames,
  hnr,
  jsxRuntime,
  krr,
  tnr,
  useIntl,
  wrr,
  yln,
  ynr,
} from "../runtime.js";

var ActivityTurn = (0, React.memo)(function ({ turn, onToggle }) {
  let intl = useIntl(),
    value;
  if (turn.isRunning) {
    let result = ynr(intl, turn.current),
      value2 = result.icon ?? Eqt;
    value = (
      <span className="flex min-w-0 items-center gap-1.5">
        {jsxRuntime.jsx(value2, {
          "aria-hidden": true,
          className: `size-3.5 shrink-0 text-foreground/50`,
        })}
        <span className="truncate">{ActivityIndicator(result)}</span>
      </span>
    );
  } else {
    let value2;
    value2 =
      turn.toolCount > 0
        ? intl.formatMessage(
            {
              id: `agent.activity.toolCalls`,
              defaultMessage: `{count, plural, one {# tool call} other {# tool calls}}`,
            },
            {
              count: turn.toolCount,
            },
          )
        : turn.thinkingMs > 0
          ? intl.formatMessage(
              {
                id: `agent.chat.thoughtFor`,
                defaultMessage: `Thought for {duration}`,
              },
              {
                duration: hnr(intl, turn.thinkingMs),
              },
            )
          : intl.formatMessage(
              {
                id: `agent.activity.steps`,
                defaultMessage: `{count, plural, one {# step} other {# steps}}`,
              },
              {
                count: turn.stepCount,
              },
            );
    value = (
      <span className="flex min-w-0 items-center gap-1.5">
        <span className="text-foreground/50">
          <ToolNames toolNames={turn.toolNames} />
        </span>
        <span className="truncate">{value2}</span>
      </span>
    );
  }
  return (
    <div className="t-acc" data-open={turn.expanded}>
      <button
        type="button"
        onClick={() => onToggle(turn.key)}
        aria-expanded={turn.expanded}
        className="group flex w-full min-w-0 select-none items-center gap-1.5 rounded py-1 text-left text-[13px] text-foreground/60 transition-colors hover:text-foreground focus-visible:focus-ring"
      >
        {value}
        {turn.isRunning ? (
          turn.toolCount > 0 && (
            <span className="ml-auto flex shrink-0 items-center gap-1.5">
              <span className="flex items-center gap-1 text-xs text-foreground/40 tabular-nums transition-colors group-hover:text-foreground">
                <WrenchIcon aria-hidden className="size-3" />
                {intl.formatNumber(turn.toolCount)}
              </span>
              <ChevronRightIcon className="t-acc-chevron size-4" />
            </span>
          )
        ) : (
          <ChevronRightIcon className="t-acc-chevron size-4 shrink-0" />
        )}
      </button>
    </div>
  );
});
function CopyPromptButton({ text }) {
  let intl = useIntl(),
    [state, setState] = React.useState(false);
  React.useEffect(() => {
    if (!state) return;
    let result2 = setTimeout(() => setState(false), 1500);
    return () => clearTimeout(result2);
  }, [state]);
  let handleClick = async () => {
      try {
        await Axn(text);
        setState(true);
      } catch (error) {
        Mu(error);
        Qj.error(
          intl.formatMessage({
            id: `agent.chat.copyPromptFailed`,
            defaultMessage: `Failed to copy prompt`,
          }),
        );
      }
    },
    result = intl.formatMessage({
      id: `agent.chat.copyPrompt`,
      defaultMessage: `Copy`,
    });
  return (
    <Tooltip content={result}>
      <button
        type="button"
        onClick={handleClick}
        aria-label={result}
        className={classNames(
          `absolute -bottom-1.5 -right-1.5 flex size-5 items-center justify-center rounded-full border border-zinc-200 bg-white text-foreground/60 shadow-sm transition-[opacity,scale,color,background-color] duration-150 ease-out hover:bg-zinc-50 hover:text-foreground active:scale-90 focus-visible:scale-100 focus-visible:opacity-100 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring group-hover/user-message:scale-100 group-hover/user-message:opacity-100 motion-reduce:transition-none dark:border-zinc-700 dark:bg-zinc-800 dark:hover:bg-zinc-700`,
          state ? `scale-100 opacity-100` : `scale-75 opacity-0`,
        )}
      >
        <CopyIcon
          className={classNames(
            `absolute size-2.5 transition-[opacity,scale,rotate] duration-200 ease-out motion-reduce:transition-none`,
            state && `-rotate-45 scale-50 opacity-0`,
          )}
        />
        <CheckIcon
          strokeWidth={2.5}
          className={classNames(
            `absolute size-2.5 transition-[opacity,scale,rotate] duration-300 ease-[cubic-bezier(0.34,1.56,0.64,1)] motion-reduce:transition-none`,
            !state && `rotate-45 scale-50 opacity-0`,
          )}
        />
      </button>
    </Tooltip>
  );
}

var ChatMessage = (0, React.memo)(function ({
  message,
  compact = false,
  isLastMessage,
  canAnswerQuestion,
  onQuestionSubmit,
  onPermissionResponse,
  onOpenTerminal,
  agentType,
  showWorkspaceTip,
  onSetWorkspaceFolder,
}) {
  let intl = useIntl(),
    value = message.role === `user`,
    value2 = message.role === `tool`,
    value3 = message.status === `streaming`,
    result = tnr(
      message.thinking ? `` : message.text,
      message.role === `assistant` && value3 && !message.thinking,
      !isLastMessage,
    );
  if (message.stopped)
    return (
      <div className="w-full text-center text-xxs italic text-foreground/40 py-1">
        <FormattedMessage id="agent.chat.stoppedByUser" defaultMessage="Agent stopped by user." />
      </div>
    );
  if (message.permissionRequest)
    return (
      <PermissionRequest
        permissionRequest={message.permissionRequest}
        onRespond={onPermissionResponse ? (arg1) => onPermissionResponse(message.id, arg1) : void 0}
        showWorkspaceTip={showWorkspaceTip}
        onSetWorkspaceFolder={onSetWorkspaceFolder}
      />
    );
  if (value2 && message.toolUse) {
    let value5 = brr(message.toolUse).kind === `ask_question`;
    return (
      <ToolMessage
        messageId={message.id}
        toolUse={message.toolUse}
        onQuestionSubmit={
          value5 && canAnswerQuestion && onQuestionSubmit
            ? (arg1) => onQuestionSubmit(message.id, arg1)
            : void 0
        }
        isStreaming={value3}
      />
    );
  }
  let value4 = message.files?.filter((arg1) => !arg1.hidden);
  return (
    <div className="font-chat flex flex-col w-full gap-1.5">
      {value ? (
        <jsxRuntime.Fragment>
          {value4 && value4.length > 0 && <Attachments messageId={message.id} files={value4} />}
          {message.text && (
            <div className="group/user-message relative max-w-[85%] self-end">
              <div
                className={classNames(
                  `whitespace-pre-wrap break-words text-[13px] leading-5 text-foreground transition-[background-color] duration-(--chat-fullscreen-duration,0ms) ease-(--chat-fullscreen-easing)`,
                  compact
                    ? `rounded-xl bg-zinc-200 px-3 py-1.5 dark:bg-zinc-700`
                    : `rounded-[18px] px-4 py-3 bg-zinc-100 in-data-chat-fullscreen:bg-zinc-200/60 dark:bg-zinc-700/50 dark:in-data-chat-fullscreen:bg-zinc-700/50`,
                )}
              >
                <TextChip text={message.displayText ?? message.text} />
              </div>
              <CopyPromptButton text={message.displayText ?? message.text} />
            </div>
          )}
        </jsxRuntime.Fragment>
      ) : (
        <div className="w-full text-[13px] leading-5 in-data-chat-fullscreen:text-[14px] in-data-chat-fullscreen:leading-[22px] text-foreground/80">
          {message.agentError ? (
            <div className="pt-1.5 text-xs font-bold text-yellow-600 dark:text-yellow-500">
              {agentType === `claude` || agentType === `codex` ? (
                <FormattedMessage
                  id="agent.error.title"
                  defaultMessage="Oops, something went wrong with {agentName}!"
                  values={{
                    agentName: agentType === `claude` ? `Claude Code` : `Codex`,
                  }}
                />
              ) : (
                <FormattedMessage
                  id="agent.error.titleGeneric"
                  defaultMessage="Oops, something went wrong with your coding agent!"
                />
              )}
            </div>
          ) : null}
          {message.agentError ? (
            <p className="mb-2.5 mt-2.5 text-foreground/70">
              {wrr(intl, message.agentError, agentType)}
            </p>
          ) : null}
          {message.thinking ? (
            <ThinkingBlock
              messageId={message.id}
              markdown={message.text}
              isStreaming={value3}
              durationMs={message.thinkingDurationMs}
            />
          ) : (
            <ChatMarkdown markdown={result} components={PromptHistoryList} isStreaming={value3} />
          )}
          {message.agentError && agentType !== `pi` && onOpenTerminal ? (
            <div className="flex items-center gap-1.5 mt-2">
              <button
                type="button"
                className="rounded-md px-1.5 py-0.5 text-xxs transition-colors bg-zinc-600 hover:bg-zinc-700 dark:bg-zinc-300 dark:hover:bg-zinc-500 text-white dark:text-zinc-800"
                onClick={() => onOpenTerminal(agentType)}
              >
                {agentType ? (
                  <FormattedMessage
                    id="agent.error.openAgent"
                    defaultMessage="Open {agentName}"
                    values={{
                      agentName: agentType.charAt(0).toUpperCase() + agentType.slice(1),
                    }}
                  />
                ) : (
                  <FormattedMessage id="agent.error.openTerminal" defaultMessage="Open Terminal" />
                )}
              </button>
              <span className="text-xxs text-foreground/70">
                <FormattedMessage
                  id="agent.error.troubleshootInTerminal"
                  defaultMessage="in terminal to troubleshoot."
                />
              </span>
            </div>
          ) : null}
        </div>
      )}
    </div>
  );
});
function MessageContent({ message, onQuestionSubmit, onPermissionResponse, onSetWorkspaceFolder }) {
  let [state] = React.useState(() => new Map());
  return (
    <ChatContext.Provider value={state}>
      <ChatMessage
        compact
        message={message}
        isLastMessage
        canAnswerQuestion
        onQuestionSubmit={onQuestionSubmit}
        onPermissionResponse={onPermissionResponse}
        showWorkspaceTip={false}
        onSetWorkspaceFolder={onSetWorkspaceFolder}
      />
    </ChatContext.Provider>
  );
}

function ProviderStatus({ providerName, providerUrl, status, fullscreen, onDismiss }) {
  let intl = useIntl(),
    value = status.status === `outage` ? `text-orange-500` : `text-yellow-500`;
  return (
    <div
      className={classNames(
        `flex-shrink-0 mt-1 mb-2.5 flex h-8 items-center px-2 rounded-[calc(var(--radius-island)-10px)] border border-yellow-500/25 bg-yellow-500/10 text-[11px] text-foreground/80`,
        fullscreen ? `mx-auto w-[calc(100%-32px)]` : `mx-2.5`,
      )}
      style={fullscreen ? IJ : void 0}
    >
      <div className="flex items-center gap-1.5 min-w-0 w-full">
        <CircleIcon className={classNames(`w-2.5 h-2.5 fill-current shrink-0`, value)} />
        <span className="truncate min-w-0 flex-1">
          <FormattedMessage
            id="agent.providerStatus.notice"
            defaultMessage="{providerName} status: {description}"
            values={{
              providerName,
              description: status.description,
            }}
          />
        </span>
        <a
          href={status.incidentUrl ?? providerUrl}
          target="_blank"
          rel="noopener noreferrer"
          className="text-[10px] text-foreground/60 hover:text-foreground underline underline-offset-2 shrink-0"
        >
          <FormattedMessage id="agent.providerStatus.view" defaultMessage="View status" />
        </a>
        <button
          type="button"
          onClick={onDismiss}
          aria-label={intl.formatMessage({
            id: `agent.providerStatus.dismiss`,
            defaultMessage: `Dismiss status notice`,
          })}
          className="ml-auto shrink-0 rounded p-0.5 text-foreground/50 hover:text-foreground hover:bg-yellow-500/20"
        >
          <XIcon className="w-3 h-3" />
        </button>
      </div>
    </div>
  );
}

function air(arg1) {
  return `${arg1}:turn`;
}

function oir(arg1) {
  return arg1.usage !== void 0;
}

function sir(arg1) {
  return arg1.permissionRequest || arg1.agentError || arg1.stopped || arg1.unavailable !== void 0
    ? true
    : arg1.toolUse != null && brr(arg1.toolUse).kind === `ask_question`;
}

function cir(arg1) {
  return (
    arg1.role === `assistant` &&
    !arg1.thinking &&
    arg1.toolUse == null &&
    !arg1.agentError &&
    arg1.text !== ``
  );
}

function lir(arg1) {
  return arg1.role === `user`;
}

function uir(arg1, arg2, arg3) {
  for (let value = arg3 - 1; value >= arg2; value--) {
    let value2 = arg1[value];
    if (!(value2.usage || value2.stopped)) return cir(value2) ? value : -1;
  }
  return -1;
}

function dir(arg1, arg2, arg3, arg4, arg5) {
  let items = [],
    id2 = arg1[arg2].id,
    value = arg2;
  if (
    (lir(arg1[arg2]) &&
      (items.push({
        kind: 0,
        key: id2,
        message: arg1[arg2],
        turnKey: id2,
      }),
      value++),
    value === arg3 && !arg4)
  )
    return items;
  let value2 = arg4 ? -1 : uir(arg1, value, arg3),
    options = {
      key: id2,
      isRunning: arg4,
    },
    items2 = [],
    handleAction = (arg12) => ({
      key: arg12,
      isRunning: false,
      expanded: arg5.get(air(arg12))?.expanded ?? false,
      stepCount: 0,
      toolCount: 0,
      thinkingMs: 0,
      toolNames: ``,
    }),
    result = handleAction(id2),
    items3 = [],
    value3 = new Set(),
    handleAction2 = (arg12) => {
      result.isRunning = arg12;
      let value4 = items2[items2.length - 1],
        value5 = value4?.kind === 0 && value4.message.status === `streaming`;
      (result.stepCount > 0 || (arg12 && !value5)) &&
        items2.push({
          kind: 3,
          key: `${result.key}:activity`,
          turn: result,
        });
      for (let number = 0; number < items3.length; number++) {
        let value6 = items3[number];
        value6.kind === 1 && (value6.last = items3[number + 1]?.kind !== 1);
        items2.push(value6);
      }
    };
  for (let value4 = value; value4 < arg3; value4++) {
    let value5 = arg1[value4];
    if ((value5.usage && (options.usage = value5), !oir(value5))) {
      if (arg4 && cir(value5) && !sir(value5))
        (handleAction2(false),
          items2.push({
            kind: 0,
            key: value5.id,
            message: value5,
            turnKey: id2,
          }),
          (result = handleAction(value5.id)),
          (items3 = []),
          (value3 = new Set()));
      else if (((result.current = value5), value4 === value2 || sir(value5)))
        items3.push({
          kind: 0,
          key: value5.id,
          message: value5,
          turnKey: id2,
        });
      else {
        if (value5.toolUse) {
          result.toolCount++;
          let result2 = MJ(value5.toolUse.name);
          value3.size < 3 &&
            !value3.has(result2) &&
            (value3.add(result2),
            (result.toolNames +=
              result.toolNames === `` ? value5.toolUse.name : `\n${value5.toolUse.name}`));
        }
        value5.thinking && (result.thinkingMs += value5.thinkingDurationMs ?? 0);
        result.expanded &&
          items3.push({
            kind: 1,
            key: value5.id,
            message: value5,
            turnKey: result.key,
            index: result.stepCount,
            last: false,
          });
        result.stepCount++;
      }
    }
  }
  if ((handleAction2(arg4), !arg4 && items2.length === 0 && options.usage === void 0)) return items;
  items.push({
    kind: 2,
    key: `${id2}:header`,
    run: options,
  });
  for (let value4 of items2) items.push(value4);
  !arg4 &&
    options.usage &&
    items.push({
      kind: 4,
      key: `${id2}:footer`,
      runKey: id2,
      usage: options.usage,
    });
  return items;
}

function fir(arg1, arg2, arg3, arg4) {
  if (arg1.length !== arg4 - arg3) return false;
  for (let value = arg3; value < arg4; value++) if (arg1[value - arg3] !== arg2[value]) return false;
  return true;
}

function pir(arg1, arg2, arg3, arg4, arg5) {
  let items = [],
    number = 0;
  for (; number < arg1.length; ) {
    let value = number + 1;
    for (; value < arg1.length && !lir(arg1[value]); ) value++;
    let id2 = arg1[number].id,
      value2 = arg2 && value === arg1.length,
      result = arg4.get(id2);
    (result != null &&
      result.isRunning === value2 &&
      result.version === arg5 &&
      fir(result.messages, arg1, number, value)) ||
      ((result = {
        messages: arg1.slice(number, value),
        isRunning: value2,
        version: arg5,
        rows: dir(arg1, number, value, value2, arg3),
      }),
      arg4.set(id2, result));
    for (let value3 of result.rows) items.push(value3);
    number = value;
  }
  return items;
}

function mir(arg1) {
  switch (arg1.role) {
    case `user`:
      return 52 + (arg1.displayText ?? arg1.text).length * 0.63;
    case `assistant`:
      return arg1.thinking ? 46 : 30 + arg1.text.length * 0.69;
    case `tool`: {
      let output = arg1.toolUse?.output;
      if (Array.isArray(output)) {
        for (let value of output) if (krr(value) !== void 0) return 194;
      }
      return 42;
    }
    case `system`:
      return 36;
    default:
      return arg1.role;
  }
}

function hir(arg1) {
  switch (arg1.kind) {
    case 2:
      return 26;
    case 3:
      return 34;
    case 4:
      return 32;
    case 0:
    case 1:
      return mir(arg1.message);
    default:
      return arg1;
  }
}

function gir(arg1) {
  let result = yln(arg1),
    value = arg1.count - 1;
  value >= 0 && result[result.length - 1] !== value && result.push(value);
  return result;
}

var _ir = 5;
var vir = 400;
function yir(arg1) {
  let value = arg1.scrollRect?.height ?? 0;
  return value > 0 && arg1.getTotalSize() <= value;
}

export {
  ActivityTurn,
  ChatMessage,
  MessageContent,
  ProviderStatus,
  _ir,
  air,
  cir,
  gir,
  hir,
  lir,
  pir,
  sir,
  vir,
  yir,
};
