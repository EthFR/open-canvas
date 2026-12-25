import {
  $g,
  AlignCenterHorizontalIcon,
  AlignCenterVerticalIcon,
  AlignEndHorizontalIcon,
  AlignEndVerticalIcon,
  AlignStartHorizontalIcon,
  AlignStartVerticalIcon,
  AppWindowIcon,
  ArchiveIcon,
  ArchiveRestoreIcon,
  ArrowDownIcon,
  ArrowLeftIcon,
  ArrowRightIcon,
  ArrowUpFromLineIcon,
  ArrowUpIcon,
  BlocksIcon,
  BotIcon,
  BracesIcon,
  BringToFrontIcon,
  CameraIcon,
  ChevronRightIcon,
  ChevronsDownIcon,
  ChevronsUpIcon,
  CircleArrowDownIcon,
  CircleUserIcon,
  ClipboardPasteIcon,
  CloudUploadIcon,
  CodeXmlIcon,
  ComponentIcon,
  CopyIcon,
  CopyPlusIcon,
  CornerUpLeftIcon,
  CrosshairIcon,
  DownloadIcon,
  EllipsisIcon,
  ExternalLinkIcon,
  EyeIcon,
  FileCheckIcon,
  FileOutputIcon,
  FilePenIcon,
  FilePlusIcon,
  FileXIcon,
  FocusIcon,
  FolderOpenIcon,
  GaugeIcon,
  Gh,
  GiftIcon,
  GlobeIcon,
  Grid2x2CheckIcon,
  Grid3x3Icon,
  GroupIcon,
  HS,
  ImageIcon,
  ImportIcon,
  Jg,
  Jh,
  LayersIcon,
  LayoutGridIcon,
  LibraryIcon,
  LinkIcon,
  LogInIcon,
  Maximize2Icon,
  MaximizeIcon,
  MenuCheckboxItem,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositionContext,
  MenuPositioner,
  MenuRoot,
  MenuRootContext,
  MenuSeparator,
  MessageCircleIcon,
  MessageSquareIcon,
  MessageSquarePlusIcon,
  MessagesSquareIcon,
  MonitorSmartphoneIcon,
  Nw,
  O2,
  PanelLeftIcon,
  PanelRightIcon,
  PenGlyph21,
  PenGlyph25,
  PenGlyph28,
  PenGlyph29,
  PenGlyph30,
  PenGlyph31,
  PenGlyph32,
  PenGlyph33,
  PenGlyph34,
  PenGlyph35,
  PenGlyph36,
  PipetteIcon,
  PlayIcon,
  PresentationIcon,
  React,
  RectangleIcon,
  Redo2Icon,
  ReplaceIcon,
  RotateCcwIcon,
  RotateCwIcon,
  Rows3Icon,
  ScalingIcon,
  ScanIcon,
  ScissorsIcon,
  SearchIcon,
  SendToBackIcon,
  SettingsIcon,
  ShareIcon,
  SquareDashedIcon,
  SquareDashedMousePointerIcon,
  SquareIcon,
  SquareMousePointerIcon,
  SquarePenIcon,
  SubmenuRoot,
  SubmenuTrigger,
  SunMoonIcon,
  THt,
  TextAlignCenterIcon,
  TextAlignEndIcon,
  TextAlignJustifyIcon,
  TextAlignStartIcon,
  TrashIcon,
  TriangleIcon,
  TrianglesCenterlineDashedHorizontalIcon,
  TrianglesCenterlineDashedVerticalIcon,
  Undo2Icon,
  UngroupIcon,
  UnlinkIcon,
  Wh,
  XIcon,
  ZoomInIcon,
  ZoomOutIcon,
  cM,
  classNames,
  dC,
  dM,
  fM,
  lg,
  platform,
  sg,
  tg,
  ug,
  useDialogHost,
  useIntl,
  vh,
  wh,
  yg,
} from "../runtime.js";

function ContextMenuAnchor(value) {
  let [anchor, setAnchor] = React.useState({
      getBoundingClientRect() {
        return DOMRect.fromRect({
          width: 0,
          height: 0,
          x: 0,
          y: 0,
        });
      },
    }),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    ref4 = React.useRef(null),
    ref5 = React.useRef(true),
    ref6 = React.useRef(null),
    result = Jg(),
    memo = React.useMemo(
      () => ({
        anchor,
        setAnchor,
        actionsRef: ref3,
        backdropRef: ref,
        internalBackdropRef: ref2,
        positionerRef: ref4,
        allowMouseUpTriggerRef: ref5,
        initialCursorPointRef: ref6,
        rootId: result,
      }),
      [anchor, result],
    );
  return (
    <MenuPositionContext.Provider value={memo}>
      <MenuRootContext.Provider value={void 0}>
        <MenuRoot {...value} />
      </MenuRootContext.Provider>
    </MenuPositionContext.Provider>
  );
}

