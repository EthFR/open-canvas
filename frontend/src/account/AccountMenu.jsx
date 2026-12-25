import {
  AstroidIcon,
  Button,
  ChartNoAxesCombinedIcon,
  CheckIcon,
  ChevronDownIcon,
  ChevronRightIcon,
  ChevronsUpDownIcon,
  CircleAlertIcon,
  CircleArrowUpIcon,
  CircleUserRoundIcon,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
  FormattedMessage,
  GaugeIcon,
  InfinityIcon,
  InfoIcon,
  LoaderCircleIcon,
  LogOutIcon,
  Logger,
  MenuGroup,
  MenuGroupLabel,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  MenuSeparator,
  MenuTrigger,
  React,
  SettingsIcon,
  SubmenuRoot,
  SubmenuTrigger,
  Tooltip,
  Xj,
  classNames,
  clientType,
  defineMessages,
  jsxRuntime,
  mo,
  useIntl,
} from "../runtime.js";

var userMenuLogger = new Logger(`editor:user-menu`);
function UsageBar({ pct: pct2, colorClass, compact = false }) {
  let value = compact ? 14 : 18,
    value2 = compact ? 2 : 2.5,
    value3 = (value - value2) / 2,
    value4 = 2 * Math.PI * value3,
    value5 = value4 - (Math.min(100, Math.max(0, pct2)) / 100) * value4;
  return (
    <svg width={value} height={value} className="-rotate-90" aria-hidden="true">
      <circle
        cx={value / 2}
        cy={value / 2}
        r={value3}
        fill="none"
        strokeWidth={value2}
        className="stroke-muted-foreground/30"
      />
      <circle
        cx={value / 2}
        cy={value / 2}
        r={value3}
        fill="none"
        strokeWidth={value2}
        strokeLinecap="round"
        strokeDasharray={value4}
        strokeDashoffset={value5}
        className={classNames(`transition-all`, colorClass)}
      />
    </svg>
  );
}

function UsageCard({ usage, loading, onShowUsage, compact = false }) {
  let intl = useIntl();
  if (loading)
    return <LoaderCircleIcon className="w-3.5 h-3.5 shrink-0 animate-spin text-muted-foreground" />;
  if (!usage) return null;
  let value = usage.manageUrl && onShowUsage && (
      <button
        type="button"
        className="shrink-0 text-[11px] font-medium text-primary/70 transition-colors hover:text-primary"
        onClick={() => onShowUsage(usage.manageUrl)}
      >
        <FormattedMessage id="userMenu.showUsage" defaultMessage="Show usage" />
      </button>
    ),
    value2 = usage.used ?? 0,
    value3 = usage.limit === `unlimited`,
    value4 = typeof usage.limit == `number` ? usage.limit : 0,
    value5 = typeof usage.remaining == `number` ? usage.remaining : 0,
    value6 = value4 > 0 ? Math.min(100, (value2 / value4) * 100) : 0,
    value7 = !value3 && value5 === 0,
    value8 = value7
      ? `stroke-red-500`
      : !value3 && !value7 && value6 >= 80
        ? `stroke-amber-500`
        : `stroke-emerald-500`,
    value9 = value3
      ? intl.formatMessage(
          {
            id: `userMenu.mcpUsageUnlimited`,
            defaultMessage: `{used, plural, one {# active day} other {# active days}} of MCP usage this period · Unlimited`,
          },
          {
            used: value2,
          },
        )
      : intl.formatMessage(
          {
            id: `userMenu.mcpUsage`,
            defaultMessage: `{used, number} / {limit, plural, one {# active day} other {# active days}} of MCP usage this period`,
          },
          {
            used: value2,
            limit: value4,
          },
        );
  return (
    <div className="flex shrink-0 items-center gap-2">
      {value}
      <Tooltip content={value9}>
        <span className="flex items-center" tabIndex={-1}>
          {value3 ? (
            <InfinityIcon className="w-4 h-4 text-emerald-500" />
          ) : compact && value7 ? (
            <CircleAlertIcon className="size-3.5 stroke-[1.5] text-amber-500" />
          ) : (
            <UsageBar pct={value6} colorClass={value8} compact={compact} />
          )}
        </span>
      </Tooltip>
    </div>
  );
}

