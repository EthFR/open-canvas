import {
  AccountMenu,
  ActivationDialog,
  ApiHostProvider,
  BillingAnnouncementDialog,
  CloudCopyDialog,
  CloudCopyProvider,
  Da,
  FormattedMessage,
  IpcSingleton,
  JBt,
  Logger,
  Mu,
  Oa,
  Qj,
  React,
  SettingsDialog,
  UpgradeDialog,
  cM,
  eo,
  iM,
  j4,
  jsxRuntime,
  ka,
  lVt,
  lo,
  oVt,
  onn,
  platform,
  po,
  rM,
  snn,
  useAnalytics,
} from "../runtime.js";

var appShellLogger = new Logger(`editor:app-shell`);
var AppShellContext = (0, React.createContext)(void 0);
var ShellDialogsContext = (0, React.createContext)(void 0);
function useAppShell() {
  let context = React.useContext(AppShellContext);
  if (!context) throw Error(`useAppShell must be used inside an AppShellProvider`);
  return context;
}

function useShellDialogs() {
  let context = React.useContext(ShellDialogsContext);
  if (!context) throw Error(`The shell's dialogs must be inside an AppShellProvider`);
  return context;
}

// Only OpenCanvas models need a Pen account. Claude, Codex and other providers use their own login.
function isPenHostedModel(modelId) {
  return modelId?.startsWith(`pi;pen.dev;`) ?? false;
}

function AppShell({
  apiHostName: apiHostName2,
  skipActivation = true,
  agentsSupported,
  agentSettings,
  children,
}) {
  return (
    <ApiHostProvider apiHostName={apiHostName2}>
      <AppShellProvider
        apiHostName={apiHostName2}
        skipActivation={skipActivation}
        agentsSupported={agentsSupported}
        agentSettings={agentSettings}
      >
        {children}
      </AppShellProvider>
    </ApiHostProvider>
  );
}

