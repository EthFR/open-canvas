import {
  BotIcon,
  ChatCode,
  ChevronRightIcon,
  ChevronsUpDownIcon,
  CircleCheckIcon,
  CircleQuestionMarkIcon,
  Crr,
  DisclosurePanel,
  DisclosureRoot,
  DisclosureTrigger,
  EditSummary,
  FormattedMessage,
  ImageOffIcon,
  InfoIcon,
  LoaderCircleIcon,
  MJ,
  Mu,
  PromptLink,
  RJ,
  React,
  ShieldAlertIcon,
  Streamdown,
  ToolLabel,
  Tooltip,
  Trr,
  WorkspaceContext,
  arr,
  cM,
  classNames,
  cnr,
  defineMessages,
  dnr,
  jsxRuntime,
  mn,
  useIntl,
} from "../runtime.js";

function PermissionRequest({ permissionRequest, onRespond, showWorkspaceTip, onSetWorkspaceFolder }) {
  let [value, value2] = cM(`claudeAutoPermissionMode`),
    intl = useIntl(),
    { toolName, input } = permissionRequest,
    value3 = mn(toolName) ?? toolName,
    value4 = input.file_path ?? input.command ?? input.blockedPath ?? void 0,
    value5 = typeof input.description == `string` ? input.description : void 0;
  value5 && !value5.endsWith(`.`) && (value5 += `.`);
  return (
    <div className="rounded-lg border border-amber-300 dark:border-amber-500/30 bg-amber-50 dark:bg-amber-500/10 p-2.5 text-xs">
      <div className="flex items-center gap-1.5 mb-1.5">
        <ShieldAlertIcon className="w-3.5 h-3.5 text-amber-600 dark:text-amber-400 shrink-0" />
        <span className="font-medium text-amber-800 dark:text-amber-200">
          <FormattedMessage id="agent.permission.title" defaultMessage="Permission Request" />
        </span>
      </div>
      <p className="text-foreground/70 mb-1">
        {value5 ? (
          <Tooltip
            className="max-w-xs"
            content={
              <jsxRuntime.Fragment>
                <span className="font-medium">{value3}</span>
                {value4 ? (
                  <jsxRuntime.Fragment>
                    {` `}
                    <span className="font-mono text-2xs break-all">{String(value4)}</span>
                  </jsxRuntime.Fragment>
                ) : null}
              </jsxRuntime.Fragment>
            }
          >
            <span className="text-foreground/90 cursor-default">{value5}</span>
          </Tooltip>
        ) : (
          <FormattedMessage
            id="agent.permission.wantsToUse"
            defaultMessage={`The agent wants to use <tool>{toolName}</tool>{hasDetail, select, true { on <target>{detail}</target>} other {}}`}
            values={{
              toolName: value3,
              hasDetail: value4 ? `true` : `false`,
              detail: value4 ? String(value4) : ``,
              tool: (arg1) => <span className="font-medium text-foreground/90">{arg1}</span>,
              target: (arg1) => (
                <span className="font-mono text-2xs text-foreground/80 break-all">{arg1}</span>
              ),
            }}
          />
        )}
      </p>
      <div className="flex items-center gap-1.5 mt-2">
        {!value && (
          <jsxRuntime.Fragment>
            <button
              type="button"
              className="inline-flex items-center gap-1 px-2.5 py-1 rounded-md text-xs font-medium bg-green-600/80 hover:bg-green-600 text-white transition-colors"
              onClick={() => {
                value2(true);
                onRespond?.(`switch-to-auto`);
              }}
            >
              <FormattedMessage id="agent.permission.switchToAuto" defaultMessage="Switch to Auto" />
              <Tooltip
                className="max-w-xs"
                content={intl.formatMessage({
                  id: `agent.permission.switchToAutoTooltip`,
                  defaultMessage: `Allows this request and switches Claude to auto permission mode, letting it approve future permission requests on its own. This setting is preserved for future sessions, change it in Settings → General.`,
                })}
              >
                <InfoIcon className="w-3 h-3 text-white/70" />
              </Tooltip>
            </button>
            <div className="h-4 w-px bg-amber-300 dark:bg-amber-500/30" />
          </jsxRuntime.Fragment>
        )}
        <button
          type="button"
          className="px-2.5 py-1 rounded-md text-xxs font-medium bg-green-600/80 hover:bg-green-600 text-white transition-colors"
          onClick={() => onRespond?.(`allow`)}
        >
          <FormattedMessage id="agent.permission.allow" defaultMessage="Allow" />
        </button>
        <button
          type="button"
          className="px-2.5 py-1 rounded-md text-xxs font-medium bg-zinc-600/80 hover:bg-zinc-600 text-white transition-colors"
          onClick={() => onRespond?.(`deny`)}
        >
          <FormattedMessage id="agent.permission.deny" defaultMessage="Deny" />
        </button>
      </div>
      {showWorkspaceTip && (
        <div className="mt-2 flex items-center gap-2 flex-wrap">
          <p className="text-xxs text-foreground/40">
            <FormattedMessage
              id="agent.permission.workspaceTip"
              defaultMessage="Tip: skip future permission requests by setting the repository folder."
            />
          </p>
          <button
            type="button"
            className="px-2 py-0.5 rounded-md text-2xs font-medium bg-zinc-700/60 hover:bg-zinc-700 text-white/90 transition-colors"
            onClick={() => onSetWorkspaceFolder?.()}
          >
            <FormattedMessage id="agent.permission.setRepository" defaultMessage="Set Repository" />
          </button>
        </div>
      )}
    </div>
  );
}

