import {
  $I,
  Button,
  DesktopTabBar,
  Di,
  DownloadIcon,
  FolderPlusIcon,
  FormattedMessage,
  GitHubBadge,
  GlobeIcon,
  IpcSingleton,
  Logger,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  MenuSeparator,
  MenuTrigger,
  MonitorDownIcon,
  PanelTopIcon,
  PenLogo,
  PlayIcon,
  ShareButton,
  Si,
  SunMoonIcon,
  TerminalIcon,
  Tooltip,
  TriangleAlertIcon,
  X4r,
  cM,
  classNames,
  cmn,
  defineMessages,
  dmn,
  fa,
  g_t,
  jsxRuntime,
  kL,
  mF,
  oC,
  pa,
  platform,
  qP,
  rC,
  useAppShell,
  useDocumentState,
  useIntl,
  useOptionalSceneManager,
  wi,
} from "../runtime.js";

function CloudSyncStatus({ className }) {
  let intl = useIntl(),
    { autoPublishShares, liveShareSyncState } = cmn();
  if (!autoPublishShares || !liveShareSyncState) return null;
  let value = X4r[liveShareSyncState];
  if (!value) return null;
  let result = intl.formatMessage(value.label);
  return (
    <Tooltip side="bottom" content={intl.formatMessage(value.detail)}>
      <output
        className={classNames(
          `inline-flex flex-shrink-0 items-center text-muted-foreground/60 font-normal no-drag`,
          value.pulse && `animate-pulse`,
          className,
        )}
        aria-label={intl.formatMessage(
          {
            id: `cloudSync.ariaLabel`,
            defaultMessage: `Cloud sync: {status}`,
          },
          {
            status: result,
          },
        )}
      >
        {result}
      </output>
    </Tooltip>
  );
}

function DownloadButton({ href }) {
  let intl = useIntl(),
    [value, value2] = cM(`desktopDownloadClicked`),
    value3;
  switch (platform.os) {
    case `macOS`:
    case `Windows`:
    case `Linux`:
      value3 = intl.formatMessage(
        {
          id: `titlebar.download.forOS`,
          defaultMessage: `Download for {os}`,
          description: `Desktop app download button; os is macOS, Windows or Linux`,
        },
        {
          os: platform.os,
        },
      );
      break;
    default:
      value3 = intl.formatMessage({
        id: `titlebar.download.app`,
        defaultMessage: `Download app`,
      });
  }
  let handleClick = () => {
    value2(true);
  };
  return (
    <Tooltip side="bottom" content={value3} disabled={!value}>
      <Button
        asChild
        variant={value ? `ghost` : `outline`}
        size={value ? `icon` : `default`}
        className={value ? `h-7 w-7` : `h-7 gap-1.5 px-2.5 text-xs`}
      >
        <a
          href={href}
          target="_blank"
          rel="noopener noreferrer"
          aria-label={value3}
          onClick={handleClick}
          onAuxClick={(event) => {
            event.button === 1 && handleClick();
          }}
        >
          <MonitorDownIcon className="h-3.5 w-3.5" />
          {!value && value3}
        </a>
      </Button>
    </Tooltip>
  );
}

var documentSourceBadgeLogger = new Logger(`editor:document-source-badge`);
function RecoveredBackupBadge({ source }) {
  let intl = useIntl();
  switch (source) {
    case Si.File:
      return null;
    case Si.RecoveredBackup:
      return (
        <Tooltip
          side="bottom"
          className="max-w-64 whitespace-pre-line"
          delay={0}
          content={intl.formatMessage({
            id: `titlebar.recoveredBackup.tooltip`,
            defaultMessage: `OpenCanvas restored this document from a backup after it stopped unexpectedly.
These changes are not in the file yet. Save to write them back.`,
          })}
        >
          <span className="shrink-0 rounded-full bg-amber-500/15 px-2 py-0.5 text-xxs font-medium text-amber-700 no-drag select-none dark:text-amber-400">
            <TriangleAlertIcon className="mr-1 inline h-3 w-3 align-[-0.125em]" />
            <span className="@max-[700px]/titlebar:hidden">
              <FormattedMessage id="titlebar.recoveredBackup.badge" defaultMessage="Recovered changes" />
            </span>
          </span>
        </Tooltip>
      );
    default: {
      let value = source;
      documentSourceBadgeLogger.error(`Unhandled document source: ${value}`);
      return null;
    }
  }
}

