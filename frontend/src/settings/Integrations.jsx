import {
  CheckIcon,
  CopyIcon,
  FormattedMessage,
  HostedMcpConnection,
  IpcSingleton,
  MinusIcon,
  PNt,
  PlusIcon,
  Qj,
  React,
  SettingsRadio,
  Urn,
  WebMcpStatus,
  ao,
  cM,
  classNames,
  co,
  defineMessages,
  fF,
  iM,
  jsxRuntime,
  lo,
  n8r,
  oo,
  platform,
  rM,
  so,
  useIntl,
} from "../runtime.js";

function IntegrationSettings({
  integrations,
  mcpConfig,
  webMCPManager,
  hostedMCPManager,
  onToggleIntegration,
}) {
  let result = PNt(`hosted-mcp-server-access`);
  return (
    <div className="pb-12">
      <h3 className="pb-8 text-[22px] font-medium">{`MCP`}</h3>
      <div className="flex flex-col gap-8">
        {platform.isElectron && <McpSettings />}
        {platform.isBrowser && result && <HostedAgents hostedMCPManager={hostedMCPManager} />}
        {platform.isBrowser ? (
          <WebMcpSettings webMCPManager={webMCPManager} />
        ) : (
          <McpConfiguration
            integrations={integrations}
            mcpConfig={mcpConfig}
            onToggleIntegration={onToggleIntegration}
          />
        )}
      </div>
    </div>
  );
}

function IntegrationSection({ title, description, children }) {
  return (
    <section>
      <div className="flex flex-col gap-1 pb-4">
        <h4 className="text-sm font-medium">{title}</h4>
        <p className="text-xs leading-[1.4] text-muted-foreground">{description}</p>
      </div>
      {children}
    </section>
  );
}

function IntegrationContent({ children }) {
  return <div className={`border-y border-border [&>*:last-child]:border-b-0`}>{children}</div>;
}

function IntegrationRow({ label, children }) {
  return (
    <div className="flex items-center justify-between gap-4 border-b border-border py-3">
      <span className="text-[13px]">{label}</span>
      {children}
    </div>
  );
}

var F8r = `inline-flex shrink-0 items-center gap-1.5 rounded-lg border border-border bg-background text-xs font-medium transition-colors hover:bg-muted/60 disabled:pointer-events-none disabled:opacity-50`;
var I8r = [
  {
    name: `linear`,
    label: `Linear`,
    config: {
      url: `https://mcp.linear.app/mcp`,
    },
  },
  {
    name: `notion`,
    label: `Notion`,
    config: {
      url: `https://mcp.notion.com/mcp`,
    },
  },
  {
    name: `mobbin`,
    label: `Mobbin`,
    config: {
      url: `https://api.mobbin.com/mcp`,
    },
  },
];
var L8r = `{
  "mcpServers": {}
}
`;
function R8r(arg1) {
  try {
    let result = JSON.parse(arg1);
    if (typeof result.mcpServers == `object` && result.mcpServers !== null)
      return new Set(Object.keys(result.mcpServers));
  } catch {}
}

