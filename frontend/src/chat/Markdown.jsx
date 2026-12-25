import {
  FormattedMessage,
  Logger,
  PromptGroup,
  PromptLink,
  React,
  Streamdown,
  defineMessages,
  kJ,
  mn,
  parseEdits,
  pnr,
  qt,
} from "../runtime.js";

var EditSummary = (0, React.memo)(function ({ edits }) {
  return (
    <div className="mt-0.5 flex flex-col gap-1.5 max-h-40 overflow-y-auto">
      {edits.map((item, index) => (
        <div
          className="rounded border border-zinc-200 dark:border-zinc-700/50 overflow-hidden"
          key={`${item.find}-${index}`}
        >
          <div className="flex items-start bg-red-500/10 dark:bg-red-500/15 border-b border-zinc-200 dark:border-zinc-700/50">
            <span className="select-none w-4 shrink-0 text-center py-0.5 font-mono text-2xs text-red-500 dark:text-red-400">{`-`}</span>
            <pre className="flex-1 font-mono text-2xs text-foreground/70 whitespace-pre-wrap break-all py-0.5 pr-1.5">
              {parseEdits(item.find)}
            </pre>
          </div>
          <div className="flex items-start bg-green-500/10 dark:bg-green-500/15">
            <span className="select-none w-4 shrink-0 text-center py-0.5 font-mono text-2xs text-green-600 dark:text-green-400">{`+`}</span>
            <pre className="flex-1 font-mono text-2xs text-foreground/70 whitespace-pre-wrap break-all py-0.5 pr-1.5">
              {parseEdits(item.replace)}
            </pre>
          </div>
          {item.all === true && (
            <div className="px-1.5 py-0.5 text-3xs text-foreground/40 border-t border-zinc-200 dark:border-zinc-700/50">
              <FormattedMessage
                id="agent.edits.replaceAll"
                defaultMessage="replaces every occurrence"
                description="Note under a find-and-replace edit that applies to all matches"
              />
            </div>
          )}
        </div>
      ))}
    </div>
  );
});
var ChatCode = (0, React.memo)(function ({ code }) {
  return (
    <pre className="font-mono text-2xs text-foreground/70 whitespace-pre overflow-x-auto max-h-40 overflow-y-auto mt-0.5">
      {parseEdits(code)}
    </pre>
  );
});
var agentLogger = new Logger(`editor:agent`);
var arr = [kJ.raw, kJ.sanitize];
var ChatStrong = {
  h1: ({ children }) => <span className="font-semibold">{children}</span>,
  h2: ({ children }) => <span className="font-semibold">{children}</span>,
  h3: ({ children }) => <span className="font-semibold">{children}</span>,
  p: ({ children }) => <p className="mb-1 last:mb-0">{children}</p>,
  ul: ({ children }) => <ul className="list-disc pl-3 mb-1">{children}</ul>,
  ol: ({ children }) => <ol className="list-decimal pl-3 mb-1">{children}</ol>,
  li: ({ children }) => <li className="mb-0.5">{children}</li>,
  a: PromptLink,
  code: ({ children }) => (
    <code className="bg-zinc-200/80 dark:bg-zinc-700/50 px-1 py-0.5 rounded text-2xs">{children}</code>
  ),
  pre: ({ children }) => (
    <pre className="bg-zinc-100/80 dark:bg-zinc-800/80 p-1.5 rounded my-1 overflow-x-auto text-2xs">
      {children}
    </pre>
  ),
};
var ChatMarkdown = (0, React.memo)(function ({ markdown, components, isStreaming }) {
  return (
    <Streamdown
      rehypePlugins={arr}
      mode={isStreaming ? `streaming` : `static`}
      components={components}
      className="space-y-0"
    >
      {markdown}
    </Streamdown>
  );
});
var crr = `bg-zinc-200 dark:bg-zinc-700/50 px-1 py-0.5 rounded text-2xs in-data-chat-fullscreen:text-[calc(12px*var(--agent-text-scale))]`;
var PromptHistoryList = {
  h1: ({ children }) => <h1 className="text-base font-bold mt-3 mb-1">{children}</h1>,
  h2: ({ children }) => <h2 className="text-sm font-bold mt-3 mb-1">{children}</h2>,
  h3: ({ children }) => <h3 className="text-xs font-semibold mt-2 mb-1">{children}</h3>,
  p: ({ children }) => <p className="mb-1 in-data-chat-fullscreen:mb-3">{children}</p>,
  ul: ({ children }) => <ul className="list-disc pl-4 mb-2">{children}</ul>,
  ol: ({ children }) => <ol className="list-decimal pl-4 mb-2">{children}</ol>,
  li: ({ children }) => <li className="mb-1">{children}</li>,
  a: PromptLink,
  ...PromptGroup(crr),
  code: ({ children }) => <code className={crr}>{children}</code>,
  pre: ({ children }) => (
    <pre className="bg-zinc-100 dark:bg-zinc-800 p-2 rounded my-2 overflow-x-auto">{children}</pre>
  ),
  table: ({ children }) => (
    <div className="overflow-x-auto my-2">
      <table className="min-w-full border-collapse border border-zinc-300 dark:border-zinc-600 text-2xs">
        {children}
      </table>
    </div>
  ),
  thead: ({ children }) => <thead className="bg-zinc-200 dark:bg-zinc-700">{children}</thead>,
  tbody: ({ children }) => <tbody>{children}</tbody>,
  tr: ({ children }) => <tr className="border-b border-zinc-300 dark:border-zinc-600">{children}</tr>,
  th: ({ children }) => (
    <th className="px-2 py-1 text-left font-semibold border border-zinc-300 dark:border-zinc-600">
      {children}
    </th>
  ),
  td: ({ children }) => (
    <td className="px-2 py-1 border border-zinc-300 dark:border-zinc-600">{children}</td>
  ),
};
var IJ = {
  maxWidth: 720,
};
var urr = 40;
var drr = 20;
var frr = 56;
var prr = `pencil-chat-prompt-history`;
var mrr = 100;
var hrr = {
  small: 1,
  medium: 1.075,
  large: 1.15,
};
function grr() {
  try {
    let item = localStorage.getItem(prr);
    return item ? JSON.parse(item) : [];
  } catch {
    return [];
  }
}