var ViewerWorkspaceTooltip = (
  <FormattedMessage
    id="userMenu.viewerWorkspaceTooltip"
    defaultMessage="You can't select workspace where you're only a viewer as your working workspace."
  />
);
function Ztn(arg1, { currentWorkspaceId, currentOrganizationId, userId }) {
  if (arg1.workspaces.length === 0) {
    let value2 = !!(currentWorkspaceId || currentOrganizationId);
    return [
      {
        key: arg1.id,
        name: arg1.name,
        isOrganization: true,
        selected:
          (!currentWorkspaceId && currentOrganizationId === arg1.id) ||
          (!value2 && userId !== void 0 && mo(arg1, userId)),
        disabled: false,
        selection: {
          organizationId: arg1.id,
          slug: arg1.ownerSlug ?? arg1.name,
          label: `${arg1.name} workspace`,
        },
      },
    ];
  }
  let value =
    !currentWorkspaceId &&
    (!currentOrganizationId || currentOrganizationId === arg1.id) &&
    userId !== void 0 &&
    mo(arg1, userId);
  return arg1.workspaces.map((item) => ({
    key: item.id,
    name: item.name,
    role: item.role,
    selected: currentWorkspaceId
      ? currentWorkspaceId === item.id
      : value && item.name.toLowerCase() === `shared`,
    disabled: item.role === `viewer`,
    selection: {
      organizationId: arg1.id,
      workspaceId: item.id,
      slug: arg1.ownerSlug ? `${arg1.ownerSlug}/${item.slug}` : item.slug,
      label: `${arg1.name} / ${item.name}`,
    },
  }));
}

function WorkspaceLabel({ option }) {
  return (
    <span className="truncate">
      {option.isOrganization ? (
        <FormattedMessage
          id="userMenu.organizationWorkspace"
          defaultMessage="{name} workspace"
          values={{
            name: option.name,
          }}
        />
      ) : (
        option.name
      )}
      {option.role && (
        <jsxRuntime.Fragment>
          {` `}
          <span className="text-[10px] text-muted-foreground">
            <FormattedMessage
              id="userMenu.workspaceRole"
              defaultMessage="({role, select, owner {owner} admin {admin} contributor {contributor} viewer {viewer} other {{role}}})"
              description="Your role in a workspace, shown after its name"
              values={{
                role: option.role,
              }}
            />
          </span>
        </jsxRuntime.Fragment>
      )}
    </span>
  );
}

function $tn({ billingEnabled, onLoadWorkspaces, onLoadUsage }) {
  let [groups, setGroups] = React.useState(),
    [loading, setLoading] = React.useState(false),
    [usageByOrg, setUsageByOrg] = React.useState({}),
    [usageLoading, setUsageLoading] = React.useState(false);
  return {
    groups,
    loading,
    usageByOrg,
    usageLoading,
    loadOnce: async () => {
      if (!(groups || loading)) {
        setLoading(true);
        try {
          let value = await onLoadWorkspaces();
          setGroups(value);
          billingEnabled &&
            onLoadUsage &&
            value.length > 0 &&
            (setUsageLoading(true),
            Promise.all(
              value.map(async (item) => {
                try {
                  let value2 = await onLoadUsage(item.id);
                  setUsageByOrg((arg1) => ({
                    ...arg1,
                    [item.id]: value2,
                  }));
                } catch (error) {
                  userMenuLogger.error(`Error loading usage:`, error);
                }
              }),
            ).finally(() => setUsageLoading(false)));
        } catch {
          setGroups([]);
        } finally {
          setLoading(false);
        }
      }
    },
  };
}

