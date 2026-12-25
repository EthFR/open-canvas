import {
  B5n,
  FileIcon,
  FormattedMessage,
  H5n,
  KV,
  Lg,
  React,
  Tooltip,
  TooltipProvider,
  V5n,
  classNames,
  i1,
  kae,
  qV,
  useIntl,
} from "../runtime.js";

function ContextUsage({ usage, ...rest }) {
  let intl = useIntl(),
    { totalInput, outputTokens, contextTokens, contextWindow } = usage,
    value =
      contextWindow && contextTokens !== void 0 ? Math.min(1, contextTokens / contextWindow) : void 0;
  return (
    <button
      type="button"
      aria-label={intl.formatMessage({
        id: `agent.contextUsage.label`,
        defaultMessage: `Context usage`,
      })}
      title={
        value === void 0
          ? intl.formatMessage(
              {
                id: `agent.contextUsage.ringTitle`,
                defaultMessage: `Session · {input} in · {output} out`,
              },
              {
                input: KV(totalInput),
                output: KV(outputTokens),
              },
            )
          : intl.formatMessage(
              {
                id: `agent.contextUsage.ringTitleWithContext`,
                defaultMessage: `Session · {input} in · {output} out · context {fill, number, ::percent} full`,
              },
              {
                input: KV(totalInput),
                output: KV(outputTokens),
                fill: Math.round(value * 100) / 100,
              },
            )
      }
      className="group flex h-5 w-5 shrink-0 items-center justify-center rounded transition-[background-color,scale] duration-200 ease-spring hover:bg-black/5 active:scale-[0.96] data-[state=open]:bg-black/5 motion-reduce:transition-none dark:hover:bg-white/10 dark:data-[state=open]:bg-white/10"
      {...rest}
    >
      <svg
        viewBox="0 0 16 16"
        aria-hidden="true"
        className="h-3.5 w-3.5 -rotate-90 transition-transform duration-200 ease-spring group-data-[state=open]:scale-115 motion-reduce:transition-none"
      >
        <circle cx="8" cy="8" r="6" fill="none" strokeWidth="2.5" className="stroke-foreground/15" />
        {value !== void 0 && (
          <circle
            cx="8"
            cy="8"
            r="6"
            fill="none"
            strokeWidth="2.5"
            strokeLinecap="round"
            strokeDasharray={`${Math.max(0.6, value * H5n)} ${H5n}`}
            className={classNames(
              value > 0.95
                ? `stroke-red-400`
                : value > 0.8
                  ? `stroke-amber-400`
                  : `stroke-foreground/60`,
            )}
          />
        )}
      </svg>
    </button>
  );
}

function ContextUsageDetails({ totals, showCost }) {
  let intl = useIntl(),
    estimates = totals.estimates,
    items = [
      [intl.formatMessage(qV.skillDocs), estimates.skillDocs],
      [intl.formatMessage(qV.injectedContext), estimates.injectedContext],
      [intl.formatMessage(qV.userPrompts), estimates.userPrompts],
    ];
  for (let [value2, value3] of Object.entries(estimates.toolResults).sort(
    ([, value4], [, value5]) => value5 - value4,
  )) {
    let value4 = B5n[value2];
    items.push([
      value4
        ? intl.formatMessage(value4)
        : intl.formatMessage(
            {
              id: `agent.contextUsage.toolResults`,
              defaultMessage: `{tool} results`,
            },
            {
              tool: value2,
            },
          ),
      value3,
    ]);
  }
  items.push(
    [intl.formatMessage(qV.thinking), estimates.thinking],
    [intl.formatMessage(qV.replies), estimates.replies],
    [intl.formatMessage(qV.designCode), estimates.designCode],
  );
  let result = items.filter(([, value2]) => value2 > 0),
    result2 = result.reduce((total, [, value2]) => total + value2, 0),
    result3 = Math.max(0, (totals.contextTokens ?? result2) - result2);
  result3 > 0 && result.unshift([intl.formatMessage(qV.systemPrompt), result3]);
  let result4 = result.map(([value2, value3], index) => ({
      label: value2,
      value: value3,
      color: V5n[index % V5n.length],
    })),
    result5 = Math.max(totals.contextWindow ?? 0, totals.contextTokens ?? 0, result2 + result3),
    value =
      totals.contextWindow && totals.contextTokens !== void 0
        ? Math.round((totals.contextTokens / totals.contextWindow) * 100)
        : void 0,
    items2 = [
      [intl.formatMessage(qV.input), KV(totals.inputTokens)],
      [intl.formatMessage(qV.output), KV(totals.outputTokens)],
    ];
  totals.cacheReadInputTokens > 0 &&
    items2.push([intl.formatMessage(qV.cacheReads), KV(totals.cacheReadInputTokens)]);
  totals.cacheCreationInputTokens > 0 &&
    items2.push([intl.formatMessage(qV.cacheWrites), KV(totals.cacheCreationInputTokens)]);
  items2.push([intl.formatMessage(qV.modelRequests), intl.formatNumber(totals.modelRequests)]);
  showCost &&
    totals.totalCostUsd > 0 &&
    items2.push([
      intl.formatMessage(qV.estimatedCost),
      intl.formatNumber(totals.totalCostUsd, {
        style: `currency`,
        currency: `USD`,
        minimumFractionDigits: 2,
        maximumFractionDigits: 2,
      }),
    ]);
  return (
    <div className="flex flex-col gap-1 text-xxs text-foreground/50">
      <div className="mb-0.5 flex font-medium text-foreground/80">
        <FormattedMessage id="agent.contextUsage.title" defaultMessage="Context Usage" />
      </div>
      <div className="flex justify-between gap-4">
        <span>
          {value === void 0 ? (
            <FormattedMessage id="agent.contextUsage.contextContent" defaultMessage="Context content" />
          ) : (
            <FormattedMessage
              id="agent.contextUsage.percentFull"
              defaultMessage="{percent, number, ::percent} Full"
              values={{
                percent: value / 100,
              }}
            />
          )}
        </span>
        <span className="font-mono text-foreground/70">
          {totals.contextTokens !== void 0 && totals.contextWindow
            ? intl.formatMessage(
                {
                  id: `agent.contextUsage.tokensOfWindow`,
                  defaultMessage: `~{used} / {window} Tokens`,
                },
                {
                  used: KV(totals.contextTokens),
                  window: KV(totals.contextWindow),
                },
              )
            : intl.formatMessage(
                {
                  id: `agent.contextUsage.tokens`,
                  defaultMessage: `~{used} Tokens`,
                },
                {
                  used: KV(result2),
                },
              )}
        </span>
      </div>
      <div className="flex h-1.5 w-full gap-px overflow-hidden rounded-full bg-foreground/10">
        {result4.map((item) => (
          <div
            style={{
              width: `${(item.value / result5) * 100}%`,
              backgroundColor: item.color,
            }}
            key={item.label}
          />
        ))}
      </div>
      <div className="flex flex-col gap-0.5">
        {result4.map((item) => (
          <div className="flex items-center gap-1.5" key={item.label}>
            <span
              className="h-2 w-2 shrink-0 rounded-[3px]"
              style={{
                backgroundColor: item.color,
              }}
            />
            <span className="flex-1">{item.label}</span>
            <span className="font-mono text-foreground/70">
              {`~`}
              {KV(item.value)}
            </span>
          </div>
        ))}
      </div>
      <span className="mt-0.5 text-foreground/35">
        <FormattedMessage
          id="agent.contextUsage.estimateNote"
          defaultMessage="Estimated token usage is ~4 chars per token."
        />
      </span>
      <span className="text-foreground/35">
        <FormattedMessage
          id="agent.contextUsage.systemPromptNote"
          defaultMessage={`System prompt & tools derived from the reported context size.`}
        />
      </span>
      <div className="my-0.5 border-t border-foreground/10" />
      {items2.map(([value2, value3]) => (
        <div className="flex justify-between gap-4" key={value2}>
          <span>{value2}</span>
          <span className="font-mono text-foreground/70">{value3}</span>
        </div>
      ))}
    </div>
  );
}