var Ndn = 500;
var ContextMenuPosition = React.forwardRef(function (value, ref) {
  let { render, className, style, ...rest } = value,
    {
      setAnchor,
      actionsRef,
      internalBackdropRef,
      backdropRef,
      positionerRef,
      allowMouseUpTriggerRef,
      initialCursorPointRef,
      rootId,
    } = fM(false),
    { store } = dM(false),
    state = store.useState(`open`),
    state2 = store.useState(`disabled`),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    result = vh(),
    result2 = vh(),
    ref4 = React.useRef(false),
    ref5 = React.useRef(null);
  function handleAction(arg1, arg2, arg3) {
    let result3 = arg3.type.startsWith(`touch`);
    initialCursorPointRef.current = {
      x: arg1,
      y: arg2,
    };
    setAnchor({
      getBoundingClientRect() {
        return DOMRect.fromRect({
          width: result3 ? 10 : 0,
          height: result3 ? 10 : 0,
          x: arg1,
          y: arg2,
        });
      },
    });
    ref4.current = false;
    actionsRef.current?.setOpen(true, lg(tg, arg3));
    result2.start(Ndn, () => {
      ref4.current = true;
    });
  }
  function handleAction2(arg1) {
    if (state2) return;
    allowMouseUpTriggerRef.current = true;
    wh(arg1);
    handleAction(arg1.clientX, arg1.clientY, arg1.nativeEvent);
    let result3 = yg(ref2.current);
    ref5.current?.abort();
    let value2 = new AbortController();
    ref5.current = value2;
    result3.addEventListener(
      `mouseup`,
      (arg12) => {
        if (((allowMouseUpTriggerRef.current = false), !ref4.current)) return;
        result2.clear();
        ref4.current = false;
        let result4 = Gh(arg12);
        Wh(positionerRef.current, result4) ||
          (rootId && result4 && THt(result4) === rootId) ||
          actionsRef.current?.setOpen(false, lg(sg, arg12));
      },
      {
        once: true,
        signal: value2.signal,
      },
    );
  }
  function handleAction3() {
    result.clear();
    ref3.current = null;
  }
  function handleAction4(arg1) {
    if (state2 || ((allowMouseUpTriggerRef.current = false), arg1.touches.length !== 1)) {
      handleAction3();
      return;
    }
    arg1.stopPropagation();
    let value2 = arg1.touches[0],
      options = {
        x: value2.clientX,
        y: value2.clientY,
      };
    ref3.current = options;
    result.start(Ndn, () => {
      handleAction(options.x, options.y, arg1.nativeEvent);
    });
  }
  function handleAction5(arg1) {
    if (arg1.touches.length !== 1) handleAction3();
    else if (result.isStarted() && ref3.current) {
      let value2 = arg1.touches[0],
        result3 = Math.abs(value2.clientX - ref3.current.x),
        result4 = Math.abs(value2.clientY - ref3.current.y);
      (result3 > 10 || result4 > 10) && handleAction3();
    }
  }
  React.useEffect(
    () => () => {
      ref5.current?.abort();
    },
    [],
  );
  React.useEffect(() => {
    function handleAction6(arg1) {
      if (state2) return;
      let result3 = Gh(arg1);
      (Wh(ref2.current, result3) ||
        Wh(internalBackdropRef.current, result3) ||
        Wh(backdropRef.current, result3)) &&
        arg1.preventDefault();
    }
    return ug(yg(ref2.current), `contextmenu`, handleAction6);
  }, [backdropRef, state2, internalBackdropRef]);
  return $g(`div`, value, {
    state: {
      open: state,
    },
    ref: [ref2, ref],
    props: [
      {
        onContextMenu: handleAction2,
        onTouchStart: handleAction4,
        onTouchMove: handleAction5,
        onTouchEnd: handleAction3,
        onTouchCancel: handleAction3,
        style: {
          WebkitTouchCallout: `none`,
        },
      },
      rest,
    ],
    stateAttributesMapping: Jh,
  });
});
var ContextMenuPositioner = MenuPositioner;
function ContextMenuIcon({ icon, className }) {
  switch (icon) {
    case HS.Group:
      return <GroupIcon className={className} />;
    case HS.Frame:
      return <PenGlyph29 className={className} />;
    case HS.Ungroup:
      return <UngroupIcon className={className} />;
    case HS.AddLayout:
      return <Rows3Icon className={className} />;
    case HS.RemoveLayout:
      return <SquareIcon className={className} />;
    case HS.AlignLeft:
      return <AlignStartVerticalIcon className={className} />;
    case HS.AlignCenter:
      return <AlignCenterVerticalIcon className={className} />;
    case HS.AlignRight:
      return <AlignEndVerticalIcon className={className} />;
    case HS.AlignTop:
      return <AlignStartHorizontalIcon className={className} />;
    case HS.AlignMiddle:
      return <AlignCenterHorizontalIcon className={className} />;
    case HS.AlignBottom:
      return <AlignEndHorizontalIcon className={className} />;
    case HS.TextAlignLeft:
      return <TextAlignStartIcon className={className} />;
    case HS.TextAlignCenter:
      return <TextAlignCenterIcon className={className} />;
    case HS.TextAlignRight:
      return <TextAlignEndIcon className={className} />;
    case HS.TextAlignJustify:
      return <TextAlignJustifyIcon className={className} />;
    case HS.FlipHorizontal:
      return <TrianglesCenterlineDashedVerticalIcon className={className} />;
    case HS.FlipVertical:
      return <TrianglesCenterlineDashedHorizontalIcon className={className} />;
    case HS.RotateRight:
      return <RotateCwIcon className={className} />;
    case HS.BringToFront:
      return <BringToFrontIcon className={className} />;
    case HS.BringForward:
      return <ChevronsUpIcon className={className} />;
    case HS.SendBackward:
      return <ChevronsDownIcon className={className} />;
    case HS.SendToBack:
      return <SendToBackIcon className={className} />;
    case HS.Component:
      return <ComponentIcon className={className} />;
    case HS.Unlink:
      return <UnlinkIcon className={className} />;
    case HS.GoToComponent:
      return <CrosshairIcon className={className} />;
    case HS.ReturnToInstance:
      return <CornerUpLeftIcon className={className} />;
    case HS.Slot:
      return <SquareDashedIcon className={className} />;
    case HS.Variants:
      return <BlocksIcon className={className} />;
    case HS.Code:
      return <CodeXmlIcon className={className} />;
    case HS.Json:
      return <BracesIcon className={className} />;
    case HS.Image:
      return <ImageIcon className={className} />;
    case HS.Eyedropper:
      return <PipetteIcon className={className} />;
    case HS.Layers:
      return <LayersIcon className={className} />;
    case HS.Replace:
      return <ReplaceIcon className={className} />;
    case HS.CommentMarkers:
      return <MessageSquareIcon className={className} />;
    case HS.ZoomIn:
      return <ZoomInIcon className={className} />;
    case HS.ZoomOut:
      return <ZoomOutIcon className={className} />;
    case HS.ActualSize:
      return <ScanIcon className={className} />;
    case HS.ZoomToFit:
      return <MaximizeIcon className={className} />;
    case HS.ZoomToSelection:
      return <FocusIcon className={className} />;
    case HS.Undo:
      return <Undo2Icon className={className} />;
    case HS.Redo:
      return <Redo2Icon className={className} />;
    case HS.Duplicate:
      return <CopyPlusIcon className={className} />;
    case HS.Delete:
      return <TrashIcon className={className} />;
    case HS.ArrowLeft:
      return <ArrowLeftIcon className={className} />;
    case HS.ArrowUp:
      return <ArrowUpIcon className={className} />;
    case HS.ArrowRight:
      return <ArrowRightIcon className={className} />;
    case HS.ArrowDown:
      return <ArrowDownIcon className={className} />;
    case HS.Deselect:
      return <XIcon className={className} />;
    case HS.SelectAll:
      return <SquareDashedMousePointerIcon className={className} />;
    case HS.SelectParent:
      return <ArrowUpFromLineIcon className={className} />;
    case HS.EnterSelection:
      return <SquarePenIcon className={className} />;
    case HS.Presentation:
      return <PlayIcon className={className} />;
    case HS.SnapToPixels:
      return <Grid2x2CheckIcon className={className} />;
    case HS.PixelGrid:
      return <Grid3x3Icon className={className} />;
    case HS.Settings:
      return <SettingsIcon className={className} />;
    case HS.AgentSettings:
      return <BotIcon className={className} />;
    case HS.CommandPalette:
      return <EllipsisIcon className={className} />;
    case HS.Share:
      return <ShareIcon className={className} />;
    case HS.Goodies:
      return <GiftIcon className={className} />;
    case HS.Theme:
      return <SunMoonIcon className={className} />;
    case HS.Dashboard:
      return <LayoutGridIcon className={className} />;
    case HS.Export:
      return <DownloadIcon className={className} />;
    case HS.Update:
      return <CircleArrowDownIcon className={className} />;
    case HS.Save:
      return <FileCheckIcon className={className} />;
    case HS.SaveAs:
      return <FileOutputIcon className={className} />;
    case HS.NewFile:
      return <FilePlusIcon className={className} />;
    case HS.OpenFile:
      return <FolderOpenIcon className={className} />;
    case HS.CloseTab:
      return <FileXIcon className={className} />;
    case HS.RenameFile:
      return <FilePenIcon className={className} />;
    case HS.ExportSnapshot:
      return <ArchiveIcon className={className} />;
    case HS.ImportSnapshot:
      return <ArchiveRestoreIcon className={className} />;
    case HS.TurnIntoCloudFile:
      return <CloudUploadIcon className={className} />;
    case HS.SignIn:
      return <LogInIcon className={className} />;
    case HS.Account:
      return <CircleUserIcon className={className} />;
    case HS.Usage:
      return <GaugeIcon className={className} />;
    case HS.KeyboardShortcuts:
      return <PenGlyph33 className={className} />;
    case HS.BrowserPanel:
      return <AppWindowIcon className={className} />;
    case HS.LeftSidebar:
      return <PanelLeftIcon className={className} />;
    case HS.RightSidebar:
      return <PanelRightIcon className={className} />;
    case HS.Interface:
      return <EyeIcon className={className} />;
    case HS.NewAgent:
      return <MessageSquarePlusIcon className={className} />;
    case HS.AgentChat:
      return <MessagesSquareIcon className={className} />;
    case HS.ChatFullscreen:
      return <Maximize2Icon className={className} />;
    case HS.AddPage:
      return <FilePlusIcon className={className} />;
    case HS.DeletePage:
      return <TrashIcon className={className} />;
    case HS.DuplicatePage:
      return <CopyPlusIcon className={className} />;
    case HS.ReloadBrowser:
      return <RotateCwIcon className={className} />;
    case HS.Exit:
      return <XIcon className={className} />;
    case HS.EditBrowserUrl:
      return <GlobeIcon className={className} />;
    case HS.Devices:
      return <MonitorSmartphoneIcon className={className} />;
    case HS.BrowserImport:
      return <ImportIcon className={className} />;
    case HS.BrowserScreenshot:
      return <CameraIcon className={className} />;
    case HS.BrowserScreenshotVisibleArea:
      return <ScanIcon className={className} />;
    case HS.BrowserScreenshotElement:
      return <SquareMousePointerIcon className={className} />;
    case HS.OpenInSystemBrowser:
      return <ExternalLinkIcon className={className} />;
    case HS.LayersTab:
      return <LayersIcon className={className} />;
    case HS.FindLayers:
      return <SearchIcon className={className} />;
    case HS.SlidesTab:
      return <PresentationIcon className={className} />;
    case HS.ComponentsTab:
      return <ComponentIcon className={className} />;
    case HS.LibrariesTab:
      return <LibraryIcon className={className} />;
    case HS.VariablesPanel:
      return <PenGlyph32 className={className} />;
    case HS.ImportImage:
      return <PenGlyph35 className={className} />;
    case HS.Copy:
      return <CopyIcon className={className} />;
    case HS.Cut:
      return <ScissorsIcon className={className} />;
    case HS.Paste:
      return <ClipboardPasteIcon className={className} />;
    case HS.RotateLeft:
      return <RotateCcwIcon className={className} />;
    case HS.PolygonTool:
      return <TriangleIcon className={className} />;
    case HS.IconTool:
      return <PenGlyph36 className={className} />;
    case HS.ScriptTool:
      return <CodeXmlIcon className={className} />;
    case HS.BrowserTool:
      return <GlobeIcon className={className} />;
    case HS.MoveTool:
      return <PenGlyph25 className={className} />;
    case HS.HandTool:
      return <PenGlyph31 className={className} />;
    case HS.CommentTool:
      return <MessageCircleIcon className={className} />;
    case HS.ScaleTool:
      return <ScalingIcon className={className} />;
    case HS.TextTool:
      return <PenGlyph28 className={className} />;
    case HS.StickyNoteTool:
      return <PenGlyph30 className={className} />;
    case HS.RectangleTool:
      return <RectangleIcon className={className} />;
    case HS.EllipseTool:
      return <PenGlyph34 className={className} />;
    case HS.PenTool:
      return <PenGlyph21 className={className} />;
    case HS.Link:
      return <LinkIcon className={className} />;
    default:
      throw Error(`Unknown action icon: ${icon}`);
  }
}

