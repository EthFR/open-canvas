import {
  ArrowUpRightIcon,
  CircleAlertIcon,
  FormattedMessage,
  LogOutIcon,
  PlusIcon,
  React,
  TrashIcon,
  VisualInput,
  WorkspaceSwitcher,
  classNames,
  defineMessages,
  kE,
  ro,
  t6,
  u6,
  useIntl,
} from "../runtime.js";

function AccountSettings({
  userEmail,
  userRealName,
  profileUrl,
  needsProfileCompletion,
  currentWorkspaceLabel,
  currentWorkspaceId,
  currentOrganizationId,
  userId,
  billingEnabled,
  onCompleteProfile,
  onOpenProfile,
  onLoadWorkspaces,
  onLoadUsage,
  onOpenUsage,
  onSelectWorkspace,
  onSignOut,
}) {
  let intl = useIntl(),
    result = intl.formatMessage({
      id: `settings.account.profile`,
      defaultMessage: `Profile`,
    }),
    value = userRealName?.trim() || userEmail || result,
    result2 = <FormattedMessage id="settings.account.editProfile" defaultMessage="Edit profile" />;
  return (
    <div className="flex flex-col gap-8 pb-12">
      <h3 className="text-[22px] font-medium">
        <FormattedMessage id="settings.account.title" defaultMessage="Account" />
      </h3>
      <AgentNamesGroup title={result}>
        {needsProfileCompletion ? (
          <AgentNameField
            label={intl.formatMessage({
              id: `settings.account.completeProfile`,
              defaultMessage: `Please complete your profile to continue using OpenCanvas`,
            })}
            labelClassName="text-amber-600 dark:text-amber-400"
            leading={<CircleAlertIcon className="size-4 shrink-0 text-amber-500" />}
          >
            <button type="button" onClick={onCompleteProfile} className={S8r}>
              {result2}
            </button>
          </AgentNameField>
        ) : (
          <AgentNameField
            label={value}
            description={userRealName?.trim() ? userEmail : void 0}
            leading={
              <span className="flex size-9 shrink-0 items-center justify-center rounded-full border border-border text-xs font-semibold text-foreground/70">
                {C8r(value)}
              </span>
            }
          >
            <button
              type="button"
              onClick={() => onOpenProfile?.(`settings`)}
              disabled={!profileUrl}
              className={S8r}
            >
              {result2}
              <ArrowUpRightIcon className="size-[13px] text-muted-foreground" />
            </button>
          </AgentNameField>
        )}
      </AgentNamesGroup>
      {onLoadWorkspaces && onSelectWorkspace && (
        <AgentNamesGroup
          title={intl.formatMessage({
            id: `settings.account.workspace`,
            defaultMessage: `Workspace`,
          })}
        >
          <AgentNameField
            label={intl.formatMessage({
              id: `settings.account.currentWorkspace`,
              defaultMessage: `Current workspace`,
            })}
            description={intl.formatMessage({
              id: `settings.account.currentWorkspaceDescription`,
              defaultMessage: `New files and usage are tied to this workspace.`,
            })}
          >
            <WorkspaceSwitcher
              currentWorkspaceLabel={currentWorkspaceLabel}
              currentWorkspaceId={currentWorkspaceId}
              currentOrganizationId={currentOrganizationId}
              userId={userId}
              billingEnabled={billingEnabled}
              onLoadWorkspaces={onLoadWorkspaces}
              onLoadUsage={onLoadUsage}
              onOpenUsage={onOpenUsage}
              onSelectWorkspace={onSelectWorkspace}
            />
          </AgentNameField>
        </AgentNamesGroup>
      )}
      <button
        type="button"
        onClick={onSignOut}
        className="-mx-2 flex cursor-default items-center gap-1.5 self-start rounded-[7px] px-2 py-1.5 text-[13px] font-medium text-muted-foreground transition-colors hover:bg-foreground/[0.05] hover:text-foreground"
      >
        <LogOutIcon className="size-3.5" />
        <FormattedMessage id="settings.account.signOut" defaultMessage="Sign out" />
      </button>
    </div>
  );
}

