import {
  $qt,
  AccountSettings,
  AgentNamesSettings,
  AgentProviderRow,
  AgentSettings,
  ArrowUpRightIcon,
  AstroidIcon,
  BJt,
  Button,
  ChartNoAxesCombinedIcon,
  ChatSettings,
  DialogDescriptionSlot,
  ExperiencesSettings,
  FocusIcon,
  FormattedMessage,
  GeneralSettings,
  Grid2x2CheckIcon,
  Grid3x3Icon,
  Hrn,
  IUt,
  IntegrationSettings,
  IpcSingleton,
  Jqt,
  Kqt,
  MessageSquareIcon,
  ModalContent,
  PaletteIcon,
  ModalTitle,
  Qa,
  RYt,
  React,
  SKt,
  SettingsIcon,
  SparklesIcon,
  TerminalIcon,
  ThemesSettings,
  UsageSettings,
  Vmr,
  Vrn,
  classNames,
  dF,
  defineMessages,
  eo,
  gXt,
  iM,
  jsxRuntime,
  ka,
  lo,
  mqt,
  platform,
  rM,
  useIntl,
} from "../runtime.js";

function SettingsDialog({
  open,
  section,
  mode = `settings`,
  userEmail,
  userRealName,
  profileUrl,
  needsProfileCompletion,
  currentWorkspaceLabel,
  currentWorkspaceId,
  currentOrganizationId,
  userId,
  billingEnabled,
  integrations,
  mcpConfig,
  agentSettings,
  agentsEnabled = true,
  webMCPManager,
  hostedMCPManager,
  colorScheme,
  onColorSchemeChange,
  onOpenChange,
  onSectionChange,
  onToggleIntegration,
  onAgentSet,
  onOpenTerminal,
  onCompleteProfile,
  onOpenProfile,
  onLoadWorkspaces,
  onLoadUsage,
  onOpenUsage,
  onSelectWorkspace,
  plan,
  planLoading,
  onLoadUsageSummary,
  onUpgradePlan,
  premiumImageModelsEnabled,
  onUpgradeFeature,
  onOpenBilling,
}) {
  let intl = useIntl(),
    [state, setState] = React.useState(false),
    ref = React.useRef(void 0),
    value = agentsEnabled ? agentSettings : void 0,
    result = iM(),
    value2 = React.useSyncExternalStore(result.subscribe, result.getState).status === rM.SignedIn,
    value3 = value2 && !!billingEnabled;
  React.useEffect(() => {
    if (!open) return;
    localStorage.setItem(Vmr, `true`);
    let handleAction2 = (arg1) => {
      arg1.key === `Escape` && (arg1.preventDefault(), onOpenChange(false));
    };
    window.addEventListener(`keydown`, handleAction2);
    return () => window.removeEventListener(`keydown`, handleAction2);
  }, [open, onOpenChange]);
  let options = {
      id: `general`,
      label: intl.formatMessage({
        id: `settings.nav.general`,
        defaultMessage: `General`,
      }),
      icon: SettingsIcon,
    },
    options2 = {
      id: `mcp`,
      label: `MCP`,
      icon: TerminalIcon,
    },
    value4 = value
      ? [
          options,
          {
            id: `themes`,
            label: intl.formatMessage({
              id: `settings.nav.themes`,
              defaultMessage: `Themes`,
            }),
            icon: PaletteIcon,
          },
          {
            id: `experiences`,
            label: intl.formatMessage({
              id: `settings.nav.experiences`,
              defaultMessage: `Experiences`,
            }),
            icon: SparklesIcon,
          },
          {
            id: `agents`,
            label: intl.formatMessage({
              id: `settings.nav.agents`,
              defaultMessage: `Agents`,
            }),
            icon: ({ className }) => <AstroidIcon className={className} />,
          },
          {
            id: `agent-names`,
            label: intl.formatMessage({
              id: `settings.nav.agentNames`,
              defaultMessage: `Agent names`,
            }),
            icon: RYt,
          },
          {
            id: `chat`,
            label: intl.formatMessage({
              id: `settings.nav.chat`,
              defaultMessage: `Chat`,
            }),
            icon: MessageSquareIcon,
          },
          options2,
        ]
      : [options, {
            id: `themes`,
            label: intl.formatMessage({
              id: `settings.nav.themes`,
              defaultMessage: `Themes`,
            }),
            icon: PaletteIcon,
          }, {
            id: `experiences`,
            label: intl.formatMessage({
              id: `settings.nav.experiences`,
              defaultMessage: `Experiences`,
            }),
            icon: SparklesIcon,
          }, options2],
    value5 = value2
      ? [
          {
            id: `account`,
            label: intl.formatMessage({
              id: `settings.nav.account`,
              defaultMessage: `Account`,
            }),
            icon: gXt,
            showBadge: needsProfileCompletion,
          },
          ...(value3
            ? [
                {
                  id: `usage`,
                  label: intl.formatMessage({
                    id: `settings.nav.usage`,
                    defaultMessage: `Usage and billing`,
                  }),
                  icon: ChartNoAxesCombinedIcon,
                },
              ]
            : []),
        ]
      : [],
    value6 = mode === `wizard`,
    result2 = value4.filter((item) => item.id !== `general` && item.id !== `chat` && item.id !== `experiences`),
    result3 = result2.findIndex((item) => item.id === section),
    value7 = result3 === -1 ? 0 : result3,
    id2 = result2[value7]?.id,
    value8 =
      value6 && id2
        ? id2
        : (!value2 && section === `account`) || (!value3 && section === `usage`)
          ? `general`
          : section,
    items = [...value4, ...value5],
    value9 = value8 === `agents` && state;
  React.useEffect(() => {
    open && value6 && id2 && section !== id2 && onSectionChange(id2);
  }, [id2, value6, onSectionChange, open, section]);
  React.useEffect(() => {
    open &&
      ((!value2 && section === `account`) || (!value3 && section === `usage`)) &&
      onSectionChange(`general`);
  }, [open, value2, value3, section, onSectionChange]);
  React.useEffect(() => {
    open && value8 !== `agents` && setState(false);
  }, [value8, open]);
  let handleAction = (arg1) => {
    let value10 = result2[arg1];
    value10 && onSectionChange(value10.id);
  };
  return (
    <DialogDescriptionSlot open={open} onOpenChange={onOpenChange}>
      <ModalContent
        className={`w-[calc(100%-2rem)] max-w-[1100px] grid-cols-[minmax(0,1fr)] rounded-3xl outline-none sm:rounded-3xl p-0 gap-0 overflow-hidden select-none [&_input]:select-text [&_textarea]:select-text !slide-in-from-top-0 !slide-in-from-left-0 !slide-out-to-top-0 !slide-out-to-left-0`}
        closeButtonClassName={
          value6
            ? void 0
            : `top-3.5 right-3.5 flex size-7 items-center justify-center rounded-[7px] text-muted-foreground opacity-100 transition-colors hover:bg-foreground/[0.05] hover:text-foreground focus:ring-0 focus:ring-offset-0 focus-visible:ring-2`
        }
        onOpenAutoFocus={(event) => event.preventDefault()}
      >
        <ModalTitle className="sr-only">
          {value6 ? (
            <FormattedMessage
              id="settings.wizard.title"
              defaultMessage="{productName} Setup"
              values={{
                productName: platform.productName,
              }}
            />
          ) : (
            <FormattedMessage id="settings.dialog.title" defaultMessage="Settings" />
          )}
        </ModalTitle>
        {value6 ? (
          <div className="flex h-[min(850px,calc(100vh-120px))] flex-col">
            <div className="flex-1 overflow-y-auto px-8 py-10 flex flex-col min-h-0">
              <div className="mb-5 flex items-center gap-2.5">
                {result2.map((item, index) => (
                  <button
                    type="button"
                    onClick={() => handleAction(index)}
                    className={classNames(
                      `h-1.5 w-7 shrink-0 rounded-full transition-colors`,
                      index <= value7 ? `bg-blue-700` : `bg-[#2a2a2a]`,
                    )}
                    aria-label={intl.formatMessage(
                      {
                        id: `settings.wizard.goToStep`,
                        defaultMessage: `Go to step {step}: {section}`,
                      },
                      {
                        step: index + 1,
                        section: item.label,
                      },
                    )}
                    key={item.id}
                  />
                ))}
                <span className="text-xs font-medium text-[#777777]">
                  <FormattedMessage
                    id="settings.wizard.stepOf"
                    defaultMessage="Step {step} of {count}"
                    values={{
                      step: value7 + 1,
                      count: result2.length,
                    }}
                  />
                </span>
              </div>
              <div
                className="flex flex-1 min-h-0 flex-col animate-in fade-in slide-in-from-bottom-1 duration-300"
                key={value8}
              >
                <SettingsPage
                  displayedSection={value8}
                  userEmail={userEmail}
                  userRealName={userRealName}
                  profileUrl={profileUrl}
                  needsProfileCompletion={needsProfileCompletion}
                  currentWorkspaceLabel={currentWorkspaceLabel}
                  currentWorkspaceId={currentWorkspaceId}
                  currentOrganizationId={currentOrganizationId}
                  userId={userId}
                  billingEnabled={billingEnabled}
                  agentSettings={value}
                  colorScheme={colorScheme}
                  onColorSchemeChange={onColorSchemeChange}
                  onOpenChange={onOpenChange}
                  onAgentSet={onAgentSet}
                  onOpenTerminal={onOpenTerminal}
                  onCompleteProfile={onCompleteProfile}
                  onOpenProfile={onOpenProfile}
                  onLoadWorkspaces={onLoadWorkspaces}
                  onLoadUsage={onLoadUsage}
                  onOpenUsage={onOpenUsage}
                  onSelectWorkspace={onSelectWorkspace}
                  plan={plan}
                  planLoading={planLoading}
                  onLoadUsageSummary={onLoadUsageSummary}
                  onUpgradePlan={onUpgradePlan}
                  premiumImageModelsEnabled={premiumImageModelsEnabled}
                  onUpgradeFeature={onUpgradeFeature}
                  onOpenBilling={onOpenBilling}
                  open={open}
                  isWizard={value6}
                  onAgentsSetupViewChange={setState}
                  goBackToAgentsPickerRef={ref}
                  integrations={integrations}
                  mcpConfig={mcpConfig}
                  onToggleIntegration={onToggleIntegration}
                  webMCPManager={webMCPManager}
                  hostedMCPManager={hostedMCPManager}
                  agentsEnabled={agentsEnabled}
                />
              </div>
            </div>
            <div className="flex justify-end border-t px-8 py-4">
              <div className="flex items-center gap-2">
                <Button
                  type="button"
                  variant="outline"
                  disabled={value7 === 0 && !value9}
                  onClick={() => {
                    value9 ? ref.current?.() : handleAction(value7 - 1);
                  }}
                >
                  {value9 ? (
                    <FormattedMessage id="settings.wizard.ok" defaultMessage="OK" />
                  ) : (
                    <FormattedMessage id="settings.wizard.back" defaultMessage="Back" />
                  )}
                </Button>
                {!value9 && (
                  <Button
                    type="button"
                    className="bg-foreground text-background hover:bg-foreground/90"
                    onClick={() => {
                      value7 === result2.length - 1 ? onOpenChange(false) : handleAction(value7 + 1);
                    }}
                  >
                    {value7 === result2.length - 1 ? (
                      <FormattedMessage id="settings.wizard.finish" defaultMessage="Finish" />
                    ) : (
                      <FormattedMessage id="settings.wizard.next" defaultMessage="Next" />
                    )}
                  </Button>
                )}
              </div>
            </div>
          </div>
        ) : (
          <div className="flex h-[min(695px,calc(100vh-120px))]">
            <aside className="flex w-14 shrink-0 flex-col gap-4 border-r border-border bg-muted px-2 py-5 dark:border-sidebar-border/40 dark:bg-popover/75 sm:w-[232px] sm:px-5 sm:py-8">
              <h2 className="hidden pl-[11px] text-base font-medium sm:block">
                <FormattedMessage id="settings.dialog.title" defaultMessage="Settings" />
              </h2>
              <nav
                className="flex min-h-0 flex-col gap-px overflow-y-auto"
                aria-label={intl.formatMessage({
                  id: `settings.nav.label`,
                  defaultMessage: `Settings sections`,
                })}
              >
                {items.map((item) => (
                  <AgentProviderRow
                    item={item}
                    isActive={value8 === item.id}
                    onClick={() => onSectionChange(item.id)}
                    key={item.id}
                  />
                ))}
              </nav>
              {value2 && (
                <div className="mt-auto hidden flex-col gap-1 sm:flex">
                  <div className="flex min-w-0 flex-col gap-1 pt-2.5 pr-1 pb-1 pl-3 text-[13px]">
                    <span className="truncate font-medium">
                      {userRealName?.trim() || userEmail?.split(`@`)[0]}
                    </span>
                    {userEmail && <span className="truncate text-muted-foreground">{userEmail}</span>}
                  </div>
                  {profileUrl && onOpenProfile && (
                    <button
                      type="button"
                      onClick={() => onOpenProfile()}
                      className="flex h-9 items-center gap-1.5 rounded-[7px] px-3 text-[13px] font-medium text-muted-foreground transition-colors hover:text-foreground"
                    >
                      <FormattedMessage
                        id="settings.nav.accountSettings"
                        defaultMessage="Account settings"
                      />
                      <ArrowUpRightIcon className="size-3.5 shrink-0" />
                    </button>
                  )}
                </div>
              )}
            </aside>
            <div className="flex min-h-0 min-w-0 flex-1 flex-col overflow-y-auto p-5 sm:p-8 bg-popover [--background:var(--popover)] dark:[--border:color-mix(in_oklab,var(--sidebar-border)_80%,transparent)]">
              <div
                className="flex flex-1 min-h-0 flex-col animate-in fade-in slide-in-from-bottom-1 duration-300"
                key={value8}
              >
                <SettingsPage
                  displayedSection={value8}
                  userEmail={userEmail}
                  userRealName={userRealName}
                  profileUrl={profileUrl}
                  needsProfileCompletion={needsProfileCompletion}
                  currentWorkspaceLabel={currentWorkspaceLabel}
                  currentWorkspaceId={currentWorkspaceId}
                  currentOrganizationId={currentOrganizationId}
                  userId={userId}
                  billingEnabled={billingEnabled}
                  agentSettings={value}
                  colorScheme={colorScheme}
                  onColorSchemeChange={onColorSchemeChange}
                  onOpenChange={onOpenChange}
                  onAgentSet={onAgentSet}
                  onOpenTerminal={onOpenTerminal}
                  onCompleteProfile={onCompleteProfile}
                  onOpenProfile={onOpenProfile}
                  onLoadWorkspaces={onLoadWorkspaces}
                  onLoadUsage={onLoadUsage}
                  onOpenUsage={onOpenUsage}
                  onSelectWorkspace={onSelectWorkspace}
                  plan={plan}
                  planLoading={planLoading}
                  onLoadUsageSummary={onLoadUsageSummary}
                  onUpgradePlan={onUpgradePlan}
                  premiumImageModelsEnabled={premiumImageModelsEnabled}
                  onUpgradeFeature={onUpgradeFeature}
                  onOpenBilling={onOpenBilling}
                  open={open}
                  isWizard={value6}
                  onAgentsSetupViewChange={setState}
                  goBackToAgentsPickerRef={ref}
                  integrations={integrations}
                  mcpConfig={mcpConfig}
                  onToggleIntegration={onToggleIntegration}
                  webMCPManager={webMCPManager}
                  hostedMCPManager={hostedMCPManager}
                  agentsEnabled={agentsEnabled}
                />
              </div>
            </div>
          </div>
        )}
      </ModalContent>
    </DialogDescriptionSlot>
  );
}