function QI(arg1) {
  let items = [];
  for (let value of arg1)
    switch (value) {
      case `Mod`:
        items.push(platform.cmdKey);
        break;
      case `Alt`:
        items.push(platform.altKey);
        break;
      case `Shift`:
        items.push(platform.shiftKey);
        break;
      case `Backspace`:
        items.push(`⌫`);
        break;
      case `Enter`:
        platform.isMac ? items.push(`↩︎`) : items.push(value);
        break;
      default:
        items.push(value);
    }
  return items;
}

function $I(arg1) {
  let result = dC(arg1);
  if (result != null) return QI(result);
}

var eL = `pointer-events-auto bg-popover text-popover-foreground min-w-[10rem] origin-[var(--transform-origin)] rounded-md p-1 shadow-lg ring-1 ring-black/5 dark:ring-white/10 outline-none transition-[transform,scale,opacity] data-[starting-style]:scale-95 data-[starting-style]:opacity-0 data-[ending-style]:scale-95 data-[ending-style]:opacity-0`;
var tL = `group relative flex cursor-default select-none items-center justify-between gap-4 rounded-sm px-2 py-1.5 text-xs outline-none data-[highlighted]:bg-accent-active data-[highlighted]:text-white data-[disabled]:pointer-events-none data-[disabled]:opacity-50`;
var Ldn = classNames(
  tL,
  `text-destructive data-[highlighted]:bg-destructive data-[highlighted]:text-white`,
);
var Rdn = `bg-border -mx-1 my-1 h-px`;
var zdn = `text-muted-foreground group-data-[highlighted]:text-white/70 text-xxs tracking-widest`;
function ContextMenu({ items, disabled, className, onContextMenuCapture, finalFocus, children }) {
  let dialogHost = useDialogHost();
  return (
    <ContextMenuAnchor disabled={disabled}>
      <ContextMenuPosition className={className} onContextMenuCapture={onContextMenuCapture}>
        {children}
      </ContextMenuPosition>
      <MenuPortal container={dialogHost ?? void 0}>
        <ContextMenuPositioner className="z-50 outline-none">
          <MenuPopup className={eL} finalFocus={finalFocus}>
            {items.map((item) => (
              <ContextMenuEntry item={item} key={item.id} />
            ))}
          </MenuPopup>
        </ContextMenuPositioner>
      </MenuPortal>
    </ContextMenuAnchor>
  );
}

