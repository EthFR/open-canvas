import {
  ActivationGate,
  AgentSettingsManager,
  AppDialogs,
  AppShell,
  ConfigProvider,
  Dashboard,
  EditorToaster,
  IpcSingleton,
  LocaleProvider,
  OnboardingController,
  React,
  WebLoadingScreen,
  WorkspaceCover,
  apiHostName,
  jsxRuntime,
  kze,
  subscribeLocale,
  useAppShell,
} from "../runtime.js";

function HomePage() {
  let { active, loading, isFullscreen } = f5r(),
    result = p5r();
  d5r();
  return (
    <ConfigProvider>
      <LocaleProvider>
        <AppShell apiHostName={apiHostName} agentSettings={result} agentsSupported>
          <HomeWorkspace active={active} loading={loading} isFullscreen={isFullscreen} />
        </AppShell>
      </LocaleProvider>
    </ConfigProvider>
  );
}

function d5r() {
  React.useEffect(() => {
    let iPC = IpcSingleton.getIPC(),
      handleAction = () =>
        iPC.notify(`locale-changed`, {
          locale: kze(),
        });
    handleAction();
    let result = subscribeLocale(handleAction);
    return () => {
      result();
    };
  }, []);
}

function f5r() {
  let [active, setActive] = React.useState(true),
    [loading, setLoading] = React.useState(false),
    [isFullscreen, setIsFullscreen] = React.useState(false);
  React.useEffect(() => {
    let iPC = IpcSingleton.getIPC(),
      value = false,
      handleAction = (arg1) => {
        setActive(arg1.activeTabId == null);
        setLoading(arg1.tabs.some((item) => item.id === arg1.activeTabId && item.isLoading === true));
        setIsFullscreen(arg1.isFullscreen);
      },
      handleAction2 = (arg1) => {
        value = true;
        handleAction(arg1);
      };
    iPC.on(`tabs:state`, handleAction2);
    iPC.request(`tabs:load`).then((result) => {
      value || handleAction(result);
    });
    return () => iPC.off(`tabs:state`, handleAction2);
  }, []);
  return {
    active,
    loading,
    isFullscreen,
  };
}

function p5r() {
  let [state] = React.useState(() => new AgentSettingsManager(IpcSingleton.getIPC(), localStorage));
  React.useEffect(() => {
    let result = state.start();
    state.loadAgentConfig().catch(() => {});
    return result;
  }, [state]);
  return state;
}

function HomeWorkspace({ active, loading, isFullscreen }) {
  let { agentSettings, signedIn, account, userMenuProps } = useAppShell(),
    value = signedIn ? userMenuProps.userEmail : void 0,
    { workspaceId } = account.currentWorkspace ?? {},
    memo = React.useMemo(
      () => ({
        signedInAs: value,
        currentWorkspaceId: workspaceId,
        visible: active,
      }),
      [value, workspaceId, active],
    ),
    result = OnboardingController({
      active,
      agentSettings,
      isFullscreen,
    });
  React.useLayoutEffect(() => {
    if (!active) return;
    let result2 = requestAnimationFrame(() => {
      result2 = requestAnimationFrame(() => {
        IpcSingleton.getIPC().notify(`home:shown`);
      });
    });
    return () => cancelAnimationFrame(result2);
  }, [active]);
  return (
    <jsxRuntime.Fragment>
      <WorkspaceCover covered={result.open} />
      {loading && (
        <div className="fixed inset-0 flex items-center justify-center bg-canvas-bg">
          <WebLoadingScreen />
        </div>
      )}
      <div hidden={!active} className="fixed inset-0 bg-canvas-bg">
        <Dashboard
          className="workspace-entry-background absolute inset-0"
          showHeader={false}
          topInset={48}
          cloudDocuments={memo}
        />
      </div>
      <AppDialogs agentSettings={agentSettings} billingAnnouncementBlocked={result.open} />
      {result.wizard}
      {active && <ActivationGate />}
      <EditorToaster />
    </jsxRuntime.Fragment>
  );
}

export { HomePage };