function SettingsPage({
  displayedSection,
  userEmail,
  userRealName,
  profileUrl,
  needsProfileCompletion,
  currentWorkspaceLabel,
  currentWorkspaceId,
  currentOrganizationId,
  userId,
  billingEnabled,
  agentSettings,
  colorScheme,
  onColorSchemeChange,
  onOpenChange,
  onAgentSet,
  onOpenTerminal,
  onCompleteProfile,
  onOpenProfile,
  onLoadWorkspaces,
  onLoadUsage,
  onOpenUsage,
  onSelectWorkspace,
  plan,
  planLoading,
  onLoadUsageSummary,
  onUpgradePlan,
  premiumImageModelsEnabled,
  onUpgradeFeature,
  onOpenBilling,
  open,
  isWizard,
  onAgentsSetupViewChange,
  goBackToAgentsPickerRef,
  integrations,
  mcpConfig,
  onToggleIntegration,
  webMCPManager,
  hostedMCPManager,
  agentsEnabled,
}) {
  let iPC = IpcSingleton.getIPC();
  return (
    <jsxRuntime.Fragment>
      {displayedSection === `general` && (
        <GeneralSettings
          colorScheme={colorScheme}
          agentsEnabled={agentsEnabled}
          premiumImageModelsEnabled={premiumImageModelsEnabled}
          onColorSchemeChange={onColorSchemeChange}
          onUpgradeFeature={onUpgradeFeature}
        />
      )}
      {displayedSection === `themes` && <ThemesSettings />}
      {displayedSection === `experiences` && <ExperiencesSettings />}
      {displayedSection === `usage` && (
        <UsageSettings
          billingEnabled={billingEnabled}
          plan={plan}
          planLoading={planLoading}
          onLoadUsageSummary={onLoadUsageSummary}
          onUpgradePlan={onUpgradePlan}
          onOpenBilling={onOpenBilling}
        />
      )}
      {displayedSection === `account` && (
        <AccountSettings
          userEmail={userEmail}
          userRealName={userRealName}
          profileUrl={profileUrl}
          needsProfileCompletion={needsProfileCompletion}
          currentWorkspaceLabel={currentWorkspaceLabel}
          currentWorkspaceId={currentWorkspaceId}
          currentOrganizationId={currentOrganizationId}
          userId={userId}
          billingEnabled={billingEnabled}
          onCompleteProfile={onCompleteProfile}
          onOpenProfile={onOpenProfile}
          onLoadWorkspaces={onLoadWorkspaces}
          onLoadUsage={onLoadUsage}
          onOpenUsage={onOpenUsage}
          onSelectWorkspace={onSelectWorkspace}
          onSignOut={() => {
            iPC.notify(`sign-out`);
            onOpenChange(false);
          }}
        />
      )}
      {agentSettings && agentsEnabled && displayedSection === `agents` && (
        <AgentSettings
          agentSettings={agentSettings}
          onAgentSet={onAgentSet}
          onOpenTerminal={onOpenTerminal}
          open={open}
          hideBack={isWizard}
          onInSetupViewChange={isWizard ? onAgentsSetupViewChange : void 0}
          goBackToPickerRef={isWizard ? goBackToAgentsPickerRef : void 0}
        />
      )}
      {agentSettings && agentsEnabled && displayedSection === `agent-names` && (
        <div className="flex-1 min-h-0 flex flex-col">
          {isWizard && (
            <div className="mb-5 space-y-2">
              <h3 className="text-[32px] font-semibold leading-[1.15] tracking-[-0.5px]">
                <FormattedMessage
                  id="settings.wizard.agentNamesTitle"
                  defaultMessage="Pick names for your design agents"
                />
              </h3>
              <p className="max-w-2xl text-sm leading-relaxed text-muted-foreground">
                <FormattedMessage
                  id="settings.wizard.agentNamesDescription"
                  defaultMessage="You can also customize the names of your agents or do this later."
                />
              </p>
            </div>
          )}
          <AgentNamesSettings agentSettings={agentSettings} hideHeader={isWizard} />
        </div>
      )}
      {agentSettings && displayedSection === `chat` && <ChatSettings />}
      {displayedSection === `mcp` && (
        <IntegrationSettings
          integrations={integrations}
          mcpConfig={mcpConfig}
          webMCPManager={webMCPManager}
          hostedMCPManager={hostedMCPManager}
          onToggleIntegration={onToggleIntegration}
        />
      )}
    </jsxRuntime.Fragment>
  );
}