var G5n = `border-border data-[side=top]:border-r data-[side=top]:border-b data-[side=bottom]:border-l data-[side=bottom]:border-t data-[side=left]:border-t data-[side=left]:border-r data-[side=right]:border-b data-[side=right]:border-l`;
function SuggestionGroups({ groups, selectedIndex, onSelect, onHighlight }) {
  let ref = React.useRef([]),
    [disabled, setDisabled] = React.useState(false);
  React.useEffect(() => {
    ref.current[selectedIndex]?.scrollIntoView({
      block: `nearest`,
    });
  }, [selectedIndex]);
  let number = 0,
    handleAction = (arg1) => {
      let value = number++,
        result = i1.default.basename(arg1.path),
        value2 = arg1.relativePath === void 0 ? `.` : i1.default.dirname(arg1.relativePath);
      return (
        <Tooltip
          content={arg1.path}
          className="max-w-80 break-all px-3.5 py-2.5 text-[11px] bg-popover text-popover-foreground border border-border drop-shadow-md"
          arrowClassName={G5n}
          disabled={disabled}
          key={arg1.path}
        >
          <button
            ref={(element) => {
              ref.current[value] = element;
            }}
            type="button"
            className={classNames(
              `w-full min-w-0 flex items-center gap-2 px-2 py-1.5 rounded text-left text-[12px]`,
              value === selectedIndex && `bg-accent text-accent-foreground`,
            )}
            onMouseEnter={() => onHighlight(value)}
            onMouseDown={(event) => {
              event.preventDefault();
              onSelect(arg1.path);
            }}
          >
            <FileIcon className="w-3.5 h-3.5 flex-shrink-0 text-muted-foreground" />
            <span className="min-w-0 truncate">{result}</span>
            {value2 !== `.` && (
              <span className="ml-auto min-w-0 shrink-[999] truncate pl-2 text-muted-foreground">
                {value2}
              </span>
            )}
          </button>
        </Tooltip>
      );
    };
  return (
    <div className="absolute bottom-full left-0 right-0 mb-1.5 z-50 rounded-md border border-border bg-popover text-popover-foreground shadow-md overflow-hidden">
      <TooltipProvider delay={800} timeout={0}>
        <div
          className="max-h-80 overflow-y-auto overflow-x-hidden p-1"
          onScroll={() => setDisabled(true)}
          onScrollEnd={() => setDisabled(false)}
        >
          {groups.map((item, index) => (
            <div className={classNames(index > 0 && `mt-1`)} key={item.id}>
              <div className="px-2 py-1.5 text-[10px] text-foreground/50 font-medium uppercase tracking-wide">
                {item.title}
              </div>
              {item.files.map(handleAction)}
            </div>
          ))}
        </div>
      </TooltipProvider>
    </div>
  );
}

function q5n(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, value = 2) {
  let result = kae(arg3.current, {
    event: arg1,
    orientation: arg4,
    loopFocus: arg5,
    rtl: arg6,
    cols: value,
    disabledIndices: arg7,
    minIndex: arg8,
    maxIndex: arg9,
    prevIndex: arg2 > arg9 ? arg8 : arg2,
    stopEvent: true,
  });
  return Lg(arg3.current, result) ? void 0 : result;
}

export { ContextUsage, ContextUsageDetails, SuggestionGroups, q5n };
