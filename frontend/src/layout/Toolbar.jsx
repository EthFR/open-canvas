import { CanvasAgents } from "../chat/CanvasAgents.jsx";
import { useToolLayout } from "./tool-layout.js";
import {
  $I,
  $wn,
  A_t,
  Button,
  CheckIcon,
  ChevronDownIcon,
  CodeXmlIcon,
  ContextMenu,
  ContextMenuIcon,
  Ean,
  EllipsisIcon,
  FormattedMessage,
  GlobeIcon,
  IF,
  IH,
  IpcSingleton,
  MS,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRadioGroup,
  MenuRadioItem,
  MenuRoot,
  MenuTrigger,
  MessageCircleIcon,
  PaletteIcon,
  PenGlyph21,
  PenGlyph22,
  PenGlyph24,
  PenGlyph25,
  PenGlyph28,
  PenGlyph29,
  PenGlyph30,
  PenGlyph31,
  PenGlyph32,
  PenGlyph34,
  PenGlyph35,
  PenGlyph36,
  FilePlusIcon,
  PenGlyph37,
  PenGlyph38,
  PenGlyph43,
  PencilOffIcon,
  Qj,
  RadioIndicator,
  React,
  RectangleIcon,
  ScalingIcon,
  Tooltip,
  TriangleIcon,
  UserProfileMenu,
  XIcon,
  __t,
  appName,
  cC,
  classNames,
  d3,
  defineMessages,
  e3,
  h_t,
  j4,
  jsxRuntime,
  k_t,
  lC,
  lin,
  ok,
  platform,
  uVe,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function FigmaImportGuide() {
  let result = j4();
  Qj.info(
    result.formatMessage({
      id: `figmaImport.guide.title`,
      defaultMessage: `How to import from Figma`,
    }),
    {
      description: (
        <div className="space-y-2">
          <p>
            {result.formatMessage({
              id: `figmaImport.guide.copyPaste`,
              defaultMessage: `1) Copy/Paste: Copy any layer or frame in Figma and paste it onto the canvas in OpenCanvas. Images are not included.`,
            })}
          </p>
          <p>
            {result.formatMessage({
              id: `figmaImport.guide.figFile`,
              defaultMessage: `2) Import .fig file: For a full import including images, export a .fig file from Figma (File > Save local copy) and drag and drop it onto OpenCanvas.`,
            })}
          </p>
          <p>
            {result.formatMessage({
              id: `figmaImport.guide.note`,
              defaultMessage: `Note: Some advanced graphics features might not yet be supported. Multi-page .fig files are not supported yet (you can choose which page to import).`,
            })}
          </p>
        </div>
      ),
      duration: 8e3,
    },
  );
}

var aar = defineMessages({
  pen: {
    id: `tools.path.pen`,
    defaultMessage: `Pen`,
  },
  selectPoints: {
    id: `tools.path.selectPoints`,
    defaultMessage: `Select points`,
  },
  cut: {
    id: `tools.path.cut`,
    defaultMessage: `Cut`,
    description: `Tool that cuts a path at a point`,
  },
});
var oar = [
  {
    type: `pen`,
    label: aar.pen,
    shortcut: `P`,
    icon: PenGlyph21,
  },
  {
    type: `pen_move`,
    label: aar.selectPoints,
    shortcut: `V`,
    icon: PenGlyph24,
  },
  {
    type: `pen_cut`,
    label: aar.cut,
    shortcut: `X`,
    icon: PenGlyph22,
  },
];
function BrowserTool({ activeTool }) {
  let intl = useIntl(),
    sceneManager = useSceneManager();
  if (!(IH() instanceof MS)) return null;
  let result = intl.formatMessage({
    id: `tools.path.done`,
    defaultMessage: `Done`,
    description: `Finishes editing a path`,
  });
  return (
    <div
      role="toolbar"
      className="tools-panel absolute left-full top-0 ml-1.5 flex flex-col items-center gap-1 bg-island rounded-island island-shine p-1 shadow-island pointer-events-auto no-drag"
    >
      {oar.map((item) => {
        let icon = item.icon,
          result2 = intl.formatMessage(item.label);
        return (
          <Tooltip side="right" content={result2} shortcut={item.shortcut} key={item.type}>
            <Button
              variant={activeTool === item.type ? `outline` : `ghost`}
              size="icon"
              onClick={() => {
                sceneManager.setActiveTool(item.type, {
                  userInitiated: true,
                });
              }}
              aria-label={result2}
              className="w-7 h-7"
              tabIndex={-1}
            >
              {jsxRuntime.jsx(icon, {
                className: `w-4 h-4 text-zinc-800 dark:text-zinc-100`,
              })}
            </Button>
          </Tooltip>
        );
      })}
      <div className="h-px w-4 bg-border" />
      <Tooltip side="right" content={result} shortcut="↵">
        <Button
          variant="ghost"
          size="icon"
          onClick={() => {
            sceneManager.setActiveTool(sceneManager.defaultTool);
          }}
          aria-label={result}
          className="w-7 h-7"
          tabIndex={-1}
        >
          <XIcon className="w-4 h-4 text-zinc-800 dark:text-zinc-100" />
        </Button>
      </Tooltip>
    </div>
  );
}

var UJ = defineMessages({
  browser: {
    id: `tools.browser`,
    defaultMessage: `Browser`,
    description: `Tool that places a web browser on the canvas`,
  },
  moveTools: {
    id: `tools.moveTools`,
    defaultMessage: `Move Tools`,
  },
  move: {
    id: `tools.move`,
    defaultMessage: `Move`,
    description: `Tool that selects and moves layers`,
  },
  scale: {
    id: `tools.scale`,
    defaultMessage: `Scale`,
    description: `Tool that resizes layers proportionally`,
  },
  primitives: {
    id: `tools.primitives`,
    defaultMessage: `Primitives`,
    description: `Group of basic shape tools`,
  },
  rectangle: {
    id: `tools.rectangle`,
    defaultMessage: `Rectangle`,
  },
  ellipse: {
    id: `tools.ellipse`,
    defaultMessage: `Ellipse`,
  },
  polygon: {
    id: `tools.polygon`,
    defaultMessage: `Polygon`,
  },
  icon: {
    id: `tools.icon`,
    defaultMessage: `Icon`,
    description: `Tool that places an icon from an icon font`,
  },
  script: {
    id: `tools.script`,
    defaultMessage: `Script`,
    description: `Tool that places a layer generated by code`,
  },
  pen: {
    id: `tools.pen`,
    defaultMessage: `Pen`,
  },
  text: {
    id: `tools.text`,
    defaultMessage: `Text`,
  },
  frame: {
    id: `tools.frame`,
    defaultMessage: `Frame`,
  },
  stickyNote: {
    id: `tools.stickyNote`,
    defaultMessage: `Sticky Note`,
  },
  hand: {
    id: `tools.hand`,
    defaultMessage: `Hand`,
    description: `Tool that pans the canvas`,
  },
  comment: {
    id: `tools.comment`,
    defaultMessage: `Comment`,
    description: `Tool that adds a comment to the canvas`,
  },
});
var car = platform.isElectron
  ? [
      {
        kind: 0,
        tool: {
          type: `browser`,
          name: UJ.browser,
          icon: GlobeIcon,
          readonly: false,
          button: 0,
        },
      },
    ]
  : [];
var lar = [
  {
    kind: 1,
    name: UJ.moveTools,
    tools: [
      {
        type: `move`,
        name: UJ.move,
        icon: PenGlyph25,
        shortcut: `V`,
        readonly: true,
        button: 0,
      },
      {
        type: `scale`,
        name: UJ.scale,
        icon: ScalingIcon,
        shortcut: `K`,
        readonly: false,
        button: 0,
      },
    ],
    actions: [],
  },
  {
    kind: 1,
    name: UJ.primitives,
    tools: [
      {
        type: `rectangle`,
        name: UJ.rectangle,
        icon: RectangleIcon,
        shortcut: `R`,
        readonly: false,
        button: 0,
      },
      {
        type: `ellipse`,
        name: UJ.ellipse,
        icon: PenGlyph34,
        shortcut: `O`,
        readonly: false,
        button: 0,
      },
      {
        type: `polygon`,
        name: UJ.polygon,
        icon: TriangleIcon,
        readonly: false,
        button: 0,
      },
      {
        type: `script`,
        name: UJ.script,
        icon: CodeXmlIcon,
        readonly: false,
        button: 0,
      },
    ],
    actions: [0, 1],
  },
  {
    kind: 0,
    tool: {
      type: `icon`,
      name: UJ.icon,
      icon: PenGlyph36,
      readonly: false,
      button: 0,
    },
  },
  {
    kind: 0,
    tool: {
      type: `pen`,
      name: UJ.pen,
      icon: PenGlyph21,
      shortcut: `P`,
      readonly: false,
      button: 0,
    },
  },
  {
    kind: 0,
    tool: {
      type: `text`,
      name: UJ.text,
      icon: PenGlyph28,
      shortcut: `T`,
      readonly: false,
      button: 0,
    },
  },
  {
    kind: 0,
    tool: {
      type: `frame`,
      name: UJ.frame,
      icon: PenGlyph29,
      shortcut: `F`,
      readonly: false,
      button: 0,
    },
  },
  {
    kind: 0,
    tool: {
      type: `sticky_note`,
      name: UJ.stickyNote,
      icon: PenGlyph30,
      shortcut: `N`,
      readonly: false,
      button: 0,
    },
  },
  ...car,
  {
    kind: 0,
    tool: {
      type: `hand`,
      name: UJ.hand,
      icon: PenGlyph31,
      shortcut: `H`,
      readonly: true,
      button: 0,
    },
  },
  {
    kind: 0,
    tool: {
      type: `comment`,
      name: UJ.comment,
      icon: MessageCircleIcon,
      shortcut: `C`,
      readonly: true,
      button: 1,
    },
  },
];
var uar = `relative flex cursor-default select-none items-center gap-2 rounded-sm pl-1.5 pr-2 py-1.5 text-xs outline-none data-[highlighted]:bg-accent data-[highlighted]:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50 [&_svg]:pointer-events-none [&_svg]:shrink-0 [&_svg:not([class*='size-'])]:size-4 [&_svg:not([class*='text-'])]:text-muted-foreground`;
function ToolIcon({ tool, active }) {
  switch (tool.button) {
    case 0:
      return <ToolButton tool={tool} active={active} />;
    case 1:
      return <ToolItem tool={tool} active={active} />;
    default: {
      let button = tool.button;
      throw Error(`Unknown tool button kind: ${button}`);
    }
  }
}

export function ToolButton({
  tool, active, disabledReason, badgeCount, label, icon = tool?.icon,
  onAction, disabled = false, shortcut = tool?.shortcut,
}) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    title = label ?? intl.formatMessage(tool.name),
    unavailable = disabled || disabledReason != null;
  return (
    <Tooltip
      side="right"
      content={disabledReason ?? title}
      shortcut={unavailable ? void 0 : shortcut}
    >
      <Button
        variant={active ? `outline` : `ghost`}
        size="icon"
        onDoubleClick={tool?.type === `icon` ? () => {
          sceneManager.setActiveTool(sceneManager.defaultTool);
          sceneManager.eventEmitter.emit(`openSvgEditor`);
        } : undefined}
        onClick={() => {
          if (unavailable) return;
          if (onAction) onAction();
          else sceneManager.setActiveTool(tool.type, { userInitiated: true });
        }}
        aria-label={title}
        aria-disabled={unavailable}
        aria-pressed={active}
        className={classNames(
          `relative w-7 h-7`,
          unavailable && `opacity-50 hover:bg-transparent`,
        )}
        tabIndex={-1}
      >
        {jsxRuntime.jsx(icon, {
          className: `w-4 h-4 text-zinc-800 dark:text-zinc-100`,
        })}
        {badgeCount != null && badgeCount > 0 && (
          <span className="absolute -top-0.5 -right-0.5 min-w-3.5 rounded-full bg-zinc-900 px-1 text-[9px] font-semibold leading-3.5 text-white dark:bg-white dark:text-zinc-900">
            {badgeCount > 99 ? `99+` : badgeCount}
          </span>
        )}
      </Button>
    </Tooltip>
  );
}

function ToolItem({ tool, active }) {
  let result = Ean(),
    result2 = IF(result);
  if (result == null || result2 == null) return null;
  let value;
  value = result.backend.tracksUnread ? result2.unreadThreadKeys.length : result2.openThreads.length;
  return (
    <ToolButton
      tool={tool}
      active={active}
      disabledReason={lin(result2.shareStatus)}
      badgeCount={value}
    />
  );
}

function CurrentTool({ tool, layout }) {
  let sceneManager = useSceneManager(),
    icon = tool.icon;
  return (
    <MenuRadioItem
      data-member={tool.type}
      style={{ touchAction: "none", cursor: "grab" }}
      onPointerDownCapture={event => layout.start(event, tool.type)}
      className={uar}
      value={tool.type}
      closeOnClick
      onClick={() => {
        if (tool.pick) return tool.pick(tool.type);
        sceneManager.setActiveTool(tool.type, {
          userInitiated: true,
        });
      }}
    >
      <span className="-mr-1 flex size-3 items-center justify-center">
        <RadioIndicator className="flex">
          <CheckIcon className="size-3" />
        </RadioIndicator>
      </span>
      {jsxRuntime.jsx(icon, {
        className: `size-4`,
      })}
      {tool.label ?? <FormattedMessage {...tool.name} />}
      {tool.shortcut != null && (
        <span className="ml-auto pl-4 text-xxs tracking-widest text-muted-foreground">
          {tool.shortcut}
        </span>
      )}
    </MenuRadioItem>
  );
}

function CommandPaletteTrigger() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = intl.formatMessage(lC.label);
  return (
    <Tooltip side="right" content={result} shortcut={platform.isVSCode ? void 0 : $I(lC)}>
      <Button
        variant="ghost"
        size="icon"
        onClick={() => sceneManager.actions.run(lC)}
        aria-label={result}
        data-command-palette-trigger
        className="w-7 h-7"
        tabIndex={-1}
      >
        <EllipsisIcon className="w-4 h-4 text-zinc-800 dark:text-zinc-100" />
      </Button>
    </Tooltip>
  );
}

function ImportTool({ action }) {
  let sceneManager = useSceneManager();
  switch (action) {
    case 0:
      return (
        <MenuItem
          className={uar}
          onClick={() => {
            sceneManager.actions.run(A_t);
          }}
        >
          <span className="-mr-1 size-3" />
          <PenGlyph35 className="size-4" />
          <FormattedMessage id="tools.importImage" defaultMessage="Import Image or SVG…" />
        </MenuItem>
      );
    case 1:
      return (
        <MenuItem
          className={uar}
          onClick={() => {
            FigmaImportGuide();
          }}
        >
          <span className="-mr-1 size-3" />
          <PenGlyph43 className="size-4" />
          <FormattedMessage id="tools.importFigma" defaultMessage="Import Figma" />
        </MenuItem>
      );
    default:
      throw Error(`Unknown tool group action: ${action}`);
  }
}

export function ToolRail({ mode, entries, activeTool, isReadonly, hidden }) {
  const intl = useIntl();
  const all = new Map();
  const defaults = entries.map(entry => {
    const tools = entry.tools ?? [entry.tool];
    for (const tool of tools) all.set(tool.type, tool);
    return entry.tools
      ? { id: entry.id ?? entry.name.id, group: true, label: entry.label ?? intl.formatMessage(entry.name),
          tools: tools.map(tool => tool.type) }
      : { id: entry.tool.type, tools: [entry.tool.type] };
  });
  const layout = useToolLayout(mode, defaults, isReadonly || hidden);
  const last = React.useRef(new Map());
  return layout.slots.map(slot => {
    const group = slot.group && defaults.find(item => item.id === slot.id);
    const members = slot.tools.map(id => all.get(id)).filter(tool => !isReadonly || tool.readonly);
    const active = members.find(tool => tool.type === activeTool);
    if (active) last.current.set(slot.id, active.type);
    const current = active ?? members.find(tool => tool.type === last.current.get(slot.id)) ?? members[0];
    if (!current && isReadonly) return null;
    const actions = group && !isReadonly ? entries.find(entry => entry.name?.id === group.id)?.actions ?? [] : [];
    const expandable = group && (!isReadonly || members.length > 1);
    const face = current?.pick
      ? <ToolButton label={current.label} icon={current.icon} shortcut={current.shortcut}
          active={!!active} onAction={() => current.pick(current.type)} />
      : current && <ToolIcon tool={current} active={!!active} />;
    return (
      <div key={slot.id} data-rail={mode} data-slot={slot.id} data-group={slot.group || undefined}
        className="flex flex-col items-center">
        {current && <ContextMenu disabled={!!isReadonly} items={layout.actions(slot, current?.type)} finalFocus={false}>
          <div data-tool={current.type} style={{ touchAction: "none" }}
            onPointerDownCapture={e => layout.start(e, current.type)}>
            {face}
          </div>
        </ContextMenu>}
        {expandable && (
          <MenuRoot modal={false} open={layout.open === slot.id}
            onOpenChange={open => layout.setOpen(old => open ? slot.id : old === slot.id ? null : old)}>
            <Tooltip side="right" content={current ? group.label + (mode === "vector" ? " tools" : "") : group.label + " · Drag a tool here"}>
              <MenuTrigger render={
                <Button variant="ghost" size="icon" aria-label={group.label + (mode === "vector" ? " tools" : "")}
                  className={classNames("w-7 data-[popup-open]:bg-accent data-[popup-open]:text-accent-foreground",
                    current ? "h-3" : "h-7")} tabIndex={-1} />
              }>
                {current ? <ChevronDownIcon className="w-3 h-3 transform scale-75 text-zinc-800 dark:text-zinc-100" />
                  : <EllipsisIcon className="w-4 h-4" />}
              </MenuTrigger>
            </Tooltip>
            <MenuPortal>
              <MenuPositioner className="z-50 outline-none" side="right" align="start" sideOffset={10}>
                <MenuPopup data-tool-menu={mode} data-slot={slot.id}
                  className="bg-popover text-popover-foreground min-w-[8rem] origin-[var(--transform-origin)] rounded-md border p-1 shadow-lg outline-none transition-[scale,opacity] data-[starting-style]:scale-95 data-[starting-style]:opacity-0 data-[ending-style]:scale-95 data-[ending-style]:opacity-0"
                  finalFocus={false}>
                  <MenuRadioGroup value={current?.type ?? ""}>
                    {members.map(tool => <CurrentTool tool={tool} layout={layout} key={tool.type} />)}
                  </MenuRadioGroup>
                  {actions.map(action => <ImportTool key={action} action={action} />)}
                  {!current && <MenuItem className={uar} onClick={() => layout.reset()}>Reset toolbar</MenuItem>}
                </MenuPopup>
              </MenuPositioner>
            </MenuPortal>
          </MenuRoot>
        )}
      </div>
    );
  });
}

var Toolbar = ({
  isReadonly,
  editingSvg,
  setToolbarHost,
  onToggleDesignMode,
  sidebarButton,
  userMenu,
  connectedAgents,
  cursorMCPShouldHaveConnected,
}) => {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = $wn(),
    result2 = intl.formatMessage(cC.label);
  const panelRef = React.useRef(null);
  const setPanel = React.useCallback(element => {
    panelRef.current = element;
    setToolbarHost?.(element);
  }, [setToolbarHost]);
  const previousMode = React.useRef(editingSvg);
  React.useLayoutEffect(() => {
    if (previousMode.current === editingSvg) return;
    previousMode.current = editingSvg;
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    const animation = panelRef.current?.animate(
      [{ opacity: 0.5, transform: "translateY(4px)" }, { opacity: 1, transform: "translateY(0)" }],
      { duration: 160, easing: "ease-out" },
    );
    return () => animation?.cancel();
  }, [editingSvg]);
  function handleAction(arg1) {
    arg1.target instanceof Node && arg1.currentTarget.contains(arg1.target) && arg1.preventDefault();
  }
  function handleAction2() {
    let documentSearch = sceneManager.documentSearch;
    documentSearch.getOpenRequest() > 0 ? documentSearch.close() : sceneManager.actions.run(cC);
  }
  return (
    <div
      role="toolbar"
      className={`flex w-max flex-col items-start space-y-2 py-2 pl-2 pr-12 h-full overflow-y-auto [scrollbar-width:none] [&>div]:shrink-0 no-drag`}
      style={{
        paddingBlock: ok,
        justifyContent: `safe center`,
      }}
      onMouseDown={handleAction}
    >
      {sidebarButton && (
        <div
          className={classNames(
            `tools-panel relative flex flex-col space-y-1 bg-island rounded-island island-shine p-1 shadow-island pointer-events-auto`,
          )}
        >
          {sidebarButton}
        </div>
      )}
      <div
        ref={setPanel}
        className={classNames(
          `tools-panel relative flex flex-col gap-1 bg-island rounded-island island-shine p-1 shadow-island pointer-events-auto`,
        )}
      >
        <div style={{ display: editingSvg ? "none" : "contents" }}>
        <ToolRail mode="canvas" entries={lar.filter(entry => entry.tool?.button !== 1)} activeTool={result} isReadonly={isReadonly} hidden={editingSvg} />
        {lar.filter(entry => entry.tool?.button === 1).map(({tool}) => <ToolIcon key={tool.type} tool={tool} active={result === tool.type} />)}
        {!isReadonly && <ToolButton label="New vector" icon={FilePlusIcon}
          onAction={() => sceneManager.eventEmitter.emit("openSvgEditor")} />}
        <Tooltip
          side="right"
          content={intl.formatMessage({
            id: `tools.variables`,
            defaultMessage: `Variables`,
          })}
          key={`variables`}
        >
          <Button
            variant="ghost"
            size="icon"
            onClick={() => sceneManager.actions.run(k_t)}
            aria-label={intl.formatMessage({
              id: `tools.variables`,
              defaultMessage: `Variables`,
            })}
            className="w-7 h-7"
            tabIndex={-1}
          >
            <PenGlyph32 className="w-4 h-4 text-zinc-800 dark:text-zinc-100" />
          </Button>
        </Tooltip>
        {platform.isVSCode && (
          <Tooltip
            side="right"
            content={intl.formatMessage({
              id: `tools.goodies`,
              defaultMessage: `Goodies`,
              description: `Panel with ready-made styles and assets`,
            })}
            key={`style-picker`}
          >
            <Button
              variant="ghost"
              size="icon"
              onClick={() => sceneManager.actions.run(__t)}
              aria-label={intl.formatMessage({
                id: `tools.goodies`,
                defaultMessage: `Goodies`,
                description: `Panel with ready-made styles and assets`,
              })}
              className="w-7 h-7"
              tabIndex={-1}
            >
              <PaletteIcon className="w-4 h-4 text-zinc-800 dark:text-zinc-100" />
            </Button>
          </Tooltip>
        )}
        <Tooltip side="right" content={result2} shortcut={$I(cC)} key={`find-layers`}>
          <Button
            variant="ghost"
            size="icon"
            onClick={handleAction2}
            aria-label={result2}
            className="w-7 h-7"
            tabIndex={-1}
          >
            <ContextMenuIcon icon={cC.icon} className="w-4 h-4 text-zinc-800 dark:text-zinc-100" />
          </Button>
        </Tooltip>
        {!platform.isBrowser && !platform.isElectron && (
          <Tooltip
            side="right"
            content={intl.formatMessage({
              id: `tools.settings`,
              defaultMessage: `Settings`,
            })}
          >
            <Button
              variant="ghost"
              size="icon"
              aria-label={intl.formatMessage({
                id: `tools.settings`,
                defaultMessage: `Settings`,
              })}
              className="w-7 h-7"
              tabIndex={-1}
              onClick={() => sceneManager.actions.run(h_t)}
            >
              <PenGlyph37 className="w-4 h-4 text-zinc-800 dark:text-zinc-100" />
            </Button>
          </Tooltip>
        )}
        {platform.isVSCode && userMenu?.userEmail && (
          <UserProfileMenu {...userMenu} tooltipSide="right" />
        )}
        {platform.isVSCode ? (
          <Tooltip
            side="right"
            content={intl.formatMessage({
              id: `tools.toggleDesignMode`,
              defaultMessage: `Toggle Design Mode`,
            })}
            shortcut={[platform.cmdKey, platform.shiftKey, `\\`]}
            key={`toggle-design-mode`}
          >
            <Button
              variant="ghost"
              size="icon"
              onClick={() => {
                onToggleDesignMode?.();
              }}
              aria-label={intl.formatMessage({
                id: `tools.toggleDesignMode`,
                defaultMessage: `Toggle Design Mode`,
              })}
              className="w-7 h-7"
              tabIndex={-1}
            >
              <PenGlyph38 className="w-4 h-4 text-zinc-800 dark:text-zinc-100" />
            </Button>
          </Tooltip>
        ) : null}
        <BrowserTool activeTool={result} />
        </div>
      </div>
      <div
        className={classNames(
          `tools-panel relative flex flex-col gap-1 bg-island rounded-island island-shine p-1 shadow-island pointer-events-auto`,
        )}
      >
        {!editingSvg && <CanvasAgents />}
        <CommandPaletteTrigger />
      </div>
      {appName === `Cursor` && cursorMCPShouldHaveConnected && !connectedAgents.includes(`cursorIDE`) ? (
        <div
          className={classNames(
            `tools-panel relative flex flex-col space-y-1 bg-island rounded-island island-shine p-1 shadow-island pointer-events-auto z-100 pointer-events-auto no-drag`,
          )}
        >
          <Tooltip
            side="bottom"
            content={
              <jsxRuntime.Fragment>
                <div className="flex items-center gap-1.5">
                  <FormattedMessage
                    id="tools.mcpNotConnected"
                    defaultMessage="{productName} not connected"
                    values={{
                      productName: platform.productName,
                    }}
                  />
                </div>
                <div className="flex items-center gap-1.5">
                  <FormattedMessage
                    id="tools.mcpNotConnectedHint"
                    defaultMessage="Click, then turn the {productName} MCP server off and on again in settings"
                    values={{
                      productName: platform.productName,
                    }}
                  />
                </div>
              </jsxRuntime.Fragment>
            }
            key={`toggle-layer-list`}
          >
            <Button
              variant="ghost"
              size="default"
              onClick={async () => {
                let handleAction3 = () => {
                  Qj.warning(
                    intl.formatMessage({
                      id: `tools.mcpSettingsOpenFailed`,
                      defaultMessage: `Failed to open MCP settings`,
                    }),
                    {
                      id: `pencil-mcp-settings-failed-open`,
                      description: intl.formatMessage(
                        {
                          id: `tools.mcpSettingsOpenFailedDescription`,
                          defaultMessage: `Open the MCP settings for {appName} to troubleshoot and reconnect the {productName} MCP server.`,
                        },
                        {
                          appName,
                          productName: platform.productName,
                        },
                      ),
                      closeButton: true,
                      duration: 1e4,
                    },
                  );
                };
                try {
                  (await IpcSingleton.getIPC().request(`open-mcp-settings`)) || handleAction3();
                } catch {
                  handleAction3();
                }
              }}
              aria-label={intl.formatMessage(
                {
                  id: `tools.mcpNotConnected`,
                  defaultMessage: `{productName} not connected`,
                },
                {
                  productName: platform.productName,
                },
              )}
              className={classNames(
                `flex gap-2 z-100 no-drag`,
                platform.isVSCode ? `flex-col w-7 h-auto py-1.5!` : `flex-row w-auto h-7 px-1.5!`,
              )}
              tabIndex={-1}
            >
              <PencilOffIcon className="w-4 h-4 text-yellow-500" />
            </Button>
          </Tooltip>
        </div>
      ) : null}
    </div>
  );
};
function WJ(arg1) {
  if (arg1 === void 0) throw ReferenceError(`this hasn't been initialised - super() hasn't been called`);
  return arg1;
}

