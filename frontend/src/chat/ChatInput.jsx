import {
  ArrowUpIcon,
  AttachmentPicker,
  BB,
  BuildingComplexIcon,
  CheckIcon,
  ChevronRightIcon,
  ContextUsage,
  ContextUsageDetails,
  CuboidIcon,
  Cwt,
  Cxn,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuTrigger,
  Dxn,
  Exn,
  FileIcon,
  FlaskConicalIcon,
  FormattedMessage,
  GitRefPicker,
  GlobeIcon,
  GoodiesDialog,
  Gwt,
  HintContent,
  HintRoot,
  HintTrigger,
  IpcSingleton,
  Jbn,
  L5n,
  LayoutGridIcon,
  LockIcon,
  Logger,
  MemoEditorContent,
  MessageCircleWarningIcon,
  ModelSelector,
  ModelSelectorMenu,
  Mu,
  Oxn,
  PaletteIcon,
  PaperclipIcon,
  PlusIcon,
  Popover,
  PopoverAnchor,
  PopoverContent,
  PopoverTrigger,
  Pw,
  Qj,
  React,
  RocketIcon,
  Select,
  SelectContent,
  SelectItem,
  SelectPopupWrapper,
  SelectTrigger,
  SelectValue,
  SkillsMenu,
  SquareIcon,
  SuggestionGroups,
  Tin,
  Tooltip,
  TriangleAlertIcon,
  Txn,
  V8n,
  VSn,
  XIcon,
  Xbn,
  Xj,
  Yt,
  Zbn,
  cM,
  classNames,
  defineMessages,
  gn,
  hwt,
  jsxRuntime,
  npt,
  oxn,
  platform,
  pn,
  q8n,
  so,
  t6,
  useAnalytics,
  useAppShell,
  useIntl,
  useOptionalSceneManager,
  wL,
  wxn,
  zSn,
} from "../runtime.js";

var agentInputLogger = new Logger(`editor:agent-input`);
var vH = defineMessages({
  createPlaceholder: {
    id: `agent.input.createPlaceholder`,
    defaultMessage: `Create, plan or research... @ to attach, / for skills`,
  },
  dropFiles: {
    id: `agent.input.dropFiles`,
    defaultMessage: `Drop files here…`,
  },
});
var pCn = Xj({
  id: `agent.input.removeFile`,
  defaultMessage: `Remove {name}`,
});
var yH = defineMessages({
  splitWork: {
    id: `agent.input.parallel.splitWork`,
    defaultMessage: `Divide and conquer`,
  },
  splitWorkDescription: {
    id: `agent.input.parallel.splitWorkDescription`,
    defaultMessage: `Agents split the work`,
  },
  sideBySide: {
    id: `agent.input.parallel.sideBySide`,
    defaultMessage: `Build separate versions`,
  },
  sideBySideDescription: {
    id: `agent.input.parallel.sideBySideDescription`,
    defaultMessage: `Make variations in parallel`,
  },
});
var mCn = defineMessages({
  layout: {
    id: `agent.input.iterate.layout`,
    defaultMessage: `Layout`,
  },
  layoutDescription: {
    id: `agent.input.iterate.layoutDescription`,
    defaultMessage: `Explore various layout directions while preserving visual style in each iteration.`,
  },
  style: {
    id: `agent.input.iterate.style`,
    defaultMessage: `Style`,
  },
  styleDescription: {
    id: `agent.input.iterate.styleDescription`,
    defaultMessage: `Explore various visual styles with a new design direction in each iteration.`,
  },
  creative: {
    id: `agent.input.iterate.creative`,
    defaultMessage: `Creative`,
  },
  creativeDescription: {
    id: `agent.input.iterate.creativeDescription`,
    defaultMessage: `Build on a detail from the last design and draw on unexpected sources to take it in a new direction.`,
  },
});
var hCn = 6;
var gCn = `flex min-h-8 items-center justify-center gap-1.5 rounded-md border border-border dark:border-foreground/10 px-2 text-[13px]/4 text-muted-foreground hover:bg-control focus-visible:focus-ring aria-pressed:border-transparent dark:aria-pressed:border-transparent aria-pressed:bg-control-hover aria-pressed:font-medium aria-pressed:text-foreground`;
var _Cn = 120;
var vCn = `pencil-agent-multimodel-models`;
var yCn = `pencil-agent-parallel-mode`;
function bCn() {
  try {
    let item = localStorage.getItem(yCn);
    if (item === `side-by-side` || item === `split`) return item;
  } catch {}
  return `split`;
}

function xCn() {
  try {
    let item = localStorage.getItem(vCn);
    if (!item) return {};
    let result = JSON.parse(item),
      options = {};
    for (let [value, value2] of Object.entries(result)) {
      let result2 = Number(value);
      result2 >= 2 && result2 <= 6 && value2 && (options[result2] = value2);
    }
    return options;
  } catch {
    return {};
  }
}

function SCn(arg1, arg2) {
  let parallelAgentMultiplier = arg1.parallelAgentMultiplier,
    value = arg2?.parallelMode ?? bCn(),
    value2;
  if (value === `side-by-side` && parallelAgentMultiplier > 1) {
    let value3 = arg1.getActiveModelIdWithFallback() ?? ``,
      value4 = arg2?.parallelAgentModels ?? xCn();
    value2 = Array.from(
      {
        length: parallelAgentMultiplier,
      },
      (arg12, arg22) => {
        let value5 = arg22 + 1;
        return value5 === 1 ? value3 : (value4[value5] ?? value3);
      },
    );
  }
  return {
    agentMultiplier: parallelAgentMultiplier,
    parallelMode: value,
    agentModels: value2,
  };
}

function bH(arg1, arg2) {
  if (arg1) return arg2.find((item) => item.id === arg1)?.displayName;
}

function CCn(arg1) {
  return arg1.getText({
    blockSeparator: `
`,
  });
}

function wCn(arg1) {
  return ECn(arg1, /(?:^|\s)(?:\/|\$(?!\p{N}))(?! )([\p{L}\p{M}\p{N}_ -]*)$/u);
}

function TCn(arg1) {
  return ECn(arg1, /(?:^|\s)@([^\s@]*)$/);
}

function ECn(arg1, arg2) {
  let { $from, empty } = arg1.state.selection;
  if (!empty || !$from.parent.isTextblock) return;
  let result = $from.parent.textBetween(0, $from.parentOffset, void 0, `￼`),
    result2 = arg2.exec(result);
  if (!result2) return;
  let value = result2[1];
  return {
    query: value,
    from: $from.pos - value.length - 1,
    to: $from.pos,
  };
}

function DCn(arg1) {
  let items = [];
  for (let number = 0; number < arg1.length; number++) {
    let value = arg1[number];
    number < 10
      ? items.push({
          path: value.path,
          label: value.properties.resolved.name ?? Pw(value.type),
          icon: hwt(value.type),
        })
      : items.push({
          path: value.path,
        });
  }
  return {
    type: `nodes`,
    nodes: items,
  };
}

function OCn(arg1, arg2) {
  if (arg1.type !== arg2.type) return false;
  switch (arg1.type) {
    case `dom-element`: {
      let value = arg2;
      return arg1.selector === value.selector;
    }
    case `nodes`: {
      let value = arg2;
      return (
        arg1.nodes.length === value.nodes.length &&
        arg1.nodes.every((item, index) => item.path === value.nodes[index].path)
      );
    }
    case `skill`:
    case `style`: {
      let value = arg2;
      return arg1.name === value.name;
    }
    case `file`: {
      let value = arg2;
      return arg1.path === value.path;
    }
    default:
      return arg1;
  }
}

