import {
  Button,
  CheckIcon,
  ChevronDownIcon,
  CloudIcon,
  Ei,
  FormattedMessage,
  MenuGroup,
  MenuGroupLabel,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRadioGroup,
  MenuRadioItem,
  MenuRoot,
  MenuTrigger,
  RadioIndicator,
  React,
  ToolLabel,
  Tooltip,
  XO,
  classNames,
  d3,
  defineMessages,
  gmn,
  jsxRuntime,
  nlr,
  t6,
  useIntl,
  wKt,
  ynr,
} from "../runtime.js";

var AgentActivity = (0, React.memo)(function ({ chatManager, id: id2, onOpenChat }) {
  let intl = useIntl(),
    callback = React.useCallback(() => chatManager.conversations.get(id2)?.profile, [chatManager, id2]),
    syncExternalStore = React.useSyncExternalStore(chatManager.subscribe, callback),
    callback2 = React.useCallback(() => {
      chatManager.showConversation(id2);
      onOpenChat();
    }, [chatManager, id2, onOpenChat]);
  if (syncExternalStore === void 0) return null;
  let { name } = syncExternalStore;
  return (
    <Button
      type="button"
      style={{
        maxWidth: `min(28rem, 100%)`,
      }}
      variant="ghost"
      onClick={callback2}
      aria-label={intl.formatMessage(
        {
          id: `agent.activity.openChat`,
          defaultMessage: `Open chat with {name}`,
        },
        {
          name,
        },
      )}
      className="pointer-events-auto h-7 max-w-full justify-start gap-1.5 rounded-full border border-border/60 bg-card px-2.5 py-1 text-left text-xs text-foreground/70 shadow-sm hover:bg-[color-mix(in_srgb,var(--card),var(--foreground)_5%)] dark:hover:bg-[color-mix(in_srgb,var(--card),var(--foreground)_10%)]"
    >
      <span
        className="size-1.5 shrink-0 rounded-full"
        style={{
          backgroundColor: t6([...syncExternalStore.color, 1]),
        }}
      />
      <span className="max-w-20 shrink-0 truncate font-medium text-foreground/80">{name}</span>
      <AgentActivityIcon chatManager={chatManager} id={id2} />
    </Button>
  );
});
var AgentActivityIcon = (0, React.memo)(function ({ chatManager, id: id2 }) {
  let intl = useIntl(),
    callback = React.useCallback(
      () => chatManager.conversations.get(id2)?.messages.findLast((arg1) => arg1.usage === void 0),
      [chatManager, id2],
    ),
    { icon, animate, text } = ynr(intl, React.useSyncExternalStore(chatManager.subscribe, callback)),
    result = <span className="truncate">{text}</span>;
  return (
    <span className="flex min-w-0 items-center gap-1.5 font-normal">
      {icon &&
        jsxRuntime.jsx(icon, {
          "aria-hidden": true,
          className: `size-3 shrink-0 text-foreground/50`,
        })}
      <span className="flex min-w-0 items-baseline">
        {animate ? <ToolLabel>{result}</ToolLabel> : result}
      </span>
    </span>
  );
});
function AgentEntry({ chatManager, chatVisible, onOpenChat, className }) {
  let callback = React.useCallback(() => {
      let snapshot = chatManager.getSnapshot(),
        text = ``,
        number = 0;
      for (let value of snapshot.conversations)
        if (
          !(!value.isRunning || (chatVisible && value.id === snapshot.displayedConversationId)) &&
          ((text += number === 0 ? value.id : `\n${value.id}`), number++, number === nlr)
        )
          break;
      return text;
    }, [chatManager, chatVisible]),
    syncExternalStore = React.useSyncExternalStore(chatManager.subscribe, callback);
  return syncExternalStore === `` ? null : (
    <div className={classNames(`pointer-events-none absolute flex flex-col gap-1.5`, className)}>
      {syncExternalStore
        .split(
          `
`,
        )
        .map((item) => (
          <AgentActivity chatManager={chatManager} id={item} onOpenChat={onOpenChat} key={item} />
        ))}
    </div>
  );
}