function WorkspaceList({
  groups,
  loading,
  usageByOrg,
  usageLoading,
  showUsage,
  currentWorkspaceId,
  currentOrganizationId,
  userId,
  onOpenUsage,
  onSelectWorkspace,
}) {
  return (
    <jsxRuntime.Fragment>
      {loading && !groups && (
        <div className="flex items-center justify-center py-4">
          <LoaderCircleIcon className="w-4 h-4 animate-spin text-muted-foreground" />
        </div>
      )}
      {groups?.length === 0 && (
        <div className="px-2 py-3 text-center text-xs text-muted-foreground">
          <FormattedMessage id="userMenu.noOrganizations" defaultMessage="No organizations" />
        </div>
      )}
      {groups?.map((arg1, arg2) => (
        <React.Fragment key={arg1.id}>
          {arg2 > 0 && <DropdownMenuSeparator className="dark:bg-sidebar-border" />}
          <div className="flex items-center gap-2 px-2 pt-1.5 pb-1">
            <p className="flex-1 truncate text-[11px] font-medium text-foreground">{arg1.name}</p>
            {showUsage && (
              <UsageCard
                usage={usageByOrg[arg1.id]}
                loading={usageLoading && !(arg1.id in usageByOrg)}
                onShowUsage={onOpenUsage}
              />
            )}
          </div>
          {Ztn(arg1, {
            currentWorkspaceId,
            currentOrganizationId,
            userId,
          }).map((item) =>
            item.disabled ? (
              <Tooltip side="right" className="max-w-52" content={ViewerWorkspaceTooltip} key={item.key}>
                <span className="block w-full">
                  <DropdownMenuItem
                    disabled
                    className="text-xs pl-4 gap-2 w-full"
                    onSelect={(event) => event.preventDefault()}
                  >
                    <CheckIcon className="w-3 h-3 opacity-0" />
                    <WorkspaceLabel option={item} />
                  </DropdownMenuItem>
                </span>
              </Tooltip>
            ) : (
              <DropdownMenuItem
                className="gap-2 rounded-md text-xs cursor-pointer"
                onClick={() => onSelectWorkspace(item.selection)}
                key={item.key}
              >
                <CheckIcon
                  className={classNames(`w-3.5 h-3.5 text-primary`, !item.selected && `opacity-0`)}
                />
                <WorkspaceLabel option={item} />
              </DropdownMenuItem>
            ),
          )}
        </React.Fragment>
      ))}
    </jsxRuntime.Fragment>
  );
}

function WorkspaceSwitcher({
  currentWorkspaceLabel,
  currentWorkspaceId,
  currentOrganizationId,
  userId,
  billingEnabled,
  onLoadWorkspaces,
  onLoadUsage,
  onOpenUsage,
  onSelectWorkspace,
}) {
  let intl = useIntl(),
    { groups, loading, usageByOrg, usageLoading, loadOnce } = $tn({
      billingEnabled,
      onLoadWorkspaces,
      onLoadUsage,
    }),
    value =
      currentWorkspaceLabel ??
      intl.formatMessage({
        id: `userMenu.personalWorkspace`,
        defaultMessage: `Personal workspace`,
      });
  return (
    <DropdownMenu
      onOpenChange={(event) => {
        event && loadOnce();
      }}
    >
      <DropdownMenuTrigger asChild>
        <button
          type="button"
          className="inline-flex min-w-0 max-w-[14rem] items-center gap-2 rounded-lg border border-border bg-background px-2.5 py-[7px] text-xs font-medium transition-colors hover:bg-muted/60"
        >
          <span className="truncate">{value}</span>
          <ChevronsUpDownIcon className="size-3 shrink-0 text-muted-foreground/70" />
        </button>
      </DropdownMenuTrigger>
      <DropdownMenuContent
        align="end"
        className="max-h-96 w-72 overflow-y-auto p-1 dark:bg-[color-mix(in_oklab,var(--accent)_60%,var(--popover))]"
      >
        <WorkspaceList
          groups={groups}
          loading={loading}
          usageByOrg={usageByOrg}
          usageLoading={usageLoading}
          showUsage={!!(billingEnabled && onLoadUsage)}
          currentWorkspaceId={currentWorkspaceId}
          currentOrganizationId={currentOrganizationId}
          userId={userId}
          onOpenUsage={onOpenUsage}
          onSelectWorkspace={onSelectWorkspace}
        />
      </DropdownMenuContent>
    </DropdownMenu>
  );
}