function OfflineBadge({ isOffline }) {
  let intl = useIntl();
  return isOffline ? (
    <Tooltip
      side="bottom"
      className="max-w-64"
      content={intl.formatMessage({
        id: `offline.tooltip`,
        defaultMessage: `You are offline or our servers are unreachable. Some features may be limited or unavailable.`,
      })}
    >
      <div className="mx-2 flex h-5 shrink-0 items-center rounded-full bg-orange-500 px-2.5 text-[11px] leading-none font-medium text-white select-none no-drag">
        <FormattedMessage id="offline.badge" defaultMessage="Offline" />
      </div>
    </Tooltip>
  ) : null;
}

var n3r = [
  {
    ...qP.x,
    icon: TitlebarSeparator,
  },
  {
    ...qP.discord,
    icon: ReadOnlyBadge,
  },
  {
    ...qP.youtube,
    icon: PlayIcon,
  },
  {
    ...qP.website,
    icon: GlobeIcon,
  },
];
var b$ = `group flex select-none items-center gap-2 rounded-sm px-2 py-1.5 text-xs outline-none data-[highlighted]:bg-accent-active data-[highlighted]:text-white data-[disabled]:pointer-events-none data-[disabled]:opacity-50`;
function PenMenu({ className, atIslandEdge }) {
  let intl = useIntl(),
    optionalSceneManager = useOptionalSceneManager(),
    { toggleTheme } = useAppShell();
  return (
    <div className={classNames(`shrink-0 no-drag`, className)}>
      <MenuRoot>
        <MenuTrigger
          aria-label={intl.formatMessage({
            id: `penMenu.trigger`,
            defaultMessage: `OpenCanvas menu`,
          })}
          onMouseDown={(event) => event.preventDefault()}
          className={classNames(
            `-mx-[7px] flex h-8 items-center rounded-md px-[7px] outline-none hover:bg-foreground/5 data-[popup-open]:bg-foreground/5 focus-visible:ring-2 focus-visible:ring-ring dark:hover:bg-foreground/10 dark:data-[popup-open]:bg-foreground/10`,
            atIslandEdge && `rounded-l-[calc(var(--radius-island)-4px)]`,
          )}
        >
          <PenLogo className="[&_img]:h-[22px]" />
        </MenuTrigger>
        <MenuPortal>
          <MenuPositioner align="start" sideOffset={7} className="z-250 outline-none no-drag">
            <MenuPopup
              className="min-w-52 rounded-md bg-popover p-1 text-popover-foreground shadow-lg ring-1 ring-black/5 outline-none dark:ring-white/10"
              finalFocus={(arg1) => arg1 === `keyboard`}
            >
              {n3r.map(({ label, url, icon }) => (
                <MenuItem
                  render={
                    <a href={url} target="_blank" rel="noopener noreferrer">
                      {jsxRuntime.jsx(icon, {
                        className: `size-3.5 shrink-0`,
                        "aria-hidden": `true`,
                      })}
                      {intl.formatMessage(label)}
                    </a>
                  }
                  className={b$}
                  onClick={(event) => {
                    event.preventDefault();
                    IpcSingleton.getIPC().notify(`open-external-url`, {
                      url,
                    });
                  }}
                  key={url}
                />
              ))}
              <MenuSeparator className="-mx-1 my-1 h-px bg-border" />
              <MenuItem
                className={b$}
                onClick={() => {
                  optionalSceneManager ? optionalSceneManager.actions.run(g_t) : toggleTheme();
                }}
              >
                <SunMoonIcon className="size-3.5 shrink-0" aria-hidden="true" />
                <FormattedMessage id="penMenu.toggleTheme" defaultMessage="Toggle Light/Dark mode" />
              </MenuItem>
              <MenuItem
                className={b$}
                disabled={optionalSceneManager == null}
                onClick={() => optionalSceneManager?.actions.run(oC)}
              >
                <PanelTopIcon className="size-3.5 shrink-0" aria-hidden="true" />
                <FormattedMessage id="penMenu.toggleInterface" defaultMessage="Show/Hide UI" />
                <span className="ml-auto text-xxs text-muted-foreground group-data-[highlighted]:text-white/70">
                  {$I(oC)?.join(``)}
                </span>
              </MenuItem>
              <MenuSeparator className="-mx-1 my-1 h-px bg-border" />
              <MenuItem
                className={b$}
                onClick={() => {
                  IpcSingleton.getIPC().notify(`open-external-url`, {
                    url: `https://docs.pen.dev/for-developers/pen-cli`,
                  });
                }}
              >
                <TerminalIcon className="size-3.5 shrink-0" aria-hidden="true" />
                <FormattedMessage
                  id="penMenu.cliDocs"
                  defaultMessage="'pen' CLI docs"
                  description="'pen' is the name of the command-line tool"
                />
              </MenuItem>
            </MenuPopup>
          </MenuPositioner>
        </MenuPortal>
      </MenuRoot>
    </div>
  );
}

