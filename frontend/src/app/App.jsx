import { startPreview } from "../../preview/host.js";
import {
  AnalyticsProvider,
  EditorPage,
  HashRouter,
  HomePage,
  IpcSingleton,
  Logger,
  React,
  ReactDOMClient,
  Route,
  Routes,
  TabBarPage,
  TooltipProvider,
  analyticsHost,
  analyticsKey,
  appName,
  clientType,
  createAnalytics,
  createErrorHandler,
  editorVersion,
  hostVersion,
  initSentry,
  sentryDsn,
  sentryRelease,
} from "../runtime.js";

import { watchUiTheme } from "./ui-theme.js";

watchUiTheme();
if (__PEN_PREVIEW__) startPreview(IpcSingleton.getHostIPC());

function AppRoutes() {
  return (
    <HashRouter>
      {__PEN_PREVIEW__ ? (
        <EditorPage />
      ) : (
        <Routes>
          <Route path="/editor/:fileName?" element={<EditorPage />} />
          <Route path="/home" element={<HomePage />} />
          <Route path="/tabbar" element={<TabBarPage />} />
          <Route path="/" element={<EditorPage />} />
        </Routes>
      )}
    </HashRouter>
  );
}

function App() {
  let [analytics] = React.useState(() =>
    createAnalytics({
      isDev: __PEN_PREVIEW__,
      apiKey: analyticsKey,
      apiHost: analyticsHost,
      properties: {
        client: clientType === `web` ? `web-editor` : clientType,
        appName,
        hostVersion,
        editorVersion,
      },
    }),
  );
  return (
    <AnalyticsProvider analytics={analytics}>
      <TooltipProvider>
        <AppRoutes />
      </TooltipProvider>
    </AnalyticsProvider>
  );
}

initSentry({
  dsn: sentryDsn,
  release: sentryRelease,
  sendDefaultPii: true,
  enabled: false,
});
Logger.setLevel("info");
if (window.electronAPI && !window.vscodeapi) document.documentElement.classList.add("electron");

const rootElement = document.getElementById(`root`);
ReactDOMClient.createRoot(rootElement, {
  onUncaughtError: createErrorHandler((error, info) => {
    console.warn(`Uncaught error`, error, info.componentStack);
  }),
  onCaughtError: createErrorHandler(),
  onRecoverableError: createErrorHandler(),
}).render(<App />);