function AppShellProvider({
  apiHostName: apiHostName2,
  skipActivation,
  agentsSupported,
  agentSettings,
  children,
}) {
  let iPC = IpcSingleton.getIPC(),
    analytics = useAnalytics(),
    result = iM(),
    syncExternalStore = React.useSyncExternalStore(result.subscribe, result.getState),
    session = syncExternalStore.session,
    value = session?.token ?? ``,
    value2 = session?.needsProfileCompletion ?? false,
    value3 = syncExternalStore.profileCompletion != null,
    value4 = !skipActivation && syncExternalStore.status === rM.SignedOut,
    value5 = syncExternalStore.status === rM.SignedIn && !value3,
    billingEnabled = syncExternalStore.billingEnabled,
    { colorScheme, setTheme, applyTheme: applyTheme2, toggleTheme } = JBt();
  React.useEffect(() => {
    document.documentElement.classList.remove(`dark`, `light`);
    document.documentElement.classList.add(colorScheme);
    platform.isElectron &&
      iPC.notify(`set-native-theme`, {
        theme: colorScheme,
      });
  }, [colorScheme, iPC]);
  React.useEffect(() => {
    let handleAction = ({ theme }) => {
      setTheme(theme);
    };
    iPC.on(`set-theme`, handleAction);
    return () => iPC.off(`set-theme`, handleAction);
  }, [iPC, setTheme]);
  React.useEffect(() => {
    if (!platform.isElectron) return;
    let handleAction = () => {
      Qj.error(
        j4().formatMessage({
          id: `desktopRecents.clear.failed`,
          defaultMessage: `Couldn't clear Recents`,
        }),
      );
    };
    iPC.on(`dashboard:recents-clear-failed`, handleAction);
    return () => iPC.off(`dashboard:recents-clear-failed`, handleAction);
  }, [iPC]);
  let [updateReady, setUpdateReady] = React.useState(false);
  React.useEffect(() => {
    if (!platform.isElectron) return;
    let value13 = false;
    iPC
      .request(`desktop-is-update-downloaded`)
      .then((result2) => {
        !value13 && result2 && setUpdateReady(true);
      })
      .catch((error) => {
        appShellLogger.error(`Failed to read the update state`, error);
        Mu(error);
      });
    return () => {
      value13 = true;
    };
  }, [iPC]);
  React.useEffect(() => {
    let handleAction = () => {
      let result2 = j4();
      Qj(
        result2.formatMessage({
          id: `appShell.update.availableTitle`,
          defaultMessage: `Update Available`,
        }),
        {
          id: `desktop-update-available`,
          description: result2.formatMessage({
            id: `appShell.update.availableDescription`,
            defaultMessage: `Downloading new version…`,
          }),
          descriptionClassName: `sonner-description`,
          duration: 3e3,
        },
      );
    };
    iPC.on(`desktop-update-available`, handleAction);
    return () => iPC.off(`desktop-update-available`, handleAction);
  }, [iPC]);
  React.useEffect(() => {
    let handleAction = () => {
      setUpdateReady(true);
      Qj(
        <jsxRuntime.Fragment>
          <div className="text-sm font-semibold pb-1">
            <FormattedMessage id="appShell.update.readyTitle" defaultMessage="Update Ready" />
          </div>
          <div className="text-xs text-muted-foreground pb-3">
            <FormattedMessage
              id="appShell.update.readyDescription"
              defaultMessage="A new version has been downloaded and is ready to install."
            />
          </div>
          <div className="flex gap-2">
            <button
              type="button"
              className="w-full px-3 py-1.5 text-xs rounded bg-black text-white hover:bg-black/90 dark:bg-white dark:text-black dark:hover:bg-white/90"
              onClick={() => {
                iPC.notify(`desktop-update-install`);
              }}
            >
              <FormattedMessage
                id="appShell.update.installAndRestart"
                defaultMessage="Install and Restart"
              />
            </button>
            <button
              type="button"
              className="w-full px-3 py-1.5 text-xs rounded border border-black/20 hover:bg-black/5 dark:border-white/20 dark:hover:bg-white/10"
              onClick={() => {
                iPC.notify(`set-install-on-app-quit`);
                Qj.dismiss();
              }}
            >
              <FormattedMessage
                id="appShell.update.installOnNextLaunch"
                defaultMessage="Install on next launch"
              />
            </button>
          </div>
        </jsxRuntime.Fragment>,
        {
          id: `desktop-update-ready`,
          duration: 1 / 0,
          dismissible: false,
          classNames: {
            toast: `dark:!bg-zinc-900`,
          },
        },
      );
    };
    iPC.on(`desktop-update-ready`, handleAction);
    return () => iPC.off(`desktop-update-ready`, handleAction);
  }, [iPC]);
  let { isOffline, markOffline, markOnline } = oVt(iPC, `${apiHostName2}/public/health`);
  React.useEffect(
    () => (
      result.on(`online`, markOnline),
      result.on(`offline`, markOffline),
      () => {
        result.off(`online`, markOnline);
        result.off(`offline`, markOffline);
      }
    ),
    [result, markOnline, markOffline],
  );
  let [accountManager] = React.useState(
    () => new lVt(iPC, apiHostName2, result, analytics, agentSettings),
  );
  React.useEffect(() => accountManager.start(), [accountManager]);
  React.useEffect(() => {
    accountManager.setOffline(isOffline);
  }, [accountManager, isOffline]);
  let syncExternalStore2 = React.useSyncExternalStore(accountManager.subscribe, accountManager.getState),
    { setCurrentWorkspace } = accountManager;
  React.useEffect(() => {
    result.load();
    let handleAction = () => {
        result.refreshAfterSignIn();
      },
      handleAction2 = () => {
        result.signOut();
        setCurrentWorkspace(void 0);
      };
    iPC.on(`did-sign-in`, handleAction);
    iPC.on(`did-sign-out`, handleAction2);
    return () => {
      iPC.off(`did-sign-in`, handleAction);
      iPC.off(`did-sign-out`, handleAction2);
    };
  }, [iPC, result, setCurrentWorkspace]);
  let [settingsOpen, setSettingsOpen] = React.useState(false),
    [settingsMode, setSettingsMode] = React.useState(`settings`),
    [settingsSection, setSettingsSection] = React.useState(agentsSupported ? `agents` : `mcp`),
    callback = React.useCallback((arg1, value13 = `settings`) => {
      setSettingsMode(value13);
      arg1 && setSettingsSection(arg1);
      setSettingsOpen(true);
    }, []),
    value6 = agentsSupported ? `agents` : `mcp`;
  React.useEffect(() => {
    let handleAction = (arg1) => {
      callback(arg1?.section ?? value6);
    };
    iPC.on(`open-settings`, handleAction);
    return () => iPC.off(`open-settings`, handleAction);
  }, [iPC, callback, value6]);
  let [activationOpen, setActivationOpen] = React.useState(false),
    [activationForPrompt, setActivationForPrompt] = React.useState(false),
    callback2 = React.useCallback(() => {
      setActivationForPrompt(false);
      setActivationOpen(true);
    }, []),
    [signedInForPrompt, setSignedInForPrompt] = React.useState(false),
    callback3 = React.useCallback((arg1) => {
      setActivationOpen(false);
      arg1 && setSignedInForPrompt(true);
    }, []),
    ref = React.useRef(value5);
  ref.current = value5;
  let ref2 = React.useRef(void 0),
    callback4 = React.useCallback((arg1, arg2) => {
      ref.current
        ? arg1()
        : ((ref2.current = arg1), setActivationForPrompt(arg2), setActivationOpen(true));
    }, []),
    callback5 = React.useCallback(
      (send, modelId) => (isPenHostedModel(modelId) ? callback4(send, true) : send()),
      [callback4],
    ),
    callback6 = React.useCallback((arg1) => callback4(arg1, false), [callback4]),
    callback7 = React.useCallback(() => {
      ref2.current = void 0;
      setActivationOpen(false);
    }, []);
  React.useEffect(() => {
    if (!value5) return;
    let value13 = ref2.current;
    ref2.current = void 0;
    value13?.();
  }, [value5]);
  let ref3 = React.useRef(false),
    callback8 = React.useCallback(() => !ref3.current && ((ref3.current = true), true), []),
    callback9 = React.useCallback(() => {
      ref3.current = false;
    }, []),
    [upgradeDialogInfo, setUpgradeDialogInfo] = React.useState(),
    { currentWorkspace, planInfo, limitReached } = syncExternalStore2,
    organizationId = currentWorkspace?.organizationId,
    callback10 = React.useCallback(
      (arg1) => {
        setUpgradeDialogInfo({
          featureKey: arg1,
          organizationId,
        });
      },
      [organizationId],
    ),
    [premiumImageModelsEnabled, setPremiumImageModelsEnabled] = React.useState(void 0),
    callback11 = React.useCallback(() => {
      setPremiumImageModelsEnabled(false);
    }, []),
    ref4 = React.useRef(void 0),
    [value7, value8] = cM(`imageGeneratorProvider`),
    [value9, value10] = cM(`svgGeneratorProvider`),
    { fetchUsageStatus } = accountManager,
    name = planInfo?.name;
  React.useEffect(() => {
    ref4.current = void 0;
    setPremiumImageModelsEnabled(!billingEnabled || void 0);
  }, [billingEnabled, value, organizationId]);
  React.useEffect(() => {
    if (!billingEnabled || !value) return;
    let value13 = false;
    fetchUsageStatus(lo, organizationId)
      .then((result2) => {
        if (value13) return;
        let value14 = result2.allowed === true;
        value14 && ref4.current === false && value8((arg1) => (ka(arg1) ? arg1 : Da));
        ref4.current = value14;
        setPremiumImageModelsEnabled(value14);
      })
      .catch(() => {});
    return () => {
      value13 = true;
    };
  }, [billingEnabled, value, organizationId, fetchUsageStatus, name, value8]);
  React.useEffect(() => {
    premiumImageModelsEnabled === false && ka(value7) && value8(Oa[0]);
  }, [premiumImageModelsEnabled, value7, value8]);
  React.useEffect(() => {
    premiumImageModelsEnabled === false && value9 !== void 0 && eo(value9) && value10(void 0);
  }, [premiumImageModelsEnabled, value9, value10]);
  let value11 =
      planInfo?.canUpgrade && planInfo.canManageBilling
        ? () => {
            setSettingsOpen(false);
            setUpgradeDialogInfo({
              limitReached,
              organizationId,
            });
          }
        : void 0,
    [integrations, setIntegrations] = React.useState({
      active: [],
      supported: [],
    }),
    [mcpConfig, setMcpConfig] = React.useState(``);
  React.useEffect(
    () => (
      iPC
        .request(`get-active-integrations`)
        .then(setIntegrations)
        .catch(() => {}),
      iPC
        .request(`get-mcp-config`)
        .then(setMcpConfig)
        .catch(() => {}),
      iPC.on(`active-integrations`, setIntegrations),
      () => iPC.off(`active-integrations`, setIntegrations)
    ),
    [iPC],
  );
  let callback12 = React.useCallback(
      async (arg1, arg2) => {
        let options4 = {
          integration: arg1,
          state: arg2,
        };
        if (!platform.isElectron || platform.isVSCode) iPC.notify(`toggle-mcp-integration`, options4);
        else
          try {
            return await iPC.request(`toggle-mcp-integration`, options4);
          } catch (error) {
            Mu(error);
            Qj.error(
              j4().formatMessage({
                id: `appShell.mcp.toggleFailed`,
                defaultMessage: `Could not update the MCP integration.`,
              }),
            );
            return;
          }
      },
      [iPC],
    ),
    callback13 = React.useCallback((arg1) => iPC.request(`agent-set-api-key`, arg1), [iPC]),
    options = {
      userEmail: session?.user.email,
      userRealName: session?.user.realName,
      userSlug: session?.user.slug,
      profileUrl: session?.user.profileUrl,
      needsProfileCompletion: value2,
      currentWorkspaceLabel: currentWorkspace?.label,
      currentWorkspaceId: currentWorkspace?.workspaceId,
      currentOrganizationId: organizationId,
      billingEnabled,
      onLoadUsage: accountManager.loadUsage,
      onOpenUsage: (event) => {
        iPC.notify(`open-external-url`, {
          url: event,
        });
      },
      onLoadWorkspaces: accountManager.loadWorkspaces,
      onSelectWorkspace: (event) => {
        setCurrentWorkspace(event);
        iPC.notify(`set-current-workspace`, event);
      },
      onSignOut: () => {
        iPC.notify(`sign-out`);
      },
      onCompleteProfile: () => {
        result.requestProfileCompletion();
      },
      onOpenProfile: (event) => {
        let profileUrl = session?.user.profileUrl;
        profileUrl &&
          iPC.notify(`open-external-url`, {
            url: event ? `${profileUrl.replace(/\/$/, ``)}/${event}` : profileUrl,
          });
      },
      onOpenSettings: () => callback(value6),
    },
    value12 = value5 && !!options.userEmail,
    { planLoading, usageSummary } = syncExternalStore2,
    options2 = {
      sessionManager: result,
      sessionToken: value,
      signedIn: value5,
      needsActiveSession: value4,
      needsProfileCompletion: value2,
      profileCompletionPending: value3,
      billingEnabled,
      agentsSupported,
      agentSettings,
      isOffline,
      markOffline,
      markOnline,
      accountManager,
      account: syncExternalStore2,
      accountSummary: value12
        ? {
            initial: snn(onn(options.userEmail, options.userRealName)),
            planName: billingEnabled ? name : void 0,
            planLoading: billingEnabled && planLoading,
            limitReached,
          }
        : void 0,
      userMenuProps: options,
      renderAccountMenu: (arg1) =>
        value12 ? (
          <AccountMenu
            {...options}
            {...arg1}
            userId={session?.user.id}
            planName={name}
            planLoading={planLoading}
            limitReached={limitReached}
            limitsResetAt={usageSummary?.resetsAt ?? void 0}
            onOpen={accountManager.refreshBilling}
            onOpenAccount={() => callback(`account`)}
            onUpgradePlan={value11}
            onOpenUsageSettings={() => callback(`usage`)}
            onOpenAgents={
              agentsSupported
                ? () => {
                    analytics.capture(`agent-dialog-opened`);
                    iPC.notify(`check-agent-status`);
                    callback(`agents`);
                  }
                : void 0
            }
            onOpenSettings={() => callback(`general`)}
          />
        ) : (
          void 0
        ),
      colorScheme,
      applyTheme: applyTheme2,
      toggleTheme,
      updateReady,
      settingsOpen,
      openSettings: callback,
      setSettingsOpen,
      showActivation: callback2,
      sendPromptWhenSignedIn: callback5,
      runWhenSignedIn: callback6,
      signedInForPrompt,
      claimUpgradeDialog: callback8,
      rearmUpgradeDialog: callback9,
      showUpgradeDialog: setUpgradeDialogInfo,
      openUpgradeDialog: callback10,
      premiumImageModelsEnabled,
      markPremiumImageModelsUnavailable: callback11,
      integrations,
      mcpConfig,
      toggleIntegration: callback12,
      setAgent: callback13,
    },
    options3 = {
      session: syncExternalStore,
      setTheme,
      settingsSection,
      settingsMode,
      setSettingsSection,
      activationOpen,
      activationForPrompt,
      hideActivation: callback3,
      dismissActivation: callback7,
      upgradeDialogInfo,
      closeUpgradeDialog: () => setUpgradeDialogInfo(void 0),
      upgradePlan: value11,
    };
  return (
    <AppShellContext.Provider value={options2}>
      <ShellDialogsContext.Provider value={options3}>
        <CloudCopyProvider>{children}</CloudCopyProvider>
      </ShellDialogsContext.Provider>
    </AppShellContext.Provider>
  );
}

