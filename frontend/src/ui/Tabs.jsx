import {
  KN,
  Kgt,
  MessageCircleIcon,
  PenGlyph21,
  PenGlyph22,
  PenGlyph23,
  PenGlyph24,
  PenGlyph25,
  PenGlyph28,
  PenGlyph29,
  PenGlyph30,
  PenGlyph31,
  PenGlyph34,
  Presence,
  Primitive,
  React,
  RectangleIcon,
  RovingGroup,
  RovingItem,
  SZ,
  ScalingIcon,
  VN,
  WN,
  ZN,
  classNames,
  cmr,
  defineMessages,
  jsxRuntime,
  lmr,
  platform,
  umr,
} from "../runtime.js";

var TabsRoot = React.forwardRef((value, ref) => {
  let {
      __scopeTabs,
      value: value2,
      onValueChange,
      defaultValue,
      orientation = `horizontal`,
      dir: dir2,
      activationMode = `automatic`,
      ...rest
    } = value,
    result = KN(dir2),
    [value3, value4] = WN({
      prop: value2,
      onChange: onValueChange,
      defaultProp: defaultValue ?? ``,
      caller: SZ,
    });
  return jsxRuntime.jsx(lmr, {
    scope: __scopeTabs,
    baseId: ZN(),
    value: value3,
    onValueChange: value4,
    orientation,
    dir: result,
    activationMode,
    children: <Primitive.div dir={result} data-orientation={orientation} {...rest} ref={ref} />,
  });
});
TabsRoot.displayName = SZ;
var fmr = `TabsList`;
var TabsListImpl = React.forwardRef((value, ref) => {
  let { __scopeTabs, loop = true, ...rest } = value,
    result = umr(fmr, __scopeTabs),
    result2 = cmr(__scopeTabs);
  return (
    <RovingGroup asChild {...result2} orientation={result.orientation} dir={result.dir} loop={loop}>
      <Primitive.div role="tablist" aria-orientation={result.orientation} {...rest} ref={ref} />
    </RovingGroup>
  );
});
TabsListImpl.displayName = fmr;
var mmr = `TabsTrigger`;
var TabsTriggerImpl = React.forwardRef((value, ref) => {
  let { __scopeTabs, value: value2, disabled = false, ...rest } = value,
    result = umr(mmr, __scopeTabs),
    result2 = cmr(__scopeTabs),
    result3 = vmr(result.baseId, value2),
    result4 = ymr(result.baseId, value2),
    value3 = value2 === result.value;
  return (
    <RovingItem asChild {...result2} focusable={!disabled} active={value3}>
      <Primitive.button
        type="button"
        role="tab"
        aria-selected={value3}
        aria-controls={result4}
        data-state={value3 ? `active` : `inactive`}
        data-disabled={disabled ? `` : void 0}
        disabled={disabled}
        id={result3}
        {...rest}
        ref={ref}
        onMouseDown={VN(value.onMouseDown, (arg1) => {
          !disabled && arg1.button === 0 && arg1.ctrlKey === false
            ? result.onValueChange(value2)
            : arg1.preventDefault();
        })}
        onKeyDown={VN(value.onKeyDown, (arg1) => {
          [` `, `Enter`].includes(arg1.key) && result.onValueChange(value2);
        })}
        onFocus={VN(value.onFocus, () => {
          let value4 = result.activationMode !== `manual`;
          !value3 && !disabled && value4 && result.onValueChange(value2);
        })}
      />
    </RovingItem>
  );
});
TabsTriggerImpl.displayName = mmr;
var gmr = `TabsContent`;
var TabsContentImpl = React.forwardRef((value, ref) => {
  let { __scopeTabs, value: value2, forceMount, children, ...rest } = value,
    result = umr(gmr, __scopeTabs),
    result2 = vmr(result.baseId, value2),
    result3 = ymr(result.baseId, value2),
    value3 = value2 === result.value,
    ref2 = React.useRef(value3);
  React.useEffect(() => {
    let result4 = requestAnimationFrame(() => (ref2.current = false));
    return () => cancelAnimationFrame(result4);
  }, []);
  return (
    <Presence present={forceMount || value3}>
      {({ present }) => (
        <Primitive.div
          data-state={value3 ? `active` : `inactive`}
          data-orientation={result.orientation}
          role="tabpanel"
          aria-labelledby={result2}
          hidden={!present}
          id={result3}
          tabIndex={0}
          {...rest}
          ref={ref}
          style={{
            ...value.style,
            animationDuration: ref2.current ? `0s` : void 0,
          }}
        >
          {present && children}
        </Primitive.div>
      )}
    </Presence>
  );
});
TabsContentImpl.displayName = gmr;
function vmr(arg1, arg2) {
  return `${arg1}-trigger-${arg2}`;
}