function IterateSelector({ designCount, onSetDesignCount, iterateMode, onSetIterateMode }) {
  let intl = useIntl(),
    id2 = React.useId(),
    result = Array.from(
      {
        length: hCn,
      },
      (arg1, arg2) => ({
        value: arg2,
        label:
          arg2 === 0
            ? intl.formatMessage({
                id: `agent.input.iterate.off`,
                defaultMessage: `Off`,
              })
            : intl.formatNumber(arg2),
      }),
    );
  return (
    <div className="space-y-2.5">
      <div className="flex items-center justify-between gap-4">
        <div className="min-w-0">
          <label htmlFor={id2} className="text-[13px]/4 font-semibold">
            <FormattedMessage
              id="agent.input.iterate.exploreVariations"
              defaultMessage="Explore multiple variations one by one"
            />
          </label>
          <p className="mt-1 text-[13px]/4 text-muted-foreground">
            <FormattedMessage
              id="agent.input.iterate.description"
              defaultMessage="Could result in a deeper exploration"
            />
          </p>
        </div>
        <Select
          value={designCount - 1}
          items={result}
          onValueChange={(event) => {
            event != null && onSetDesignCount(event + 1);
          }}
        >
          <SelectTrigger id={id2} size="sm" className="w-auto min-w-14 shrink-0 rounded-md">
            <SelectValue />
          </SelectTrigger>
          <SelectPopupWrapper align="end" alignItemWithTrigger={false}>
            <SelectContent className="pointer-events-auto min-w-(--anchor-width)">
              {result.map(({ value, label }) => (
                <SelectItem value={value} key={value}>
                  {label}
                </SelectItem>
              ))}
            </SelectContent>
          </SelectPopupWrapper>
        </Select>
      </div>
      <fieldset className="grid grid-cols-3 gap-1.5">
        <legend className="sr-only">
          <FormattedMessage id="agent.input.iterate.mode" defaultMessage="Iteration mode" />
        </legend>
        {Yt.map((item) => (
          <Tooltip
            className="w-60 space-y-2 rounded-xl border border-border bg-popover p-3 text-popover-foreground"
            content={
              <jsxRuntime.Fragment>
                {item !== `creative` && (
                  <img
                    src={`/images/iterate-${item}.jpg`}
                    alt=""
                    className="aspect-video w-full rounded-md"
                  />
                )}
                <p className="text-[13px] leading-snug">
                  {intl.formatMessage(mCn[`${item}Description`])}
                </p>
              </jsxRuntime.Fragment>
            }
            key={item}
          >
            <button
              type="button"
              aria-pressed={designCount > 1 && iterateMode === item}
              onClick={() => {
                onSetIterateMode(item);
                designCount === 1 && onSetDesignCount(2);
              }}
              className={gCn}
            >
              {intl.formatMessage(mCn[item])}
            </button>
          </Tooltip>
        ))}
      </fieldset>
    </div>
  );
}

