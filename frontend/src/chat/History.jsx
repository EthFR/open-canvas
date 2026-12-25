import {
  ArrowRightIcon,
  BotIcon,
  Button,
  CYt,
  CameraIcon,
  ChevronRightIcon,
  CircleQuestionMarkIcon,
  ContextMenu,
  Dh,
  Di,
  DialogDescriptionSlot,
  DownloadIcon,
  EUt,
  FileTextIcon,
  FolderIcon,
  FolderOpenIcon,
  FolderPlusIcon,
  FormattedMessage,
  GlobeIcon,
  Input,
  IpcSingleton,
  Kqt,
  LayoutGridIcon,
  Logger,
  ME,
  MenuGroup,
  MenuGroupLabel,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  MenuSeparator,
  MenuTrigger,
  MessageSquareIcon,
  MessagesCircleIcon,
  Minimize2Icon,
  MinusIcon,
  ModalContent,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  Mu,
  NE,
  OGt,
  PaletteIcon,
  PanelTopIcon,
  PlusIcon,
  PromptButton,
  Qj,
  React,
  SKt,
  SearchIcon,
  ShieldAlertIcon,
  SquareMousePointerIcon,
  Tooltip,
  TrashIcon,
  UJt,
  VKt,
  WrenchIcon,
  XIcon,
  Xqt,
  YYt,
  Zgn,
  cM,
  classNames,
  dJt,
  defineMessages,
  j4,
  jsxRuntime,
  kYt,
  mF,
  mn,
  oWt,
  ok,
  platform,
  sn,
  tqt,
  useIntl,
  ya,
} from "../runtime.js";

var ToolLabel = (0, React.memo)(function ({ children }) {
  return (
    <jsxRuntime.Fragment>
      {children}
      <span
        aria-hidden
        className="ellipsis-anim motion-reduce:after:animate-none motion-reduce:after:content-['...']"
      />
    </jsxRuntime.Fragment>
  );
});
var rnr = defineMessages({
  execute: {
    id: `agent.tool.execute`,
    defaultMessage: `Designed`,
  },
  execute_streaming: {
    id: `agent.tool.executeStreaming`,
    defaultMessage: `Designing`,
  },
  get_app_state: {
    id: `agent.tool.getAppState`,
    defaultMessage: `Got editor state`,
  },
  get_app_state_streaming: {
    id: `agent.tool.getAppStateStreaming`,
    defaultMessage: `Getting editor state`,
  },
  get_style: {
    id: `agent.tool.getStyle`,
    defaultMessage: `Checked styles`,
  },
  get_style_streaming: {
    id: `agent.tool.getStyleStreaming`,
    defaultMessage: `Checking styles`,
  },
  start_task: {
    id: `agent.tool.startTask`,
    defaultMessage: `Got ready`,
  },
  start_task_streaming: {
    id: `agent.tool.startTaskStreaming`,
    defaultMessage: `Getting ready`,
  },
  open_canvas: {
    id: `agent.tool.openCanvas`,
    defaultMessage: `Opened the canvas`,
  },
  open_canvas_streaming: {
    id: `agent.tool.openCanvasStreaming`,
    defaultMessage: `Opening the canvas`,
  },
  read_skill: {
    id: `agent.tool.readSkill`,
    defaultMessage: `Read skill`,
  },
  read_skill_streaming: {
    id: `agent.tool.readSkillStreaming`,
    defaultMessage: `Reading skill`,
  },
  spawn_agents: {
    id: `agent.tool.spawnAgents`,
    defaultMessage: `Started agents`,
  },
  spawn_agents_streaming: {
    id: `agent.tool.spawnAgentsStreaming`,
    defaultMessage: `Starting agents`,
  },
  browser: {
    id: `agent.tool.browser`,
    defaultMessage: `Used the browser`,
  },
  browser_streaming: {
    id: `agent.tool.browserStreaming`,
    defaultMessage: `Using the browser`,
  },
  import_website: {
    id: `agent.tool.importWebsite`,
    defaultMessage: `Imported website`,
  },
  import_website_streaming: {
    id: `agent.tool.importWebsiteStreaming`,
    defaultMessage: `Importing website`,
  },
  comments: {
    id: `agent.tool.comments`,
    defaultMessage: `Used comments`,
  },
  comments_streaming: {
    id: `agent.tool.commentsStreaming`,
    defaultMessage: `Using comments`,
  },
  comments_list: {
    id: `agent.tool.comments.list`,
    defaultMessage: `Read comments`,
  },
  comments_list_streaming: {
    id: `agent.tool.comments.listStreaming`,
    defaultMessage: `Reading comments`,
  },
  comments_reply: {
    id: `agent.tool.comments.reply`,
    defaultMessage: `Replied to a comment`,
  },
  comments_reply_streaming: {
    id: `agent.tool.comments.replyStreaming`,
    defaultMessage: `Replying to a comment`,
  },
  comments_resolve: {
    id: `agent.tool.comments.resolve`,
    defaultMessage: `Resolved a comment`,
  },
  comments_resolve_streaming: {
    id: `agent.tool.comments.resolveStreaming`,
    defaultMessage: `Resolving a comment`,
  },
  comments_reopen: {
    id: `agent.tool.comments.reopen`,
    defaultMessage: `Reopened a comment`,
  },
  comments_reopen_streaming: {
    id: `agent.tool.comments.reopenStreaming`,
    defaultMessage: `Reopening a comment`,
  },
  comments_create: {
    id: `agent.tool.comments.create`,
    defaultMessage: `Started a comment thread`,
  },
  comments_create_streaming: {
    id: `agent.tool.comments.createStreaming`,
    defaultMessage: `Starting a comment thread`,
  },
  ToolSearch: {
    id: `agent.tool.toolSearch`,
    defaultMessage: `Setup tools`,
  },
  updateTodos: {
    id: `agent.tool.updateTodos`,
    defaultMessage: `Updated TODOs`,
  },
  updateTodos_streaming: {
    id: `agent.tool.updateTodosStreaming`,
    defaultMessage: `Updating TODOs`,
  },
  read: {
    id: `agent.tool.read`,
    defaultMessage: `Read`,
    description: `Name of the agent's file read tool`,
  },
  write: {
    id: `agent.tool.write`,
    defaultMessage: `Write`,
    description: `Name of the agent's file write tool`,
  },
  edit: {
    id: `agent.tool.edit`,
    defaultMessage: `Edit`,
    description: `Name of the agent's file edit tool`,
  },
});
var inr = defineMessages({
  click: {
    id: `agent.tool.computerUseClick`,
    defaultMessage: `Clicked`,
  },
  click_streaming: {
    id: `agent.tool.computerUseClickStreaming`,
    defaultMessage: `Clicking`,
  },
  drag: {
    id: `agent.tool.computerUseDrag`,
    defaultMessage: `Dragged`,
  },
  drag_streaming: {
    id: `agent.tool.computerUseDragStreaming`,
    defaultMessage: `Dragging`,
  },
  query: {
    id: `agent.tool.computerUseQuery`,
    defaultMessage: `Found controls`,
    description: `The agent searched an app's window for buttons and fields`,
  },
  query_streaming: {
    id: `agent.tool.computerUseQueryStreaming`,
    defaultMessage: `Finding controls`,
    description: `The agent is searching an app's window for buttons and fields`,
  },
  get_app_state: {
    id: `agent.tool.computerUseGetAppState`,
    defaultMessage: `Looked at the app`,
  },
  get_app_state_streaming: {
    id: `agent.tool.computerUseGetAppStateStreaming`,
    defaultMessage: `Looking at the app`,
  },
  list_apps: {
    id: `agent.tool.computerUseListApps`,
    defaultMessage: `Listed apps`,
  },
  list_apps_streaming: {
    id: `agent.tool.computerUseListAppsStreaming`,
    defaultMessage: `Listing apps`,
  },
  perform_secondary_action: {
    id: `agent.tool.computerUsePerformSecondaryAction`,
    defaultMessage: `Performed an action`,
  },
  perform_secondary_action_streaming: {
    id: `agent.tool.computerUsePerformSecondaryActionStreaming`,
    defaultMessage: `Performing an action`,
  },
  press_key: {
    id: `agent.tool.computerUsePressKey`,
    defaultMessage: `Pressed a key`,
  },
  press_key_streaming: {
    id: `agent.tool.computerUsePressKeyStreaming`,
    defaultMessage: `Pressing a key`,
  },
  scroll: {
    id: `agent.tool.computerUseScroll`,
    defaultMessage: `Scrolled`,
  },
  scroll_streaming: {
    id: `agent.tool.computerUseScrollStreaming`,
    defaultMessage: `Scrolling`,
  },
  set_value: {
    id: `agent.tool.computerUseSetValue`,
    defaultMessage: `Filled in a field`,
  },
  set_value_streaming: {
    id: `agent.tool.computerUseSetValueStreaming`,
    defaultMessage: `Filling in a field`,
  },
  select_text: {
    id: `agent.tool.computerUseSelectText`,
    defaultMessage: `Selected text`,
  },
  select_text_streaming: {
    id: `agent.tool.computerUseSelectTextStreaming`,
    defaultMessage: `Selecting text`,
  },
  type_text: {
    id: `agent.tool.computerUseTypeText`,
    defaultMessage: `Typed text`,
  },
  type_text_streaming: {
    id: `agent.tool.computerUseTypeTextStreaming`,
    defaultMessage: `Typing text`,
  },
});
var anr = {
  click: Kqt,
  drag: SKt,
  query: UJt,
  get_app_state: EUt,
  list_apps: LayoutGridIcon,
  perform_secondary_action: SquareMousePointerIcon,
  press_key: VKt,
  scroll: Xqt,
  set_value: YYt,
  select_text: CYt,
  type_text: VKt,
};
function onr(arg1) {
  return arg1.includes(`open-computer-use`);
}