var S8r = `inline-flex shrink-0 items-center gap-1 rounded-lg border border-border bg-background px-3 py-[7px] text-xs font-medium transition-colors hover:bg-muted/60 disabled:pointer-events-none disabled:opacity-50`;
function C8r(arg1) {
  let result = arg1.split(/\s+/).filter(Boolean);
  return (result.length > 1 ? result[0][0] + result[1][0] : (result[0]?.[0] ?? ``)).toUpperCase();
}

function AgentNamesGroup({ title, children }) {
  return (
    <section>
      <h4 className="pb-3 text-sm font-medium">{title}</h4>
      {children}
    </section>
  );
}

function AgentNameField({ label, labelClassName, description, leading, children }) {
  return (
    <div className="flex flex-wrap items-center gap-x-4 gap-y-3 border-y border-border py-3.5">
      <div className="flex min-w-[160px] flex-1 items-center gap-4">
        {leading}
        <div className="flex min-w-0 flex-1 flex-col gap-[3px]">
          <span
            className={classNames(`text-[13px] font-medium [overflow-wrap:anywhere]`, labelClassName)}
          >
            {label}
          </span>
          {description && (
            <span className="text-xs leading-[1.4] text-muted-foreground [overflow-wrap:anywhere]">
              {description}
            </span>
          )}
        </div>
      </div>
      {children}
    </div>
  );
}