function ContextMenuRoot({ items, handle }) {
  return (
    <MenuRoot handle={handle}>
      <MenuPortal>
        <MenuPositioner className="z-50 outline-none" side="bottom" align="end" sideOffset={4}>
          <MenuPopup className={eL}>
            {items.map((item) => (
              <ContextMenuEntry item={item} key={item.id} />
            ))}
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
    </MenuRoot>
  );
}

function AnchoredMenu({ items, anchor, open, onOpenChange }) {
  let dialogHost = useDialogHost();
  return (
    <MenuRoot open={open} onOpenChange={onOpenChange} modal={false}>
      <MenuPortal container={dialogHost ?? void 0}>
        <MenuPositioner
          className="z-50 outline-none"
          anchor={anchor}
          side="bottom"
          align="start"
          sideOffset={4}
        >
          <MenuPopup className={classNames(eL, `data-[ending-style]:transition-none`)}>
            {items.map((item) => (
              <ContextMenuEntry item={item} key={item.id} />
            ))}
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
    </MenuRoot>
  );
}

function ContextMenuEntry({ item }) {
  let intl = useIntl(),
    dialogHost = useDialogHost();
  switch (item.kind) {
    case `separator`:
      return <MenuSeparator className={Rdn} />;
    case `submenu`:
      return (
        <SubmenuRoot>
          <SubmenuTrigger className={tL}>
            <span>{intl.formatMessage(item.label)}</span>
            <ChevronRightIcon className="size-3.5 text-muted-foreground group-data-[highlighted]:text-white/70" />
          </SubmenuTrigger>
          <MenuPortal container={dialogHost ?? void 0}>
            <ContextMenuPositioner className="z-50 outline-none" sideOffset={8}>
              <MenuPopup className={eL}>
                {item.items.map((item2) => (
                  <ContextMenuEntry item={item2} key={item2.id} />
                ))}
              </MenuPopup>
            </ContextMenuPositioner>
          </MenuPortal>
        </SubmenuRoot>
      );
    case `config-toggle`:
      return <ConfigMenuItem label={intl.formatMessage(item.label)} configKey={item.configKey} />;
    case `action`:
      return (
        <MenuItem className={item.destructive ? Ldn : tL} disabled={item.disabled} onClick={item.run}>
          <span className="flex items-center gap-2">
            {item.icon == null ? null : (
              <ContextMenuIcon
                icon={item.icon}
                className="size-3.5 text-muted-foreground group-data-[highlighted]:text-white/70"
              />
            )}
            {intl.formatMessage(item.label, item.labelValues)}
          </span>
          {item.shortcut == null ? null : <span className={zdn}>{QI(item.shortcut).join(``)}</span>}
        </MenuItem>
      );
    default:
      throw Error(`Unknown context menu item kind: ${item}`);
  }
}

