import {
  $O,
  AccountAvatar,
  Bxr,
  CheckIcon,
  ChevronRightIcon,
  CloudIcon,
  CopyIcon,
  Di,
  FolderPlusIcon,
  GiftIcon,
  GlobeIcon,
  HouseIcon,
  IpcSingleton,
  Ixr,
  JX,
  Jxr,
  Ka,
  LoaderCircleIcon,
  LockIcon,
  Lxr,
  MenuCheckboxIndicator,
  MenuCheckboxItem,
  MenuIcon,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  MenuSeparator,
  MenuTrigger,
  MessageCircleIcon,
  MinusIcon,
  PanelLeftIcon,
  PenLogo,
  PlayIcon,
  PlusIcon,
  Q$,
  Qxr,
  React,
  Rxr,
  SettingsIcon,
  ShareIcon,
  Si,
  SquareIcon,
  SquareDashedMousePointerIcon,
  SubmenuRoot,
  SubmenuTrigger,
  TriangleAlertIcon,
  X$,
  XIcon,
  Xur,
  Xi,
  Y$,
  Yur,
  Z$,
  Zur,
  ak,
  ca,
  classNames,
  jsxRuntime,
  la,
  platform,
  qP,
  qxr,
  sa,
  Tooltip,
  useAnalytics,
  useIntl,
  wi,
  zxr,
} from "../runtime.js";