var hxr = new Set([`agents`, `agent-names`, `chat`]);
function AppDialogs({
  agentSettings,
  webMCPManager,
  hostedMCPManager,
  billingAnnouncementBlocked = false,
  isAgentRunning,
}) {
  let iPC = IpcSingleton.getIPC(),
    appShell = useAppShell(),
    shellDialogs = useShellDialogs(),
    { account, accountManager, userMenuProps } = appShell,
    session = shellDialogs.session.session,
    value =
      agentSettings == null && hxr.has(shellDialogs.settingsSection)
        ? `general`
        : shellDialogs.settingsSection,
    id2 = session?.user.id,
    [value2, value3] = cM(`billingAnnouncementDismissedUserIds`),
    value4 =
      account.planInfo?.earlyBird != null &&
      account.planInfo.canManageBilling &&
      id2 != null &&
      !value2.includes(id2) &&
      !appShell.profileCompletionPending &&
      !appShell.settingsOpen &&
      shellDialogs.upgradeDialogInfo == null &&
      !billingAnnouncementBlocked,
    upgradeDialogInfo = shellDialogs.upgradeDialogInfo;
  return (
    <jsxRuntime.Fragment>
      <UpgradeDialog
        open={upgradeDialogInfo != null}
        onOpenChange={(event) => {
          event ||
            (shellDialogs.closeUpgradeDialog(), isAgentRunning?.() || appShell.rearmUpgradeDialog());
        }}
        featureKey={upgradeDialogInfo?.featureKey}
        limitReached={upgradeDialogInfo?.limitReached}
        organizationId={upgradeDialogInfo?.organizationId}
        limit={upgradeDialogInfo?.limit}
        upgradeUrl={upgradeDialogInfo?.upgradeUrl}
        preloadedOptions={
          upgradeDialogInfo?.organizationId === account.currentWorkspace?.organizationId
            ? account.upgradeOptions
            : void 0
        }
        onLoadUpgradeOptions={accountManager.loadUpgradeOptions}
        onOpenUpgrade={accountManager.openUpgradeUrl}
      />
      <BillingAnnouncementDialog
        open={value4}
        onOpenChange={(event) => {
          !event && id2 != null && value3((arg1) => [...arg1, id2]);
        }}
        onClaimOffer={() => void accountManager.openUpgradeUrl(`https://pen.dev/upgrade`)}
      />
      <CloudCopyDialog />
      <SettingsDialog
        open={appShell.settingsOpen}
        section={value}
        mode={shellDialogs.settingsMode}
        onOpenChange={appShell.setSettingsOpen}
        onSectionChange={shellDialogs.setSettingsSection}
        userEmail={session?.user.email}
        userRealName={session?.user.realName}
        profileUrl={session?.user.profileUrl}
        needsProfileCompletion={appShell.needsProfileCompletion}
        currentWorkspaceLabel={account.currentWorkspace?.label}
        currentWorkspaceId={account.currentWorkspace?.workspaceId}
        currentOrganizationId={account.currentWorkspace?.organizationId}
        userId={session?.user.id}
        billingEnabled={po()}
        integrations={appShell.integrations}
        mcpConfig={appShell.mcpConfig}
        agentSettings={agentSettings}
        agentsEnabled={appShell.agentsSupported}
        webMCPManager={webMCPManager}
        hostedMCPManager={hostedMCPManager}
        colorScheme={appShell.colorScheme}
        onColorSchemeChange={shellDialogs.setTheme}
        onCompleteProfile={userMenuProps.onCompleteProfile}
        onOpenProfile={userMenuProps.onOpenProfile}
        onLoadWorkspaces={userMenuProps.onLoadWorkspaces}
        onLoadUsage={userMenuProps.onLoadUsage}
        onOpenUsage={userMenuProps.onOpenUsage}
        onSelectWorkspace={userMenuProps.onSelectWorkspace}
        plan={account.planInfo}
        planLoading={account.planLoading}
        onLoadUsageSummary={accountManager.loadUsageSummary}
        onUpgradePlan={shellDialogs.upgradePlan}
        premiumImageModelsEnabled={appShell.premiumImageModelsEnabled}
        onUpgradeFeature={(event) => {
          appShell.setSettingsOpen(false);
          appShell.openUpgradeDialog(event);
        }}
        onOpenBilling={(event) => void accountManager.openUpgradeUrl(event)}
        onToggleIntegration={appShell.toggleIntegration}
        onAgentSet={appShell.setAgent}
        onOpenTerminal={() => {
          iPC.notify(`desktop-open-terminal`, {});
        }}
      />
    </jsxRuntime.Fragment>
  );
}