var ChatInput = (0, React.memo)(function ({
  input,
  inputRef,
  editorRef,
  forceMultiline = false,
  canSendMessage,
  modelsLoading,
  inputHasText,
  isRunning,
  onStop,
  onSubmit,
  onOpenFilePicker,
  onOpenWorkspaceAttach,
  onOpenBrowser,
  modelChangeWarning,
  modelPickerDisabled,
  activeModelDisplayName,
  effectiveModelID,
  onModelChange,
  claudeModels,
  codexModels,
  cursorModels,
  piModelsByProvider,
  statusIndicator,
  agentMultiplier,
  maxParallelAgents,
  premiumImageModelsEnabled,
  onSetAgentMultiplier,
  parallelAgentMode,
  onSetParallelAgentMode,
  parallelAgentModels,
  onSetParallelAgentModel,
  onResetToSameModels,
  agentProfileTemplates,
  allSupportedModels,
  designCount,
  onSetDesignCount,
  iterateMode,
  onSetIterateMode,
  effortByModel,
  onSetEffort,
  onOpenStylePicker,
  onPickSkill,
  onCloseAutoFocus,
  onOpenAgentSettings,
  onUpgrade,
  onModelSelectorOpen,
  contextUsage,
  gitWorkspaceKey,
}) {
  let intl = useIntl(),
    [open, setOpen] = React.useState(false),
    [open2, setOpen2] = React.useState(false),
    [value, value2] = cM(`surpriseMe`),
    [state, setState] = React.useState(0),
    [state2, setState2] = React.useState(false),
    value3 = forceMultiline || state2,
    analytics = useAnalytics(),
    { account } = useAppShell(),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    value4 = !!input;
  React.useLayoutEffect(() => {
    let value6 = ref.current,
      value7 = ref2.current;
    if (!value4 || !value6 || !value7 || forceMultiline) return;
    let handleAction3 = () => {
      let value10 = inputRef?.current,
        value11 = editorRef?.current;
      if (!value10 || !value11) return;
      if (value11.state.doc.childCount > 1) {
        setState2(true);
        return;
      }
      let result2 = Number.parseFloat(getComputedStyle(value6).columnGap),
        value12 =
          (value6.firstElementChild?.getBoundingClientRect().width ?? 0) +
          (value6.lastElementChild?.getBoundingClientRect().width ?? 0),
        result3 = Math.max(0, value6.clientWidth - value12 - result2 * 2);
      if (result3 < _Cn) {
        setState2(true);
        return;
      }
      let result4 = value10.cloneNode(true);
      result4.setAttribute(`aria-hidden`, `true`);
      result4.inert = true;
      Object.assign(result4.style, {
        position: `absolute`,
        visibility: `hidden`,
        pointerEvents: `none`,
        width: `max-content`,
        maxHeight: `none`,
      });
      value6.appendChild(result4);
      let height = result4.getBoundingClientRect().height;
      result4.style.width = `${result3}px`;
      setState2(result4.getBoundingClientRect().height > height + 1);
      result4.remove();
    };
    handleAction3();
    let value8 = new ResizeObserver(handleAction3);
    value8.observe(value6);
    for (let value10 of value6.children) value8.observe(value10);
    let value9 = new MutationObserver(handleAction3);
    value9.observe(value7, {
      childList: true,
      characterData: true,
      subtree: true,
    });
    return () => {
      value8.disconnect();
      value9.disconnect();
    };
  }, [value4, forceMultiline, inputRef, editorRef]);
  let memo = React.useMemo(
      () => new Set(allSupportedModels.map((item) => item.id)),
      [allSupportedModels],
    ),
    handleAction = (arg1) => {
      if (arg1 === 1) return effectiveModelID;
      let value6 = parallelAgentModels[arg1];
      return value6 && memo.has(value6) ? value6 : effectiveModelID;
    },
    handleAction2 = (arg1) => bH(handleAction(arg1), allSupportedModels) ?? activeModelDisplayName,
    value5 = designCount - 1,
    result = intl.formatMessage(
      {
        id: `agent.input.runSettings`,
        defaultMessage: `Run settings ({agents, plural, one {# agent} other {# agents}}, {variations, plural, one {# variation} other {# variations}})`,
      },
      {
        agents: agentMultiplier,
        variations: value5,
      },
    );
  return (
    <div
      ref={ref}
      data-multiline={value4 && value3 ? `` : void 0}
      className={classNames(
        `@container/input-toolbar min-h-7 min-w-0 items-center gap-x-2 gap-y-1`,
        value4
          ? value3
            ? `grid grid-cols-[auto_minmax(0,1fr)]`
            : `grid grid-cols-[auto_minmax(0,1fr)_auto]`
          : `flex justify-between`,
      )}
    >
      <div className={classNames(`flex items-center gap-1.5 shrink-0`, value4 && `min-h-7`)}>
        <DropdownMenu open={open} onOpenChange={setOpen}>
          <Tooltip
            side="bottom"
            disabled={open}
            content={intl.formatMessage({
              id: `agent.input.addToContext`,
              defaultMessage: `Add to context`,
            })}
          >
            <DropdownMenuTrigger asChild>
              <button
                type="button"
                className="group flex size-7 -ml-1 items-center justify-center rounded-xl text-foreground transition-[background-color,scale] duration-200 ease-spring hover:bg-black/5 active:scale-[0.96] motion-reduce:transition-none dark:hover:bg-white/10"
                aria-label={intl.formatMessage({
                  id: `agent.input.addToContext`,
                  defaultMessage: `Add to context`,
                })}
              >
                <PlusIcon className="w-4 h-4 opacity-70 transition-[opacity,rotate] duration-200 ease-spring group-hover:opacity-90 group-data-[state=open]:rotate-45 group-data-[state=open]:opacity-90 motion-reduce:transition-none" />
              </button>
            </DropdownMenuTrigger>
          </Tooltip>
          <DropdownMenuContent
            align="start"
            side="top"
            className="w-[230px] p-1.5 rounded-md"
            sideOffset={4}
            onCloseAutoFocus={onCloseAutoFocus}
          >
            <DropdownMenuLabel className="px-2.5 pt-2 pb-1.5 text-[13px]/4 text-foreground/50 font-medium uppercase tracking-wide">
              <FormattedMessage id="agent.input.addToContextTitle" defaultMessage="Add to Context" />
            </DropdownMenuLabel>
            <DropdownMenuItem
              className="cursor-pointer gap-2.5 px-2.5 py-2 text-[13px]/4"
              onClick={onOpenFilePicker}
            >
              <PaperclipIcon className="w-3.5 h-3.5" />
              <FormattedMessage id="agent.input.addImageOrFile" defaultMessage="Add image or file" />
            </DropdownMenuItem>
            {onOpenWorkspaceAttach && (
              <DropdownMenuItem
                className="cursor-pointer gap-2.5 px-2.5 py-2 text-[13px]/4"
                onClick={() => {
                  setOpen(false);
                  onOpenWorkspaceAttach();
                }}
              >
                <BuildingComplexIcon className="w-3.5 h-3.5" />
                <FormattedMessage
                  id="agent.input.addFromWorkspace"
                  defaultMessage="Add from workspace"
                />
              </DropdownMenuItem>
            )}
            {onOpenBrowser && (
              <DropdownMenuItem
                className="cursor-pointer gap-2.5 px-2.5 py-2 text-[13px]/4"
                onClick={onOpenBrowser}
              >
                <GlobeIcon className="w-3.5 h-3.5" />
                <FormattedMessage
                  id="agent.input.importFromBrowser"
                  defaultMessage="Import from browser"
                />
              </DropdownMenuItem>
            )}
            {onOpenStylePicker && (
              <DropdownMenuItem
                className="cursor-pointer gap-2.5 px-2.5 py-2 text-[13px]/4"
                onClick={onOpenStylePicker}
              >
                <PaletteIcon className="w-3.5 h-3.5" />
                <FormattedMessage id="agent.input.chooseStyle" defaultMessage="Choose a style" />
              </DropdownMenuItem>
            )}
            {onPickSkill && (
              <DropdownMenuItem
                className="cursor-pointer gap-2.5 px-2.5 py-2 text-[13px]/4"
                onClick={() => {
                  setOpen(false);
                  onPickSkill();
                }}
              >
                <CuboidIcon className="w-3.5 h-3.5" />
                <FormattedMessage id="agent.input.pickSkill" defaultMessage="Pick a skill" />
              </DropdownMenuItem>
            )}
          </DropdownMenuContent>
        </DropdownMenu>
        {gitWorkspaceKey != null && (
          <GitRefPicker
            workspaceKey={gitWorkspaceKey}
            onCloseAutoFocus={onCloseAutoFocus}
            key={gitWorkspaceKey}
          />
        )}
      </div>
      {input && (
        <div
          ref={ref2}
          className={classNames(`min-w-0`, value3 && `order-first col-span-2 pb-1 pt-1.5`)}
        >
          {input}
        </div>
      )}
      <div
        className={classNames(
          `flex min-w-0 items-center gap-2`,
          value4 && `max-w-full min-h-7 justify-self-end`,
        )}
      >
        <div className="relative flex min-w-0 items-center gap-1.5">
          <HintRoot open={open2} onOpenChange={setOpen2}>
            <Tooltip side="bottom" disabled={open2} content={result}>
              <HintTrigger
                aria-label={result}
                className={classNames(
                  `flex h-7 shrink-0 items-center justify-center gap-1 rounded-xl px-2 text-[13px]/4 tabular-nums transition-[color,background-color,scale] duration-200 ease-spring hover:bg-black/5 focus-visible:focus-ring active:scale-[0.96] data-[popup-open]:bg-black/5 motion-reduce:transition-none dark:hover:bg-white/10 dark:data-[popup-open]:bg-white/10`,
                  agentMultiplier > 1 || value5 > 0
                    ? `text-amber-700 dark:text-amber-300`
                    : `text-muted-foreground`,
                )}
              >
                <RocketIcon
                  className={classNames(
                    `size-[15px]`,
                    open2 && `animate-rocket-launch motion-reduce:animate-none`,
                  )}
                />
                {agentMultiplier > 1 && intl.formatNumber(agentMultiplier)}
                {value5 > 0 && (
                  <jsxRuntime.Fragment>
                    <LayoutGridIcon className="size-[15px]" />
                    {intl.formatNumber(value5)}
                  </jsxRuntime.Fragment>
                )}
              </HintTrigger>
            </Tooltip>
            <HintContent
              align="end"
              side="top"
              collisionPadding={8}
              aria-label={result}
              onCloseAutoFocus={onCloseAutoFocus}
              className="w-[440px] max-w-(--available-width) max-h-(--available-height) gap-4 overflow-y-auto overscroll-contain rounded-xl p-4 text-[13px]/4"
            >
              <fieldset
                disabled={modelPickerDisabled || !canSendMessage}
                className={`min-w-0 space-y-2.5 disabled:opacity-50 dark:[&_button[aria-pressed=false]]:border-ring`}
              >
                <legend className="mb-3 pt-0.5 text-[13px]/4 font-medium uppercase tracking-wide text-foreground/50">
                  <FormattedMessage id="agent.input.parallel.label" defaultMessage="Parallel agents" />
                </legend>
                <div className="grid grid-cols-6 gap-1.5">
                  {Array.from(
                    {
                      length: 6,
                    },
                    (arg1, arg2) => arg2 + 1,
                  ).map((item) => {
                    let value6 = agentMultiplier === item,
                      value7 = item > maxParallelAgents;
                    return (
                      <Tooltip
                        side="top"
                        disabled={!value7}
                        content={intl.formatMessage({
                          id: `agent.input.parallel.upgrade`,
                          defaultMessage: `Upgrade your plan to use more parallel agents`,
                        })}
                        key={item}
                      >
                        <button
                          type="button"
                          aria-disabled={value7}
                          aria-pressed={value6}
                          onPointerDown={(event) => event.preventDefault()}
                          onClick={(event) => {
                            event.preventDefault();
                            event.stopPropagation();
                            value7
                              ? analytics.capture(`billing-limit-reached`, {
                                  organizationId: account.currentWorkspace?.organizationId,
                                  featureKey: so,
                                  source: `parallel-agents`,
                                  limit: maxParallelAgents,
                                })
                              : onSetAgentMultiplier(item);
                          }}
                          className={classNames(
                            gCn,
                            value7 && `border-dashed text-foreground/40 hover:bg-transparent`,
                          )}
                        >
                          {value7 ? <LockIcon className="w-2.5 h-2.5" /> : null}
                          {value6 && !value7 ? <RocketIcon className="size-[15px]" /> : null}
                          {intl.formatNumber(item)}
                        </button>
                      </Tooltip>
                    );
                  })}
                </div>
                <div className="grid grid-cols-2 gap-1.5">
                  {[
                    {
                      mode: `split`,
                      title: yH.splitWork,
                      subtitle: yH.splitWorkDescription,
                    },
                    {
                      mode: `side-by-side`,
                      title: yH.sideBySide,
                      subtitle: yH.sideBySideDescription,
                    },
                  ].map(({ mode, title, subtitle }) => (
                    <button
                      type="button"
                      aria-pressed={parallelAgentMode === mode}
                      onPointerDown={(event) => event.preventDefault()}
                      onClick={(event) => {
                        event.preventDefault();
                        event.stopPropagation();
                        onSetParallelAgentMode(mode);
                      }}
                      className={classNames(
                        gCn,
                        `flex-col items-start justify-start gap-1.5 px-3 py-2.5 text-left`,
                      )}
                      key={mode}
                    >
                      <span className="text-[13px] font-medium leading-none">
                        {intl.formatMessage(title)}
                      </span>
                      <span className="text-[13px] font-normal leading-tight text-muted-foreground">
                        {intl.formatMessage(subtitle)}
                      </span>
                    </button>
                  ))}
                </div>
                {parallelAgentMode === `side-by-side` && agentMultiplier > 1 && (
                  <div className="grid grid-cols-1 gap-0.5">
                    {Array.from(
                      {
                        length: agentMultiplier,
                      },
                      (arg1, arg2) => arg2 + 1,
                    ).map((item) => {
                      let result2 = handleAction2(item),
                        result3 = handleAction(item),
                        result4 = Gwt(agentProfileTemplates, item - 1);
                      return (
                        <HintRoot modal={false} key={item}>
                          <HintTrigger
                            disabled={modelPickerDisabled || !canSendMessage}
                            openOnHover
                            delay={100}
                            className={classNames(
                              `group/row flex w-full select-none items-center rounded-sm px-2.5 py-2 text-[13px]/4 focus-visible:focus-ring`,
                              `text-foreground/70 hover:bg-zinc-100 dark:hover:bg-zinc-700`,
                              `data-[popup-open]:bg-zinc-100 dark:data-[popup-open]:bg-zinc-700`,
                            )}
                            aria-label={
                              result4
                                ? intl.formatMessage(
                                    {
                                      id: `agent.input.parallel.selectModelFor`,
                                      defaultMessage: `Select model for {name}`,
                                    },
                                    {
                                      name: result4.name,
                                    },
                                  )
                                : intl.formatMessage(
                                    {
                                      id: `agent.input.parallel.selectModelForSlot`,
                                      defaultMessage: `Select model for agent {index}`,
                                    },
                                    {
                                      index: item,
                                    },
                                  )
                            }
                          >
                            <span className="flex min-w-0 flex-1 items-center gap-1.5 text-left">
                              {result4 ? (
                                <jsxRuntime.Fragment>
                                  <span
                                    className="shrink-0 w-2 h-2 rounded-full"
                                    style={{
                                      backgroundColor: t6([...result4.color, 1]),
                                    }}
                                  />
                                  <span className="shrink-0 max-w-[90px] truncate">{result4.name}</span>
                                  <span className="truncate text-muted-foreground">{result2}</span>
                                </jsxRuntime.Fragment>
                              ) : (
                                <jsxRuntime.Fragment>
                                  <span className="shrink-0 text-foreground/40 w-3 tabular-nums">
                                    {item}
                                    {`.`}
                                  </span>
                                  <span className="truncate">{result2}</span>
                                </jsxRuntime.Fragment>
                              )}
                              {item === 1 ? (
                                <span className="shrink-0 text-muted-foreground">
                                  <FormattedMessage
                                    id="agent.input.parallel.main"
                                    defaultMessage="Main"
                                  />
                                </span>
                              ) : null}
                            </span>
                            <ChevronRightIcon className="ml-1 w-3 h-3 shrink-0 opacity-0 transition-opacity group-hover/row:opacity-60 group-data-[popup-open]/row:opacity-60" />
                          </HintTrigger>
                          <HintContent
                            side="right"
                            align="start"
                            sideOffset={2}
                            collisionPadding={8}
                            initialFocus={false}
                            finalFocus={false}
                            className="h-[360px] max-h-[var(--available-height)] w-[420px] max-w-[var(--available-width)] overflow-hidden text-[13px]/4 text-foreground"
                          >
                            <ModelSelectorMenu
                              effectiveModelID={result3}
                              onSelect={(event) => {
                                item === 1 ? onModelChange(event) : onSetParallelAgentModel(item, event);
                              }}
                              claudeModels={claudeModels}
                              codexModels={codexModels}
                              cursorModels={cursorModels}
                              piModelsByProvider={piModelsByProvider}
                              effortByModel={effortByModel}
                              onSetEffort={onSetEffort}
                              onOpenAgentSettings={onOpenAgentSettings}
                              onUpgrade={onUpgrade}
                              premiumImageModelsEnabled={premiumImageModelsEnabled}
                              onClose={() => setOpen2(false)}
                              autoFocusSearch={false}
                            />
                          </HintContent>
                        </HintRoot>
                      );
                    })}
                    <button
                      type="button"
                      onPointerDown={(event) => event.preventDefault()}
                      onClick={(event) => {
                        event.preventDefault();
                        event.stopPropagation();
                        onResetToSameModels();
                      }}
                      className="w-full rounded-sm px-2.5 py-2 text-left text-muted-foreground hover:bg-control-hover hover:text-foreground focus-visible:focus-ring"
                    >
                      <FormattedMessage
                        id="agent.input.parallel.resetToMain"
                        defaultMessage="Reset to main model"
                      />
                    </button>
                  </div>
                )}
              </fieldset>
              <div className="border-t border-border dark:border-foreground/10" />
              <IterateSelector
                designCount={designCount}
                onSetDesignCount={onSetDesignCount}
                iterateMode={iterateMode}
                onSetIterateMode={onSetIterateMode}
              />
            </HintContent>
          </HintRoot>
          <Tooltip
            side="bottom"
            content={intl.formatMessage(
              {
                id: `agent.input.surpriseMeTooltip`,
                defaultMessage: `Experiment and surprise me: {enabled, select, true {on} other {off}}`,
              },
              {
                enabled: value,
              },
            )}
          >
            <button
              type="button"
              aria-label={intl.formatMessage({
                id: `agent.input.surpriseMe`,
                defaultMessage: `Experiment and surprise me`,
              })}
              aria-pressed={value}
              onClick={() => {
                value2((arg1) => !arg1);
                setState((arg1) => arg1 + 1);
              }}
              className="group/surprise flex h-7 min-w-7 shrink-0 items-center justify-center rounded-xl px-1.5 text-muted-foreground transition-[color,background-color,scale] duration-200 ease-spring hover:bg-control focus-visible:focus-ring active:scale-[0.96] aria-pressed:text-green-700 dark:aria-pressed:text-green-400 motion-reduce:transition-none"
            >
              <FlaskConicalIcon
                className={classNames(
                  `size-[15px] origin-bottom`,
                  state > 0 && `animate-flask-swirl motion-reduce:animate-none`,
                )}
                key={state}
              />
              <span className="grid grid-cols-[0fr] transition-[grid-template-columns] duration-200 ease-out group-aria-pressed/surprise:grid-cols-[1fr] motion-reduce:transition-none">
                <span className="flex min-w-0 justify-end overflow-hidden">
                  <CheckIcon
                    className={`ml-0.5 size-2.5 shrink-0 scale-50 opacity-0 transition-[scale,opacity] duration-200 ease-spring group-aria-pressed/surprise:scale-100 group-aria-pressed/surprise:opacity-100 group-aria-pressed/surprise:delay-75 motion-reduce:transition-none [&_path]:[stroke-dasharray:23] [&_path]:[stroke-dashoffset:23] [&_path]:transition-[stroke-dashoffset] [&_path]:duration-150 group-aria-pressed/surprise:[&_path]:[stroke-dashoffset:0] group-aria-pressed/surprise:[&_path]:delay-100 group-aria-pressed/surprise:[&_path]:duration-300 group-aria-pressed/surprise:[&_path]:ease-out`}
                    strokeWidth={3}
                    aria-hidden
                  />
                </span>
              </span>
            </button>
          </Tooltip>
          <ModelSelector
            alignToRef={ref}
            disabled={modelPickerDisabled}
            loading={modelsLoading}
            activeModelDisplayName={activeModelDisplayName}
            effectiveModelID={effectiveModelID}
            onModelChange={onModelChange}
            onCloseAutoFocus={onCloseAutoFocus}
            claudeModels={claudeModels}
            codexModels={codexModels}
            cursorModels={cursorModels}
            piModelsByProvider={piModelsByProvider}
            effortByModel={effortByModel}
            onSetEffort={onSetEffort}
            onOpenAgentSettings={onOpenAgentSettings}
            onUpgrade={onUpgrade}
            premiumImageModelsEnabled={premiumImageModelsEnabled}
            onOpen={onModelSelectorOpen}
          />
          {contextUsage && (
            <PopoverTrigger asChild>
              <ContextUsage usage={contextUsage} />
            </PopoverTrigger>
          )}
          {statusIndicator && (
            <Tooltip
              delay={0}
              className="max-w-56"
              content={intl.formatMessage(
                {
                  id: `agent.input.providerStatus`,
                  defaultMessage: `{provider} status: {description}`,
                },
                {
                  provider: statusIndicator.providerName,
                  description: statusIndicator.status.description,
                },
              )}
            >
              <a
                href={statusIndicator.status.incidentUrl ?? statusIndicator.providerUrl}
                target="_blank"
                rel="noopener noreferrer"
                aria-label={intl.formatMessage(
                  {
                    id: `agent.input.providerStatusLabel`,
                    defaultMessage: `{provider} status`,
                  },
                  {
                    provider: statusIndicator.providerName,
                  },
                )}
                className="inline-flex shrink-0 items-center justify-center p-0.5 rounded-sm hover:bg-black/5 dark:hover:bg-white/10"
              >
                <TriangleAlertIcon
                  className={classNames(
                    `w-3 h-3`,
                    statusIndicator.status.status === `outage` ? `text-orange-500` : `text-yellow-500`,
                  )}
                />
              </a>
            </Tooltip>
          )}
          {modelChangeWarning && (
            <Tooltip
              delay={0}
              className="max-w-52"
              content={intl.formatMessage({
                id: `agent.input.providerSwitchWarning`,
                defaultMessage: `Switching provider will lose conversation context`,
              })}
            >
              <MessageCircleWarningIcon className="w-3 h-3 text-amber-500 shrink-0 ml-[-2px]" />
            </Tooltip>
          )}
        </div>
        {isRunning && (
          <Tooltip
            content={intl.formatMessage({
              id: `agent.input.stopGeneration`,
              defaultMessage: `Stop generation`,
            })}
          >
            <button
              type="button"
              onClick={onStop}
              className="size-7 flex-shrink-0 bg-zinc-500/80 hover:bg-zinc-500 text-white rounded-xl flex items-center justify-center transition-colors"
              aria-label={intl.formatMessage({
                id: `agent.input.stopGeneration`,
                defaultMessage: `Stop generation`,
              })}
            >
              <SquareIcon className="size-3" />
            </button>
          </Tooltip>
        )}
        {(!isRunning || inputHasText) && (
          <button
            type="button"
            onClick={onSubmit}
            disabled={!isRunning && !canSendMessage}
            className={classNames(
              `flex size-7 flex-shrink-0 items-center justify-center rounded-xl transition-colors`,
              inputHasText
                ? `bg-zinc-600 hover:bg-zinc-700 dark:bg-zinc-300 dark:hover:bg-zinc-500 text-white`
                : `bg-zinc-200 dark:bg-zinc-700 text-zinc-400 dark:text-zinc-500`,
            )}
            aria-label={intl.formatMessage({
              id: `agent.input.sendMessage`,
              defaultMessage: `Send message`,
            })}
          >
            <ArrowUpIcon className="size-4 text-background stroke-[1.5]" />
          </button>
        )}
      </div>
    </div>
  );
});
var jCn = [`.png`, `.jpg`, `.jpeg`, `.gif`, `.webp`];
var MCn =
  `.txt,.md,.pen,.ts,.tsx,.js,.jsx,.py,.go,.rs,.json,.yaml,.yml,.html,.css,.scss,.less,.csv,.sql,.sh,.bash,.zsh,.c,.cpp,.h,.hpp,.java,.kt,.swift,.rb,.php,.vue,.svelte,.xml,.toml,.ini,.cfg,.conf,.env`.split(
    `,`,
  );