var LX = defineMessages({
  cloud: {
    id: `agent.entry.cloudFile`,
    defaultMessage: `Cloud file`,
    description: `Choice above the chat input: the chat's design file is saved to the user's OpenCanvas account.`,
  },
  cloudDescription: {
    id: `agent.entry.cloudFileDescription`,
    defaultMessage: `Saved to your OpenCanvas account, so it's there on any device.`,
  },
  local: {
    id: `agent.entry.localFile`,
    defaultMessage: `Local file`,
    description: `Choice above the chat input: the chat's design file is saved on this computer.`,
  },
  localDescription: {
    id: `agent.entry.localFileDescription`,
    defaultMessage: `Stays on your computer. Commit it to your repo with your code.`,
  },
});
var olr = {
  [Ei.Cloud]: {
    icon: CloudIcon,
    iconClassName: `text-accent-active`,
    label: LX.cloud,
    description: LX.cloudDescription,
  },
  [Ei.Local]: {
    icon: wKt,
    iconClassName: `text-muted-foreground`,
    label: LX.local,
    description: LX.localDescription,
  },
};
var slr = [Ei.Cloud, Ei.Local];
function SaveLocationPicker({ location: location2, onChange }) {
  let value = olr[location2],
    icon = value.icon;
  return (
    <MenuRoot>
      <MenuTrigger className="pointer-events-auto group flex h-7 shrink-0 items-center gap-1.5 rounded-md border border-foreground/20 px-2 text-[13px] font-medium text-foreground outline-none transition-colors hover:bg-foreground/5 focus-visible:ring-2 focus-visible:ring-ring data-[popup-open]:border-foreground/50 data-[popup-open]:bg-foreground/5 dark:border-input dark:data-[popup-open]:border-foreground/50">
        {jsxRuntime.jsx(icon, {
          "aria-hidden": `true`,
          className: classNames(`size-[13px] shrink-0`, value.iconClassName),
        })}
        <FormattedMessage {...value.label} />
        <ChevronDownIcon
          aria-hidden="true"
          className="size-3 shrink-0 text-muted-foreground transition-transform group-data-[popup-open]:rotate-180 motion-reduce:transition-none"
        />
      </MenuTrigger>
      <MenuPortal>
        <MenuPositioner align="start" sideOffset={8} className="z-250 outline-none">
          <MenuPopup className="w-[300px] max-w-[calc(100vw-1.5rem)] rounded-md bg-popover p-1 text-popover-foreground shadow-lg ring-1 ring-black/5 outline-none dark:ring-white/10">
            <MenuGroup>
              <MenuGroupLabel className="px-2 pt-1.5 pb-1 text-xxs text-muted-foreground">
                <FormattedMessage
                  id="agent.entry.saveDesignFileAs"
                  defaultMessage="Save design file as"
                  description="Heading above the choice between a cloud file and a local file for the chat's design."
                />
              </MenuGroupLabel>
              <MenuRadioGroup value={location2} onValueChange={(event) => onChange(event)}>
                {slr.map((item) => {
                  let value2 = olr[item],
                    icon2 = value2.icon;
                  return (
                    <MenuRadioItem
                      value={item}
                      closeOnClick
                      className="flex cursor-default select-none items-start gap-2.5 rounded-sm p-2 outline-none data-[highlighted]:bg-accent data-[highlighted]:text-accent-foreground"
                      key={item}
                    >
                      {jsxRuntime.jsx(icon2, {
                        "aria-hidden": `true`,
                        className: classNames(`mt-px size-3.5 shrink-0`, value2.iconClassName),
                      })}
                      <span className="flex min-w-0 flex-1 flex-col gap-0.5">
                        <span className="text-xs font-medium">
                          <FormattedMessage {...value2.label} />
                        </span>
                        <span className="text-xxs text-muted-foreground">
                          <FormattedMessage {...value2.description} />
                        </span>
                      </span>
                      <span className="mt-px flex size-3.5 shrink-0 items-center justify-center">
                        <RadioIndicator className="flex">
                          <CheckIcon aria-hidden="true" className="size-3.5" />
                        </RadioIndicator>
                      </span>
                    </MenuRadioItem>
                  );
                })}
              </MenuRadioGroup>
            </MenuGroup>
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
    </MenuRoot>
  );
}

var llr = `clamp(74px, 16vh, 112px)`;
function ulr(arg1, arg2) {
  arg1.contentWindow?.postMessage(
    {
      source: `pen:chrome-nib`,
      ...arg2,
    },
    `*`,
  );
}