function UserProfileMenu({
  userEmail,
  needsProfileCompletion,
  onSignOut,
  onOpenSettings,
  tooltipSide = `bottom`,
}) {
  let intl = useIntl();
  return userEmail ? (
    <DropdownMenu>
      <Tooltip
        side={tooltipSide}
        content={intl.formatMessage({
          id: `userMenu.userProfile`,
          defaultMessage: `User profile`,
        })}
      >
        <DropdownMenuTrigger asChild>
          <Button
            variant="ghost"
            size="icon"
            aria-label={intl.formatMessage({
              id: `userMenu.userProfile`,
              defaultMessage: `User profile`,
            })}
            className="w-7 h-7 relative"
            tabIndex={-1}
          >
            <CircleUserRoundIcon className="w-4 h-4" />
            {needsProfileCompletion && (
              <span className="absolute -top-0.5 -right-0.5 flex h-2 w-2">
                <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-amber-400 opacity-75" />
                <span className="relative inline-flex rounded-full h-2 w-2 bg-gradient-to-br from-amber-400 to-orange-500" />
              </span>
            )}
          </Button>
        </DropdownMenuTrigger>
      </Tooltip>
      <DropdownMenuContent
        align={tooltipSide === `right` ? `start` : `end`}
        side={tooltipSide === `right` ? `right` : void 0}
        sideOffset={tooltipSide === `right` ? 10 : void 0}
        className="w-48"
        onCloseAutoFocus={(event) => event.preventDefault()}
      >
        <DropdownMenuItem onClick={onOpenSettings} className="cursor-pointer gap-2 text-xs">
          <SettingsIcon className="w-3.5 h-3.5" />
          <FormattedMessage id="userMenu.settings" defaultMessage="Settings" />
        </DropdownMenuItem>
        <DropdownMenuSeparator />
        <DropdownMenuItem onClick={onSignOut} className="cursor-pointer gap-2 text-xs">
          <LogOutIcon className="w-3.5 h-3.5" />
          <FormattedMessage id="userMenu.signOut" defaultMessage="Sign Out" />
        </DropdownMenuItem>
      </DropdownMenuContent>
    </DropdownMenu>
  ) : null;
}

var rnn = `rounded-xl border border-border dark:border-[rgb(160_178_204/0.13)] bg-island p-2 text-popover-foreground shadow-[0_4px_16px_rgb(0_0_0/0.05)] outline-none dark:shadow-[0_4px_16px_rgb(0_0_0/0.2)]`;
var LP = `flex w-full select-none items-center gap-2.5 rounded-md px-2.5 py-[9px] text-[13px] outline-none data-[highlighted]:bg-foreground/5 data-[disabled]:opacity-50`;
var RP = `size-4 shrink-0 text-muted-foreground`;
var inn = `mx-2.5 my-2 h-px bg-border dark:bg-foreground/10`;
function AccountMenu({
  userEmail,
  userRealName,
  userId,
  planName,
  planLoading,
  limitReached = false,
  limitsResetAt,
  onOpen,
  needsProfileCompletion,
  currentWorkspaceLabel,
  currentWorkspaceId,
  currentOrganizationId,
  billingEnabled,
  onCompleteProfile,
  onLoadWorkspaces,
  onLoadUsage,
  onOpenUsage,
  onSelectWorkspace,
  onUpgradePlan,
  onOpenUsageSettings,
  onOpenAgents,
  onOpenSettings,
  open,
  onOpenChange,
  anchor,
}) {
  let intl = useIntl(),
    result = onn(userEmail, userRealName),
    value = billingEnabled && planName,
    value2 = billingEnabled && limitReached;
  return (
    <MenuRoot
      open={open}
      onOpenChange={(event) => {
        event && onOpen?.();
        onOpenChange?.(event);
      }}
    >
      {open === void 0 && (
        <MenuTrigger
          aria-label={intl.formatMessage({
            id: `accountMenu.trigger`,
            defaultMessage: `Account menu`,
          })}
          className="group relative flex h-8 shrink-0 items-center gap-1.5 rounded-full p-1 pr-2 text-[13px] outline-none no-drag hover:bg-foreground/5 data-[popup-open]:bg-foreground/5 focus-visible:ring-2 focus-visible:ring-ring dark:hover:bg-foreground/10 dark:data-[popup-open]:bg-foreground/10"
        >
          <AccountAvatar
            initial={snn(result)}
            planName={billingEnabled ? planName : void 0}
            planLoading={!!(billingEnabled && planLoading)}
            limitReached={limitReached}
            needsProfileCompletion={!!needsProfileCompletion}
          />
        </MenuTrigger>
      )}
      {open && <MenuTrigger aria-hidden tabIndex={-1} className="hidden" />}
      <MenuPortal>
        <MenuPositioner
          align="end"
          sideOffset={10}
          anchor={anchor}
          className="z-50 outline-none no-drag"
        >
          <MenuPopup
            className={classNames(rnn, `w-[332px] max-w-[var(--available-width)]`)}
            finalFocus={(arg1) => arg1 === `keyboard`}
          >
            {needsProfileCompletion ? (
              <MenuItem
                className={classNames(LP, `items-start text-amber-600 dark:text-amber-400`)}
                onClick={onCompleteProfile}
              >
                <CircleAlertIcon className="mt-0.5 size-4 shrink-0" />
                <span className="leading-snug">
                  <FormattedMessage
                    id="accountMenu.completeProfile"
                    defaultMessage="Please complete your profile to continue using OpenCanvas"
                  />
                </span>
              </MenuItem>
            ) : (
              <div className="flex items-center justify-between gap-1 p-2.5 text-[13px]">
                <span className="flex min-w-0 flex-col gap-1">
                  <span className="truncate font-medium">{result}</span>
                  {userEmail && (
                    <span className="truncate text-xs text-muted-foreground">{userEmail}</span>
                  )}
                </span>
                {value && (
                  <MenuItem
                    className="shrink-0 cursor-default select-none rounded-full outline-none data-[highlighted]:bg-foreground/5"
                    onClick={onOpenUsageSettings}
                  >
                    <PlanBadge planName={planName} limitReached={limitReached} />
                  </MenuItem>
                )}
              </div>
            )}
            {value2 && (
              <LimitCard
                resetsAt={limitsResetAt}
                onUpgradePlan={onUpgradePlan}
                onSeeUsage={onOpenUsageSettings}
              />
            )}
            <MenuSeparator className={inn} />
            {billingEnabled && onUpgradePlan && !limitReached && (
              <MenuItem className={LP} onClick={onUpgradePlan}>
                <CircleArrowUpIcon className={RP} />
                <FormattedMessage id="accountMenu.upgradePlan" defaultMessage="Upgrade plan" />
              </MenuItem>
            )}
            {billingEnabled && (
              <MenuItem className={LP} onClick={onOpenUsageSettings}>
                <ChartNoAxesCombinedIcon className={RP} />
                <FormattedMessage id="accountMenu.usage" defaultMessage="Usage" />
              </MenuItem>
            )}
            {onOpenAgents && (
              <MenuItem className={LP} onClick={onOpenAgents}>
                <AstroidIcon className={RP} />
                <FormattedMessage id="accountMenu.agents" defaultMessage="Agents" />
              </MenuItem>
            )}
            <MenuItem className={LP} onClick={onOpenSettings}>
              <SettingsIcon className={RP} />
              <FormattedMessage id="accountMenu.settings" defaultMessage="Settings" />
            </MenuItem>
            {onLoadWorkspaces && onSelectWorkspace && (
              <jsxRuntime.Fragment>
                <MenuSeparator className={inn} />
                <AccountWorkspaceMenu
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
              </jsxRuntime.Fragment>
            )}
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
    </MenuRoot>
  );
}