var GITHUB_REPO_URL = `https://github.com/EthFR/open-canvas`;
var GITHUB_API_URL = `https://api.github.com/repos/EthFR/open-canvas`;
var GitHubGlyph = ({ className }) => (
  <svg viewBox="0 0 16 16" aria-hidden="true" fill="currentColor" className={className}>
    <path d="M8 0C3.58 0 0 3.58 0 8c0 3.54 2.29 6.53 5.47 7.59.4.07.55-.17.55-.38 0-.19-.01-.82-.01-1.49-2.01.37-2.53-.49-2.69-.94-.09-.23-.48-.94-.82-1.13-.28-.15-.68-.52-.01-.53.63-.01 1.08.58 1.23.82.72 1.21 1.87.87 2.33.66.07-.52.28-.87.51-1.07-1.78-.2-3.64-.89-3.64-3.95 0-.87.31-1.59.82-2.15-.08-.2-.36-1.02.08-2.12 0 0 .67-.21 2.2.82.64-.18 1.32-.27 2-.27.68 0 1.36.09 2 .27 1.53-1.04 2.2-.82 2.2-.82.44 1.1.16 1.92.08 2.12.51.56.82 1.27.82 2.15 0 3.07-1.87 3.75-3.65 3.95.29.25.54.73.54 1.48 0 1.07-.01 1.93-.01 2.2 0 .21.15.46.55.38A8.01 8.01 0 0 0 16 8c0-4.42-3.58-8-8-8z" />
  </svg>
);
var StarGlyph = ({ className }) => (
  <svg viewBox="0 0 24 24" aria-hidden="true" fill="currentColor" className={className}>
    <path d="M12 2.5l2.9 5.9 6.5.9-4.7 4.6 1.1 6.5L12 17.3l-5.8 3.1 1.1-6.5L2.6 9.3l6.5-.9L12 2.5z" />
  </svg>
);
function formatStars(arg1) {
  try {
    return new Intl.NumberFormat(`en`, {
      notation: `compact`,
      maximumFractionDigits: 1,
    }).format(arg1);
  } catch {
    return String(arg1);
  }
}
function GitHubBadge({ className, tipComponent, side = `bottom`, onOpenChange }) {
  let Tip = tipComponent ?? Tooltip,
    [stars, setStars] = React.useState(null),
    [open, setOpen] = React.useState(false);
  React.useEffect(() => {
    let active = true;
    fetch(GITHUB_API_URL, {
      headers: {
        Accept: `application/vnd.github+json`,
      },
    })
      .then((response) => (response.ok ? response.json() : void 0))
      .then((data) => {
        if (active && data && typeof data.stargazers_count === `number`)
          setStars(data.stargazers_count);
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, []);
  let label =
      stars == null
        ? `OpenCanvas on GitHub`
        : `OpenCanvas on GitHub — ${stars} ${stars === 1 ? `star` : `stars`}`,
    openRepo = () => {
      setOpen(false);
      try {
        IpcSingleton.getIPC().notify(`open-external-url`, {
          url: GITHUB_REPO_URL,
        });
      } catch {
        window.open(GITHUB_REPO_URL, `_blank`, `noopener,noreferrer`);
      }
    };
  return (
    <MenuRoot
      open={open}
      onOpenChange={(next) => {
        setOpen(next);
        onOpenChange && onOpenChange(next);
      }}
    >
      <Tip content={label} side={side}>
        <MenuTrigger
          render={
            <button
              type="button"
              aria-label={label}
              aria-haspopup="menu"
              onMouseDown={(event) => event.preventDefault()}
              className={classNames(
                `no-drag flex h-7 shrink-0 items-center gap-1.5 rounded-full px-2 text-xs font-medium text-muted-foreground outline-none transition-colors hover:bg-foreground/5 hover:text-foreground data-[popup-open]:bg-foreground/5 dark:hover:bg-foreground/10 dark:data-[popup-open]:bg-foreground/10`,
                className,
              )}
            >
              <GitHubGlyph className="size-3.5 shrink-0" />
              <span className="inline-flex items-center gap-0.5 tabular-nums">
                <StarGlyph className="size-3 shrink-0" />
                {stars == null ? `–` : formatStars(stars)}
              </span>
            </button>
          }
        />
      </Tip>
      <MenuPortal>
        <MenuPositioner
          className="z-50 outline-none no-drag"
          side="bottom"
          align="start"
          sideOffset={6}
        >
          <MenuPopup className="w-64 rounded-md bg-popover p-1.5 text-popover-foreground shadow-lg ring-1 ring-black/5 outline-none dark:ring-white/10">
            <p className="px-1.5 pt-1 pb-2 text-xs leading-4 text-muted-foreground">
              We're open source. Do you want to view the code on GitHub?
            </p>
            <MenuItem
              className="flex select-none items-center gap-2 rounded-sm px-2 py-1.5 text-xs outline-none data-[highlighted]:bg-accent-active data-[highlighted]:text-white"
              onClick={openRepo}
            >
              <GitHubGlyph className="size-3.5 shrink-0" />
              View on GitHub
            </MenuItem>
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
    </MenuRoot>
  );
}

var BarOverlayContext = (0, React.createContext)(() => {});

// The tab bar view is 48px tall and clips its content. Make the view taller
// while a pointer is over a tooltip trigger, the same way the app and new
// menus do, so the tooltip has room below the bar.
function BarTooltip({ content, shortcut, side = "bottom", children }) {
  let bump = React.useContext(BarOverlayContext),
    entered = React.useRef(false),
    timer = React.useRef(void 0);
  let leave = React.useCallback(() => {
    clearTimeout(timer.current);
    timer.current = setTimeout(() => {
      if (entered.current) {
        entered.current = false;
        bump(-1);
      }
    }, 150);
  }, [bump]);
  let enter = React.useCallback(() => {
    clearTimeout(timer.current);
    if (!entered.current) {
      entered.current = true;
      bump(1);
    }
  }, [bump]);
  React.useEffect(
    () => () => {
      clearTimeout(timer.current);
      if (entered.current) {
        entered.current = false;
        bump(-1);
      }
    },
    [bump],
  );
  return (
    <Tooltip
      side={side}
      content={content}
      shortcut={shortcut}
      triggerProps={{
        onPointerEnter: enter,
        onPointerLeave: leave,
      }}
    >
      {children}
    </Tooltip>
  );
}

function SetWorkspaceButton({ workspace }) {
  let intl = useIntl(),
    folder = workspace?.folder,
    name = folder ? folder.split(/[\\/]/).filter(Boolean).pop() ?? folder : void 0,
    label = name ?? intl.formatMessage({
      id: `titlebar.workspace.setButton`,
      defaultMessage: `Set workspace`,
    }),
    tooltip = folder
      ? intl.formatMessage(
          {
            id: `titlebar.workspace.changeButtonTooltip`,
            defaultMessage: `Workspace folder: {folder}. Click to change.`,
          },
          { folder },
        )
      : intl.formatMessage({
          id: `titlebar.workspace.setButtonTooltip`,
          defaultMessage: `Set the workspace folder for agents and files`,
        });
  return (
    <BarTooltip content={tooltip}>
      <button
        type="button"
        aria-label={label}
        className={classNames(
          `no-drag ml-1 flex h-7 max-w-40 shrink-0 items-center gap-1.5 rounded-full px-2.5 text-xs font-medium transition-colors outline-none focus-visible:ring-2 focus-visible:ring-ring`,
          folder
            ? `text-muted-foreground hover:bg-foreground/5 hover:text-foreground`
            : `bg-blue-500 text-white hover:bg-blue-600`,
        )}
        onClick={() =>
          IpcSingleton.getIPC().notify(`tabs:change-workspace-folder`, {
            kind: Di.Choose,
          })
        }
      >
        <FolderPlusIcon className="size-3.5 shrink-0" />
        <span className="truncate">{label}</span>
      </button>
    </BarTooltip>
  );
}

function ApplicationMenuItems({ items, onAction }) {
  let hasChecked = items.some((item) => item.checked !== void 0);
  return items.map((item, index) =>
    item.type === `separator` ? (
      <MenuSeparator className={Zur} key={`separator-${index}`} />
    ) : item.submenu ? (
      <SubmenuRoot disabled={!item.enabled} key={item.id}>
        <SubmenuTrigger className={classNames(JX, hasChecked && `pl-7`)}>
          <span className="truncate">{item.label}</span>
          <ChevronRightIcon className="ml-auto size-3.5 text-muted-foreground" />
        </SubmenuTrigger>
        <MenuPortal>
          <MenuPositioner className="z-50 outline-none no-drag" sideOffset={8}>
            <MenuPopup className={Yur}>
              <ApplicationMenuItems items={item.submenu} onAction={onAction} />
            </MenuPopup>
          </MenuPositioner>
        </MenuPortal>
      </SubmenuRoot>
    ) : item.checked !== void 0 ? (
      <MenuCheckboxItem
        className={classNames(JX, `pl-7`)}
        checked={!!item.checked}
        disabled={!item.enabled}
        closeOnClick
        onClick={() => onAction(item.id)}
        key={item.id}
      >
        <MenuCheckboxIndicator className="absolute left-2 flex size-3.5 items-center justify-center">
          <CheckIcon className="size-3" />
        </MenuCheckboxIndicator>
        <span className="truncate">{item.label}</span>
        {item.detail && (
          <span className="ml-auto shrink-0 pl-2 text-xs text-muted-foreground">{item.detail}</span>
        )}
      </MenuCheckboxItem>
    ) : (
      <MenuItem
        className={classNames(JX, hasChecked && `pl-7`)}
        disabled={!item.enabled}
        onClick={() => onAction(item.id)}
        key={item.id}
      >
        <span className="truncate">{item.label}</span>
        {item.detail && (
          <span className="ml-auto shrink-0 pl-2 text-xs text-muted-foreground">{item.detail}</span>
        )}
      </MenuItem>
    ),
  );
}

function DesktopTabBar({ state, browserLogo, browserActions }) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    result = Jxr(),
    ref = React.useRef(null),
    ref2 = React.useRef(null);
  Qxr(ref, ref2);
  let value = platform.isMac && !state.isFullscreen,
    value2 = state.activeTabId == null,
    value3 = value2 || state.titlebar?.isChatEntry,
    document2 = state.tabs.find((item) => item.id === state.activeTabId)?.document,
    result2 = qxr(state.tabs, ref2);
  React.useEffect(() => {
    state.activeTabId != null &&
      [...(ref2.current?.querySelectorAll(`[data-tab-id]`) ?? [])]
        .find((item) => item.dataset.tabId === state.activeTabId)
        ?.scrollIntoView({
          block: `nearest`,
          inline: `nearest`,
        });
  }, [state.activeTabId]);
  let [appMenuItems, setAppMenuItems] = React.useState([]);
  let [menuExpanded, setMenuExpanded] = React.useState(false);
  let [tooltipCount, setTooltipCount] = React.useState(0);
  let bumpTooltipCount = React.useCallback((delta) => {
    setTooltipCount((count) => Math.max(0, count + delta));
  }, []);
  let overlayExpanded = menuExpanded || tooltipCount > 0;
  let handleAppMenuOpen = (open) => {
    setMenuExpanded(open);
    open && iPC.request(`tabs:application-menu-data`).then(setAppMenuItems).catch(() => {});
  };
  let handleNewMenuOpen = (open) => {
    setMenuExpanded(open);
  };
  let value4 = state.titlebar?.cover ?? la.None;
  React.useEffect(() => {
    iPC.notify(`tabs:menu-expanded`, { expanded: overlayExpanded });
  }, [iPC, overlayExpanded]);
  React.useEffect(
    () => () => {
      iPC.notify(`tabs:menu-expanded`, { expanded: false });
    },
    [iPC],
  );
  if (value4 === la.Hidden) return null;
  let value5 = value4 !== la.None;
  return (
    <BarOverlayContext.Provider value={bumpTooltipCount}>
      <div
        ref={result}
        data-preview-tabs={browserLogo ? "" : undefined}
        className="@container/titlebar fixed top-0 left-0 w-full"
        style={{
          height: 48,
        }}
      >
        <div
          data-desktop-tab-bar
          data-workspace-entry={value3}
          inert={value5}
          className={classNames(
            `drag relative grid w-full grid-cols-[minmax(max-content,1fr)_minmax(120px,auto)_minmax(max-content,1fr)] @max-[900px]/titlebar:grid-cols-[max-content_minmax(120px,1fr)_max-content] items-start gap-2 @max-[900px]/titlebar:gap-1 px-2 pt-2 text-foreground select-none`,
            value5 && `brightness-40`,
          )}
          style={{
            height: 48,
          }}
        >
          {browserLogo ? (
            <div className={classNames(ak, "preview-logo")}>{browserLogo}</div>
          ) : (
            <div
              className={classNames(
                value3 ? `relative rounded-island` : ak,
                `flex min-w-0 max-w-full items-center justify-self-start overflow-clip`,
                platform.isMac ? `px-[7px]` : `pr-[7px] pl-1`,
              )}
              style={{
                height: 40,
                marginTop: -2,
              }}
            >
              {value && (
                <div
                  aria-hidden="true"
                  className="h-full shrink-0"
                  style={{
                    width: 69,
                  }}
                />
              )}
              {document2 && (
                <TabTooltip
                  label={intl.formatMessage(Z$.sidebar)}
                  className={classNames(
                    `no-drag`,
                    !state.titlebar?.sidebarHasBrokenImports && `[&_svg]:size-4`,
                  )}
                  aria-pressed={state.titlebar?.sidebarOpen ?? false}
                  disabled={state.titlebar?.disabled || state.titlebar?.sidebarOpen === void 0}
                  onClick={(event) => {
                    iPC.notify(`tabs:action`, {
                      action: sa.ToggleSidebar,
                      anchor: Q$(event.currentTarget),
                      open: !state.titlebar?.sidebarOpen,
                      tabId: state.activeTabId,
                    });
                  }}
                >
                  {state.titlebar?.sidebarHasBrokenImports ? (
                    <TriangleAlertIcon className="text-red-500" />
                  ) : (
                    <PanelLeftIcon />
                  )}
                </TabTooltip>
              )}
              {!platform.isMac && (
                <MenuRoot onOpenChange={handleAppMenuOpen}>
                  <BarTooltip content={intl.formatMessage(Z$.applicationMenu)}>
                    <MenuTrigger
                      render={
                        <button
                          type="button"
                          aria-label={intl.formatMessage(Z$.applicationMenu)}
                          aria-haspopup="menu"
                          onMouseDown={(event) => event.preventDefault()}
                          className={classNames(
                            `no-drag mr-0.5 grid size-7 shrink-0 place-items-center rounded-full`,
                            `data-[popup-open]:bg-foreground/5 dark:data-[popup-open]:bg-foreground/10`,
                            Y$,
                            X$,
                          )}
                        >
                          <MenuIcon className="size-3.5" />
                        </button>
                      }
                    />
                  </BarTooltip>
                  <MenuPortal>
                    <MenuPositioner
                      className="z-50 outline-none no-drag"
                      side="bottom"
                      align="start"
                      sideOffset={4}
                    >
                      <MenuPopup className={classNames(Yur, `min-w-44`)}>
                        <ApplicationMenuItems
                          items={appMenuItems}
                          onAction={(path) => {
                            iPC.notify(`tabs:application-menu-action`, { path });
                          }}
                        />
                      </MenuPopup>
                    </MenuPositioner>
                  </MenuPortal>
                </MenuRoot>
              )}
              <BarTooltip content={intl.formatMessage(Z$.penMenu)}>
                <button
                  type="button"
                  aria-label={intl.formatMessage(Z$.penMenu)}
                  aria-haspopup="menu"
                  onMouseDown={(event) => event.preventDefault()}
                  className={classNames(
                    `no-drag flex h-8 shrink-0 items-center rounded-full`,
                    platform.isMac
                      ? `px-2.5 @max-[500px]/titlebar:px-0`
                      : `px-1 @max-[500px]/titlebar:px-0`,
                    Y$,
                    X$,
                  )}
                  onClick={(event) => {
                    iPC.notify(`tabs:pen-menu`, {
                      anchor: Q$(event.currentTarget),
                      links: [qP.x, qP.discord, qP.youtube, qP.website].map((item) => ({
                        label: intl.formatMessage(item.label),
                        url: item.url,
                      })),
                      fromKeyboard: event.detail === 0,
                    });
                  }}
                >
                  <PenLogo className={`[&_img]:h-[26px] @max-[900px]/titlebar:[&_img]:h-[22px]`} />
                </button>
              </BarTooltip>
              <GitHubBadge
                tipComponent={BarTooltip}
                className="mr-0.5"
                onOpenChange={handleNewMenuOpen}
              />
              {platform.isElectron && <SetWorkspaceButton workspace={state.workspace} />}
            </div>
          )}
          <div
            ref={ref}
            data-titlebar-center
            className={classNames(
              ak,
              `flex min-w-0 max-w-full items-center overflow-clip px-[5px]`,
              state.isPopout ? `justify-self-center` : `justify-self-start`,
            )}
            style={{
              height: 38,
              marginTop: -1,
            }}
          >
            {!state.isPopout && (
              <BarTooltip content={intl.formatMessage(Z$.home)}>
                <button
                  data-titlebar-home
                  type="button"
                  aria-label={intl.formatMessage(Z$.home)}
                  aria-pressed={value2}
                  className={classNames(
                    `relative no-drag mr-0.5 flex h-7 shrink-0 items-center justify-center gap-1.5 rounded-full px-2.5 text-xs font-medium after:absolute after:-right-[1.5px] after:top-1/2 after:h-4 after:w-px after:-translate-y-1/2 after:bg-foreground/15`,
                    (value2 || result2.dragging || result2.tabs[0]?.id === state.activeTabId) &&
                      `after:opacity-0`,
                    zxr,
                    X$,
                    value2 ? Lxr : classNames(Y$, `text-muted-foreground hover:text-foreground`),
                  )}
                  onPointerDown={(event) => {
                    event.button === 0 && iPC.notify(`tabs:activate`, {});
                  }}
                  onClick={(event) => {
                    event.detail === 0 && iPC.notify(`tabs:activate`, {});
                  }}
                >
                  <HouseIcon className="size-3.5" />
                  <span className="@max-[500px]/titlebar:hidden">{intl.formatMessage(Z$.home)}</span>
                </button>
              </BarTooltip>
            )}
            <div
              ref={ref2}
              role="tablist"
              aria-label={intl.formatMessage(Z$.openDocuments)}
              className="no-drag flex min-w-0 items-center overflow-x-auto [scrollbar-width:none]"
              onWheel={(event) => {
                Math.abs(event.deltaY) > Math.abs(event.deltaX) &&
                  (event.currentTarget.scrollLeft += event.deltaY);
              }}
            >
              {result2.tabs.length > 0 && (
                <div className="grid shrink-0 auto-cols-max grid-flow-col gap-0.5">
                  {result2.tabs.map((item, index) =>
                    browserLogo ? (
                      <a
                        key={item.id}
                        href={`#/${item.id}`}
                        role="tab"
                        data-tab-id={item.id}
                        aria-selected={item.id === state.activeTabId}
                        className={classNames("preview-tab", item.id === state.activeTabId ? Lxr : Y$)}
                      >
                        <TabStatus tab={item} />
                        {item.name}
                      </a>
                    ) : (
                      <DesktopTab
                        tab={item}
                        dragProps={result2.getTabProps(item.id, index)}
                        active={item.id === state.activeTabId}
                        divider={
                          index > 0 &&
                          !result2.dragging &&
                          item.id !== state.activeTabId &&
                          result2.tabs[index - 1].id !== state.activeTabId
                        }
                        closeLabel={
                          state.isPopout
                            ? intl.formatMessage(Z$.closeWindow)
                            : intl.formatMessage(Z$.closeTab)
                        }
                        openAction={item.id === state.activeTabId ? state.titlebar?.openAction : void 0}
                        key={item.id}
                      />
                    ),
                  )}
                </div>
              )}
            </div>
            {!state.isPopout && !browserLogo && (
              <MenuRoot onOpenChange={handleNewMenuOpen}>
                <BarTooltip content={intl.formatMessage(Z$.new)}>
                  <MenuTrigger
                    render={
                      <button
                        data-titlebar-new
                        type="button"
                        aria-label={intl.formatMessage(Z$.new)}
                        aria-haspopup="menu"
                        className={classNames(
                          `no-drag relative ml-0.5 flex h-7 min-w-7 shrink-0 items-center justify-center gap-1.5 rounded-full text-xs text-muted-foreground hover:text-foreground data-[popup-open]:bg-foreground/10 data-[popup-open]:text-foreground [&_svg]:size-3.5 before:absolute before:-left-[1.5px] before:top-1/2 before:h-4 before:w-px before:-translate-y-1/2 before:bg-foreground/15`,
                          result2.tabs.length === 0 && `pr-2.5 pl-2`,
                          (result2.tabs.length === 0 ||
                            result2.dragging ||
                            result2.tabs[result2.tabs.length - 1]?.id === state.activeTabId) &&
                            `before:opacity-0`,
                          Y$,
                          X$,
                        )}
                      >
                        <PlusIcon />
                        {result2.tabs.length === 0 && (
                          <span className="@max-[500px]/titlebar:hidden">
                            {intl.formatMessage(Z$.new)}
                          </span>
                        )}
                      </button>
                    }
                  />
                </BarTooltip>
                <MenuPortal>
                  <MenuPositioner
                    className="z-50 outline-none no-drag"
                    side="bottom"
                    align="start"
                    sideOffset={4}
                  >
                    <MenuPopup className={classNames(Yur, `min-w-44`)}>
                      <MenuItem
                        className={JX}
                        onClick={() => {
                          iPC.notify(`tabs:new-design`);
                        }}
                      >
                        <SquareDashedMousePointerIcon className="size-3.5 shrink-0" />
                        <span className="truncate">
                          {intl.formatMessage({
                            id: `tabBar.newDesignFile`,
                            defaultMessage: `Design file`,
                          })}
                        </span>
                      </MenuItem>
                      <MenuItem
                        className={JX}
                        onClick={() => {
                          iPC.notify(`tabs:new`);
                        }}
                      >
                        <MessageCircleIcon className="size-3.5 shrink-0" />
                        <span className="truncate">
                          {intl.formatMessage({
                            id: `tabBar.newChat`,
                            defaultMessage: `Chat`,
                          })}
                        </span>
                      </MenuItem>
                    </MenuPopup>
                  </MenuPositioner>
                </MenuPortal>
              </MenuRoot>
            )}
          </div>
          <div className="flex min-w-0 items-center justify-end">
            {browserActions ?? (
              <div className="flex min-w-max justify-end @max-[500px]/titlebar:w-[55px] @max-[500px]/titlebar:min-w-0 @max-[500px]/titlebar:justify-start @max-[500px]/titlebar:overflow-x-auto @max-[500px]/titlebar:[scrollbar-width:none]">
                {value2 ? (
                  <TabActions state={state.titlebar} />
                ) : (
                  state.titlebar && <AddToIdeButton state={state.titlebar} tabId={state.activeTabId} />
                )}
              </div>
            )}
            {platform.isElectronWindows && <WindowControls maximized={state.isMaximized} />}
          </div>
        </div>
      </div>
      {value5 && <TabBarCover cover={value4} />}
    </BarOverlayContext.Provider>
  );
}

function TabBarCover({ cover }) {
  let value = cover === la.Dialog;
  return (
    <div
      aria-hidden="true"
      className={classNames(`fixed inset-x-0 top-0`, value ? `no-drag` : `drag`)}
      style={{
        height: 48,
      }}
      onPointerDown={(event) => {
        value && event.button === 0 && IpcSingleton.getIPC().notify(`tabs:dismiss-dialog`);
      }}
    />
  );
}

function t5r(arg1) {
  let iPC = IpcSingleton.getIPC(),
    ref = React.useRef(void 0);
  return (arg12, arg2) => ({
    "data-open": arg1 === arg12 ? `` : void 0,
    onPointerDown: () => {
      ref.current = {
        action: arg12,
        wasOpen: arg1 === arg12,
      };
    },
    onClick: (event) => {
      let value = ref.current;
      ref.current = void 0;
      let value2 = value?.action === arg12 ? value.wasOpen : arg1 === arg12,
        options = {
          action: arg12,
          anchor: Q$(event.currentTarget),
          open: !value2,
          tabId: arg2,
        };
      iPC.notify(`tabs:action`, options);
    },
  });
}

function getTabIcon(arg1) {
  let document2 = arg1.document;
  if (!document2) return {};
  if (document2.isReadonly)
    return {
      icon: <LockIcon className="size-3" />,
      label: Z$.readOnly,
    };
  if (document2.source === Si.RecoveredBackup)
    return {
      icon: <TriangleAlertIcon className="size-3 text-amber-600 dark:text-amber-400" />,
      label: Z$.recovered,
    };
  switch (document2.autoSaveTarget) {
    case Ka.DocumentFile:
    case Ka.None:
      return {};
    case Ka.BackupFile:
      return document2.isDirty
        ? {
            icon: <span className="size-2 rounded-full bg-current" />,
            label: Z$.edited,
          }
        : {};
    default: {
      let autoSaveTarget = document2.autoSaveTarget;
      throw Error(`Unknown auto-save target: ${autoSaveTarget}`);
    }
  }
}

function TabStatus({ tab, cloud, showSaving }) {
  return tab.isLoading || showSaving ? (
    <LoaderCircleIcon className="size-3 animate-spin" />
  ) : cloud ? (
    <CloudIcon className="size-3" />
  ) : tab.document ? (
    <SquareDashedMousePointerIcon className="size-3" />
  ) : tab.browserUrl ? (
    <GlobeIcon className="size-3" />
  ) : (
    <MessageCircleIcon className="size-3" />
  );
}

function i5r() {
  window.addEventListener(`pointerup`, () => IpcSingleton.getIPC().notify(`tabs:focus`), {
    once: true,
  });
}

function DesktopTab({
  tab,
  active,
  divider,
  closeLabel,
  openAction,
  dragProps: { dragged: value, className: value2, onPointerDown: value3, ...value4 },
}) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    result = t5r(openAction)(sa.WorkspaceMenu, tab.id),
    [state, setState] = React.useState(false);
  React.useEffect(() => {
    if (!tab.isSaving) {
      setState(false);
      return;
    }
    let result3 = setTimeout(() => setState(true), 300);
    return () => clearTimeout(result3);
  }, [tab.isSaving]);
  let value5 = !!(tab.isSaving && state),
    tabIcon = getTabIcon(tab),
    value6 = tabIcon.label && intl.formatMessage(tabIcon.label),
    value7 = tab.document?.kind !== wi.Bundled,
    value8 = Xi(tab.id, $O) !== void 0,
    result2 = [
      tab.name,
      value8 ? intl.formatMessage(Z$.cloudDocument) : void 0,
      value6,
      tab.workspaceFolder,
    ].filter(Boolean).join(`
`),
    handleAction = () =>
      iPC.notify(`tabs:activate`, {
        id: tab.id,
      }),
    handleClick = () =>
      iPC.notify(`tabs:close`, {
        id: tab.id,
      }),
    handleAction2 = () => {
      iPC.notify(`tabs:activate`, {
        id: tab.id,
        focus: false,
      });
      i5r();
    };
  return (
    <div
      role="tab"
      tabIndex={0}
      aria-selected={active}
      title={result2}
      className={classNames(
        `group/tab no-drag flex h-7 max-w-50 min-w-24 items-center gap-px rounded-full pr-3 pl-0.5 text-xs font-medium`,
        zxr,
        X$,
        `before:absolute before:top-1/2 before:-left-[1.5px] before:h-4 before:w-px before:-translate-y-1/2 before:bg-foreground/15 before:transition-opacity hover:before:opacity-0 [:hover+&]:before:opacity-0`,
        !divider && `before:opacity-0`,
        active ? Lxr : classNames(Y$, `text-muted-foreground hover:text-foreground`),
        value && Bxr,
        value2,
      )}
      {...value4}
      onPointerDown={(event) => {
        event.button === 0 && handleAction2();
        value3(event);
      }}
      onKeyDown={(event) => {
        (event.key === `Enter` || event.key === ` `) && (event.preventDefault(), handleAction());
      }}
      onAuxClick={(event) => {
        event.button === 1 && handleClick();
      }}
      onDoubleClick={(event) => {
        tab.canRename &&
          iPC.notify(`tabs:action`, {
            action: sa.Rename,
            anchor: Q$(event.currentTarget),
            open: true,
            tabId: tab.id,
          });
      }}
      onContextMenu={(event) => {
        event.preventDefault();
        iPC.notify(`tabs:context-menu`, {
          id: tab.id,
          anchor: Q$(event.currentTarget),
        });
      }}
    >
      {value7 ? (
        <button
          type="button"
          aria-label={intl.formatMessage(Z$.workspaceMenu)}
          title={
            tab.workspaceFolder
              ? intl.formatMessage(
                  {
                    id: `tabBar.workspace`,
                    defaultMessage: `Workspace: {folder}`,
                  },
                  {
                    folder: tab.workspaceFolder,
                  },
                )
              : intl.formatMessage(Z$.setWorkspace)
          }
          tabIndex={-1}
          className={classNames(
            `grid size-6 shrink-0 place-items-center rounded-full`,
            active
              ? classNames(`text-foreground dark:text-white`, Y$, Rxr)
              : `pointer-events-none text-muted-foreground opacity-50 group-hover/tab:opacity-100`,
          )}
          {...result}
          onPointerDown={(event) => {
            event.stopPropagation();
            result.onPointerDown();
          }}
          onDoubleClick={(event) => event.stopPropagation()}
        >
          <TabStatus tab={tab} cloud={value8} showSaving={value5} />
        </button>
      ) : (
        <span
          className={classNames(
            `grid size-6 shrink-0 place-items-center`,
            active ? `text-foreground dark:text-white` : `text-muted-foreground`,
          )}
        >
          <TabStatus tab={tab} cloud={value8} showSaving={value5} />
        </span>
      )}
      <span
        className={classNames(
          `min-w-0 flex-1 truncate [mask-image:linear-gradient(to_right,#000_calc(100%-28px),transparent_calc(100%-14px))]`,
          !tabIcon.icon &&
            `[mask-size:calc(100%+28px)] transition-[mask-size] group-hover/tab:[mask-size:100%]`,
        )}
      >
        {tab.name}
      </span>
      {tabIcon.icon && (
        <span
          role="img"
          aria-label={value6}
          className={classNames(
            `pointer-events-none absolute top-1/2 right-0.5 grid size-6 -translate-y-1/2 place-items-center transition-opacity group-hover/tab:opacity-0`,
            active ? `text-foreground dark:text-white` : `text-muted-foreground`,
          )}
        >
          {tabIcon.icon}
        </span>
      )}
      <BarTooltip content={closeLabel} shortcut={`${platform.cmdKey}W`}>
        <button
          type="button"
          aria-label={intl.formatMessage(
            {
              id: `tabBar.closeDocument`,
              defaultMessage: `Close {name}`,
            },
            {
              name: tab.name,
            },
          )}
          tabIndex={-1}
          className={classNames(
            `absolute top-1/2 right-0.5 grid size-6 -translate-y-1/2 place-items-center rounded-full opacity-0 group-hover/tab:opacity-100`,
            active ? `text-foreground dark:text-white` : `text-muted-foreground hover:text-foreground`,
            Y$,
          )}
          onPointerDown={(event) => event.stopPropagation()}
          onDoubleClick={(event) => event.stopPropagation()}
          onClick={handleClick}
        >
          <XIcon className="size-3" />
        </button>
      </BarTooltip>
    </div>
  );
}

function TabTooltip({ label, shortcut, children, className, ...rest }) {
  return (
    <BarTooltip content={label} shortcut={shortcut}>
      <button
        type="button"
        aria-label={label}
        className={classNames(
          `flex h-7 min-w-7 shrink-0 items-center justify-center gap-1.5 rounded-full text-xs [&_svg]:size-3.5`,
          Y$,
          Rxr,
          X$,
          className,
        )}
        {...rest}
      >
        {children}
      </button>
    </BarTooltip>
  );
}

function TabActions({ state }) {
  let result = t5r(state?.openAction);
  return state ? (
    <div
      className={classNames(
        `no-drag relative flex shrink-0 items-center gap-0.5 rounded-island px-[7px]`,
        state.disabled && `pointer-events-none opacity-40`,
      )}
      style={{
        height: 40,
        marginTop: -2,
      }}
    >
      {state.account ? (
        <TabBarButtons state={state} separator={false} {...result(sa.Account)} />
      ) : (
        <TabBarMenu state={state} {...result(sa.Settings)} />
      )}
    </div>
  ) : null;
}

function WindowControls({ maximized }) {
  let iPC = IpcSingleton.getIPC(),
    buttonClass = `grid size-7 shrink-0 place-items-center rounded-full text-muted-foreground transition-colors`;
  return (
    <div
      data-window-controls
      className={classNames(ak, `no-drag ml-1 flex shrink-0 items-center gap-px px-1`)}
      style={{
        height: 40,
        marginTop: -2,
      }}
    >
      <BarTooltip content="Minimize">
        <button
          type="button"
          aria-label="Minimize"
          className={classNames(buttonClass, `hover:bg-foreground/10 hover:text-foreground`)}
          onClick={() => iPC.notify(`window:minimize`)}
        >
          <MinusIcon className="size-3.5" />
        </button>
      </BarTooltip>
      <BarTooltip content={maximized ? `Restore` : `Maximize`}>
        <button
          type="button"
          aria-label={maximized ? `Restore` : `Maximize`}
          className={classNames(buttonClass, `hover:bg-foreground/10 hover:text-foreground`)}
          onClick={() => iPC.notify(`window:toggle-maximize`)}
        >
          {maximized ? (
            <CopyIcon className="size-3 -scale-x-100" />
          ) : (
            <SquareIcon className="size-3" />
          )}
        </button>
      </BarTooltip>
      <BarTooltip content="Close">
        <button
          type="button"
          aria-label="Close"
          className={classNames(buttonClass, `hover:bg-red-500 hover:text-white`)}
          onClick={() => iPC.notify(`window:close`)}
        >
          <XIcon className="size-3.5" />
        </button>
      </BarTooltip>
    </div>
  );
}

function TabBarMenu({ state, ...rest }) {
  let intl = useIntl();
  return (
    <TabTooltip
      label={intl.formatMessage(Z$.settings)}
      shortcut={`${platform.cmdKey},`}
      className="relative"
      {...rest}
    >
      <SettingsIcon />
      {state.needsProfileCompletion && (
        <span className="absolute top-0.5 right-0.5 size-2 rounded-full bg-gradient-to-br from-amber-400 to-orange-500" />
      )}
    </TabTooltip>
  );
}

function TabBarButtons({ state, separator = true, ...rest }) {
  let intl = useIntl();
  return state.account ? (
    <jsxRuntime.Fragment>
      <button
        type="button"
        aria-label={intl.formatMessage(Z$.accountMenu)}
        title={intl.formatMessage(Z$.account)}
        className={classNames(
          `relative flex h-7 shrink-0 items-center gap-0.5 rounded-full py-[3px] pl-1 pr-2 text-xs [&>svg:last-of-type]:ml-0.5 @max-[700px]/titlebar:[&>span:not(:first-child)]:hidden`,
          Y$,
          Rxr,
          X$,
        )}
        {...rest}
      >
        <AccountAvatar
          compact
          initial={state.account.initial}
          planName={state.account.planName}
          planLoading={state.account.planLoading}
          limitReached={state.account.limitReached}
          needsProfileCompletion={state.needsProfileCompletion}
        />
      </button>
      {separator && <div className="mx-1.5 h-4 w-px shrink-0 bg-foreground/12 dark:bg-foreground/15" />}
    </jsxRuntime.Fragment>
  ) : null;
}

function AddToIdeButton({ state, tabId }) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    handleAction = (arg1) => ({
      onClick: (event) => {
        iPC.notify(`tabs:action`, {
          action: arg1,
          anchor: Q$(event.currentTarget),
          open: true,
          tabId,
        });
      },
    }),
    analytics = useAnalytics(),
    result = t5r(state.openAction),
    [state2, setState] = React.useState(() => localStorage.getItem(Ixr)),
    value = state.ideName === `cursor` ? `Cursor` : state.ideName;
  return (
    <div
      className={classNames(
        state.isChatEntry ? `relative rounded-island` : ak,
        `no-drag flex shrink-0 items-center gap-px px-[7px]`,
        state.disabled && `pointer-events-none opacity-40`,
      )}
      style={{
        height: 40,
        marginTop: -2,
      }}
    >
      {state.ideName && state2 !== state.ideName && (
        <div className="@max-[900px]/titlebar:hidden mr-1 flex h-7 shrink-0 items-center overflow-hidden rounded-full border border-border text-xxs text-muted-foreground">
          <button
            type="button"
            title={intl.formatMessage(
              {
                id: `tabBar.addToIDE.tooltip`,
                defaultMessage: `Install the OpenCanvas extension in {ide}`,
              },
              {
                ide: value,
              },
            )}
            className={classNames(`flex h-full items-center pl-2.5 pr-1.5`, Y$)}
            {...handleAction(sa.AddToIDE)}
            onClickCapture={() => {
              analytics.capture(`add-to-ide-clicked`, {
                ideName: state.ideName,
              });
            }}
          >
            {intl.formatMessage(
              {
                id: `tabBar.addToIDE.label`,
                defaultMessage: `Add to {ide}`,
              },
              {
                ide: value,
              },
            )}
          </button>
          <button
            type="button"
            aria-label={intl.formatMessage(Z$.dismiss)}
            title={intl.formatMessage(Z$.dismiss)}
            className={classNames(`grid h-full w-6 place-items-center`, Y$)}
            onClick={() => {
              let ideName = state.ideName;
              analytics.capture(`add-to-ide-dismissed`, {
                ideName,
              });
              localStorage.setItem(Ixr, ideName);
              setState(ideName);
            }}
          >
            <XIcon className="size-3" />
          </button>
        </div>
      )}
      {state.isOffline && (
        <span
          title={intl.formatMessage(Z$.offlineTooltip)}
          className="@max-[700px]/titlebar:hidden mx-1 flex h-5 shrink-0 items-center rounded-full bg-orange-500 px-2.5 text-[11px] leading-none font-medium text-white"
        >
          {intl.formatMessage(Z$.offline)}
        </span>
      )}
      {!state.isSignedIn && (
        <TabTooltip
          label={intl.formatMessage(Z$.signIn)}
          className="border border-border px-3 text-xs"
          {...handleAction(sa.SignIn)}
        >
          {intl.formatMessage(Z$.signIn)}
        </TabTooltip>
      )}
      <TabBarButtons state={state} {...result(sa.Account, tabId)} />
      {state.share !== ca.Hidden && (
        <TabTooltip label={intl.formatMessage(Z$.share)} className="px-2.5" {...result(sa.Share, tabId)}>
          {state.share === ca.Uploading ? (
            <jsxRuntime.Fragment>
              <LoaderCircleIcon className="animate-spin" />
              <span className="text-xs tabular-nums">
                {intl.formatMessage(
                  {
                    id: `tabBar.uploading`,
                    defaultMessage: `Uploading {percent}`,
                  },
                  {
                    percent: (
                      <span className="inline-block w-[4ch] text-right">
                        {intl.formatNumber(state.shareProgress / 100, {
                          style: `percent`,
                        })}
                      </span>
                    ),
                  },
                )}
              </span>
            </jsxRuntime.Fragment>
          ) : (
            <jsxRuntime.Fragment>
              <ShareIcon />
              <span className="@max-[700px]/titlebar:hidden">
                {state.share === ca.Failed
                  ? intl.formatMessage(Z$.shareFailed)
                  : intl.formatMessage(Z$.share)}
              </span>
            </jsxRuntime.Fragment>
          )}
        </TabTooltip>
      )}
      <TabTooltip label={intl.formatMessage(Z$.goodies)} {...result(sa.Goodies, tabId)}>
        <GiftIcon />
      </TabTooltip>
      {!state.account && <TabBarMenu state={state} {...result(sa.Settings, tabId)} />}
      <TabTooltip
        label={intl.formatMessage(Z$.present)}
        shortcut={`${platform.cmdKey}↵`}
        {...handleAction(sa.Present)}
      >
        <PlayIcon />
      </TabTooltip>
      <TabTooltip
        label={intl.formatMessage(Z$.browserView)}
        {...result(sa.BrowserView, tabId)}
        {...(state.browserViewOpen
          ? {
              "data-open": ``,
            }
          : {})}
      >
        <GlobeIcon />
      </TabTooltip>
    </div>
  );
}

export { DesktopTabBar, GitHubBadge };