function AgentEntryAnimation({ animationsEnabled }) {
  let result = useIntl().formatMessage({
      id: `agent.entry.spinLogo`,
      defaultMessage: `Spin the OpenCanvas logo`,
    }),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    [state3, setState3] = React.useState(false),
    ref = React.useRef(false),
    ref2 = React.useRef([]),
    [state4, setState4] = React.useState(false),
    ref3 = React.useRef(null),
    ref4 = React.useRef(void 0),
    text = `${XO()}chrome-nib/`;
  React.useEffect(() => {
    let result2 = matchMedia(`(max-height: 460px), (prefers-reduced-motion: reduce)`),
      handleAction3 = () => {
        let value = animationsEnabled && !result2.matches;
        setState(value);
        value ||
          ((ref.current = false),
          (ref2.current = []),
          setState2(false),
          setState3(false),
          setState4(false));
      };
    handleAction3();
    result2.addEventListener(`change`, handleAction3);
    return () => result2.removeEventListener(`change`, handleAction3);
  }, [animationsEnabled]);
  React.useEffect(() => {
    let handleAction3 = (arg1) => {
      let value = ref3.current;
      if (value && arg1.source === value.contentWindow) {
        if (arg1.data === `pen:chrome-nib-ready`) {
          ref.current = true;
          setState3(true);
          for (let value2 of ref2.current) ulr(value, value2);
          ref2.current = [];
        }
        arg1.data === `pen:chrome-nib-unavailable` &&
          ((ref.current = false), (ref2.current = []), setState3(false), setState2(false));
      }
    };
    window.addEventListener(`message`, handleAction3);
    return () => window.removeEventListener(`message`, handleAction3);
  }, []);
  let handlePointerEnter = () => {
      document.hidden || setState2(true);
    },
    handleAction = (arg1) => {
      if (document.hidden) return;
      let value = ref3.current;
      if (ref.current && value) {
        ulr(value, arg1);
        return;
      }
      handlePointerEnter();
      let value2 = ref2.current,
        result2 = value2.at(-1);
      arg1.action === `drag` && result2?.action === `drag`
        ? (result2.degrees += arg1.degrees)
        : ((arg1.action === `spin` || arg1.action === `drag-start`) && (value2.length = 0),
          value2.push(arg1));
    },
    handlePointerMove = (arg1) => {
      let value = ref4.current;
      if (value?.pointerId !== arg1.pointerId) return;
      let value2 = arg1.clientX - value.x;
      if (Math.abs(value2) < (value.moved ? 0.5 : 3)) return;
      let value3 = value2 * 0.6,
        result2 = Math.max(8, arg1.timeStamp - value.lastMove),
        value4 = (value3 * 1e3) / Math.min(result2, 50);
      value.velocity =
        !value.moved || result2 > 80 || value4 * value.velocity < 0
          ? value4
          : value.velocity * 0.35 + value4 * 0.65;
      value.moved = true;
      value.x = arg1.clientX;
      value.lastMove = arg1.timeStamp;
      handleAction({
        action: `drag`,
        degrees: value3,
      });
    },
    handleAction2 = (arg1, arg2) => {
      let value = ref4.current;
      value?.pointerId === arg1.pointerId &&
        (arg2 && handlePointerMove(arg1),
        (value.pointerId = -1),
        setState4(false),
        handleAction({
          action: `drag-end`,
          velocity:
            arg1.timeStamp - value.lastMove <= 160 ? Math.max(-1500, Math.min(1500, value.velocity)) : 0,
        }));
    };
  return (
    <div
      className="relative aspect-[5/6] shrink-0 [@media(max-height:460px)]:hidden"
      style={{
        height: llr,
      }}
    >
      <img
        src={`${text}poster.webp`}
        alt=""
        draggable={false}
        className="size-full object-contain"
        style={{
          visibility: state3 ? `hidden` : void 0,
        }}
      />
      {state && state2 && (
        <iframe
          ref={ref3}
          src={`${text}index.html`}
          title="OpenCanvas"
          tabIndex={-1}
          aria-hidden="true"
          className="pointer-events-none absolute inset-0 size-full border-0"
          style={{
            opacity: +!!state3,
          }}
        />
      )}
      {state && (
        <Tooltip content={result}>
          <button
            type="button"
            aria-label={result}
            data-pressed={state4 || void 0}
            className="pointer-events-auto absolute inset-0 touch-none cursor-grab rounded-xl outline-none data-pressed:cursor-grabbing"
            onPointerEnter={handlePointerEnter}
            onFocus={handlePointerEnter}
            onPointerDown={(event) => {
              event.isPrimary &&
                event.button === 0 &&
                ((ref4.current = {
                  pointerId: event.pointerId,
                  x: event.clientX,
                  lastMove: event.timeStamp,
                  velocity: 0,
                  moved: false,
                }),
                event.currentTarget.setPointerCapture(event.pointerId),
                setState4(true),
                handleAction({
                  action: `drag-start`,
                }));
            }}
            onPointerMove={handlePointerMove}
            onPointerUp={(event) => handleAction2(event, true)}
            onPointerCancel={(event) => handleAction2(event, false)}
            onLostPointerCapture={(event) => handleAction2(event, false)}
            onClick={(event) => {
              (event.detail !== 0 && ref4.current?.moved) ||
                handleAction({
                  action: `spin`,
                });
            }}
          />
        </Tooltip>
      )}
    </div>
  );
}

