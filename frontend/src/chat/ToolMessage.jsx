import {
  ActivityIndicator,
  ChatMarkdown,
  ChatStrong,
  ChevronRightIcon,
  DisclosurePanel,
  DisclosureRoot,
  DisclosureTrigger,
  NJ,
  QuestionCard,
  RJ,
  React,
  TaskCard,
  ToolCall,
  brr,
  classNames,
  jsxRuntime,
  useIntl,
} from "../runtime.js";

var ToolQuestion = {
  ask_question: ({ messageId, input, onQuestionSubmit }) => (
    <QuestionCard messageId={messageId} input={input} onSubmit={onQuestionSubmit} />
  ),
  task: ({ messageId, input }) => <TaskCard messageId={messageId} input={input} />,
  generic: ({ messageId, toolUse, isStreaming }) => (
    <ToolCall messageId={messageId} toolUse={toolUse} isStreaming={isStreaming} />
  ),
};
function ToolMessage({ messageId, toolUse, onQuestionSubmit, isStreaming }) {
  let result = brr(toolUse),
    value = ToolQuestion[result.kind];
  return jsxRuntime.jsx(value, {
    messageId,
    input: result.input,
    toolUse,
    onQuestionSubmit,
    isStreaming,
  });
}

function ModelLabel({ name, modelDisplayName, className }) {
  return (
    <span className={classNames(`inline-flex items-center gap-1 min-w-0`, className)}>
      <span className="truncate">{name}</span>
      {modelDisplayName ? (
        <span className="truncate text-foreground/40 font-normal">{modelDisplayName}</span>
      ) : null}
    </span>
  );
}

var ThinkingBlock = (0, React.memo)(function ({ messageId, markdown, isStreaming, durationMs }) {
  let [value, value2] = RJ(messageId),
    expanded = value.expanded,
    result = ActivityIndicator(NJ(useIntl(), markdown, isStreaming, durationMs));
  return (
    <DisclosureRoot
      open={expanded}
      onOpenChange={(event) =>
        value2({
          expanded: event,
        })
      }
      className="t-acc text-[13px] leading-4.5 text-foreground/65"
      data-open={expanded}
    >
      <DisclosureTrigger className="flex w-full items-center gap-1.5 rounded-sm py-0.5 text-left text-foreground/60 hover:bg-zinc-100 hover:text-foreground/80 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring dark:hover:bg-zinc-800/70 tabular-nums">
        <span className="min-w-0 truncate">{result}</span>
        <ChevronRightIcon className="t-acc-chevron w-4 h-4 shrink-0" />
      </DisclosureTrigger>
      <DisclosurePanel className="t-acc-panel">
        <div className="t-acc-panel-inner min-w-0">
          <div className="mt-1 mb-1">
            <ChatMarkdown markdown={markdown} components={ChatStrong} isStreaming={isStreaming} />
          </div>
        </div>
      </DisclosurePanel>
    </DisclosureRoot>
  );
});

export { ModelLabel, ThinkingBlock, ToolMessage };