function ConfigMenuItem({ label, configKey }) {
  let [value, value2] = cM(configKey);
  return (
    <MenuCheckboxItem className={tL} checked={value} onCheckedChange={value2}>
      <span>{label}</span>
      <span
        className="relative inline-flex h-3.5 w-6 shrink-0 rounded-full border-2 border-transparent transition-colors duration-100 ease-out bg-input"
        style={{
          background: value ? `#77CC66` : void 0,
        }}
      >
        <span
          className={classNames(
            `pointer-events-none block h-2.5 w-2.5 rounded-full bg-background shadow-lg ring-0 transition-transform duration-100 ease-out`,
            value ? `translate-x-2.5` : `translate-x-0`,
          )}
        />
      </span>
    </MenuCheckboxItem>
  );
}

function Udn(arg1, arg2, arg3, arg4) {
  let value = -1,
    value2 = -1;
  for (let value6 of arg4) {
    let index = arg2.getItemInstance(value6).getItemMeta().index;
    index >= 0 && ((value < 0 || index < value) && (value = index), index > value2 && (value2 = index));
  }
  if (value < 0) return;
  let offsetForIndex = arg3.getOffsetForIndex(value, `start`),
    offsetForIndex2 = arg3.getOffsetForIndex(value2, `end`);
  if (offsetForIndex == null || offsetForIndex2 == null) return;
  let value3 = offsetForIndex[0],
    value4 = offsetForIndex2[0],
    scrollTop = arg1.scrollTop,
    value5 = scrollTop;
  scrollTop > value3 ? (value5 = value3) : scrollTop < value4 && (value5 = Math.min(value4, value3));
  value5 !== scrollTop &&
    arg3.scrollToOffset(value5, {
      align: `start`,
    });
}

var Wdn = 12;
var Gdn = 28;
var Kdn = 12;
var qdn = 6;
var Jdn = 4;
function Ydn(arg1) {
  return !arg1.hasLayout();
}

var Xdn = document.createElement(`img`);
Xdn.src = `data:image/gif;base64,R0lGODlhAQABAIAAAAUEBAAAACwAAAAAAQABAAACAkQBADs=`;
function iL(arg1, arg2) {
  if (arg1.properties.resolved.name) return arg1.properties.resolved.name;
  if (arg1.type === `text`) {
    let textContent = arg1.properties.resolved.textContent;
    if (textContent) return textContent;
  }
  return arg2.formatMessage(Nw(arg1.type));
}

function Zdn(arg1) {
  for (let value = arg1; value; value = value.parent) if (value.reusable || O2(value)) return true;
  return false;
}

export {
  $I,
  AnchoredMenu,
  ContextMenu,
  ContextMenuIcon,
  ContextMenuRoot,
  Gdn,
  Jdn,
  Kdn,
  QI,
  Udn,
  Wdn,
  Xdn,
  Ydn,
  Zdn,
  iL,
  qdn,
};