var NCn = [...jCn, `.pdf`, ...MCn].join(`,`);
function PCn(arg1) {
  if (!arg1) return [];
  let items = [];
  for (let value of Array.from(arg1.items)) {
    if (value.kind !== `file`) continue;
    let asFile = value.getAsFile();
    asFile && items.push(asFile);
  }
  return items;
}

function FCn(arg1, arg2, arg3) {
  let value = new Map(),
    value2 = arg3 || !platform.isBrowser;
  for (let value3 of arg1) {
    if (value3.provider === `pen.dev` && value2) {
      if (!arg2.billingEnabled) continue;
      if (!arg2.isPencilInferenceEnabled) {
        value.set(
          value3.provider,
          value3.supportedModels.map((item) => ({
            ...item,
            disabled: true,
            upgradeRequired: true,
          })),
        );
        continue;
      }
    }
    value.set(value3.provider, value3.supportedModels);
  }
  return value;
}

var ChatComposer = (0, React.forwardRef)(function (
  {
    chatManager,
    agentConfig,
    activeConversationId,
    canSendMessage,
    billingEnabled,
    isPencilInferenceEnabled,
    maxParallelAgents = 6,
    premiumImageModelsEnabled,
    onUpgrade,
    onRefreshPencilInference,
    onSubmit,
    onKeyDown,
    onFocus,
    onBlur,
    onChange,
    placeholder,
    variant = `default`,
    forceMultiline = false,
    inputSize = `default`,
    isRunning,
    onStop,
    modelChangeWarning,
    modelPickerDisabled,
    onOpenAgentSettings,
    onOpenBrowser,
    gitWorkspaceKey,
    className,
  },
  ref,
) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    optionalSceneManager = useOptionalSceneManager(),
    ref2 = React.useRef(optionalSceneManager);
  ref2.current = optionalSceneManager;
  let ref3 = React.useRef(null),
    ref4 = React.useRef(null),
    ref5 = React.useRef(null),
    [inputHasText, setInputHasText] = React.useState(false),
    [state, setState] = React.useState([]),
    [state2, setState2] = React.useState(false),
    [includeEstimates, setIncludeEstimates] = React.useState(false),
    [open, setOpen] = React.useState(false),
    [state3, setState3] = React.useState(void 0),
    [selectedIndex, setSelectedIndex] = React.useState(0),
    [state4, setState4] = React.useState(void 0),
    [state5, setState5] = React.useState(void 0),
    [state6, setState6] = React.useState(0),
    [state7, setState7] = React.useState([]),
    [state8, setState8] = React.useState([]),
    ref6 = React.useRef(void 0),
    ref7 = React.useRef(0),
    ref8 = React.useRef(void 0),
    memo = React.useMemo(() => {
      let value15 = state5?.query.toLowerCase() ?? ``,
        items = [],
        result4 = state8.filter((item) => item.path.toLowerCase().includes(value15));
      result4.length > 0 &&
        items.push({
          id: `open`,
          title: intl.formatMessage({
            id: `agent.input.mention.openEditors`,
            defaultMessage: `Open editors`,
          }),
          files: result4,
        });
      state7.length > 0 &&
        items.push({
          id: `workspace`,
          title: intl.formatMessage({
            id: `agent.input.mention.workspaceFiles`,
            defaultMessage: `Workspace files`,
          }),
          files: state7.map((item) => ({
            path: item,
            relativePath: item,
          })),
        });
      return items;
    }, [state5, state8, state7, intl]),
    memo2 = React.useMemo(() => memo.flatMap((item) => item.files), [memo]),
    handleAction = (arg1) => {
      if (!state5 || memo2.length === 0) return false;
      let result4 = Math.min(state6, memo2.length - 1);
      switch (arg1.key) {
        case `ArrowDown`:
          return (arg1.preventDefault(), setState6((result4 + 1) % memo2.length), true);
        case `ArrowUp`:
          return (arg1.preventDefault(), setState6((result4 - 1 + memo2.length) % memo2.length), true);
        case `Enter`:
        case `Tab`:
          return (arg1.preventDefault(), handleSelect2(memo2[result4].path), true);
        case `Escape`:
          return (arg1.preventDefault(), setState5(void 0), true);
        default:
          return false;
      }
    },
    handleAction2 = async (arg1, arg2) => {
      let value15 = ++ref7.current,
        value16 = ref8.current;
      try {
        let [value17, value18] = await Promise.all([
          iPC.request(`workspace-files-search`, {
            query: arg1,
            refresh: arg2,
          }),
          value16,
        ]);
        value15 === ref7.current && (setState7(value17), setState8(value18 ?? []), setState6(0));
      } catch (error) {
        Mu(error);
        Qj.error(
          intl.formatMessage({
            id: `agent.input.toast.searchFilesFailed`,
            defaultMessage: `Failed to search workspace files`,
          }),
          {
            id: `workspace-files-search-failed`,
          },
        );
      }
    },
    handleAction3 = async () => {
      try {
        return await iPC.request(`open-files-list`);
      } catch (error) {
        Mu(error);
        return [];
      }
    },
    handleAction4 = (arg1) => {
      if (!state3 || memo5.length === 0) return false;
      let result4 = Math.min(selectedIndex, memo5.length - 1);
      switch (arg1.key) {
        case `ArrowDown`:
          return (arg1.preventDefault(), setSelectedIndex((result4 + 1) % memo5.length), true);
        case `ArrowUp`:
          return (
            arg1.preventDefault(),
            setSelectedIndex((result4 - 1 + memo5.length) % memo5.length),
            true
          );
        case `Enter`:
        case `Tab`:
          return (arg1.preventDefault(), handleSelect(memo5[result4]), true);
        case `Escape`:
          return (arg1.preventDefault(), setState3(void 0), true);
        default:
          return false;
      }
    },
    handleAction5 = async () => {
      try {
        let value15 = await iPC.request(`skills-list`, {
          agentType,
        });
        setState4(value15);
      } catch (error) {
        agentInputLogger.error(`failed to update skills`, error);
        Qj.error(
          intl.formatMessage({
            id: `agent.input.toast.updateSkillsFailed`,
            defaultMessage: `Failed to update skills`,
          }),
        );
        setState4([]);
      }
    },
    ref9 = React.useRef(() => {});
  ref9.current = (arg1) => {
    let result4 = wCn(arg1);
    setState3((arg12) =>
      result4
        ? arg12 &&
          arg12.query === result4.query &&
          arg12.from === result4.from &&
          arg12.to === result4.to
          ? arg12
          : result4
        : arg12 && void 0,
    );
    result4 && !state3 && handleAction5();
    let value15 = platform.isElectron ? TCn(arg1) : void 0;
    if (
      (setState5((arg12) =>
        value15
          ? arg12 &&
            arg12.query === value15.query &&
            arg12.from === value15.from &&
            arg12.to === value15.to
            ? arg12
            : value15
          : arg12 && void 0,
      ),
      !value15)
    )
      ref6.current !== void 0 &&
        ((ref6.current = void 0), ref7.current++, setState7([]), (ref8.current = void 0), setState8([]));
    else if (value15.query !== ref6.current) {
      let value16 = ref6.current === void 0;
      ref6.current = value15.query;
      value16 && (ref8.current = handleAction3());
      handleAction2(value15.query, value16);
    }
  };
  let ref10 = React.useRef(state);
  ref10.current = state;
  let ref11 = React.useRef(activeConversationId);
  ref11.current = activeConversationId;
  let ref12 = React.useRef(onKeyDown);
  ref12.current = onKeyDown;
  let ref13 = React.useRef(onFocus);
  ref13.current = onFocus;
  let ref14 = React.useRef(onBlur);
  ref14.current = onBlur;
  let ref15 = React.useRef(onChange);
  ref15.current = onChange;
  let syncExternalStore = React.useSyncExternalStore(chatManager.subscribe, () =>
      chatManager.getSnapshot(),
    ),
    { effortByModel, agentProfileTemplates, parallelAgentMultiplier } = syncExternalStore,
    value =
      variant === "default"
        ? chatManager.getSessionUsageTotals(activeConversationId, {
            includeEstimates,
          })
        : void 0,
    value2 = value && value.inputTokens + value.outputTokens > 0 ? value : void 0,
    value3 = value2
      ? value2.inputTokens + value2.cacheReadInputTokens + value2.cacheCreationInputTokens
      : void 0,
    outputTokens = value2?.outputTokens,
    contextTokens = value2?.contextTokens,
    contextWindow = value2?.contextWindow,
    memo3 = React.useMemo(
      () =>
        value3 === void 0 || outputTokens === void 0
          ? void 0
          : {
              totalInput: value3,
              outputTokens,
              contextTokens,
              contextWindow,
            },
      [value3, outputTokens, contextTokens, contextWindow],
    ),
    [parallelAgentModels, setParallelAgentModels] = React.useState(xCn),
    [parallelMode, setParallelMode] = React.useState(bCn),
    { signedIn, sendPromptWhenSignedIn } = useAppShell(),
    ref16 = React.useRef(onSubmit),
    ref17 = React.useRef(() => {}),
    ref18 = React.useRef(false),
    callback = React.useCallback(
      (arg1) => {
        chatManager.setParallelAgentMultiplier(Math.min(arg1, maxParallelAgents));
      },
      [chatManager, maxParallelAgents],
    );
  React.useEffect(() => {
    parallelAgentMultiplier > maxParallelAgents &&
      chatManager.setParallelAgentMultiplier(maxParallelAgents);
  }, [parallelAgentMultiplier, maxParallelAgents, chatManager]);
  let callback2 = React.useCallback((arg1) => {
      setParallelMode(arg1);
      try {
        localStorage.setItem(yCn, arg1);
      } catch {}
    }, []),
    callback3 = React.useCallback((arg1, arg2) => {
      setParallelAgentModels((arg12) => {
        let options = {
          ...arg12,
          [arg1]: arg2,
        };
        try {
          localStorage.setItem(vCn, JSON.stringify(options));
        } catch {}
        return options;
      });
    }, []),
    callback4 = React.useCallback(() => {
      setParallelAgentModels({});
      try {
        localStorage.removeItem(vCn);
      } catch {}
    }, []);
  React.useEffect(() => {
    ref16.current = onSubmit;
  }, [onSubmit]);
  let [value4, value5] = cM(`designCount`),
    [value6, value7] = cM(`iterateMode`),
    value8 = state2
      ? intl.formatMessage(vH.dropFiles)
      : (placeholder ?? intl.formatMessage(vH.createPlaceholder)),
    ref19 = React.useRef(value8);
  ref19.current = value8;
  let ref20 = React.useRef(() => {}),
    result = oxn({
      extensions: [
        Jbn,
        Xbn,
        Zbn,
        q8n,
        zSn,
        L5n,
        V8n.configure({
          placeholder: () => ref19.current,
        }),
      ],
      editorProps: {
        attributes: {
          class: `font-chat [font-variant-ligatures:normal]! [font-feature-settings:normal]! outline-none`,
        },
        handleKeyDown: (arg1, arg2) =>
          arg2.isComposing
            ? false
            : handleAction4(arg2) || handleAction(arg2)
              ? true
              : arg2.key === `Enter` && !arg2.shiftKey
                ? (arg2.preventDefault(), ref17.current(), ref12.current?.(arg2), true)
                : arg2.key === `Enter` && arg2.shiftKey
                  ? (arg2.preventDefault(),
                    ref3.current?.commands.splitBlock(),
                    ref12.current?.(arg2),
                    true)
                  : (arg2.key === `Escape` && arg1.dom.blur(),
                    ref12.current?.(arg2),
                    arg2.defaultPrevented),
        clipboardTextSerializer: Oxn,
        handlePaste: (arg1, arg2) => {
          let value15 = arg2.clipboardData?.getData(`text/html`),
            value16 = value15 ? npt(value15) : null;
          if (value16) {
            let result5 = (value16.localData ?? [])
              .map((item) => ref2.current?.scenegraph.getNodeByPath(item))
              .filter((item) => item != null);
            if (result5.length > 0)
              return (
                arg2.preventDefault(),
                ref3.current?.commands.insertContent([
                  {
                    type: `selectionChip`,
                    attrs: {
                      reference: DCn(result5),
                    },
                  },
                  {
                    type: `text`,
                    text: ` `,
                  },
                ]),
                true
              );
          }
          let result4 = PCn(arg2.clipboardData);
          return result4.length > 0 && (arg2.preventDefault(), ref20.current(result4), true);
        },
        handleDrop: (arg1, arg2) => (arg2.dataTransfer?.files.length ?? 0) > 0,
      },
      onUpdate: ({ editor }) => {
        let result4 = CCn(editor);
        setInputHasText(result4.trim().length > 0);
        BB(ref11.current, result4, ref10.current);
        ref9.current(editor);
        ref15.current?.();
      },
      onSelectionUpdate: ({ editor }) => ref9.current(editor),
      onFocus: () => ref13.current?.(),
      onBlur: () => {
        ref18.current || setState3(void 0);
        setState5(void 0);
        ref6.current = void 0;
        ref7.current++;
        setState7([]);
        ref8.current = void 0;
        setState8([]);
        ref14.current?.();
      },
    });
  ref3.current = result;
  let memo4 = React.useMemo(
      () =>
        state4?.map((arg1) => ({
          ...arg1,
          label: VSn(arg1, intl),
        })) ?? [],
      [state4, intl],
    ),
    memo5 = React.useMemo(() => {
      let value15 = state3?.query.toLowerCase() || ``;
      return value15
        ? memo4.filter(
            (item) =>
              item.name.toLowerCase().includes(value15) || item.label.toLowerCase().includes(value15),
          )
        : memo4;
    }, [state3, memo4]),
    handleSelect = (arg1) => {
      let value15 = state3;
      value15 &&
        (ref3.current
          ?.chain()
          .focus()
          .deleteRange({
            from: value15.from,
            to: value15.to,
          })
          .insertContent([
            {
              type: `selectionChip`,
              attrs: {
                reference: {
                  type: `skill`,
                  name: arg1.name,
                  custom: arg1.custom,
                  ...(arg1.description
                    ? {
                        description: arg1.description,
                      }
                    : void 0),
                },
              },
            },
            {
              type: `text`,
              text: ` `,
            },
          ])
          .run(),
        setState3(void 0));
    },
    handleSelect2 = (arg1) => {
      let value15 = state5;
      value15 &&
        (ref3.current
          ?.chain()
          .focus()
          .deleteRange({
            from: value15.from,
            to: value15.to,
          })
          .insertContent([
            {
              type: `selectionChip`,
              attrs: {
                reference: {
                  type: `file`,
                  path: arg1,
                },
              },
            },
            {
              type: `text`,
              text: ` `,
            },
          ])
          .run(),
        setState5(void 0));
    },
    handleAddSkill = async () => {
      try {
        ref18.current = true;
        await iPC.request(`skills-add`);
      } catch (error) {
        agentInputLogger.error(`failed to add skill`, error);
        Qj.error(
          intl.formatMessage(
            {
              id: `agent.input.toast.addSkillFailed`,
              defaultMessage: `Failed to add skill: {error}`,
            },
            {
              error: String(error),
            },
          ),
        );
      } finally {
        ref18.current = false;
        ref13.current?.();
        await handleAction5();
      }
    },
    handleRemoveSkill = async (arg1, arg2) => {
      try {
        ref18.current = true;
        await iPC.request(`skills-remove`, {
          skillPath: arg1,
          name: arg2,
        });
      } catch (error) {
        agentInputLogger.error(`failed to remove skill`, error);
        Qj.error(
          intl.formatMessage(
            {
              id: `agent.input.toast.removeSkillFailed`,
              defaultMessage: `Failed to remove skill: {error}`,
            },
            {
              error: String(error),
            },
          ),
        );
      } finally {
        ref18.current = false;
        ref13.current?.();
        await handleAction5();
      }
    };
  React.useEffect(() => {
    let value15 = ref3.current;
    value15 && !value15.isDestroyed && value15.view.dispatch(value15.state.tr);
  }, [value8]);
  let ref21 = React.useRef(null),
    callback5 = React.useCallback(
      (arg1) => {
        let value15 = ref3.current;
        if (!value15 || value15.isDestroyed) return;
        let { doc, schema, tr: tr2 } = value15.state,
          selectionChip = schema.nodes.selectionChip,
          lastChild = doc.lastChild;
        if (!selectionChip || !lastChild || !lastChild.isTextblock) return;
        let value16 = ref21.current,
          value17 = optionalSceneManager
            ? Array.from(optionalSceneManager.selectionManager.selectedNodes)
            : [],
          value18 =
            arg1 === `dom-element`
              ? value16
                ? [
                    {
                      type: `dom-element`,
                      selector: value16.selector ?? value16.label ?? value16.tag,
                      label: `${value16.componentName?.concat(` · `) ?? ``}${value16.tag}`,
                    },
                  ]
                : []
              : value17.length > 0
                ? [DCn(value17)]
                : [],
          handleAction6 = (arg12) => arg12.attrs.reference,
          value19 = doc.content.size - 1,
          value20 = value19,
          items = [];
        for (let value21 = lastChild.childCount - 1; value21 >= 0; value21--) {
          let result4 = lastChild.child(value21);
          if (result4.type !== selectionChip || result4.attrs.reference.type !== arg1) break;
          value20 -= result4.nodeSize;
          items.unshift(result4);
        }
        (items.length === 0 && value18.length === 0) ||
          (items.length === value18.length &&
            items.every((item, index) => {
              let result4 = handleAction6(item);
              return result4 && OCn(result4, value18[index]);
            })) ||
          (tr2.replaceWith(
            value20,
            value19,
            value18.map((item) =>
              selectionChip.create({
                reference: item,
              }),
            ),
          ),
          tr2.setMeta(`addToHistory`, false),
          value15.view.dispatch(tr2));
      },
      [optionalSceneManager],
    );
  React.useEffect(() => {
    if (!optionalSceneManager) return;
    let handleAction6 = () => callback5(`nodes`);
    optionalSceneManager.eventEmitter.on(`selectionChange`, handleAction6);
    return () => {
      optionalSceneManager.eventEmitter.off(`selectionChange`, handleAction6);
    };
  }, [optionalSceneManager, callback5]);
  React.useEffect(() => {
    let handleAction6 = (arg1) => (arg1 ? (arg1.selector ?? arg1.label ?? arg1.tag) : ``),
      handleAction7 = (arg1) => {
        let value15 = arg1.pick?.element ?? null,
          value16 = handleAction6(value15) !== handleAction6(ref21.current);
        ref21.current = value15;
        value16 && callback5(`dom-element`);
      };
    iPC.on(`browser-node:picker-state`, handleAction7);
    return () => {
      iPC.off(`browser-node:picker-state`, handleAction7);
    };
  }, [iPC, callback5]);
  let callback6 = React.useCallback(() => {
      let value15 = ref3.current;
      return !value15 || value15.isDestroyed ? `` : CCn(value15);
    }, []),
    callback7 = React.useCallback((arg1) => {
      let value15 = ref3.current;
      value15 &&
        !value15.isDestroyed &&
        (value15.commands.setContent(Dxn(arg1)),
        value15.commands.setTextSelection(value15.state.doc.content.size));
    }, []),
    callback8 = React.useCallback((arg1) => {
      arg1.preventDefault();
      ref3.current?.commands.focus();
    }, []);
  React.useImperativeHandle(
    ref,
    () => ({
      attachFiles: (arg1) => ref20.current(arg1),
      attachSelection: () => callback5("nodes"),
      focus: () => ref3.current?.commands.focus(),
      focusNow: () => ref3.current?.view.focus(),
      blur: () => ref3.current?.commands.blur(),
      setValue: (arg1) => {
        callback7(arg1);
        setInputHasText(arg1.trim().length > 0);
        BB(ref11.current, arg1, ref10.current);
      },
      getValue: () => callback6(),
      getAgentMultiplier: () => parallelAgentMultiplier,
      getDesignCount: () => value4,
      getIterateMode: () => value6,
      submitText: (arg1) => {
        callback7(arg1);
        setInputHasText(arg1.trim().length > 0);
        ref17.current();
      },
    }),
    [callback7, callback6, callback5, parallelAgentMultiplier, value4, value6],
  );
  let callback9 = React.useCallback(
    (arg1) => {
      let result4 = wxn(arg1);
      result4
        ? (result4.text && (callback7(result4.text), setInputHasText(true)),
          result4.files.length > 0 && setState(result4.files))
        : (callback6() && (callback7(``), setInputHasText(false)),
          setState((arg12) => (arg12.length > 0 ? [] : arg12)));
    },
    [callback7, callback6],
  );
  React.useLayoutEffect(() => {
    callback9(activeConversationId);
  }, []);
  React.useEffect(
    () =>
      Exn((arg1) => {
        arg1 === activeConversationId && callback9(arg1);
      }),
    [activeConversationId, callback9],
  );
  React.useEffect(() => {
    BB(activeConversationId, callback6(), state);
  }, [activeConversationId, state, callback6]);
  React.useLayoutEffect(
    () => () => {
      Cxn(ref11.current, callback6(), ref10.current);
    },
    [callback6],
  );
  let callback10 = React.useCallback(async (arg1) => {
    let value15 = await Tin(arg1);
    value15.length > 0 && setState((arg12) => [...arg12, ...value15]);
  }, []);
  ref20.current = callback10;
  let callback11 = React.useCallback(
      (arg1) => {
        arg1.target.files &&
          arg1.target.files.length > 0 &&
          (callback10(arg1.target.files), (arg1.target.value = ``));
      },
      [callback10],
    ),
    callback12 = React.useCallback(() => {
      ref5.current?.click();
    }, []),
    callback13 = React.useCallback(() => {
      setOpen(true);
    }, []),
    callback14 = React.useCallback(
      async (arg1) => {
        arg1.length !== 0 && (await callback10(arg1));
      },
      [callback10],
    ),
    callback15 = React.useCallback(
      (arg1) => {
        let result4 = (callback6() + arg1).trim();
        callback7(result4);
        setInputHasText(result4.length > 0);
        BB(ref11.current, result4, ref10.current);
        ref3.current?.commands.focus();
      },
      [callback6, callback7],
    );
  React.useEffect(
    () => (
      chatManager.on(`addToChat`, callback15),
      () => {
        chatManager.off(`addToChat`, callback15);
      }
    ),
    [chatManager, callback15],
  );
  let callback16 = React.useCallback(() => {
      wL.emit(
        `openModal`,
        <GoodiesDialog
          title={intl.formatMessage({
            id: `agent.input.chooseStyle`,
            defaultMessage: `Choose a style`,
          })}
          initialSection="styles"
        />,
      );
    }, [intl]),
    callback17 = React.useCallback(() => {
      let value15 = ref3.current;
      if (!value15 || value15.isDestroyed) return;
      let lastChild = value15.state.doc.lastChild,
        value16 = lastChild?.isTextblock
          ? lastChild.textBetween(0, lastChild.content.size, void 0, `￼`)
          : ``;
      if (/(?:^|\s)[/$]$/.test(value16)) {
        value15.chain().focus(`end`).run();
        ref9.current(value15);
        return;
      }
      let value17 = value16.length > 0 && !/\s$/.test(value16);
      value15
        .chain()
        .focus(`end`)
        .insertContent(value17 ? ` /` : `/`)
        .run();
    }, []),
    callback18 = React.useCallback(
      (arg1) => {
        let value15 = ref10.current[arg1],
          value16 = value15 == null ? void 0 : gn(value15);
        value16 != null &&
          iPC.notify(`cleanup-temp-files`, {
            paths: [value16],
          });
        setState((arg12) => arg12.filter((item, index) => index !== arg1));
      },
      [iPC],
    ),
    callback19 = React.useCallback((arg1) => {
      arg1.preventDefault();
      arg1.stopPropagation();
      setState2(true);
    }, []),
    callback20 = React.useCallback((arg1) => {
      arg1.preventDefault();
      arg1.stopPropagation();
      setState2(false);
    }, []),
    callback21 = React.useCallback(
      (arg1) => {
        arg1.preventDefault();
        arg1.stopPropagation();
        setState2(false);
        arg1.dataTransfer.files &&
          arg1.dataTransfer.files.length > 0 &&
          callback10(arg1.dataTransfer.files);
      },
      [callback10],
    ),
    callback22 = React.useCallback(() => {
      let result4 = callback6().trim();
      if (!result4 || chatManager.agentConfig.modelsLoading) return;
      if (__PEN_PREVIEW__) {
        Qj.info("Connect a model provider to generate designs. This local preview keeps your draft here.");
        return;
      }
      let activeModelId = chatManager.getActiveModelIdWithFallback();
      if (!signedIn && activeModelId?.startsWith(`pi;pen.dev;`)) {
        sendPromptWhenSignedIn(() => ref17.current(), activeModelId);
        return;
      }
      let value15 = ref10.current,
        {
          agentMultiplier,
          parallelMode: parallelMode2,
          agentModels,
        } = SCn(chatManager, {
          parallelMode,
          parallelAgentModels,
        });
      ref16.current({
        text: result4,
        files: value15.length > 0 ? value15 : void 0,
        agentMultiplier,
        parallelMode: parallelMode2,
        agentModels,
        designCount: value4,
        iterateMode: value6,
        skillNames: Cwt(result4),
      });
      value5(1);
      Txn(ref11.current);
      setState([]);
      callback7(``);
      setInputHasText(false);
    }, [
      callback6,
      callback7,
      value4,
      value6,
      value5,
      chatManager,
      parallelMode,
      parallelAgentModels,
      signedIn,
      sendPromptWhenSignedIn,
    ]);
  ref17.current = callback22;
  let value9 = chatManager.getActiveModelIdWithFallback() ?? ``,
    agentType = pn(value9).agentType,
    value10 = (agentType === `pi` ? void 0 : agentConfig[agentType]?.loginType) !== `subscription`,
    [statusIndicator, setStatusIndicator] = React.useState(void 0);
  React.useEffect(() => {
    let handleAction6 = () => {
      let activeModelIdWithFallback = chatManager.getActiveModelIdWithFallback();
      if (!activeModelIdWithFallback) {
        setStatusIndicator(void 0);
        return;
      }
      let providerStatusNoticeForAgentType = chatManager.getProviderStatusNoticeForAgentType(
        pn(activeModelIdWithFallback).agentType,
      );
      setStatusIndicator(providerStatusNoticeForAgentType);
    };
    handleAction6();
    let result4 = chatManager.statusManager.subscribe(handleAction6),
      result5 = chatManager.subscribe(handleAction6);
    return () => {
      result4();
      result5();
    };
  }, [chatManager]);
  let callback23 = React.useCallback(
      (arg1, arg2) => {
        chatManager.setEffortForModel(arg1, arg2);
      },
      [chatManager],
    ),
    memo6 = React.useMemo(() => agentConfig.claude.supportedModels, [agentConfig]),
    memo7 = React.useMemo(() => agentConfig.codex.supportedModels, [agentConfig]),
    memo8 = React.useMemo(() => agentConfig.cursor?.supportedModels, [agentConfig]),
    memo9 = React.useMemo(
      () =>
        FCn(
          agentConfig.pi,
          {
            billingEnabled,
            isPencilInferenceEnabled,
          },
          signedIn,
        ),
      [agentConfig.pi, billingEnabled, isPencilInferenceEnabled, signedIn],
    ),
    value11 = bH(value9, agentConfig.allSupportedModels) ?? value9,
    callback24 = React.useCallback(
      (arg1) => {
        chatManager.setModelIdForConversation(activeConversationId, arg1);
      },
      [chatManager, activeConversationId],
    ),
    value12 = variant === `compact`,
    value13 = inputSize === `large`,
    value14 = state.length > 0 && (
      <div className="flex flex-wrap gap-1.5 pt-1 pr-1 pb-1.5 border-b border-zinc-200 dark:border-zinc-700/50 max-h-16 overflow-y-auto">
        {state.map((item, index) => (
          <div className="relative group" key={`${item.name}-${index}`}>
            {item.type === `image` ? (
              <jsxRuntime.Fragment>
                <div className="w-12 h-12 rounded overflow-hidden border border-zinc-200 dark:border-zinc-700">
                  <img
                    src={`data:${item.source.media_type};base64,${item.source.data}`}
                    alt={item.name}
                    className="w-full h-full object-cover"
                  />
                </div>
                <button
                  type="button"
                  onClick={() => callback18(index)}
                  className="absolute -top-1 -right-1 w-4 h-4 bg-zinc-600 hover:bg-zinc-700 rounded-full flex items-center justify-center opacity-0 group-hover:opacity-100 transition-opacity"
                  aria-label={intl.formatMessage(pCn, {
                    name: item.name,
                  })}
                >
                  <XIcon className="w-2.5 h-2.5 text-white" />
                </button>
              </jsxRuntime.Fragment>
            ) : (
              <div className="flex items-center gap-1 px-2 py-1 bg-zinc-100 dark:bg-zinc-800 rounded border border-zinc-200 dark:border-zinc-700 text-[13px]/4 text-foreground/70">
                <FileIcon className="w-3 h-3 flex-shrink-0" />
                <span className="max-w-[80px] truncate">{item.name}</span>
                <button
                  type="button"
                  onClick={() => callback18(index)}
                  className="w-3 h-3 flex items-center justify-center hover:text-foreground transition-colors"
                  aria-label={intl.formatMessage(pCn, {
                    name: item.name,
                  })}
                >
                  <XIcon className="w-2.5 h-2.5" />
                </button>
              </div>
            )}
          </div>
        ))}
      </div>
    ),
    result2 = (
      <MemoEditorContent
        ref={ref4}
        editor={result}
        className={classNames(
          `block max-h-[400px] overflow-y-auto cursor-text bg-transparent text-foreground pl-0.5 pr-0.5`,
          value13 ? `text-[15px] leading-[1.35]` : `text-[13px]`,
          value12
            ? classNames(`min-w-0 flex-1`, forceMultiline && `[&_.ProseMirror]:min-h-9`)
            : `w-full [&_.ProseMirror]:min-h-[48px]`,
        )}
      />
    ),
    result3 = (
      <input ref={ref5} type="file" multiple accept={NCn} onChange={callback11} className="hidden" />
    );
  return (
    <Popover open={includeEstimates} onOpenChange={setIncludeEstimates}>
      <PopoverAnchor asChild>
        <div
          className={classNames(
            `relative flex flex-col gap-1 transition-colors flex-shrink-0`,
            state2 && `bg-blue-50 dark:bg-blue-900/20 ring-2 ring-blue-400/50 ring-inset`,
            className,
          )}
          onDragOver={callback19}
          onDragLeave={callback20}
          onDrop={callback21}
        >
          {state3 && memo5.length > 0 && (
            <SkillsMenu
              skills={memo5}
              selectedIndex={selectedIndex}
              onSelect={handleSelect}
              onHighlight={setSelectedIndex}
              onAddSkill={handleAddSkill}
              onRemoveSkill={handleRemoveSkill}
            />
          )}
          {state5 && memo2.length > 0 && (
            <SuggestionGroups
              groups={memo}
              selectedIndex={Math.min(state6, memo2.length - 1)}
              onSelect={handleSelect2}
              onHighlight={setState6}
            />
          )}
          {result3}
          {value14}
          <AttachmentPicker open={open} onOpenChange={setOpen} onAttach={callback14} />
          <div className="flex flex-col gap-1">
            {!value12 && result2}
            <ChatInput
              input={value12 ? result2 : void 0}
              inputRef={ref4}
              editorRef={ref3}
              forceMultiline={forceMultiline}
              canSendMessage={canSendMessage}
              modelsLoading={
                syncExternalStore.isLoadingConversations || agentConfig.modelsLoading === true
              }
              inputHasText={inputHasText}
              isRunning={isRunning}
              onStop={onStop}
              onSubmit={callback22}
              onOpenFilePicker={callback12}
              onOpenWorkspaceAttach={callback13}
              onOpenBrowser={onOpenBrowser}
              modelChangeWarning={modelChangeWarning}
              modelPickerDisabled={modelPickerDisabled}
              activeModelDisplayName={value11}
              effectiveModelID={value9}
              onModelChange={callback24}
              claudeModels={memo6}
              codexModels={memo7}
              cursorModels={memo8}
              piModelsByProvider={memo9}
              statusIndicator={statusIndicator}
              agentMultiplier={parallelAgentMultiplier}
              maxParallelAgents={maxParallelAgents}
              premiumImageModelsEnabled={premiumImageModelsEnabled}
              onSetAgentMultiplier={callback}
              parallelAgentMode={parallelMode}
              onSetParallelAgentMode={callback2}
              parallelAgentModels={parallelAgentModels}
              onSetParallelAgentModel={callback3}
              onResetToSameModels={callback4}
              agentProfileTemplates={agentProfileTemplates}
              allSupportedModels={agentConfig.allSupportedModels}
              designCount={value4}
              onSetDesignCount={value5}
              iterateMode={value6}
              onSetIterateMode={value7}
              effortByModel={effortByModel}
              onSetEffort={callback23}
              onOpenStylePicker={callback16}
              onPickSkill={callback17}
              onCloseAutoFocus={callback8}
              onOpenAgentSettings={onOpenAgentSettings}
              onUpgrade={onUpgrade}
              onModelSelectorOpen={onRefreshPencilInference}
              contextUsage={memo3}
              gitWorkspaceKey={gitWorkspaceKey}
            />
          </div>
        </div>
      </PopoverAnchor>
      {value2 && (
        <PopoverContent
          side="top"
          align="start"
          sideOffset={8}
          onCloseAutoFocus={callback8}
          className="w-[var(--radix-popover-trigger-width)] cursor-text select-text rounded-lg border-zinc-200 bg-white p-3 duration-100 ease-out data-[state=closed]:zoom-out-100 data-[state=open]:zoom-in-100 dark:border-zinc-700 dark:bg-zinc-900"
          data-pencil-allow-chat-clipboard
        >
          <ContextUsageDetails totals={value2} showCost={value10} />
        </PopoverContent>
      )}
    </Popover>
  );
});

export { ChatComposer, SCn, bH, vH };