var U$ = defineMessages({
  alwaysSteerMessages: {
    id: `settings.general.alwaysSteerMessages`,
    defaultMessage: `Always steer messages`,
  },
  alwaysSteerMessagesDescription: {
    id: `settings.general.alwaysSteerMessagesDescription`,
    defaultMessage: `Send messages immediately to running agents that support steering instead of queueing them.`,
  },
  interface: {
    id: `settings.general.interface`,
    defaultMessage: `Interface`,
    description: `Settings group for appearance and language`,
  },
  lightMode: {
    id: `settings.general.lightMode`,
    defaultMessage: `Light`,
    description: `Light color theme`,
  },
  darkMode: {
    id: `settings.general.darkMode`,
    defaultMessage: `Dark`,
    description: `Dark color theme`,
  },
  hideSidebarWhenLayersAreOpen: {
    id: `settings.general.hideSidebarWhenLayersAreOpen`,
    defaultMessage: `Hide IDE sidebar when Layers are open`,
  },
  animationsAndEffectsEnabled: {
    id: `settings.general.animationsAndEffectsEnabled`,
    defaultMessage: `Animations & effects`,
  },
  animationsAndEffectsDescription: {
    id: `settings.general.animationsAndEffectsDescription`,
    defaultMessage: `Turn off to save GPU/CPU.`,
  },
  files: {
    id: `settings.general.files`,
    defaultMessage: `Files`,
    description: `Settings group for saving documents`,
  },
  autoSaveFiles: {
    id: `settings.general.autoSaveFiles`,
    defaultMessage: `Auto-save files`,
  },
  autoSaveFilesDescription: {
    id: `settings.general.autoSaveFilesDescription`,
    defaultMessage: `Save your changes to the file as you work, without pressing Save.`,
  },
  canvas: {
    id: `settings.general.canvas`,
    defaultMessage: `Canvas`,
    description: `Settings group for the design canvas`,
  },
  showPixelGrid: {
    id: `settings.general.showPixelGrid`,
    defaultMessage: `Show pixel grid`,
  },
  roundToPixels: {
    id: `settings.general.roundToPixels`,
    defaultMessage: `Snap to pixel grid`,
  },
  snapToObjects: {
    id: `settings.general.snapToObjects`,
    defaultMessage: `Snap to objects`,
  },
  scrollWheelZoom: {
    id: `settings.general.scrollWheelZoom`,
    defaultMessage: `Use scroll wheel to zoom`,
  },
  invertZoomDirection: {
    id: `settings.general.invertZoomDirection`,
    defaultMessage: `Invert zoom direction`,
  },
  canvasMomentum: {
    id: `settings.general.canvasMomentum`,
    defaultMessage: `Momentum scrolling`,
  },
  panAndZoomToBrowserOnActivation: {
    id: `settings.general.panAndZoomToBrowserOnActivation`,
    defaultMessage: `Pan and zoom to browser on canvas when activated`,
  },
  nudge: {
    id: `settings.general.nudge`,
    defaultMessage: `Custom nudge amount`,
  },
  nudgeDescription: {
    id: `settings.general.nudgeDescription`,
    defaultMessage: `How far selected objects move with the arrow keys`,
  },
  smallNudge: {
    id: `settings.general.smallNudge`,
    defaultMessage: `Small nudge`,
  },
  bigNudge: {
    id: `settings.general.bigNudge`,
    defaultMessage: `Big nudge`,
  },
  browser: {
    id: `settings.general.browser`,
    defaultMessage: `Browser`,
  },
  browserSearchEngine: {
    id: `settings.general.browserSearchEngine`,
    defaultMessage: `Search engine`,
  },
  importAndGeneration: {
    id: `settings.general.importAndGeneration`,
    defaultMessage: `Import & generation`,
  },
  browserImportIncludeMetadata: {
    id: `settings.general.browserImportIncludeMetadata`,
    defaultMessage: `Include HTML metadata when importing pages`,
  },
  imageGeneratorProvider: {
    id: `settings.general.imageGeneratorProvider`,
    defaultMessage: `Default image generation model`,
  },
  svgGeneratorProvider: {
    id: `settings.general.svgGeneratorProvider`,
    defaultMessage: `Default SVG generation provider`,
  },
  agents: {
    id: `settings.general.agents`,
    defaultMessage: `Agents`,
    description: `Settings group for AI agents`,
  },
  agentTextSize: {
    id: `settings.general.chatTextSize`,
    defaultMessage: `Chat text size`,
  },
  agentCursorSize: {
    id: `settings.general.agentCursorSize`,
    defaultMessage: `Agent cursor size`,
  },
  agentCursorLabel: {
    id: `settings.general.agentCursorLabel`,
    defaultMessage: `Agent cursor label`,
  },
  computerUse: {
    id: `settings.general.computerUse`,
    defaultMessage: `Computer use`,
  },
  computerUseDescription: {
    id: `settings.general.computerUseDescription`,
    defaultMessage: `Let agents see and control the apps on this computer. Applies to new messages.`,
  },
  sizeSmall: {
    id: `settings.general.sizeSmall`,
    defaultMessage: `Small`,
    description: `Size option`,
  },
  sizeMedium: {
    id: `settings.general.sizeMedium`,
    defaultMessage: `Medium`,
    description: `Size option`,
  },
  sizeLarge: {
    id: `settings.general.sizeLarge`,
    defaultMessage: `Large`,
    description: `Size option`,
  },
  cursorHidden: {
    id: `settings.general.cursorHidden`,
    defaultMessage: `Hidden`,
    description: `Agent cursor size option that hides the cursor`,
  },
  cursorSmallDefault: {
    id: `settings.general.cursorSmallDefault`,
    defaultMessage: `Small (Default)`,
    description: `Size option`,
  },
  cursorLabelAgentDefault: {
    id: `settings.general.cursorLabelAgentDefault`,
    defaultMessage: `Agent (Default)`,
    description: `Agent cursor label option showing the agent name`,
  },
  cursorLabelAgentAndModel: {
    id: `settings.general.cursorLabelAgentAndModel`,
    defaultMessage: `Agent + Model`,
    description: `Agent cursor label option showing agent and model names`,
  },
  cursorLabelModel: {
    id: `settings.general.cursorLabelModel`,
    defaultMessage: `Model`,
    description: `Agent cursor label option showing the AI model name`,
  },
});
function o8r(arg1, arg2) {
  return typeof arg2 == `string` ? arg2 : arg1.formatMessage(arg2);
}