function bar(arg1, arg2) {
  arg1.prototype = Object.create(arg2.prototype);
  arg1.prototype.constructor = arg1;
  arg1.__proto__ = arg2;
}

var GJ = {
  autoSleep: 120,
  force3D: `auto`,
  nullTargetWarn: 1,
  units: {
    lineHeight: ``,
  },
};
var KJ = {
  duration: 0.5,
  overwrite: false,
  delay: 0,
};
var xar;
var qJ;
var JJ;
var YJ = 1e8;
var XJ = 1 / YJ;
var Sar = Math.PI * 2;
var Car = Sar / 4;
var war = 0;
var Tar = Math.sqrt;
var Ear = Math.cos;
var Dar = Math.sin;
var ZJ = function (arg1) {
  return typeof arg1 == `string`;
};
var QJ = function (arg1) {
  return typeof arg1 == `function`;
};
var $J = function (arg1) {
  return typeof arg1 == `number`;
};
var Oar = function (arg1) {
  return arg1 === void 0;
};
var eY = function (arg1) {
  return typeof arg1 == `object`;
};
var tY = function (arg1) {
  return arg1 !== false;
};
var kar = function () {
  return typeof window < `u`;
};
var nY = function (arg1) {
  return QJ(arg1) || ZJ(arg1);
};
var Aar = (typeof ArrayBuffer == `function` && ArrayBuffer.isView) || function () {};
var rY = Array.isArray;
var jar = /(?:-?\.?\d|\.)+/gi;
var Mar = /[-+=.]*\d+[.e\-+]*\d*[e\-+]*\d*/g;
var iY = /[-+=.]*\d+[.e-]*\d*[a-z%]*/g;
var Nar = /[-+=.]*\d+\.?\d*(?:e-|e\+)?\d*/gi;
var Par = /[+-]=-?[.\d]+/;
var Far = /[^,'"\[\]\s]+/gi;
var Iar = /^[+\-=e\s\d]*\d+[.\d]*([a-z]*|%)\s*$/i;
var aY;
var oY;
var Lar;
var Rar;
var sY = {};
var cY = {};
var zar;
var Bar = function (arg1) {
  return (cY = SY(arg1, sY)) && cX;
};
var Var = function (arg1, arg2) {
  return console.warn(`Invalid property`, arg1, `set to`, arg2, `Missing plugin? gsap.registerPlugin()`);
};
var lY = function (arg1, arg2) {
  return !arg2 && console.warn(arg1);
};
var Har = function (arg1, arg2) {
  return (arg1 && (sY[arg1] = arg2) && cY && (cY[arg1] = arg2)) || sY;
};
var uY = function () {
  return 0;
};
var Uar = {
  suppressEvents: true,
  isStart: true,
  kill: false,
};
var dY = {
  suppressEvents: true,
  kill: false,
};
var War = {
  suppressEvents: true,
};
var Gar = {};
var fY = [];
var Kar = {};
var qar;
var pY = {};
var Jar = {};
var Yar = 30;
var mY = [];
var Xar = ``;
var Zar = function (arg1) {
  var value = arg1[0],
    value2,
    value3;
  if ((eY(value) || QJ(value) || (arg1 = [arg1]), !(value2 = (value._gsap || {}).harness))) {
    for (value3 = mY.length; value3-- && !mY[value3].targetTest(value); );
    value2 = mY[value3];
  }
  for (value3 = arg1.length; value3--; )
    (arg1[value3] && (arg1[value3]._gsap || (arg1[value3]._gsap = new asr(arg1[value3], value2)))) ||
      arg1.splice(value3, 1);
  return arg1;
};
var hY = function (arg1) {
  return arg1._gsap || Zar(zY(arg1))[0]._gsap;
};
var Qar = function (arg1, arg2, arg3) {
  return (arg3 = arg1[arg2]) && QJ(arg3)
    ? arg1[arg2]()
    : (Oar(arg3) && arg1.getAttribute && arg1.getAttribute(arg2)) || arg3;
};
var gY = function (arg1, arg2) {
  return (arg1 = arg1.split(`,`)).forEach(arg2) || arg1;
};
var _Y = function (arg1) {
  return Math.round(arg1 * 1e5) / 1e5 || 0;
};
var vY = function (arg1) {
  return Math.round(arg1 * 1e7) / 1e7 || 0;
};
var yY = function (arg1, arg2) {
  var result = arg2.charAt(0),
    result2 = parseFloat(arg2.substr(2));
  arg1 = parseFloat(arg1);
  return result === `+`
    ? arg1 + result2
    : result === `-`
      ? arg1 - result2
      : result === `*`
        ? arg1 * result2
        : arg1 / result2;
};
var $ar = function (arg1, arg2) {
  for (var value = arg2.length, number = 0; arg1.indexOf(arg2[number]) < 0 && ++number < value; );
  return number < value;
};
var bY = function () {
  var value = fY.length,
    result = fY.slice(0),
    value2,
    value3;
  for (Kar = {}, fY.length = 0, value2 = 0; value2 < value; value2++)
    ((value3 = result[value2]),
      value3 && value3._lazy && (value3.render(value3._lazy[0], value3._lazy[1], true)._lazy = 0));
};
var eor = function (arg1) {
  return !!(arg1._initted || arg1._startAt || arg1.add);
};
var tor = function (arg1, arg2, arg3, arg4) {
  fY.length && !qJ && bY();
  arg1.render(arg2, arg3, arg4 || !!(qJ && arg2 < 0 && eor(arg1)));
  fY.length && !qJ && bY();
};
var nor = function (arg1) {
  var result = parseFloat(arg1);
  return (result || result === 0) && (arg1 + ``).match(Far).length < 2
    ? result
    : ZJ(arg1)
      ? arg1.trim()
      : arg1;
};
var ror = function (arg1) {
  return arg1;
};
var xY = function (arg1, arg2) {
  for (var value in arg2) value in arg1 || (arg1[value] = arg2[value]);
  return arg1;
};
var ior = function (arg1) {
  return function (arg12, arg2) {
    for (var value in arg2)
      value in arg12 ||
        (value === `duration` && arg1) ||
        value === `ease` ||
        (arg12[value] = arg2[value]);
  };
};
var SY = function (arg1, arg2) {
  for (var value in arg2) arg1[value] = arg2[value];
  return arg1;
};
var aor = function value(arg1, arg2) {
  for (var value2 in arg2)
    value2 !== `__proto__` &&
      value2 !== `constructor` &&
      value2 !== `prototype` &&
      (arg1[value2] = eY(arg2[value2])
        ? value(arg1[value2] || (arg1[value2] = {}), arg2[value2])
        : arg2[value2]);
  return arg1;
};
var CY = function (arg1, arg2) {
  var options = {},
    value;
  for (value in arg1) value in arg2 || (options[value] = arg1[value]);
  return options;
};
var wY = function (arg1) {
  var value = arg1.parent || aY,
    value2 = arg1.keyframes ? ior(rY(arg1.keyframes)) : xY;
  if (tY(arg1.inherit))
    for (; value; ) (value2(arg1, value.vars.defaults), (value = value.parent || value._dp));
  return arg1;
};
var oor = function (arg1, arg2) {
  for (
    var value = arg1.length, value2 = value === arg2.length;
    value2 && value-- && arg1[value] === arg2[value];

  );
  return value < 0;
};
var sor = function (arg1, arg2, arg3, arg4, arg5) {
  arg3 === void 0 && (arg3 = `_first`);
  arg4 === void 0 && (arg4 = `_last`);
  var value = arg1[arg4],
    value2;
  if (arg5) for (value2 = arg2[arg5]; value && value[arg5] > value2; ) value = value._prev;
  value
    ? ((arg2._next = value._next), (value._next = arg2))
    : ((arg2._next = arg1[arg3]), (arg1[arg3] = arg2));
  arg2._next ? (arg2._next._prev = arg2) : (arg1[arg4] = arg2);
  arg2._prev = value;
  arg2.parent = arg2._dp = arg1;
  return arg2;
};
var TY = function (arg1, arg2, arg3, arg4) {
  arg3 === void 0 && (arg3 = `_first`);
  arg4 === void 0 && (arg4 = `_last`);
  var _prev = arg2._prev,
    _next = arg2._next;
  _prev ? (_prev._next = _next) : arg1[arg3] === arg2 && (arg1[arg3] = _next);
  _next ? (_next._prev = _prev) : arg1[arg4] === arg2 && (arg1[arg4] = _prev);
  arg2._next = arg2._prev = arg2.parent = null;
};
var EY = function (arg1, arg2) {
  arg1.parent &&
    (!arg2 || arg1.parent.autoRemoveChildren) &&
    arg1.parent.remove &&
    arg1.parent.remove(arg1);
  arg1._act = 0;
};
var DY = function (arg1, arg2) {
  if (arg1 && (!arg2 || arg2._end > arg1._dur || arg2._start < 0))
    for (var value = arg1; value; ) ((value._dirty = 1), (value = value.parent));
  return arg1;
};
var cor = function (arg1) {
  for (var parent = arg1.parent; parent && parent.parent; )
    ((parent._dirty = 1), parent.totalDuration(), (parent = parent.parent));
  return arg1;
};
var lor = function (arg1, arg2, arg3, arg4) {
  return (
    arg1._startAt &&
    (qJ
      ? arg1._startAt.revert(dY)
      : (arg1.vars.immediateRender && !arg1.vars.autoRevert) || arg1._startAt.render(arg2, true, arg4))
  );
};
var uor = function value(arg1) {
  return !arg1 || (arg1._ts && value(arg1.parent));
};
var dor = function (arg1) {
  return arg1._repeat ? OY(arg1._tTime, (arg1 = arg1.duration() + arg1._rDelay)) * arg1 : 0;
};
var OY = function (arg1, arg2) {
  var result = Math.floor((arg1 = vY(arg1 / arg2)));
  return arg1 && result === arg1 ? result - 1 : result;
};
var kY = function (arg1, arg2) {
  return (
    (arg1 - arg2._start) * arg2._ts +
    (arg2._ts >= 0 ? 0 : arg2._dirty ? arg2.totalDuration() : arg2._tDur)
  );
};
var AY = function (arg1) {
  return (arg1._end = vY(arg1._start + (arg1._tDur / Math.abs(arg1._ts || arg1._rts || XJ) || 0)));
};
var jY = function (arg1, arg2) {
  var _dp = arg1._dp;
  _dp &&
    _dp.smoothChildTiming &&
    arg1._ts &&
    ((arg1._start = vY(
      _dp._time -
        (arg1._ts > 0
          ? arg2 / arg1._ts
          : ((arg1._dirty ? arg1.totalDuration() : arg1._tDur) - arg2) / -arg1._ts),
    )),
    AY(arg1),
    _dp._dirty || DY(_dp, arg1));
  return arg1;
};
var por = function (arg1, arg2) {
  var value;
  if (
    ((arg2._time ||
      (!arg2._dur && arg2._initted) ||
      (arg2._start < arg1._time && (arg2._dur || !arg2.add))) &&
      ((value = kY(arg1.rawTime(), arg2)),
      (!arg2._dur || LY(0, arg2.totalDuration(), value) - arg2._tTime > XJ) && arg2.render(value, true)),
    DY(arg1, arg2)._dp && arg1._initted && arg1._time >= arg1._dur && arg1._ts)
  ) {
    if (arg1._dur < arg1.duration())
      for (value = arg1; value._dp; )
        (value.rawTime() >= 0 && value.totalTime(value._tTime), (value = value._dp));
    arg1._zTime = -XJ;
  }
};
var MY = function (arg1, arg2, arg3, arg4) {
  arg2.parent && EY(arg2);
  arg2._start = vY(
    ($J(arg3) ? arg3 : arg3 || arg1 !== aY ? PY(arg1, arg3, arg2) : arg1._time) + arg2._delay,
  );
  arg2._end = vY(arg2._start + (arg2.totalDuration() / Math.abs(arg2.timeScale()) || 0));
  sor(arg1, arg2, `_first`, `_last`, arg1._sort ? `_start` : 0);
  _or(arg2) || (arg1._recent = arg2);
  arg4 || por(arg1, arg2);
  arg1._ts < 0 && jY(arg1, arg1._tTime);
  return arg1;
};
var mor = function (arg1, arg2) {
  return (sY.ScrollTrigger || Var(`scrollTrigger`, arg2)) && sY.ScrollTrigger.create(arg2, arg1);
};
var hor = function (arg1, arg2, arg3, arg4, arg5) {
  if ((dsr(arg1, arg2, arg5), !arg1._initted)) return 1;
  if (
    !arg3 &&
    arg1._pt &&
    !qJ &&
    ((arg1._dur && arg1.vars.lazy !== false) || (!arg1._dur && arg1.vars.lazy)) &&
    qar !== JY.frame
  )
    return (fY.push(arg1), (arg1._lazy = [arg5, arg4]), 1);
};
var gor = function value(arg1) {
  var parent = arg1.parent;
  return (
    parent && parent._ts && parent._initted && !parent._lock && (parent.rawTime() < 0 || value(parent))
  );
};
var _or = function (arg1) {
  var data = arg1.data;
  return data === `isFromStart` || data === `isStart`;
};
var vor = function (arg1, arg2, arg3, arg4) {
  var ratio = arg1.ratio,
    value =
      arg2 < 0 ||
      (!arg2 &&
        ((!arg1._start && gor(arg1) && (arg1._initted || !_or(arg1))) ||
          ((arg1._ts < 0 || arg1._dp._ts < 0) && !_or(arg1))))
        ? 0
        : 1,
    _rDelay = arg1._rDelay,
    number = 0,
    value2,
    value3,
    value4;
  if (
    (_rDelay &&
      arg1._repeat &&
      ((number = LY(0, arg1._tDur, arg2)),
      (value3 = OY(number, _rDelay)),
      arg1._yoyo && value3 & 1 && (value = 1 - value),
      value3 !== OY(arg1._tTime, _rDelay) &&
        ((ratio = 1 - value), arg1.vars.repeatRefresh && arg1._initted && arg1.invalidate())),
    value !== ratio || qJ || arg4 || arg1._zTime === XJ || (!arg2 && arg1._zTime))
  ) {
    if (!arg1._initted && hor(arg1, arg2, arg4, arg3, number)) return;
    for (
      value4 = arg1._zTime,
        arg1._zTime = arg2 || (arg3 ? XJ : 0),
        arg3 ||= arg2 && !value4,
        arg1.ratio = value,
        arg1._from && (value = 1 - value),
        arg1._time = 0,
        arg1._tTime = number,
        value2 = arg1._pt;
      value2;

    )
      (value2.r(value, value2.d), (value2 = value2._next));
    arg2 < 0 && lor(arg1, arg2, arg3, true);
    arg1._onUpdate && !arg3 && VY(arg1, `onUpdate`);
    number && arg1._repeat && !arg3 && arg1.parent && VY(arg1, `onRepeat`);
    (arg2 >= arg1._tDur || arg2 < 0) &&
      arg1.ratio === value &&
      (value && EY(arg1, 1),
      !arg3 &&
        !qJ &&
        (VY(arg1, value ? `onComplete` : `onReverseComplete`, true), arg1._prom && arg1._prom()));
  } else arg1._zTime ||= arg2;
};
var yor = function (arg1, arg2, arg3) {
  var value;
  if (arg3 > arg2)
    for (value = arg1._first; value && value._start <= arg3; ) {
      if (value.data === `isPause` && value._start > arg2) return value;
      value = value._next;
    }
  else
    for (value = arg1._last; value && value._start >= arg3; ) {
      if (value.data === `isPause` && value._start < arg2) return value;
      value = value._prev;
    }
};
var NY = function (arg1, arg2, arg3, arg4) {
  var _repeat = arg1._repeat,
    value = vY(arg2) || 0,
    value2 = arg1._tTime / arg1._tDur;
  value2 && !arg4 && (arg1._time *= value / arg1._dur);
  arg1._dur = value;
  arg1._tDur = _repeat
    ? _repeat < 0
      ? 1e10
      : vY(value * (_repeat + 1) + arg1._rDelay * _repeat)
    : value;
  value2 > 0 && !arg4 && jY(arg1, (arg1._tTime = arg1._tDur * value2));
  arg1.parent && AY(arg1);
  arg3 || DY(arg1.parent, arg1);
  return arg1;
};
var bor = function (arg1) {
  return arg1 instanceof eX ? DY(arg1) : NY(arg1, arg1._dur);
};
var xor = {
  _start: 0,
  endTime: uY,
  totalDuration: uY,
};
var PY = function value(arg1, arg2, arg3) {
  var labels = arg1.labels,
    value2 = arg1._recent || xor,
    value3 = arg1.duration() >= YJ ? value2.endTime(false) : arg1._dur,
    value4,
    value5,
    value6;
  return ZJ(arg2) && (isNaN(arg2) || arg2 in labels)
    ? ((value5 = arg2.charAt(0)),
      (value6 = arg2.substr(-1) === `%`),
      (value4 = arg2.indexOf(`=`)),
      value5 === `<` || value5 === `>`
        ? (value4 >= 0 && (arg2 = arg2.replace(/=/, ``)),
          (value5 === `<` ? value2._start : value2.endTime(value2._repeat >= 0)) +
            (parseFloat(arg2.substr(1)) || 0) *
              (value6 ? (value4 < 0 ? value2 : arg3).totalDuration() / 100 : 1))
        : value4 < 0
          ? (arg2 in labels || (labels[arg2] = value3), labels[arg2])
          : ((value5 = parseFloat(arg2.charAt(value4 - 1) + arg2.substr(value4 + 1))),
            value6 && arg3 && (value5 = (value5 / 100) * (rY(arg3) ? arg3[0] : arg3).totalDuration()),
            value4 > 1 ? value(arg1, arg2.substr(0, value4 - 1), arg3) + value5 : value3 + value5))
    : arg2 == null
      ? value3
      : +arg2;
};
var FY = function (arg1, arg2, arg3) {
  var result = $J(arg2[1]),
    value = (result ? 2 : 1) + (arg1 < 2 ? 0 : 1),
    value2 = arg2[value],
    value3,
    value4;
  if ((result && (value2.duration = arg2[1]), (value2.parent = arg3), arg1)) {
    for (value3 = value2, value4 = arg3; value4 && !(`immediateRender` in value3); )
      ((value3 = value4.vars.defaults || {}), (value4 = tY(value4.vars.inherit) && value4.parent));
    value2.immediateRender = tY(value3.immediateRender);
    arg1 < 2 ? (value2.runBackwards = 1) : (value2.startAt = arg2[value - 1]);
  }
  return new rX(arg2[0], value2, arg2[value + 1]);
};
var IY = function (arg1, arg2) {
  return arg1 || arg1 === 0 ? arg2(arg1) : arg2;
};
var LY = function (arg1, arg2, arg3) {
  return arg3 < arg1 ? arg1 : arg3 > arg2 ? arg2 : arg3;
};
var RY = function (arg1, arg2) {
  return !ZJ(arg1) || !(arg2 = Iar.exec(arg1)) ? `` : arg2[1];
};
var Sor = function (arg1, arg2, arg3) {
  return IY(arg3, function (arg12) {
    return LY(arg1, arg2, arg12);
  });
};
var Cor = [].slice;
var wor = function (arg1, arg2) {
  return (
    arg1 &&
    eY(arg1) &&
    `length` in arg1 &&
    ((!arg2 && !arg1.length) || (arg1.length - 1 in arg1 && eY(arg1[0]))) &&
    !arg1.nodeType &&
    arg1 !== oY
  );
};
var Tor = function (arg1, arg2, arg3) {
  arg3 === void 0 && (arg3 = []);
  return (
    arg1.forEach(function (item) {
      var value;
      return (ZJ(item) && !arg2) || wor(item, 1)
        ? (value = arg3).push.apply(value, zY(item))
        : arg3.push(item);
    }) || arg3
  );
};
var zY = function (arg1, arg2, arg3) {
  return JJ && !arg2 && JJ.selector
    ? JJ.selector(arg1)
    : ZJ(arg1) && !arg3 && (Lar || !YY())
      ? Cor.call((arg2 || Rar).querySelectorAll(arg1), 0)
      : rY(arg1)
        ? Tor(arg1, arg3)
        : wor(arg1)
          ? Cor.call(arg1, 0)
          : arg1
            ? [arg1]
            : [];
};
var Eor = function (arg1) {
  arg1 = zY(arg1)[0] || lY(`Invalid scope`) || {};
  return function (arg12) {
    var value = arg1.current || arg1.nativeElement || arg1;
    return zY(
      arg12,
      value.querySelectorAll
        ? value
        : value === arg1
          ? lY(`Invalid scope`) || Rar.createElement(`div`)
          : arg1,
    );
  };
};
var Dor = function (arg1) {
  return arg1.sort(function () {
    return 0.5 - Math.random();
  });
};
var Oor = function (arg1) {
  if (QJ(arg1)) return arg1;
  var value = eY(arg1)
      ? arg1
      : {
          each: arg1,
        },
    result = ZY(value.ease),
    value2 = value.from || 0,
    value3 = parseFloat(value.base) || 0,
    options = {},
    value4 = value2 > 0 && value2 < 1,
    value5 = isNaN(value2) || value4,
    axis = value.axis,
    value6 = value2,
    value7 = value2;
  ZJ(value2)
    ? (value6 = value7 =
        {
          center: 0.5,
          edges: 0.5,
          end: 1,
        }[value2] || 0)
    : !value4 && value5 && ((value6 = value2[0]), (value7 = value2[1]));
  return function (arg12, arg2, arg3) {
    var value8 = (arg3 || value).length,
      value9 = options[value8],
      value10,
      value11,
      value12,
      value13,
      value14,
      value15,
      value16,
      value17,
      value18;
    if (!value9) {
      if (((value18 = value.grid === `auto` ? 0 : (value.grid || [1, YJ])[1]), !value18)) {
        for (
          value16 = -YJ;
          value16 < (value16 = arg3[value18++].getBoundingClientRect().left) && value18 < value8;

        );
        value18 < value8 && value18--;
      }
      for (
        value9 = options[value8] = [],
          value10 = value5 ? Math.min(value18, value8) * value6 - 0.5 : value2 % value18,
          value11 =
            value18 === YJ ? 0 : value5 ? (value8 * value7) / value18 - 0.5 : (value2 / value18) | 0,
          value16 = 0,
          value17 = YJ,
          value15 = 0;
        value15 < value8;
        value15++
      )
        ((value12 = (value15 % value18) - value10),
          (value13 = value11 - ((value15 / value18) | 0)),
          (value9[value15] = value14 =
            axis
              ? Math.abs(axis === `y` ? value13 : value12)
              : Tar(value12 * value12 + value13 * value13)),
          value14 > value16 && (value16 = value14),
          value14 < value17 && (value17 = value14));
      value2 === `random` && Dor(value9);
      value9.max = value16 - value17;
      value9.min = value17;
      value9.v = value8 =
        (parseFloat(value.amount) ||
          parseFloat(value.each) *
            (value18 > value8
              ? value8 - 1
              : axis
                ? axis === `y`
                  ? value8 / value18
                  : value18
                : Math.max(value18, value8 / value18)) ||
          0) * (value2 === `edges` ? -1 : 1);
      value9.b = value8 < 0 ? value3 - value8 : value3;
      value9.u = RY(value.amount || value.each) || 0;
      result = result && value8 < 0 ? esr(result) : result;
    }
    value8 = (value9[arg12] - value9.min) / value9.max || 0;
    return vY(value9.b + (result ? result(value8) : value8) * value9.v) + value9.u;
  };
};
var kor = function (arg1) {
  var value = 10 ** ((arg1 + ``).split(`.`)[1] || ``).length;
  return function (arg12) {
    var result = vY(Math.round(parseFloat(arg12) / arg1) * arg1 * value);
    return (result - (result % 1)) / value + ($J(arg12) ? 0 : RY(arg12));
  };
};
var Aor = function (arg1, arg2) {
  var result = rY(arg1),
    value,
    value2;
  !result &&
    eY(arg1) &&
    ((value = result = arg1.radius || YJ),
    arg1.values
      ? ((arg1 = zY(arg1.values)), (value2 = !$J(arg1[0])) && (value *= value))
      : (arg1 = kor(arg1.increment)));
  return IY(
    arg2,
    result
      ? QJ(arg1)
        ? function (arg12) {
            value2 = arg1(arg12);
            return Math.abs(value2 - arg12) <= value ? value2 : arg12;
          }
        : function (arg12) {
            for (
              var result2 = parseFloat(value2 ? arg12.x : arg12),
                result3 = parseFloat(value2 ? arg12.y : 0),
                value3 = YJ,
                number = 0,
                value4 = arg1.length,
                value5,
                value6;
              value4--;

            )
              (value2
                ? ((value5 = arg1[value4].x - result2),
                  (value6 = arg1[value4].y - result3),
                  (value5 = value5 * value5 + value6 * value6))
                : (value5 = Math.abs(arg1[value4] - result2)),
                value5 < value3 && ((value3 = value5), (number = value4)));
            number = !value || value3 <= value ? arg1[number] : arg12;
            return value2 || number === arg12 || $J(arg12) ? number : number + RY(arg12);
          }
      : kor(arg1),
  );
};
var jor = function (arg1, arg2, arg3, arg4) {
  return IY(rY(arg1) ? !arg2 : arg3 === true ? !!(arg3 = 0) : !arg4, function () {
    return rY(arg1)
      ? arg1[~~(Math.random() * arg1.length)]
      : (arg3 ||= 1e-5) &&
          (arg4 = arg3 < 1 ? 10 ** ((arg3 + ``).length - 2) : 1) &&
          Math.floor(
            Math.round((arg1 - arg3 / 2 + Math.random() * (arg2 - arg1 + arg3 * 0.99)) / arg3) *
              arg3 *
              arg4,
          ) / arg4;
  });
};
var Mor = function () {
  var items = [...arguments];
  return function (arg1) {
    return items.reduce(function (total, item) {
      return item(total);
    }, arg1);
  };
};
var Nor = function (arg1, arg2) {
  return function (arg12) {
    return arg1(parseFloat(arg12)) + (arg2 || RY(arg12));
  };
};
var Por = function (arg1, arg2, arg3) {
  return Ror(arg1, arg2, 0, 1, arg3);
};
var For = function (arg1, arg2, arg3) {
  return IY(arg3, function (arg12) {
    return arg1[~~arg2(arg12)];
  });
};
var Ior = function value(arg1, arg2, arg3) {
  var value2 = arg2 - arg1;
  return rY(arg1)
    ? For(arg1, value(0, arg1.length), arg2)
    : IY(arg3, function (arg12) {
        return ((value2 + ((arg12 - arg1) % value2)) % value2) + arg1;
      });
};
var Lor = function value(arg1, arg2, arg3) {
  var value2 = arg2 - arg1,
    value3 = value2 * 2;
  return rY(arg1)
    ? For(arg1, value(0, arg1.length - 1), arg2)
    : IY(arg3, function (arg12) {
        arg12 = (value3 + ((arg12 - arg1) % value3)) % value3 || 0;
        return arg1 + (arg12 > value2 ? value3 - arg12 : arg12);
      });
};
var BY = function (arg1) {
  for (
    var number = 0, text = ``, value, value2, value3, value4;
    ~(value = arg1.indexOf(`random(`, number));

  )
    ((value3 = arg1.indexOf(`)`, value)),
      (value4 = arg1.charAt(value + 7) === `[`),
      (value2 = arg1.substr(value + 7, value3 - value - 7).match(value4 ? Far : jar)),
      (text +=
        arg1.substr(number, value - number) +
        jor(value4 ? value2 : +value2[0], value4 ? 0 : +value2[1], +value2[2] || 1e-5)),
      (number = value3 + 1));
  return text + arg1.substr(number, arg1.length - number);
};
var Ror = function (arg1, arg2, arg3, arg4, arg5) {
  var value = arg2 - arg1,
    value2 = arg4 - arg3;
  return IY(arg5, function (arg12) {
    return arg3 + (((arg12 - arg1) / value) * value2 || 0);
  });
};
var zor = function value(arg1, arg2, arg3, arg4) {
  var value2 = isNaN(arg1 + arg2)
    ? 0
    : function (arg12) {
        return (1 - arg12) * arg1 + arg12 * arg2;
      };
  if (!value2) {
    var result = ZJ(arg1),
      options = {},
      value3,
      value4,
      value5,
      value6,
      value7;
    if ((arg3 === true && (arg4 = 1) && (arg3 = null), result))
      ((arg1 = {
        p: arg1,
      }),
        (arg2 = {
          p: arg2,
        }));
    else if (rY(arg1) && !rY(arg2)) {
      for (value5 = [], value6 = arg1.length, value7 = value6 - 2, value4 = 1; value4 < value6; value4++)
        value5.push(value(arg1[value4 - 1], arg1[value4]));
      value6--;
      value2 = function (arg12) {
        arg12 *= value6;
        var result2 = Math.min(value7, ~~arg12);
        return value5[result2](arg12 - result2);
      };
      arg3 = arg2;
    } else arg4 || (arg1 = SY(rY(arg1) ? [] : {}, arg1));
    if (!value5) {
      for (value3 in arg2) ssr.call(options, arg1, value3, `get`, arg2[value3]);
      value2 = function (arg12) {
        return Tsr(arg12, options) || (result ? arg1.p : arg1);
      };
    }
  }
  return IY(arg3, value2);
};
var Bor = function (arg1, arg2, arg3) {
  var labels = arg1.labels,
    value = YJ,
    value2,
    value3,
    value4;
  for (value2 in labels)
    ((value3 = labels[value2] - arg2),
      value3 < 0 == !!arg3 &&
        value3 &&
        value > (value3 = Math.abs(value3)) &&
        ((value4 = value2), (value = value3)));
  return value4;
};
var VY = function (arg1, arg2, arg3) {
  var vars = arg1.vars,
    value = vars[arg2],
    value2 = JJ,
    _ctx = arg1._ctx,
    value3,
    value4,
    value5;
  if (value)
    return (
      (value3 = vars[arg2 + `Params`]),
      (value4 = vars.callbackScope || arg1),
      arg3 && fY.length && bY(),
      _ctx && (JJ = _ctx),
      (value5 = value3 ? value.apply(value4, value3) : value.call(value4)),
      (JJ = value2),
      value5
    );
};
var HY = function (arg1) {
  EY(arg1);
  arg1.scrollTrigger && arg1.scrollTrigger.kill(!!qJ);
  arg1.progress() < 1 && VY(arg1, `onInterrupt`);
  return arg1;
};
var UY;
var Vor = [];
var Hor = function (arg1) {
  if (arg1) {
    if (((arg1 = (!arg1.name && arg1.default) || arg1), kar() || arg1.headless)) {
      var name = arg1.name,
        result = QJ(arg1),
        value =
          name && !result && arg1.init
            ? function () {
                this._props = [];
              }
            : arg1,
        options = {
          init: uY,
          render: Tsr,
          add: ssr,
          kill: Dsr,
          modifier: Esr,
          rawVars: 0,
        },
        options2 = {
          targetTest: 0,
          get: 0,
          getSetter: xsr,
          aliases: {},
          register: 0,
        };
      if ((YY(), arg1 !== value)) {
        if (pY[name]) return;
        xY(value, xY(CY(arg1, options), options2));
        SY(value.prototype, SY(options, CY(arg1, options2)));
        pY[(value.prop = name)] = value;
        arg1.targetTest && (mY.push(value), (Gar[name] = 1));
        name = (name === `css` ? `CSS` : name.charAt(0).toUpperCase() + name.substr(1)) + `Plugin`;
      }
      Har(name, value);
      arg1.register && arg1.register(cX, value, iX);
    } else Vor.push(arg1);
  }
};
var WY = 255;
var GY = {
  aqua: [0, WY, WY],
  lime: [0, WY, 0],
  silver: [192, 192, 192],
  black: [0, 0, 0],
  maroon: [128, 0, 0],
  teal: [0, 128, 128],
  blue: [0, 0, WY],
  navy: [0, 0, 128],
  white: [WY, WY, WY],
  olive: [128, 128, 0],
  yellow: [WY, WY, 0],
  orange: [WY, 165, 0],
  gray: [128, 128, 128],
  purple: [128, 0, 128],
  green: [0, 128, 0],
  red: [WY, 0, 0],
  pink: [WY, 192, 203],
  cyan: [0, WY, WY],
  transparent: [WY, WY, WY, 0],
};
var Uor = function (arg1, arg2, arg3) {
  arg1 += arg1 < 0 ? 1 : arg1 > 1 ? -1 : 0;
  return (
    ((arg1 * 6 < 1
      ? arg2 + (arg3 - arg2) * arg1 * 6
      : arg1 < 0.5
        ? arg3
        : arg1 * 3 < 2
          ? arg2 + (arg3 - arg2) * (2 / 3 - arg1) * 6
          : arg2) *
      WY +
      0.5) |
    0
  );
};
var Wor = function (arg1, arg2, arg3) {
  var value = arg1 ? ($J(arg1) ? [arg1 >> 16, (arg1 >> 8) & WY, arg1 & WY] : 0) : GY.black,
    value2,
    value3,
    value4,
    value5,
    value6,
    value7,
    value8,
    value9,
    value10,
    value11;
  if (!value) {
    if ((arg1.substr(-1) === `,` && (arg1 = arg1.substr(0, arg1.length - 1)), GY[arg1]))
      value = GY[arg1];
    else if (arg1.charAt(0) === `#`) {
      if (
        (arg1.length < 6 &&
          ((value2 = arg1.charAt(1)),
          (value3 = arg1.charAt(2)),
          (value4 = arg1.charAt(3)),
          (arg1 =
            `#` +
            value2 +
            value2 +
            value3 +
            value3 +
            value4 +
            value4 +
            (arg1.length === 5 ? arg1.charAt(4) + arg1.charAt(4) : ``))),
        arg1.length === 9)
      )
        return (
          (value = parseInt(arg1.substr(1, 6), 16)),
          [value >> 16, (value >> 8) & WY, value & WY, parseInt(arg1.substr(7), 16) / 255]
        );
      arg1 = parseInt(arg1.substr(1), 16);
      value = [arg1 >> 16, (arg1 >> 8) & WY, arg1 & WY];
    } else if (arg1.substr(0, 3) === `hsl`) {
      if (((value = value11 = arg1.match(jar)), !arg2))
        ((value5 = (value[0] % 360) / 360),
          (value6 = value[1] / 100),
          (value7 = value[2] / 100),
          (value3 = value7 <= 0.5 ? value7 * (value6 + 1) : value7 + value6 - value7 * value6),
          (value2 = value7 * 2 - value3),
          value.length > 3 && (value[3] *= 1),
          (value[0] = Uor(value5 + 1 / 3, value2, value3)),
          (value[1] = Uor(value5, value2, value3)),
          (value[2] = Uor(value5 - 1 / 3, value2, value3)));
      else if (~arg1.indexOf(`=`))
        return ((value = arg1.match(Mar)), arg3 && value.length < 4 && (value[3] = 1), value);
    } else value = arg1.match(jar) || GY.transparent;
    value = value.map(Number);
  }
  arg2 &&
    !value11 &&
    ((value2 = value[0] / WY),
    (value3 = value[1] / WY),
    (value4 = value[2] / WY),
    (value8 = Math.max(value2, value3, value4)),
    (value9 = Math.min(value2, value3, value4)),
    (value7 = (value8 + value9) / 2),
    value8 === value9
      ? (value5 = value6 = 0)
      : ((value10 = value8 - value9),
        (value6 = value7 > 0.5 ? value10 / (2 - value8 - value9) : value10 / (value8 + value9)),
        (value5 =
          value8 === value2
            ? (value3 - value4) / value10 + (value3 < value4 ? 6 : 0)
            : value8 === value3
              ? (value4 - value2) / value10 + 2
              : (value2 - value3) / value10 + 4),
        (value5 *= 60)),
    (value[0] = ~~(value5 + 0.5)),
    (value[1] = ~~(value6 * 100 + 0.5)),
    (value[2] = ~~(value7 * 100 + 0.5)));
  arg3 && value.length < 4 && (value[3] = 1);
  return value;
};
var Gor = function (arg1) {
  var items = [],
    items2 = [],
    value = -1;
  arg1.split(KY).forEach(function (item) {
    var value2 = item.match(iY) || [];
    items.push.apply(items, value2);
    items2.push((value += value2.length + 1));
  });
  items.c = items2;
  return items;
};
var Kor = function (arg1, arg2, arg3) {
  var text = ``,
    result = (arg1 + text).match(KY),
    value = arg2 ? `hsla(` : `rgba(`,
    number = 0,
    value2,
    value3,
    value4,
    value5;
  if (!result) return arg1;
  if (
    ((result = result.map(function (item) {
      return (
        (item = Wor(item, arg2, 1)) &&
        value + (arg2 ? item[0] + `,` + item[1] + `%,` + item[2] + `%,` + item[3] : item.join(`,`)) + `)`
      );
    })),
    arg3 && ((value4 = Gor(arg1)), (value2 = arg3.c), value2.join(text) !== value4.c.join(text)))
  )
    for (value3 = arg1.replace(KY, `1`).split(iY), value5 = value3.length - 1; number < value5; number++)
      text +=
        value3[number] +
        (~value2.indexOf(number)
          ? result.shift() || value + `0,0,0,0)`
          : (value4.length ? value4 : result.length ? result : arg3).shift());
  if (!value3)
    for (value3 = arg1.split(KY), value5 = value3.length - 1; number < value5; number++)
      text += value3[number] + result[number];
  return text + value3[value5];
};
var KY = (function () {
  var text = `(?:\\b(?:(?:rgb|rgba|hsl|hsla)\\(.+?\\))|\\B#(?:[0-9a-f]{3,4}){1,2}\\b`,
    value;
  for (value in GY) text += `|` + value + `\\b`;
  return RegExp(text + `)`, `gi`);
})();
var qor = /hsl[a]?\(/;
var Jor = function (arg1) {
  var result = arg1.join(` `),
    value;
  if (((KY.lastIndex = 0), KY.test(result)))
    return (
      (value = qor.test(result)),
      (arg1[1] = Kor(arg1[1], value)),
      (arg1[0] = Kor(arg1[0], value, Gor(arg1[1]))),
      true
    );
};
var qY;
var JY = (function () {
  var now = Date.now,
    number = 500,
    number2 = 33,
    result = now(),
    value = result,
    value2 = 1e3 / 240,
    value3 = value2,
    items = [],
    value4,
    value5,
    value6,
    value7,
    value8,
    value9,
    handleAction = function value10(arg1) {
      var value11 = now() - value,
        value12 = arg1 === true,
        value13,
        value14,
        value15,
        value16;
      if (
        ((value11 > number || value11 < 0) && (result += value11 - number2),
        (value += value11),
        (value15 = value - result),
        (value13 = value15 - value3),
        (value13 > 0 || value12) &&
          ((value16 = ++value7.frame),
          (value8 = value15 - value7.time * 1e3),
          (value7.time = value15 /= 1e3),
          (value3 += value13 + (value13 >= value2 ? 4 : value2 - value13)),
          (value14 = 1)),
        value12 || (value4 = value5(value10)),
        value14)
      )
        for (value9 = 0; value9 < items.length; value9++) items[value9](value15, value8, value16, arg1);
    };
  value7 = {
    time: 0,
    frame: 0,
    tick: function () {
      handleAction(true);
    },
    deltaRatio: function (arg1) {
      return value8 / (1e3 / (arg1 || 60));
    },
    wake: function () {
      zar &&
        (!Lar &&
          kar() &&
          ((oY = Lar = window),
          (Rar = oY.document || {}),
          (sY.gsap = cX),
          (oY.gsapVersions || (oY.gsapVersions = [])).push(cX.version),
          Bar(cY || oY.GreenSockGlobals || (!oY.gsap && oY) || {}),
          Vor.forEach(Hor)),
        (value6 = typeof requestAnimationFrame < `u` && requestAnimationFrame),
        value4 && value7.sleep(),
        (value5 =
          value6 ||
          function (arg1) {
            return setTimeout(arg1, (value3 - value7.time * 1e3 + 1) | 0);
          }),
        (qY = 1),
        handleAction(2));
    },
    sleep: function () {
      (value6 ? cancelAnimationFrame : clearTimeout)(value4);
      qY = 0;
      value5 = uY;
    },
    lagSmoothing: function (arg1, arg2) {
      number = arg1 || 1 / 0;
      number2 = Math.min(arg2 || 33, number);
    },
    fps: function (arg1) {
      value2 = 1e3 / (arg1 || 240);
      value3 = value7.time * 1e3 + value2;
    },
    add: function (arg1, arg2, arg3) {
      var value10 = arg2
        ? function (arg12, arg22, arg32, arg4) {
            arg1(arg12, arg22, arg32, arg4);
            value7.remove(value10);
          }
        : arg1;
      value7.remove(arg1);
      items[arg3 ? `unshift` : `push`](value10);
      YY();
      return value10;
    },
    remove: function (arg1, arg2) {
      ~(arg2 = items.indexOf(arg1)) && items.splice(arg2, 1) && value9 >= arg2 && value9--;
    },
    _listeners: items,
  };
  return value7;
})();
var YY = function () {
  return !qY && JY.wake();
};
var XY = {};
var Yor = /^[\d.\-M][\d.\-,\s]/;
var Xor = /["']/g;
var Zor = function (arg1) {
  for (
    var options = {},
      result = arg1.substr(1, arg1.length - 3).split(`:`),
      value = result[0],
      number = 1,
      value2 = result.length,
      value3,
      value4,
      value5;
    number < value2;
    number++
  )
    ((value4 = result[number]),
      (value3 = number === value2 - 1 ? value4.length : value4.lastIndexOf(`,`)),
      (value5 = value4.substr(0, value3)),
      (options[value] = isNaN(value5) ? value5.replace(Xor, ``).trim() : +value5),
      (value = value4.substr(value3 + 1).trim()));
  return options;
};
var Qor = function (arg1) {
  var value = arg1.indexOf(`(`) + 1,
    result = arg1.indexOf(`)`),
    result2 = arg1.indexOf(`(`, value);
  return arg1.substring(value, ~result2 && result2 < result ? arg1.indexOf(`)`, result + 1) : result);
};
var $or = function (arg1) {
  var result = (arg1 + ``).split(`(`),
    value = XY[result[0]];
  return value && result.length > 1 && value.config
    ? value.config.apply(null, ~arg1.indexOf(`{`) ? [Zor(result[1])] : Qor(arg1).split(`,`).map(nor))
    : XY._CE && Yor.test(arg1)
      ? XY._CE(``, arg1)
      : value;
};
var esr = function (arg1) {
  return function (arg12) {
    return 1 - arg1(1 - arg12);
  };
};
var tsr = function value(arg1, arg2) {
  for (var _first = arg1._first, value2; _first; )
    (_first instanceof eX
      ? value(_first, arg2)
      : !_first.vars.yoyoEase ||
        (_first._yoyo && _first._repeat) ||
        _first._yoyo === arg2 ||
        (_first.timeline
          ? value(_first.timeline, arg2)
          : ((value2 = _first._ease),
            (_first._ease = _first._yEase),
            (_first._yEase = value2),
            (_first._yoyo = arg2))),
      (_first = _first._next));
};
var ZY = function (arg1, arg2) {
  return (arg1 && (QJ(arg1) ? arg1 : XY[arg1] || $or(arg1))) || arg2;
};
var QY = function (arg1, arg2, arg3, arg4) {
  arg3 === void 0 &&
    (arg3 = function (arg12) {
      return 1 - arg2(1 - arg12);
    });
  arg4 === void 0 &&
    (arg4 = function (arg12) {
      return arg12 < 0.5 ? arg2(arg12 * 2) / 2 : 1 - arg2((1 - arg12) * 2) / 2;
    });
  var options = {
      easeIn: arg2,
      easeOut: arg3,
      easeInOut: arg4,
    },
    value;
  gY(arg1, function (arg12) {
    for (var value2 in ((XY[arg12] = sY[arg12] = options),
    (XY[(value = arg12.toLowerCase())] = arg3),
    options))
      XY[value + (value2 === `easeIn` ? `.in` : value2 === `easeOut` ? `.out` : `.inOut`)] = XY[
        arg12 + `.` + value2
      ] = options[value2];
  });
  return options;
};
var nsr = function (arg1) {
  return function (arg12) {
    return arg12 < 0.5 ? (1 - arg1(1 - arg12 * 2)) / 2 : 0.5 + arg1((arg12 - 0.5) * 2) / 2;
  };
};
var rsr = function value(arg1, arg2, arg3) {
  var value2 = arg2 >= 1 ? arg2 : 1,
    value3 = (arg3 || (arg1 ? 0.3 : 0.45)) / (arg2 < 1 ? arg2 : 1),
    value4 = (value3 / Sar) * (Math.asin(1 / value2) || 0),
    handleAction = function (arg12) {
      return arg12 === 1 ? 1 : value2 * 2 ** (-10 * arg12) * Dar((arg12 - value4) * value3) + 1;
    },
    value5 =
      arg1 === `out`
        ? handleAction
        : arg1 === `in`
          ? function (arg12) {
              return 1 - handleAction(1 - arg12);
            }
          : nsr(handleAction);
  value3 = Sar / value3;
  value5.config = function (arg12, arg22) {
    return value(arg1, arg12, arg22);
  };
  return value5;
};
var isr = function value(arg1, arg2) {
  arg2 === void 0 && (arg2 = 1.70158);
  var handleAction = function (arg12) {
      return arg12 ? --arg12 * arg12 * ((arg2 + 1) * arg12 + arg2) + 1 : 0;
    },
    value2 =
      arg1 === `out`
        ? handleAction
        : arg1 === `in`
          ? function (arg12) {
              return 1 - handleAction(1 - arg12);
            }
          : nsr(handleAction);
  value2.config = function (arg12) {
    return value(arg1, arg12);
  };
  return value2;
};
(gY(`Linear,Quad,Cubic,Quart,Quint,Strong`, function (arg1, arg2) {
  var value = arg2 < 5 ? arg2 + 1 : arg2;
  QY(
    arg1 + `,Power` + (value - 1),
    arg2
      ? function (arg12) {
          return arg12 ** +value;
        }
      : function (arg12) {
          return arg12;
        },
    function (arg12) {
      return 1 - (1 - arg12) ** value;
    },
    function (arg12) {
      return arg12 < 0.5 ? (arg12 * 2) ** value / 2 : 1 - ((1 - arg12) * 2) ** value / 2;
    },
  );
}),
  (XY.Linear.easeNone = XY.none = XY.Linear.easeIn),
  QY(`Elastic`, rsr(`in`), rsr(`out`), rsr()),
  (function (arg1, arg2) {
    var value = 1 / arg2,
      value2 = 2 * value,
      value3 = 2.5 * value,
      handleAction = function (arg12) {
        return arg12 < value
          ? arg1 * arg12 * arg12
          : arg12 < value2
            ? arg1 * (arg12 - 1.5 / arg2) ** 2 + 0.75
            : arg12 < value3
              ? arg1 * (arg12 -= 2.25 / arg2) * arg12 + 0.9375
              : arg1 * (arg12 - 2.625 / arg2) ** 2 + 0.984375;
      };
    QY(
      `Bounce`,
      function (arg12) {
        return 1 - handleAction(1 - arg12);
      },
      handleAction,
    );
  })(7.5625, 2.75),
  QY(`Expo`, function (arg1) {
    return 2 ** (10 * (arg1 - 1)) * arg1 + arg1 * arg1 * arg1 * arg1 * arg1 * arg1 * (1 - arg1);
  }),
  QY(`Circ`, function (arg1) {
    return -(Tar(1 - arg1 * arg1) - 1);
  }),
  QY(`Sine`, function (arg1) {
    return arg1 === 1 ? 1 : -Ear(arg1 * Car) + 1;
  }),
  QY(`Back`, isr(`in`), isr(`out`), isr()),
  (XY.SteppedEase =
    XY.steps =
    sY.SteppedEase =
      {
        config: function (arg1, arg2) {
          arg1 === void 0 && (arg1 = 1);
          var value = 1 / arg1,
            value2 = arg1 + +!arg2,
            value3 = +!!arg2,
            value4 = 1 - XJ;
          return function (arg12) {
            return (((value2 * LY(0, value4, arg12)) | 0) + value3) * value;
          };
        },
      }),
  (KJ.ease = XY[`quad.out`]),
  gY(`onComplete,onUpdate,onStart,onRepeat,onReverseComplete,onInterrupt`, function (arg1) {
    return (Xar += arg1 + `,` + arg1 + `Params,`);
  }));
var asr = function (arg1, arg2) {
  this.id = war++;
  arg1._gsap = this;
  this.target = arg1;
  this.harness = arg2;
  this.get = arg2 ? arg2.get : Qar;
  this.set = arg2 ? arg2.getSetter : xsr;
};
var $Y = (function () {
  function handleAction(arg1) {
    this.vars = arg1;
    this._delay = +arg1.delay || 0;
    (this._repeat = arg1.repeat === 1 / 0 ? -2 : arg1.repeat || 0) &&
      ((this._rDelay = arg1.repeatDelay || 0), (this._yoyo = !!arg1.yoyo || !!arg1.yoyoEase));
    this._ts = 1;
    NY(this, +arg1.duration, 1, 1);
    this.data = arg1.data;
    JJ && ((this._ctx = JJ), JJ.data.push(this));
    qY || JY.wake();
  }
  var value = handleAction.prototype;
  value.delay = function (arg1) {
    return arg1 || arg1 === 0
      ? (this.parent &&
          this.parent.smoothChildTiming &&
          this.startTime(this._start + arg1 - this._delay),
        (this._delay = arg1),
        this)
      : this._delay;
  };
  value.duration = function (arg1) {
    return arguments.length
      ? this.totalDuration(this._repeat > 0 ? arg1 + (arg1 + this._rDelay) * this._repeat : arg1)
      : this.totalDuration() && this._dur;
  };
  value.totalDuration = function (arg1) {
    return arguments.length
      ? ((this._dirty = 0),
        NY(this, this._repeat < 0 ? arg1 : (arg1 - this._repeat * this._rDelay) / (this._repeat + 1)))
      : this._tDur;
  };
  value.totalTime = function (arg1, arg2) {
    if ((YY(), !arguments.length)) return this._tTime;
    var _dp = this._dp;
    if (_dp && _dp.smoothChildTiming && this._ts) {
      for (jY(this, arg1), !_dp._dp || _dp.parent || por(_dp, this); _dp && _dp.parent; )
        (_dp.parent._time !==
          _dp._start +
            (_dp._ts >= 0 ? _dp._tTime / _dp._ts : (_dp.totalDuration() - _dp._tTime) / -_dp._ts) &&
          _dp.totalTime(_dp._tTime, true),
          (_dp = _dp.parent));
      !this.parent &&
        this._dp.autoRemoveChildren &&
        ((this._ts > 0 && arg1 < this._tDur) || (this._ts < 0 && arg1 > 0) || (!this._tDur && !arg1)) &&
        MY(this._dp, this, this._start - this._delay);
    }
    (this._tTime !== arg1 ||
      (!this._dur && !arg2) ||
      (this._initted && Math.abs(this._zTime) === XJ) ||
      (!arg1 && !this._initted && (this.add || this._ptLookup))) &&
      (this._ts || (this._pTime = arg1), tor(this, arg1, arg2));
    return this;
  };
  value.time = function (arg1, arg2) {
    return arguments.length
      ? this.totalTime(
          Math.min(this.totalDuration(), arg1 + dor(this)) % (this._dur + this._rDelay) ||
            (arg1 ? this._dur : 0),
          arg2,
        )
      : this._time;
  };
  value.totalProgress = function (arg1, arg2) {
    return arguments.length
      ? this.totalTime(this.totalDuration() * arg1, arg2)
      : this.totalDuration()
        ? Math.min(1, this._tTime / this._tDur)
        : this.rawTime() >= 0 && this._initted
          ? 1
          : 0;
  };
  value.progress = function (arg1, arg2) {
    return arguments.length
      ? this.totalTime(
          this.duration() * (this._yoyo && !(this.iteration() & 1) ? 1 - arg1 : arg1) + dor(this),
          arg2,
        )
      : this.duration()
        ? Math.min(1, this._time / this._dur)
        : +(this.rawTime() > 0);
  };
  value.iteration = function (arg1, arg2) {
    var value2 = this.duration() + this._rDelay;
    return arguments.length
      ? this.totalTime(this._time + (arg1 - 1) * value2, arg2)
      : this._repeat
        ? OY(this._tTime, value2) + 1
        : 1;
  };
  value.timeScale = function (arg1, arg2) {
    if (!arguments.length) return this._rts === -XJ ? 0 : this._rts;
    if (this._rts === arg1) return this;
    var value2 = this.parent && this._ts ? kY(this.parent._time, this) : this._tTime;
    this._rts = +arg1 || 0;
    this._ts = this._ps || arg1 === -XJ ? 0 : this._rts;
    this.totalTime(LY(-Math.abs(this._delay), this.totalDuration(), value2), arg2 !== false);
    AY(this);
    return cor(this);
  };
  value.paused = function (arg1) {
    return arguments.length
      ? (this._ps !== arg1 &&
          ((this._ps = arg1),
          arg1
            ? ((this._pTime = this._tTime || Math.max(-this._delay, this.rawTime())),
              (this._ts = this._act = 0))
            : (YY(),
              (this._ts = this._rts),
              this.totalTime(
                this.parent && !this.parent.smoothChildTiming
                  ? this.rawTime()
                  : this._tTime || this._pTime,
                this.progress() === 1 && Math.abs(this._zTime) !== XJ && (this._tTime -= XJ),
              ))),
        this)
      : this._ps;
  };
  value.startTime = function (arg1) {
    if (arguments.length) {
      this._start = arg1;
      var value2 = this.parent || this._dp;
      value2 && (value2._sort || !this.parent) && MY(value2, this, arg1 - this._delay);
      return this;
    }
    return this._start;
  };
  value.endTime = function (arg1) {
    return this._start + (tY(arg1) ? this.totalDuration() : this.duration()) / Math.abs(this._ts || 1);
  };
  value.rawTime = function (arg1) {
    var value2 = this.parent || this._dp;
    return value2
      ? arg1 && (!this._ts || (this._repeat && this._time && this.totalProgress() < 1))
        ? this._tTime % (this._dur + this._rDelay)
        : this._ts
          ? kY(value2.rawTime(arg1), this)
          : this._tTime
      : this._tTime;
  };
  value.revert = function (arg1) {
    arg1 === void 0 && (arg1 = War);
    var value2 = qJ;
    qJ = arg1;
    eor(this) &&
      (this.timeline && this.timeline.revert(arg1), this.totalTime(-0.01, arg1.suppressEvents));
    this.data !== `nested` && arg1.kill !== false && this.kill();
    qJ = value2;
    return this;
  };
  value.globalTime = function (arg1) {
    for (var value2 = this, value3 = arguments.length ? arg1 : value2.rawTime(); value2; )
      ((value3 = value2._start + value3 / (Math.abs(value2._ts) || 1)), (value2 = value2._dp));
    return !this.parent && this._sat ? this._sat.globalTime(arg1) : value3;
  };
  value.repeat = function (arg1) {
    return arguments.length
      ? ((this._repeat = arg1 === 1 / 0 ? -2 : arg1), bor(this))
      : this._repeat === -2
        ? 1 / 0
        : this._repeat;
  };
  value.repeatDelay = function (arg1) {
    if (arguments.length) {
      var _time = this._time;
      this._rDelay = arg1;
      bor(this);
      return _time ? this.time(_time) : this;
    }
    return this._rDelay;
  };
  value.yoyo = function (arg1) {
    return arguments.length ? ((this._yoyo = arg1), this) : this._yoyo;
  };
  value.seek = function (arg1, arg2) {
    return this.totalTime(PY(this, arg1), tY(arg2));
  };
  value.restart = function (arg1, arg2) {
    this.play().totalTime(arg1 ? -this._delay : 0, tY(arg2));
    this._dur || (this._zTime = -XJ);
    return this;
  };
  value.play = function (arg1, arg2) {
    arg1 != null && this.seek(arg1, arg2);
    return this.reversed(false).paused(false);
  };
  value.reverse = function (arg1, arg2) {
    arg1 != null && this.seek(arg1 || this.totalDuration(), arg2);
    return this.reversed(true).paused(false);
  };
  value.pause = function (arg1, arg2) {
    arg1 != null && this.seek(arg1, arg2);
    return this.paused(true);
  };
  value.resume = function () {
    return this.paused(false);
  };
  value.reversed = function (arg1) {
    return arguments.length
      ? (!!arg1 !== this.reversed() && this.timeScale(-this._rts || (arg1 ? -XJ : 0)), this)
      : this._rts < 0;
  };
  value.invalidate = function () {
    this._initted = this._act = 0;
    this._zTime = -XJ;
    return this;
  };
  value.isActive = function () {
    var value2 = this.parent || this._dp,
      _start = this._start,
      value3;
    return !!(
      !value2 ||
      (this._ts &&
        this._initted &&
        value2.isActive() &&
        (value3 = value2.rawTime(true)) >= _start &&
        value3 < this.endTime(true) - XJ)
    );
  };
  value.eventCallback = function (arg1, arg2, arg3) {
    var vars = this.vars;
    return arguments.length > 1
      ? (arg2
          ? ((vars[arg1] = arg2),
            arg3 && (vars[arg1 + `Params`] = arg3),
            arg1 === `onUpdate` && (this._onUpdate = arg2))
          : delete vars[arg1],
        this)
      : vars[arg1];
  };
  value.then = function (arg1) {
    var value2 = this;
    return new Promise(function (arg12) {
      var value3 = QJ(arg1) ? arg1 : ror,
        handleAction2 = function () {
          var value4 = value2.then;
          value2.then = null;
          QJ(value3) &&
            (value3 = value3(value2)) &&
            (value3.then || value3 === value2) &&
            (value2.then = value4);
          arg12(value3);
          value2.then = value4;
        };
      (value2._initted && value2.totalProgress() === 1 && value2._ts >= 0) ||
      (!value2._tTime && value2._ts < 0)
        ? handleAction2()
        : (value2._prom = handleAction2);
    });
  };
  value.kill = function () {
    HY(this);
  };
  return handleAction;
})();
xY($Y.prototype, {
  _time: 0,
  _start: 0,
  _end: 0,
  _tTime: 0,
  _tDur: 0,
  _dirty: 0,
  _repeat: 0,
  _yoyo: false,
  parent: null,
  _initted: false,
  _rDelay: 0,
  _ts: 1,
  _dp: 0,
  ratio: 0,
  _zTime: -XJ,
  _prom: 0,
  _ps: false,
  _rts: 1,
});
var eX = (function (arg1) {
  bar(handleAction, arg1);
  function handleAction(arg12, arg2) {
    var value2;
    arg12 === void 0 && (arg12 = {});
    value2 = arg1.call(this, arg12) || this;
    value2.labels = {};
    value2.smoothChildTiming = !!arg12.smoothChildTiming;
    value2.autoRemoveChildren = !!arg12.autoRemoveChildren;
    value2._sort = tY(arg12.sortChildren);
    aY && MY(arg12.parent || aY, WJ(value2), arg2);
    arg12.reversed && value2.reverse();
    arg12.paused && value2.paused(true);
    arg12.scrollTrigger && mor(WJ(value2), arg12.scrollTrigger);
    return value2;
  }
  var value = handleAction.prototype;
  value.to = function (arg12, arg2, arg3) {
    FY(0, arguments, this);
    return this;
  };
  value.from = function (arg12, arg2, arg3) {
    FY(1, arguments, this);
    return this;
  };
  value.fromTo = function (arg12, arg2, arg3, arg4) {
    FY(2, arguments, this);
    return this;
  };
  value.set = function (arg12, arg2, arg3) {
    arg2.duration = 0;
    arg2.parent = this;
    wY(arg2).repeatDelay || (arg2.repeat = 0);
    arg2.immediateRender = !!arg2.immediateRender;
    new rX(arg12, arg2, PY(this, arg3), 1);
    return this;
  };
  value.call = function (arg12, arg2, arg3) {
    return MY(this, rX.delayedCall(0, arg12, arg2), arg3);
  };
  value.staggerTo = function (arg12, arg2, arg3, arg4, arg5, arg6, arg7) {
    arg3.duration = arg2;
    arg3.stagger = arg3.stagger || arg4;
    arg3.onComplete = arg6;
    arg3.onCompleteParams = arg7;
    arg3.parent = this;
    new rX(arg12, arg3, PY(this, arg5));
    return this;
  };
  value.staggerFrom = function (arg12, arg2, arg3, arg4, arg5, arg6, arg7) {
    arg3.runBackwards = 1;
    wY(arg3).immediateRender = tY(arg3.immediateRender);
    return this.staggerTo(arg12, arg2, arg3, arg4, arg5, arg6, arg7);
  };
  value.staggerFromTo = function (arg12, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    arg4.startAt = arg3;
    wY(arg4).immediateRender = tY(arg4.immediateRender);
    return this.staggerTo(arg12, arg2, arg4, arg5, arg6, arg7, arg8);
  };
  value.render = function (arg12, arg2, arg3) {
    var _time = this._time,
      value2 = this._dirty ? this.totalDuration() : this._tDur,
      _dur = this._dur,
      value3 = arg12 <= 0 ? 0 : vY(arg12),
      value4 = this._zTime < 0 != arg12 < 0 && (this._initted || !_dur),
      value5,
      value6,
      value7,
      value8,
      value9,
      value10,
      value11,
      value12,
      value13,
      value14,
      value15,
      value16;
    if (
      (this !== aY && value3 > value2 && arg12 >= 0 && (value3 = value2),
      value3 !== this._tTime || arg3 || value4)
    ) {
      if (
        (_time !== this._time && _dur && ((value3 += this._time - _time), (arg12 += this._time - _time)),
        (value5 = value3),
        (value13 = this._start),
        (value12 = this._ts),
        (value10 = !value12),
        value4 && (_dur || (_time = this._zTime), (arg12 || !arg2) && (this._zTime = arg12)),
        this._repeat)
      ) {
        if (((value15 = this._yoyo), (value9 = _dur + this._rDelay), this._repeat < -1 && arg12 < 0))
          return this.totalTime(value9 * 100 + arg12, arg2, arg3);
        if (
          ((value5 = vY(value3 % value9)),
          value3 === value2
            ? ((value8 = this._repeat), (value5 = _dur))
            : ((value14 = vY(value3 / value9)),
              (value8 = ~~value14),
              value8 && value8 === value14 && ((value5 = _dur), value8--),
              value5 > _dur && (value5 = _dur)),
          (value14 = OY(this._tTime, value9)),
          !_time &&
            this._tTime &&
            value14 !== value8 &&
            this._tTime - value14 * value9 - this._dur <= 0 &&
            (value14 = value8),
          value15 && value8 & 1 && ((value5 = _dur - value5), (value16 = 1)),
          value8 !== value14 && !this._lock)
        ) {
          var value17 = value15 && value14 & 1,
            value18 = value17 === (value15 && value8 & 1);
          if (
            (value8 < value14 && (value17 = !value17),
            (_time = value17 ? 0 : value3 % _dur ? _dur : value3),
            (this._lock = 1),
            (this.render(_time || (value16 ? 0 : vY(value8 * value9)), arg2, !_dur)._lock = 0),
            (this._tTime = value3),
            !arg2 && this.parent && VY(this, `onRepeat`),
            this.vars.repeatRefresh && !value16 && (this.invalidate()._lock = 1),
            (_time && _time !== this._time) ||
              value10 !== !this._ts ||
              (this.vars.onRepeat && !this.parent && !this._act) ||
              ((_dur = this._dur),
              (value2 = this._tDur),
              value18 &&
                ((this._lock = 2),
                (_time = value17 ? _dur : -1e-4),
                this.render(_time, true),
                this.vars.repeatRefresh && !value16 && this.invalidate()),
              (this._lock = 0),
              !this._ts && !value10))
          )
            return this;
          tsr(this, value16);
        }
      }
      if (
        (this._hasPause &&
          !this._forcing &&
          this._lock < 2 &&
          ((value11 = yor(this, vY(_time), vY(value5))),
          value11 && (value3 -= value5 - (value5 = value11._start))),
        (this._tTime = value3),
        (this._time = value5),
        (this._act = !value12),
        this._initted ||
          ((this._onUpdate = this.vars.onUpdate),
          (this._initted = 1),
          (this._zTime = arg12),
          (_time = 0)),
        !_time && value3 && !arg2 && !value14 && (VY(this, `onStart`), this._tTime !== value3))
      )
        return this;
      if (value5 >= _time && arg12 >= 0)
        for (value6 = this._first; value6; ) {
          if (
            ((value7 = value6._next),
            (value6._act || value5 >= value6._start) && value6._ts && value11 !== value6)
          ) {
            if (value6.parent !== this) return this.render(arg12, arg2, arg3);
            if (
              (value6.render(
                value6._ts > 0
                  ? (value5 - value6._start) * value6._ts
                  : (value6._dirty ? value6.totalDuration() : value6._tDur) +
                      (value5 - value6._start) * value6._ts,
                arg2,
                arg3,
              ),
              value5 !== this._time || (!this._ts && !value10))
            ) {
              value11 = 0;
              value7 && (value3 += this._zTime = -XJ);
              break;
            }
          }
          value6 = value7;
        }
      else {
        value6 = this._last;
        for (var value19 = arg12 < 0 ? arg12 : value5; value6; ) {
          if (
            ((value7 = value6._prev),
            (value6._act || value19 <= value6._end) && value6._ts && value11 !== value6)
          ) {
            if (value6.parent !== this) return this.render(arg12, arg2, arg3);
            if (
              (value6.render(
                value6._ts > 0
                  ? (value19 - value6._start) * value6._ts
                  : (value6._dirty ? value6.totalDuration() : value6._tDur) +
                      (value19 - value6._start) * value6._ts,
                arg2,
                arg3 || (qJ && eor(value6)),
              ),
              value5 !== this._time || (!this._ts && !value10))
            ) {
              value11 = 0;
              value7 && (value3 += this._zTime = value19 ? -XJ : XJ);
              break;
            }
          }
          value6 = value7;
        }
      }
      if (
        value11 &&
        !arg2 &&
        (this.pause(),
        (value11.render(value5 >= _time ? 0 : -XJ)._zTime = value5 >= _time ? 1 : -1),
        this._ts)
      )
        return ((this._start = value13), AY(this), this.render(arg12, arg2, arg3));
      this._onUpdate && !arg2 && VY(this, `onUpdate`, true);
      ((value3 === value2 && this._tTime >= this.totalDuration()) || (!value3 && _time)) &&
        ((value13 !== this._start && Math.abs(value12) === Math.abs(this._ts)) ||
          this._lock ||
          ((arg12 || !_dur) &&
            ((value3 === value2 && this._ts > 0) || (!value3 && this._ts < 0)) &&
            EY(this, 1),
          arg2 ||
            (arg12 < 0 && !_time) ||
            (!value3 && !_time && value2) ||
            (VY(this, value3 === value2 && arg12 >= 0 ? `onComplete` : `onReverseComplete`, true),
            this._prom && !(value3 < value2 && this.timeScale() > 0) && this._prom())));
    }
    return this;
  };
  value.add = function (arg12, arg2) {
    var value2 = this;
    if (($J(arg2) || (arg2 = PY(this, arg2, arg12)), !(arg12 instanceof $Y))) {
      if (rY(arg12))
        return (
          arg12.forEach(function (item) {
            return value2.add(item, arg2);
          }),
          this
        );
      if (ZJ(arg12)) return this.addLabel(arg12, arg2);
      if (QJ(arg12)) arg12 = rX.delayedCall(0, arg12);
      else return this;
    }
    return this === arg12 ? this : MY(this, arg12, arg2);
  };
  value.getChildren = function (arg12, arg2, arg3, arg4) {
    arg12 === void 0 && (arg12 = true);
    arg2 === void 0 && (arg2 = true);
    arg3 === void 0 && (arg3 = true);
    arg4 === void 0 && (arg4 = -YJ);
    for (var items = [], _first = this._first; _first; )
      (_first._start >= arg4 &&
        (_first instanceof rX
          ? arg2 && items.push(_first)
          : (arg3 && items.push(_first),
            arg12 && items.push.apply(items, _first.getChildren(true, arg2, arg3)))),
        (_first = _first._next));
    return items;
  };
  value.getById = function (arg12) {
    for (var children = this.getChildren(1, 1, 1), value2 = children.length; value2--; )
      if (children[value2].vars.id === arg12) return children[value2];
  };
  value.remove = function (arg12) {
    return ZJ(arg12)
      ? this.removeLabel(arg12)
      : QJ(arg12)
        ? this.killTweensOf(arg12)
        : (arg12.parent === this && TY(this, arg12),
          arg12 === this._recent && (this._recent = this._last),
          DY(this));
  };
  value.totalTime = function (arg12, arg2) {
    return arguments.length
      ? ((this._forcing = 1),
        !this._dp &&
          this._ts &&
          (this._start = vY(
            JY.time - (this._ts > 0 ? arg12 / this._ts : (this.totalDuration() - arg12) / -this._ts),
          )),
        arg1.prototype.totalTime.call(this, arg12, arg2),
        (this._forcing = 0),
        this)
      : this._tTime;
  };
  value.addLabel = function (arg12, arg2) {
    this.labels[arg12] = PY(this, arg2);
    return this;
  };
  value.removeLabel = function (arg12) {
    delete this.labels[arg12];
    return this;
  };
  value.addPause = function (arg12, arg2, arg3) {
    var result = rX.delayedCall(0, arg2 || uY, arg3);
    result.data = `isPause`;
    this._hasPause = 1;
    return MY(this, result, PY(this, arg12));
  };
  value.removePause = function (arg12) {
    var _first = this._first;
    for (arg12 = PY(this, arg12); _first; )
      (_first._start === arg12 && _first.data === `isPause` && EY(_first), (_first = _first._next));
  };
  value.killTweensOf = function (arg12, arg2, arg3) {
    for (var tweensOf = this.getTweensOf(arg12, arg3), value2 = tweensOf.length; value2--; )
      tX !== tweensOf[value2] && tweensOf[value2].kill(arg12, arg2);
    return this;
  };
  value.getTweensOf = function (arg12, arg2) {
    for (var items = [], result = zY(arg12), _first = this._first, result2 = $J(arg2), value2; _first; )
      (_first instanceof rX
        ? $ar(_first._targets, result) &&
          (result2
            ? (!tX || (_first._initted && _first._ts)) &&
              _first.globalTime(0) <= arg2 &&
              _first.globalTime(_first.totalDuration()) > arg2
            : !arg2 || _first.isActive()) &&
          items.push(_first)
        : (value2 = _first.getTweensOf(result, arg2)).length && items.push.apply(items, value2),
        (_first = _first._next));
    return items;
  };
  value.tweenTo = function (arg12, arg2) {
    arg2 ||= {};
    var value2 = this,
      result = PY(value2, arg12),
      value3 = arg2,
      startAt = value3.startAt,
      onStart = value3.onStart,
      onStartParams = value3.onStartParams,
      immediateRender = value3.immediateRender,
      value4,
      result2 = rX.to(
        value2,
        xY(
          {
            ease: arg2.ease || `none`,
            lazy: false,
            immediateRender: false,
            time: result,
            overwrite: `auto`,
            duration:
              arg2.duration ||
              Math.abs(
                (result - (startAt && `time` in startAt ? startAt.time : value2._time)) /
                  value2.timeScale(),
              ) ||
              XJ,
            onStart: function () {
              if ((value2.pause(), !value4)) {
                var value5 =
                  arg2.duration ||
                  Math.abs(
                    (result - (startAt && `time` in startAt ? startAt.time : value2._time)) /
                      value2.timeScale(),
                  );
                result2._dur !== value5 && NY(result2, value5, 0, 1).render(result2._time, true, true);
                value4 = 1;
              }
              onStart && onStart.apply(result2, onStartParams || []);
            },
          },
          arg2,
        ),
      );
    return immediateRender ? result2.render(0) : result2;
  };
  value.tweenFromTo = function (arg12, arg2, arg3) {
    return this.tweenTo(
      arg2,
      xY(
        {
          startAt: {
            time: PY(this, arg12),
          },
        },
        arg3,
      ),
    );
  };
  value.recent = function () {
    return this._recent;
  };
  value.nextLabel = function (arg12) {
    arg12 === void 0 && (arg12 = this._time);
    return Bor(this, PY(this, arg12));
  };
  value.previousLabel = function (arg12) {
    arg12 === void 0 && (arg12 = this._time);
    return Bor(this, PY(this, arg12), 1);
  };
  value.currentLabel = function (arg12) {
    return arguments.length ? this.seek(arg12, true) : this.previousLabel(this._time + XJ);
  };
  value.shiftChildren = function (arg12, arg2, arg3) {
    arg3 === void 0 && (arg3 = 0);
    for (var _first = this._first, labels = this.labels, value2; _first; )
      (_first._start >= arg3 && ((_first._start += arg12), (_first._end += arg12)),
        (_first = _first._next));
    if (arg2) for (value2 in labels) labels[value2] >= arg3 && (labels[value2] += arg12);
    return DY(this);
  };
  value.invalidate = function (arg12) {
    var _first = this._first;
    for (this._lock = 0; _first; ) (_first.invalidate(arg12), (_first = _first._next));
    return arg1.prototype.invalidate.call(this, arg12);
  };
  value.clear = function (arg12) {
    arg12 === void 0 && (arg12 = true);
    for (var _first = this._first, value2; _first; )
      ((value2 = _first._next), this.remove(_first), (_first = value2));
    this._dp && (this._time = this._tTime = this._pTime = 0);
    arg12 && (this.labels = {});
    return DY(this);
  };
  value.totalDuration = function (arg12) {
    var number = 0,
      value2 = this,
      _last = value2._last,
      value3 = YJ,
      value4,
      value5,
      value6;
    if (arguments.length)
      return value2.timeScale(
        (value2._repeat < 0 ? value2.duration() : value2.totalDuration()) /
          (value2.reversed() ? -arg12 : arg12),
      );
    if (value2._dirty) {
      for (value6 = value2.parent; _last; )
        ((value4 = _last._prev),
          _last._dirty && _last.totalDuration(),
          (value5 = _last._start),
          value5 > value3 && value2._sort && _last._ts && !value2._lock
            ? ((value2._lock = 1), (MY(value2, _last, value5 - _last._delay, 1)._lock = 0))
            : (value3 = value5),
          value5 < 0 &&
            _last._ts &&
            ((number -= value5),
            ((!value6 && !value2._dp) || (value6 && value6.smoothChildTiming)) &&
              ((value2._start += value5 / value2._ts),
              (value2._time -= value5),
              (value2._tTime -= value5)),
            value2.shiftChildren(-value5, false, -1 / 0),
            (value3 = 0)),
          _last._end > number && _last._ts && (number = _last._end),
          (_last = value4));
      NY(value2, value2 === aY && value2._time > number ? value2._time : number, 1, 1);
      value2._dirty = 0;
    }
    return value2._tDur;
  };
  handleAction.updateRoot = function (arg12) {
    if ((aY._ts && (tor(aY, kY(arg12, aY)), (qar = JY.frame)), JY.frame >= Yar)) {
      Yar += GJ.autoSleep || 120;
      var _first = aY._first;
      if ((!_first || !_first._ts) && GJ.autoSleep && JY._listeners.length < 2) {
        for (; _first && !_first._ts; ) _first = _first._next;
        _first || JY.sleep();
      }
    }
  };
  return handleAction;
})($Y);
xY(eX.prototype, {
  _lock: 0,
  _hasPause: 0,
  _forcing: 0,
});
var osr = function (arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  var value = new iX(this._pt, arg1, arg2, 0, 1, wsr, null, arg5),
    number = 0,
    number2 = 0,
    value2,
    value3,
    value4,
    value5,
    value6,
    value7,
    value8,
    value9;
  for (
    value.b = arg3,
      value.e = arg4,
      arg3 += ``,
      arg4 += ``,
      (value8 = ~arg4.indexOf(`random(`)) && (arg4 = BY(arg4)),
      arg6 &&
        ((value9 = [arg3, arg4]), arg6(value9, arg1, arg2), (arg3 = value9[0]), (arg4 = value9[1])),
      value3 = arg3.match(Nar) || [];
    (value2 = Nar.exec(arg4));

  )
    ((value5 = value2[0]),
      (value6 = arg4.substring(number, value2.index)),
      value4 ? (value4 = (value4 + 1) % 5) : value6.substr(-5) === `rgba(` && (value4 = 1),
      value5 !== value3[number2++] &&
        ((value7 = parseFloat(value3[number2 - 1]) || 0),
        (value._pt = {
          _next: value._pt,
          p: value6 || number2 === 1 ? value6 : `,`,
          s: value7,
          c: value5.charAt(1) === `=` ? yY(value7, value5) - value7 : parseFloat(value5) - value7,
          m: value4 && value4 < 4 ? Math.round : 0,
        }),
        (number = Nar.lastIndex)));
  value.c = number < arg4.length ? arg4.substring(number, arg4.length) : ``;
  value.fp = arg7;
  (Par.test(arg4) || value8) && (value.e = 0);
  this._pt = value;
  return value;
};
var ssr = function (arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10) {
  QJ(arg4) && (arg4 = arg4(arg5 || 0, arg1, arg6));
  var value = arg1[arg2],
    value2 =
      arg3 === `get`
        ? QJ(value)
          ? arg9
            ? arg1[
                arg2.indexOf(`set`) || !QJ(arg1[`get` + arg2.substr(3)]) ? arg2 : `get` + arg2.substr(3)
              ](arg9)
            : arg1[arg2]()
          : value
        : arg3,
    value3 = QJ(value) ? (arg9 ? ysr : vsr) : _sr,
    value4;
  if (
    (ZJ(arg4) &&
      (~arg4.indexOf(`random(`) && (arg4 = BY(arg4)),
      arg4.charAt(1) === `=` &&
        ((value4 = yY(value2, arg4) + (RY(value2) || 0)), (value4 || value4 === 0) && (arg4 = value4))),
    !arg10 || value2 !== arg4 || usr)
  )
    return !isNaN(value2 * arg4) && arg4 !== ``
      ? ((value4 = new iX(
          this._pt,
          arg1,
          arg2,
          +value2 || 0,
          arg4 - (value2 || 0),
          typeof value == `boolean` ? Csr : Ssr,
          0,
          value3,
        )),
        arg9 && (value4.fp = arg9),
        arg7 && value4.modifier(arg7, this, arg1),
        (this._pt = value4))
      : (!value && !(arg2 in arg1) && Var(arg2, arg4),
        osr.call(this, arg1, arg2, value2, arg4, value3, arg8 || GJ.stringFilter, arg9));
};
var csr = function (arg1, arg2, arg3, arg4, arg5) {
  if (
    (QJ(arg1) && (arg1 = nX(arg1, arg5, arg2, arg3, arg4)),
    !eY(arg1) || (arg1.style && arg1.nodeType) || rY(arg1) || Aar(arg1))
  )
    return ZJ(arg1) ? nX(arg1, arg5, arg2, arg3, arg4) : arg1;
  var options = {},
    value;
  for (value in arg1) options[value] = nX(arg1[value], arg5, arg2, arg3, arg4);
  return options;
};
var lsr = function (arg1, arg2, arg3, arg4, arg5, arg6) {
  var value, value2, value3, value4;
  if (
    pY[arg1] &&
    (value = new pY[arg1]()).init(
      arg5,
      value.rawVars ? arg2[arg1] : csr(arg2[arg1], arg4, arg5, arg6, arg3),
      arg3,
      arg4,
      arg6,
    ) !== false &&
    ((arg3._pt = value2 = new iX(arg3._pt, arg5, arg1, 0, 1, value.render, value, 0, value.priority)),
    arg3 !== UY)
  )
    for (value3 = arg3._ptLookup[arg3._targets.indexOf(arg5)], value4 = value._props.length; value4--; )
      value3[value._props[value4]] = value2;
  return value;
};
var tX;
var usr;
var dsr = function value(arg1, arg2, arg3) {
  var vars = arg1.vars,
    ease = vars.ease,
    startAt = vars.startAt,
    immediateRender = vars.immediateRender,
    lazy = vars.lazy,
    onUpdate = vars.onUpdate,
    runBackwards = vars.runBackwards,
    yoyoEase = vars.yoyoEase,
    keyframes = vars.keyframes,
    autoRevert = vars.autoRevert,
    _dur = arg1._dur,
    _startAt = arg1._startAt,
    _targets = arg1._targets,
    parent = arg1.parent,
    value2 = parent && parent.data === `nested` ? parent.vars.targets : _targets,
    value3 = arg1._overwrite === `auto` && !xar,
    timeline = arg1.timeline,
    value4,
    value5,
    value6,
    value7,
    value8,
    value9,
    value10,
    value11,
    value12,
    value13,
    value14,
    value15,
    value16;
  if (
    (!timeline || (keyframes && ease) || (ease = `none`),
    (arg1._ease = ZY(ease, KJ.ease)),
    (arg1._yEase = yoyoEase ? esr(ZY(yoyoEase === true ? ease : yoyoEase, KJ.ease)) : 0),
    yoyoEase &&
      arg1._yoyo &&
      !arg1._repeat &&
      ((yoyoEase = arg1._yEase), (arg1._yEase = arg1._ease), (arg1._ease = yoyoEase)),
    (arg1._from = !timeline && !!vars.runBackwards),
    !timeline || (keyframes && !vars.stagger))
  ) {
    if (
      ((value11 = _targets[0] ? hY(_targets[0]).harness : 0),
      (value15 = value11 && vars[value11.prop]),
      (value4 = CY(vars, Gar)),
      _startAt &&
        (_startAt._zTime < 0 && _startAt.progress(1),
        arg2 < 0 && runBackwards && immediateRender && !autoRevert
          ? _startAt.render(-1, true)
          : _startAt.revert(runBackwards && _dur ? dY : Uar),
        (_startAt._lazy = 0)),
      startAt)
    ) {
      if (
        (EY(
          (arg1._startAt = rX.set(
            _targets,
            xY(
              {
                data: `isStart`,
                overwrite: false,
                parent,
                immediateRender: true,
                lazy: !_startAt && tY(lazy),
                startAt: null,
                delay: 0,
                onUpdate:
                  onUpdate &&
                  function () {
                    return VY(arg1, `onUpdate`);
                  },
                stagger: 0,
              },
              startAt,
            ),
          )),
        ),
        (arg1._startAt._dp = 0),
        (arg1._startAt._sat = arg1),
        arg2 < 0 && (qJ || (!immediateRender && !autoRevert)) && arg1._startAt.revert(dY),
        immediateRender && _dur && arg2 <= 0 && arg3 <= 0)
      ) {
        arg2 && (arg1._zTime = arg2);
        return;
      }
    } else if (runBackwards && _dur && !_startAt) {
      if (
        (arg2 && (immediateRender = false),
        (value6 = xY(
          {
            overwrite: false,
            data: `isFromStart`,
            lazy: immediateRender && !_startAt && tY(lazy),
            immediateRender,
            stagger: 0,
            parent,
          },
          value4,
        )),
        value15 && (value6[value11.prop] = value15),
        EY((arg1._startAt = rX.set(_targets, value6))),
        (arg1._startAt._dp = 0),
        (arg1._startAt._sat = arg1),
        arg2 < 0 && (qJ ? arg1._startAt.revert(dY) : arg1._startAt.render(-1, true)),
        (arg1._zTime = arg2),
        !immediateRender)
      )
        value(arg1._startAt, XJ, XJ);
      else if (!arg2) return;
    }
    for (
      arg1._pt = arg1._ptCache = 0, lazy = (_dur && tY(lazy)) || (lazy && !_dur), value5 = 0;
      value5 < _targets.length;
      value5++
    ) {
      if (
        ((value8 = _targets[value5]),
        (value10 = value8._gsap || Zar(_targets)[value5]._gsap),
        (arg1._ptLookup[value5] = value13 = {}),
        Kar[value10.id] && fY.length && bY(),
        (value14 = value2 === _targets ? value5 : value2.indexOf(value8)),
        value11 &&
          (value12 = new value11()).init(value8, value15 || value4, arg1, value14, value2) !== false &&
          ((arg1._pt = value7 =
            new iX(arg1._pt, value8, value12.name, 0, 1, value12.render, value12, 0, value12.priority)),
          value12._props.forEach(function (item) {
            value13[item] = value7;
          }),
          value12.priority && (value9 = 1)),
        !value11 || value15)
      )
        for (value6 in value4)
          pY[value6] && (value12 = lsr(value6, value4, arg1, value14, value8, value2))
            ? value12.priority && (value9 = 1)
            : (value13[value6] = value7 =
                ssr.call(
                  arg1,
                  value8,
                  value6,
                  `get`,
                  value4[value6],
                  value14,
                  value2,
                  0,
                  vars.stringFilter,
                ));
      arg1._op && arg1._op[value5] && arg1.kill(value8, arg1._op[value5]);
      value3 &&
        arg1._pt &&
        ((tX = arg1),
        aY.killTweensOf(value8, value13, arg1.globalTime(arg2)),
        (value16 = !arg1.parent),
        (tX = 0));
      arg1._pt && lazy && (Kar[value10.id] = 1);
    }
    value9 && ksr(arg1);
    arg1._onInit && arg1._onInit(arg1);
  }
  arg1._onUpdate = onUpdate;
  arg1._initted = (!arg1._op || arg1._pt) && !value16;
  keyframes && arg2 <= 0 && timeline.render(YJ, true, true);
};
var fsr = function (arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
  var value = ((arg1._pt && arg1._ptCache) || (arg1._ptCache = {}))[arg2],
    value2,
    value3,
    value4,
    value5;
  if (!value)
    for (
      value = arg1._ptCache[arg2] = [], value4 = arg1._ptLookup, value5 = arg1._targets.length;
      value5--;

    ) {
      if (((value2 = value4[value5][arg2]), value2 && value2.d && value2.d._pt))
        for (value2 = value2.d._pt; value2 && value2.p !== arg2 && value2.fp !== arg2; )
          value2 = value2._next;
      if (!value2)
        return (
          (usr = 1),
          (arg1.vars[arg2] = `+=0`),
          dsr(arg1, arg7),
          (usr = 0),
          arg8 ? lY(arg2 + ` not eligible for reset`) : 1
        );
      value.push(value2);
    }
  for (value5 = value.length; value5--; )
    ((value3 = value[value5]),
      (value2 = value3._pt || value3),
      (value2.s = (arg4 || arg4 === 0) && !arg5 ? arg4 : value2.s + (arg4 || 0) + arg6 * value2.c),
      (value2.c = arg3 - value2.s),
      value3.e && (value3.e = _Y(arg3) + RY(value3.e)),
      value3.b && (value3.b = value2.s + RY(value3.b)));
};
var psr = function (arg1, arg2) {
  var value = arg1[0] ? hY(arg1[0]).harness : 0,
    value2 = value && value.aliases,
    value3,
    value4,
    value5,
    value6;
  if (!value2) return arg2;
  for (value4 in ((value3 = SY({}, arg2)), value2))
    if (value4 in value3)
      for (value6 = value2[value4].split(`,`), value5 = value6.length; value5--; )
        value3[value6[value5]] = value3[value4];
  return value3;
};
var msr = function (arg1, arg2, arg3, arg4) {
  var value = arg2.ease || arg4 || `power1.inOut`,
    value2,
    value3;
  if (rY(arg2))
    ((value3 = arg3[arg1] || (arg3[arg1] = [])),
      arg2.forEach(function (item, index) {
        return value3.push({
          t: (index / (arg2.length - 1)) * 100,
          v: item,
          e: value,
        });
      }));
  else
    for (value2 in arg2)
      ((value3 = arg3[value2] || (arg3[value2] = [])),
        value2 === `ease` ||
          value3.push({
            t: parseFloat(arg1),
            v: arg2[value2],
            e: value,
          }));
};
var nX = function (arg1, arg2, arg3, arg4, arg5) {
  return QJ(arg1)
    ? arg1.call(arg2, arg3, arg4, arg5)
    : ZJ(arg1) && ~arg1.indexOf(`random(`)
      ? BY(arg1)
      : arg1;
};
var hsr = Xar + `repeat,repeatDelay,yoyo,repeatRefresh,yoyoEase,autoRevert`;
var gsr = {};
gY(hsr + `,id,stagger,delay,duration,paused,scrollTrigger`, function (arg1) {
  return (gsr[arg1] = 1);
});
var rX = (function (arg1) {
  bar(handleAction, arg1);
  function handleAction(arg12, arg2, arg3, arg4) {
    var value2;
    typeof arg2 == `number` && ((arg3.duration = arg2), (arg2 = arg3), (arg3 = null));
    value2 = arg1.call(this, arg4 ? arg2 : wY(arg2)) || this;
    var vars = value2.vars,
      duration = vars.duration,
      delay = vars.delay,
      immediateRender = vars.immediateRender,
      stagger = vars.stagger,
      overwrite = vars.overwrite,
      keyframes = vars.keyframes,
      defaults = vars.defaults,
      scrollTrigger = vars.scrollTrigger,
      yoyoEase = vars.yoyoEase,
      value3 = arg2.parent || aY,
      value4 = (rY(arg12) || Aar(arg12) ? $J(arg12[0]) : `length` in arg2) ? [arg12] : zY(arg12),
      value5,
      value6,
      value7,
      value8,
      value9,
      value10,
      value11,
      value12;
    if (
      ((value2._targets = value4.length
        ? Zar(value4)
        : lY(`GSAP target ` + arg12 + ` not found. https://gsap.com`, !GJ.nullTargetWarn) || []),
      (value2._ptLookup = []),
      (value2._overwrite = overwrite),
      keyframes || stagger || nY(duration) || nY(delay))
    ) {
      if (
        ((arg2 = value2.vars),
        (value5 = value2.timeline =
          new eX({
            data: `nested`,
            defaults: defaults || {},
            targets: value3 && value3.data === `nested` ? value3.vars.targets : value4,
          })),
        value5.kill(),
        (value5.parent = value5._dp = WJ(value2)),
        (value5._start = 0),
        stagger || nY(duration) || nY(delay))
      ) {
        if (((value8 = value4.length), (value11 = stagger && Oor(stagger)), eY(stagger)))
          for (value9 in stagger)
            ~hsr.indexOf(value9) && ((value12 ||= {}), (value12[value9] = stagger[value9]));
        for (value6 = 0; value6 < value8; value6++)
          ((value7 = CY(arg2, gsr)),
            (value7.stagger = 0),
            yoyoEase && (value7.yoyoEase = yoyoEase),
            value12 && SY(value7, value12),
            (value10 = value4[value6]),
            (value7.duration = +nX(duration, WJ(value2), value6, value10, value4)),
            (value7.delay = (+nX(delay, WJ(value2), value6, value10, value4) || 0) - value2._delay),
            !stagger &&
              value8 === 1 &&
              value7.delay &&
              ((value2._delay = delay = value7.delay), (value2._start += delay), (value7.delay = 0)),
            value5.to(value10, value7, value11 ? value11(value6, value10, value4) : 0),
            (value5._ease = XY.none));
        value5.duration() ? (duration = delay = 0) : (value2.timeline = 0);
      } else if (keyframes) {
        wY(
          xY(value5.vars.defaults, {
            ease: `none`,
          }),
        );
        value5._ease = ZY(keyframes.ease || arg2.ease || `none`);
        var number = 0,
          value13,
          value14,
          value15;
        if (rY(keyframes))
          (keyframes.forEach(function (item) {
            return value5.to(value4, item, `>`);
          }),
            value5.duration());
        else {
          for (value9 in ((value7 = {}), keyframes))
            value9 === `ease` ||
              value9 === `easeEach` ||
              msr(value9, keyframes[value9], value7, keyframes.easeEach);
          for (value9 in value7)
            for (
              value13 = value7[value9].sort(function (left, right) {
                return left.t - right.t;
              }),
                number = 0,
                value6 = 0;
              value6 < value13.length;
              value6++
            )
              ((value14 = value13[value6]),
                (value15 = {
                  ease: value14.e,
                  duration: ((value14.t - (value6 ? value13[value6 - 1].t : 0)) / 100) * duration,
                }),
                (value15[value9] = value14.v),
                value5.to(value4, value15, number),
                (number += value15.duration));
          value5.duration() < duration &&
            value5.to(
              {},
              {
                duration: duration - value5.duration(),
              },
            );
        }
      }
      duration || value2.duration((duration = value5.duration()));
    } else value2.timeline = 0;
    overwrite === true && !xar && ((tX = WJ(value2)), aY.killTweensOf(value4), (tX = 0));
    MY(value3, WJ(value2), arg3);
    arg2.reversed && value2.reverse();
    arg2.paused && value2.paused(true);
    (immediateRender ||
      (!duration &&
        !keyframes &&
        value2._start === vY(value3._time) &&
        tY(immediateRender) &&
        uor(WJ(value2)) &&
        value3.data !== `nested`)) &&
      ((value2._tTime = -XJ), value2.render(Math.max(0, -delay) || 0));
    scrollTrigger && mor(WJ(value2), scrollTrigger);
    return value2;
  }
  var value = handleAction.prototype;
  value.render = function (arg12, arg2, arg3) {
    var _time = this._time,
      _tDur = this._tDur,
      _dur = this._dur,
      value2 = arg12 < 0,
      value3 = arg12 > _tDur - XJ && !value2 ? _tDur : arg12 < XJ ? 0 : arg12,
      value4,
      value5,
      value6,
      value7,
      value8,
      value9,
      value10,
      value11,
      value12;
    if (!_dur) vor(this, arg12, arg2, arg3);
    else if (
      value3 !== this._tTime ||
      !arg12 ||
      arg3 ||
      (!this._initted && this._tTime) ||
      (this._startAt && this._zTime < 0 !== value2) ||
      this._lazy
    ) {
      if (((value4 = value3), (value11 = this.timeline), this._repeat)) {
        if (((value7 = _dur + this._rDelay), this._repeat < -1 && value2))
          return this.totalTime(value7 * 100 + arg12, arg2, arg3);
        if (
          ((value4 = vY(value3 % value7)),
          value3 === _tDur
            ? ((value6 = this._repeat), (value4 = _dur))
            : ((value8 = vY(value3 / value7)),
              (value6 = ~~value8),
              value6 && value6 === value8
                ? ((value4 = _dur), value6--)
                : value4 > _dur && (value4 = _dur)),
          (value9 = this._yoyo && value6 & 1),
          value9 && ((value12 = this._yEase), (value4 = _dur - value4)),
          (value8 = OY(this._tTime, value7)),
          value4 === _time && !arg3 && this._initted && value6 === value8)
        )
          return ((this._tTime = value3), this);
        value6 !== value8 &&
          (value11 && this._yEase && tsr(value11, value9),
          this.vars.repeatRefresh &&
            !value9 &&
            !this._lock &&
            value4 !== value7 &&
            this._initted &&
            ((this._lock = arg3 = 1), (this.render(vY(value7 * value6), true).invalidate()._lock = 0)));
      }
      if (!this._initted) {
        if (hor(this, value2 ? arg12 : value4, arg3, arg2, value3)) return ((this._tTime = 0), this);
        if (_time !== this._time && !(arg3 && this.vars.repeatRefresh && value6 !== value8)) return this;
        if (_dur !== this._dur) return this.render(arg12, arg2, arg3);
      }
      if (
        ((this._tTime = value3),
        (this._time = value4),
        !this._act && this._ts && ((this._act = 1), (this._lazy = 0)),
        (this.ratio = value10 = (value12 || this._ease)(value4 / _dur)),
        this._from && (this.ratio = value10 = 1 - value10),
        !_time && value3 && !arg2 && !value8 && (VY(this, `onStart`), this._tTime !== value3))
      )
        return this;
      for (value5 = this._pt; value5; ) (value5.r(value10, value5.d), (value5 = value5._next));
      (value11 &&
        value11.render(
          arg12 < 0 ? arg12 : value11._dur * value11._ease(value4 / this._dur),
          arg2,
          arg3,
        )) ||
        (this._startAt && (this._zTime = arg12));
      this._onUpdate && !arg2 && (value2 && lor(this, arg12, arg2, arg3), VY(this, `onUpdate`));
      this._repeat &&
        value6 !== value8 &&
        this.vars.onRepeat &&
        !arg2 &&
        this.parent &&
        VY(this, `onRepeat`);
      (value3 !== this._tDur && value3) ||
        this._tTime !== value3 ||
        (value2 && !this._onUpdate && lor(this, arg12, true, true),
        (arg12 || !_dur) &&
          ((value3 === this._tDur && this._ts > 0) || (!value3 && this._ts < 0)) &&
          EY(this, 1),
        !arg2 &&
          (!value2 || _time) &&
          (value3 || _time || value9) &&
          (VY(this, value3 === _tDur ? `onComplete` : `onReverseComplete`, true),
          this._prom && !(value3 < _tDur && this.timeScale() > 0) && this._prom()));
    }
    return this;
  };
  value.targets = function () {
    return this._targets;
  };
  value.invalidate = function (arg12) {
    (arg12 && this.vars.runBackwards) || (this._startAt = 0);
    this._pt = this._op = this._onUpdate = this._lazy = this.ratio = 0;
    this._ptLookup = [];
    this.timeline && this.timeline.invalidate(arg12);
    return arg1.prototype.invalidate.call(this, arg12);
  };
  value.resetTo = function (arg12, arg2, arg3, arg4, arg5) {
    qY || JY.wake();
    this._ts || this.play();
    var result = Math.min(this._dur, (this._dp._time - this._start) * this._ts),
      value2;
    this._initted || dsr(this, result);
    value2 = this._ease(result / this._dur);
    return fsr(this, arg12, arg2, arg3, arg4, value2, result, arg5)
      ? this.resetTo(arg12, arg2, arg3, arg4, 1)
      : (jY(this, 0),
        this.parent || sor(this._dp, this, `_first`, `_last`, this._dp._sort ? `_start` : 0),
        this.render(0));
  };
  value.kill = function (arg12, arg2) {
    if ((arg2 === void 0 && (arg2 = `all`), !arg12 && (!arg2 || arg2 === `all`)))
      return (
        (this._lazy = this._pt = 0),
        this.parent ? HY(this) : this.scrollTrigger && this.scrollTrigger.kill(!!qJ),
        this
      );
    if (this.timeline) {
      var result = this.timeline.totalDuration();
      this.timeline.killTweensOf(arg12, arg2, tX && tX.vars.overwrite !== true)._first || HY(this);
      this.parent &&
        result !== this.timeline.totalDuration() &&
        NY(this, (this._dur * this.timeline._tDur) / result, 0, 1);
      return this;
    }
    var _targets = this._targets,
      value2 = arg12 ? zY(arg12) : _targets,
      _ptLookup = this._ptLookup,
      _pt2 = this._pt,
      value3,
      value4,
      value5,
      value6,
      value7,
      value8,
      value9;
    if ((!arg2 || arg2 === `all`) && oor(_targets, value2))
      return (arg2 === `all` && (this._pt = 0), HY(this));
    for (
      value3 = this._op = this._op || [],
        arg2 !== `all` &&
          (ZJ(arg2) &&
            ((value7 = {}),
            gY(arg2, function (arg13) {
              return (value7[arg13] = 1);
            }),
            (arg2 = value7)),
          (arg2 = psr(_targets, arg2))),
        value9 = _targets.length;
      value9--;

    )
      if (~value2.indexOf(_targets[value9]))
        for (value7 in ((value4 = _ptLookup[value9]),
        arg2 === `all`
          ? ((value3[value9] = arg2), (value6 = value4), (value5 = {}))
          : ((value5 = value3[value9] = value3[value9] || {}), (value6 = arg2)),
        value6))
          ((value8 = value4 && value4[value7]),
            value8 &&
              ((`kill` in value8.d && value8.d.kill(value7) !== true) || TY(this, value8, `_pt`),
              delete value4[value7]),
            value5 !== `all` && (value5[value7] = 1));
    this._initted && !this._pt && _pt2 && HY(this);
    return this;
  };
  handleAction.to = function (arg12, arg2) {
    return new handleAction(arg12, arg2, arguments[2]);
  };
  handleAction.from = function (arg12, arg2) {
    return FY(1, arguments);
  };
  handleAction.delayedCall = function (arg12, arg2, arg3, arg4) {
    return new handleAction(arg2, 0, {
      immediateRender: false,
      lazy: false,
      overwrite: false,
      delay: arg12,
      onComplete: arg2,
      onReverseComplete: arg2,
      onCompleteParams: arg3,
      onReverseCompleteParams: arg3,
      callbackScope: arg4,
    });
  };
  handleAction.fromTo = function (arg12, arg2, arg3) {
    return FY(2, arguments);
  };
  handleAction.set = function (arg12, arg2) {
    arg2.duration = 0;
    arg2.repeatDelay || (arg2.repeat = 0);
    return new handleAction(arg12, arg2);
  };
  handleAction.killTweensOf = function (arg12, arg2, arg3) {
    return aY.killTweensOf(arg12, arg2, arg3);
  };
  return handleAction;
})($Y);
(xY(rX.prototype, {
  _targets: [],
  _lazy: 0,
  _startAt: 0,
  _op: 0,
  _onInit: 0,
}),
  gY(`staggerTo,staggerFrom,staggerFromTo`, function (arg1) {
    rX[arg1] = function () {
      var value = new eX(),
        result = Cor.call(arguments, 0);
      result.splice(arg1 === `staggerFromTo` ? 5 : 4, 0, 0);
      return value[arg1].apply(value, result);
    };
  }));
var _sr = function (arg1, arg2, arg3) {
  return (arg1[arg2] = arg3);
};
var vsr = function (arg1, arg2, arg3) {
  return arg1[arg2](arg3);
};
var ysr = function (arg1, arg2, arg3, arg4) {
  return arg1[arg2](arg4.fp, arg3);
};
var bsr = function (arg1, arg2, arg3) {
  return arg1.setAttribute(arg2, arg3);
};
var xsr = function (arg1, arg2) {
  return QJ(arg1[arg2]) ? vsr : Oar(arg1[arg2]) && arg1.setAttribute ? bsr : _sr;
};
var Ssr = function (arg1, arg2) {
  return arg2.set(arg2.t, arg2.p, Math.round((arg2.s + arg2.c * arg1) * 1e6) / 1e6, arg2);
};
var Csr = function (arg1, arg2) {
  return arg2.set(arg2.t, arg2.p, !!(arg2.s + arg2.c * arg1), arg2);
};
var wsr = function (arg1, arg2) {
  var _pt2 = arg2._pt,
    text = ``;
  if (!arg1 && arg2.b) text = arg2.b;
  else if (arg1 === 1 && arg2.e) text = arg2.e;
  else {
    for (; _pt2; )
      ((text =
        _pt2.p +
        (_pt2.m ? _pt2.m(_pt2.s + _pt2.c * arg1) : Math.round((_pt2.s + _pt2.c * arg1) * 1e4) / 1e4) +
        text),
        (_pt2 = _pt2._next));
    text += arg2.c;
  }
  arg2.set(arg2.t, arg2.p, text, arg2);
};
var Tsr = function (arg1, arg2) {
  for (var _pt2 = arg2._pt; _pt2; ) (_pt2.r(arg1, _pt2.d), (_pt2 = _pt2._next));
};
var Esr = function (arg1, arg2, arg3, arg4) {
  for (var _pt2 = this._pt, value; _pt2; )
    ((value = _pt2._next), _pt2.p === arg4 && _pt2.modifier(arg1, arg2, arg3), (_pt2 = value));
};
var Dsr = function (arg1) {
  for (var _pt2 = this._pt, value, value2; _pt2; )
    ((value2 = _pt2._next),
      (_pt2.p === arg1 && !_pt2.op) || _pt2.op === arg1
        ? TY(this, _pt2, `_pt`)
        : _pt2.dep || (value = 1),
      (_pt2 = value2));
  return !value;
};
var Osr = function (arg1, arg2, arg3, arg4) {
  arg4.mSet(arg1, arg2, arg4.m.call(arg4.tween, arg3, arg4.mt), arg4);
};
var ksr = function (arg1) {
  for (var _pt2 = arg1._pt, value, value2, value3, value4; _pt2; ) {
    for (value = _pt2._next, value2 = value3; value2 && value2.pr > _pt2.pr; ) value2 = value2._next;
    (_pt2._prev = value2 ? value2._prev : value4) ? (_pt2._prev._next = _pt2) : (value3 = _pt2);
    (_pt2._next = value2) ? (value2._prev = _pt2) : (value4 = _pt2);
    _pt2 = value;
  }
  arg1._pt = value3;
};
var iX = (function () {
  function handleAction(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    this.t = arg2;
    this.s = arg4;
    this.c = arg5;
    this.p = arg3;
    this.r = arg6 || Ssr;
    this.d = arg7 || this;
    this.set = arg8 || _sr;
    this.pr = arg9 || 0;
    this._next = arg1;
    arg1 && (arg1._prev = this);
  }
  var value = handleAction.prototype;
  value.modifier = function (arg1, arg2, arg3) {
    this.mSet = this.mSet || this.set;
    this.set = Osr;
    this.m = arg1;
    this.mt = arg3;
    this.tween = arg2;
  };
  return handleAction;
})();
(gY(
  Xar +
    `parent,duration,ease,delay,overwrite,runBackwards,startAt,yoyo,immediateRender,repeat,repeatDelay,data,paused,reversed,lazy,callbackScope,stringFilter,id,yoyoEase,stagger,inherit,repeatRefresh,keyframes,autoRevert,scrollTrigger`,
  function (arg1) {
    return (Gar[arg1] = 1);
  },
),
  (sY.TweenMax = sY.TweenLite = rX),
  (sY.TimelineLite = sY.TimelineMax = eX),
  (aY = new eX({
    sortChildren: false,
    defaults: KJ,
    autoRemoveChildren: true,
    id: `root`,
    smoothChildTiming: true,
  })),
  (GJ.stringFilter = Jor));
var aX = [];
var oX = {};
var Asr = [];
var jsr = 0;
var Msr = 0;
var Nsr = function (arg1) {
  return (oX[arg1] || Asr).map(function (item) {
    return item();
  });
};
var Psr = function () {
  var result = Date.now(),
    items = [];
  result - jsr > 2 &&
    (Nsr(`matchMediaInit`),
    aX.forEach(function (item) {
      var queries = item.queries,
        conditions = item.conditions,
        value,
        value2,
        value3,
        value4;
      for (value2 in queries)
        ((value = oY.matchMedia(queries[value2]).matches),
          value && (value3 = 1),
          value !== conditions[value2] && ((conditions[value2] = value), (value4 = 1)));
      value4 && (item.revert(), value3 && items.push(item));
    }),
    Nsr(`matchMediaRevert`),
    items.forEach(function (item) {
      return item.onMatch(item, function (arg1) {
        return item.add(null, arg1);
      });
    }),
    (jsr = result),
    Nsr(`matchMedia`));
};
var Fsr = (function () {
  function handleAction(arg1, arg2) {
    this.selector = arg2 && Eor(arg2);
    this.data = [];
    this._r = [];
    this.isReverted = false;
    this.id = Msr++;
    arg1 && this.add(arg1);
  }
  var value = handleAction.prototype;
  value.add = function (arg1, arg2, arg3) {
    QJ(arg1) && ((arg3 = arg2), (arg2 = arg1), (arg1 = QJ));
    var value2 = this,
      handleAction2 = function () {
        var value3 = JJ,
          selector = value2.selector,
          value4;
        value3 && value3 !== value2 && value3.data.push(value2);
        arg3 && (value2.selector = Eor(arg3));
        JJ = value2;
        value4 = arg2.apply(value2, arguments);
        QJ(value4) && value2._r.push(value4);
        JJ = value3;
        value2.selector = selector;
        value2.isReverted = false;
        return value4;
      };
    value2.last = handleAction2;
    return arg1 === QJ
      ? handleAction2(value2, function (arg12) {
          return value2.add(null, arg12);
        })
      : arg1
        ? (value2[arg1] = handleAction2)
        : handleAction2;
  };
  value.ignore = function (arg1) {
    var value2 = JJ;
    JJ = null;
    arg1(this);
    JJ = value2;
  };
  value.getTweens = function () {
    var items = [];
    this.data.forEach(function (item) {
      return item instanceof handleAction
        ? items.push.apply(items, item.getTweens())
        : item instanceof rX && !(item.parent && item.parent.data === `nested`) && items.push(item);
    });
    return items;
  };
  value.clear = function () {
    this._r.length = this.data.length = 0;
  };
  value.kill = function (arg1, arg2) {
    var value2 = this;
    if (
      (arg1
        ? (function () {
            for (var tweens = value2.getTweens(), value4 = value2.data.length, value5; value4--; )
              ((value5 = value2.data[value4]),
                value5.data === `isFlip` &&
                  (value5.revert(),
                  value5.getChildren(true, true, false).forEach(function (item) {
                    return tweens.splice(tweens.indexOf(item), 1);
                  })));
            for (
              tweens
                .map(function (item) {
                  return {
                    g:
                      item._dur || item._delay || (item._sat && !item._sat.vars.immediateRender)
                        ? item.globalTime(0)
                        : -1 / 0,
                    t: item,
                  };
                })
                .sort(function (left, right) {
                  return right.g - left.g || -1 / 0;
                })
                .forEach(function (item) {
                  return item.t.revert(arg1);
                }),
                value4 = value2.data.length;
              value4--;

            )
              ((value5 = value2.data[value4]),
                value5 instanceof eX
                  ? value5.data !== `nested` &&
                    (value5.scrollTrigger && value5.scrollTrigger.revert(), value5.kill())
                  : !(value5 instanceof rX) && value5.revert && value5.revert(arg1));
            value2._r.forEach(function (item) {
              return item(arg1, value2);
            });
            value2.isReverted = true;
          })()
        : this.data.forEach(function (item) {
            return item.kill && item.kill();
          }),
      this.clear(),
      arg2)
    )
      for (var value3 = aX.length; value3--; ) aX[value3].id === this.id && aX.splice(value3, 1);
  };
  value.revert = function (arg1) {
    this.kill(arg1 || {});
  };
  return handleAction;
})();
var Isr = (function () {
  function handleAction(arg1) {
    this.contexts = [];
    this.scope = arg1;
    JJ && JJ.data.push(this);
  }
  var value = handleAction.prototype;
  value.add = function (arg1, arg2, arg3) {
    eY(arg1) ||
      (arg1 = {
        matches: arg1,
      });
    var value2 = new Fsr(0, arg3 || this.scope),
      value3 = (value2.conditions = {}),
      value4,
      value5,
      value6;
    for (value5 in (JJ && !value2.selector && (value2.selector = JJ.selector),
    this.contexts.push(value2),
    (arg2 = value2.add(`onMatch`, arg2)),
    (value2.queries = arg1),
    arg1))
      value5 === `all`
        ? (value6 = 1)
        : ((value4 = oY.matchMedia(arg1[value5])),
          value4 &&
            (aX.indexOf(value2) < 0 && aX.push(value2),
            (value3[value5] = value4.matches) && (value6 = 1),
            value4.addListener ? value4.addListener(Psr) : value4.addEventListener(`change`, Psr)));
    value6 &&
      arg2(value2, function (arg12) {
        return value2.add(null, arg12);
      });
    return this;
  };
  value.revert = function (arg1) {
    this.kill(arg1 || {});
  };
  value.kill = function (arg1) {
    this.contexts.forEach(function (item) {
      return item.kill(arg1, true);
    });
  };
  return handleAction;
})();
var sX = {
  registerPlugin: function () {
    [...arguments].forEach(function (item) {
      return Hor(item);
    });
  },
  timeline: function (arg1) {
    return new eX(arg1);
  },
  getTweensOf: function (arg1, arg2) {
    return aY.getTweensOf(arg1, arg2);
  },
  getProperty: function (arg1, arg2, arg3, arg4) {
    ZJ(arg1) && (arg1 = zY(arg1)[0]);
    var get2 = hY(arg1 || {}).get,
      value = arg3 ? ror : nor;
    arg3 === `native` && (arg3 = ``);
    return (
      arg1 &&
      (arg2
        ? value(((pY[arg2] && pY[arg2].get) || get2)(arg1, arg2, arg3, arg4))
        : function (arg12, arg22, arg32) {
            return value(((pY[arg12] && pY[arg12].get) || get2)(arg1, arg12, arg22, arg32));
          })
    );
  },
  quickSetter: function (arg1, arg2, arg3) {
    if (((arg1 = zY(arg1)), arg1.length > 1)) {
      var result = arg1.map(function (item) {
          return cX.quickSetter(item, arg2, arg3);
        }),
        value = result.length;
      return function (arg12) {
        for (var value5 = value; value5--; ) result[value5](arg12);
      };
    }
    arg1 = arg1[0] || {};
    var value2 = pY[arg2],
      result2 = hY(arg1),
      value3 = (result2.harness && (result2.harness.aliases || {})[arg2]) || arg2,
      value4 = value2
        ? function (arg12) {
            var hasOwn2 = new value2();
            UY._pt = 0;
            hasOwn2.init(arg1, arg3 ? arg12 + arg3 : arg12, UY, 0, [arg1]);
            hasOwn2.render(1, hasOwn2);
            UY._pt && Tsr(1, UY);
          }
        : result2.set(arg1, value3);
    return value2
      ? value4
      : function (arg12) {
          return value4(arg1, value3, arg3 ? arg12 + arg3 : arg12, result2, 1);
        };
  },
  quickTo: function (arg1, arg2, arg3) {
    var value,
      result = cX.to(
        arg1,
        xY(
          ((value = {}), (value[arg2] = `+=0.1`), (value.paused = true), (value.stagger = 0), value),
          arg3 || {},
        ),
      ),
      handleAction = function (arg12, arg22, arg32) {
        return result.resetTo(arg2, arg12, arg22, arg32);
      };
    handleAction.tween = result;
    return handleAction;
  },
  isTweening: function (arg1) {
    return aY.getTweensOf(arg1, true).length > 0;
  },
  defaults: function (arg1) {
    arg1 && arg1.ease && (arg1.ease = ZY(arg1.ease, KJ.ease));
    return aor(KJ, arg1 || {});
  },
  config: function (arg1) {
    return aor(GJ, arg1 || {});
  },
  registerEffect: function (arg1) {
    var name = arg1.name,
      effect = arg1.effect,
      plugins = arg1.plugins,
      defaults = arg1.defaults,
      extendTimeline = arg1.extendTimeline;
    (plugins || ``).split(`,`).forEach(function (item) {
      return item && !pY[item] && !sY[item] && lY(name + ` effect requires ` + item + ` plugin.`);
    });
    Jar[name] = function (arg12, arg2, arg3) {
      return effect(zY(arg12), xY(arg2 || {}, defaults), arg3);
    };
    extendTimeline &&
      (eX.prototype[name] = function (arg12, arg2, arg3) {
        return this.add(Jar[name](arg12, eY(arg2) ? arg2 : (arg3 = arg2) && {}, this), arg3);
      });
  },
  registerEase: function (arg1, arg2) {
    XY[arg1] = ZY(arg2);
  },
  parseEase: function (arg1, arg2) {
    return arguments.length ? ZY(arg1, arg2) : XY;
  },
  getById: function (arg1) {
    return aY.getById(arg1);
  },
  exportRoot: function (arg1, arg2) {
    arg1 === void 0 && (arg1 = {});
    var value = new eX(arg1),
      value2,
      value3;
    for (
      value.smoothChildTiming = tY(arg1.smoothChildTiming),
        aY.remove(value),
        value._dp = 0,
        value._time = value._tTime = aY._time,
        value2 = aY._first;
      value2;

    )
      ((value3 = value2._next),
        (arg2 ||
          !(!value2._dur && value2 instanceof rX && value2.vars.onComplete === value2._targets[0])) &&
          MY(value, value2, value2._start - value2._delay),
        (value2 = value3));
    MY(aY, value, 0);
    return value;
  },
  context: function (arg1, arg2) {
    return arg1 ? new Fsr(arg1, arg2) : JJ;
  },
  matchMedia: function (arg1) {
    return new Isr(arg1);
  },
  matchMediaRefresh: function () {
    return (
      aX.forEach(function (item) {
        var conditions = item.conditions,
          value,
          value2;
        for (value2 in conditions) conditions[value2] && ((conditions[value2] = false), (value = 1));
        value && item.revert();
      }) || Psr()
    );
  },
  addEventListener: function (arg1, arg2) {
    var value = oX[arg1] || (oX[arg1] = []);
    ~value.indexOf(arg2) || value.push(arg2);
  },
  removeEventListener: function (arg1, arg2) {
    var value = oX[arg1],
      value2 = value && value.indexOf(arg2);
    value2 >= 0 && value.splice(value2, 1);
  },
  utils: {
    wrap: Ior,
    wrapYoyo: Lor,
    distribute: Oor,
    random: jor,
    snap: Aor,
    normalize: Por,
    getUnit: RY,
    clamp: Sor,
    splitColor: Wor,
    toArray: zY,
    selector: Eor,
    mapRange: Ror,
    pipe: Mor,
    unitize: Nor,
    interpolate: zor,
    shuffle: Dor,
  },
  install: Bar,
  effects: Jar,
  ticker: JY,
  updateRoot: eX.updateRoot,
  plugins: pY,
  globalTimeline: aY,
  core: {
    PropTween: iX,
    globals: Har,
    Tween: rX,
    Timeline: eX,
    Animation: $Y,
    getCache: hY,
    _removeLinkedListItem: TY,
    reverting: function () {
      return qJ;
    },
    context: function (arg1) {
      arg1 && JJ && (JJ.data.push(arg1), (arg1._ctx = JJ));
      return JJ;
    },
    suppressOverwrites: function (arg1) {
      return (xar = arg1);
    },
  },
};
(gY(`to,from,fromTo,delayedCall,set,killTweensOf`, function (arg1) {
  return (sX[arg1] = rX[arg1]);
}),
  JY.add(eX.updateRoot),
  (UY = sX.to(
    {},
    {
      duration: 0,
    },
  )));
var Lsr = function (arg1, arg2) {
  for (var _pt2 = arg1._pt; _pt2 && _pt2.p !== arg2 && _pt2.op !== arg2 && _pt2.fp !== arg2; )
    _pt2 = _pt2._next;
  return _pt2;
};
var Rsr = function (arg1, arg2) {
  var _targets = arg1._targets,
    value,
    value2,
    value3;
  for (value in arg2)
    for (value2 = _targets.length; value2--; )
      ((value3 = arg1._ptLookup[value2][value]),
        (value3 &&= value3.d) &&
          (value3._pt && (value3 = Lsr(value3, value)),
          value3 && value3.modifier && value3.modifier(arg2[value], arg1, _targets[value2], value)));
};
var zsr = function (arg1, arg2) {
  return {
    name: arg1,
    headless: 1,
    rawVars: 1,
    init: function (arg12, arg22, arg3) {
      arg3._onInit = function (arg13) {
        var value, value2;
        if (
          (ZJ(arg22) &&
            ((value = {}),
            gY(arg22, function (arg14) {
              return (value[arg14] = 1);
            }),
            (arg22 = value)),
          arg2)
        ) {
          for (value2 in ((value = {}), arg22)) value[value2] = arg2(arg22[value2]);
          arg22 = value;
        }
        Rsr(arg13, arg22);
      };
    },
  };
};
var cX =
  sX.registerPlugin(
    {
      name: `attr`,
      init: function (arg1, arg2, arg3, arg4, arg5) {
        var value, value2, value3;
        for (value in ((this.tween = arg3), arg2))
          ((value3 = arg1.getAttribute(value) || ``),
            (value2 = this.add(
              arg1,
              `setAttribute`,
              (value3 || 0) + ``,
              arg2[value],
              arg4,
              arg5,
              0,
              0,
              value,
            )),
            (value2.op = value),
            (value2.b = value3),
            this._props.push(value));
      },
      render: function (arg1, arg2) {
        for (var _pt2 = arg2._pt; _pt2; )
          (qJ ? _pt2.set(_pt2.t, _pt2.p, _pt2.b, _pt2) : _pt2.r(arg1, _pt2.d), (_pt2 = _pt2._next));
      },
    },
    {
      name: `endArray`,
      headless: 1,
      init: function (arg1, arg2) {
        for (var value = arg2.length; value--; )
          this.add(arg1, value, arg1[value] || 0, arg2[value], 0, 0, 0, 0, 0, 1);
      },
    },
    zsr(`roundProps`, kor),
    zsr(`modifiers`),
    zsr(`snap`, Aor),
  ) || sX;
((rX.version = eX.version = cX.version = `3.13.0`),
  (zar = 1),
  kar() && YY(),
  XY.Power0,
  XY.Power1,
  XY.Power2,
  XY.Power3,
  XY.Power4,
  XY.Linear,
  XY.Quad,
  XY.Cubic,
  XY.Quart,
  XY.Quint,
  XY.Strong,
  XY.Elastic,
  XY.Back,
  XY.SteppedEase,
  XY.Bounce,
  XY.Sine,
  XY.Expo,
  XY.Circ);
var Bsr;
var lX;
var uX;
var Vsr;
var dX;
var Hsr;
var Usr;
var Wsr = function () {
  return typeof window < `u`;
};
var fX = {};
var pX = 180 / Math.PI;
var mX = Math.PI / 180;
var hX = Math.atan2;
var Gsr = 1e8;
var Ksr = /([A-Z])/g;
var qsr = /(left|right|width|margin|padding|x)/i;
var Jsr = /[\s,\(]\S/;
var gX = {
  autoAlpha: `opacity,visibility`,
  scale: `scaleX,scaleY`,
  alpha: `opacity`,
};
var Ysr = function (arg1, arg2) {
  return arg2.set(arg2.t, arg2.p, Math.round((arg2.s + arg2.c * arg1) * 1e4) / 1e4 + arg2.u, arg2);
};
var Xsr = function (arg1, arg2) {
  return arg2.set(
    arg2.t,
    arg2.p,
    arg1 === 1 ? arg2.e : Math.round((arg2.s + arg2.c * arg1) * 1e4) / 1e4 + arg2.u,
    arg2,
  );
};
var Zsr = function (arg1, arg2) {
  return arg2.set(
    arg2.t,
    arg2.p,
    arg1 ? Math.round((arg2.s + arg2.c * arg1) * 1e4) / 1e4 + arg2.u : arg2.b,
    arg2,
  );
};
var Qsr = function (arg1, arg2) {
  var value = arg2.s + arg2.c * arg1;
  arg2.set(arg2.t, arg2.p, ~~(value + (value < 0 ? -0.5 : 0.5)) + arg2.u, arg2);
};
var $sr = function (arg1, arg2) {
  return arg2.set(arg2.t, arg2.p, arg1 ? arg2.e : arg2.b, arg2);
};
var ecr = function (arg1, arg2) {
  return arg2.set(arg2.t, arg2.p, arg1 === 1 ? arg2.e : arg2.b, arg2);
};
var tcr = function (arg1, arg2, arg3) {
  return (arg1.style[arg2] = arg3);
};
var ncr = function (arg1, arg2, arg3) {
  return arg1.style.setProperty(arg2, arg3);
};
var rcr = function (arg1, arg2, arg3) {
  return (arg1._gsap[arg2] = arg3);
};
var icr = function (arg1, arg2, arg3) {
  return (arg1._gsap.scaleX = arg1._gsap.scaleY = arg3);
};
var acr = function (arg1, arg2, arg3, arg4, arg5) {
  var _gsap = arg1._gsap;
  _gsap.scaleX = _gsap.scaleY = arg3;
  _gsap.renderTransform(arg5, _gsap);
};
var ocr = function (arg1, arg2, arg3, arg4, arg5) {
  var _gsap = arg1._gsap;
  _gsap[arg2] = arg3;
  _gsap.renderTransform(arg5, _gsap);
};
var _X = `transform`;
var vX = _X + `Origin`;
var scr = function value(arg1, arg2) {
  var value2 = this,
    target = this.target,
    style = target.style,
    _gsap = target._gsap;
  if (arg1 in fX && style) {
    if (((this.tfm = this.tfm || {}), arg1 !== `transform`))
      ((arg1 = gX[arg1] || arg1),
        ~arg1.indexOf(`,`)
          ? arg1.split(`,`).forEach(function (item) {
              return (value2.tfm[item] = wX(target, item));
            })
          : (this.tfm[arg1] = _gsap.x ? _gsap[arg1] : wX(target, arg1)),
        arg1 === vX && (this.tfm.zOrigin = _gsap.zOrigin));
    else
      return gX.transform.split(`,`).forEach(function (item) {
        return value.call(value2, item, arg2);
      });
    if (this.props.indexOf(_X) >= 0) return;
    _gsap.svg && ((this.svgo = target.getAttribute(`data-svg-origin`)), this.props.push(vX, arg2, ``));
    arg1 = _X;
  }
  (style || arg2) && this.props.push(arg1, arg2, style[arg1]);
};
var ccr = function (arg1) {
  arg1.translate &&
    (arg1.removeProperty(`translate`), arg1.removeProperty(`scale`), arg1.removeProperty(`rotate`));
};
var lcr = function () {
  for (
    var value = this.props,
      target = this.target,
      style = target.style,
      _gsap = target._gsap,
      number = 0,
      value2;
    number < value.length;
    number += 3
  )
    value[number + 1]
      ? value[number + 1] === 2
        ? target[value[number]](value[number + 2])
        : (target[value[number]] = value[number + 2])
      : value[number + 2]
        ? (style[value[number]] = value[number + 2])
        : style.removeProperty(
            value[number].substr(0, 2) === `--`
              ? value[number]
              : value[number].replace(Ksr, `-$1`).toLowerCase(),
          );
  if (this.tfm) {
    for (value2 in this.tfm) _gsap[value2] = this.tfm[value2];
    _gsap.svg && (_gsap.renderTransform(), target.setAttribute(`data-svg-origin`, this.svgo || ``));
    number = Usr();
    (number && number.isStart) ||
      style[_X] ||
      (ccr(style),
      _gsap.zOrigin &&
        style[vX] &&
        ((style[vX] += ` ` + _gsap.zOrigin + `px`), (_gsap.zOrigin = 0), _gsap.renderTransform()),
      (_gsap.uncache = 1));
  }
};
var ucr = function (arg1, arg2) {
  var options = {
    target: arg1,
    props: [],
    revert: lcr,
    save: scr,
  };
  arg1._gsap || cX.core.getCache(arg1);
  arg2 &&
    arg1.style &&
    arg1.nodeType &&
    arg2.split(`,`).forEach(function (item) {
      return options.save(item);
    });
  return options;
};
var dcr;
var fcr = function (arg1, arg2) {
  var value = lX.createElementNS
    ? lX.createElementNS((arg2 || `http://www.w3.org/1999/xhtml`).replace(/^https/, `http`), arg1)
    : lX.createElement(arg1);
  return value && value.style ? value : lX.createElement(arg1);
};
var yX = function value(arg1, arg2, arg3) {
  var result = getComputedStyle(arg1);
  return (
    result[arg2] ||
    result.getPropertyValue(arg2.replace(Ksr, `-$1`).toLowerCase()) ||
    result.getPropertyValue(arg2) ||
    (!arg3 && value(arg1, bX(arg2) || arg2, 1)) ||
    ``
  );
};
var pcr = `O,Moz,ms,Ms,Webkit`.split(`,`);
var bX = function (arg1, arg2, arg3) {
  var style = (arg2 || dX).style,
    number = 5;
  if (arg1 in style && !arg3) return arg1;
  for (
    arg1 = arg1.charAt(0).toUpperCase() + arg1.substr(1);
    number-- && !(pcr[number] + arg1 in style);

  );
  return number < 0 ? null : (number === 3 ? `ms` : number >= 0 ? pcr[number] : ``) + arg1;
};
var mcr = function () {
  Wsr() &&
    window.document &&
    ((Bsr = window),
    (lX = Bsr.document),
    (uX = lX.documentElement),
    (dX = fcr(`div`) || {
      style: {},
    }),
    fcr(`div`),
    (_X = bX(_X)),
    (vX = _X + `Origin`),
    (dX.style.cssText = `border-width:0;line-height:0;position:absolute;padding:0`),
    (dcr = !!bX(`perspective`)),
    (Usr = cX.core.reverting),
    (Vsr = 1));
};
var hcr = function (arg1) {
  var ownerSVGElement = arg1.ownerSVGElement,
    result = fcr(
      `svg`,
      (ownerSVGElement && ownerSVGElement.getAttribute(`xmlns`)) || `http://www.w3.org/2000/svg`,
    ),
    result2 = arg1.cloneNode(true),
    value;
  result2.style.display = `block`;
  result.appendChild(result2);
  uX.appendChild(result);
  try {
    value = result2.getBBox();
  } catch {}
  result.removeChild(result2);
  uX.removeChild(result);
  return value;
};
var gcr = function (arg1, arg2) {
  for (var value = arg2.length; value--; )
    if (arg1.hasAttribute(arg2[value])) return arg1.getAttribute(arg2[value]);
};
var _cr = function (arg1) {
  var value, value2;
  try {
    value = arg1.getBBox();
  } catch {
    value = hcr(arg1);
    value2 = 1;
  }
  (value && (value.width || value.height)) || value2 || (value = hcr(arg1));
  return value && !value.width && !value.x && !value.y
    ? {
        x: +gcr(arg1, [`x`, `cx`, `x1`]) || 0,
        y: +gcr(arg1, [`y`, `cy`, `y1`]) || 0,
        width: 0,
        height: 0,
      }
    : value;
};
var vcr = function (arg1) {
  return !(!arg1.getCTM || (arg1.parentNode && !arg1.ownerSVGElement) || !_cr(arg1));
};
var xX = function (arg1, arg2) {
  if (arg2) {
    var style = arg1.style,
      value;
    arg2 in fX && arg2 !== vX && (arg2 = _X);
    style.removeProperty
      ? ((value = arg2.substr(0, 2)),
        (value === `ms` || arg2.substr(0, 6) === `webkit`) && (arg2 = `-` + arg2),
        style.removeProperty(value === `--` ? arg2 : arg2.replace(Ksr, `-$1`).toLowerCase()))
      : style.removeAttribute(arg2);
  }
};
var SX = function (arg1, arg2, arg3, arg4, arg5, arg6) {
  var value = new iX(arg1._pt, arg2, arg3, 0, 1, arg6 ? ecr : $sr);
  arg1._pt = value;
  value.b = arg4;
  value.e = arg5;
  arg1._props.push(arg3);
  return value;
};
var ycr = {
  deg: 1,
  rad: 1,
  turn: 1,
};
var bcr = {
  grid: 1,
  flex: 1,
};
var CX = function value(arg1, arg2, arg3, arg4) {
  var value2 = parseFloat(arg3) || 0,
    value3 = (arg3 + ``).trim().substr((value2 + ``).length) || `px`,
    style = dX.style,
    result = qsr.test(arg2),
    value4 = arg1.tagName.toLowerCase() === `svg`,
    value5 = (value4 ? `client` : `offset`) + (result ? `Width` : `Height`),
    number = 100,
    value6 = arg4 === `px`,
    value7 = arg4 === `%`,
    value8,
    value9,
    value10,
    value11;
  if (arg4 === value3 || !value2 || ycr[arg4] || ycr[value3]) return value2;
  if (
    (value3 !== `px` && !value6 && (value2 = value(arg1, arg2, arg3, `px`)),
    (value11 = arg1.getCTM && vcr(arg1)),
    (value7 || value3 === `%`) && (fX[arg2] || ~arg2.indexOf(`adius`)))
  )
    return (
      (value8 = value11 ? arg1.getBBox()[result ? `width` : `height`] : arg1[value5]),
      _Y(value7 ? (value2 / value8) * number : (value2 / 100) * value8)
    );
  if (
    ((style[result ? `width` : `height`] = number + (value6 ? value3 : arg4)),
    (value9 =
      (arg4 !== `rem` && ~arg2.indexOf(`adius`)) || (arg4 === `em` && arg1.appendChild && !value4)
        ? arg1
        : arg1.parentNode),
    value11 && (value9 = (arg1.ownerSVGElement || {}).parentNode),
    (value9 && value9 !== lX && value9.appendChild) || (value9 = lX.body),
    (value10 = value9._gsap),
    value10 && value7 && value10.width && result && value10.time === JY.time && !value10.uncache)
  )
    return _Y((value2 / value10.width) * number);
  if (value7 && (arg2 === `height` || arg2 === `width`)) {
    var value12 = arg1.style[arg2];
    arg1.style[arg2] = number + arg4;
    value8 = arg1[value5];
    value12 ? (arg1.style[arg2] = value12) : xX(arg1, arg2);
  } else
    ((value7 || value3 === `%`) &&
      !bcr[yX(value9, `display`)] &&
      (style.position = yX(arg1, `position`)),
      value9 === arg1 && (style.position = `static`),
      value9.appendChild(dX),
      (value8 = dX[value5]),
      value9.removeChild(dX),
      (style.position = `absolute`));
  result &&
    value7 &&
    ((value10 = hY(value9)), (value10.time = JY.time), (value10.width = value9[value5]));
  return _Y(value6 ? (value8 * value2) / number : value8 && value2 ? (number / value8) * value2 : 0);
};
var wX = function (arg1, arg2, arg3, arg4) {
  var value;
  Vsr || mcr();
  arg2 in gX &&
    arg2 !== `transform` &&
    ((arg2 = gX[arg2]), ~arg2.indexOf(`,`) && (arg2 = arg2.split(`,`)[0]));
  fX[arg2] && arg2 !== `transform`
    ? ((value = DX(arg1, arg4)),
      (value =
        arg2 === `transformOrigin`
          ? value.svg
            ? value.origin
            : OX(yX(arg1, vX)) + ` ` + value.zOrigin + `px`
          : value[arg2]))
    : ((value = arg1.style[arg2]),
      (!value || value === `auto` || arg4 || ~(value + ``).indexOf(`calc(`)) &&
        (value =
          (TX[arg2] && TX[arg2](arg1, arg2, arg3)) ||
          yX(arg1, arg2) ||
          Qar(arg1, arg2) ||
          +(arg2 === `opacity`)));
  return arg3 && !~(value + ``).trim().indexOf(` `) ? CX(arg1, arg2, value, arg3) + arg3 : value;
};
var xcr = function (arg1, arg2, arg3, arg4) {
  if (!arg3 || arg3 === `none`) {
    var result = bX(arg2, arg1, 1),
      value = result && yX(arg1, result, 1);
    value && value !== arg3
      ? ((arg2 = result), (arg3 = value))
      : arg2 === `borderColor` && (arg3 = yX(arg1, `borderTopColor`));
  }
  var value2 = new iX(this._pt, arg1.style, arg2, 0, 1, wsr),
    number = 0,
    number2 = 0,
    value3,
    value4,
    value5,
    value6,
    value7,
    value8,
    value9,
    value10,
    value11,
    value12,
    value13,
    value14;
  if (
    ((value2.b = arg3),
    (value2.e = arg4),
    (arg3 += ``),
    (arg4 += ``),
    arg4.substring(0, 6) === `var(--` && (arg4 = yX(arg1, arg4.substring(4, arg4.indexOf(`)`)))),
    arg4 === `auto` &&
      ((value8 = arg1.style[arg2]),
      (arg1.style[arg2] = arg4),
      (arg4 = yX(arg1, arg2) || arg4),
      value8 ? (arg1.style[arg2] = value8) : xX(arg1, arg2)),
    (value3 = [arg3, arg4]),
    Jor(value3),
    (arg3 = value3[0]),
    (arg4 = value3[1]),
    (value5 = arg3.match(iY) || []),
    (value14 = arg4.match(iY) || []),
    value14.length)
  ) {
    for (; (value4 = iY.exec(arg4)); )
      ((value9 = value4[0]),
        (value11 = arg4.substring(number, value4.index)),
        value7
          ? (value7 = (value7 + 1) % 5)
          : (value11.substr(-5) === `rgba(` || value11.substr(-5) === `hsla(`) && (value7 = 1),
        value9 !== (value8 = value5[number2++] || ``) &&
          ((value6 = parseFloat(value8) || 0),
          (value13 = value8.substr((value6 + ``).length)),
          value9.charAt(1) === `=` && (value9 = yY(value6, value9) + value13),
          (value10 = parseFloat(value9)),
          (value12 = value9.substr((value10 + ``).length)),
          (number = iY.lastIndex - value12.length),
          value12 ||
            ((value12 = value12 || GJ.units[arg2] || value13),
            number === arg4.length && ((arg4 += value12), (value2.e += value12))),
          value13 !== value12 && (value6 = CX(arg1, arg2, value8, value12) || 0),
          (value2._pt = {
            _next: value2._pt,
            p: value11 || number2 === 1 ? value11 : `,`,
            s: value6,
            c: value10 - value6,
            m: (value7 && value7 < 4) || arg2 === `zIndex` ? Math.round : 0,
          })));
    value2.c = number < arg4.length ? arg4.substring(number, arg4.length) : ``;
  } else value2.r = arg2 === `display` && arg4 === `none` ? ecr : $sr;
  Par.test(arg4) && (value2.e = 0);
  this._pt = value2;
  return value2;
};
var Scr = {
  top: `0%`,
  bottom: `100%`,
  left: `0%`,
  right: `100%`,
  center: `50%`,
};
var Ccr = function (arg1) {
  var result = arg1.split(` `),
    value = result[0],
    value2 = result[1] || `50%`;
  (value === `top` || value === `bottom` || value2 === `left` || value2 === `right`) &&
    ((arg1 = value), (value = value2), (value2 = arg1));
  result[0] = Scr[value] || value;
  result[1] = Scr[value2] || value2;
  return result.join(` `);
};
var wcr = function (arg1, arg2) {
  if (arg2.tween && arg2.tween._time === arg2.tween._dur) {
    var t = arg2.t,
      style = t.style,
      u = arg2.u,
      _gsap = t._gsap,
      value,
      value2,
      value3;
    if (u === `all` || u === true) ((style.cssText = ``), (value2 = 1));
    else
      for (u = u.split(`,`), value3 = u.length; --value3 > -1; )
        ((value = u[value3]),
          fX[value] && ((value2 = 1), (value = value === `transformOrigin` ? vX : _X)),
          xX(t, value));
    value2 &&
      (xX(t, _X),
      _gsap &&
        (_gsap.svg && t.removeAttribute(`transform`),
        (style.scale = style.rotate = style.translate = `none`),
        DX(t, 1),
        (_gsap.uncache = 1),
        ccr(style)));
  }
};
var TX = {
  clearProps: function (arg1, arg2, arg3, arg4, arg5) {
    if (arg5.data !== `isFromStart`) {
      var value = (arg1._pt = new iX(arg1._pt, arg2, arg3, 0, 0, wcr));
      value.u = arg4;
      value.pr = -10;
      value.tween = arg5;
      arg1._props.push(arg3);
      return 1;
    }
  },
};
var EX = [1, 0, 0, 1, 0, 0];
var Tcr = {};
var Ecr = function (arg1) {
  return arg1 === `matrix(1, 0, 0, 1, 0, 0)` || arg1 === `none` || !arg1;
};
var Dcr = function (arg1) {
  var result = yX(arg1, _X);
  return Ecr(result) ? EX : result.substr(7).match(Mar).map(_Y);
};
var Ocr = function (arg1, arg2) {
  var value = arg1._gsap || hY(arg1),
    style = arg1.style,
    result = Dcr(arg1),
    value2,
    value3,
    value4,
    value5;
  return value.svg && arg1.getAttribute(`transform`)
    ? ((value4 = arg1.transform.baseVal.consolidate().matrix),
      (result = [value4.a, value4.b, value4.c, value4.d, value4.e, value4.f]),
      result.join(`,`) === `1,0,0,1,0,0` ? EX : result)
    : (result === EX &&
        !arg1.offsetParent &&
        arg1 !== uX &&
        !value.svg &&
        ((value4 = style.display),
        (style.display = `block`),
        (value2 = arg1.parentNode),
        (value2 && (arg1.offsetParent || arg1.getBoundingClientRect().width)) ||
          ((value5 = 1), (value3 = arg1.nextElementSibling), uX.appendChild(arg1)),
        (result = Dcr(arg1)),
        value4 ? (style.display = value4) : xX(arg1, `display`),
        value5 &&
          (value3
            ? value2.insertBefore(arg1, value3)
            : value2
              ? value2.appendChild(arg1)
              : uX.removeChild(arg1))),
      arg2 && result.length > 6
        ? [result[0], result[1], result[4], result[5], result[12], result[13]]
        : result);
};
var kcr = function (arg1, arg2, arg3, arg4, arg5, arg6) {
  var _gsap = arg1._gsap,
    value = arg5 || Ocr(arg1, true),
    value2 = _gsap.xOrigin || 0,
    value3 = _gsap.yOrigin || 0,
    value4 = _gsap.xOffset || 0,
    value5 = _gsap.yOffset || 0,
    value6 = value[0],
    value7 = value[1],
    value8 = value[2],
    value9 = value[3],
    value10 = value[4],
    value11 = value[5],
    result = arg2.split(` `),
    value12 = parseFloat(result[0]) || 0,
    value13 = parseFloat(result[1]) || 0,
    value14,
    value15,
    value16,
    value17;
  arg3
    ? value !== EX &&
      (value15 = value6 * value9 - value7 * value8) &&
      ((value16 =
        (value9 / value15) * value12 +
        value13 * (-value8 / value15) +
        (value8 * value11 - value9 * value10) / value15),
      (value17 =
        value12 * (-value7 / value15) +
        (value6 / value15) * value13 -
        (value6 * value11 - value7 * value10) / value15),
      (value12 = value16),
      (value13 = value17))
    : ((value14 = _cr(arg1)),
      (value12 = value14.x + (~result[0].indexOf(`%`) ? (value12 / 100) * value14.width : value12)),
      (value13 =
        value14.y +
        (~(result[1] || result[0]).indexOf(`%`) ? (value13 / 100) * value14.height : value13)));
  arg4 || (arg4 !== false && _gsap.smooth)
    ? ((value10 = value12 - value2),
      (value11 = value13 - value3),
      (_gsap.xOffset = value4 + (value10 * value6 + value11 * value8) - value10),
      (_gsap.yOffset = value5 + (value10 * value7 + value11 * value9) - value11))
    : (_gsap.xOffset = _gsap.yOffset = 0);
  _gsap.xOrigin = value12;
  _gsap.yOrigin = value13;
  _gsap.smooth = !!arg4;
  _gsap.origin = arg2;
  _gsap.originIsAbsolute = !!arg3;
  arg1.style[vX] = `0px 0px`;
  arg6 &&
    (SX(arg6, _gsap, `xOrigin`, value2, value12),
    SX(arg6, _gsap, `yOrigin`, value3, value13),
    SX(arg6, _gsap, `xOffset`, value4, _gsap.xOffset),
    SX(arg6, _gsap, `yOffset`, value5, _gsap.yOffset));
  arg1.setAttribute(`data-svg-origin`, value12 + ` ` + value13);
};
var DX = function (arg1, arg2) {
  var value = arg1._gsap || new asr(arg1);
  if (`x` in value && !arg2 && !value.uncache) return value;
  var style = arg1.style,
    value2 = value.scaleX < 0,
    text = `px`,
    text2 = `deg`,
    result = getComputedStyle(arg1),
    value3 = yX(arg1, vX) || `0`,
    value4 = (value5 = value6 = value9 = value10 = value11 = value12 = value13 = value14 = 0),
    value5,
    value6,
    value7 = (value8 = 1),
    value8,
    value9,
    value10,
    value11,
    value12,
    value13,
    value14,
    value15,
    value16,
    value17,
    value18,
    value19,
    value20,
    value21,
    value22,
    value23,
    value24,
    value25,
    value26,
    value27,
    value28,
    value29,
    value30,
    value31,
    value32,
    value33,
    value34,
    value35;
  value.svg = !!(arg1.getCTM && vcr(arg1));
  result.translate &&
    ((result.translate !== `none` || result.scale !== `none` || result.rotate !== `none`) &&
      (style[_X] =
        (result.translate === `none`
          ? ``
          : `translate3d(` + (result.translate + ` 0 0`).split(` `).slice(0, 3).join(`, `) + `) `) +
        (result.rotate === `none` ? `` : `rotate(` + result.rotate + `) `) +
        (result.scale === `none` ? `` : `scale(` + result.scale.split(` `).join(`,`) + `) `) +
        (result[_X] === `none` ? `` : result[_X])),
    (style.scale = style.rotate = style.translate = `none`));
  value17 = Ocr(arg1, value.svg);
  value.svg &&
    (value.uncache
      ? ((value28 = arg1.getBBox()),
        (value3 = value.xOrigin - value28.x + `px ` + (value.yOrigin - value28.y) + `px`),
        (value27 = ``))
      : (value27 = !arg2 && arg1.getAttribute(`data-svg-origin`)),
    kcr(arg1, value27 || value3, !!value27 || value.originIsAbsolute, value.smooth !== false, value17));
  value15 = value.xOrigin || 0;
  value16 = value.yOrigin || 0;
  value17 !== EX &&
    ((value21 = value17[0]),
    (value22 = value17[1]),
    (value23 = value17[2]),
    (value24 = value17[3]),
    (value4 = value25 = value17[4]),
    (value5 = value26 = value17[5]),
    value17.length === 6
      ? ((value7 = Math.sqrt(value21 * value21 + value22 * value22)),
        (value8 = Math.sqrt(value24 * value24 + value23 * value23)),
        (value9 = value21 || value22 ? hX(value22, value21) * pX : 0),
        (value12 = value23 || value24 ? hX(value23, value24) * pX + value9 : 0),
        value12 && (value8 *= Math.abs(Math.cos(value12 * mX))),
        value.svg &&
          ((value4 -= value15 - (value15 * value21 + value16 * value23)),
          (value5 -= value16 - (value15 * value22 + value16 * value24))))
      : ((value35 = value17[6]),
        (value33 = value17[7]),
        (value30 = value17[8]),
        (value31 = value17[9]),
        (value32 = value17[10]),
        (value34 = value17[11]),
        (value4 = value17[12]),
        (value5 = value17[13]),
        (value6 = value17[14]),
        (value18 = hX(value35, value32)),
        (value10 = value18 * pX),
        value18 &&
          ((value19 = Math.cos(-value18)),
          (value20 = Math.sin(-value18)),
          (value27 = value25 * value19 + value30 * value20),
          (value28 = value26 * value19 + value31 * value20),
          (value29 = value35 * value19 + value32 * value20),
          (value30 = value25 * -value20 + value30 * value19),
          (value31 = value26 * -value20 + value31 * value19),
          (value32 = value35 * -value20 + value32 * value19),
          (value34 = value33 * -value20 + value34 * value19),
          (value25 = value27),
          (value26 = value28),
          (value35 = value29)),
        (value18 = hX(-value23, value32)),
        (value11 = value18 * pX),
        value18 &&
          ((value19 = Math.cos(-value18)),
          (value20 = Math.sin(-value18)),
          (value27 = value21 * value19 - value30 * value20),
          (value28 = value22 * value19 - value31 * value20),
          (value29 = value23 * value19 - value32 * value20),
          (value34 = value24 * value20 + value34 * value19),
          (value21 = value27),
          (value22 = value28),
          (value23 = value29)),
        (value18 = hX(value22, value21)),
        (value9 = value18 * pX),
        value18 &&
          ((value19 = Math.cos(value18)),
          (value20 = Math.sin(value18)),
          (value27 = value21 * value19 + value22 * value20),
          (value28 = value25 * value19 + value26 * value20),
          (value22 = value22 * value19 - value21 * value20),
          (value26 = value26 * value19 - value25 * value20),
          (value21 = value27),
          (value25 = value28)),
        value10 &&
          Math.abs(value10) + Math.abs(value9) > 359.9 &&
          ((value10 = value9 = 0), (value11 = 180 - value11)),
        (value7 = _Y(Math.sqrt(value21 * value21 + value22 * value22 + value23 * value23))),
        (value8 = _Y(Math.sqrt(value26 * value26 + value35 * value35))),
        (value18 = hX(value25, value26)),
        (value12 = Math.abs(value18) > 2e-4 ? value18 * pX : 0),
        (value14 = value34 ? 1 / (value34 < 0 ? -value34 : value34) : 0)),
    value.svg &&
      ((value27 = arg1.getAttribute(`transform`)),
      (value.forceCSS = arg1.setAttribute(`transform`, ``) || !Ecr(yX(arg1, _X))),
      value27 && arg1.setAttribute(`transform`, value27)));
  Math.abs(value12) > 90 &&
    Math.abs(value12) < 270 &&
    (value2
      ? ((value7 *= -1), (value12 += value9 <= 0 ? 180 : -180), (value9 += value9 <= 0 ? 180 : -180))
      : ((value8 *= -1), (value12 += value12 <= 0 ? 180 : -180)));
  arg2 ||= value.uncache;
  value.x =
    value4 -
    ((value.xPercent =
      value4 &&
      ((!arg2 && value.xPercent) ||
        (Math.round(arg1.offsetWidth / 2) === Math.round(-value4) ? -50 : 0)))
      ? (arg1.offsetWidth * value.xPercent) / 100
      : 0) +
    text;
  value.y =
    value5 -
    ((value.yPercent =
      value5 &&
      ((!arg2 && value.yPercent) ||
        (Math.round(arg1.offsetHeight / 2) === Math.round(-value5) ? -50 : 0)))
      ? (arg1.offsetHeight * value.yPercent) / 100
      : 0) +
    text;
  value.z = value6 + text;
  value.scaleX = _Y(value7);
  value.scaleY = _Y(value8);
  value.rotation = _Y(value9) + text2;
  value.rotationX = _Y(value10) + text2;
  value.rotationY = _Y(value11) + text2;
  value.skewX = value12 + text2;
  value.skewY = value13 + text2;
  value.transformPerspective = value14 + text;
  (value.zOrigin = parseFloat(value3.split(` `)[2]) || (!arg2 && value.zOrigin) || 0) &&
    (style[vX] = OX(value3));
  value.xOffset = value.yOffset = 0;
  value.force3D = GJ.force3D;
  value.renderTransform = value.svg ? Ncr : dcr ? Mcr : jcr;
  value.uncache = 0;
  return value;
};
var OX = function (arg1) {
  return (arg1 = arg1.split(` `))[0] + ` ` + arg1[1];
};
var Acr = function (arg1, arg2, arg3) {
  var result = RY(arg2);
  return _Y(parseFloat(arg2) + parseFloat(CX(arg1, `x`, arg3 + `px`, result))) + result;
};
var jcr = function (arg1, arg2) {
  arg2.z = `0px`;
  arg2.rotationY = arg2.rotationX = `0deg`;
  arg2.force3D = 0;
  Mcr(arg1, arg2);
};
var kX = `0deg`;
var AX = `0px`;
var jX = `) `;
var Mcr = function (arg1, arg2) {
  var value = arg2 || this,
    xPercent = value.xPercent,
    yPercent = value.yPercent,
    x = value.x,
    y = value.y,
    z10 = value.z,
    rotation = value.rotation,
    rotationY = value.rotationY,
    rotationX = value.rotationX,
    skewX = value.skewX,
    skewY = value.skewY,
    scaleX = value.scaleX,
    scaleY = value.scaleY,
    transformPerspective = value.transformPerspective,
    force3D = value.force3D,
    target = value.target,
    zOrigin = value.zOrigin,
    text = ``,
    value2 = (force3D === `auto` && arg1 && arg1 !== 1) || force3D === true;
  if (zOrigin && (rotationX !== kX || rotationY !== kX)) {
    var value3 = parseFloat(rotationY) * mX,
      result = Math.sin(value3),
      result2 = Math.cos(value3),
      value4;
    value3 = parseFloat(rotationX) * mX;
    value4 = Math.cos(value3);
    x = Acr(target, x, result * value4 * -zOrigin);
    y = Acr(target, y, -Math.sin(value3) * -zOrigin);
    z10 = Acr(target, z10, result2 * value4 * -zOrigin + zOrigin);
  }
  transformPerspective !== AX && (text += `perspective(` + transformPerspective + jX);
  (xPercent || yPercent) && (text += `translate(` + xPercent + `%, ` + yPercent + `%) `);
  (value2 || x !== AX || y !== AX || z10 !== AX) &&
    (text +=
      z10 !== AX || value2
        ? `translate3d(` + x + `, ` + y + `, ` + z10 + `) `
        : `translate(` + x + `, ` + y + jX);
  rotation !== kX && (text += `rotate(` + rotation + jX);
  rotationY !== kX && (text += `rotateY(` + rotationY + jX);
  rotationX !== kX && (text += `rotateX(` + rotationX + jX);
  (skewX !== kX || skewY !== kX) && (text += `skew(` + skewX + `, ` + skewY + jX);
  (scaleX !== 1 || scaleY !== 1) && (text += `scale(` + scaleX + `, ` + scaleY + jX);
  target.style[_X] = text || `translate(0, 0)`;
};
var Ncr = function (arg1, arg2) {
  var value = arg2 || this,
    xPercent = value.xPercent,
    yPercent = value.yPercent,
    x = value.x,
    y = value.y,
    rotation = value.rotation,
    skewX = value.skewX,
    skewY = value.skewY,
    scaleX = value.scaleX,
    scaleY = value.scaleY,
    target = value.target,
    xOrigin = value.xOrigin,
    yOrigin = value.yOrigin,
    xOffset = value.xOffset,
    yOffset = value.yOffset,
    forceCSS = value.forceCSS,
    result = parseFloat(x),
    result2 = parseFloat(y),
    value2,
    value3,
    value4,
    value5,
    value6;
  rotation = parseFloat(rotation);
  skewX = parseFloat(skewX);
  skewY = parseFloat(skewY);
  skewY && ((skewY = parseFloat(skewY)), (skewX += skewY), (rotation += skewY));
  rotation || skewX
    ? ((rotation *= mX),
      (skewX *= mX),
      (value2 = Math.cos(rotation) * scaleX),
      (value3 = Math.sin(rotation) * scaleX),
      (value4 = Math.sin(rotation - skewX) * -scaleY),
      (value5 = Math.cos(rotation - skewX) * scaleY),
      skewX &&
        ((skewY *= mX),
        (value6 = Math.tan(skewX - skewY)),
        (value6 = Math.sqrt(1 + value6 * value6)),
        (value4 *= value6),
        (value5 *= value6),
        skewY &&
          ((value6 = Math.tan(skewY)),
          (value6 = Math.sqrt(1 + value6 * value6)),
          (value2 *= value6),
          (value3 *= value6))),
      (value2 = _Y(value2)),
      (value3 = _Y(value3)),
      (value4 = _Y(value4)),
      (value5 = _Y(value5)))
    : ((value2 = scaleX), (value5 = scaleY), (value3 = value4 = 0));
  ((result && !~(x + ``).indexOf(`px`)) || (result2 && !~(y + ``).indexOf(`px`))) &&
    ((result = CX(target, `x`, x, `px`)), (result2 = CX(target, `y`, y, `px`)));
  (xOrigin || yOrigin || xOffset || yOffset) &&
    ((result = _Y(result + xOrigin - (xOrigin * value2 + yOrigin * value4) + xOffset)),
    (result2 = _Y(result2 + yOrigin - (xOrigin * value3 + yOrigin * value5) + yOffset)));
  (xPercent || yPercent) &&
    ((value6 = target.getBBox()),
    (result = _Y(result + (xPercent / 100) * value6.width)),
    (result2 = _Y(result2 + (yPercent / 100) * value6.height)));
  value6 =
    `matrix(` + value2 + `,` + value3 + `,` + value4 + `,` + value5 + `,` + result + `,` + result2 + `)`;
  target.setAttribute(`transform`, value6);
  forceCSS && (target.style[_X] = value6);
};
var Pcr = function (arg1, arg2, arg3, arg4, arg5) {
  var number = 360,
    result = ZJ(arg5),
    value = parseFloat(arg5) * (result && ~arg5.indexOf(`rad`) ? pX : 1) - arg4,
    value2 = arg4 + value + `deg`,
    value3,
    value4;
  result &&
    ((value3 = arg5.split(`_`)[1]),
    value3 === `short` &&
      ((value %= number), value !== value % (number / 2) && (value += value < 0 ? number : -number)),
    value3 === `cw` && value < 0
      ? (value = ((value + number * Gsr) % number) - ~~(value / number) * number)
      : value3 === `ccw` &&
        value > 0 &&
        (value = ((value - number * Gsr) % number) - ~~(value / number) * number));
  arg1._pt = value4 = new iX(arg1._pt, arg2, arg3, arg4, value, Xsr);
  value4.e = value2;
  value4.u = `deg`;
  arg1._props.push(arg3);
  return value4;
};
var Fcr = function (arg1, arg2) {
  for (var value in arg2) arg1[value] = arg2[value];
  return arg1;
};
var Icr = function (arg1, arg2, arg3) {
  var result = Fcr({}, arg3._gsap),
    text = `perspective,force3D,transformOrigin,svgOrigin`,
    style = arg3.style,
    value,
    value2,
    value3,
    value4,
    value5,
    value6,
    value7,
    value8;
  for (value2 in (result.svg
    ? ((value3 = arg3.getAttribute(`transform`)),
      arg3.setAttribute(`transform`, ``),
      (style[_X] = arg2),
      (value = DX(arg3, 1)),
      xX(arg3, _X),
      arg3.setAttribute(`transform`, value3))
    : ((value3 = getComputedStyle(arg3)[_X]),
      (style[_X] = arg2),
      (value = DX(arg3, 1)),
      (style[_X] = value3)),
  fX))
    ((value3 = result[value2]),
      (value4 = value[value2]),
      value3 !== value4 &&
        text.indexOf(value2) < 0 &&
        ((value7 = RY(value3)),
        (value8 = RY(value4)),
        (value5 = value7 === value8 ? parseFloat(value3) : CX(arg3, value2, value3, value8)),
        (value6 = parseFloat(value4)),
        (arg1._pt = new iX(arg1._pt, value, value2, value5, value6 - value5, Ysr)),
        (arg1._pt.u = value8 || 0),
        arg1._props.push(value2)));
  Fcr(value, result);
};
gY(`padding,margin,Width,Radius`, function (arg1, arg2) {
  var text = `Top`,
    text2 = `Right`,
    text3 = `Bottom`,
    text4 = `Left`,
    result = (
      arg2 < 3 ? [text, text2, text3, text4] : [text + text4, text + text2, text3 + text2, text3 + text4]
    ).map(function (item) {
      return arg2 < 2 ? arg1 + item : `border` + item + arg1;
    });
  TX[arg2 > 1 ? `border` + arg1 : arg1] = function (arg12, arg22, arg3, arg4, arg5) {
    var value, value2;
    if (arguments.length < 4)
      return (
        (value = result.map(function (item) {
          return wX(arg12, item, arg3);
        })),
        (value2 = value.join(` `)),
        value2.split(value[0]).length === 5 ? value[0] : value2
      );
    value = (arg4 + ``).split(` `);
    value2 = {};
    result.forEach(function (item, index) {
      return (value2[item] = value[index] = value[index] || value[((index - 1) / 2) | 0]);
    });
    arg12.init(arg22, value2, arg5);
  };
});
var Lcr = {
  name: `css`,
  register: mcr,
  targetTest: function (arg1) {
    return arg1.style && arg1.nodeType;
  },
  init: function (arg1, arg2, arg3, arg4, arg5) {
    var _props = this._props,
      style = arg1.style,
      startAt = arg3.vars.startAt,
      value,
      value2,
      value3,
      value4,
      value5,
      value6,
      value7,
      value8,
      value9,
      value10,
      value11,
      value12,
      value13,
      value14,
      value15,
      value16;
    for (value7 in (Vsr || mcr(),
    (this.styles = this.styles || ucr(arg1)),
    (value16 = this.styles.props),
    (this.tween = arg3),
    arg2))
      if (
        value7 !== `autoRound` &&
        ((value2 = arg2[value7]), !(pY[value7] && lsr(value7, arg2, arg3, arg4, arg1, arg5)))
      ) {
        if (
          ((value5 = typeof value2),
          (value6 = TX[value7]),
          value5 === `function` &&
            ((value2 = value2.call(arg3, arg4, arg1, arg5)), (value5 = typeof value2)),
          value5 === `string` && ~value2.indexOf(`random(`) && (value2 = BY(value2)),
          value6)
        )
          value6(this, arg1, value7, value2, arg3) && (value15 = 1);
        else if (value7.substr(0, 2) === `--`)
          ((value = (getComputedStyle(arg1).getPropertyValue(value7) + ``).trim()),
            (value2 += ``),
            (KY.lastIndex = 0),
            KY.test(value) || ((value8 = RY(value)), (value9 = RY(value2))),
            value9
              ? value8 !== value9 && (value = CX(arg1, value7, value, value9) + value9)
              : value8 && (value2 += value8),
            this.add(style, `setProperty`, value, value2, arg4, arg5, 0, 0, value7),
            _props.push(value7),
            value16.push(value7, 0, style[value7]));
        else if (value5 !== `undefined`) {
          if (
            (startAt && value7 in startAt
              ? ((value =
                  typeof startAt[value7] == `function`
                    ? startAt[value7].call(arg3, arg4, arg1, arg5)
                    : startAt[value7]),
                ZJ(value) && ~value.indexOf(`random(`) && (value = BY(value)),
                RY(value + ``) ||
                  value === `auto` ||
                  (value += GJ.units[value7] || RY(wX(arg1, value7)) || ``),
                (value + ``).charAt(1) === `=` && (value = wX(arg1, value7)))
              : (value = wX(arg1, value7)),
            (value4 = parseFloat(value)),
            (value10 = value5 === `string` && value2.charAt(1) === `=` && value2.substr(0, 2)),
            value10 && (value2 = value2.substr(2)),
            (value3 = parseFloat(value2)),
            value7 in gX &&
              (value7 === `autoAlpha` &&
                (value4 === 1 && wX(arg1, `visibility`) === `hidden` && value3 && (value4 = 0),
                value16.push(`visibility`, 0, style.visibility),
                SX(
                  this,
                  style,
                  `visibility`,
                  value4 ? `inherit` : `hidden`,
                  value3 ? `inherit` : `hidden`,
                  !value3,
                )),
              value7 !== `scale` &&
                value7 !== `transform` &&
                ((value7 = gX[value7]), ~value7.indexOf(`,`) && (value7 = value7.split(`,`)[0]))),
            (value11 = value7 in fX),
            value11)
          ) {
            if (
              (this.styles.save(value7),
              value5 === `string` &&
                value2.substring(0, 6) === `var(--` &&
                ((value2 = yX(arg1, value2.substring(4, value2.indexOf(`)`)))),
                (value3 = parseFloat(value2))),
              value12 ||
                ((value13 = arg1._gsap),
                (value13.renderTransform && !arg2.parseTransform) || DX(arg1, arg2.parseTransform),
                (value14 = arg2.smoothOrigin !== false && value13.smooth),
                (value12 = this._pt =
                  new iX(this._pt, style, _X, 0, 1, value13.renderTransform, value13, 0, -1)),
                (value12.dep = 1)),
              value7 === `scale`)
            )
              ((this._pt = new iX(
                this._pt,
                value13,
                `scaleY`,
                value13.scaleY,
                (value10 ? yY(value13.scaleY, value10 + value3) : value3) - value13.scaleY || 0,
                Ysr,
              )),
                (this._pt.u = 0),
                _props.push(`scaleY`, value7),
                (value7 += `X`));
            else if (value7 === `transformOrigin`) {
              value16.push(vX, 0, style[vX]);
              value2 = Ccr(value2);
              value13.svg
                ? kcr(arg1, value2, 0, value14, 0, this)
                : ((value9 = parseFloat(value2.split(` `)[2]) || 0),
                  value9 !== value13.zOrigin && SX(this, value13, `zOrigin`, value13.zOrigin, value9),
                  SX(this, style, value7, OX(value), OX(value2)));
              continue;
            } else if (value7 === `svgOrigin`) {
              kcr(arg1, value2, 1, value14, 0, this);
              continue;
            } else if (value7 in Tcr) {
              Pcr(this, value13, value7, value4, value10 ? yY(value4, value10 + value2) : value2);
              continue;
            } else if (value7 === `smoothOrigin`) {
              SX(this, value13, `smooth`, value13.smooth, value2);
              continue;
            } else if (value7 === `force3D`) {
              value13[value7] = value2;
              continue;
            } else if (value7 === `transform`) {
              Icr(this, value2, arg1);
              continue;
            }
          } else value7 in style || (value7 = bX(value7) || value7);
          if (
            value11 ||
            ((value3 || value3 === 0) &&
              (value4 || value4 === 0) &&
              !Jsr.test(value2) &&
              value7 in style)
          )
            ((value8 = (value + ``).substr((value4 + ``).length)),
              (value3 ||= 0),
              (value9 = RY(value2) || (value7 in GJ.units ? GJ.units[value7] : value8)),
              value8 !== value9 && (value4 = CX(arg1, value7, value, value9)),
              (this._pt = new iX(
                this._pt,
                value11 ? value13 : style,
                value7,
                value4,
                (value10 ? yY(value4, value10 + value3) : value3) - value4,
                !value11 && (value9 === `px` || value7 === `zIndex`) && arg2.autoRound !== false
                  ? Qsr
                  : Ysr,
              )),
              (this._pt.u = value9 || 0),
              value8 !== value9 && value9 !== `%` && ((this._pt.b = value), (this._pt.r = Zsr)));
          else if (value7 in style)
            xcr.call(this, arg1, value7, value, value10 ? value10 + value2 : value2);
          else if (value7 in arg1)
            this.add(
              arg1,
              value7,
              value || arg1[value7],
              value10 ? value10 + value2 : value2,
              arg4,
              arg5,
            );
          else if (value7 !== `parseTransform`) {
            Var(value7, value2);
            continue;
          }
          value11 ||
            (value7 in style
              ? value16.push(value7, 0, style[value7])
              : typeof arg1[value7] == `function`
                ? value16.push(value7, 2, arg1[value7]())
                : value16.push(value7, 1, value || arg1[value7]));
          _props.push(value7);
        }
      }
    value15 && ksr(this);
  },
  render: function (arg1, arg2) {
    if (arg2.tween._time || !Usr())
      for (var _pt2 = arg2._pt; _pt2; ) (_pt2.r(arg1, _pt2.d), (_pt2 = _pt2._next));
    else arg2.styles.revert();
  },
  get: wX,
  aliases: gX,
  getSetter: function (arg1, arg2, arg3) {
    var value = gX[arg2];
    value && value.indexOf(`,`) < 0 && (arg2 = value);
    return arg2 in fX && arg2 !== vX && (arg1._gsap.x || wX(arg1, `x`))
      ? arg3 && Hsr === arg3
        ? arg2 === `scale`
          ? icr
          : rcr
        : (Hsr = arg3 || {}) && (arg2 === `scale` ? acr : ocr)
      : arg1.style && !Oar(arg1.style[arg2])
        ? tcr
        : ~arg2.indexOf(`-`)
          ? ncr
          : xsr(arg1, arg2);
  },
  core: {
    _removeProperty: xX,
    _getMatrix: Ocr,
  },
};
((cX.utils.checkPrefix = bX),
  (cX.core.getStyleSaver = ucr),
  (function (arg1, arg2, arg3, arg4) {
    var result = gY(arg1 + `,` + arg2 + `,` + arg3, function (arg12) {
      fX[arg12] = 1;
    });
    gY(arg2, function (arg12) {
      GJ.units[arg12] = `deg`;
      Tcr[arg12] = 1;
    });
    gX[result[13]] = arg1 + `,` + arg2;
    gY(arg4, function (arg12) {
      var result2 = arg12.split(`:`);
      gX[result2[1]] = result[result2[0]];
    });
  })(
    `x,y,z,scale,scaleX,scaleY,xPercent,yPercent`,
    `rotation,rotationX,rotationY,skewX,skewY`,
    `transform,transformOrigin,svgOrigin,force3D,smoothOrigin,transformPerspective`,
    `0:translateX,1:translateY,2:translateZ,8:rotate,8:rotationZ,8:rotateZ,9:rotateX,10:rotateY`,
  ),
  gY(`x,y,z,top,right,bottom,left,width,height,fontSize,padding,margin,perspective`, function (arg1) {
    GJ.units[arg1] = `px`;
  }),
  cX.registerPlugin(Lcr));
var Rcr = cX.registerPlugin(Lcr) || cX;
Rcr.core.Tween;
var zcr = new Map([
  [
    `top-left`,
    {
      x: 0,
      y: 0,
    },
  ],
  [
    `top-center`,
    {
      x: 0.5,
      y: 0,
    },
  ],
  [
    `top-right`,
    {
      x: 1,
      y: 0,
    },
  ],
  [
    `bottom-left`,
    {
      x: 0,
      y: 1,
    },
  ],
  [
    `bottom-center`,
    {
      x: 0.5,
      y: 1,
    },
  ],
  [
    `bottom-right`,
    {
      x: 1,
      y: 1,
    },
  ],
]);
var MX = 6;
var NX = ok - MX;
var Bcr = 1e3;
var Vcr = 5;
function Hcr(arg1) {
  switch (arg1) {
    case 12:
    case 3:
      return `nesw-resize`;
    case 9:
    case 6:
      return `nwse-resize`;
    case 1:
    case 4:
      return `ns-resize`;
    case 8:
    case 2:
      return `ew-resize`;
    default:
      return ``;
  }
}

function Ucr(value = {}) {
  let {
      defaultWidth = 300,
      defaultHeight = 400,
      minWidth = 200,
      maxWidth = 800,
      minHeight = 150,
      maxHeight = 1200,
      defaultCorner = `bottom-left`,
      rightOffset = 0,
      leftOffset = 0,
      bottomOffset = 0,
      toolbarWidth = 0,
      manageDimensions = true,
      resizeAxes = `both`,
      getActivePanel,
      storageKey,
      allowTextareaDrag,
      boundsRef,
      getCornerStyle,
    } = value,
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    callback = React.useCallback(
      () => (getActivePanel ? getActivePanel() : ref.current),
      [getActivePanel],
    ),
    callback2 = React.useCallback(() => {
      if (storageKey)
        try {
          let item = localStorage.getItem(storageKey),
            value3 = item === `center-bottom` ? `bottom-center` : item;
          if (
            value3 === `bottom-left` ||
            value3 === `bottom-right` ||
            value3 === `top-left` ||
            value3 === `top-right` ||
            value3 === `top-center` ||
            value3 === `bottom-center`
          ) {
            if (item === `center-bottom`)
              try {
                localStorage.setItem(storageKey, `bottom-center`);
              } catch {}
            return value3;
          }
        } catch {}
      return defaultCorner;
    }, [defaultCorner, storageKey]),
    [startCorner, setStartCorner] = React.useState(callback2),
    [targetCorner, setTargetCorner] = React.useState(null),
    [isDragging, setIsDragging] = React.useState(false),
    [isAnimatingToCorner, setIsAnimatingToCorner] = React.useState(false),
    [state, setState] = React.useState(null),
    ref3 = React.useRef(null);
  React.useEffect(() => {
    let result = callback();
    ref3.current !== null &&
      ref3.current !== result &&
      ((ref5.current &&= (ref5.current.kill(), null)),
      setIsAnimatingToCorner(false),
      setTargetCorner(null),
      setState(null),
      setIsDragging(false));
    ref3.current = result;
  });
  let ref4 = React.useRef(null),
    ref5 = React.useRef(null);
  React.useEffect(
    () => () => {
      ref5.current?.kill();
    },
    [],
  );
  let [startWidth, setStartWidth] = React.useState(defaultWidth),
    [startHeight, setStartHeight] = React.useState(defaultHeight),
    ref6 = React.useRef(callback2);
  React.useEffect(() => {
    ref6.current !== callback2 && ((ref6.current = callback2), setStartCorner(callback2()));
  }, [callback2]);
  let ref7 = React.useRef({
      type: 0,
      startX: 0,
      startY: 0,
      startWidth: 0,
      startHeight: 0,
      startCorner: defaultCorner,
    }),
    callback3 = React.useCallback(() => {
      let value3 = boundsRef?.current;
      if (value3) {
        let boundingClientRect = value3.getBoundingClientRect();
        return {
          left: boundingClientRect.left,
          top: boundingClientRect.top,
          width: boundingClientRect.width,
          height: boundingClientRect.height,
        };
      }
      return {
        left: 0,
        top: 0,
        width: window.innerWidth,
        height: window.innerHeight,
      };
    }, [boundsRef]),
    callback4 = React.useCallback(
      (arg1) => {
        let value3 = MX,
          value4 = value3 + rightOffset,
          value5 = value3 + leftOffset,
          value6 = value3 + bottomOffset,
          value7 = (leftOffset - rightOffset) / 2;
        switch (arg1) {
          case `top-left`:
            return {
              top: value3 + NX,
              left: value5 + toolbarWidth,
              bottom: `auto`,
              right: `auto`,
            };
          case `top-right`:
            return {
              top: value3 + NX,
              right: value4,
              bottom: `auto`,
              left: `auto`,
            };
          case `top-center`:
            return {
              top: value3 + NX,
              left: `calc(50% + ${value7}px)`,
              bottom: `auto`,
              right: `auto`,
              transform: `translateX(-50%)`,
            };
          case `bottom-left`:
            return {
              bottom: value6,
              left: value5,
              top: `auto`,
              right: `auto`,
            };
          case `bottom-right`:
            return {
              bottom: value6,
              right: value4,
              top: `auto`,
              left: `auto`,
            };
          case `bottom-center`:
            return {
              bottom: value6,
              left: `calc(50% + ${value7}px)`,
              top: `auto`,
              right: `auto`,
              transform: `translateX(-50%)`,
            };
        }
      },
      [rightOffset, leftOffset, bottomOffset, toolbarWidth],
    ),
    callback5 = React.useCallback(
      (arg1) => ({
        ...callback4(arg1),
        ...getCornerStyle?.(arg1, startWidth),
      }),
      [callback4, getCornerStyle, startWidth],
    ),
    number = 0;
  switch (startCorner) {
    case `bottom-left`:
      number = 3;
      break;
    case `bottom-right`:
      number = 9;
      break;
    case `top-left`:
      number = 6;
      break;
    case `top-right`:
      number = 12;
      break;
    case `top-center`:
      number = 14;
      break;
    case `bottom-center`:
      number = 11;
  }
  switch (resizeAxes) {
    case `both`:
      break;
    case `width`:
      number &= -6;
      break;
    case `height`:
      number &= -11;
  }
  let callback6 = React.useCallback(
      (arg1) => {
        if (!ref.current) return 0;
        let boundingClientRect = ref.current.getBoundingClientRect(),
          number2 = 0;
        arg1.clientX <= boundingClientRect.left + MX && (number2 |= 8);
        arg1.clientX >= boundingClientRect.right - MX && (number2 |= 2);
        arg1.clientY <= boundingClientRect.top + MX && (number2 |= 1);
        arg1.clientY >= boundingClientRect.bottom - MX && (number2 |= 4);
        let result = getComputedStyle(ref.current);
        for (let [value3, value4] of [
          [9, parseFloat(result.borderTopLeftRadius) || 0],
          [3, parseFloat(result.borderTopRightRadius) || 0],
          [12, parseFloat(result.borderBottomLeftRadius) || 0],
          [6, parseFloat(result.borderBottomRightRadius) || 0],
        ]) {
          let value5 = value3 & 8 ? 1 : -1,
            value6 = value3 & 1 ? 1 : -1,
            value7 = (value3 & 8 ? boundingClientRect.left : boundingClientRect.right) + value5 * value4,
            value8 = (value3 & 1 ? boundingClientRect.top : boundingClientRect.bottom) + value6 * value4;
          (value7 - arg1.clientX) * value5 >= 0 &&
            (value8 - arg1.clientY) * value6 >= 0 &&
            Math.hypot(arg1.clientX - value7, arg1.clientY - value8) >= value4 - MX &&
            (number2 |= value3);
        }
        return number2 & number;
      },
      [number],
    ),
    callback7 = React.useCallback(
      (arg1) => {
        if (ref7.current.type || !ref.current) return;
        let result = callback6(arg1);
        ref.current.style.cursor = Hcr(result);
      },
      [callback6],
    ),
    callback8 = React.useCallback(
      (arg1) => {
        let result = callback6(arg1);
        result &&
          (arg1.preventDefault(),
          (ref7.current = {
            type: result,
            startX: arg1.clientX,
            startY: arg1.clientY,
            startWidth,
            startHeight,
            startCorner,
          }),
          (document.body.style.cursor = Hcr(result)));
      },
      [callback6, startWidth, startHeight, startCorner],
    ),
    callback9 = React.useCallback(() => {
      !ref7.current.type && ref.current && (ref.current.style.cursor = ``);
    }, []);
  React.useEffect(() => {
    if (!manageDimensions) return;
    let handleAction = (arg1) => {
        let { type, startX, startY, startWidth: startWidth2, startHeight: startHeight2 } = ref7.current;
        if (type & 10) {
          let value3 = type & 2 ? arg1.clientX - startX : startX - arg1.clientX;
          setStartWidth(d3(minWidth, startWidth2 + value3 * uVe(number & 10), maxWidth));
        }
        if (type & 5) {
          let value3 = type & 1 ? startY - arg1.clientY : arg1.clientY - startY;
          setStartHeight(d3(minHeight, startHeight2 + value3 * uVe(number & 5), maxHeight));
        }
      },
      handleAction2 = () => {
        ref7.current.type && ((ref7.current.type = 0), (document.body.style.cursor = ``));
      };
    document.addEventListener(`mousemove`, handleAction);
    document.addEventListener(`mouseup`, handleAction2);
    return () => {
      document.removeEventListener(`mousemove`, handleAction);
      document.removeEventListener(`mouseup`, handleAction2);
    };
  }, [manageDimensions, minWidth, maxWidth, minHeight, maxHeight, number]);
  let callback10 = React.useCallback(
    (arg1) => {
      let target = arg1.target;
      if (!target.closest(`[data-drag-handle]`) || (manageDimensions && callback6(arg1))) return;
      let result = target.closest(`textarea`);
      if (
        target.closest(`button`) ||
        target.closest(`input`) ||
        target.closest(`select`) ||
        target.closest(`[contenteditable="true"]`) ||
        ref7.current.type
      )
        return;
      if (result instanceof HTMLTextAreaElement) {
        if (!allowTextareaDrag?.(result, arg1)) return;
        let result3 = callback();
        if (!result3) return;
        let boundingClientRect2 = result3.getBoundingClientRect();
        ref2.current = {
          offsetX: arg1.clientX - boundingClientRect2.left,
          offsetY: arg1.clientY - boundingClientRect2.top,
          startX: arg1.clientX,
          startY: arg1.clientY,
          textarea: result,
        };
        let handleAction = () => {
            ref2.current = null;
            document.removeEventListener(`mousemove`, handleAction2);
            document.removeEventListener(`mouseup`, handleAction3);
          },
          handleAction2 = (arg12) => {
            let value3 = ref2.current;
            if (!value3) return;
            let value4 = arg12.clientX - value3.startX,
              value5 = arg12.clientY - value3.startY;
            if (Math.hypot(value4, value5) < Vcr) return;
            handleAction();
            arg12.preventDefault();
            let result4 = callback();
            if (!result4) return;
            let boundingClientRect3 = result4.getBoundingClientRect();
            ref4.current = {
              offsetX: value3.offsetX,
              offsetY: value3.offsetY,
              dragHistory: [
                {
                  x: arg12.clientX,
                  y: arg12.clientY,
                  time: performance.now(),
                },
              ],
            };
            setState({
              left: boundingClientRect3.left,
              top: boundingClientRect3.top,
              width: boundingClientRect3.width,
              height: boundingClientRect3.height,
            });
            setIsDragging(true);
          },
          handleAction3 = () => {
            handleAction();
          };
        document.addEventListener(`mousemove`, handleAction2);
        document.addEventListener(`mouseup`, handleAction3);
        return;
      }
      arg1.preventDefault();
      arg1.stopPropagation();
      let result2 = callback();
      if (!result2) return;
      let boundingClientRect = result2.getBoundingClientRect();
      ref4.current = {
        offsetX: arg1.clientX - boundingClientRect.left,
        offsetY: arg1.clientY - boundingClientRect.top,
        dragHistory: [
          {
            x: arg1.clientX,
            y: arg1.clientY,
            time: performance.now(),
          },
        ],
      };
      setState({
        left: boundingClientRect.left,
        top: boundingClientRect.top,
        width: boundingClientRect.width,
        height: boundingClientRect.height,
      });
      setIsDragging(true);
    },
    [allowTextareaDrag, callback, callback6, manageDimensions],
  );
  React.useEffect(
    () => () => {
      ref2.current = null;
    },
    [],
  );
  let callback11 = React.useCallback(
    (arg1, { animate: value3 = true } = {}) => {
      let result = callback();
      if (!result) return;
      let handleComplete = () => {
        if (
          ((ref5.current = null),
          setState(null),
          setStartCorner(arg1),
          setTargetCorner(null),
          setIsAnimatingToCorner(false),
          storageKey)
        )
          try {
            localStorage.setItem(storageKey, arg1);
          } catch {}
      };
      if (!value3) {
        ref5.current?.kill();
        setIsDragging(false);
        ref4.current = null;
        handleComplete();
        return;
      }
      let boundingClientRect = result.getBoundingClientRect(),
        result2 = callback3(),
        options = {
          left: result2.left + MX + leftOffset,
          top: result2.top + MX + NX,
          width: result2.width - 12 - leftOffset - rightOffset,
          height: result2.height - 12 - NX - bottomOffset,
        },
        result3 = zcr.get(arg1),
        value4 =
          options.left +
          result3.x * (options.width - boundingClientRect.width) +
          (arg1 === `top-left` ? toolbarWidth : 0),
        value5 = options.top + result3.y * (options.height - boundingClientRect.height),
        width = boundingClientRect.width,
        height = boundingClientRect.height,
        result4 = callback5(arg1),
        value6 = result4.height === `auto`;
      if (getCornerStyle) {
        let cssText = result.style.cssText;
        try {
          result.style.position = `absolute`;
          result.style.transform = `none`;
          for (let [value7, value8] of Object.entries(result4)) {
            let value9 = typeof value8 == `number` ? `${value8}px` : (value8 ?? ``);
            value7.startsWith(`--`)
              ? result.style.setProperty(value7, value9)
              : Object.assign(result.style, {
                  [value7]: value9,
                });
          }
          let boundingClientRect2 = result.getBoundingClientRect();
          value4 = boundingClientRect2.left;
          value5 = boundingClientRect2.top;
          width = boundingClientRect2.width;
          height = boundingClientRect2.height;
        } finally {
          result.style.cssText = cssText;
        }
      }
      let options2 = {
        left: boundingClientRect.left,
        width: boundingClientRect.width,
        ...(value6
          ? {
              height: `auto`,
              ...(result3.y === 1
                ? {
                    top: `auto`,
                    bottom: window.innerHeight - boundingClientRect.bottom,
                  }
                : {
                    top: boundingClientRect.top,
                  }),
            }
          : {
              top: boundingClientRect.top,
              height: boundingClientRect.height,
            }),
      };
      setIsDragging(false);
      setIsAnimatingToCorner(true);
      setTargetCorner(arg1);
      setState(options2);
      ref4.current = null;
      ref5.current && ref5.current.kill();
      ref5.current = Rcr.fromTo(
        result,
        {
          position: `fixed`,
          right: `auto`,
          bottom: `auto`,
          transform: `none`,
          ...options2,
        },
        {
          left: value4,
          width,
          ...(value6
            ? result3.y === 1
              ? {
                  bottom: window.innerHeight - value5 - height,
                }
              : {
                  top: value5,
                }
            : {
                top: value5,
                height,
              }),
          duration: window.matchMedia(`(prefers-reduced-motion: reduce)`).matches ? 0 : 0.7,
          ease: `elastic.out(0.5, 0.8)`,
          onComplete: handleComplete,
        },
      );
    },
    [
      callback,
      callback3,
      leftOffset,
      rightOffset,
      bottomOffset,
      toolbarWidth,
      getCornerStyle,
      callback5,
      storageKey,
    ],
  );
  React.useEffect(() => {
    if (!isDragging) return;
    let handleAction = (arg1, arg2) => {
        let result = performance.now();
        arg1.dragHistory.push({
          x: arg2.clientX,
          y: arg2.clientY,
          time: result,
        });
        let value3 = result - 100;
        for (; arg1.dragHistory.length > 1 && arg1.dragHistory[0].time < value3; )
          arg1.dragHistory.shift();
      },
      handleAction2 = (arg1) => {
        let value3 = ref4.current;
        value3 &&
          (setState(
            (arg12) =>
              arg12 && {
                ...arg12,
                left: arg1.clientX - value3.offsetX,
                top: arg1.clientY - value3.offsetY,
              },
          ),
          handleAction(value3, arg1));
      },
      handleAction3 = (arg1) => {
        let result = callback();
        if (!result) {
          setIsDragging(false);
          setTargetCorner(null);
          setState(null);
          ref4.current = null;
          return;
        }
        let boundingClientRect = result.getBoundingClientRect(),
          value3 = ref4.current,
          number2 = 0,
          number3 = 0;
        if (value3 && value3.dragHistory.length >= 2) {
          handleAction(value3, arg1);
          let value8 = value3.dragHistory[0],
            value9 = value3.dragHistory[value3.dragHistory.length - 1],
            value10 = (value9.time - value8.time) / 1e3;
          value10 > 0 &&
            ((number2 = (value9.x - value8.x) / value10), (number3 = (value9.y - value8.y) / value10));
        }
        let left = boundingClientRect.left,
          top = boundingClientRect.top,
          result2 = Math.sqrt(number2 * number2 + number3 * number3);
        if (result2 !== 0) {
          let value8 = (result2 * result2) / (2 * Bcr);
          left += (number2 / result2) * value8;
          top += (number3 / result2) * value8;
        }
        let value4 = MX + rightOffset,
          value5 = MX + leftOffset,
          value6 = MX + bottomOffset,
          result3 = callback3(),
          options = {
            left: result3.left + value5,
            top: result3.top + MX + NX,
            width: result3.width - value5 - value4,
            height: result3.height - (MX + NX) - value6,
          },
          text = `top-left`,
          value7 = 1 / 0;
        for (let [value8, value9] of zcr) {
          let result4 = e3(
            {
              x: options.left + value9.x * options.width + (value8 === `top-left` ? toolbarWidth : 0),
              y: options.top + value9.y * options.height,
            },
            {
              x: left + value9.x * boundingClientRect.width,
              y: top + value9.y * boundingClientRect.height,
            },
          );
          result4 < value7 && ((value7 = result4), (text = value8));
        }
        callback11(text);
      };
    document.addEventListener(`mousemove`, handleAction2);
    document.addEventListener(`mouseup`, handleAction3);
    return () => {
      document.removeEventListener(`mousemove`, handleAction2);
      document.removeEventListener(`mouseup`, handleAction3);
    };
  }, [isDragging, rightOffset, leftOffset, toolbarWidth, callback, bottomOffset, callback3, callback11]);
  let value2 =
    (isDragging || isAnimatingToCorner) && state
      ? {
          position: `fixed`,
          right: `auto`,
          bottom: `auto`,
          transform: `none`,
          ...state,
        }
      : callback5(startCorner);
  return {
    panelRef: ref,
    panelWidth: startWidth,
    setPanelWidth: setStartWidth,
    panelHeight: startHeight,
    setPanelHeight: setStartHeight,
    corner: startCorner,
    targetCorner,
    isDragging,
    isAnimatingToCorner,
    panelStyle: {
      width: startWidth,
      height: startHeight,
      maxWidth: `calc(100% - ${12 + leftOffset + rightOffset + toolbarWidth}px)`,
      maxHeight: `calc(100% - ${12 + NX + bottomOffset}px)`,
      ...value2,
    },
    positionStyle: value2,
    getCornerStyles: callback5,
    moveToCorner: callback11,
    dragHandleProps: {
      onMouseDown: callback10,
    },
    resizeHandleProps: {
      onMouseMove: manageDimensions ? callback7 : () => {},
      onMouseDown: manageDimensions ? callback8 : () => {},
      onMouseLeave: manageDimensions ? callback9 : () => {},
    },
  };
}

var Wcr = 44;

export { FigmaImportGuide, Toolbar, Ucr, Wcr };