function QuestionCard({ messageId, input, onSubmit }) {
  let value =
      input.questions ||
      (input.question
        ? [
            {
              id: `1`,
              prompt: input.question,
            },
          ]
        : []),
    [value2, value3] = RJ(messageId),
    questionSelections = value2.questionSelections,
    value4 = value2.questionSubmitted || onSubmit == null,
    handleAction = (arg1, arg2, arg3) => {
      if (value4) return;
      let value5 = new Set(questionSelections[arg1]);
      arg3
        ? value5.has(arg2)
          ? value5.delete(arg2)
          : value5.add(arg2)
        : (value5.clear(), value5.add(arg2));
      value3({
        questionSelections: {
          ...questionSelections,
          [arg1]: value5,
        },
      });
    },
    handleClick = () => {
      if (!onSubmit || value4) return;
      let options = {
        questions: value.map((item, index) => ({
          question: item.prompt || item.header || input.title || `Question ${index + 1}`,
          header: item.header || input.title || ``,
          options: (item.options || []).map((item2) => ({
            label: item2.label,
            description: item2.description || ``,
          })),
          multiSelect: item.allow_multiple || false,
        })),
        answers: {},
      };
      value.forEach((item, index) => {
        let value5 = item.id || `q-${index}`,
          value6 = item.prompt || item.header || input.title || `Question ${index + 1}`,
          value7 = questionSelections[value5] || new Set();
        if (value7.size > 0 && item.options) {
          let result2 = item.options
            .filter((item2, index2) => {
              let value8 = item2.id || item2.label || `opt-${index2}`;
              return value7.has(value8);
            })
            .map((item2) => item2.label);
          options.answers[value6] = result2.join(`, `);
        }
      });
      value3({
        questionSubmitted: true,
      });
      onSubmit(options);
    },
    result = Object.values(questionSelections).some((item) => item.size > 0);
  return (
    <div className="flex w-full justify-start">
      <div className="w-full rounded-md px-2 py-1.5 text-[13px] border border-zinc-200 dark:border-zinc-700/50">
        <div className="flex items-center gap-1.5 mb-1.5">
          <CircleQuestionMarkIcon className="w-3 h-3 text-amber-600/70 dark:text-amber-400/70" />
          <span className="text-foreground/70 font-medium text-xxs">
            {input.title || <FormattedMessage id="agent.question.title" defaultMessage="Question" />}
          </span>
          {value4 && <CircleCheckIcon className="w-3 h-3 text-green-400 ml-auto" />}
        </div>
        <div className="flex flex-col gap-2">
          {value.map((item, index) => {
            let value5 = item.id || `q-${index}`;
            return (
              <div className="flex flex-col gap-1" key={value5}>
                {item.header && <p className="text-xxs text-foreground/50 font-medium">{item.header}</p>}
                <p className="text-xxs text-foreground/80 leading-tight">{item.prompt}</p>
                {item.options && item.options.length > 0 && (
                  <div className="flex flex-wrap gap-1 mt-0.5">
                    {item.options.map((item2, index2) => {
                      let value6 = item2.id || item2.label || `opt-${index2}`,
                        value7 = questionSelections[value5]?.has(value6) || false;
                      return (
                        <Tooltip className="max-w-xs" content={item2.description} key={value6}>
                          <button
                            type="button"
                            onClick={() => handleAction(value5, value6, item.allow_multiple || false)}
                            disabled={value4}
                            className={classNames(
                              `text-xxs px-1.5 py-0.5 rounded-full border transition-colors`,
                              !value4 && `hover:bg-zinc-300/60 dark:hover:bg-zinc-600/60`,
                              value7
                                ? `bg-amber-500/30 border-amber-400/50 text-amber-700 dark:text-amber-200`
                                : `bg-zinc-200/60 dark:bg-zinc-700/60 border-zinc-300/50 dark:border-zinc-600/30 text-foreground/70`,
                            )}
                          >
                            {item2.label}
                          </button>
                        </Tooltip>
                      );
                    })}
                    {item.allow_multiple && !value4 && (
                      <span className="text-xxs text-foreground/40 italic">
                        <FormattedMessage
                          id="agent.question.multiSelect"
                          defaultMessage="(multi-select)"
                        />
                      </span>
                    )}
                  </div>
                )}
              </div>
            );
          })}
        </div>
        {onSubmit && !value4 && (
          <div className="mt-2 pt-2 border-t border-zinc-200 dark:border-zinc-700/30">
            <button
              type="button"
              onClick={handleClick}
              disabled={!result}
              className={classNames(
                `w-full text-xxs py-1 rounded transition-colors`,
                result
                  ? `bg-amber-500/80 hover:bg-amber-500 text-white`
                  : `bg-zinc-200/50 dark:bg-zinc-700/50 text-foreground/40 cursor-not-allowed`,
              )}
            >
              <FormattedMessage id="agent.question.submit" defaultMessage="Submit Answer" />
            </button>
          </div>
        )}
      </div>
    </div>
  );
}