function McpSettings() {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    [state, setState] = React.useState(),
    [state2, setState2] = React.useState(``),
    [state3, setState3] = React.useState(),
    [state4, setState4] = React.useState(false);
  React.useEffect(() => {
    let value3 = false;
    iPC
      .request(`agent-mcp-config-get`)
      .then((result) => {
        value3 || (setState(result), setState2(result));
      })
      .catch((error) => {
        value3 || setState3(error instanceof Error ? error.message : String(error));
      });
    return () => {
      value3 = true;
    };
  }, [iPC]);
  let value = state !== void 0 && state2 !== state,
    memo = React.useMemo(() => R8r(state2), [state2]),
    handleAction = async (arg1, arg2) => {
      setState4(true);
      setState3(void 0);
      try {
        await iPC.request(`agent-mcp-config-set`, {
          config: arg1,
        });
        let value3 = await iPC.request(`agent-mcp-config-get`);
        setState(value3);
        setState2(value3);
        Qj.success(arg2);
      } catch (error) {
        setState2(arg1);
        setState3(error instanceof Error ? error.message : String(error));
      } finally {
        setState4(false);
      }
    },
    [state5, setState5] = React.useState(false);
  React.useEffect(() => {
    if (!state5) return;
    let result = setTimeout(() => setState5(false), 3e3);
    return () => clearTimeout(result);
  }, [state5]);
  let handleAction2 = (arg1, arg2) => {
      let value3;
      try {
        value3 = JSON.parse(state2);
      } catch {
        setState3(
          intl.formatMessage(
            {
              id: `settings.mcp.fixJsonBeforeToggle`,
              defaultMessage: `{added, select, true {Fix the JSON above before removing {name}} other {Fix the JSON above before adding {name}}}`,
            },
            {
              added: String(arg2),
              name: arg1.label,
            },
          ),
        );
        return;
      }
      let options = {
        ...value3.mcpServers,
      };
      arg2 ? delete options[arg1.name] : (options[arg1.name] = arg1.config);
      let result = JSON.stringify(
        {
          ...value3,
          mcpServers: options,
        },
        null,
        2,
      );
      handleAction(
        result,
        intl.formatMessage(
          {
            id: `settings.mcp.shortcutToggled`,
            defaultMessage: `{added, select, true {Removed {name}} other {Added {name}}}`,
          },
          {
            added: String(arg2),
            name: arg1.label,
          },
        ),
      );
    },
    handleClick = () => {
      state5
        ? (setState5(false),
          handleAction(
            L8r,
            intl.formatMessage({
              id: `settings.mcp.serversReset`,
              defaultMessage: `MCP servers reset`,
            }),
          ))
        : setState5(true);
    },
    value2 = state === L8r && state2 === L8r;
  return (
    <IntegrationSection
      title={intl.formatMessage(
        {
          id: `settings.mcp.serversTitle`,
          defaultMessage: `Add MCP servers to {productName}`,
        },
        {
          productName: platform.productName,
        },
      )}
      description={
        <FormattedMessage
          id="settings.mcp.serversDescription"
          defaultMessage="Give the agents on the canvas tools from your own MCP servers."
        />
      }
    >
      <div className="overflow-hidden rounded-[10px] border border-border bg-muted/40 focus-within:ring-2 focus-within:ring-ring/30">
        <textarea
          aria-label={intl.formatMessage({
            id: `settings.mcp.serversJson`,
            defaultMessage: `MCP servers JSON`,
          })}
          className="block min-h-[120px] h-40 w-full resize-y bg-transparent px-3.5 py-3 font-mono text-xs leading-[1.6] outline-none"
          spellCheck={false}
          value={state2}
          disabled={state === void 0}
          onChange={(event) => {
            setState2(event.target.value);
            setState3(void 0);
          }}
        />
        <div className="flex items-center justify-between gap-3 border-t border-border bg-background py-2 pr-2 pl-3.5">
          <div className="flex flex-wrap items-center gap-1.5">
            <span className="pr-0.5 text-xs text-muted-foreground">
              <FormattedMessage
                id="settings.mcp.popular"
                defaultMessage="Popular"
                description="Label before a list of popular MCP servers"
              />
            </span>
            {I8r.map((item) => {
              let value3 = memo?.has(item.name) ?? false;
              return (
                <button
                  type="button"
                  className={classNames(F8r, `group px-[9px] py-1`)}
                  title={intl.formatMessage(
                    {
                      id: `settings.mcp.toggleShortcut`,
                      defaultMessage: `{added, select, true {Remove {name}} other {Add {name}}}`,
                    },
                    {
                      added: String(value3),
                      name: item.label,
                    },
                  )}
                  disabled={state4 || state === void 0}
                  onClick={() => handleAction2(item, value3)}
                  key={item.name}
                >
                  {value3 ? (
                    <jsxRuntime.Fragment>
                      <CheckIcon className="size-[13px] text-foreground/70 group-hover:hidden" />
                      <MinusIcon className="hidden size-[13px] text-foreground/70 group-hover:block" />
                    </jsxRuntime.Fragment>
                  ) : (
                    <PlusIcon className="size-[13px] text-foreground/70" />
                  )}
                  {item.label}
                </button>
              );
            })}
          </div>
          <div className="flex shrink-0 items-center gap-1.5">
            <button
              type="button"
              className={classNames(
                F8r,
                `px-3 py-1`,
                state5 && `border-destructive/50 text-destructive`,
              )}
              disabled={value2 || state4 || state === void 0}
              onClick={handleClick}
            >
              {state5 ? (
                <FormattedMessage id="settings.mcp.confirmReset" defaultMessage="Confirm reset" />
              ) : (
                <FormattedMessage id="settings.mcp.reset" defaultMessage="Reset" />
              )}
            </button>
            <button
              type="button"
              className="shrink-0 rounded-lg bg-foreground px-3 py-[5px] text-xs font-medium text-background transition-colors hover:bg-foreground/90 disabled:pointer-events-none disabled:opacity-40"
              disabled={!value || state4}
              onClick={() =>
                void handleAction(
                  state2,
                  intl.formatMessage({
                    id: `settings.mcp.serversSaved`,
                    defaultMessage: `MCP servers saved`,
                  }),
                )
              }
            >
              <FormattedMessage id="settings.mcp.save" defaultMessage="Save" />
            </button>
          </div>
        </div>
      </div>
      {state3 && <p className="pt-2 text-xs text-destructive">{state3}</p>}
    </IntegrationSection>
  );
}