function ymr(arg1, arg2) {
  return `${arg1}-content-${arg2}`;
}

var bmr = TabsRoot;
var Tabs = TabsListImpl;
var TabsListSlot = TabsTriggerImpl;
var TabsTriggerSlot = TabsContentImpl;
var TabsContentSlot = bmr;
var TabsList = React.forwardRef(({ className, ...rest }, ref) => (
  <Tabs
    ref={ref}
    className={classNames(
      `inline-flex h-9 items-center justify-center rounded-lg bg-muted p-1 text-muted-foreground`,
      className,
    )}
    {...rest}
  />
));
TabsList.displayName = Tabs.displayName;
var TabsTrigger = React.forwardRef(({ className, ...rest }, ref) => (
  <TabsListSlot
    ref={ref}
    className={classNames(
      `inline-flex items-center justify-center whitespace-nowrap rounded-md px-3 py-1 text-sm font-medium ring-offset-background transition-all focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 data-[state=active]:bg-background data-[state=active]:text-foreground data-[state=active]:shadow`,
      className,
    )}
    {...rest}
  />
));
TabsTrigger.displayName = TabsListSlot.displayName;
var TabsContent = React.forwardRef(({ className, ...rest }, ref) => (
  <TabsTriggerSlot
    ref={ref}
    className={classNames(
      `mt-2 ring-offset-background focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2`,
      className,
    )}
    {...rest}
  />
));
TabsContent.displayName = TabsTriggerSlot.displayName;
var CZ = defineMessages({
  cutPath: {
    id: `shortcuts.cutPath`,
    defaultMessage: `Cut`,
    description: `Tool that cuts a path at a point`,
  },
  duplicate: {
    id: `shortcuts.duplicate`,
    defaultMessage: `Duplicate`,
  },
  delete: {
    id: `shortcuts.delete`,
    defaultMessage: `Delete`,
    description: `Delete the selection`,
  },
  group: {
    id: `shortcuts.group`,
    defaultMessage: `Group`,
  },
  ungroup: {
    id: `shortcuts.ungroup`,
    defaultMessage: `Ungroup`,
  },
  frameSelection: {
    id: `shortcuts.frameSelection`,
    defaultMessage: `Frame selection`,
  },
  addFlexLayout: {
    id: `shortcuts.addFlexLayout`,
    defaultMessage: `Add flex layout`,
  },
  removeFlexLayout: {
    id: `shortcuts.removeFlexLayout`,
    defaultMessage: `Remove flex layout`,
  },
  flipHorizontal: {
    id: `shortcuts.flipHorizontal`,
    defaultMessage: `Flip horizontal`,
  },
  flipVertical: {
    id: `shortcuts.flipVertical`,
    defaultMessage: `Flip vertical`,
  },
  eyedropper: {
    id: `shortcuts.eyedropper`,
    defaultMessage: `Eyedropper`,
  },
  undo: {
    id: `shortcuts.undo`,
    defaultMessage: `Undo`,
  },
  redo: {
    id: `shortcuts.redo`,
    defaultMessage: `Redo`,
  },
  createComponent: {
    id: `shortcuts.createComponent`,
    defaultMessage: `Create component`,
  },
  detachInstance: {
    id: `shortcuts.detachInstance`,
    defaultMessage: `Detach instance`,
  },
  replaceInsideInstance: {
    id: `shortcuts.replaceInsideInstance`,
    defaultMessage: `Replace inside instance`,
  },
  copy: {
    id: `shortcuts.copy`,
    defaultMessage: `Copy`,
  },
  cut: {
    id: `shortcuts.cut`,
    defaultMessage: `Cut`,
    description: `Clipboard cut`,
  },
  paste: {
    id: `shortcuts.paste`,
    defaultMessage: `Paste`,
  },
  pasteToReplace: {
    id: `shortcuts.pasteToReplace`,
    defaultMessage: `Paste to replace`,
  },
  copyAsPng: {
    id: `shortcuts.copyAsPng`,
    defaultMessage: `Copy as PNG`,
  },
  copyAsHtml: {
    id: `shortcuts.copyAsHtml`,
    defaultMessage: `Copy as HTML`,
  },
  alignTop: {
    id: `shortcuts.alignTop`,
    defaultMessage: `Align top`,
  },
  alignLeft: {
    id: `shortcuts.alignLeft`,
    defaultMessage: `Align left`,
  },
  alignBottom: {
    id: `shortcuts.alignBottom`,
    defaultMessage: `Align bottom`,
  },
  alignRight: {
    id: `shortcuts.alignRight`,
    defaultMessage: `Align right`,
  },
  alignCenter: {
    id: `shortcuts.alignCenter`,
    defaultMessage: `Align center`,
  },
  alignMiddle: {
    id: `shortcuts.alignMiddle`,
    defaultMessage: `Align middle`,
  },
  textAlignLeft: {
    id: `shortcuts.textAlignLeft`,
    defaultMessage: `Text align left`,
  },
  textAlignCenter: {
    id: `shortcuts.textAlignCenter`,
    defaultMessage: `Text align center`,
  },
  textAlignRight: {
    id: `shortcuts.textAlignRight`,
    defaultMessage: `Text align right`,
  },
  textAlignJustify: {
    id: `shortcuts.textAlignJustify`,
    defaultMessage: `Text align justified`,
  },
  bringForward: {
    id: `shortcuts.bringForward`,
    defaultMessage: `Bring forward`,
  },
  sendBackward: {
    id: `shortcuts.sendBackward`,
    defaultMessage: `Send backward`,
  },
  bringToFront: {
    id: `shortcuts.bringToFront`,
    defaultMessage: `Bring to front`,
  },
  sendToBack: {
    id: `shortcuts.sendToBack`,
    defaultMessage: `Send to back`,
  },
  save: {
    id: `shortcuts.save`,
    defaultMessage: `Save`,
  },
  newChat: {
    id: `shortcuts.newChat`,
    defaultMessage: `New chat`,
  },
  newFile: {
    id: `shortcuts.newFile`,
    defaultMessage: `New file`,
  },
  openFile: {
    id: `shortcuts.openFile`,
    defaultMessage: `Open file`,
  },
  pixelGrid: {
    id: `shortcuts.pixelGrid`,
    defaultMessage: `Pixel grid`,
    description: `Show or hide the pixel grid`,
  },
  snapToPixelGrid: {
    id: `shortcuts.snapToPixelGrid`,
    defaultMessage: `Snap to pixel grid`,
  },
  commentMarkers: {
    id: `shortcuts.commentMarkers`,
    defaultMessage: `Comment markers`,
    description: `Show or hide comment markers on the canvas`,
  },
  keyboardShortcuts: {
    id: `shortcuts.keyboardShortcuts`,
    defaultMessage: `Keyboard shortcuts`,
  },
  toggleChat: {
    id: `shortcuts.toggleChat`,
    defaultMessage: `Toggle chat`,
  },
  newChatTab: {
    id: `shortcuts.newChatTab`,
    defaultMessage: `New chat tab`,
  },
  nextChatTab: {
    id: `shortcuts.nextChatTab`,
    defaultMessage: `Next chat tab`,
  },
  previousChatTab: {
    id: `shortcuts.previousChatTab`,
    defaultMessage: `Previous chat tab`,
  },
  promptHistory: {
    id: `shortcuts.promptHistory`,
    defaultMessage: `Prompt history`,
  },
  move: {
    id: `shortcuts.move`,
    defaultMessage: `Move`,
    description: `Tool that selects and moves layers`,
  },
  scale: {
    id: `shortcuts.scale`,
    defaultMessage: `Scale`,
    description: `Tool that resizes layers proportionally`,
  },
  hand: {
    id: `shortcuts.hand`,
    defaultMessage: `Hand`,
    description: `Tool that pans the canvas`,
  },
  comment: {
    id: `shortcuts.comment`,
    defaultMessage: `Comment`,
    description: `Tool that adds a comment`,
  },
  zoomHold: {
    id: `shortcuts.zoomHold`,
    defaultMessage: `Zoom (hold)`,
  },
  frame: {
    id: `shortcuts.frame`,
    defaultMessage: `Frame`,
    description: `Frame tool`,
  },
  text: {
    id: `shortcuts.text`,
    defaultMessage: `Text`,
  },
  stickyNote: {
    id: `shortcuts.stickyNote`,
    defaultMessage: `Sticky note`,
  },
  rectangle: {
    id: `shortcuts.rectangle`,
    defaultMessage: `Rectangle`,
  },
  ellipse: {
    id: `shortcuts.ellipse`,
    defaultMessage: `Ellipse`,
  },
  pen: {
    id: `shortcuts.pen`,
    defaultMessage: `Pen`,
  },
  selectPoints: {
    id: `shortcuts.selectPoints`,
    defaultMessage: `Select points`,
  },
  editPointsOfASelectedShape: {
    id: `shortcuts.editPointsOfASelectedShape`,
    defaultMessage: `Edit points of a selected shape`,
  },
  finishEditing: {
    id: `shortcuts.finishEditing`,
    defaultMessage: `Finish editing`,
  },
  selectAllPoints: {
    id: `shortcuts.selectAllPoints`,
    defaultMessage: `Select all points`,
  },
  duplicateSelection: {
    id: `shortcuts.duplicateSelection`,
    defaultMessage: `Duplicate selection`,
  },
  dragOffADuplicate: {
    id: `shortcuts.dragOffADuplicate`,
    defaultMessage: `Drag off a duplicate`,
  },
  connectSelectedPoints: {
    id: `shortcuts.connectSelectedPoints`,
    defaultMessage: `Connect selected points`,
  },
  nudgeSelectionForBigNudge: {
    id: `shortcuts.nudgeSelectionForBigNudge`,
    defaultMessage: `Nudge selection (⇧ for big nudge)`,
  },
  deleteSelectedPointsSegmentsOrHandles: {
    id: `shortcuts.deleteSelectedPointsSegmentsOrHandles`,
    defaultMessage: `Delete selected points, segments, or handles`,
  },
  addAPoint: {
    id: `shortcuts.addAPoint`,
    defaultMessage: `Add a point`,
  },
  moveAPointWithoutDrawing: {
    id: `shortcuts.moveAPointWithoutDrawing`,
    defaultMessage: `Move a point without drawing`,
  },
  insertPointOnSegment: {
    id: `shortcuts.insertPointOnSegment`,
    defaultMessage: `Insert point on segment`,
  },
  toggleSmoothAndCorner: {
    id: `shortcuts.toggleSmoothAndCorner`,
    defaultMessage: `Toggle smooth and corner`,
    description: `Switch a path point between smooth and corner`,
  },
  pullSymmetricHandles: {
    id: `shortcuts.pullSymmetricHandles`,
    defaultMessage: `Pull symmetric handles`,
  },
  breakHandleSymmetry: {
    id: `shortcuts.breakHandleSymmetry`,
    defaultMessage: `Break handle symmetry`,
  },
  bendIntoACurve: {
    id: `shortcuts.bendIntoACurve`,
    defaultMessage: `Bend into a curve`,
  },
  bendWithoutMovingNeighbors: {
    id: `shortcuts.bendWithoutMovingNeighbors`,
    defaultMessage: `Bend without moving neighbors`,
  },
  straightenSegment: {
    id: `shortcuts.straightenSegment`,
    defaultMessage: `Straighten segment`,
  },
  selectAllConnectedPoints: {
    id: `shortcuts.selectAllConnectedPoints`,
    defaultMessage: `Select all connected points`,
  },
  selectAll: {
    id: `shortcuts.selectAll`,
    defaultMessage: `Select all`,
  },
  deselect: {
    id: `shortcuts.deselect`,
    defaultMessage: `Deselect`,
  },
  selectChildren: {
    id: `shortcuts.selectChildren`,
    defaultMessage: `Select children`,
  },
  selectParent: {
    id: `shortcuts.selectParent`,
    defaultMessage: `Select parent`,
  },
  select: {
    id: `shortcuts.select`,
    defaultMessage: `Select`,
    description: `Click to select a layer`,
  },
  addToSelection: {
    id: `shortcuts.addToSelection`,
    defaultMessage: `Add to selection`,
  },
  deepSelect: {
    id: `shortcuts.deepSelect`,
    defaultMessage: `Deep select`,
  },
  boxSelect: {
    id: `shortcuts.boxSelect`,
    defaultMessage: `Box select`,
  },
  addToBoxSelection: {
    id: `shortcuts.addToBoxSelection`,
    defaultMessage: `Add to box selection`,
  },
  deepBoxSelect: {
    id: `shortcuts.deepBoxSelect`,
    defaultMessage: `Deep box select`,
  },
  zoom: {
    id: `shortcuts.zoom`,
    defaultMessage: `Zoom`,
  },
  zoomIn: {
    id: `shortcuts.zoomIn`,
    defaultMessage: `Zoom in`,
  },
  zoomOut: {
    id: `shortcuts.zoomOut`,
    defaultMessage: `Zoom out`,
  },
  zoomTo100: {
    id: `shortcuts.zoomTo100`,
    defaultMessage: `Zoom to 100%`,
  },
  zoomToFit: {
    id: `shortcuts.zoomToFit`,
    defaultMessage: `Zoom to fit`,
  },
  zoomToSelection: {
    id: `shortcuts.zoomToSelection`,
    defaultMessage: `Zoom to selection`,
  },
  zoomInAtPointer: {
    id: `shortcuts.zoomInAtPointer`,
    defaultMessage: `Zoom in at pointer`,
  },
  zoomOutAtPointer: {
    id: `shortcuts.zoomOutAtPointer`,
    defaultMessage: `Zoom out at pointer`,
  },
  zoomToRegion: {
    id: `shortcuts.zoomToRegion`,
    defaultMessage: `Zoom to region`,
  },
  pan: {
    id: `shortcuts.pan`,
    defaultMessage: `Pan`,
    description: `Move the canvas view`,
  },
  panHorizontally: {
    id: `shortcuts.panHorizontally`,
    defaultMessage: `Pan horizontally`,
  },
  panByDragging: {
    id: `shortcuts.panByDragging`,
    defaultMessage: `Pan by dragging`,
  },
  categoryEditing: {
    id: `shortcuts.category.editing`,
    defaultMessage: `Editing`,
  },
  categoryComponents: {
    id: `shortcuts.category.components`,
    defaultMessage: `Components`,
  },
  categoryClipboard: {
    id: `shortcuts.category.clipboard`,
    defaultMessage: `Clipboard`,
  },
  categoryAlign: {
    id: `shortcuts.category.align`,
    defaultMessage: `Align`,
  },
  categoryTextAlign: {
    id: `shortcuts.category.textAlign`,
    defaultMessage: `Text alignment`,
  },
  categoryOrdering: {
    id: `shortcuts.category.ordering`,
    defaultMessage: `Ordering`,
  },
  categoryFile: {
    id: `shortcuts.category.file`,
    defaultMessage: `File`,
  },
  categoryView: {
    id: `shortcuts.category.view`,
    defaultMessage: `View`,
  },
  categoryAiChat: {
    id: `shortcuts.category.aiChat`,
    defaultMessage: `AI Chat`,
  },
  categoryGeneral: {
    id: `shortcuts.category.general`,
    defaultMessage: `General`,
    description: `Shortcut group heading`,
  },
  categoryShapes: {
    id: `shortcuts.category.shapes`,
    defaultMessage: `Shapes`,
  },
  categoryTools: {
    id: `shortcuts.category.tools`,
    defaultMessage: `Tools`,
  },
  categorySelection: {
    id: `shortcuts.category.selection`,
    defaultMessage: `Selection`,
  },
  categoryPenTool: {
    id: `shortcuts.category.penTool`,
    defaultMessage: `Pen tool`,
  },
  categoryPointsHandles: {
    id: `shortcuts.category.pointsHandles`,
    defaultMessage: `Points & handles`,
  },
  categorySegments: {
    id: `shortcuts.category.segments`,
    defaultMessage: `Segments`,
  },
  categoryLayers: {
    id: `shortcuts.category.layers`,
    defaultMessage: `Layers`,
  },
  categoryMouse: {
    id: `shortcuts.category.mouse`,
    defaultMessage: `Mouse`,
  },
  categoryZoom: {
    id: `shortcuts.category.zoom`,
    defaultMessage: `Zoom`,
  },
  categoryMove: {
    id: `shortcuts.category.move`,
    defaultMessage: `Move`,
    description: `Shortcuts that move the canvas view`,
  },
  tabApp: {
    id: `shortcuts.tab.app`,
    defaultMessage: `App`,
    description: `Tab with application-wide shortcuts`,
  },
  tabTools: {
    id: `shortcuts.tab.tools`,
    defaultMessage: `Tools`,
  },
  tabDesign: {
    id: `shortcuts.tab.design`,
    defaultMessage: `Design`,
    description: `Tab with layer editing shortcuts`,
  },
  tabArrange: {
    id: `shortcuts.tab.arrange`,
    defaultMessage: `Arrange`,
  },
  tabSelection: {
    id: `shortcuts.tab.selection`,
    defaultMessage: `Selection`,
  },
  tabNavigation: {
    id: `shortcuts.tab.navigation`,
    defaultMessage: `Navigation`,
  },
  tabPath: {
    id: `shortcuts.tab.path`,
    defaultMessage: `Path`,
    description: `Tab with vector path editing shortcuts`,
  },
  keyDoubleClick: {
    id: `shortcuts.key.doubleClick`,
    defaultMessage: `Double click`,
  },
  keyClick: {
    id: `shortcuts.key.click`,
    defaultMessage: `Click`,
  },
  keyDrag: {
    id: `shortcuts.key.drag`,
    defaultMessage: `Drag`,
  },
  keyScroll: {
    id: `shortcuts.key.scroll`,
    defaultMessage: `Scroll`,
  },
  keyMiddle: {
    id: `shortcuts.key.middle`,
    defaultMessage: `Middle`,
    description: `Middle mouse button`,
  },
  keyArrows: {
    id: `shortcuts.key.arrows`,
    defaultMessage: `Arrows`,
    description: `Arrow keys`,
  },
});
var wZ = platform.cmdKey;
var TZ = platform.altKey;
var Omr = [
  {
    category: CZ.categoryEditing,
    shortcuts: [
      {
        keys: [[wZ, `D`]],
        description: CZ.duplicate,
      },
      {
        keys: [[`⌫`]],
        description: CZ.delete,
      },
      {
        keys: [[wZ, `G`]],
        description: CZ.group,
      },
      {
        keys: [
          [wZ, `⌫`],
          [wZ, `⇧`, `G`],
        ],
        description: CZ.ungroup,
      },
      {
        keys: [[wZ, TZ, `G`]],
        description: CZ.frameSelection,
      },
      {
        keys: [[`⇧`, `A`]],
        description: CZ.addFlexLayout,
      },
      {
        keys: [[`⇧`, TZ, `A`]],
        description: CZ.removeFlexLayout,
      },
      {
        keys: [[`⇧`, `H`]],
        description: CZ.flipHorizontal,
      },
      {
        keys: [[`⇧`, `V`]],
        description: CZ.flipVertical,
      },
      {
        keys: platform.isMac ? [[`I`], [`Ctrl`, `C`]] : [[`I`]],
        description: CZ.eyedropper,
        hidden: !Kgt(),
      },
      {
        keys: [[wZ, `Z`]],
        description: CZ.undo,
      },
      {
        keys: [[wZ, `⇧`, `Z`]],
        description: CZ.redo,
      },
    ],
  },
  {
    category: CZ.categoryComponents,
    shortcuts: [
      {
        keys: [[wZ, TZ, `K`]],
        description: CZ.createComponent,
      },
      {
        keys: [[wZ, TZ, `X`]],
        description: CZ.detachInstance,
      },
      {
        keys: [[TZ, `⇧`, `R`]],
        description: CZ.replaceInsideInstance,
      },
    ],
  },
  {
    category: CZ.categoryClipboard,
    shortcuts: [
      {
        keys: [[wZ, `C`]],
        description: CZ.copy,
      },
      {
        keys: [[wZ, `X`]],
        description: CZ.cut,
      },
      {
        keys: [[wZ, `V`]],
        description: CZ.paste,
      },
      {
        keys: [[wZ, `⇧`, `R`]],
        description: CZ.pasteToReplace,
      },
      {
        keys: [[wZ, `⇧`, `C`]],
        description: CZ.copyAsPng,
      },
      {
        keys: [[wZ, TZ, `C`]],
        description: CZ.copyAsHtml,
      },
    ],
  },
];
var kmr = [
  {
    category: CZ.categoryAlign,
    shortcuts: [
      {
        keys: [[TZ, `W`]],
        description: CZ.alignTop,
      },
      {
        keys: [[TZ, `A`]],
        description: CZ.alignLeft,
      },
      {
        keys: [[TZ, `S`]],
        description: CZ.alignBottom,
      },
      {
        keys: [[TZ, `D`]],
        description: CZ.alignRight,
      },
      {
        keys: [[TZ, `H`]],
        description: CZ.alignCenter,
      },
      {
        keys: [[TZ, `V`]],
        description: CZ.alignMiddle,
      },
    ],
  },
  {
    category: CZ.categoryTextAlign,
    shortcuts: [
      {
        keys: [[wZ, TZ, `L`]],
        description: CZ.textAlignLeft,
      },
      {
        keys: [[wZ, TZ, `T`]],
        description: CZ.textAlignCenter,
      },
      {
        keys: [[wZ, TZ, `R`]],
        description: CZ.textAlignRight,
      },
      {
        keys: [[wZ, TZ, `J`]],
        description: CZ.textAlignJustify,
      },
    ],
  },
  {
    category: CZ.categoryOrdering,
    shortcuts: [
      {
        keys: [[wZ, `]`]],
        description: CZ.bringForward,
      },
      {
        keys: [[wZ, `[`]],
        description: CZ.sendBackward,
      },
      {
        keys: [[`]`]],
        description: CZ.bringToFront,
      },
      {
        keys: [[`[`]],
        description: CZ.sendToBack,
      },
    ],
  },
];
var Amr = [
  {
    category: CZ.categoryFile,
    shortcuts: [
      {
        keys: [[wZ, `S`]],
        description: CZ.save,
      },
      {
        keys: [[wZ, `N`]],
        description: CZ.newChat,
      },
      {
        keys: [[wZ, `⇧`, `N`]],
        description: CZ.newFile,
      },
      {
        keys: [[wZ, `O`]],
        description: CZ.openFile,
      },
    ],
  },
  {
    category: CZ.categoryView,
    shortcuts: [
      {
        keys: [[wZ, `'`]],
        description: CZ.pixelGrid,
      },
      {
        keys: [[wZ, `⇧`, `'`]],
        description: CZ.snapToPixelGrid,
      },
      {
        keys: [[`⇧`, `C`]],
        description: CZ.commentMarkers,
      },
      {
        keys: [[`?`]],
        description: CZ.keyboardShortcuts,
      },
    ],
  },
  {
    category: CZ.categoryAiChat,
    shortcuts: [
      {
        keys: [[wZ, `K`]],
        description: CZ.toggleChat,
      },
      {
        keys: [[wZ, `T`]],
        description: CZ.newChatTab,
      },
      {
        keys: [[`Ctrl`, `⇥`]],
        description: CZ.nextChatTab,
      },
      {
        keys: [[`Ctrl`, `⇧`, `⇥`]],
        description: CZ.previousChatTab,
      },
      {
        keys: [[`↑`, `↓`]],
        description: CZ.promptHistory,
      },
    ],
  },
];
var jmr = [
  {
    category: CZ.categoryGeneral,
    shortcuts: [
      {
        keys: [[`V`]],
        description: CZ.move,
        icon: PenGlyph25,
      },
      {
        keys: [[`K`]],
        description: CZ.scale,
        icon: ScalingIcon,
      },
      {
        keys: [[`H`]],
        description: CZ.hand,
        icon: PenGlyph31,
      },
      {
        keys: [[`C`]],
        description: CZ.comment,
        icon: MessageCircleIcon,
      },
      {
        keys: [[`Z`]],
        description: CZ.zoomHold,
        icon: PenGlyph23,
      },
    ],
  },
  {
    category: CZ.categoryShapes,
    shortcuts: [
      {
        keys: [[`A`], [`F`]],
        description: CZ.frame,
        icon: PenGlyph29,
      },
      {
        keys: [[`T`]],
        description: CZ.text,
        icon: PenGlyph28,
      },
      {
        keys: [[`N`]],
        description: CZ.stickyNote,
        icon: PenGlyph30,
      },
      {
        keys: [[`R`]],
        description: CZ.rectangle,
        icon: RectangleIcon,
      },
      {
        keys: [[`O`]],
        description: CZ.ellipse,
        icon: PenGlyph34,
      },
      {
        keys: [[`P`]],
        description: CZ.pen,
        icon: PenGlyph21,
      },
    ],
  },
];
var Mmr = [
  {
    category: CZ.categoryTools,
    shortcuts: [
      {
        keys: [[`P`]],
        description: CZ.pen,
        icon: PenGlyph21,
      },
      {
        keys: [[`V`]],
        description: CZ.selectPoints,
        icon: PenGlyph24,
      },
      {
        keys: [[`X`]],
        description: CZ.cutPath,
        icon: PenGlyph22,
      },
      {
        keys: [[`↵`]],
        description: CZ.editPointsOfASelectedShape,
      },
      {
        keys: [[`↵`], [`Esc`]],
        description: CZ.finishEditing,
      },
    ],
  },
  {
    category: CZ.categorySelection,
    shortcuts: [
      {
        keys: [[wZ, `A`]],
        description: CZ.selectAllPoints,
      },
      {
        keys: [[wZ, `D`]],
        description: CZ.duplicateSelection,
      },
      {
        keys: [[TZ, CZ.keyDrag]],
        description: CZ.dragOffADuplicate,
      },
      {
        keys: [[wZ, `J`]],
        description: CZ.connectSelectedPoints,
      },
      {
        keys: [[CZ.keyArrows]],
        description: CZ.nudgeSelectionForBigNudge,
      },
      {
        keys: [[`⌫`]],
        description: CZ.deleteSelectedPointsSegmentsOrHandles,
      },
    ],
  },
  {
    category: CZ.categoryPenTool,
    shortcuts: [
      {
        keys: [[CZ.keyClick]],
        description: CZ.addAPoint,
      },
      {
        keys: [[TZ, CZ.keyDrag]],
        description: CZ.moveAPointWithoutDrawing,
      },
      {
        keys: [[TZ, CZ.keyClick]],
        description: CZ.insertPointOnSegment,
      },
    ],
  },
  {
    category: CZ.categoryPointsHandles,
    shortcuts: [
      {
        keys: [[CZ.keyDoubleClick]],
        description: CZ.toggleSmoothAndCorner,
      },
      {
        keys: [[wZ, CZ.keyDrag]],
        description: CZ.pullSymmetricHandles,
      },
      {
        keys: [[TZ, CZ.keyDrag]],
        description: CZ.breakHandleSymmetry,
      },
    ],
  },
  {
    category: CZ.categorySegments,
    shortcuts: [
      {
        keys: [[wZ, CZ.keyDrag]],
        description: CZ.bendIntoACurve,
      },
      {
        keys: [[wZ, TZ, CZ.keyDrag]],
        description: CZ.bendWithoutMovingNeighbors,
      },
      {
        keys: [[wZ, CZ.keyDoubleClick]],
        description: CZ.straightenSegment,
      },
      {
        keys: [[CZ.keyDoubleClick]],
        description: CZ.selectAllConnectedPoints,
      },
    ],
  },
];
var Nmr = [
  {
    category: CZ.categoryGeneral,
    shortcuts: [
      {
        keys: [[wZ, `A`]],
        description: CZ.selectAll,
      },
      {
        keys: [[`Esc`]],
        description: CZ.deselect,
      },
    ],
  },
  {
    category: CZ.categoryLayers,
    shortcuts: [
      {
        keys: [[`↵`]],
        description: CZ.selectChildren,
      },
      {
        keys: [[`⇧`, `↵`]],
        description: CZ.selectParent,
      },
    ],
  },
  {
    category: CZ.categoryMouse,
    shortcuts: [
      {
        keys: [[CZ.keyClick]],
        description: CZ.select,
      },
      {
        keys: [[`⇧`, CZ.keyClick]],
        description: CZ.addToSelection,
      },
      {
        keys: [[wZ, CZ.keyClick]],
        description: CZ.deepSelect,
      },
      {
        keys: [[CZ.keyDrag]],
        description: CZ.boxSelect,
      },
      {
        keys: [[`⇧`, CZ.keyDrag]],
        description: CZ.addToBoxSelection,
      },
      {
        keys: [[wZ, CZ.keyDrag]],
        description: CZ.deepBoxSelect,
      },
    ],
  },
];
var Pmr = [
  {
    category: CZ.categoryZoom,
    shortcuts: [
      {
        keys: [[wZ, CZ.keyScroll]],
        description: CZ.zoom,
      },
      {
        keys: [[wZ, `+`]],
        description: CZ.zoomIn,
      },
      {
        keys: [[wZ, `-`]],
        description: CZ.zoomOut,
      },
      {
        keys: [[wZ, `0`]],
        description: CZ.zoomTo100,
      },
      {
        keys: [[`⇧`, `1`]],
        description: CZ.zoomToFit,
      },
      {
        keys: [[`⇧`, `2`]],
        description: CZ.zoomToSelection,
      },
      {
        keys: [[`Z`, CZ.keyClick]],
        description: CZ.zoomInAtPointer,
      },
      {
        keys: [[`Z`, TZ, CZ.keyClick]],
        description: CZ.zoomOutAtPointer,
      },
      {
        keys: [[`Z`, CZ.keyDrag]],
        description: CZ.zoomToRegion,
      },
    ],
  },
  {
    category: CZ.categoryMove,
    shortcuts: [
      {
        keys: [[CZ.keyScroll]],
        description: CZ.pan,
      },
      {
        keys: [[`⇧`, CZ.keyScroll]],
        description: CZ.panHorizontally,
      },
      {
        keys: [[`Space`, CZ.keyDrag]],
        description: CZ.panByDragging,
      },
      {
        keys: [[CZ.keyMiddle, CZ.keyDrag]],
        description: CZ.panByDragging,
      },
    ],
  },
];
var Fmr = [
  {
    id: `app`,
    label: CZ.tabApp,
    sections: Amr,
  },
  {
    id: `tools`,
    label: CZ.tabTools,
    sections: jmr,
  },
  {
    id: `design`,
    label: CZ.tabDesign,
    sections: Omr,
  },
  {
    id: `arrange`,
    label: CZ.tabArrange,
    sections: kmr,
  },
  {
    id: `selection`,
    label: CZ.tabSelection,
    sections: Nmr,
  },
  {
    id: `navigation`,
    label: CZ.tabNavigation,
    sections: Pmr,
  },
  {
    id: `path`,
    label: CZ.tabPath,
    sections: Mmr,
  },
];
function Imr(arg1, arg2) {
  return typeof arg2 == `string` ? arg2 : arg1.formatMessage(arg2);
}

export { Fmr, Imr, TabsContent, TabsContentSlot, TabsList, TabsTrigger };