function onn(arg1, arg2) {
  return arg2?.trim() || arg1?.split(`@`)[0] || ``;
}

function snn(arg1) {
  return (arg1.trim()[0] ?? `?`).toUpperCase();
}

function AccountAvatar({
  initial,
  planName,
  planLoading,
  limitReached,
  needsProfileCompletion,
  compact = false,
}) {
  return (
    <jsxRuntime.Fragment>
      <span
        className={classNames(
          `flex shrink-0 items-center justify-center rounded-full border border-foreground/12 text-xs dark:border-foreground/15`,
          compact ? `size-[22px]` : `size-6 font-medium`,
        )}
      >
        {initial}
      </span>
      {planLoading ? (
        <LoaderCircleIcon className="size-3 shrink-0 animate-spin text-muted-foreground" />
      ) : (
        planName && <PlanBadge planName={planName} limitReached={limitReached} compact={compact} />
      )}
      <ChevronDownIcon className="size-2.5 shrink-0 text-muted-foreground" />
      {needsProfileCompletion && (
        <span className="absolute -top-0.5 -right-0.5 size-2 rounded-full bg-gradient-to-br from-amber-400 to-orange-500" />
      )}
    </jsxRuntime.Fragment>
  );
}

function PlanBadge({ planName, limitReached, compact = false }) {
  let intl = useIntl();
  return (
    <span
      className={classNames(
        `flex shrink-0 items-center gap-1.5 rounded-full border border-foreground/12 text-xs dark:border-foreground/15`,
        compact ? `h-[22px] px-[9px]` : `h-6 px-2.5 font-medium`,
      )}
    >
      {planName}
      {limitReached && (
        <span
          className="size-1.5 shrink-0 rounded-full bg-amber-500"
          role="img"
          aria-label={intl.formatMessage({
            id: `accountMenu.limitReached`,
            defaultMessage: `Limit reached`,
          })}
        />
      )}
    </span>
  );
}

