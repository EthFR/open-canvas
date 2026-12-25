import {
  ArrowRightIcon,
  ArrowUpRightIcon,
  C$,
  CheckIcon,
  FormattedMessage,
  Mu,
  Qt,
  React,
  ServerIcon,
  XO,
  createContextScope,
  defineMessages,
  jU,
  jsxRuntime,
  m6r,
  p6r,
  useIntl,
} from "../runtime.js";

function AgentSetupCard({ name, icon, large = false }) {
  let value = m6r[name],
    result = XO();
  return (
    <span className="onboarding-mark" data-large={large} aria-hidden="true">
      {value ? (
        <img
          src={`${result}${value.src}`}
          alt=""
          draggable={false}
          style={{
            width: `${value.width}%`,
            height: `${value.height}%`,
            top: `${50 + value.offset}%`,
          }}
        />
      ) : icon ? (
        jsxRuntime.jsx(icon, {})
      ) : null}
    </span>
  );
}

var g6r = defineMessages({
  claude: {
    id: `onboarding.agents.setUpClaudeCode`,
    defaultMessage: `Set up Claude Code`,
  },
  codex: {
    id: `onboarding.agents.signInWithChatGPT`,
    defaultMessage: `Sign in with ChatGPT`,
  },
});
var _6r = {
  claude: {
    title: `Claude Code`,
    account: `Claude`,
    cta: g6r.claude,
  },
  codex: {
    title: `ChatGPT`,
    account: `ChatGPT`,
    cta: g6r.codex,
  },
};
var v6r = [
  `google`,
  `xai`,
  `kimi-coding`,
  `deepseek`,
  `opencode-go`,
  `openrouter`,
  `fireworks`,
  `github-copilot`,
];
function AgentsSetup({
  agents,
  agentLoginTypes,
  probes,
  piProviderApiKeyStored,
  agentOAuthConnected,
  customProviders,
  onSetup,
  onSetupCustom,
  onSignInWithChatGPT,
  onSignInWithCopilot,
}) {
  let intl = useIntl(),
    ref = React.useRef(null),
    [state, setState] = React.useState(false),
    handleAction = (arg1) =>
      p6r(
        probes[arg1.id],
        arg1.provider === `github-copilot`
          ? !!piProviderApiKeyStored[arg1.provider]
          : agentOAuthConnected[arg1.id],
        arg1.id === `pi` && arg1.provider !== `github-copilot`
          ? !!piProviderApiKeyStored[arg1.provider]
          : void 0,
        agentLoginTypes?.[arg1.id],
      ),
    items = [];
  for (let value in _6r) for (let value2 of agents) value2.id === value && items.push(value2);
  let number = 0;
  for (let value of items) handleAction(value).connected && (number += 1);
  let items2 = [];
  for (let value of v6r)
    for (let value2 of agents)
      !items.includes(value2) && (value2.provider ?? value2.id) === value && items2.push(value2);
  for (let value of agents) !items.includes(value) && !items2.includes(value) && items2.push(value);
  React.useLayoutEffect(() => {
    let value = ref.current;
    if (!value) return;
    let handleAction3 = () => {
      setState(items2.length > 0 && value.scrollWidth - value.clientWidth - value.scrollLeft > 1);
    };
    handleAction3();
    let value2 = new ResizeObserver(handleAction3);
    value2.observe(value);
    value.addEventListener(`scroll`, handleAction3, {
      passive: true,
    });
    return () => {
      value2.disconnect();
      value.removeEventListener(`scroll`, handleAction3);
    };
  }, [items2.length]);
  let handleAction2 = (arg1) => {
    let value = !handleAction(arg1).connected && probes[arg1.id] !== `external-config`;
    value && arg1.id === `codex`
      ? onSignInWithChatGPT()
      : value && arg1.provider === `github-copilot`
        ? onSignInWithCopilot()
        : onSetup(arg1.id, arg1.provider);
  };
  return (
    <div className="flex flex-col flex-1 min-h-0 min-w-0 w-full max-w-full overflow-x-clip">
      <header className="text-center mb-8 shrink-0">
        <h1
          className="text-[clamp(28px,3vw,40px)] font-medium tracking-[-0.04em] leading-[1.2] outline-none"
          tabIndex={-1}
          data-onboarding-heading
        >
          <FormattedMessage
            id="onboarding.agents.title"
            defaultMessage="Set up your on-canvas agent harness"
          />
        </h1>
        <p
          className="text-[var(--onboarding-muted)] text-base leading-[1.6] max-w-[720px] mt-3.5 mx-auto text-balance [@media(max-width:560px)]:text-sm"
          aria-live="polite"
        >
          {number === items.length && number > 0 ? (
            <FormattedMessage
              id="onboarding.agents.allConnected"
              defaultMessage="We found your existing connections. You’re ready to design."
            />
          ) : number > 0 ? (
            <FormattedMessage
              id="onboarding.agents.someConnected"
              defaultMessage="You’re connected and ready to design. Add another account anytime."
            />
          ) : (
            <FormattedMessage
              id="onboarding.agents.noneConnected"
              defaultMessage="Connect an account you already use and start designing."
            />
          )}
        </p>
      </header>
      <div className={`flex flex-col flex-1 min-h-0 overflow-y-auto overscroll-contain [&>*]:shrink-0`}>
        <div
          className={`grid grid-cols-2 w-full max-w-[624px] mx-auto mt-[42px] mb-7 gap-16 [@media(560px<width<=850px)]:gap-8 [@media(max-width:850px)]:mt-8 [@media(max-width:560px)]:grid-cols-1 [@media(max-width:560px)]:gap-5 [@media(max-width:560px)]:max-w-[280px]`}
        >
          {items.map((item) => {
            let value = _6r[item.id],
              result = handleAction(item);
            return (
              <section className="flex flex-col items-center min-w-0" key={item.id}>
                <AgentSetupCard name={item.id} large />
                <h2 className="text-[21px] font-medium tracking-[-0.025em] mt-[18px]">{value.title}</h2>
                <p className="text-[13px] leading-normal text-[var(--onboarding-muted)] mt-2 mb-[22px] text-center">
                  <FormattedMessage
                    id="onboarding.agents.designWithAccount"
                    defaultMessage="Design with your {account} account."
                    values={{
                      account: value.account,
                    }}
                  />
                </p>
                <button
                  type="button"
                  className="w-full inline-flex items-center justify-center gap-3 min-h-[42px] px-3 py-2.5 rounded-[8px] bg-[var(--onboarding-button)] text-[var(--onboarding-button-text)] text-[13px] font-medium leading-[1.4] cursor-pointer transition-[opacity,background-color] duration-150 ease-[ease] hover:opacity-[0.86] data-[connected=true]:bg-[#dbe9df] data-[connected=true]:text-[#327047] data-[connected=true]:border-transparent dark:data-[connected=true]:bg-[#203e33] dark:data-[connected=true]:text-[#9ed9af]"
                  data-connected={result.connected}
                  aria-label={
                    result.connected
                      ? intl.formatMessage(
                          {
                            id: `onboarding.agents.manageConnection`,
                            defaultMessage: `Manage {name} connection`,
                          },
                          {
                            name: value.title,
                          },
                        )
                      : void 0
                  }
                  onClick={() => handleAction2(item)}
                >
                  {result.connected ? (
                    <jsxRuntime.Fragment>
                      {intl.formatMessage(result.label)}
                      <CheckIcon size={15} />
                    </jsxRuntime.Fragment>
                  ) : (
                    <jsxRuntime.Fragment>
                      {intl.formatMessage(value.cta)}
                      <ArrowRightIcon size={15} />
                    </jsxRuntime.Fragment>
                  )}
                </button>
                <output className="text-[var(--onboarding-muted)] text-[11px] leading-[18px] min-h-[18px] mt-[7px]">
                  {result.connected ? `` : intl.formatMessage(result.label)}
                </output>
              </section>
            );
          })}
        </div>
        <div className="flex items-center gap-5 text-[var(--onboarding-muted)] text-xs before:content-[''] before:h-px before:bg-[var(--onboarding-line)] before:flex-1 after:content-[''] after:h-px after:bg-[var(--onboarding-line)] after:flex-1 leading-normal">
          <span>
            <FormattedMessage
              id="onboarding.agents.otherModels"
              defaultMessage="Or bring another model"
            />
          </span>
        </div>
        <section
          ref={ref}
          className="grid min-w-0 grid-flow-col auto-cols-[128px] gap-3.5 px-2 pt-7 pb-[22px] flex-none overflow-x-auto overflow-y-hidden overscroll-contain items-start focus-visible:outline-2 focus-visible:outline-solid focus-visible:outline-[var(--onboarding-text)] focus-visible:outline-offset-4 focus-visible:rounded-[8px] data-[overflow-right=true]:[mask-image:linear-gradient(to_right,#000_calc(100%_-_72px),transparent)]"
          data-overflow-right={state}
          onWheel={jU}
          aria-label={intl.formatMessage({
            id: `onboarding.agents.providers`,
            defaultMessage: `Model providers`,
          })}
          tabIndex={0}
        >
          {items2.map((item) => {
            let value = item.provider ?? item.id,
              result = handleAction(item);
            return (
              <div className="flex items-center flex-col gap-2.5 min-w-0 text-center" key={value}>
                <AgentSetupCard name={value} icon={item.icon} />
                <span className="text-xs leading-[1.4] min-h-[17px]">{item.title}</span>
                <button
                  type="button"
                  className="inline-flex items-center justify-center gap-1.5 min-h-7 border border-[var(--onboarding-line)] bg-[#ffffff30] rounded-[6px] px-3 py-[5px] text-[var(--onboarding-text)] text-[11px] leading-[1.4] cursor-pointer hover:bg-[#80808018] disabled:opacity-50 disabled:cursor-default data-[connected=true]:bg-[#dbe9df] data-[connected=true]:text-[#327047] data-[connected=true]:border-transparent dark:data-[connected=true]:bg-[#203e33] dark:data-[connected=true]:text-[#9ed9af]"
                  data-connected={result.connected}
                  onClick={() => handleAction2(item)}
                  aria-label={
                    result.connected
                      ? intl.formatMessage(
                          {
                            id: `onboarding.agents.manageProvider`,
                            defaultMessage: `Manage {name}`,
                          },
                          {
                            name: item.title,
                          },
                        )
                      : intl.formatMessage(
                          {
                            id: `onboarding.agents.setUpProvider`,
                            defaultMessage: `Set up {name}`,
                          },
                          {
                            name: item.title,
                          },
                        )
                  }
                >
                  {result.connected ? (
                    <jsxRuntime.Fragment>
                      <CheckIcon size={12} />
                      {` `}
                      <FormattedMessage id="onboarding.agents.connected" defaultMessage="Connected" />
                    </jsxRuntime.Fragment>
                  ) : result.label === C$.checking ? (
                    <FormattedMessage id="onboarding.agents.checking" defaultMessage="Checking…" />
                  ) : item.provider === `github-copilot` ? (
                    <FormattedMessage id="onboarding.agents.signIn" defaultMessage="Sign in" />
                  ) : (
                    <FormattedMessage id="onboarding.agents.setUp" defaultMessage="Set up" />
                  )}
                </button>
              </div>
            );
          })}
        </section>
        <div className="flex justify-center flex-wrap gap-x-7 gap-y-3">
          <button
            type="button"
            className="inline-flex items-center gap-[7px] text-[var(--onboarding-muted)] text-xs cursor-pointer px-0.5 py-1.5 hover:text-[var(--onboarding-text)] leading-normal"
            onClick={() => onSetupCustom()}
          >
            <FormattedMessage
              id="onboarding.agents.addCustomProvider"
              defaultMessage="Add a custom model provider"
            />
            <ArrowUpRightIcon size={14} />
          </button>
        </div>
        {customProviders.length > 0 && (
          <div className="flex justify-center flex-wrap gap-x-7 gap-y-3 mt-5">
            {customProviders.map(
              (item) =>
                item.custom && (
                  <button
                    type="button"
                    className="inline-flex items-center justify-center gap-1.5 min-h-7 border border-[var(--onboarding-line)] bg-[#ffffff30] rounded-[6px] px-3 py-[5px] text-[var(--onboarding-text)] text-[11px] leading-[1.4] cursor-pointer hover:bg-[#80808018] disabled:opacity-50 disabled:cursor-default data-[connected=true]:bg-[#dbe9df] data-[connected=true]:text-[#327047] data-[connected=true]:border-transparent dark:data-[connected=true]:bg-[#203e33] dark:data-[connected=true]:text-[#9ed9af]"
                    onClick={() => onSetupCustom(item.custom?.id)}
                    key={item.custom.id}
                  >
                    <ServerIcon size={14} />
                    {item.custom.name}
                    <ArrowUpRightIcon size={12} />
                  </button>
                ),
            )}
          </div>
        )}
      </div>
    </div>
  );
}