var E8r = defineMessages({
  default: {
    id: `settings.agentNames.categoryDefault`,
    defaultMessage: `Default`,
    description: `Default set of agent names`,
  },
  artists: {
    id: `settings.agentNames.categoryArtists`,
    defaultMessage: `Artists`,
  },
  philosophers: {
    id: `settings.agentNames.categoryPhilosophers`,
    defaultMessage: `Philosophers`,
  },
  inventors: {
    id: `settings.agentNames.categoryInventors`,
    defaultMessage: `Inventors`,
  },
  wizards: {
    id: `settings.agentNames.categoryWizards`,
    defaultMessage: `Wizards`,
  },
  scientists: {
    id: `settings.agentNames.categoryScientists`,
    defaultMessage: `Scientists`,
  },
  custom: {
    id: `settings.agentNames.categoryCustom`,
    defaultMessage: `Custom Names`,
  },
});
var D8r = Object.keys(E8r);
function AgentNamesSettings({ agentSettings, hideHeader = false }) {
  let intl = useIntl(),
    { agentProfileTemplates, activeNameCategory } = React.useSyncExternalStore(
      agentSettings.subscribe,
      () => agentSettings.getSnapshot(),
    ),
    value = activeNameCategory === `custom`,
    memo = React.useMemo(
      () =>
        Array.from(
          {
            length: agentProfileTemplates.length,
          },
          () => ro(),
        ),
      [agentProfileTemplates.length],
    ),
    handleAction = (arg1, arg2) => {
      let items = [...agentProfileTemplates];
      items[arg1] = {
        ...items[arg1],
        ...arg2,
      };
      agentSettings.setAgentProfileTemplates(items);
    },
    result = intl.formatMessage({
      id: `settings.agentNames.nameSet`,
      defaultMessage: `Name set`,
      description: `Group of predefined agent names to choose from`,
    });
  return (
    <div className="flex flex-col pb-12">
      {!hideHeader && (
        <h3 className="pb-8 text-[22px] font-medium">
          <FormattedMessage id="settings.agentNames.title" defaultMessage="Agent names" />
        </h3>
      )}
      <div className="flex flex-col gap-1">
        <h4 className="pb-2 text-[13px] font-medium">{result}</h4>
        <fieldset
          aria-label={result}
          className="inline-flex min-w-0 max-w-full flex-wrap gap-0.5 self-start rounded-[9px] bg-muted p-[3px] dark:bg-accent/60"
        >
          {D8r.map((item) => (
            <button
              type="button"
              aria-pressed={activeNameCategory === item}
              onClick={() => agentSettings.setActiveNameCategory(item)}
              className={classNames(
                `shrink-0 rounded-[7px] px-3 py-1.5 text-xs font-medium transition-colors`,
                activeNameCategory === item
                  ? `bg-background text-foreground shadow-sm dark:bg-foreground/[0.16]`
                  : `text-muted-foreground hover:text-foreground`,
              )}
              key={item}
            >
              <FormattedMessage {...E8r[item]} />
            </button>
          ))}
        </fieldset>
      </div>
      <div className={`flex flex-col pt-6 [&>*:last-child]:border-b-0`}>
        {agentProfileTemplates.map((item, index) => {
          let result2 = t6([...item.color, 1]),
            result3 = (
              <span
                className="size-2.5 shrink-0 rounded-[3px]"
                style={{
                  backgroundColor: result2,
                }}
              />
            );
          return (
            <div
              className={classNames(
                `flex items-center gap-3 border-b border-border`,
                value ? `py-2` : `py-3`,
              )}
              key={memo[index]}
            >
              {value ? (
                <VisualInput
                  value={result2}
                  onCommit={(event) => {
                    let [value2, value3, value4] = u6(event);
                    handleAction(index, {
                      color: [value2, value3, value4],
                    });
                  }}
                  className="-mx-1.5 flex size-[22px] shrink-0 items-center justify-center rounded-md hover:bg-foreground/[0.05]"
                >
                  {result3}
                </VisualInput>
              ) : (
                result3
              )}
              {value ? (
                <input
                  value={item.name}
                  maxLength={30}
                  placeholder={intl.formatMessage({
                    id: `settings.agentNames.namePlaceholder`,
                    defaultMessage: `Agent name`,
                  })}
                  aria-label={intl.formatMessage(
                    {
                      id: `settings.agentNames.nameLabel`,
                      defaultMessage: `Agent name {number}`,
                    },
                    {
                      number: index + 1,
                    },
                  )}
                  onChange={(event) =>
                    handleAction(index, {
                      name: event.target.value,
                    })
                  }
                  className="-mx-2 h-7 min-w-0 flex-1 rounded-md bg-transparent px-2 text-[13px] font-medium outline-none placeholder:text-muted-foreground/70 hover:bg-foreground/[0.03] focus:bg-foreground/[0.04]"
                />
              ) : (
                <span className="min-w-0 flex-1 truncate text-[13px] font-medium">{item.name}</span>
              )}
              {value && (
                <button
                  type="button"
                  aria-label={
                    item.name
                      ? intl.formatMessage(
                          {
                            id: `settings.agentNames.remove`,
                            defaultMessage: `Remove {name}`,
                          },
                          {
                            name: item.name,
                          },
                        )
                      : intl.formatMessage({
                          id: `settings.agentNames.removeUnnamed`,
                          defaultMessage: `Remove agent name`,
                        })
                  }
                  onClick={() =>
                    agentSettings.setAgentProfileTemplates(
                      agentProfileTemplates.filter((item2, index2) => index2 !== index),
                    )
                  }
                  className="flex size-7 shrink-0 items-center justify-center rounded-md text-muted-foreground transition-colors hover:bg-foreground/[0.05] hover:text-destructive"
                >
                  <TrashIcon className="size-3.5" />
                </button>
              )}
            </div>
          );
        })}
        {value && agentProfileTemplates.length < 20 && (
          <button
            type="button"
            onClick={() => {
              let result2 = u6(kE[agentProfileTemplates.length % kE.length]);
              agentSettings.setAgentProfileTemplates([
                ...agentProfileTemplates,
                {
                  name: ``,
                  color: [result2[0], result2[1], result2[2]],
                },
              ]);
            }}
            className="flex items-center gap-3 py-3 text-[13px] font-medium text-muted-foreground transition-colors hover:text-foreground"
          >
            <PlusIcon className="size-2.5 shrink-0" />
            <FormattedMessage id="settings.agentNames.add" defaultMessage="Add name" />
          </button>
        )}
      </div>
    </div>
  );
}

export { AccountSettings, AgentNamesSettings };