var snr = new Set([`todowrite`, `todo_write`, `updatetodos`]);
function cnr(arg1, arg2, arg3, arg4) {
  let value = mn(arg2) ?? arg2,
    value2 = snr.has(value.toLowerCase()) ? `updateTodos` : lnr(value, arg4),
    value3 = arg3 ? `${value2}_streaming` : value2,
    value4 = onr(arg2) ? inr : rnr,
    value5 = value4[value3] ?? value4[value2];
  return value5 == null ? (value2 === `bash` ? `Bash` : value2) : arg1.formatMessage(value5);
}

function lnr(arg1, arg2) {
  if (arg1 !== `comments`) return arg1;
  let action = arg2?.action,
    text = `comments_${String(action)}`;
  return text in rnr ? text : arg1;
}

var unr = new Set([`execute`, `bash`]);
function dnr(arg1) {
  let value = mn(arg1.name)?.toLowerCase();
  if (!value || !unr.has(value)) return;
  let description = arg1.input?.description;
  return typeof description == `string` ? description.trim() : void 0;
}

function MJ(arg1) {
  if (onr(arg1)) return anr[mn(arg1) ?? ``] ?? Kqt;
  switch (mn(arg1)?.toLowerCase()) {
    case `execute`:
      return dJt;
    case `get_app_state`:
    case `open_canvas`:
      return PanelTopIcon;
    case `get_style`:
      return PaletteIcon;
    case `comments`:
      return MessageSquareIcon;
    case `read_skill`:
    case `start_task`:
      return oWt;
    case `spawn_agents`:
    case `task`:
      return BotIcon;
    case `browser`:
    case `webfetch`:
    case `web_fetch`:
      return GlobeIcon;
    case `import_website`:
      return DownloadIcon;
    case `screenshot`:
    case `get_screenshot`:
      return CameraIcon;
    case `todowrite`:
    case `todo_write`:
    case `updatetodos`:
      return tqt;
    case `bash`:
    case `terminal`:
    case `exec_command`:
      return kYt;
    case `read`:
    case `read_file`:
      return FileTextIcon;
    case `write`:
    case `write_file`:
    case `edit`:
    case `edit_file`:
    case `update`:
    case `apply_patch`:
      return OGt;
    case `grep`:
    case `glob`:
    case `search`:
    case `websearch`:
    case `web_search`:
    case `toolsearch`:
      return SearchIcon;
    default:
      return WrenchIcon;
  }
}