var w$ = {
  Opened: `onboarding-opened`,
  StepViewed: `onboarding-step-viewed`,
  Dismissed: `onboarding-dismissed`,
  Completed: `onboarding-completed`,
  AgentSetupStarted: `onboarding-agent-setup-started`,
  AgentSetupFinished: `onboarding-agent-setup-finished`,
  AgentProbeFinished: `onboarding-agent-probe-finished`,
  MCPConfigurationStarted: `onboarding-mcp-configuration-started`,
  MCPConfigurationFinished: `onboarding-mcp-configuration-finished`,
};
function b6r(arg1, arg2, arg3, arg4) {
  let {
      step,
      previousStep,
      agentType,
      provider,
      loginType,
      operation,
      outcome,
      status,
      requestError,
      integration,
      enabled,
      reportedEnabled,
    } = arg4,
    value =
      provider === void 0 || Qt.includes(provider) || [`anthropic`, `openai-codex`].includes(provider)
        ? provider
        : `custom`;
  try {
    arg1?.capture(arg3, {
      onboardingVersion: 1,
      onboardingRunId: arg2.onboardingRunId,
      source: arg2.source,
      step,
      previousStep,
      agentType,
      provider: value,
      loginType,
      operation,
      outcome,
      status,
      requestError,
      integration,
      enabled,
      reportedEnabled,
    });
  } catch (error) {
    Mu(error);
  }
}

async function x6r(arg1, arg2, arg3) {
  arg1?.(w$.AgentSetupStarted, arg2);
  try {
    await arg3();
  } catch (error) {
    throw (
      arg1?.(w$.AgentSetupFinished, {
        ...arg2,
        outcome: `error`,
      }),
      error
    );
  }
  arg1?.(w$.AgentSetupFinished, {
    ...arg2,
    outcome: `success`,
  });
}

var S6r = `Radio`;
var [C6r, w6r] = createContextScope(S6r);
var [T6r, E6r] = C6r(S6r);

export { AgentSetupCard, AgentsSetup, E6r, S6r, T6r, b6r, w$, w6r, x6r };