function McpConfiguration({ integrations, mcpConfig, onToggleIntegration }) {
  let intl = useIntl(),
    handleAction = async () => {
      await navigator.clipboard.writeText(mcpConfig);
      Qj.success(
        intl.formatMessage({
          id: `settings.mcp.configCopied`,
          defaultMessage: `Copied MCP config to clipboard`,
        }),
      );
    };
  return (
    <IntegrationSection
      title={intl.formatMessage(
        {
          id: `settings.mcp.externalAgentsTitle`,
          defaultMessage: `Use {productName} from other agents`,
        },
        {
          productName: platform.productName,
        },
      )}
      description={
        <FormattedMessage
          id="settings.mcp.externalAgentsDescription"
          defaultMessage="Let external agents like Claude Code design in {productName} through its MCP server. Turned-on tools are configured each time {productName} starts."
          values={{
            productName: platform.productName,
          }}
        />
      }
    >
      <IntegrationContent>
        {integrations.supported.map((item) => {
          let result = integrations.active.includes(item);
          return (
            <IntegrationRow label={Urn[item]} key={item}>
              <SettingsRadio
                checked={result}
                onCheckedChange={(event) => onToggleIntegration(item, event)}
              />
            </IntegrationRow>
          );
        })}
        <IntegrationRow
          label={intl.formatMessage({
            id: `settings.mcp.otherClients`,
            defaultMessage: `Other MCP clients`,
          })}
        >
          <button
            type="button"
            className={classNames(F8r, `px-2.5 py-[5px]`)}
            onClick={() => void handleAction()}
          >
            <CopyIcon className="size-[13px] text-foreground/70" />
            <FormattedMessage id="settings.mcp.copyConfig" defaultMessage="Copy MCP config" />
          </button>
        </IntegrationRow>
      </IntegrationContent>
    </IntegrationSection>
  );
}

function HostedAgents({ hostedMCPManager }) {
  let intl = useIntl(),
    [value, value2] = cM(`isHostedMCPAllowed`),
    result = iM(),
    { status } = React.useSyncExternalStore(result.subscribe, result.getState);
  return status === rM.SignedIn ? (
    <IntegrationSection
      title={intl.formatMessage(
        {
          id: `settings.mcp.onlineAgentsTitle`,
          defaultMessage: `Use {productName} from online agents`,
        },
        {
          productName: platform.productName,
        },
      )}
      description={
        <FormattedMessage
          id="settings.mcp.onlineAgentsDescription"
          defaultMessage="Online agents connected to the {productName} MCP server, like Claude or ChatGPT, can read and edit the documents you have open in this browser. Applies to every tab."
          values={{
            productName: platform.productName,
          }}
        />
      }
    >
      <IntegrationContent>
        <IntegrationRow
          label={intl.formatMessage({
            id: `settings.mcp.onlineAgentsAllow`,
            defaultMessage: `Allow online agents`,
          })}
        >
          <div className="flex items-center gap-3">
            {value && hostedMCPManager && <HostedMcpConnection manager={hostedMCPManager} />}
            <SettingsRadio checked={value} onCheckedChange={value2} />
          </div>
        </IntegrationRow>
      </IntegrationContent>
    </IntegrationSection>
  ) : null;
}