function fnr(arg1) {
  let value = arg1.length;
  for (; value > 0; ) {
    let result = arg1.lastIndexOf(
        `
`,
        value - 1,
      ),
      result2 = arg1.slice(result + 1, value).trim();
    if (result2 !== ``)
      return result2.replace(/^(#{1,6}\s+|[-*+>]\s+|\d+\.\s+)/, ``).replace(/[*_`]/g, ``);
    value = result < 0 ? 0 : result;
  }
  return ``;
}

function pnr(arg1) {
  let value = mn(arg1.name)?.toLowerCase(),
    input = arg1.input;
  return (
    (value === `askuserquestion` || value === `ask_user_question`) &&
    typeof input == `object` &&
    !!input &&
    (`questions` in input || `question` in input || `title` in input)
  );
}

function mnr(arg1, arg2) {
  let result = Math.floor(arg2 / 60),
    value = arg2 % 60;
  return result > 0
    ? arg1.formatMessage(
        {
          id: `agent.chat.durationMinutesSeconds`,
          defaultMessage: `{minutes, number}m {seconds, number}s`,
        },
        {
          minutes: result,
          seconds: value,
        },
      )
    : arg1.formatMessage(
        {
          id: `agent.chat.durationSeconds`,
          defaultMessage: `{seconds, number}s`,
        },
        {
          seconds: value,
        },
      );
}

function hnr(arg1, arg2) {
  return mnr(arg1, Math.max(1, Math.round(arg2 / 1e3)));
}

var gnr = 100;
function NJ(arg1, arg2, arg3, arg4) {
  if (arg3) {
    let value = Math.floor(sn(arg2.length) / gnr) * gnr;
    return value === 0
      ? {
          text: arg1.formatMessage({
            id: `agent.chat.thinking`,
            defaultMessage: `Thinking`,
          }),
          animate: true,
        }
      : {
          text: arg1.formatMessage(
            {
              id: `agent.chat.thinkingTokens`,
              defaultMessage: `Thinking ({tokens})`,
            },
            {
              tokens: arg1.formatNumber(value, {
                notation: `compact`,
                maximumFractionDigits: 1,
              }),
            },
          ),
          animate: false,
        };
  }
  return arg4 === void 0
    ? {
        text: arg1.formatMessage({
          id: `agent.chat.thought`,
          defaultMessage: `Thought`,
        }),
        animate: false,
      }
    : {
        text: arg1.formatMessage(
          {
            id: `agent.chat.thoughtFor`,
            defaultMessage: `Thought for {duration}`,
          },
          {
            duration: hnr(arg1, arg4),
          },
        ),
        animate: false,
      };
}

var _nr = 1024;
function vnr(arg1) {
  return ME((arg1.displayText ?? arg1.text).slice(0, _nr))
    .map((item) => (item.type === `text` ? item.text : NE(item.reference)))
    .join(``)
    .replace(/\s+/g, ` `)
    .trim();
}

function ynr(arg1, arg2) {
  if (arg2 == null) return NJ(arg1, ``, true, void 0);
  if (arg2.role === `user`) {
    let result2 = vnr(arg2);
    return result2
      ? {
          text: result2,
          animate: false,
        }
      : NJ(arg1, ``, true, void 0);
  }
  if (arg2.permissionRequest)
    return {
      icon: ShieldAlertIcon,
      text: arg1.formatMessage({
        id: `agent.activity.waitingForPermission`,
        defaultMessage: `Waiting for permission`,
      }),
      animate: false,
    };
  if (arg2.toolUse) {
    if (pnr(arg2.toolUse))
      return {
        icon: CircleQuestionMarkIcon,
        text: arg1.formatMessage({
          id: `agent.activity.waitingForAnswer`,
          defaultMessage: `Waiting for your answer`,
        }),
        animate: false,
      };
    let value = arg2.status === `streaming` || arg2.toolUse.output == null;
    return {
      icon: MJ(arg2.toolUse.name),
      text: dnr(arg2.toolUse) || cnr(arg1, arg2.toolUse.name, value, arg2.toolUse.input),
      animate: value,
    };
  }
  if (arg2.thinking) return NJ(arg1, arg2.text, arg2.status === `streaming`, arg2.thinkingDurationMs);
  let result = fnr(arg2.text.slice(-1024));
  return {
    text:
      result ||
      arg1.formatMessage({
        id: `agent.activity.writing`,
        defaultMessage: `Writing`,
        description: `The agent is writing its reply`,
      }),
    animate: !result,
  };
}

var copyReferenceLogger = new Logger(`editor:copy-reference`);
async function PJ(arg1) {
  let value = false;
  try {
    value = await IpcSingleton.getIPC().request(`copy-reference`, arg1);
  } catch (error) {
    copyReferenceLogger.error(`Failed to copy a reference`, error);
    Mu(error);
  }
  value ||
    Qj.error(
      j4().formatMessage({
        id: `copyReference.unavailable`,
        defaultMessage: `There is no file to reference yet`,
      }),
    );
}

var xnr = `(min-height: 480px)`;
var Snr = 2;
function Cnr(arg1) {
  let result = matchMedia(xnr);
  result.addEventListener(`change`, arg1);
  return () => result.removeEventListener(`change`, arg1);
}

function wnr() {
  return React.useSyncExternalStore(Cnr, () => matchMedia(xnr).matches);
}

function PromptHistory({ onSelectPrompt }) {
  let intl = useIntl(),
    [state, setState] = React.useState(0),
    [state2, setState2] = React.useState(true),
    result = intl.formatMessage({
      id: `agent.entry.hideSamples`,
      defaultMessage: `Hide samples`,
    });
  return (
    <div className="flex items-center justify-center gap-2">
      {state2 && (
        <jsxRuntime.Fragment>
          <PromptButton
            messages={Zgn.slice(state, state + Snr)}
            className="flex min-w-0 items-center justify-center gap-2"
            buttonClassName="flex h-7 min-w-0 max-w-full items-center gap-1.5 rounded-full border-transparent bg-transparent px-2 py-0.5 text-left text-[13px] text-foreground/50 outline-none cursor-default select-none focus-visible:ring-[3px] focus-visible:ring-inset focus-visible:ring-ring/50 hover:border-border/70 hover:bg-zinc-200/60 hover:text-foreground dark:border-transparent dark:bg-transparent dark:hover:border-input/35 dark:hover:bg-zinc-700/30"
            endIcon={
              <ArrowRightIcon
                aria-hidden="true"
                className="hidden size-3.5 shrink-0 text-foreground/30 sm:block"
              />
            }
            onSelectPrompt={onSelectPrompt}
          />
          <Button
            type="button"
            variant="ghost"
            className="h-8 rounded-full px-3 text-[13px] text-foreground/70"
            onClick={() => {
              let value = state + Snr;
              setState(value < Zgn.length ? Math.min(value, Zgn.length - Snr) : 0);
            }}
          >
            <FormattedMessage id="agent.history.showMore" defaultMessage="Show more" />
          </Button>
        </jsxRuntime.Fragment>
      )}
      <Button
        type="button"
        variant="ghost"
        className={
          state2
            ? `size-8 rounded-full p-0 has-[>svg]:p-0 text-foreground/70`
            : `h-8 rounded-full px-3 text-[13px] text-foreground/70`
        }
        aria-expanded={state2}
        aria-label={state2 ? result : void 0}
        title={state2 ? result : void 0}
        onClick={() => setState2((arg1) => !arg1)}
      >
        {state2 ? (
          <MinusIcon aria-hidden="true" className="size-4" />
        ) : (
          <FormattedMessage id="agent.entry.showSamples" defaultMessage="Show samples" />
        )}
      </Button>
    </div>
  );
}

var Enr = 330;
var Dnr = 36;
var Onr = 8;
var knr = 1428;
var Anr = 1094;
var jnr = `scale 380ms cubic-bezier(0.34, 1.15, 0.64, 1), opacity 160ms ease-out`;
var Mnr = `scale 200ms ease-out, opacity 160ms ease-out`;
var Nnr = 8;
function ChatHistoryIsland({ children, besideBubble, abovePanel, entry }) {
  let intl = useIntl(),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    [value] = cM(`animationsAndEffectsEnabled`),
    [inert, setInert] = React.useState(true),
    [state, setState] = React.useState(true);
  React.useLayoutEffect(() => {
    let parentElement = ref.current?.parentElement;
    if (!parentElement) return;
    let handleAction = () => {
      let value4 = parentElement.clientWidth >= (entry ? Anr : knr);
      setState(value4);
      value4 || setInert(false);
    };
    handleAction();
    let value3 = new ResizeObserver(handleAction);
    value3.observe(parentElement);
    return () => value3.disconnect();
  }, [entry]);
  let [state2, setState2] = React.useState(!entry || !state),
    value2 = inert ? !entry || !state : state2;
  state2 !== value2 && setState2(value2);
  let [state3, setState3] = React.useState(0);
  React.useLayoutEffect(() => {
    let value3 = ref3.current;
    if (!value3) return;
    let handleAction = () => setState3(value3.offsetWidth);
    handleAction();
    let value4 = new ResizeObserver(handleAction);
    value4.observe(value3);
    return () => value4.disconnect();
  }, []);
  let handleClick = () => {
      (0, Dh.flushSync)(() => setInert(true));
      let value3 = ref2.current;
      (
        value3?.querySelector(`[data-conversation-row][aria-selected="true"]:not([inert] *)`) ??
        value3?.querySelector(`[data-conversation-row]:not([inert] *)`) ??
        value3?.querySelector(`[data-conversation-nav]`)
      )?.focus({
        preventScroll: true,
      });
    },
    handleClick2 = () => {
      (0, Dh.flushSync)(() => setInert(false));
      ref3.current?.focus({
        preventScroll: true,
      });
    },
    result = intl.formatMessage({
      id: `agent.historyIsland.showChats`,
      defaultMessage: `Show chats`,
      description: `Button in full screen chat that opens the list of chats`,
    }),
    result2 = intl.formatMessage({
      id: `agent.historyIsland.hide`,
      defaultMessage: `Hide chat history`,
    }),
    result3 = (
      <Tooltip side="bottom" content={result2}>
        <button
          type="button"
          aria-label={result2}
          aria-expanded
          className="flex size-6 shrink-0 items-center justify-center rounded-md text-foreground/50 outline-none transition-colors hover:bg-black/5 hover:text-foreground focus-visible:ring-[3px] focus-visible:ring-ring/50 dark:hover:bg-white/10"
          onClick={handleClick2}
        >
          <Minimize2Icon className="size-4" />
        </button>
      </Tooltip>
    );
  return (
    <div
      ref={ref}
      className={classNames(
        `pointer-events-none absolute z-20`,
        value && `transition-opacity delay-100 duration-300 ease-out starting:opacity-0`,
      )}
      style={{
        left: Onr,
        top: ok,
        bottom: entry ? 68 + Onr : Onr,
        width: value2
          ? `min(${Enr}px, calc(100% - 16px))`
          : `min(${Enr}px, calc((100% - 606px) / 2 - 24px))`,
      }}
    >
      <div
        ref={ref2}
        inert={!inert}
        className={classNames(
          value2 && `relative rounded-island island-shine bg-island shadow-island`,
          `flex max-h-full origin-top-left flex-col overflow-hidden`,
          inert ? `pointer-events-auto` : `scale-[0.12] opacity-0`,
        )}
        style={{
          transition: value ? jnr : void 0,
        }}
      >
        {abovePanel != null && (
          <div
            className="flex shrink-0 items-center border-b border-zinc-200 pl-3 pr-3.5 dark:border-zinc-700/50"
            style={{
              minHeight: Dnr,
            }}
          >
            {abovePanel}
          </div>
        )}
        {children({
          onPicked: () => {
            state || setInert(false);
          },
          onClose: handleClick2,
          hideButton: result3,
        })}
      </div>
      <button
        ref={ref3}
        type="button"
        inert={inert}
        aria-expanded={false}
        className={classNames(
          `island-shine absolute top-0 left-0 flex origin-top-left items-center gap-1.5 whitespace-nowrap rounded-full bg-island pl-3.5 pr-4 text-[12px] font-medium shadow-island text-foreground/80 outline-none hover:text-foreground focus-visible:ring-[3px] focus-visible:ring-ring/50`,
          inert ? `scale-75 opacity-0` : `pointer-events-auto`,
        )}
        style={{
          height: Dnr,
          transition: value ? Mnr : void 0,
        }}
        onClick={handleClick}
      >
        <MessagesCircleIcon className="size-[17px] shrink-0" />
        {result}
      </button>
      {besideBubble != null && (
        <div
          inert={inert}
          className={classNames(`absolute top-0`, inert ? `opacity-0` : `pointer-events-auto`)}
          style={{
            left: state3 + Nnr,
            transition: value ? Mnr : void 0,
          }}
        >
          {besideBubble}
        </div>
      )}
    </div>
  );
}

var Fnr = `flex cursor-default select-none items-center gap-2 rounded-sm px-2 py-1.5 text-xs outline-none data-[highlighted]:bg-accent-active data-[highlighted]:text-white`;
function Inr(arg1) {
  let result = arg1.replace(/[\\/]+$/, ``),
    result2 = Math.max(result.lastIndexOf(`/`), result.lastIndexOf(`\\`));
  return result.slice(result2 + 1) || arg1;
}

function WorkspacePicker() {
  let folder = mF().folder,
    iPC = IpcSingleton.getIPC(),
    result = useIntl().formatMessage({
      id: `agent.entry.startWithManagedDocument`,
      defaultMessage: `Start without workspace`,
      description: `Menu item and button tooltip that clears the folder the agent works in.`,
    }),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState([]);
  React.useEffect(() => {
    if (!state) return;
    let value = false;
    iPC
      .request(`recent-workspace-folders`)
      .then((result4) => {
        value || setState2(result4);
      })
      .catch((error) => {
        Mu(error);
      });
    return () => {
      value = true;
    };
  }, [iPC, state]);
  let handleAction = (arg1) => {
      iPC.notify(`change-workspace-folder`, arg1);
    },
    result2 = state2.filter((item) => item.path !== folder),
    result3 = (
      <span className="flex h-full min-w-0 items-center rounded-md border border-foreground/20 px-[7px] text-foreground transition-colors group-hover:bg-foreground/5 group-data-[popup-open]:bg-foreground/5 dark:border-input">
        <span className="min-w-0 truncate">
          {folder ? (
            Inr(folder)
          ) : (
            <FormattedMessage
              id="agent.entry.withManagedDocument"
              defaultMessage="without workspace"
              description="Shown above the chat input in place of 'in {folder}' when the agent works without a workspace folder."
            />
          )}
        </span>
      </span>
    );
  return (
    <MenuRoot onOpenChange={setState}>
      <MenuTrigger
        title={folder}
        className="pointer-events-auto group flex h-7 min-w-0 items-center gap-1 rounded-md outline-none"
      >
        {folder ? (
          <FormattedMessage
            id="agent.entry.inFolder"
            defaultMessage="in {folder}"
            description="Shown above the chat input. {folder} is the name of the folder the agent works in."
            values={{
              folder: result3,
            }}
          />
        ) : (
          result3
        )}
      </MenuTrigger>
      <MenuPortal>
        <MenuPositioner align="center" sideOffset={8} className="z-250 outline-none">
          <MenuPopup className="w-72 rounded-md bg-popover p-1 text-popover-foreground shadow-lg ring-1 ring-black/5 outline-none dark:ring-white/10">
            {folder && (
              <jsxRuntime.Fragment>
                <MenuItem
                  className={Fnr}
                  onClick={() =>
                    handleAction({
                      kind: Di.Clear,
                    })
                  }
                >
                  <FormattedMessage
                    id="agent.entry.startWithManagedDocument"
                    defaultMessage="Start without workspace"
                    description="Menu item and button tooltip that clears the folder the agent works in."
                  />
                </MenuItem>
                <MenuSeparator className="-mx-1 my-1 h-px bg-border" />
              </jsxRuntime.Fragment>
            )}
            {result2.length > 0 && (
              <jsxRuntime.Fragment>
                <MenuGroup>
                  <MenuGroupLabel className="px-2 pt-1.5 pb-1 text-xxs text-muted-foreground">
                    <FormattedMessage
                      id="agent.entry.recentWorkspaces"
                      defaultMessage="Recent workspaces"
                      description="Heading above the list of folders the agent recently worked in."
                    />
                  </MenuGroupLabel>
                  {result2.map((item) => (
                    <MenuItem
                      className={Fnr}
                      onClick={() =>
                        handleAction({
                          kind: Di.Recent,
                          path: item.path,
                        })
                      }
                      key={item.path}
                    >
                      <FolderIcon className="size-3.5 shrink-0" />
                      <span className="max-w-[60%] shrink-0 truncate">{Inr(item.path)}</span>
                      <span
                        className="min-w-0 flex-1 truncate text-right text-xxs opacity-60"
                        title={item.path}
                      >
                        {item.parentPath}
                      </span>
                    </MenuItem>
                  ))}
                </MenuGroup>
                <MenuSeparator className="-mx-1 my-1 h-px bg-border" />
              </jsxRuntime.Fragment>
            )}
            <MenuItem
              className={Fnr}
              onClick={() =>
                handleAction({
                  kind: Di.Choose,
                })
              }
            >
              <FolderPlusIcon className="size-3.5 shrink-0" />
              <FormattedMessage id="agent.entry.chooseFolder" defaultMessage="Choose Folder…" />
            </MenuItem>
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
      {folder && (
        <Tooltip side="bottom" content={result}>
          <button
            type="button"
            aria-label={result}
            onClick={() =>
              handleAction({
                kind: Di.Clear,
              })
            }
            className="pointer-events-auto -ml-0.5 flex size-[18px] shrink-0 items-center justify-center rounded-full text-muted-foreground outline-none transition-colors hover:bg-foreground/5 hover:text-foreground focus-visible:ring-2 focus-visible:ring-ring"
          >
            <XIcon className="size-3.5" strokeWidth={1.5} />
          </button>
        </Tooltip>
      )}
    </MenuRoot>
  );
}

function ChatDialog({ open, title, onOpenChange, onRename }) {
  return (
    <DialogDescriptionSlot open={open} onOpenChange={onOpenChange}>
      {open && (
        <RenameChatDialog
          title={title}
          onCancel={() => onOpenChange(false)}
          onRename={(event) => {
            onRename(event);
            onOpenChange(false);
          }}
        />
      )}
    </DialogDescriptionSlot>
  );
}

function RenameChatDialog({ title, onCancel, onRename }) {
  let intl = useIntl(),
    [state, setState] = React.useState(title),
    result = state.trim(),
    value = result !== `` && result !== title;
  return (
    <ModalContent className="!max-w-[min(400px,calc(100vw-16px))] gap-3 p-4">
      <ModalHeader className="text-left">
        <ModalTitle className="text-base">
          <FormattedMessage id="renameChatDialog.title" defaultMessage="Rename chat" />
        </ModalTitle>
      </ModalHeader>
      <form
        className="flex flex-col gap-3"
        onSubmit={(event) => {
          event.preventDefault();
          value && onRename(result);
        }}
      >
        <Input
          autoFocus
          value={state}
          maxLength={100}
          autoComplete="off"
          aria-label={intl.formatMessage({
            id: `renameChatDialog.name`,
            defaultMessage: `Chat name`,
          })}
          className="h-8 text-sm md:text-sm"
          onFocus={(event) => event.currentTarget.select()}
          onChange={(event) => setState(event.target.value)}
        />
        <ModalFooter className="flex-row justify-end gap-2">
          <Button type="button" variant="outline" className="h-8 text-xs" onClick={onCancel}>
            <FormattedMessage id="renameDialog.cancel" defaultMessage="Cancel" />
          </Button>
          <Button type="submit" className="h-8 text-xs" disabled={!value}>
            <FormattedMessage id="renameDialog.save" defaultMessage="Save" />
          </Button>
        </ModalFooter>
      </form>
    </ModalContent>
  );
}

var Bnr = defineMessages({
  rename: {
    id: `agent.history.rename`,
    defaultMessage: `Rename chat`,
  },
  copyChat: {
    id: `agent.history.copyChat`,
    defaultMessage: `Copy chat`,
  },
  copyDocument: {
    id: `agent.history.copyDocument`,
    defaultMessage: `Copy document`,
  },
});
var FJ = defineMessages({
  newAgent: {
    id: `agent.history.newChat`,
    defaultMessage: `New Chat`,
  },
  designAgent: {
    id: `agent.history.designChat`,
    defaultMessage: `Design Chat`,
  },
});
var Vnr = 5;
var Hnr = 10;
var Unr = `[data-conversation-row]:not([inert] *), [data-conversation-nav]:not([inert] *)`;
var Wnr = ``;
function Gnr(arg1) {
  let result = [...arg1].sort((left, right) => right.lastUpdatedAt - left.lastUpdatedAt),
    value = new Map();
  for (let value2 of result) {
    let value3 = value2.folder ?? Wnr,
      result2 = value.get(value3);
    result2 == null ? value.set(value3, [value2]) : result2.push(value2);
  }
  return [...value.values()];
}

var Knr = new Set();
function qnr(arg1, arg2) {
  let value = new Set(arg1);
  value.delete(arg2) || value.add(arg2);
  return value;
}

var Jnr = (function (arg1) {
  arg1[(arg1.Panel = 0)] = `Panel`;
  arg1[(arg1.Island = 1)] = `Island`;
  return arg1;
})({});
function ConversationList({
  items,
  activeConversationId,
  onSelectConversation,
  onCreateConversation,
  onCreateInFolder,
  onCloseConversation,
  onRenameConversation,
  onCopyReference,
  onClearHistory,
  onClose,
  headerAction,
  titleClassName,
  layout = 0,
}) {
  let intl = useIntl(),
    ref = React.useRef(null),
    value = layout === 1,
    id2 = React.useId(),
    text = `${id2}-title`,
    [state, setState] = React.useState(Knr),
    [state2, setState2] = React.useState({}),
    [state3, setState3] = React.useState(),
    [state4, setState4] = React.useState(),
    result = items.find((item) => item.id === state4);
  React.useEffect(() => {
    value ||
      ref.current?.querySelector(`[data-conversation-row]`)?.focus({
        preventScroll: true,
      });
  }, [value]);
  let memo = React.useMemo(() => Gnr(items), [items]),
    result2 = memo.some((item) => item[0].folder != null),
    handleAction = (arg1) => {
      let value2 = arg1.id === activeConversationId;
      return (
        <div
          data-conversation-id={arg1.id}
          className={classNames(
            `group/item relative flex items-center rounded-md text-foreground/80 hover:bg-zinc-100 hover:text-foreground dark:hover:bg-zinc-700/30`,
            value2 && `bg-zinc-100 text-foreground dark:bg-zinc-700/50 dark:hover:bg-zinc-700/50`,
            value && `hover:bg-zinc-200/60`,
            value && value2 && `bg-zinc-200/60`,
          )}
          key={arg1.id}
        >
          <button
            type="button"
            role="option"
            data-conversation-row
            aria-selected={value2}
            className={classNames(
              `flex-1 min-w-0 flex items-center gap-2 pl-2.5 rounded-md text-left text-[13px] outline-none focus-visible:ring-[3px] focus-visible:ring-ring/50`,
              arg1.subtitle == null ? `h-8` : `h-11`,
              onCloseConversation == null ? (value ? `pr-2.5` : `pr-7`) : value ? `pr-8` : `pr-13`,
            )}
            onClick={() => onSelectConversation(arg1.id)}
          >
            {arg1.subtitle == null ? (
              <span className="flex-1 min-w-0 truncate" title={arg1.title}>
                {arg1.title}
              </span>
            ) : (
              <span className="flex min-w-0 flex-1 flex-col">
                <span className="truncate leading-[18px]" title={arg1.title}>
                  {arg1.title}
                </span>
                <span className="truncate text-xxs leading-4 text-foreground/50" title={arg1.subtitle}>
                  {arg1.subtitle}
                </span>
              </span>
            )}
            {arg1.isRunning && (
              <span className="inline-block w-1.5 h-1.5 rounded-full bg-blue-400 flex-shrink-0" />
            )}
            {!value && (
              <ChevronRightIcon
                aria-hidden
                className={classNames(
                  `absolute right-1.5 w-3.5 h-3.5 text-foreground/50 opacity-0 group-hover/item:opacity-100 group-focus-within/item:opacity-100`,
                  value2 && `opacity-100`,
                )}
              />
            )}
          </button>
          {onCloseConversation != null && (
            <Tooltip
              side="bottom"
              content={intl.formatMessage({
                id: `agent.history.removeTooltip`,
                defaultMessage: `Remove chat`,
              })}
            >
              <button
                type="button"
                aria-label={intl.formatMessage(
                  {
                    id: `agent.history.remove`,
                    defaultMessage: `Remove “{title}”`,
                  },
                  {
                    title: arg1.title,
                  },
                )}
                className={classNames(
                  `invisible absolute flex size-6 items-center justify-center rounded-sm text-foreground/50 opacity-0 outline-none transition-[opacity,visibility] duration-150 hover:bg-black/10 hover:text-foreground focus-visible:ring-[3px] focus-visible:ring-ring/50 group-hover/item:visible group-hover/item:opacity-100 group-hover/item:delay-300 group-has-[:focus-visible]/item:visible group-has-[:focus-visible]/item:opacity-100 pointer-coarse:visible pointer-coarse:opacity-100 dark:hover:bg-white/10`,
                  value ? `right-1` : `right-6`,
                )}
                onClick={() => onCloseConversation(arg1.id)}
              >
                <TrashIcon className="w-3.5 h-3.5" />
              </button>
            </Tooltip>
          )}
        </div>
      );
    },
    items2 = [];
  onRenameConversation != null &&
    items2.push({
      kind: `action`,
      id: `rename`,
      label: Bnr.rename,
      run: () => setState4(state3),
    });
  let result3 = items.find((item) => item.id === state3);
  if (onCopyReference != null && result3 != null) {
    items2.push({
      kind: `action`,
      id: `copy-chat`,
      label: Bnr.copyChat,
      run: () =>
        onCopyReference({
          kind: ya.Chat,
          conversationId: result3.id,
        }),
    });
    let fileURI = result3.fileURI;
    fileURI != null &&
      items2.push({
        kind: `action`,
        id: `copy-document`,
        label: Bnr.copyDocument,
        run: () =>
          onCopyReference({
            kind: ya.Document,
            uri: fileURI,
          }),
      });
  }
  return (
    <div
      className={classNames(`flex flex-col`, value ? `min-h-0` : `h-full`)}
      onKeyDown={(event) => {
        switch (event.key) {
          case `Escape`:
            (event.preventDefault(), event.stopPropagation(), onClose?.());
            break;
          case `ArrowDown`:
          case `ArrowUp`: {
            let result4 = Array.from(event.currentTarget.querySelectorAll(Unr));
            if (result4.length === 0) break;
            event.preventDefault();
            let result5 = result4.indexOf(document.activeElement);
            result4[
              result5 === -1
                ? 0
                : event.key === `ArrowDown`
                  ? Math.min(result5 + 1, result4.length - 1)
                  : Math.max(result5 - 1, 0)
            ].focus();
            break;
          }
        }
      }}
    >
      {value ? (
        <div className="mt-2 flex h-11 flex-shrink-0 items-center justify-between gap-2 pl-5 pr-3.5">
          <h2
            id={text}
            className={classNames(
              `min-w-0 truncate text-[13px] font-medium text-foreground/80 dark:text-foreground`,
              titleClassName,
            )}
          >
            <FormattedMessage
              id="agent.history.title"
              defaultMessage="Chat history"
              description="Headline above the list of past chats"
            />
          </h2>
          <div className="flex shrink-0 items-center gap-1.5">
            <CreateChatButton onClick={onCreateConversation} />
            {headerAction}
          </div>
        </div>
      ) : (
        <div className="flex h-12 pb-1 flex-shrink-0 items-center justify-between gap-2 pl-2.5 @min-[240px]:pl-4 pr-3 border-b border-zinc-200 dark:border-zinc-700/50">
          <h2
            id={text}
            className="min-w-0 truncate text-[13px] font-medium text-foreground/80 dark:text-foreground"
          >
            <FormattedMessage
              id="agent.history.title"
              defaultMessage="Chat history"
              description="Headline above the list of past chats"
            />
          </h2>
          <NewConversationButton onClick={onCreateConversation} />
        </div>
      )}
      <ContextMenu
        items={items2}
        disabled={items2.length === 0}
        className="flex min-h-0 flex-1 flex-col"
        onContextMenuCapture={(event) => {
          let value2 =
            event.target instanceof Element ? event.target.closest(`[data-conversation-id]`) : null;
          value2 == null ? event.stopPropagation() : setState3(value2.dataset.conversationId);
        }}
      >
        <div
          ref={ref}
          className={classNames(
            `relative flex-1 min-h-0 overflow-y-auto`,
            value ? `py-1.5 [scrollbar-gutter:stable_both-edges]` : `px-1.5 py-2`,
          )}
        >
          {memo.map((item, index) => {
            let folder = item[0].folder,
              value2 = folder ?? Wnr,
              value3 = result2 && state.has(value2),
              value4 = state2[value2] ?? Vnr,
              result4 = item.slice(0, value4),
              text2 = `${id2}-group-${index}`,
              text3 = `${id2}-rows-${index}`,
              value5 =
                folder == null
                  ? intl.formatMessage({
                      id: `agent.history.otherChats`,
                      defaultMessage: `Others`,
                      description: `Heading of the chats that don't belong to a workspace folder, listed among groups named by folder`,
                    })
                  : Inr(folder);
            return (
              <section className="mb-3 last:mb-0" key={value2}>
                {result2 && (
                  <div
                    className={classNames(
                      `group/header relative mb-0.5 flex items-center rounded-md text-foreground/50 hover:bg-zinc-100 hover:text-foreground dark:hover:bg-zinc-700/30`,
                      value && `hover:bg-zinc-200/60`,
                    )}
                  >
                    <button
                      type="button"
                      id={text2}
                      data-conversation-nav
                      aria-expanded={!value3}
                      aria-controls={text3}
                      title={folder ?? value5}
                      className={classNames(
                        `flex h-7 min-w-0 flex-1 items-center gap-2 rounded-md pl-2.5 text-left text-xs font-medium outline-none focus-visible:ring-[3px] focus-visible:ring-ring/50`,
                        onCreateInFolder == null ? `pr-2.5` : `pr-8`,
                      )}
                      onClick={() => setState((arg1) => qnr(arg1, value2))}
                    >
                      {value3 ? (
                        <FolderIcon aria-hidden className="size-3.5 shrink-0" />
                      ) : (
                        <FolderOpenIcon aria-hidden className="size-3.5 shrink-0" />
                      )}
                      <span className="min-w-0 truncate">{value5}</span>
                    </button>
                    {onCreateInFolder != null && (
                      <NewFolderChatButton
                        folderName={folder == null ? void 0 : value5}
                        onClick={() => onCreateInFolder(folder)}
                      />
                    )}
                  </div>
                )}
                <div
                  id={text3}
                  inert={value3}
                  className={classNames(
                    `grid grid-cols-1 transition-[grid-template-rows,opacity] duration-200 ease-out motion-reduce:transition-none`,
                    value3 ? `grid-rows-[0fr] opacity-0` : `grid-rows-[1fr]`,
                  )}
                >
                  <div
                    className={classNames(
                      `min-h-0 overflow-clip [overflow-clip-margin:3px]`,
                      result2 && `pl-[22px]`,
                    )}
                  >
                    <div
                      role="listbox"
                      aria-labelledby={result2 ? text2 : text}
                      className="flex flex-col gap-0.5"
                    >
                      {result4.map((item2) => handleAction(item2))}
                    </div>
                    {result4.length < item.length && (
                      <button
                        type="button"
                        data-conversation-nav
                        className="mt-0.5 flex h-7 w-fit items-center rounded-md px-2.5 text-xs text-foreground/50 outline-none hover:text-foreground focus-visible:ring-[3px] focus-visible:ring-ring/50"
                        onClick={(event) => {
                          let currentTarget = event.currentTarget,
                            previousElementSibling = currentTarget.previousElementSibling;
                          (0, Dh.flushSync)(() =>
                            setState2((arg1) => ({
                              ...arg1,
                              [value2]: value4 + Hnr,
                            })),
                          );
                          currentTarget.isConnected ||
                            previousElementSibling?.children[value4]
                              ?.querySelector(`[data-conversation-row]`)
                              ?.focus();
                        }}
                      >
                        <FormattedMessage id="agent.history.showMore" defaultMessage="Show more" />
                      </button>
                    )}
                  </div>
                </div>
              </section>
            );
          })}
          {onClearHistory != null && items.length > 0 && (
            <div className="mt-2 pt-2 border-t border-zinc-200 dark:border-zinc-700/50">
              <button
                type="button"
                className={classNames(
                  `flex h-8 w-full items-center px-2.5 rounded-md text-left text-[13px] outline-none`,
                  value
                    ? `gap-2 text-foreground/60 hover:bg-zinc-200/60 hover:text-foreground focus-visible:ring-[3px] focus-visible:ring-ring/50 dark:hover:bg-zinc-700/30`
                    : `text-destructive hover:bg-destructive/10 focus-visible:ring-[3px] focus-visible:ring-destructive/20 dark:hover:bg-destructive/20 dark:focus-visible:ring-destructive/40`,
                )}
                onClick={onClearHistory}
              >
                {value && <TrashIcon aria-hidden className="size-3.5 shrink-0" />}
                <FormattedMessage id="agent.history.clear" defaultMessage="Clear chat history" />
              </button>
            </div>
          )}
        </div>
      </ContextMenu>
      {onRenameConversation != null && (
        <ChatDialog
          open={result != null}
          title={result?.title ?? ``}
          onOpenChange={(event) => {
            event || setState4(void 0);
          }}
          onRename={(event) => {
            state4 != null && onRenameConversation(state4, event);
          }}
        />
      )}
    </div>
  );
}

function NewConversationButton({ onClick, disabled }) {
  let intl = useIntl(),
    handleClick = (event) => {
      if (platform.isElectron) {
        let { x, y, width, height } = event.currentTarget.getBoundingClientRect();
        IpcSingleton.getIPC().notify(`tabs:new-menu`, {
          anchor: { x, y, width, height },
        });
        return;
      }
      onClick?.();
    };
  return (
    <Tooltip side="bottom" content={intl.formatMessage(FJ.newAgent)} shortcut={[platform.cmdKey, `T`]}>
      <Button
        variant="outline"
        size="default"
        onClick={handleClick}
        disabled={disabled}
        className={`h-[28px] gap-1 pl-[9px] pr-[11px] has-[>svg]:pl-[9px] has-[>svg]:pr-[11px] text-[13px] border-zinc-300/80 dark:bg-transparent no-drag shrink-0`}
        aria-label={intl.formatMessage({
          id: `agent.panel.newConversation`,
          defaultMessage: `New conversation`,
        })}
      >
        <PlusIcon className="size-[15px]" />
        <span className="whitespace-nowrap font-medium">
          <FormattedMessage
            id="agent.panel.new"
            defaultMessage="New"
            description="Button that starts a new agent conversation"
          />
        </span>
      </Button>
    </Tooltip>
  );
}

function NewFolderChatButton({ folderName, onClick }) {
  let intl = useIntl(),
    value =
      folderName == null
        ? intl.formatMessage({
            id: `agent.history.newChatWithoutWorkspace`,
            defaultMessage: `New chat without workspace`,
            description: `Tooltip of the plus button on the group of chats that have no workspace folder`,
          })
        : intl.formatMessage(
            {
              id: `agent.history.newChatInFolder`,
              defaultMessage: `New chat in {folder}`,
              description: `Tooltip of the plus button on a group of chats. {folder} is the name of the group's workspace folder`,
            },
            {
              folder: folderName,
            },
          );
  return (
    <Tooltip side="bottom" content={value}>
      <button
        type="button"
        aria-label={value}
        className="invisible absolute right-1 flex size-6 items-center justify-center rounded-sm text-foreground/50 opacity-0 outline-none transition-[opacity,visibility] duration-150 hover:bg-black/10 hover:text-foreground focus-visible:ring-[3px] focus-visible:ring-ring/50 group-hover/header:visible group-hover/header:opacity-100 group-has-[:focus-visible]/header:visible group-has-[:focus-visible]/header:opacity-100 pointer-coarse:visible pointer-coarse:opacity-100 dark:hover:bg-white/10"
        onClick={onClick}
      >
        <PlusIcon className="size-[15px]" />
      </button>
    </Tooltip>
  );
}

function CreateChatButton({ onClick }) {
  let intl = useIntl();
  return (
    <Tooltip side="bottom" content={intl.formatMessage(FJ.newAgent)} shortcut={[platform.cmdKey, `T`]}>
      <button
        type="button"
        onClick={onClick}
        aria-label={intl.formatMessage({
          id: `agent.panel.newConversation`,
          defaultMessage: `New conversation`,
        })}
        className="flex h-6 shrink-0 items-center gap-1 rounded-md px-1 text-[13px] font-medium text-foreground/50 outline-none transition-colors hover:text-foreground focus-visible:ring-[3px] focus-visible:ring-ring/50"
      >
        <PlusIcon className="size-[15px]" />
        <span className="whitespace-nowrap">
          <FormattedMessage
            id="agent.panel.new"
            defaultMessage="New"
            description="Button that starts a new agent conversation"
          />
        </span>
      </button>
    </Tooltip>
  );
}

var $nr = [
  [/\/\/[^\n]*|\/\*[\s\S]*?\*\//, `text-zinc-400 dark:text-zinc-500 italic`],
  [
    /"(?:[^"\\\n]|\\.)*"|'(?:[^'\\\n]|\\.)*'|`(?:[^`\\]|\\[\s\S])*`/,
    `text-emerald-600 dark:text-emerald-400`,
  ],
  [/\b(?:0x[0-9a-fA-F]+|\d+(?:\.\d+)?)\b/, `text-amber-600 dark:text-amber-400`],
  [
    /\b(?:const|let|var|function|return|if|else|for|while|of|in|new|typeof|true|false|null|undefined)\b/,
    `text-purple-600 dark:text-purple-400`,
  ],
  [/\b[A-Z][A-Za-z]*(?=\()/, `text-blue-600 dark:text-blue-400`],
  [/[()]/, `text-yellow-600 dark:text-yellow-300`],
  [/[{}]/, `text-sky-600 dark:text-sky-400`],
  [/[[\]]/, `text-rose-500 dark:text-rose-400`],
];
var err = new RegExp($nr.map(([value]) => `(${value.source})`).join(`|`), `g`);
function parseEdits(arg1) {
  let items = [];
  for (err.lastIndex = 0; ; ) {
    let lastIndex = err.lastIndex,
      result = err.exec(arg1);
    if (!result) {
      items.push(arg1.slice(lastIndex));
      break;
    }
    items.push(arg1.slice(lastIndex, result.index));
    let result2 = result.findIndex((item, index) => index && item !== void 0);
    items.push(
      <span className={$nr[result2 - 1][1]} key={result.index}>
        {result[0]}
      </span>,
    );
  }
  return items;
}

export {
  ChatDialog,
  ChatHistoryIsland,
  ConversationList,
  FJ,
  Jnr,
  MJ,
  NJ,
  NewConversationButton,
  PJ,
  PromptHistory,
  ToolLabel,
  WorkspacePicker,
  cnr,
  dnr,
  hnr,
  mnr,
  parseEdits,
  pnr,
  wnr,
  ynr,
};