function TitlebarSeparator(value) {
  return (
    <svg width="16" height="16" viewBox="0 0 300 271" fill="currentColor" aria-hidden="true" {...value}>
      <path d="m236 0h46l-101 115 118 156h-92.6l-72.5-94.8-83 94.8h-46l107-123-113-148h94.9l65.5 86.6zm-16.1 244h25.5l-165-218h-27.4z" />
    </svg>
  );
}

function ReadOnlyBadge(value) {
  return (
    <svg
      width="16"
      height="16"
      viewBox="0 0 127.14 96.36"
      fill="currentColor"
      aria-hidden="true"
      {...value}
    >
      <path d="M107.7 8.07A105.15 105.15 0 0 0 81.47 0a72.06 72.06 0 0 0-3.36 6.83 97.68 97.68 0 0 0-28.11 0A72.06 72.06 0 0 0 45.64 0 105.69 105.69 0 0 0 19.39 8.09C2.79 32.65-1.71 56.6.54 80.21a105.73 105.73 0 0 0 32.17 16.15 77.7 77.7 0 0 0 6.89-11.11 68.42 68.42 0 0 1-10.85-5.18c.91-.66 1.8-1.34 2.66-2a75.57 75.57 0 0 0 64.32 0c.87.71 1.76 1.39 2.66 2a68.68 68.68 0 0 1-10.87 5.19 77 77 0 0 0 6.89 11.1 105.25 105.25 0 0 0 32.19-16.14C129.24 52.84 122.09 29.11 107.7 8.07zM42.45 65.69C36.18 65.69 31 60 31 53s5-12.74 11.43-12.74S54 46 53.89 53 48.84 65.69 42.45 65.69zm42.24 0C78.41 65.69 73.25 60 73.25 53s5-12.74 11.44-12.74S96.23 46 96.12 53 91.08 65.69 84.69 65.69z" />
    </svg>
  );
}

