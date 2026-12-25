import {
  ConfigProvider,
  DesktopTabBar,
  LocaleProvider,
  React,
  applyTheme,
  subscribeTheme,
  useTabBarState,
} from "../runtime.js";

function TabBarPage() {
  let tabBarState = useTabBarState();
  React.useLayoutEffect(() => {
    let handleAction = () => applyTheme();
    handleAction();
    return subscribeTheme(handleAction);
  }, []);
  return (
    <ConfigProvider>
      <LocaleProvider>{tabBarState && <DesktopTabBar state={tabBarState} />}</LocaleProvider>
    </ConfigProvider>
  );
}

export { TabBarPage };