var unn = `flex h-7.5 select-none items-center rounded-md px-3 text-xs font-semibold outline-none transition-colors`;
function LimitCard({ resetsAt, onUpgradePlan, onSeeUsage }) {
  let intl = useIntl(),
    value;
  value = onUpgradePlan
    ? intl.formatMessage({
        id: `accountMenu.limitCard.upgrade`,
        defaultMessage: `Upgrade to get OpenCanvas at full power`,
      })
    : resetsAt
      ? intl.formatMessage(
          {
            id: `accountMenu.limitCard.resetsOn`,
            defaultMessage: `Your limits reset on {date}`,
          },
          {
            date: intl.formatDate(new Date(resetsAt), {
              month: `short`,
              day: `numeric`,
            }),
          },
        )
      : intl.formatMessage({
          id: `accountMenu.limitCard.resetsNextPeriod`,
          defaultMessage: `Your limits reset with the next billing period`,
        });
  return (
    <div className="mx-2.5 mt-1 mb-3 flex flex-col gap-3 rounded-xl bg-foreground/5 p-4 dark:bg-foreground/10">
      <div className="flex items-center gap-3.5">
        <div className="flex min-w-0 flex-1 flex-col gap-1 text-xs">
          <span className="font-medium">
            <FormattedMessage
              id="accountMenu.limitCard.title"
              defaultMessage="You've hit one or more plan limits"
            />
          </span>
          <p className="leading-[1.45] text-muted-foreground">{value}</p>
        </div>
        <span className="flex size-8.5 shrink-0 items-center justify-center rounded-lg border border-foreground/12 dark:border-foreground/18">
          <GaugeIcon className="size-5 stroke-[1.5] text-amber-500 dark:text-amber-400" />
        </span>
      </div>
      <div className="flex gap-2">
        {onUpgradePlan && (
          <MenuItem
            className={classNames(
              unn,
              `bg-foreground text-background data-[highlighted]:bg-foreground/90 dark:bg-white dark:data-[highlighted]:bg-white/90`,
            )}
            onClick={onUpgradePlan}
          >
            <FormattedMessage id="accountMenu.upgradePlan" defaultMessage="Upgrade plan" />
          </MenuItem>
        )}
        <MenuItem
          className={classNames(
            unn,
            `border border-foreground/12 bg-transparent font-medium data-[highlighted]:bg-foreground/5 dark:border-foreground/18`,
          )}
          onClick={onSeeUsage}
        >
          <FormattedMessage id="accountMenu.limitCard.seeUsage" defaultMessage="See usage" />
        </MenuItem>
      </div>
    </div>
  );
}