function TaskCard({ messageId, input }) {
  let [value, value2] = RJ(messageId);
  return (
    <div className="flex w-full justify-start">
      <div className="w-full rounded-md px-2 py-1.5 text-[13px] border border-zinc-200 dark:border-zinc-700/50">
        <div className="flex items-center gap-1.5 mb-1">
          <BotIcon className="w-3 h-3 text-violet-400/70" />
          <span className="text-foreground/70 font-medium text-xxs">
            <FormattedMessage id="agent.task.title" defaultMessage="Subagent Task" />
          </span>
          {input.model && input.model !== `inherit` && (
            <span className="text-3xs px-1 py-0.5 rounded bg-violet-500/20 text-violet-700 dark:text-violet-300/80 ml-auto">
              {input.model}
            </span>
          )}
        </div>
        <p className="text-2xs text-foreground/80 leading-tight mb-1">{input.description}</p>
        {input.tools && input.tools.length > 0 && (
          <div className="flex flex-wrap gap-1 mt-1">
            {input.tools.slice(0, 5).map((item) => (
              <span
                className="text-3xs px-1 py-0.5 rounded bg-zinc-200 dark:bg-zinc-700/50 text-foreground/60"
                key={item}
              >
                {item}
              </span>
            ))}
            {input.tools.length > 5 && (
              <span className="text-3xs text-foreground/40">
                <FormattedMessage
                  id="agent.task.moreTools"
                  defaultMessage="+{count, number} more"
                  values={{
                    count: input.tools.length - 5,
                  }}
                />
              </span>
            )}
          </div>
        )}
        {input.prompt && (
          <jsxRuntime.Fragment>
            <button
              type="button"
              onClick={() =>
                value2({
                  expanded: !value.expanded,
                })
              }
              className="text-3xs text-foreground/40 hover:text-foreground/60 mt-1.5 flex items-center gap-0.5"
            >
              <ChevronsUpDownIcon className="w-2.5 h-2.5" />
              {value.expanded ? (
                <FormattedMessage id="agent.task.hidePrompt" defaultMessage="Hide prompt" />
              ) : (
                <FormattedMessage id="agent.task.showPrompt" defaultMessage="Show prompt" />
              )}
            </button>
            {value.expanded && (
              <pre className="font-mono text-3xs text-foreground/50 whitespace-pre-wrap break-all overflow-x-auto max-h-24 overflow-y-auto mt-1 pt-1 border-t border-zinc-200 dark:border-zinc-700/30">
                {input.prompt}
              </pre>
            )}
          </jsxRuntime.Fragment>
        )}
      </div>
    </div>
  );
}

function krr(arg1) {
  if (arg1.type !== `image`) return;
  let value = arg1.source?.data == null ? arg1 : arg1.source;
  if (value.data != null && (value.data !== `` || value.chatImage != null))
    return {
      data: value.data,
      mediaType: arg1.source?.media_type ?? arg1.mimeType ?? `image/png`,
      chatImage: value.chatImage,
    };
}