function _rr(arg1) {
  localStorage.setItem(prr, JSON.stringify(arg1));
}

function vrr(arg1) {
  let result = grr().filter((item) => item.text !== arg1);
  result.unshift({
    text: arg1,
  });
  result.length > mrr && (result.length = mrr);
  _rr(result);
}

function yrr(arg1) {
  return (
    typeof arg1 == `object` && !!arg1 && `description` in arg1 && typeof arg1.description == `string`
  );
}

function brr(arg1) {
  let value = mn(arg1.name)?.toLowerCase();
  return pnr(arg1)
    ? {
        kind: `ask_question`,
        input: arg1.input,
      }
    : value === `task` && yrr(arg1.input)
      ? {
          kind: `task`,
          input: arg1.input,
        }
      : {
          kind: `generic`,
          input: arg1.input,
        };
}

var xrr = {
  expanded: false,
  expandedAttachments: new Set(),
  questionSelections: {},
  questionSubmitted: false,
  feedbackCommentOpen: false,
};
var ChatContext = (0, React.createContext)(void 0);
function RJ(arg1) {
  let context = React.useContext(ChatContext);
  if (context == null) throw Error(`MessageRowStatesContext is missing`);
  let [state, setState] = React.useState(() => context.get(arg1) ?? xrr);
  return [
    state,
    (arg12) => {
      let options = {
        ...state,
        ...arg12,
      };
      context.set(arg1, options);
      setState(options);
    },
  ];
}

var Srr = defineMessages({
  skillsAndStyles: {
    id: `agent.tool.startTask.skillsAndStyles`,
    defaultMessage: `{count, plural, one {Read # skill and the styles} other {Read # skills and the styles}}`,
  },
  skills: {
    id: `agent.tool.startTask.skills`,
    defaultMessage: `{count, plural, one {Read # skill} other {Read # skills}}`,
  },
  styles: {
    id: `agent.tool.startTask.styles`,
    defaultMessage: `Read the styles`,
  },
});
function Crr(arg1, arg2) {
  if (mn(arg2.name) !== `start_task` || arg2.isError) return;
  let input = arg2.input,
    value = Array.isArray(input?.skills) ? new Set(input.skills).size : 0,
    value2 =
      input?.style === true || (typeof input?.direction == `string` && input.direction.trim() !== ``);
  return value > 0
    ? value2
      ? arg1.formatMessage(Srr.skillsAndStyles, {
          count: value,
        })
      : arg1.formatMessage(Srr.skills, {
          count: value,
        })
    : value2
      ? arg1.formatMessage(Srr.styles)
      : void 0;
}