function AccountWorkspaceMenu({
  currentWorkspaceLabel,
  currentWorkspaceId,
  currentOrganizationId,
  userId,
  billingEnabled,
  onLoadWorkspaces,
  onLoadUsage,
  onOpenUsage,
  onSelectWorkspace,
}) {
  let { groups, loading, usageByOrg, usageLoading, loadOnce } = $tn({
      billingEnabled,
      onLoadWorkspaces,
      onLoadUsage,
    }),
    intl = useIntl(),
    value = !!(billingEnabled && onLoadUsage);
  return (
    <SubmenuRoot
      onOpenChange={(event) => {
        event && loadOnce();
      }}
    >
      <SubmenuTrigger className={classNames(LP, `py-[7px]`)}>
        <span className="flex min-w-0 flex-1 flex-col gap-1">
          <span className="flex items-center gap-1 text-xs text-muted-foreground">
            <FormattedMessage id="accountMenu.workspace" defaultMessage="Workspace" />
            <Tooltip
              side="left"
              className="max-w-56"
              content={intl.formatMessage({
                id: `accountMenu.workspaceTooltip`,
                defaultMessage: `New shares and OpenCanvas AI usage go to this workspace.`,
              })}
            >
              <InfoIcon className="size-3 shrink-0 text-muted-foreground/70" />
            </Tooltip>
          </span>
          <span className="truncate">
            {currentWorkspaceLabel ??
              intl.formatMessage({
                id: `userMenu.personalWorkspace`,
                defaultMessage: `Personal workspace`,
              })}
          </span>
        </span>
        <ChevronRightIcon className="size-3.5 shrink-0 text-muted-foreground" />
      </SubmenuTrigger>
      <MenuPortal>
        <MenuPositioner
          sideOffset={12}
          collisionAvoidance={{
            align: `none`,
          }}
          className="z-50 outline-none no-drag"
        >
          <MenuPopup
            className={classNames(
              rnn,
              `max-h-[var(--available-height)] w-[332px] max-w-[var(--available-width)] overflow-y-auto`,
            )}
          >
            {loading && !groups && (
              <div className="flex items-center justify-center py-4">
                <LoaderCircleIcon className="size-4 animate-spin text-muted-foreground" />
              </div>
            )}
            {groups?.length === 0 && (
              <div className="px-2.5 py-3 text-center text-xs text-muted-foreground">
                <FormattedMessage id="userMenu.noOrganizations" defaultMessage="No organizations" />
              </div>
            )}
            {groups?.map((arg1, arg2) => (
              <React.Fragment key={arg1.id}>
                {arg2 > 0 && <MenuSeparator className={classNames(inn, `my-1.5`)} />}
                <MenuGroup>
                  <MenuGroupLabel
                    className={`flex items-center gap-2 px-2.5 pt-1.5 pb-1 [&_button]:font-normal [&_button]:text-primary/50`}
                  >
                    <span className="flex-1 truncate text-xs text-muted-foreground">{arg1.name}</span>
                    {value && (
                      <UsageCard
                        usage={usageByOrg[arg1.id]}
                        loading={usageLoading && !(arg1.id in usageByOrg)}
                        onShowUsage={onOpenUsage}
                        compact
                      />
                    )}
                  </MenuGroupLabel>
                  {Ztn(arg1, {
                    currentWorkspaceId,
                    currentOrganizationId,
                    userId,
                  }).map((item) => {
                    let result = (
                      <MenuItem
                        disabled={item.disabled}
                        className={classNames(LP, `gap-2 py-1.5`)}
                        onClick={() => onSelectWorkspace(item.selection)}
                        key={item.key}
                      >
                        <CheckIcon
                          className={classNames(
                            `size-3.5 shrink-0 text-primary`,
                            !item.selected && `opacity-0`,
                          )}
                        />
                        <span className="truncate">
                          {item.isOrganization ? (
                            <FormattedMessage
                              id="userMenu.organizationWorkspace"
                              defaultMessage="{name} workspace"
                              values={{
                                name: item.name,
                              }}
                            />
                          ) : (
                            item.name
                          )}
                          {item.role && (
                            <span className="text-xs text-muted-foreground">
                              {` `}
                              <FormattedMessage
                                id="userMenu.workspaceRole"
                                defaultMessage="({role, select, owner {owner} admin {admin} contributor {contributor} viewer {viewer} other {{role}}})"
                                description="Your role in a workspace, shown after its name"
                                values={{
                                  role: item.role,
                                }}
                              />
                            </span>
                          )}
                        </span>
                      </MenuItem>
                    );
                    return item.disabled ? (
                      <Tooltip
                        side="right"
                        className="max-w-52"
                        content={ViewerWorkspaceTooltip}
                        key={item.key}
                      >
                        <span className="block w-full">{result}</span>
                      </Tooltip>
                    ) : (
                      result
                    );
                  })}
                </MenuGroup>
              </React.Fragment>
            ))}
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
    </SubmenuRoot>
  );
}

async function pnn(arg1) {
  try {
    await navigator.clipboard.writeText(arg1);
  } catch (error) {
    if (!mnn(arg1)) throw error;
  }
}

function mnn(arg1) {
  let activeElement = document.activeElement,
    result = document.createElement(`textarea`);
  result.value = arg1;
  result.readOnly = true;
  result.style.position = `fixed`;
  result.style.opacity = `0`;
  document.body.append(result);
  result.select();
  try {
    return document.execCommand(`copy`);
  } finally {
    result.remove();
    activeElement instanceof HTMLElement && activeElement.focus();
  }
}

var zP = (function (arg1) {
  arg1[(arg1.Dialog = 0)] = `Dialog`;
  arg1[(arg1.SignIn = 1)] = `SignIn`;
  return arg1;
})({});
var BP = [];
var hnn = new Set();
function gnn() {
  for (let value of hnn) value();
}

function _nn(arg1) {
  hnn.add(arg1);
  return () => hnn.delete(arg1);
}

function VP() {
  let value;
  for (let value2 of BP) {
    if (value2.kind === 1) return 1;
    value = value2.kind;
  }
  return value;
}

function vnn(arg1, arg2) {
  React.useLayoutEffect(() => {
    if (arg2 === null) return;
    let options = {
      kind: arg1,
      element: arg2,
    };
    BP.push(options);
    gnn();
    return () => {
      BP.splice(BP.indexOf(options), 1);
      gnn();
    };
  }, [arg1, arg2]);
}