var o3r = defineMessages({
  readOnly: {
    id: `titlebar.status.readOnly`,
    defaultMessage: `Read only`,
    description: `Shown after the document name`,
  },
  autoSaved: {
    id: `titlebar.status.autoSaved`,
    defaultMessage: `Auto-saved`,
    description: `Shown after the document name for documents OpenCanvas saves itself`,
  },
  edited: {
    id: `titlebar.status.edited`,
    defaultMessage: `Edited`,
    description: `Shown after the document name when it has unsaved changes`,
  },
});
function SetWorkspaceButton() {
  let intl = useIntl(),
    workspace = mF(),
    folder = workspace.folder,
    name = folder ? folder.split(/[\\/]/).filter(Boolean).pop() ?? folder : void 0,
    label = name ?? intl.formatMessage({
      id: `titlebar.workspace.setButton`,
      defaultMessage: `Set workspace`,
    }),
    tooltip = folder
      ? intl.formatMessage({
          id: `titlebar.workspace.changeButtonTooltip`,
          defaultMessage: `Workspace folder: {folder}. Click to change.`,
        }, { folder })
      : intl.formatMessage({
          id: `titlebar.workspace.setButtonTooltip`,
          defaultMessage: `Set the workspace folder for agents and files`,
        });
  return (
    <Tooltip side="bottom" content={tooltip}>
      <button
        type="button"
        aria-label={label}
        className={classNames(
          `mx-2 flex h-7 max-w-40 shrink-0 items-center gap-1.5 rounded-md px-2 text-xs font-medium no-drag transition-colors outline-none focus-visible:ring-2 focus-visible:ring-ring`,
          folder
            ? `text-foreground/80 hover:bg-foreground/5 hover:text-foreground`
            : `bg-blue-500 text-white hover:bg-blue-600`,
        )}
        onClick={() =>
          IpcSingleton.getIPC().notify(`change-workspace-folder`, {
            kind: Di.Choose,
          })
        }
      >
        <FolderPlusIcon className="size-3.5 shrink-0" />
        <span className="truncate">{label}</span>
      </button>
    </Tooltip>
  );
}