var flr = false;
function plr() {
  return flr;
}

function mlr(arg1) {
  flr = arg1;
}

var hlr = 40;
var glr = 32;
var _lr = 56;
var vlr = 7;
var ylr = 2e3;
var blr = 100;
var xlr = 180;
var Slr = 150;
var Clr = {
  transitionDuration: `600ms`,
  transitionTimingFunction: gmn,
};
var wlr = {
  position: `fixed`,
  left: `calc(50% - min(720px, 100% - 32px) / 2)`,
  width: `min(720px, 100% - 32px)`,
  bottom: 16,
  top: `auto`,
  right: `auto`,
  height: `auto`,
  transform: `none`,
};
var Tlr = {
  left: `calc(50% - min(606px, 100% - 32px) / 2)`,
  width: `min(606px, 100% - 32px)`,
};
var Elr = {
  position: `absolute`,
  left: 8,
  bottom: 48,
  top: `auto`,
  right: `auto`,
  width: `auto`,
  height: `auto`,
  transform: `none`,
};
var RX = {
  min: 360,
  max: 700,
  default: 647,
};
var Dlr = `pencil-spotlight-width`;
function Olr() {
  try {
    let item = localStorage.getItem(Dlr);
    if (item) {
      let result = Number(item);
      if (Number.isFinite(result)) return d3(RX.min, result, RX.max);
    }
  } catch {}
  return RX.default;
}

var klr = `flex select-none items-center gap-2 rounded-sm px-2 py-1.5 text-xxs outline-none data-[highlighted]:bg-accent-active data-[highlighted]:text-white`;
var zX = defineMessages({
  newAgent: {
    id: `agent.spotlight.newChat`,
    defaultMessage: `New Chat`,
  },
  newChat: {
    id: `agent.spotlight.new`,
    defaultMessage: `New`,
  },
  allChats: {
    id: `agent.spotlight.allChats`,
    defaultMessage: `Chat history`,
  },
  hideAgentTopBar: {
    id: `agent.spotlight.hideAgentTopBar`,
    defaultMessage: `Hide agents automatically`,
  },
  menu: {
    id: `agent.spotlight.menu`,
    defaultMessage: `Chat options`,
  },
  collapseMessage: {
    id: `agent.spotlight.collapseMessage`,
    defaultMessage: `Collapse last message`,
  },
  expandMessage: {
    id: `agent.spotlight.expandMessage`,
    defaultMessage: `Expand last message`,
  },
  minimize: {
    id: `agent.spotlight.minimize`,
    defaultMessage: `Minimize chat`,
  },
});
function Alr(arg1, arg2) {
  let [state, setState] = React.useState({
      value: arg1,
      change: 0,
    }),
    [state2, setState2] = React.useState(0);
  state.value !== arg1 &&
    setState({
      value: arg1,
      change: state.change + 1,
    });
  let { change } = state;
  React.useEffect(() => {
    let result = setTimeout(() => setState2(change), arg2);
    return () => clearTimeout(result);
  }, [change, arg2]);
  return change !== state2;
}

export {
  AgentActivityIcon,
  AgentEntry,
  AgentEntryAnimation,
  Alr,
  Clr,
  Dlr,
  Elr,
  Olr,
  RX,
  SaveLocationPicker,
  Slr,
  Tlr,
  _lr,
  blr,
  glr,
  hlr,
  klr,
  mlr,
  plr,
  vlr,
  wlr,
  xlr,
  ylr,
  zX,
};