function ActivationGate() {
  let appShell = useAppShell(),
    shellDialogs = useShellDialogs(),
    { sessionManager } = appShell,
    profileCompletion = shellDialogs.session.profileCompletion,
    value = !appShell.needsActiveSession && shellDialogs.activationForPrompt;
  return (
    <jsxRuntime.Fragment>
      {(appShell.needsActiveSession || shellDialogs.activationOpen) && (
        <ActivationDialog
          onActivation={(event) => {
            shellDialogs.hideActivation(value);
            sessionManager.signIn(event ?? {});
          }}
          onDismiss={appShell.needsActiveSession ? void 0 : shellDialogs.dismissActivation}
        />
      )}
      {!appShell.needsActiveSession && profileCompletion && (
        <ActivationDialog
          initialLoginResponse={profileCompletion}
          profileRequired={false}
          onActivation={(event) => {
            sessionManager.completeProfile(event ?? {});
          }}
        />
      )}
    </jsxRuntime.Fragment>
  );
}

var vxr = `hq@pen.dev`;
var yxr = `flex min-w-0 cursor-pointer flex-col items-center gap-7 rounded-2xl px-3 py-8 text-center hover:bg-[var(--onboarding-card)] focus-visible:outline-2 focus-visible:outline-solid focus-visible:outline-[var(--onboarding-text)] focus-visible:outline-offset-4 [@media(max-width:560px)]:gap-4 [@media(max-width:560px)]:px-1 [@media(max-width:560px)]:py-5`;
var bxr = `grid size-[clamp(56px,12vw,120px)] place-items-center [&>*]:size-full`;
var xxr = `text-base font-medium leading-snug text-balance [@media(max-width:560px)]:text-xs`;

export { ActivationGate, AppDialogs, AppShell, bxr, useAppShell, vxr, xxr, yxr };