function ChatImage({ data, mediaType, chatImage, alt: alt2, className, onLoad }) {
  let context = React.useContext(WorkspaceContext),
    [state, setState] = React.useState(data === `` ? void 0 : data),
    [state2, setState2] = React.useState(false),
    value = data === `` ? state : data,
    value2 = value != null;
  React.useEffect(() => {
    if (value2 || chatImage == null || context == null) return;
    let value3 = false;
    context.loadMessageData(chatImage).then(
      (result) => {
        value3 || (result == null ? setState2(true) : setState(result));
      },
      (result) => {
        value3 || (Mu(result), setState2(true));
      },
    );
    return () => {
      value3 = true;
    };
  }, [value2, chatImage, context]);
  return value == null ? (
    <div
      role="img"
      aria-label={alt2}
      className={classNames(
        className,
        `flex w-full h-24 items-center justify-center gap-1.5 text-xxs text-foreground/50`,
      )}
    >
      {state2 || chatImage == null ? (
        <jsxRuntime.Fragment>
          <ImageOffIcon className="h-3.5 w-3.5" />
          <span>
            <FormattedMessage id="agent.chat.imageUnavailable" defaultMessage="Image unavailable" />
          </span>
        </jsxRuntime.Fragment>
      ) : (
        <LoaderCircleIcon className="h-3.5 w-3.5 animate-spin" />
      )}
    </div>
  ) : (
    <img src={`data:${mediaType};base64,${value}`} alt={alt2} onLoad={onLoad} className={className} />
  );
}

function jrr(arg1) {
  let currentTarget = arg1.currentTarget,
    result = Math.max(window.devicePixelRatio, 1);
  currentTarget.style.width = `${currentTarget.naturalWidth / result}px`;
}

var Mrr = defineMessages({
  imageAlt: {
    id: `agent.tool.outputImageAlt`,
    defaultMessage: `Tool output`,
  },
});
var ChatMessageBody = {
  p: ({ children }) => <p className="mb-1 text-foreground/70">{children}</p>,
  a: PromptLink,
  code: ({ children }) => (
    <code className="bg-zinc-200 dark:bg-zinc-700/50 px-1 py-0.5 rounded text-3xs">{children}</code>
  ),
  pre: ({ children }) => (
    <pre className="bg-zinc-100 dark:bg-zinc-800 p-2 rounded my-1 overflow-x-auto text-3xs">
      {children}
    </pre>
  ),
  table: ({ children }) => (
    <div className="overflow-x-auto my-1">
      <table className="min-w-full border-collapse border border-zinc-300 dark:border-zinc-600 text-3xs">
        {children}
      </table>
    </div>
  ),
  thead: ({ children }) => <thead className="bg-zinc-200 dark:bg-zinc-700">{children}</thead>,
  tbody: ({ children }) => <tbody>{children}</tbody>,
  tr: ({ children }) => <tr className="border-b border-zinc-300 dark:border-zinc-600">{children}</tr>,
  th: ({ children }) => (
    <th className="px-1.5 py-0.5 text-left font-semibold border border-zinc-300 dark:border-zinc-600">
      {children}
    </th>
  ),
  td: ({ children }) => (
    <td className="px-1.5 py-0.5 border border-zinc-300 dark:border-zinc-600">{children}</td>
  ),
};
var ChatMessageContent = {
  ...ChatMessageBody,
  p: ({ children }) => <p className="mb-1 text-zinc-400/80">{children}</p>,
};
function ToolMarkdown({ markdown, isError }) {
  return (
    <div className="text-2xs leading-relaxed">
      <Streamdown
        rehypePlugins={arr}
        mode="static"
        className="space-y-0"
        components={isError ? ChatMessageContent : ChatMessageBody}
      >
        {markdown}
      </Streamdown>
    </div>
  );
}

function ToolOutput({ output, isError }) {
  return Array.isArray(output) ? (
    <div className="flex flex-col gap-2">
      {output.map((item, index) =>
        item.type === `text` && item.text ? (
          <ToolMarkdown markdown={item.text} key={`text-${index}-${item.text.slice(0, 20)}`} />
        ) : null,
      )}
    </div>
  ) : typeof output == `string` ? (
    <ToolMarkdown markdown={output} isError={isError} />
  ) : (
    <pre
      className={classNames(
        `font-mono text-2xs whitespace-pre-wrap break-all overflow-x-auto max-h-40 overflow-y-auto`,
        isError ? `text-zinc-400/80` : `text-foreground/60`,
      )}
    >
      {JSON.stringify(output, null, 2)}
    </pre>
  );
}

function ToolInput({ input }) {
  return (
    <pre className="font-mono text-2xs text-foreground/60 whitespace-pre-wrap break-all overflow-x-auto max-h-40 overflow-y-auto mt-0.5">
      {Trr(input)}
    </pre>
  );
}