function WebMcpSettings({ webMCPManager }) {
  let intl = useIntl(),
    result = fF.isSupported(),
    result2 = fF.isEnabled();
  return (
    <IntegrationSection
      title={intl.formatMessage(
        {
          id: `settings.mcp.browserAgentsTitle`,
          defaultMessage: `Use {productName} from browser agents`,
        },
        {
          productName: platform.productName,
        },
      )}
      description={
        result ? (
          <FormattedMessage
            id="settings.mcp.webMCPDescription"
            defaultMessage="Browser AI agents that support WebMCP can design in this document. Turning it on reloads the editor."
          />
        ) : (
          <FormattedMessage
            id="settings.mcp.webMCPUnsupported"
            defaultMessage="Your browser doesn't support WebMCP, so it can't be turned on here."
          />
        )
      }
    >
      <IntegrationContent>
        <IntegrationRow
          label={intl.formatMessage({
            id: `settings.mcp.webMCPTools`,
            defaultMessage: `WebMCP tools`,
          })}
        >
          <SettingsRadio
            checked={result2}
            disabled={!result}
            onCheckedChange={() => {
              let value = new URL(window.location.href);
              result2 ? value.searchParams.delete(`webmcp`) : value.searchParams.set(`webmcp`, ``);
              window.location.assign(value.toString());
            }}
          />
        </IntegrationRow>
      </IntegrationContent>
      {result2 && (
        <div className="pt-8">
          <h4 className="pb-4 text-sm font-medium">
            <FormattedMessage id="settings.mcp.registeredTools" defaultMessage="Registered tools" />
          </h4>
          <div className="max-h-80 overflow-y-auto rounded-[10px] border border-border bg-background p-2">
            {webMCPManager ? (
              <McpConnection manager={webMCPManager} />
            ) : (
              <p className="px-2 py-1.5 text-[13px] text-muted-foreground">
                <FormattedMessage
                  id="settings.mcp.toolsNeedDocument"
                  defaultMessage="Tools are registered while an editable document is open."
                />
              </p>
            )}
          </div>
        </div>
      )}
    </IntegrationSection>
  );
}

function McpConnection({ manager }) {
  let result = n8r(manager);
  return <WebMcpStatus status={result} />;
}

function W8r(arg1, arg2, arg3) {
  return arg2 == null
    ? arg1.formatMessage({
        id: `upgrade.price.custom`,
        defaultMessage: `Custom`,
        description: `Shown instead of a price for plans with custom pricing`,
      })
    : arg1.formatNumber(arg2 / 100, {
        style: `currency`,
        currency: arg3.toUpperCase(),
        trailingZeroDisplay: `stripIfInteger`,
      });
}

function G8r(arg1, arg2) {
  let value = new Date(new Date(arg2).getTime() - 1);
  return arg1.formatDate(value, {
    month: `long`,
    day: `numeric`,
  });
}

function K8r(arg1, arg2) {
  return arg2 === `year` ? (arg1.annual ?? arg1.monthly) : (arg1.monthly ?? arg1.annual);
}

function q8r(arg1) {
  return !arg1 || arg1.unitAmount === null
    ? null
    : arg1.interval === `year`
      ? Math.round(arg1.unitAmount / 12)
      : arg1.unitAmount;
}

function J8r(arg1) {
  let unitAmount = arg1.monthly?.unitAmount,
    unitAmount2 = arg1.annual?.unitAmount;
  if (unitAmount == null || unitAmount2 == null || unitAmount === 0) return null;
  let result = Math.round((1 - unitAmount2 / 12 / unitAmount) * 100);
  return result > 0 ? result : null;
}

function Y8r(arg1, arg2, arg3) {
  try {
    let value = new URL(arg1);
    value.searchParams.set(`interval`, arg2);
    arg3 && value.searchParams.set(`checkout`, arg3);
    return value.toString();
  } catch {
    return `${arg1}${arg1.includes(`?`) ? `&` : `?`}interval=${arg2}${arg3 ? `&checkout=${encodeURIComponent(arg3)}` : ``}`;
  }
}