function Titlebar({
  chatManager,
  previewPage,
  navigationControls,
  settingsControls,
  accountMenu,
  isSignedIn,
  onSignIn,
  onSave,
  isReadonly = false,
  onDownloadFile,
  desktopDownloadUrl,
  designKitsButton,
  disabled,
  isOffline,
}) {
  let intl = useIntl(),
    optionalSceneManager = useOptionalSceneManager(),
    result = dmn(kL(optionalSceneManager)),
    documentState = useDocumentState(),
    value = documentState?.kind === wi.Managed,
    value2 = documentState?.kind === wi.Bundled,
    value3 = documentState ? pa(fa(documentState.fileURI), documentState.kind) : void 0,
    value4;
  isReadonly
    ? (value4 = o3r.readOnly)
    : value
      ? (value4 = o3r.autoSaved)
      : documentState?.isDirty && (value4 = o3r.edited);
  const controls = (
    <div
      data-titlebar
      className={classNames(
        `@container/titlebar absolute inset-x-2 top-2 flex items-start justify-between gap-2 select-none pointer-events-none z-[155]`,
        disabled && `opacity-40 [&>*]:pointer-events-none`,
      )}
      style={{
        height: 36,
      }}
    >
      {!__PEN_PREVIEW__ && (
        <div
          data-titlebar-left
          className="relative flex h-full items-center rounded-island island-shine bg-island pl-3 pr-4.5 shadow-island pointer-events-auto"
        >
          <PenMenu
            className={`[&_img]:h-[15px] mr-[9px] @max-[500px]/titlebar:[&_img]:w-3.5 @max-[500px]/titlebar:[&_img]:object-cover @max-[500px]/titlebar:[&_img]:object-left`}
            atIslandEdge
          />
          <GitHubBadge className="mr-[9px] @max-[500px]/titlebar:hidden" />
          {platform.isElectron && <SetWorkspaceButton />}
          {navigationControls && (
            <div className="relative z-10 flex shrink-0 items-center gap-1">{navigationControls}</div>
          )}
          {navigationControls && <div className="mx-2 h-4 w-px shrink-0 bg-foreground/15" />}
          <div className="flex min-w-0 h-full items-center space-x-1 text-[13px] leading-4 font-medium overflow-hidden whitespace-nowrap select-none">
            <div className={classNames(`flex min-w-0 items-center gap-2`, value2 && `pl-2`)}>
              {documentState && <RecoveredBackupBadge source={documentState.source} />}
              <div className="flex min-w-0 max-w-80 items-center">
                <span className="min-w-0 truncate">{value3}</span>
                {value4 != null && (
                  <span className="shrink-0 text-muted-foreground font-normal @max-[500px]/titlebar:hidden">
                    {` — `}
                    <FormattedMessage {...value4} />
                  </span>
                )}
              </div>
              {!isReadonly && <CloudSyncStatus className="@max-[500px]/titlebar:hidden" />}
            </div>
          </div>
        </div>
      )}
      {result && (
        <div
          data-titlebar-right
          className="relative flex h-full shrink-0 items-center rounded-island island-shine bg-island pl-2.5 pr-3 shadow-island pointer-events-auto"
        >
          <div className="relative z-10 flex h-full flex-shrink-0 items-center justify-end gap-1">
            <OfflineBadge isOffline={!!isOffline} />
            {onSave && (!previewPage || previewPage === "editor") && (
              <Button variant="outline" className="h-7 px-3 text-xs" onClick={onSave}>
                Save
              </Button>
            )}
            {!isSignedIn && onSignIn && (
              <Button
                variant="outline"
                size="default"
                className="relative z-100 h-7 overflow-hidden px-3 gap-0.5 text-xs"
                onClick={onSignIn}
                tabIndex={-1}
              >
                <FormattedMessage id="titlebar.signIn" defaultMessage="Sign In" />
              </Button>
            )}
            {onDownloadFile && (
              <Tooltip
                side="bottom"
                content={intl.formatMessage({
                  id: `titlebar.downloadFileTooltip`,
                  defaultMessage: `Download the file to open it in the OpenCanvas app`,
                })}
                key={`download-file`}
              >
                <Button
                  variant="outline"
                  size="default"
                  className="z-100 h-7 gap-1.5 px-2.5 text-xs @max-[500px]/titlebar:w-7 @max-[500px]/titlebar:px-0"
                  onClick={onDownloadFile}
                  aria-label={intl.formatMessage({
                    id: `titlebar.downloadFile`,
                    defaultMessage: `Download file`,
                  })}
                  tabIndex={-1}
                >
                  <DownloadIcon className="h-3.5 w-3.5" />
                  <span className="@max-[500px]/titlebar:hidden">
                    <FormattedMessage id="titlebar.downloadFile" defaultMessage="Download file" />
                  </span>
                </Button>
              </Tooltip>
            )}
            {isSignedIn && !isReadonly && chatManager && <ShareButton variant="ghost" />}
            {desktopDownloadUrl && <DownloadButton href={desktopDownloadUrl} />}
            <div className="contents @max-[500px]/titlebar:hidden">{designKitsButton}</div>
            {settingsControls}
            {(!previewPage || previewPage === "editor") && (
              <Tooltip
                side="bottom"
                content={intl.formatMessage(rC.label)}
                shortcut={$I(rC)}
                key={`present`}
              >
                <Button
                  variant="ghost"
                  size="icon"
                  onClick={() => optionalSceneManager?.actions.run(rC)}
                  aria-label={intl.formatMessage(rC.label)}
                  className="z-100 h-7 w-7"
                  tabIndex={-1}
                >
                  <PlayIcon className="w-3.5 h-3.5" />
                </Button>
              </Tooltip>
            )}
          </div>
          {accountMenu && (
            <jsxRuntime.Fragment>
              <div className="mx-2 h-[18px] w-px shrink-0 bg-foreground/15" />
              <div className="relative z-10 flex shrink-0 items-center">{accountMenu}</div>
            </jsxRuntime.Fragment>
          )}
        </div>
      )}
    </div>
  );
  if (!__PEN_PREVIEW__) return controls;

  return (
    <DesktopTabBar
      state={{
        tabs: previewTabs,
        activeTabId: previewPage === "home" ? undefined : previewPage,
        isPopout: false,
        isFullscreen: true,
      }}
      browserLogo={<PenMenu className="[&_img]:h-[15px]" atIslandEdge />}
      browserActions={controls}
    />
  );
}

const previewTabs = [
  { id: "editor", name: "demo.pen", document: { autoSaveTarget: 0, source: 0 } },
  { id: "chat", name: "Chat" },
];

function c3r(arg1) {
  if (arg1 != null && /^[A-Z]{2}$/.test(arg1)) return arg1;
}

function l3r() {
  if (typeof document < `u`)
    for (let value of document.cookie.split(`;`)) {
      let [value2, value3] = value.trim().split(`=`);
      if (value2 === `pen-country`) return c3r(value3);
    }
}

