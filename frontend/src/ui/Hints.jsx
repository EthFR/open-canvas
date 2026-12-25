import {
  BasePopoverHandle,
  BasePopoverPopup,
  BasePopoverPortal,
  BasePopoverPositioner,
  BasePopoverTrigger,
  HintContext,
  R5n,
  React,
  classNames,
  defineMessages,
  useDialogHost,
} from "../runtime.js";

function HintRoot({ open, defaultOpen = false, onOpenChange, ...rest }) {
  let context = React.useContext(HintContext),
    [state, setState] = React.useState(defaultOpen),
    value = context && (open ?? state);
  return (
    <HintContext value={value}>
      <BasePopoverHandle
        open={value}
        onOpenChange={(event, arg2) => {
          setState(event);
          onOpenChange?.(event, arg2);
        }}
        {...rest}
      />
    </HintContext>
  );
}

function HintTrigger(value) {
  return <BasePopoverTrigger {...value} />;
}

function HintContent({
  side,
  align,
  sideOffset = 4,
  collisionPadding,
  anchor,
  className,
  finalFocus,
  onCloseAutoFocus,
  ...rest
}) {
  let dialogHost = useDialogHost();
  return (
    <BasePopoverPortal container={dialogHost ?? void 0}>
      <BasePopoverPositioner
        side={side}
        align={align}
        sideOffset={sideOffset}
        collisionPadding={collisionPadding}
        anchor={anchor}
        className="z-50 outline-none"
      >
        <BasePopoverPopup
          finalFocus={onCloseAutoFocus == null ? finalFocus : R5n(onCloseAutoFocus)}
          className={classNames(
            `pointer-events-auto flex flex-col rounded-md border bg-popover text-popover-foreground shadow-lg outline-none`,
            `origin-[var(--transform-origin)] transition-[transform,scale,opacity]`,
            `data-[starting-style]:scale-95 data-[starting-style]:opacity-0`,
            `data-[ending-style]:scale-95 data-[ending-style]:opacity-0`,
            className,
          )}
          {...rest}
        />
      </BasePopoverPositioner>
    </BasePopoverPortal>
  );
}

function KV(arg1) {
  return arg1 >= 1e6
    ? `${(arg1 / 1e6).toFixed(1)}M`
    : arg1 >= 1e3
      ? `${(arg1 / 1e3).toFixed(1)}k`
      : String(arg1);
}

var qV = defineMessages({
  execute: {
    id: `agent.contextUsage.designToolResults`,
    defaultMessage: `Design tool results`,
  },
  getStyle: {
    id: `agent.contextUsage.styles`,
    defaultMessage: `Styles`,
  },
  readSkill: {
    id: `agent.contextUsage.guides`,
    defaultMessage: `Guides`,
  },
  getAppState: {
    id: `agent.contextUsage.appStateReads`,
    defaultMessage: `App state reads`,
  },
  comments: {
    id: `agent.contextUsage.comments`,
    defaultMessage: `Comments`,
  },
  browser: {
    id: `agent.contextUsage.browserResults`,
    defaultMessage: `Browser results`,
  },
  importWebsite: {
    id: `agent.contextUsage.websiteImports`,
    defaultMessage: `Website imports`,
  },
  skillDocs: {
    id: `agent.contextUsage.skillDocs`,
    defaultMessage: `Skill docs`,
  },
  injectedContext: {
    id: `agent.contextUsage.injectedContext`,
    defaultMessage: `App state (injected)`,
  },
  userPrompts: {
    id: `agent.contextUsage.userPrompts`,
    defaultMessage: `User prompts`,
  },
  thinking: {
    id: `agent.contextUsage.thinking`,
    defaultMessage: `Thinking`,
  },
  replies: {
    id: `agent.contextUsage.replies`,
    defaultMessage: `Replies`,
  },
  designCode: {
    id: `agent.contextUsage.designCode`,
    defaultMessage: `Design code`,
  },
  systemPrompt: {
    id: `agent.contextUsage.systemPrompt`,
    defaultMessage: `System prompt & tools`,
  },
  input: {
    id: `agent.contextUsage.input`,
    defaultMessage: `Input`,
  },
  output: {
    id: `agent.contextUsage.output`,
    defaultMessage: `Output`,
  },
  cacheReads: {
    id: `agent.contextUsage.cacheReads`,
    defaultMessage: `Cache reads`,
  },
  cacheWrites: {
    id: `agent.contextUsage.cacheWrites`,
    defaultMessage: `Cache writes`,
  },
  modelRequests: {
    id: `agent.contextUsage.modelRequests`,
    defaultMessage: `Model requests`,
  },
  estimatedCost: {
    id: `agent.contextUsage.estimatedCost`,
    defaultMessage: `Est. cost at API rates`,
  },
});
var B5n = {
  execute: qV.execute,
  get_style: qV.getStyle,
  read_skill: qV.readSkill,
  start_task: qV.readSkill,
  get_app_state: qV.getAppState,
  browser: qV.browser,
  comments: qV.comments,
  import_website: qV.importWebsite,
};
var V5n = [
  `#9ca3af`,
  `#a78bfa`,
  `#34d399`,
  `#fbbf24`,
  `#38bdf8`,
  `#fb7185`,
  `#2dd4bf`,
  `#818cf8`,
  `#fb923c`,
  `#a3e635`,
];
var H5n = 2 * Math.PI * 6;

export { B5n, H5n, HintContent, HintRoot, HintTrigger, KV, V5n, qV };
