import {
  $Yt,
  Button,
  ChevronRightIcon,
  FormattedMessage,
  KV,
  MJ,
  ModelLabel,
  RJ,
  React,
  ToolLabel,
  Tooltip,
  Vt,
  WorkspaceContext,
  ZYt,
  classNames,
  defineMessages,
  hnr,
  jsxRuntime,
  mnr,
  t6,
  useIntl,
} from "../runtime.js";

function UsageDetails({ startedAt, isVisible }) {
  let intl = useIntl(),
    [state, setState] = React.useState(Date.now);
  React.useEffect(() => {
    if (!isVisible) return;
    setState(Date.now());
    let result2 = setInterval(() => setState(Date.now()), 1e3);
    return () => clearInterval(result2);
  }, [isVisible]);
  let result = Math.max(0, Math.floor((state - startedAt) / 1e3));
  return (
    <span className="shrink-0 whitespace-nowrap text-xs font-normal text-foreground/65 tabular-nums">
      {mnr(intl, result)}
    </span>
  );
}

var BJ = defineMessages({
  cost: {
    id: `agent.usage.cost`,
    defaultMessage: `Cost`,
  },
  inputTokens: {
    id: `agent.usage.inputTokens`,
    defaultMessage: `Input tokens`,
  },
  outputTokens: {
    id: `agent.usage.outputTokens`,
    defaultMessage: `Output tokens`,
  },
  cacheReads: {
    id: `agent.usage.cacheReads`,
    defaultMessage: `Cache reads`,
  },
  cacheWrites: {
    id: `agent.usage.cacheWrites`,
    defaultMessage: `Cache writes`,
  },
  contextUsed: {
    id: `agent.usage.contextUsed`,
    defaultMessage: `Context used`,
  },
  modelTurns: {
    id: `agent.usage.modelTurns`,
    defaultMessage: `Model turns`,
  },
});
function FeedbackButtons({ conversationId, messageId, feedback, onBadRating }) {
  let intl = useIntl(),
    context = React.useContext(WorkspaceContext),
    handleAction = (arg1) => {
      context?.rateRun(conversationId, messageId, arg1);
      arg1 === Vt.Bad ? onBadRating(feedback.rating !== Vt.Bad) : onBadRating(false);
    },
    items = [
      [
        Vt.Good,
        intl.formatMessage({
          id: `agent.chat.feedback.good`,
          defaultMessage: `Good result`,
          description: `Tooltip for a thumbs-up button that rates an agent run to train the model`,
        }),
        $Yt,
      ],
      [
        Vt.Bad,
        intl.formatMessage({
          id: `agent.chat.feedback.bad`,
          defaultMessage: `Bad result`,
          description: `Tooltip for a thumbs-down button that rates an agent run to train the model`,
        }),
        ZYt,
      ],
    ];
  return (
    <div className="flex shrink-0 items-center gap-0.5">
      {items.map(([value, value2, value3]) => {
        let value4 = feedback.rating === value;
        return (
          <Tooltip content={value2} key={value}>
            <button
              type="button"
              onClick={() => handleAction(value)}
              aria-label={value2}
              aria-pressed={value4}
              className={classNames(
                `flex size-5 items-center justify-center rounded-sm transition-colors hover:bg-foreground/5 focus-visible:focus-ring dark:hover:bg-foreground/10`,
                value4 ? `text-foreground/80` : `text-foreground/40 hover:text-foreground/70`,
              )}
            >
              {jsxRuntime.jsx(value3, {
                className: `size-3.5`,
                fill: value4 ? `currentColor` : `none`,
              })}
            </button>
          </Tooltip>
        );
      })}
    </div>
  );
}

function FeedbackDialog({ conversationId, messageId, onClose }) {
  let intl = useIntl(),
    context = React.useContext(WorkspaceContext),
    [state, setState] = React.useState(``),
    handleAction = () => {
      let result = state.trim();
      result && context?.rateRun(conversationId, messageId, Vt.Bad, result);
      onClose();
    };
  return (
    <form
      className="mt-1 mb-0.5 flex items-center gap-1.5"
      onSubmit={(event) => {
        event.preventDefault();
        handleAction();
      }}
    >
      <input
        autoFocus
        value={state}
        onChange={(event) => setState(event.target.value)}
        onKeyDown={(event) => {
          event.key === `Escape` && (event.preventDefault(), onClose());
        }}
        placeholder={intl.formatMessage({
          id: `agent.chat.feedback.commentPlaceholder`,
          defaultMessage: `What went wrong? (optional)`,
          description: `Placeholder of the field that explains a thumbs-down rating of an agent run`,
        })}
        aria-label={intl.formatMessage({
          id: `agent.chat.feedback.commentLabel`,
          defaultMessage: `What went wrong`,
          description: `Accessible name of the field that explains a thumbs-down rating of an agent run`,
        })}
        className="h-6 min-w-0 flex-1 rounded-sm border border-input bg-transparent px-2 text-[13px] text-foreground placeholder:text-foreground/40 focus-visible:focus-ring"
      />
      <Button type="submit" variant="outline" size="sm" className="text-xs">
        <FormattedMessage
          id="agent.chat.feedback.send"
          defaultMessage="Send"
          description="Sends the comment explaining a thumbs-down rating"
        />
      </Button>
    </form>
  );
}