function ynn() {
  for (let value = BP.length - 1; value >= 0; value--) {
    let value2 = BP[value];
    if (value2.kind === 1) return;
    if (value2.element?.isConnected) {
      value2.element.dispatchEvent(
        new PointerEvent(`pointerdown`, {
          bubbles: true,
          cancelable: true,
          pointerType: `mouse`,
          button: 0,
        }),
      );
      return;
    }
  }
}

var HP = defineMessages({
  deviceCodeTimeout: {
    id: `activation.error.deviceCodeTimeout`,
    defaultMessage: `Sign-in timed out before the code was authorized. Please try again.`,
  },
  browserTimeout: {
    id: `activation.error.browserTimeout`,
    defaultMessage: `It looks like you didn't finish signing in in the browser. Please try again.`,
  },
  signInFailed: {
    id: `activation.error.signInFailed`,
    defaultMessage: `Sign-in failed. Please try again.`,
  },
  newPasswordRequired: {
    id: `activation.error.newPasswordRequired`,
    defaultMessage: `Password is required`,
  },
  usernameRequired: {
    id: `activation.error.usernameRequired`,
    defaultMessage: `Username is required`,
  },
  displayNameRequired: {
    id: `activation.error.displayNameRequired`,
    defaultMessage: `Display name is required`,
  },
  saveProfileFailed: {
    id: `activation.error.saveProfileFailed`,
    defaultMessage: `Failed to save profile. Please try again.`,
  },
});
var bnn = defineMessages({
  continueAs: {
    id: `activation.web.continueAs`,
    defaultMessage: `Continue as {email}`,
  },
  signedInAs: {
    id: `activation.web.signedInAs`,
    defaultMessage: `You're signed in to OpenCanvas as <b>{email}</b>. Connect this editor to that account.`,
  },
});
var xnn = 1500;
var Snn = Xj({
  id: `activation.signedIn`,
  defaultMessage: `You're now signed in`,
});
var Cnn = Xj({
  id: `activation.profile.alreadyCompleted`,
  defaultMessage: `Your profile was already completed from another session. Loading your existing profile…`,
});
var UP = defineMessages({
  confirmCode: {
    id: `activation.web.confirmCode`,
    defaultMessage: `Confirm this code in your browser, then return here.`,
  },
  completeInBrowser: {
    id: `activation.web.completeInBrowser`,
    defaultMessage: `Complete sign-in in your browser, then return here.`,
  },
  completeInNewTab: {
    id: `activation.web.completeInNewTab`,
    defaultMessage: `Complete sign-in in the new tab.`,
  },
  codeExplainer: {
    id: `activation.web.codeExplainer`,
    defaultMessage: `We'll show a short code for you to confirm in the browser.`,
  },
  browserExplainer: {
    id: `activation.web.opensInBrowser`,
    defaultMessage: `Sign-in opens in your browser.`,
  },
  newTabExplainer: {
    id: `activation.web.opensInNewTab`,
    defaultMessage: `Sign-in opens in a new tab. Your document stays open.`,
  },
});
function wnn(arg1, arg2, arg3, arg4) {
  return arg1
    ? arg2
      ? UP.confirmCode
      : arg4
        ? UP.completeInNewTab
        : UP.completeInBrowser
    : arg3
      ? UP.codeExplainer
      : arg4
        ? UP.newTabExplainer
        : UP.browserExplainer;
}

var Tnn = Xj({
  id: `activation.submit.saveProfile`,
  defaultMessage: `Save & Continue`,
});
var WP = `h-[52px] px-4 border border-[#d4d4d4] rounded-lg focus:outline-none focus:ring-1 focus:ring-[#222222] focus:border-transparent text-base text-[#222222] placeholder:text-[#adadb2] transition-all font-sans`;
var GP = `text-[14px] font-normal text-[#222222] leading-[1.5] font-sans`;
var Enn = `text-[13px] text-gray-500 font-medium text-center font-sans hover:text-gray-700 transition-colors`;
var Dnn = `absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600 text-sm font-sans`;
function Onn() {
  return clientType;
}

export {
  AccountAvatar,
  AccountMenu,
  Cnn,
  Dnn,
  Enn,
  GP,
  HP,
  Onn,
  Snn,
  Tnn,
  UserProfileMenu,
  VP,
  WP,
  WorkspaceSwitcher,
  _nn,
  bnn,
  onn,
  pnn,
  snn,
  vnn,
  wnn,
  xnn,
  ynn,
  zP,
};