function ToolCall({ messageId, toolUse, isStreaming }) {
  let intl = useIntl(),
    [value, value2] = RJ(messageId),
    expanded = value.expanded,
    value3 = Array.isArray(toolUse.output)
      ? toolUse.output.map(krr).filter((item) => item !== void 0)
      : [],
    value4 = Array.isArray(toolUse.output)
      ? toolUse.output.filter((item) => krr(item) === void 0)
      : toolUse.output,
    value5 = toolUse.output !== void 0 && toolUse.output !== null,
    value6 = value5 && (!Array.isArray(value4) || value4.length > 0),
    value7 = mn(toolUse.name) === `execute` ? toolUse.input : void 0,
    value8 =
      (!isStreaming && value5 && Crr(intl, toolUse)) ||
      dnr(toolUse) ||
      cnr(intl, toolUse.name, isStreaming || !value5, toolUse.input),
    result = MJ(toolUse.name),
    value9 = typeof value7?.input == `string` && value7.input !== `` ? value7.input : void 0,
    value10 = Array.isArray(value7?.edits)
      ? value7.edits.filter(
          (item) =>
            typeof item == `object` &&
            !!item &&
            typeof item.find == `string` &&
            typeof item.replace == `string`,
        )
      : void 0;
  return (
    <DisclosureRoot
      open={expanded}
      onOpenChange={(event) =>
        value2({
          expanded: event,
        })
      }
      className="t-acc agent-tool w-full text-[13px]"
      data-open={expanded}
    >
      <DisclosureTrigger
        className="flex w-full min-w-0 items-center gap-1.5 rounded py-1 text-left text-foreground/70 hover:text-foreground focus-visible:focus-ring"
        title={value8}
      >
        {jsxRuntime.jsx(result, {
          "aria-hidden": true,
          className: `w-3.5 h-3.5 shrink-0 text-foreground/50`,
        })}
        <span className="font-normal text-[13px] truncate">
          {isStreaming || !value5 ? <ToolLabel>{value8}</ToolLabel> : value8}
        </span>
        {!isStreaming && value5 && !toolUse.isError && (
          <CircleCheckIcon className="w-3 h-3 shrink-0 text-green-400" />
        )}
        <ChevronRightIcon className="t-acc-chevron w-4 h-4 shrink-0" />
      </DisclosureTrigger>
      <DisclosurePanel className="t-acc-panel">
        <div className="t-acc-panel-inner min-w-0">
          <div
            className={classNames(
              `mt-1 rounded-md py-2 border`,
              toolUse.isError ? `border-zinc-500/50` : `border-zinc-200 dark:border-zinc-700/50`,
            )}
          >
            {value3.length > 0 && (
              <div className="px-2.5 pb-1 flex flex-col gap-2">
                {value3.map((item, index) => (
                  <ChatImage
                    data={item.data}
                    mediaType={item.mediaType}
                    chatImage={item.chatImage}
                    alt={intl.formatMessage(Mrr.imageAlt)}
                    onLoad={jrr}
                    className="self-center w-auto h-auto max-w-full rounded border border-zinc-200 dark:border-zinc-700/50"
                    key={`img-${index}`}
                  />
                ))}
              </div>
            )}
            {value6 && (
              <div
                className={classNames(
                  `px-2.5 pb-1 overflow-y-auto max-h-[150px]`,
                  value3.length > 0 && `mt-2 pt-2 border-t border-zinc-200 dark:border-zinc-700/30`,
                )}
              >
                <ToolOutput output={value4} isError={toolUse.isError} />
              </div>
            )}
            <div
              className={classNames(
                `px-2.5 pb-1`,
                (value3.length > 0 || value6) &&
                  `mt-2 pt-2 border-t border-zinc-200 dark:border-zinc-700/30`,
              )}
            >
              <span className="text-3xs text-foreground/40 uppercase tracking-wide">
                {value9 === void 0 ? (
                  value10?.length ? (
                    <FormattedMessage id="agent.tool.edits" defaultMessage="Edits" />
                  ) : (
                    <FormattedMessage
                      id="agent.tool.input"
                      defaultMessage="Input"
                      description="Heading over the input an agent passed to a tool"
                    />
                  )
                ) : (
                  <FormattedMessage id="agent.tool.script" defaultMessage="Script" />
                )}
              </span>
              {value9 === void 0 ? (
                value10?.length ? (
                  <EditSummary edits={value10} />
                ) : (
                  <ToolInput input={toolUse.input} />
                )
              ) : (
                <ChatCode code={value9} />
              )}
            </div>
          </div>
        </div>
      </DisclosurePanel>
    </DisclosureRoot>
  );
}

export { ChatImage, PermissionRequest, QuestionCard, TaskCard, ToolCall, krr };