var s8r = [
  {
    value: `small`,
    label: U$.sizeSmall,
  },
  {
    value: `medium`,
    label: U$.sizeMedium,
  },
  {
    value: `large`,
    label: U$.sizeLarge,
  },
];
var c8r = {
  label: U$.hideSidebarWhenLayersAreOpen,
  id: `hideSidebarWhenLayersAreOpen`,
  type: `checkbox`,
  icon: $qt,
};
var l8r = {
  title: U$.interface,
  options: [
    {
      label: U$.animationsAndEffectsEnabled,
      description: U$.animationsAndEffectsDescription,
      id: `animationsAndEffectsEnabled`,
      type: `checkbox`,
      icon: SparklesIcon,
    },
  ],
};
var u8r = [
  {
    title: U$.files,
    options: [
      {
        label: U$.autoSaveFiles,
        description: U$.autoSaveFilesDescription,
        id: `autoSaveFiles`,
        type: `checkbox`,
        icon: BJt,
      },
    ],
  },
  {
    title: U$.canvas,
    options: [
      {
        label: U$.showPixelGrid,
        id: `showPixelGrid`,
        type: `checkbox`,
        icon: Grid3x3Icon,
      },
      {
        label: U$.roundToPixels,
        id: `roundToPixels`,
        type: `checkbox`,
        icon: Grid2x2CheckIcon,
      },
      {
        label: U$.snapToObjects,
        id: `snapToObjects`,
        type: `checkbox`,
        icon: mqt,
      },
      {
        label: U$.scrollWheelZoom,
        id: `scrollWheelZoom`,
        type: `checkbox`,
        icon: Jqt,
      },
      {
        label: U$.invertZoomDirection,
        id: `invertZoomDirection`,
        type: `checkbox`,
        icon: IUt,
      },
      {
        label: U$.canvasMomentum,
        id: `canvasMomentum`,
        type: `checkbox`,
        icon: SKt,
      },
      {
        label: U$.panAndZoomToBrowserOnActivation,
        id: `panAndZoomToBrowserOnActivation`,
        type: `checkbox`,
        icon: FocusIcon,
      },
    ],
  },
  {
    title: U$.nudge,
    description: U$.nudgeDescription,
    options: [
      {
        label: U$.smallNudge,
        id: `smallNudge`,
        type: `number`,
      },
      {
        label: U$.bigNudge,
        id: `bigNudge`,
        type: `number`,
      },
    ],
  },
  {
    title: U$.browser,
    options: [
      {
        label: U$.browserSearchEngine,
        id: `browserSearchEngine`,
        type: `select`,
        options: [
          {
            value: `google`,
            label: `Google`,
          },
          {
            value: `baidu`,
            label: `Baidu`,
          },
        ],
      },
    ],
  },
  {
    title: U$.importAndGeneration,
    options: [
      {
        label: U$.browserImportIncludeMetadata,
        id: `browserImportIncludeMetadata`,
        type: `checkbox`,
        icon: RYt,
      },
      {
        label: U$.imageGeneratorProvider,
        id: `imageGeneratorProvider`,
        type: `select`,
        options: Object.entries(dF).map(([value, value2]) => ({
          value,
          label: value2,
          hint: Vrn[value],
          requiredFeatureKey: ka(value) ? lo : void 0,
        })),
      },
      {
        label: U$.svgGeneratorProvider,
        id: `svgGeneratorProvider`,
        type: `select`,
        options: Object.entries(Hrn).map(([value, value2]) => ({
          value,
          label: value2,
          requiredFeatureKey: eo(value) ? lo : void 0,
        })),
        defaultValue: (arg1) => Qa(!arg1(lo)),
      },
    ],
  },
];
var d8r = {
  title: U$.agents,
  options: [
    {
      label: U$.alwaysSteerMessages,
      description: U$.alwaysSteerMessagesDescription,
      id: `alwaysSteerMessages`,
      type: `checkbox`,
      icon: MessageSquareIcon,
    },
    {
      label: U$.agentTextSize,
      id: `agentTextSize`,
      type: `select`,
      options: s8r,
    },
    {
      label: U$.agentCursorSize,
      id: `agentCursorSize`,
      type: `select`,
      options: [
        {
          value: `hidden`,
          label: U$.cursorHidden,
        },
        {
          value: `small`,
          label: U$.cursorSmallDefault,
        },
        {
          value: `medium`,
          label: U$.sizeMedium,
        },
        {
          value: `large`,
          label: U$.sizeLarge,
        },
      ],
    },
    {
      label: U$.agentCursorLabel,
      id: `agentCursorLabel`,
      type: `select`,
      options: [
        {
          value: `agent`,
          label: U$.cursorLabelAgentDefault,
        },
        {
          value: `agent-and-model`,
          label: U$.cursorLabelAgentAndModel,
        },
        {
          value: `model`,
          label: U$.cursorLabelModel,
        },
      ],
    },
    ...(platform.isElectron
      ? [
          {
            label: U$.computerUse,
            description: U$.computerUseDescription,
            id: `computerUse`,
            type: `checkbox`,
            icon: Kqt,
          },
        ]
      : []),
  ],
};

export { SettingsDialog, U$, c8r, d8r, l8r, o8r, u8r };