var AgentName = (0, React.memo)(function ({ name, modelDisplayName, color, runStartedAt, isVisible }) {
  return (
    <div className="flex h-5 min-w-0 items-center gap-1.5">
      <span className="flex w-3.5 shrink-0 justify-center">
        <span
          className="size-2 rounded-full"
          style={{
            backgroundColor: t6([...color, 1]),
          }}
        />
      </span>
      <ModelLabel
        name={name}
        modelDisplayName={modelDisplayName}
        className="text-xs in-data-chat-fullscreen:text-[calc(14px*var(--agent-text-scale))] in-data-chat-fullscreen:gap-2 font-medium text-foreground"
      />
      {runStartedAt !== void 0 && (
        <UsageDetails startedAt={runStartedAt} isVisible={isVisible} key={runStartedAt} />
      )}
    </div>
  );
});
var UsageMessage = (0, React.memo)(function ({ runKey, conversationId, usageMessage }) {
  let intl = useIntl(),
    [value, value2] = RJ(`${runKey}:usage`),
    expanded = value.expanded,
    usage = usageMessage.usage,
    feedback = usageMessage.feedback,
    items = [];
  usage &&
    (usage.totalCostUsd > 0 &&
      items.push([
        BJ.cost,
        intl.formatNumber(usage.totalCostUsd, {
          style: `currency`,
          currency: `USD`,
          minimumFractionDigits: 4,
          maximumFractionDigits: 4,
        }),
      ]),
    items.push([BJ.inputTokens, KV(usage.inputTokens)]),
    items.push([BJ.outputTokens, KV(usage.outputTokens)]),
    items.push([BJ.cacheReads, KV(usage.cacheReadInputTokens)]),
    items.push([BJ.cacheWrites, KV(usage.cacheCreationInputTokens)]),
    usage.contextTokens !== void 0 &&
      items.push([
        BJ.contextUsed,
        usage.contextWindow
          ? intl.formatMessage(
              {
                id: `agent.usage.contextOfWindow`,
                defaultMessage: `{used} of {total}`,
              },
              {
                used: KV(usage.contextTokens),
                total: KV(usage.contextWindow),
              },
            )
          : KV(usage.contextTokens),
      ]),
    usage.numTurns > 0 && items.push([BJ.modelTurns, intl.formatNumber(usage.numTurns)]));
  return (
    <div className="t-acc flex flex-col" data-open={expanded}>
      <div className="flex h-5 min-w-0 items-center gap-1.5">
        {usage && (
          <button
            type="button"
            onClick={() =>
              value2({
                expanded: !expanded,
              })
            }
            aria-expanded={expanded}
            className="flex shrink-0 select-none items-center gap-0.5 rounded-sm text-xs in-data-chat-fullscreen:text-[13px] text-foreground/50 transition-colors hover:text-foreground/80 focus-visible:focus-ring tabular-nums"
          >
            <FormattedMessage
              id="agent.chat.workedFor"
              defaultMessage="Worked for {duration}"
              values={{
                duration: hnr(intl, usage.durationMs),
              }}
            />
            <ChevronRightIcon className="t-acc-chevron size-3.5" />
          </button>
        )}
        {feedback && (
          <div className="ml-auto">
            <FeedbackButtons
              conversationId={conversationId}
              messageId={usageMessage.id}
              feedback={feedback}
              onBadRating={(event) =>
                value2({
                  feedbackCommentOpen: event,
                })
              }
            />
          </div>
        )}
      </div>
      {items.length > 0 && (
        <div className="t-acc-panel">
          <div className="t-acc-panel-inner min-w-0">
            <div className="mt-1 mb-0.5 flex max-w-[240px] flex-col gap-0.5 text-[13px] text-foreground/50">
              {items.map(([value3, value4]) => (
                <div className="flex justify-between gap-4" key={value3.id}>
                  <span>{intl.formatMessage(value3)}</span>
                  <span className="font-mono text-foreground/70">{value4}</span>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}
      {feedback && value.feedbackCommentOpen && (
        <FeedbackDialog
          conversationId={conversationId}
          messageId={usageMessage.id}
          onClose={() =>
            value2({
              feedbackCommentOpen: false,
            })
          }
        />
      )}
    </div>
  );
});
function ActivityIndicator(value) {
  return value.animate ? <ToolLabel>{value.text}</ToolLabel> : value.text;
}

function ToolNames({ toolNames }) {
  return toolNames === `` ? null : (
    <span aria-hidden className="flex shrink-0 items-center gap-0.5">
      {toolNames
        .split(
          `
`,
        )
        .map((item) => {
          let result = MJ(item);
          return jsxRuntime.jsx(
            result,
            {
              className: `size-3.5`,
            },
            item,
          );
        })}
    </span>
  );
}

export { ActivityIndicator, AgentName, ToolNames, UsageMessage };