function wrr(arg1, arg2, arg3) {
  let value =
    arg3 === `claude` ? `Claude` : arg3 === `codex` ? `Codex` : arg3 === `cursor` ? `Cursor` : `Agent`;
  switch (arg2) {
    case `authentication_failed`:
      return arg1.formatMessage({
        id: `agent.error.authenticationFailed`,
        defaultMessage: `Authentication failed — check your subscription or API key.`,
      });
    case `billing_error`:
      return arg1.formatMessage(
        {
          id: `agent.error.billing`,
          defaultMessage: `Billing issue — your {agentName} account may need a payment method or has exceeded its limit.`,
        },
        {
          agentName: value,
        },
      );
    case `rate_limit`:
      return arg1.formatMessage(
        {
          id: `agent.error.rateLimit`,
          defaultMessage: `Rate limited by {agentName}. Please wait a moment and try again.`,
        },
        {
          agentName: value,
        },
      );
    case `invalid_request`:
      return arg1.formatMessage(
        {
          id: `agent.error.invalidRequest`,
          defaultMessage: `Invalid request sent to {agentName}. This may be a bug — try again or start a new conversation.`,
        },
        {
          agentName: value,
        },
      );
    case `server_error`:
      return arg1.formatMessage(
        {
          id: `agent.error.server`,
          defaultMessage: `{agentName} is experiencing server issues. Please try again shortly.`,
        },
        {
          agentName: value,
        },
      );
    case `max_output_tokens`:
      return arg1.formatMessage(
        {
          id: `agent.error.maxOutputTokens`,
          defaultMessage: `{agentName} reached its maximum output length. Try breaking your request into smaller steps.`,
        },
        {
          agentName: value,
        },
      );
    case `overloaded`:
      return arg1.formatMessage(
        {
          id: `agent.error.overloaded`,
          defaultMessage: `{agentName} is overloaded right now. Please try again shortly.`,
        },
        {
          agentName: value,
        },
      );
    case `model_not_found`:
      return arg1.formatMessage(
        {
          id: `agent.error.modelNotFound`,
          defaultMessage: `This model isn't available on your {agentName} account. Pick another model and try again.`,
        },
        {
          agentName: value,
        },
      );
    case `account_on_hold`:
      return arg1.formatMessage(
        {
          id: `agent.error.accountOnHold`,
          defaultMessage: `Your {agentName} account is on hold. Check your account to continue.`,
        },
        {
          agentName: value,
        },
      );
    case `oauth_org_not_allowed`:
      return arg1.formatMessage(
        {
          id: `agent.error.orgNotAllowed`,
          defaultMessage: `Your organization doesn't allow this {agentName} sign-in. Sign in with another account or use an API key.`,
        },
        {
          agentName: value,
        },
      );
    case `verification_required`:
      return arg1.formatMessage(
        {
          id: `agent.error.verificationRequired`,
          defaultMessage: `{agentName} needs you to verify your account before you can continue.`,
        },
        {
          agentName: value,
        },
      );
    case `cloud_credential_error`:
      return arg1.formatMessage(
        {
          id: `agent.error.cloudCredential`,
          defaultMessage: `The cloud provider credentials for {agentName} are missing or expired.`,
        },
        {
          agentName: value,
        },
      );
    case `unknown`:
      return arg1.formatMessage(
        {
          id: `agent.error.unknown`,
          defaultMessage: `{agentName} ran into an unexpected error. Please try again.`,
        },
        {
          agentName: value,
        },
      );
    case `error_max_turns`:
      return arg1.formatMessage(
        {
          id: `agent.error.maxTurns`,
          defaultMessage: `{agentName} reached the step limit for one request. Send a message to continue.`,
        },
        {
          agentName: value,
        },
      );
    case qt:
      return arg1.formatMessage({
        id: `agent.error.requestTooLarge`,
        defaultMessage: `This conversation has grown too large to send. Start a new conversation to continue.`,
      });
    default:
      return arg2;
  }
}

function Trr(arg1) {
  if (typeof arg1 == `string`) return arg1;
  try {
    return JSON.stringify(arg1, null, 2);
  } catch {
    return String(arg1);
  }
}

export {
  ChatCode,
  ChatContext,
  ChatMarkdown,
  ChatStrong,
  Crr,
  EditSummary,
  IJ,
  PromptHistoryList,
  RJ,
  Trr,
  agentLogger,
  arr,
  brr,
  drr,
  frr,
  grr,
  hrr,
  urr,
  vrr,
  wrr,
  xrr,
};