function X8r(arg1, arg2, arg3, arg4) {
  let value =
    arg4 === void 0
      ? {
          plan: ``,
          planKnown: `no`,
        }
      : {
          plan: arg4,
          planKnown: `yes`,
        };
  switch (arg2) {
    case void 0:
      return arg1.formatMessage({
        id: `upgrade.limit.any`,
        defaultMessage: `You've hit one or more plan limits.`,
      });
    case lo:
      return arg1.formatMessage(
        {
          id: `upgrade.limit.premiumImageFeatures`,
          defaultMessage: `Premium image and SVG models, background removal and replacement, and image vectorization aren't included in your {planKnown, select, yes {{plan}} other {current}} plan.`,
        },
        value,
      );
    case oo:
      return arg1.formatMessage(
        {
          id: `upgrade.limit.inferenceBudget`,
          defaultMessage: `You've used the hosted AI model credits included in your {planKnown, select, yes {{plan}} other {current}} plan this billing period.`,
        },
        value,
      );
    case so:
      return arg3 === void 0
        ? arg1.formatMessage(
            {
              id: `upgrade.limit.parallelAgents`,
              defaultMessage: `Your {planKnown, select, yes {{plan}} other {current}} plan limits how many agents can work in parallel.`,
            },
            value,
          )
        : arg1.formatMessage(
            {
              id: `upgrade.limit.parallelAgentsCount`,
              defaultMessage: `Your {planKnown, select, yes {{plan}} other {current}} plan runs up to {limit, plural, one {# agent} other {# agents}} at a time.`,
            },
            {
              ...value,
              limit: arg3,
            },
          );
    case co:
      if (arg3 !== void 0)
        return arg1.formatMessage(
          {
            id: `upgrade.limit.imageGenerations`,
            defaultMessage: `You've used all {limit, number} image and SVG generations included in your {planKnown, select, yes {{plan}} other {current}} plan this billing period.`,
          },
          {
            ...value,
            limit: arg3,
          },
        );
      break;
    case ao:
      if (arg3 !== void 0)
        return arg1.formatMessage(
          {
            id: `upgrade.limit.mcpUsageDays`,
            defaultMessage: `You've used {limit, plural, one {# free day} other {# free days}} of designing with agents this month.`,
          },
          {
            limit: arg3,
          },
        );
  }
  return arg1.formatMessage(
    {
      id: `upgrade.limit.generic`,
      defaultMessage: `You've reached the usage limit of your {planKnown, select, yes {{plan}} other {current}} plan.`,
    },
    value,
  );
}

var Z8r = defineMessages({
  dailyAgents: {
    id: `upgrade.pro.dailyAgents`,
    defaultMessage: `Design with agents every day`,
  },
  imageGenerations: {
    id: `upgrade.pro.imageGenerations`,
    defaultMessage: `350 image and SVG generations per month`,
  },
  hostedCredits: {
    id: `upgrade.pro.hostedCredits`,
    defaultMessage: `Included credits for hosted AI models`,
  },
  parallelAgents: {
    id: `upgrade.pro.parallelAgents`,
    defaultMessage: `Build and prototype faster with up to 3 agents working in parallel`,
  },
  developerKeys: {
    id: `upgrade.pro.developerKeys`,
    defaultMessage: `Organization developer keys for CLI and CI/CD`,
  },
  members: {
    id: `upgrade.pro.members`,
    defaultMessage: `Member and role management`,
  },
  billing: {
    id: `upgrade.pro.billing`,
    defaultMessage: `Centralized billing`,
  },
  usage: {
    id: `upgrade.pro.usage`,
    defaultMessage: `Usage tracking`,
  },
});
var Q8r = defineMessages({
  everythingInPro: {
    id: `upgrade.ultra.everythingInPro`,
    defaultMessage: `Everything in Pro`,
  },
  hostedCredits: {
    id: `upgrade.ultra.hostedCredits`,
    defaultMessage: `Extended usage with more credits for hosted AI models`,
  },
  imageGenerations: {
    id: `upgrade.ultra.imageGenerations`,
    defaultMessage: `750 image and SVG generations per month`,
  },
  parallelAgents: {
    id: `upgrade.ultra.parallelAgents`,
    defaultMessage: `Explore more ideas at the same time with up to 6 agents working in parallel`,
  },
  sharedUsage: {
    id: `upgrade.ultra.sharedUsage`,
    defaultMessage: `One shared pool of usage for your whole team`,
  },
  teamWorkspaces: {
    id: `upgrade.ultra.teamWorkspaces`,
    defaultMessage: `Team workspaces with member roles`,
  },
});
var $8r = Object.values(Z8r);
var exr = Object.values(Q8r);
function txr(arg1) {
  return /ultra/i.test(arg1);
}

function nxr(arg1) {
  return txr(arg1) ? `pen-gold.png` : `pen-silver.png`;
}

export { $8r, G8r, IntegrationSettings, J8r, K8r, W8r, X8r, Y8r, exr, nxr, q8r, txr };