var u3r = `pencil-cookie-consent`;
var d3r = u3r;
var f3r = `pen-cookie-consent-change`;
var p3r = 31536e3;
var m3r = new Set([`US`, `AS`, `GU`, `MP`, `PR`, `UM`, `VI`]);
function h3r(arg1) {
  let result = c3r(arg1);
  return result != null && m3r.has(result);
}

function g3r() {
  return h3r(l3r());
}

function _3r(arg1) {
  return arg1.replace(/:\d+$/, ``);
}

function v3r(arg1) {
  let result = _3r(arg1);
  return result === `localhost` || result.endsWith(`.localhost`);
}

function y3r(arg1, arg2) {
  let result = _3r(arg1);
  if (v3r(result)) return;
  if (result === `pen.dev` || result.endsWith(`.pen.dev`)) return `OpenCanvas`;
  if (result === `pencil.dev` || result.endsWith(`.pencil.dev`)) return `pencil.dev`;
  let value = arg2?.fallbackRootDomain?.split(`:`)[0];
  if (value && !v3r(value) && (result === value || result.endsWith(`.${value}`))) return value;
}

function b3r(arg1) {
  return arg1 === `accepted` || arg1 === `declined`;
}

function x3r(arg1) {
  if (!arg1) return null;
  for (let value of arg1.split(`;`)) {
    let result = value.indexOf(`=`);
    if (result < 0 || value.slice(0, result).trim() !== `pencil-cookie-consent`) continue;
    let result2 = value.slice(result + 1).trim();
    if (b3r(result2)) return result2;
  }
  return null;
}

function S3r() {
  return typeof document > `u` ? null : x3r(document.cookie);
}

function C3r() {
  if (typeof window > `u`) return null;
  try {
    let item = localStorage.getItem(u3r);
    if (b3r(item)) return item;
  } catch {}
  return null;
}

function w3r(arg1, arg2) {
  return arg1
    ? {
        consent: arg1,
        ...(arg2 === arg1
          ? {}
          : {
              alignStorage: arg1,
            }),
      }
    : arg2
      ? {
          consent: arg2,
          migrateToCookie: arg2,
        }
      : {
          consent: null,
        };
}

function T3r(arg1) {
  try {
    localStorage.setItem(u3r, arg1);
  } catch {}
}

function E3r(arg1) {
  if (typeof document > `u`) return;
  let value = window.location.protocol === `https:` ? `; Secure` : ``,
    result = y3r(window.location.hostname),
    value2 = result ? `; Domain=${result}` : ``;
  document.cookie = `${d3r}=${arg1}; Path=/; Max-Age=${p3r}; SameSite=Lax${value}${value2}`;
  result && (document.cookie = `${d3r}=; Path=/; Max-Age=0; SameSite=Lax${value}`);
}

function D3r() {
  let result = w3r(S3r(), C3r());
  result.migrateToCookie && E3r(result.migrateToCookie);
  result.alignStorage && T3r(result.alignStorage);
  return result.consent;
}

function O3r(arg1) {
  T3r(arg1);
  E3r(arg1);
  window.dispatchEvent(new Event(f3r));
}

var k3r = (function (arg1) {
  arg1[(arg1.Accepted = 0)] = `Accepted`;
  arg1[(arg1.Declined = 1)] = `Declined`;
  return arg1;
})({});
function A3r(arg1) {
  switch (arg1) {
    case `accepted`:
      return 0;
    case `declined`:
      return 1;
    default:
      return;
  }
}

function j3r(arg1) {
  switch (arg1) {
    case 0:
      return `accepted`;
    case 1:
      return `declined`;
    default:
      throw Error(`Unknown cookie consent: ${arg1}`);
  }
}

function M3r() {
  return A3r(D3r());
}

function N3r(arg1) {
  O3r(j3r(arg1));
}

function P3r(arg1, arg2) {
  if (arg1 == null) return arg2;
  switch (arg1) {
    case 0:
      return true;
    case 1:
      return false;
    default:
      throw Error(`Unknown cookie consent: ${arg1}`);
  }
}

export { M3r, N3r, P3r, Titlebar, g3r, k3r };
