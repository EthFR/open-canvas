import {
  $Fe,
  $_,
  $e,
  $x,
  A2,
  A8t,
  B6,
  Bx,
  C3,
  C5,
  C6,
  D2,
  EKe,
  F$e,
  F3t,
  FHe,
  FrameConfirmDialog,
  Gb,
  Gx,
  H6,
  HS,
  Ib,
  J,
  J2,
  Jx,
  LS,
  LXe,
  MS,
  NXe,
  O2,
  Ow,
  P3t,
  PXe,
  Q4,
  Qx,
  R6,
  RS,
  T6,
  TextNode,
  US,
  V6,
  Wx,
  X2,
  Xb,
  Xw,
  Xx,
  ZFe,
  Zx,
  _3,
  _x,
  a7,
  crt,
  d5,
  defineMessages,
  e1,
  e5,
  f3,
  fT,
  g5,
  h3,
  h7,
  hZe,
  ha,
  j2,
  j4,
  jsxRuntime,
  jw,
  lb,
  mx,
  n5,
  o3,
  q,
  qbt,
  qx,
  r1,
  rrt,
  s3,
  subscribeLocale,
  t5,
  t6,
  tS,
  u5,
  u6,
  v2,
  vT,
  w6,
  wL,
  wZe,
  wi,
  xZe,
  y4,
  z6,
} from "../runtime.js";

var WS = defineMessages({
  file: {
    id: `actions.category.file`,
    defaultMessage: `File`,
  },
  edit: {
    id: `actions.category.edit`,
    defaultMessage: `Edit`,
  },
  arrange: {
    id: `actions.category.arrange`,
    defaultMessage: `Arrange`,
  },
  layout: {
    id: `actions.category.layout`,
    defaultMessage: `Layout`,
  },
  text: {
    id: `actions.category.text`,
    defaultMessage: `Text`,
  },
  components: {
    id: `actions.category.components`,
    defaultMessage: `Components`,
  },
  selection: {
    id: `actions.category.selection`,
    defaultMessage: `Selection`,
  },
  copyAs: {
    id: `actions.category.copyAs`,
    defaultMessage: `Copy as`,
    description: `Command palette section for copy-as-code actions`,
  },
  export: {
    id: `actions.category.export`,
    defaultMessage: `Export`,
  },
  view: {
    id: `actions.category.view`,
    defaultMessage: `View`,
  },
  tools: {
    id: `actions.category.tools`,
    defaultMessage: `Tools`,
  },
  settings: {
    id: `actions.category.settings`,
    defaultMessage: `Settings`,
  },
  application: {
    id: `actions.category.application`,
    defaultMessage: `Application`,
  },
});
function Zht(arg1) {
  switch (arg1) {
    case 0:
      return WS.file;
    case 1:
      return WS.edit;
    case 2:
      return WS.arrange;
    case 3:
      return WS.layout;
    case 4:
      return WS.text;
    case 5:
      return WS.components;
    case 6:
      return WS.selection;
    case 7:
      return WS.copyAs;
    case 8:
      return WS.export;
    case 9:
      return WS.view;
    case 10:
      return WS.tools;
    case 11:
      return WS.settings;
    case 12:
      return WS.application;
    default:
      throw Error(`Unknown action category: ${arg1}`);
  }
}

var GS = (function (arg1) {
  arg1[(arg1.None = 0)] = `None`;
  arg1[(arg1.Mod = 1)] = `Mod`;
  arg1[(arg1.Shift = 2)] = `Shift`;
  arg1[(arg1.Alt = 4)] = `Alt`;
  arg1[(arg1.Ctrl = 8)] = `Ctrl`;
  return arg1;
})({});
var Qht = (function (arg1) {
  arg1[(arg1.All = 0)] = `All`;
  arg1[(arg1.Mac = 1)] = `Mac`;
  return arg1;
})({});
var $ht = new Map();
var egt = [];
function tgt(arg1, arg2) {
  return !fT(arg1, arg2) && !arg2.some((item) => item.parent && qbt(item, arg1));
}

function ngt(arg1, arg2) {
  let result = n5(arg1.selectionManager.selectedNodes, e5.CombineTopLevelFrames, t5.DocumentOrder);
  if (result.length === 0) return;
  let result2 = arg1.scenegraph.beginUpdate();
  if (!result2) return;
  let value = new Set(),
    value2 = new Q4(),
    value3 = new Q4(),
    value4 = new w6(),
    value5 = new w6();
  for (let value6 of result) {
    let result3 = value6.nodes.filter((item) => !item.destroyed),
      value7 = result3[result3.length - 1],
      parent = value7?.parent;
    if (!parent || !tgt(parent, result3)) continue;
    let result4 = parent.childIndex(value7);
    value5.copyFrom(parent.getWorldMatrix()).invert();
    value2.reset();
    for (let value9 of result3)
      (value4.copyFrom(value5).append(value9.getWorldMatrix()),
        value3.copyFrom(value9.localBounds()),
        value3.transform(value4),
        value2.unionBounds(value3));
    let value8;
    switch (arg2) {
      case `group`:
        value8 = lb(`group`, {
          x: value2.minX,
          y: value2.minY,
        });
        break;
      case `frame`:
        value8 = lb(`frame`, {
          x: value2.minX,
          y: value2.minY,
          width: value2.width,
          height: value2.height,
          name: `Frame ${arg1.scenegraph.getNextFrameNumber(arg1.activePage)}`,
          fills: void 0,
          clip: false,
          layoutMode: z6.None,
          horizontalSizing: B6.Fixed,
          verticalSizing: B6.Fixed,
        });
        break;
      default:
        throw Error(`Unknown wrapper type: ${arg2}`);
    }
    let result5 = arg1.scenegraph.createAndInsertNode(result2, void 0, arg2, value8, parent, result4);
    for (let value9 of result3)
      value9.destroyed || arg1.scenegraph.reparentNode(result2, value9, result5);
    value.add(result5);
  }
  arg1.scenegraph.commitBlock(result2, {
    undo: true,
  });
  value.size > 0 && arg1.selectionManager.setSelection(value);
}

var rgt = uC({
  id: `group`,
  icon: 0,
  label: y4({
    id: `actions.group`,
    defaultMessage: `Group selection`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`wrap`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `group`,
  },
  shortcuts: [
    {
      keyCode: h7.G,
      modifiers: 1,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0 && !arg1.insideInstanceStructure;
  },
  run(arg1) {
    ngt(arg1, `group`);
  },
});
var igt = uC({
  id: `frame-selection`,
  icon: 1,
  label: y4({
    id: `actions.frameSelection`,
    defaultMessage: `Frame selection`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`wrap`, `container`, `artboard`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `frame`,
  },
  shortcuts: [
    {
      keyCode: h7.G,
      modifiers: 5,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0 && !arg1.insideInstanceStructure;
  },
  run(arg1) {
    ngt(arg1, `frame`);
  },
});
var agt = uC({
  id: `ungroup`,
  icon: 2,
  label: y4({
    id: `actions.ungroup`,
    defaultMessage: `Ungroup`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`unwrap`, `unframe`],
  unavailableHint: US.selectGroupOrFrame,
  flags: 1,
  analytics: {
    action: `ungroup`,
  },
  shortcuts: [
    {
      keyCode: h7.Backspace,
      modifiers: 1,
    },
    {
      keyCode: h7.G,
      modifiers: 3,
    },
  ],
  enabled(arg1) {
    return arg1.hasUngroupableNode;
  },
  run(arg1) {
    let selectedNodes = arg1.selectionManager.selectedNodes,
      value = new Set(selectedNodes),
      result = arg1.scenegraph.beginUpdate();
    if (result) {
      for (let value2 of selectedNodes) {
        if (!P_t(value2)) continue;
        let parent = value2.parent;
        value.delete(value2);
        let result2 = parent.childIndex(value2),
          result3 = value2.children.slice();
        for (let value3 of result3)
          (arg1.scenegraph.reparentNode(result, value3, parent, result2), result2++, value.add(value3));
        result.deleteNode(value2);
      }
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
      arg1.selectionManager.setSelection(value);
    }
  },
});
var ogt = uC({
  id: `add-layout`,
  icon: 3,
  label: y4({
    id: `actions.addLayout`,
    defaultMessage: `Add flex layout`,
  }),
  category: 3,
  scopes: 1,
  keywords: [`auto layout`, `autolayout`, `flexbox`, `stack`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `add-layout`,
  },
  shortcuts: [
    {
      keyCode: h7.A,
      modifiers: 2,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0 && (!arg1.insideInstanceStructure || arg1.singleFrameWithoutLayout);
  },
  run(arg1) {
    let result = n5(arg1.selectionManager.selectedNodes, e5.CombineTopLevelFrames, t5.DocumentOrder);
    if (result.length === 0) return;
    let result2 = arg1.scenegraph.beginUpdate();
    if (!result2) return;
    let value = new Set(),
      value2 = new w6();
    for (let value3 of result) {
      let value4 = value3.nodes.length === 1 ? value3.nodes[0] : void 0;
      if (value4 && value4.type === `frame` && !value4.hasLayout()) {
        value2.copyFrom(value4.getWorldMatrix()).invert();
        let result7 = A8t(value4.children, value2, value4.localBounds());
        result2.update(value4, result7.properties);
        for (let number2 = 0; number2 < result7.children.length; number2++) {
          let value6 = result7.children[number2];
          N_t(value4) || result2.changeParent(value6.node, value4, number2);
          result2.update(value6.node, value6.properties);
        }
        value.add(value4);
        continue;
      }
      let result3 = value3.nodes.filter((item) => !item.destroyed),
        value5 = result3[result3.length - 1],
        parent = value5?.parent;
      if (!parent || !tgt(parent, result3)) continue;
      let result4 = parent.childIndex(value5);
      value2.copyFrom(parent.getWorldMatrix()).invert();
      let result5 = A8t(result3, value2),
        bounds = result5.bounds;
      if (!bounds) continue;
      let result6 = arg1.scenegraph.createAndInsertNode(
          result2,
          void 0,
          `frame`,
          lb(`frame`, {
            name: `Frame ${arg1.scenegraph.getNextFrameNumber(arg1.activePage)}`,
            x: bounds.minX,
            y: bounds.minY,
            width: bounds.width,
            height: bounds.height,
            fills: void 0,
            clip: false,
            ...result5.properties,
          }),
          parent,
          result4,
        ),
        number = 0;
      for (let value6 of result5.children)
        value6.node.destroyed ||
          (arg1.scenegraph.reparentNode(result2, value6.node, result6, number++),
          result2.update(value6.node, value6.properties));
      value.add(result6);
    }
    arg1.scenegraph.commitBlock(result2, {
      undo: true,
    });
    value.size > 0 && arg1.selectionManager.setSelection(value);
  },
});
var sgt = uC({
  id: `remove-layout`,
  icon: 4,
  label: y4({
    id: `actions.removeLayout`,
    defaultMessage: `Remove flex layout`,
  }),
  category: 3,
  scopes: 1,
  keywords: [`auto layout`, `autolayout`, `flexbox`, `stack`],
  unavailableHint: US.selectFlexFrame,
  flags: 1,
  analytics: {
    action: `remove-layout`,
  },
  shortcuts: [
    {
      keyCode: h7.A,
      modifiers: 6,
    },
  ],
  enabled(arg1) {
    return arg1.hasLayout;
  },
  run(arg1) {
    let result = arg1.scenegraph.beginUpdate();
    if (result) {
      for (let value of arg1.selectionManager.selectedNodes) {
        if (!value.hasLayout()) continue;
        let result2 = value.localBounds();
        result.update(value, {
          layoutMode: z6.None,
          horizontalSizing: B6.Fixed,
          verticalSizing: B6.Fixed,
          width: result2.width,
          height: result2.height,
        });
      }
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
    }
  },
});
function KS(arg1, arg2, arg3, arg4) {
  let value = new w6(),
    value2 = new w6();
  for (let value3 of arg2) {
    if (value3.isInLayout()) continue;
    let worldBounds = value3.getWorldBounds(),
      number = 0,
      number2 = 0;
    switch (arg4) {
      case 0:
        number = arg3.minX - worldBounds.minX;
        break;
      case 1:
        number = arg3.centerX - worldBounds.centerX;
        break;
      case 2:
        number = arg3.maxX - worldBounds.maxX;
        break;
      case 3:
        number2 = arg3.minY - worldBounds.minY;
        break;
      case 4:
        number2 = arg3.centerY - worldBounds.centerY;
        break;
      case 5:
        number2 = arg3.maxY - worldBounds.maxY;
        break;
      default:
        throw Error(`Unknown align direction: ${arg4}`);
    }
    value.set(1, 0, 0, 1, number, number2);
    value2.copyFrom(value3.getWorldMatrix()).prepend(value);
    value3.setWorldTransform(arg1, value2);
  }
}

function qS(arg1) {
  let value = false;
  arg1.movableCount > 0 &&
    (value = arg1.selectionCount > 1 || arg1.singleHasMovableChildren || arg1.singleParentIsContainer);
  return value;
}

function JS(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  if (!result) return;
  let singleSelectedNode = arg1.selectionManager.getSingleSelectedNode(),
    value = false;
  if (
    singleSelectedNode &&
    (singleSelectedNode.type === `frame` || singleSelectedNode.type === `group`)
  ) {
    for (let value2 of singleSelectedNode.children)
      if (!value2.isInLayout()) {
        value = true;
        break;
      }
  }
  if (singleSelectedNode?.parent?.isPage === true && value)
    KS(result, singleSelectedNode.children, singleSelectedNode.getWorldBounds().clone(), arg2);
  else if (
    singleSelectedNode &&
    (singleSelectedNode.parent?.type === `frame` || singleSelectedNode.parent?.type === `group`) &&
    !singleSelectedNode.isInLayout()
  )
    KS(result, [singleSelectedNode], singleSelectedNode.parent.getWorldBounds().clone(), arg2);
  else if (arg1.selectionManager.selectedNodes.size > 1) {
    let result2 = n5(arg1.selectionManager.selectedNodes, e5.CombineTopLevelFrames, t5.Unordered),
      value2 = new Q4();
    for (let value3 of result2) value2.unionBounds(value3.bounds);
    for (let value3 of result2)
      value3.screen
        ? KS(result, value3.nodes, value3.bounds, arg2)
        : KS(result, value3.nodes, value2, arg2);
  }
  arg1.scenegraph.commitBlock(result, {
    undo: true,
  });
}

var cgt = uC({
  id: `align-left`,
  icon: 5,
  label: y4({
    id: `actions.alignLeft`,
    defaultMessage: `Align left`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`alignment`],
  unavailableHint: US.selectLayersToAlign,
  flags: 1,
  analytics: {
    action: `align`,
    direction: `Left`,
  },
  shortcuts: [
    {
      keyCode: h7.A,
      modifiers: 4,
    },
  ],
  enabled(arg1) {
    return qS(arg1);
  },
  run(arg1) {
    JS(arg1, 0);
  },
});
var lgt = uC({
  id: `align-center`,
  icon: 6,
  label: y4({
    id: `actions.alignCenter`,
    defaultMessage: `Align center`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`alignment`, `horizontal center`],
  unavailableHint: US.selectLayersToAlign,
  flags: 1,
  analytics: {
    action: `align`,
    direction: `Center`,
  },
  shortcuts: [
    {
      keyCode: h7.H,
      modifiers: 4,
    },
  ],
  enabled(arg1) {
    return qS(arg1);
  },
  run(arg1) {
    JS(arg1, 1);
  },
});
var ugt = uC({
  id: `align-right`,
  icon: 7,
  label: y4({
    id: `actions.alignRight`,
    defaultMessage: `Align right`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`alignment`],
  unavailableHint: US.selectLayersToAlign,
  flags: 1,
  analytics: {
    action: `align`,
    direction: `Right`,
  },
  shortcuts: [
    {
      keyCode: h7.D,
      modifiers: 4,
    },
  ],
  enabled(arg1) {
    return qS(arg1);
  },
  run(arg1) {
    JS(arg1, 2);
  },
});
var dgt = uC({
  id: `align-top`,
  icon: 8,
  label: y4({
    id: `actions.alignTop`,
    defaultMessage: `Align top`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`alignment`],
  unavailableHint: US.selectLayersToAlign,
  flags: 1,
  analytics: {
    action: `align`,
    direction: `Top`,
  },
  shortcuts: [
    {
      keyCode: h7.W,
      modifiers: 4,
    },
  ],
  enabled(arg1) {
    return qS(arg1);
  },
  run(arg1) {
    JS(arg1, 3);
  },
});
var fgt = uC({
  id: `align-middle`,
  icon: 9,
  label: y4({
    id: `actions.alignMiddle`,
    defaultMessage: `Align middle`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`alignment`, `vertical center`],
  unavailableHint: US.selectLayersToAlign,
  flags: 1,
  analytics: {
    action: `align`,
    direction: `Middle`,
  },
  shortcuts: [
    {
      keyCode: h7.V,
      modifiers: 4,
    },
  ],
  enabled(arg1) {
    return qS(arg1);
  },
  run(arg1) {
    JS(arg1, 4);
  },
});
var pgt = uC({
  id: `align-bottom`,
  icon: 10,
  label: y4({
    id: `actions.alignBottom`,
    defaultMessage: `Align bottom`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`alignment`],
  unavailableHint: US.selectLayersToAlign,
  flags: 1,
  analytics: {
    action: `align`,
    direction: `Bottom`,
  },
  shortcuts: [
    {
      keyCode: h7.S,
      modifiers: 4,
    },
  ],
  enabled(arg1) {
    return qS(arg1);
  },
  run(arg1) {
    JS(arg1, 5);
  },
});
function YS(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  if (result) {
    for (let value of arg1.selectionManager.selectedNodes)
      value.supportedProperties[J.textAlign] &&
        result.update(value, {
          textAlign: arg2,
        });
    arg1.scenegraph.commitBlock(result, {
      undo: true,
    });
  }
}

var mgt = uC({
  id: `text-align-left`,
  icon: 11,
  label: y4({
    id: `actions.textAlignLeft`,
    defaultMessage: `Text align left`,
  }),
  category: 4,
  scopes: 1,
  keywords: [`paragraph`],
  unavailableHint: US.selectText,
  flags: 9,
  analytics: {
    action: `text-align`,
    align: `left`,
  },
  shortcuts: [
    {
      keyCode: h7.L,
      modifiers: 5,
    },
  ],
  enabled(arg1) {
    return arg1.supportsTextAlign;
  },
  run(arg1) {
    YS(arg1, `left`);
  },
});
var hgt = uC({
  id: `text-align-center`,
  icon: 12,
  label: y4({
    id: `actions.textAlignCenter`,
    defaultMessage: `Text align center`,
  }),
  category: 4,
  scopes: 1,
  keywords: [`paragraph`, `middle`],
  unavailableHint: US.selectText,
  flags: 9,
  analytics: {
    action: `text-align`,
    align: `center`,
  },
  shortcuts: [
    {
      keyCode: h7.T,
      modifiers: 5,
    },
  ],
  enabled(arg1) {
    return arg1.supportsTextAlign;
  },
  run(arg1) {
    YS(arg1, `center`);
  },
});
var ggt = uC({
  id: `text-align-right`,
  icon: 13,
  label: y4({
    id: `actions.textAlignRight`,
    defaultMessage: `Text align right`,
  }),
  category: 4,
  scopes: 1,
  keywords: [`paragraph`],
  unavailableHint: US.selectText,
  flags: 9,
  analytics: {
    action: `text-align`,
    align: `right`,
  },
  shortcuts: [
    {
      keyCode: h7.R,
      modifiers: 5,
    },
  ],
  enabled(arg1) {
    return arg1.supportsTextAlign;
  },
  run(arg1) {
    YS(arg1, `right`);
  },
});
var _gt = uC({
  id: `text-align-justify`,
  icon: 14,
  label: y4({
    id: `actions.textAlignJustify`,
    defaultMessage: `Text align justified`,
  }),
  category: 4,
  scopes: 1,
  keywords: [`paragraph`, `align`],
  unavailableHint: US.selectText,
  flags: 9,
  analytics: {
    action: `text-align`,
    align: `justify`,
  },
  shortcuts: [
    {
      keyCode: h7.J,
      modifiers: 5,
    },
  ],
  enabled(arg1) {
    return arg1.supportsTextAlign;
  },
  run(arg1) {
    YS(arg1, `justify`);
  },
});
function vgt(arg1, arg2) {
  let result = n5(arg1.selectionManager.selectedNodes, e5.SplitTopLevelFrames, t5.Unordered);
  if (result.length === 0) return;
  let result2 = arg1.scenegraph.beginUpdate();
  if (!result2) return;
  let value = new w6(),
    value2 = new w6();
  for (let value3 of result) {
    switch (arg2) {
      case 0:
        value.set(-1, 0, 0, 1, value3.bounds.centerX * 2, 0);
        break;
      case 1:
        value.set(1, 0, 0, -1, 0, value3.bounds.centerY * 2);
        break;
      default:
        throw Error(`Unknown flip axis: ${arg2}`);
    }
    for (let value4 of value3.nodes)
      (value2.copyFrom(value4.getWorldMatrix()).prepend(value),
        value4.setWorldTransform(result2, value2));
  }
  arg1.scenegraph.commitBlock(result2, {
    undo: true,
  });
}

var ygt = uC({
  id: `flip-horizontal`,
  icon: 15,
  label: y4({
    id: `actions.flipHorizontal`,
    defaultMessage: `Flip horizontal`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`mirror`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `flip`,
    axis: `Horizontal`,
  },
  shortcuts: [
    {
      keyCode: h7.H,
      modifiers: 2,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    vgt(arg1, 0);
  },
});
var bgt = uC({
  id: `flip-vertical`,
  icon: 16,
  label: y4({
    id: `actions.flipVertical`,
    defaultMessage: `Flip vertical`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`mirror`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `flip`,
    axis: `Vertical`,
  },
  shortcuts: [
    {
      keyCode: h7.V,
      modifiers: 2,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    vgt(arg1, 1);
  },
});
var xgt = uC({
  id: `rotate-right`,
  icon: 17,
  label: y4({
    id: `actions.rotateRight`,
    defaultMessage: `Rotate 90° right`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`turn`, `clockwise`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `rotate`,
    angle: Math.PI / 2,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    Sgt(arg1, Math.PI / 2);
  },
});
uC({
  id: `rotate-left`,
  icon: 93,
  label: y4({
    id: `actions.rotateLeft`,
    defaultMessage: `Rotate 90° left`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`turn`, `counterclockwise`, `anticlockwise`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `rotate`,
    angle: -Math.PI / 2,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    Sgt(arg1, -Math.PI / 2);
  },
});
function Sgt(arg1, arg2) {
  let result = n5(arg1.selectionManager.selectedNodes, e5.SplitTopLevelFrames, t5.Unordered);
  if (result.length === 0) return;
  let result2 = arg1.scenegraph.beginUpdate();
  if (!result2) return;
  let value = new w6(),
    value2 = new w6();
  for (let value3 of result) {
    let centerX = value3.bounds.centerX,
      centerY = value3.bounds.centerY;
    value.identity().translate(-centerX, -centerY).rotate(arg2).translate(centerX, centerY);
    for (let value4 of value3.nodes)
      (value2.copyFrom(value4.getWorldMatrix()).prepend(value),
        value4.setWorldTransform(result2, value2));
  }
  arg1.scenegraph.commitBlock(result2, {
    undo: true,
  });
}

function XS(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  result &&
    (arg1.scenegraph.reorderNodesInParents(result, arg1.selectionManager.selectedNodes, arg2),
    arg1.scenegraph.commitBlock(result, {
      undo: true,
    }));
}

var Cgt = uC({
  id: `bring-to-front`,
  icon: 18,
  label: y4({
    id: `actions.bringToFront`,
    defaultMessage: `Bring to Front`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`order`, `z-index`, `raise`, `top`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `reorder`,
    direction: $x.BringToFront,
  },
  shortcuts: [
    {
      keyCode: h7.BracketRight,
      modifiers: 0,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    XS(arg1, $x.BringToFront);
  },
});
(uC({
  id: `bring-forward`,
  icon: 19,
  label: y4({
    id: `actions.bringForward`,
    defaultMessage: `Bring forward`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`order`, `z-index`, `raise`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `reorder`,
    direction: $x.BringForward,
  },
  shortcuts: [
    {
      keyCode: h7.BracketRight,
      modifiers: 1,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    XS(arg1, $x.BringForward);
  },
}),
  uC({
    id: `send-backward`,
    icon: 20,
    label: y4({
      id: `actions.sendBackward`,
      defaultMessage: `Send backward`,
    }),
    category: 2,
    scopes: 1,
    keywords: [`order`, `z-index`, `lower`],
    unavailableHint: US.nothingSelected,
    flags: 1,
    analytics: {
      action: `reorder`,
      direction: $x.SendBackward,
    },
    shortcuts: [
      {
        keyCode: h7.BracketLeft,
        modifiers: 1,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0;
    },
    run(arg1) {
      XS(arg1, $x.SendBackward);
    },
  }));
var wgt = uC({
  id: `send-to-back`,
  icon: 21,
  label: y4({
    id: `actions.sendToBack`,
    defaultMessage: `Send to Back`,
  }),
  category: 2,
  scopes: 1,
  keywords: [`order`, `z-index`, `lower`, `bottom`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `reorder`,
    direction: $x.SendToBack,
  },
  shortcuts: [
    {
      keyCode: h7.BracketLeft,
      modifiers: 0,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    XS(arg1, $x.SendToBack);
  },
});
var ZS = uC({
  id: `create-component`,
  icon: 22,
  label: y4({
    id: `actions.createComponent`,
    defaultMessage: `Create Component`,
  }),
  category: 5,
  scopes: 1,
  keywords: [`reusable`, `symbol`, `main component`],
  unavailableHint: US.selectNonComponent,
  flags: 1,
  analytics: {
    action: `create-component`,
  },
  shortcuts: [
    {
      keyCode: h7.K,
      modifiers: 5,
      ignoredModifiers: 2,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0 && !arg1.allComponents && !arg1.hasNonReusable;
  },
  run(arg1) {
    let value = false,
      result = arg1.scenegraph.beginUpdate();
    if (result) {
      for (let value2 of arg1.selectionManager.selectedNodes)
        value2.isUnique ? result.setReusable(value2, true) : (value = true);
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
      value &&
        _x.error(
          j4().formatMessage({
            id: `actions.toast.instanceChildrenNotComponents`,
            defaultMessage: `Objects inside a component instance cannot be used as components!`,
          }),
        );
    }
  },
});
var QS = uC({
  id: `detach-component`,
  icon: 23,
  label: y4({
    id: `actions.detachComponent`,
    defaultMessage: `Detach Component`,
  }),
  category: 5,
  scopes: 1,
  keywords: [`reusable`, `unlink`],
  unavailableHint: US.selectComponent,
  flags: 1,
  analytics: {
    action: `detach-component`,
  },
  shortcuts: [
    {
      keyCode: h7.K,
      modifiers: 5,
      ignoredModifiers: 2,
    },
  ],
  enabled(arg1) {
    return arg1.allComponents;
  },
  run(arg1) {
    let result = arg1.scenegraph.beginUpdate();
    if (result) {
      for (let value of arg1.selectionManager.selectedNodes)
        value.isUnique && result.setReusable(value, false);
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
    }
  },
});
var Tgt = uC({
  id: `create-variants`,
  icon: 27,
  label: y4({
    id: `actions.createVariants`,
    defaultMessage: `Create Variants`,
  }),
  category: 5,
  keywords: [`variants`, `component set`, `states`, `sizes`],
  unavailableHint: US.selectSiblingComponents,
  flags: 1,
  analytics: {
    action: `create-variants`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.canCreateVariants;
  },
  run(arg1) {
    let [value] = arg1.selectionManager.selectedNodes,
      parent = value?.parent;
    if (!parent) return;
    if (arg1.selectionManager.selectedNodes.size === 1) {
      Dgt(arg1, value);
      return;
    }
    let result = [...arg1.selectionManager.selectedNodes].sort(
        (left, right) => parent.childIndex(left) - parent.childIndex(right),
      ),
      result2 = arg1.scenegraph.beginUpdate();
    if (!result2) return;
    let result3 = Ogt(arg1, result2, parent, result);
    arg1.scenegraph.commitBlock(result2, {
      undo: true,
    });
    arg1.selectionManager.setSelection(new Set([result3]));
  },
});
var Egt = uC({
  id: `add-variant`,
  icon: 27,
  label: y4({
    id: `actions.addVariant`,
    defaultMessage: `Add Variant`,
  }),
  category: 5,
  keywords: [`variants`, `duplicate`, `component set`, `states`],
  unavailableHint: US.selectComponent,
  flags: 1,
  analytics: {
    action: `add-variant`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.canAddVariant;
  },
  run(arg1) {
    let [value] = arg1.selectionManager.selectedNodes;
    arg1.selectionManager.selectedNodes.size === 1 && $Fe(value) && Dgt(arg1, value);
  },
});
function Dgt(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  if (!result) return;
  let value, value2;
  O2(arg2)
    ? ((value = arg2), (value2 = J2(value, void 0)))
    : ((value = j2(arg2) ?? Ogt(arg1, result, arg2.parent, [arg2])), (value2 = arg2));
  let variants = value.variants,
    [value3, value4] = variants.entries().next().value ?? [`variant`, []],
    result2 = C5(value2.variantClause?.get(value3) ?? `value`, (arg12) => value4.includes(arg12)),
    result3 = arg1.scenegraph.components.copyNode(value2, value);
  if (!value.hasLayout()) {
    let value5 = -1 / 0;
    for (let value8 of value.children) value5 = Math.max(value5, value8.getParentSpaceBounds().maxX);
    let value6 = value5 + $S;
    result.update(result3, {
      x: value6,
    });
    let value7 = value6 + value2.localBounds().width + $S;
    value7 > value.properties.resolved.width &&
      result.update(value, {
        width: value7,
      });
  }
  result.addNode(result3, value);
  X2(result, value, new Map(variants).set(value3, [...value4, result2]));
  result.changeVariants([value], () =>
    result3.setVariantClause(result.rollback, new Map(value2.variantClause).set(value3, result2)),
  );
  arg1.scenegraph.commitBlock(result, {
    undo: true,
  });
  arg1.selectionManager.setSelection(new Set([result3]));
}

var $S = 20;
function Ogt(arg1, arg2, arg3, arg4) {
  let value = new Q4(),
    value2 = new Q4(),
    value3 = new w6(),
    result = arg3.getWorldMatrix().clone().invert();
  for (let value4 of arg4)
    (value3.copyFrom(result).append(value4.getWorldMatrix()),
      value2.copyFrom(value4.localBounds()),
      value2.transform(value3),
      value.unionBounds(value2));
  let result2 = arg1.scenegraph.createAndInsertNode(
      arg2,
      void 0,
      `frame`,
      lb(`frame`, {
        x: value.minX - $S,
        y: value.minY - $S,
        width: value.width + 40,
        height: value.height + 40,
        name: `Variants`,
        fills: void 0,
        strokeFills: [
          {
            type: T6.Color,
            enabled: true,
            color: EKe,
          },
        ],
        strokeWidth: [1, 1, 1, 1],
        lineDash: [4, 2],
        cornerRadius: [5, 5, 5, 5],
        clip: false,
        layoutMode: z6.Horizontal,
        layoutChildSpacing: $S,
        layoutPadding: $S,
        horizontalSizing: B6.FitContent,
        verticalSizing: B6.FitContent,
      }),
      arg3,
      arg3.childIndex(arg4[arg4.length - 1]),
    ),
    items = [];
  for (let value4 of arg4) {
    let result3 = C5(value4.properties.resolved.name ?? `Variant`, (arg12) => items.includes(arg12));
    items.push(result3);
    arg1.scenegraph.reparentNode(arg2, value4, result2);
    arg2.changeVariants([result2], () =>
      value4.setVariantClause(arg2.rollback, new Map([[ZFe, result3]])),
    );
  }
  arg2.changeVariants([result2], () => arg2.setVariants(result2, new Map([[ZFe, items]])));
  return result2;
}

var eC = uC({
  id: `detach-instance`,
  icon: 23,
  label: y4({
    id: `actions.detachInstance`,
    defaultMessage: `Detach Instance`,
  }),
  category: 5,
  scopes: 1,
  keywords: [`unlink`, `break`],
  unavailableHint: US.selectInstance,
  flags: 1,
  analytics: {
    action: `detach-instance`,
  },
  shortcuts: [
    {
      keyCode: h7.X,
      modifiers: 5,
      ignoredModifiers: 2,
    },
  ],
  enabled(arg1) {
    return arg1.hasInstance;
  },
  run(arg1) {
    let result = arg1.scenegraph.beginUpdate();
    if (result) {
      for (let value of arg1.selectionManager.selectedNodes) {
        let node = value.prototype?.node;
        node &&
          value.id !== node.id &&
          arg1.scenegraph.components.copy.detachInstance(
            value,
            (arg12) => arg12 === node,
            result.rollback,
          );
      }
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
      arg1.scenegraph.documentModified();
    }
  },
});
function kgt(arg1) {
  let singleSelectedNode = arg1.selectionManager.getSingleSelectedNode();
  if (
    singleSelectedNode?.prototype?.node &&
    singleSelectedNode.isUnique &&
    singleSelectedNode.prototype.node.page?.document
  )
    return singleSelectedNode.prototype.node;
}

var Agt = uC({
  id: `go-to-component`,
  icon: 24,
  label: y4({
    id: `actions.goToComponent`,
    defaultMessage: `Go to component`,
  }),
  category: 5,
  scopes: 1,
  keywords: [`main component`, `source`, `reveal`],
  unavailableHint: US.selectInstance,
  flags: 0,
  analytics: {
    action: `go-to-component`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.singleInstanceHasComponent;
  },
  run(arg1) {
    let singleSelectedNode = arg1.selectionManager.getSingleSelectedNode(),
      result = kgt(arg1);
    if (!singleSelectedNode || !result) return;
    let document2 = result.page?.document;
    document2?.uri && document2.id !== void 0
      ? arg1.ipc.notify(`load-file`, {
          fileURI: `${document2.uri}#${encodeURIComponent(vT(result.id, document2))}`,
        })
      : (arg1.selectionManager.goToComponent(singleSelectedNode, result),
        arg1.camera.zoomToBounds(result.getWorldBounds(), 40, {
          animate: true,
          maxZoom: 1,
        }));
  },
});
var jgt = uC({
  id: `return-to-instance`,
  icon: 25,
  label: y4({
    id: `actions.returnToInstance`,
    defaultMessage: `Return to instance`,
  }),
  category: 5,
  scopes: 1,
  keywords: [`go back`, `previous`],
  unavailableHint: US.goToComponentFirst,
  flags: 0,
  analytics: {
    action: `return-to-instance`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.canReturnToInstance;
  },
  run(arg1) {
    let result = arg1.selectionManager.returnToInstance();
    result &&
      arg1.camera.zoomToBounds(result.getWorldBounds(), 40, {
        animate: true,
        maxZoom: 1,
      });
  },
});
var Mgt = uC({
  id: `make-slot`,
  icon: 26,
  label: y4({
    id: `actions.makeSlot`,
    defaultMessage: `Make slot`,
  }),
  category: 5,
  scopes: 1,
  keywords: [`placeholder`],
  unavailableHint: US.selectEmptyFrameInComponent,
  flags: 1,
  analytics: {
    action: `make-slot`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.hasFrameWithoutSlot;
  },
  run(arg1) {
    let result = arg1.scenegraph.beginUpdate();
    if (result) {
      for (let value of arg1.selectionManager.selectedNodes)
        value instanceof Xx && value.canBeSlot && !value.slot && value.setSlot(result.rollback, []);
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
    }
  },
});
var Ngt = uC({
  id: `remove-slot`,
  icon: 26,
  label: y4({
    id: `actions.removeSlot`,
    defaultMessage: `Remove slot`,
  }),
  category: 5,
  scopes: 1,
  keywords: [`placeholder`],
  unavailableHint: US.selectSlot,
  flags: 1,
  analytics: {
    action: `remove-slot`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.hasFrameWithSlot;
  },
  run(arg1) {
    let result = arg1.scenegraph.beginUpdate();
    if (result) {
      for (let value of arg1.selectionManager.selectedNodes)
        value instanceof Xx && value.canBeSlot && value.slot && value.setSlot(result.rollback, void 0);
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
    }
  },
});
async function Pgt(arg1, arg2, arg3) {
  let result = Array.from(arg1.selectionManager.selectedNodes);
  if (result.length !== 0)
    try {
      let { code } = await u5(arg1, result, arg2, F$e(arg1.config.data));
      await navigator.clipboard.writeText(code);
      _x.info(
        j4().formatMessage(
          {
            id: `actions.toast.copiedAs`,
            defaultMessage: `Copied as {format}`,
          },
          {
            format: arg3,
          },
        ),
      );
    } catch (error) {
      v2(error);
      _x.error(
        j4().formatMessage(
          {
            id: `actions.toast.copyAsFailed`,
            defaultMessage: `Failed to copy {format}`,
          },
          {
            format: arg3,
          },
        ),
      );
    }
}

var Fgt = uC({
  id: `copy-as-html-css`,
  icon: 28,
  label: y4({
    id: `actions.copyAsHtmlCss`,
    defaultMessage: `Copy as HTML + CSS`,
  }),
  category: 7,
  scopes: 1,
  keywords: [`code`, `export`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `copy-as-code`,
    format: `html-css`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    Pgt(arg1, `html-css`, `HTML`);
  },
});
var Igt = uC({
  id: `copy-as-html-tailwind`,
  icon: 28,
  label: y4({
    id: `actions.copyAsHtmlTailwind`,
    defaultMessage: `Copy as HTML + Tailwind`,
  }),
  category: 7,
  scopes: 1,
  keywords: [`code`, `export`, `css`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `copy-as-code`,
    format: `html-tailwind`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    Pgt(arg1, `html-tailwind`, `Tailwind`);
  },
});
async function Lgt(arg1) {
  let result = Array.from(arg1.selectionManager.selectedNodes);
  if (result.length !== 0)
    try {
      let items = [];
      for (let value of result) items.push(Xb(value));
      await navigator.clipboard.writeText(
        JSON.stringify(items.length === 1 ? items[0] : items, null, 2),
      );
      _x.info(
        j4().formatMessage(
          {
            id: `actions.toast.copiedAs`,
            defaultMessage: `Copied as {format}`,
          },
          {
            format: `JSON`,
          },
        ),
      );
    } catch (error) {
      v2(error);
      _x.error(
        j4().formatMessage(
          {
            id: `actions.toast.copyAsFailed`,
            defaultMessage: `Failed to copy {format}`,
          },
          {
            format: `JSON`,
          },
        ),
      );
    }
}

var Rgt = uC({
  id: `copy-as-json`,
  icon: 29,
  label: y4({
    id: `actions.copyAsJson`,
    defaultMessage: `Copy as JSON`,
  }),
  category: 7,
  scopes: 1,
  keywords: [`code`, `export`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `copy-as-json`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    Lgt(arg1);
  },
});
async function zgt(arg1) {
  let result = Array.from(arg1.selectionManager.selectedNodes);
  if (result.length !== 0)
    try {
      let { data } = await jw(arg1, result, {
        scale: 2,
      });
      await navigator.clipboard.write([
        new ClipboardItem({
          "image/png": new Blob([data], {
            type: `image/png`,
          }),
        }),
      ]);
      _x.info(
        j4().formatMessage(
          {
            id: `actions.toast.copiedAs`,
            defaultMessage: `Copied as {format}`,
          },
          {
            format: `PNG`,
          },
        ),
      );
    } catch (error) {
      v2(error);
      _x.error(
        j4().formatMessage(
          {
            id: `actions.toast.copyAsFailed`,
            defaultMessage: `Failed to copy {format}`,
          },
          {
            format: `PNG`,
          },
        ),
      );
    }
}

var Bgt = uC({
  id: `copy-as-png`,
  icon: 30,
  label: y4({
    id: `actions.copyAsPng`,
    defaultMessage: `Copy as PNG`,
  }),
  category: 7,
  scopes: 1,
  keywords: [`image`, `export`, `screenshot`, `bitmap`],
  unavailableHint: US.nothingSelected,
  flags: 2,
  analytics: {
    action: `copy-as-png`,
  },
  shortcuts: [
    {
      keyCode: h7.C,
      modifiers: 3,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    zgt(arg1);
  },
});
async function Vgt(arg1) {
  let result = Array.from(arg1.selectionManager.selectedNodes);
  if (result.length !== 0)
    try {
      let { data } = await jw(arg1, result, {
        type: Ib.SVG,
      });
      await navigator.clipboard.writeText(new TextDecoder().decode(data));
      _x.info(
        j4().formatMessage(
          {
            id: `actions.toast.copiedAs`,
            defaultMessage: `Copied as {format}`,
          },
          {
            format: `SVG`,
          },
        ),
      );
    } catch (error) {
      v2(error);
      _x.error(
        j4().formatMessage(
          {
            id: `actions.toast.copyAsFailed`,
            defaultMessage: `Failed to copy {format}`,
          },
          {
            format: `SVG`,
          },
        ),
      );
    }
}

var Hgt = uC({
  id: `copy-as-svg`,
  icon: 30,
  label: y4({
    id: `actions.copyAsSvg`,
    defaultMessage: `Copy as SVG`,
  }),
  category: 7,
  scopes: 1,
  keywords: [`image`, `export`, `vector`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `copy-as-svg`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    Vgt(arg1);
  },
});
async function Ugt(arg1, arg2) {
  try {
    await navigator.clipboard.writeText(ha(arg1, arg2));
    _x.info(
      j4().formatMessage({
        id: `actions.toast.linkCopied`,
        defaultMessage: `Copied link`,
      }),
    );
  } catch (error) {
    v2(error);
    _x.error(
      j4().formatMessage({
        id: `actions.toast.linkCopyFailed`,
        defaultMessage: `Failed to copy the link`,
      }),
    );
  }
}

var Wgt = uC({
  id: `copy-link`,
  icon: 120,
  label: y4({
    id: `actions.copyLinkToSelection`,
    defaultMessage: `Copy link to selection`,
  }),
  category: 7,
  scopes: 1,
  keywords: [`url`, `share`],
  flags: 0,
  analytics: {
    action: `copy-link`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.hasDocumentLink;
  },
  run(arg1) {
    arg1.documentLink != null && Ugt(arg1.documentLink(), arg1.nodeToLink().getPath());
  },
});
var Ggt = globalThis;
function Kgt() {
  return Ggt.EyeDropper != null;
}

function qgt(arg1) {
  for (let value = arg1.length - 1; value >= 0; value--) {
    let type = arg1[value].type;
    switch (type) {
      case T6.Color:
      case T6.LinearGradient:
      case T6.RadialGradient:
      case T6.AngularGradient:
      case T6.MeshGradient:
        return value;
      case T6.Image:
      case T6.Shader:
        break;
      default:
        throw Error(`Unknown fill type: ${type}`);
    }
  }
  return -1;
}

async function Jgt() {
  let EyeDropper = Ggt.EyeDropper;
  if (EyeDropper != null)
    try {
      return FHe((await new EyeDropper().open()).sRGBHex);
    } catch (error) {
      if (error instanceof DOMException && error.name === `AbortError`) return;
      v2(error);
      _x.error(
        j4().formatMessage({
          id: `actions.toast.eyedropperFailed`,
          defaultMessage: `Eyedropper failed`,
        }),
      );
    }
}

async function Ygt(arg1) {
  let value = await Jgt();
  if (value != null)
    try {
      let openColorPickers = arg1.openColorPickers;
      if (openColorPickers.length > 0) {
        openColorPickers[openColorPickers.length - 1].setColor(value);
        return;
      }
      if (arg1.selectionManager.selectedNodes.size > 0) {
        let result = arg1.scenegraph.beginUpdate();
        if (!result) return;
        let value2 = false;
        try {
          for (let value3 of arg1.selectionManager.selectedNodes) {
            if (value3.supportsProperty(J.fills)) {
              let result2 = qgt(value3.properties.fills ?? []);
              if (result2 !== -1) {
                let items = [...(value3.properties.fills ?? [])];
                items[result2] = {
                  type: T6.Color,
                  enabled: items[result2].enabled,
                  color: value,
                  blendMode: items[result2].blendMode,
                };
                result.update(value3, {
                  fills: items,
                });
                value2 = true;
                continue;
              }
            }
            if (value3.supportsProperty(J.strokeFills)) {
              let result2 = qgt(value3.properties.strokeFills ?? []);
              if (result2 !== -1) {
                let items = [...(value3.properties.strokeFills ?? [])];
                items[result2] = {
                  type: T6.Color,
                  enabled: items[result2].enabled,
                  color: value,
                  blendMode: items[result2].blendMode,
                };
                result.update(value3, {
                  strokeFills: items,
                });
                value2 = true;
                continue;
              }
            }
            value3.supportsProperty(J.fills) &&
              (result.update(value3, {
                fills: [
                  ...(value3.properties.fills ?? []),
                  {
                    type: T6.Color,
                    enabled: true,
                    color: value,
                  },
                ],
              }),
              (value2 = true));
          }
          value2 &&
            arg1.scenegraph.commitBlock(result, {
              undo: true,
            });
        } catch (error) {
          throw (arg1.scenegraph.rollbackBlock(result), error);
        }
        if (value2) return;
        arg1.scenegraph.rollbackBlock(result);
      }
      await navigator.clipboard.writeText(value.toUpperCase());
      _x.info(
        j4().formatMessage(
          {
            id: `actions.toast.colorCopied`,
            defaultMessage: `Copied {color}`,
          },
          {
            color: value.toUpperCase(),
          },
        ),
      );
    } catch (error) {
      v2(error);
      _x.error(
        j4().formatMessage({
          id: `actions.toast.eyedropperApplyFailed`,
          defaultMessage: `Failed to apply the eyedropper color`,
        }),
      );
    }
}

uC({
  id: `eyedropper`,
  icon: 31,
  label: y4({
    id: `actions.eyedropper`,
    defaultMessage: `Eyedropper`,
  }),
  category: 10,
  scopes: 1,
  keywords: [`color picker`, `sample color`, `pipette`],
  unavailableHint: US.notSupportedHere,
  flags: 0,
  analytics: {
    action: `eyedropper`,
  },
  shortcuts: [
    {
      keyCode: h7.I,
      modifiers: 0,
    },
    {
      keyCode: h7.C,
      modifiers: 8,
      platform: 1,
    },
  ],
  enabled() {
    return Kgt();
  },
  run(arg1) {
    Ygt(arg1);
  },
});
async function Xgt(arg1) {
  for (let value of arg1.selectionManager.selectedNodes)
    value instanceof Qx && arg1.scriptNodeRunner.scheduleExecution(value);
  await arg1.scriptNodeRunner.waitForCompletion();
  let result = arg1.scenegraph.beginUpdate();
  if (result != null)
    try {
      let value = new Set(arg1.selectionManager.selectedNodes);
      for (let value2 of arg1.selectionManager.selectedNodes)
        if (value2 instanceof Qx) {
          let result2 = arg1.scriptNodeRunner.explode(result, value2);
          value.delete(value2);
          value.add(result2);
        }
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
      arg1.selectionManager.setSelection(value);
    } catch (error) {
      arg1.scenegraph.rollbackBlock(result);
      v2(error);
      _x.error(
        j4().formatMessage({
          id: `actions.toast.scriptConvertFailed`,
          defaultMessage: `Failed to convert script to layers`,
        }),
      );
    }
}

var Zgt = uC({
  id: `convert-script-to-layers`,
  icon: 32,
  label: y4({
    id: `actions.convertScriptToLayers`,
    defaultMessage: `Convert to layers`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`script`, `flatten`, `bake`],
  unavailableHint: US.selectScript,
  flags: 1,
  analytics: {
    action: `convert-script-to-layers`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.hasScript;
  },
  run(arg1) {
    Xgt(arg1);
  },
});
var Qgt = uC({
  id: `paste-to-replace`,
  icon: 33,
  label: y4({
    id: `actions.pasteToReplace`,
    defaultMessage: `Paste to replace`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`swap`, `clipboard`],
  unavailableHint: US.nothingSelected,
  flags: 3,
  analytics: {
    action: `paste-to-replace`,
  },
  shortcuts: [
    {
      keyCode: h7.R,
      modifiers: 3,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    arg1.selectionManager.pasteFromClipboard({
      kind: tS.ReplaceSelection,
    });
  },
});
var $gt = uC({
  id: `toggle-comment-markers`,
  icon: 34,
  label: y4({
    id: `actions.toggleCommentMarkers`,
    defaultMessage: `Show comment markers`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`toggle`, `comments`, `hide`],
  flags: 0,
  analytics: {
    action: `toggle-comment-markers`,
  },
  shortcuts: [
    {
      keyCode: h7.C,
      modifiers: 2,
    },
  ],
  setting: `showCommentMarkers`,
  enabled() {
    return true;
  },
  run(arg1) {
    let value = !arg1.config.data.showCommentMarkers;
    arg1.config.set(`showCommentMarkers`, value);
    !value && arg1.activeTool === `comment` && arg1.setActiveTool(arg1.defaultTool);
    value
      ? _x.info(
          j4().formatMessage({
            id: `actions.toast.commentMarkersVisible`,
            defaultMessage: `Comment markers visible`,
          }),
        )
      : _x.info(
          j4().formatMessage({
            id: `actions.toast.commentMarkersHidden`,
            defaultMessage: `Comment markers hidden`,
          }),
        );
  },
});
var e_t = uC({
  id: `zoom-in`,
  icon: 35,
  label: y4({
    id: `actions.zoomIn`,
    defaultMessage: `Zoom in`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`magnify`, `enlarge`],
  flags: 0,
  analytics: {
    action: `zoom-in`,
  },
  shortcuts: [
    {
      keyCode: h7.Equal,
      modifiers: 1,
      ignoredModifiers: 3,
    },
    {
      keyCode: h7.NumpadAdd,
      modifiers: 1,
      ignoredModifiers: 3,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    let value = Math.floor(Math.log2(arg1.camera.zoom)) + 1;
    arg1.camera.setZoom(2 ** value, true);
  },
});
var t_t = uC({
  id: `zoom-out`,
  icon: 36,
  label: y4({
    id: `actions.zoomOut`,
    defaultMessage: `Zoom out`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`shrink`],
  flags: 0,
  analytics: {
    action: `zoom-out`,
  },
  shortcuts: [
    {
      keyCode: h7.Minus,
      modifiers: 1,
      ignoredModifiers: 3,
    },
    {
      keyCode: h7.NumpadSubtract,
      modifiers: 1,
      ignoredModifiers: 3,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    let value = Math.ceil(Math.log2(arg1.camera.zoom)) - 1;
    arg1.camera.setZoom(2 ** value, true);
  },
});
var n_t = uC({
  id: `reset-zoom`,
  icon: 37,
  label: y4({
    id: `actions.resetZoom`,
    defaultMessage: `Zoom to 100%`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`actual size`, `reset zoom`],
  flags: 0,
  analytics: {
    action: `reset-zoom`,
  },
  shortcuts: [
    {
      keyCode: h7.Digit0,
      modifiers: 1,
      ignoredModifiers: 1,
    },
    {
      keyCode: h7.Numpad0,
      modifiers: 1,
      ignoredModifiers: 1,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.camera.setZoom(1, true);
  },
});
(uC({
  id: `zoom-to-50`,
  icon: 36,
  label: y4({
    id: `actions.zoomTo50`,
    defaultMessage: `Zoom to 50%`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`half`, `zoom level`],
  flags: 0,
  analytics: {
    action: `zoom-to`,
    zoom: 0.5,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.camera.setZoom(0.5, true);
  },
}),
  uC({
    id: `zoom-to-200`,
    icon: 35,
    label: y4({
      id: `actions.zoomTo200`,
      defaultMessage: `Zoom to 200%`,
    }),
    category: 9,
    scopes: 1,
    keywords: [`double`, `zoom level`],
    flags: 0,
    analytics: {
      action: `zoom-to`,
      zoom: 2,
    },
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.camera.setZoom(2, true);
    },
  }));
var r_t = uC({
  id: `zoom-to-fit`,
  icon: 38,
  label: y4({
    id: `actions.zoomToFit`,
    defaultMessage: `Zoom to fit`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`fit all`, `overview`, `show everything`],
  flags: 0,
  analytics: {
    action: `zoom-to-fit`,
  },
  shortcuts: [
    {
      keyCode: h7.Digit1,
      modifiers: 2,
      ignoredModifiers: 2,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.scenegraph.updateLayout();
    let worldBounds = arg1.activePage.getWorldBounds();
    worldBounds.isEmpty() ||
      arg1.camera.zoomToBounds(worldBounds, 40, {
        animate: true,
      });
  },
});
var i_t = uC({
  id: `zoom-to-selection`,
  icon: 39,
  label: y4({
    id: `actions.zoomToSelection`,
    defaultMessage: `Zoom to selection`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`focus`, `frame selection`],
  flags: 0,
  analytics: {
    action: `zoom-to-selection`,
  },
  shortcuts: [
    {
      keyCode: h7.Digit2,
      modifiers: 2,
      ignoredModifiers: 2,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    let worldspaceBounds = arg1.selectionManager.getWorldspaceBounds();
    if (worldspaceBounds != null) {
      arg1.camera.zoomToBounds(worldspaceBounds, 40, {
        animate: true,
      });
      return;
    }
    arg1.scenegraph.updateLayout();
    let worldBounds = arg1.activePage.getWorldBounds();
    worldBounds.isEmpty() ||
      arg1.camera.zoomToBounds(worldBounds, 40, {
        animate: true,
      });
  },
});
(uC({
  id: `undo`,
  icon: 40,
  label: y4({
    id: `actions.undo`,
    defaultMessage: `Undo`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`revert`, `back`],
  flags: 3,
  shortcuts: [
    {
      keyCode: h7.Z,
      modifiers: 1,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.undoManager.undo();
  },
}),
  uC({
    id: `redo`,
    icon: 41,
    label: y4({
      id: `actions.redo`,
      defaultMessage: `Redo`,
    }),
    category: 1,
    scopes: 1,
    keywords: [`repeat`],
    flags: 3,
    shortcuts: [
      {
        keyCode: h7.Z,
        modifiers: 3,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.undoManager.redo();
    },
  }),
  uC({
    id: `duplicate`,
    icon: 42,
    label: y4({
      id: `actions.duplicate`,
      defaultMessage: `Duplicate`,
    }),
    category: 1,
    scopes: 1,
    keywords: [`clone`, `copy`],
    unavailableHint: US.nothingSelected,
    flags: 1,
    analytics: {
      action: `duplicate`,
    },
    shortcuts: [
      {
        keyCode: h7.D,
        modifiers: 1,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0;
    },
    run(arg1) {
      arg1.selectionManager.duplicateSelectedNodes();
    },
  }));
var a_t = uC({
  id: `delete`,
  icon: 43,
  label: y4({
    id: `actions.delete`,
    defaultMessage: `Delete`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`remove`, `erase`, `trash`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  analytics: {
    action: `delete`,
  },
  shortcuts: [
    {
      keyCode: h7.Backspace,
      modifiers: 0,
    },
    {
      keyCode: h7.Delete,
      modifiers: 0,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    arg1.selectionManager.removeSelectedNodes();
  },
});
(uC({
  id: `copy`,
  icon: 90,
  label: y4({
    id: `actions.copy`,
    defaultMessage: `Copy`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`clipboard`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `copy`,
  },
  shortcuts: [
    {
      keyCode: h7.C,
      modifiers: 1,
      displayOnly: true,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    arg1.selectionManager.copyToClipboard();
  },
}),
  uC({
    id: `cut`,
    icon: 91,
    label: y4({
      id: `actions.cut`,
      defaultMessage: `Cut`,
    }),
    category: 1,
    scopes: 1,
    keywords: [`clipboard`],
    unavailableHint: US.nothingSelected,
    flags: 1,
    analytics: {
      action: `cut`,
    },
    shortcuts: [
      {
        keyCode: h7.X,
        modifiers: 1,
        displayOnly: true,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0;
    },
    run(arg1) {
      arg1.selectionManager.cutToClipboard();
    },
  }),
  uC({
    id: `paste`,
    icon: 92,
    label: y4({
      id: `actions.paste`,
      defaultMessage: `Paste`,
    }),
    category: 1,
    scopes: 1,
    keywords: [`clipboard`, `insert`],
    flags: 1,
    analytics: {
      action: `paste`,
    },
    shortcuts: [
      {
        keyCode: h7.V,
        modifiers: 1,
        displayOnly: true,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.selectionManager.pasteFromClipboard({
        kind: tS.Auto,
      });
    },
  }));
function tC(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  if (!result) return;
  let smallNudge = arg1.config.data.smallNudge;
  arg1.input?.modifiers.shift === true && (smallNudge = arg1.config.data.bigNudge);
  let number = 0,
    number2 = 0;
  switch (arg2) {
    case 0:
      number = -smallNudge;
      break;
    case 1:
      number2 = -smallNudge;
      break;
    case 2:
      number = smallNudge;
      break;
    case 3:
      number2 = smallNudge;
      break;
    default:
      throw Error(`Unknown nudge direction: ${arg2}`);
  }
  for (let value of arg1.selectionManager.selectedNodes)
    if (!value.isInLayout()) {
      let worldPosition = value.getWorldPosition(),
        result2 = value.worldToParent(worldPosition.x + number, worldPosition.y + number2);
      result.update(value, {
        x: result2.x,
        y: result2.y,
      });
    }
  arg1.scenegraph.commitBlock(result, {
    undo: true,
  });
}

function nC(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  if (!result) return;
  let items = [],
    items2 = [];
  for (let value of arg1.selectionManager.selectedNodes)
    if (value.isInLayout()) {
      let direction = value.parent?.layout.direction;
      direction === R6.Horizontal ? items2.push(value) : direction === R6.Vertical && items.push(value);
    }
  let SendBackward = $x.SendBackward,
    BringForward = $x.BringForward;
  switch (
    (arg1.input?.modifiers.alt === true &&
      ((SendBackward = $x.SendToBack), (BringForward = $x.BringToFront)),
    arg2)
  ) {
    case 0:
      arg1.scenegraph.reorderNodesInParents(result, items2, SendBackward);
      break;
    case 1:
      arg1.scenegraph.reorderNodesInParents(result, items, SendBackward);
      break;
    case 2:
      arg1.scenegraph.reorderNodesInParents(result, items2, BringForward);
      break;
    case 3:
      arg1.scenegraph.reorderNodesInParents(result, items, BringForward);
      break;
    default:
      throw Error(`Unknown nudge direction: ${arg2}`);
  }
  arg1.scenegraph.commitBlock(result, {
    undo: true,
  });
}

(uC({
  id: `nudge-left`,
  icon: 44,
  label: y4({
    id: `actions.nudgeLeft`,
    defaultMessage: `Nudge left`,
  }),
  category: 2,
  scopes: 1,
  flags: 5,
  shortcuts: [
    {
      keyCode: h7.ArrowLeft,
      modifiers: 0,
      ignoredModifiers: 6,
    },
  ],
  enabled(arg1) {
    return arg1.movableCount > 0;
  },
  run(arg1) {
    tC(arg1, 0);
  },
}),
  uC({
    id: `nudge-up`,
    icon: 45,
    label: y4({
      id: `actions.nudgeUp`,
      defaultMessage: `Nudge up`,
    }),
    category: 2,
    scopes: 1,
    flags: 5,
    shortcuts: [
      {
        keyCode: h7.ArrowUp,
        modifiers: 0,
        ignoredModifiers: 6,
      },
    ],
    enabled(arg1) {
      return arg1.movableCount > 0;
    },
    run(arg1) {
      tC(arg1, 1);
    },
  }),
  uC({
    id: `nudge-right`,
    icon: 46,
    label: y4({
      id: `actions.nudgeRight`,
      defaultMessage: `Nudge right`,
    }),
    category: 2,
    scopes: 1,
    flags: 5,
    shortcuts: [
      {
        keyCode: h7.ArrowRight,
        modifiers: 0,
        ignoredModifiers: 6,
      },
    ],
    enabled(arg1) {
      return arg1.movableCount > 0;
    },
    run(arg1) {
      tC(arg1, 2);
    },
  }),
  uC({
    id: `nudge-down`,
    icon: 47,
    label: y4({
      id: `actions.nudgeDown`,
      defaultMessage: `Nudge down`,
    }),
    category: 2,
    scopes: 1,
    flags: 5,
    shortcuts: [
      {
        keyCode: h7.ArrowDown,
        modifiers: 0,
        ignoredModifiers: 6,
      },
    ],
    enabled(arg1) {
      return arg1.movableCount > 0;
    },
    run(arg1) {
      tC(arg1, 3);
    },
  }),
  uC({
    id: `move-left-in-layout`,
    icon: 44,
    label: y4({
      id: `actions.moveLeftInLayout`,
      defaultMessage: `Move left in layout`,
    }),
    category: 3,
    scopes: 1,
    flags: 5,
    shortcuts: [
      {
        keyCode: h7.ArrowLeft,
        modifiers: 0,
        ignoredModifiers: 6,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0 && arg1.movableCount === 0;
    },
    run(arg1) {
      nC(arg1, 0);
    },
  }),
  uC({
    id: `move-up-in-layout`,
    icon: 45,
    label: y4({
      id: `actions.moveUpInLayout`,
      defaultMessage: `Move up in layout`,
    }),
    category: 3,
    scopes: 1,
    flags: 5,
    shortcuts: [
      {
        keyCode: h7.ArrowUp,
        modifiers: 0,
        ignoredModifiers: 6,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0 && arg1.movableCount === 0;
    },
    run(arg1) {
      nC(arg1, 1);
    },
  }),
  uC({
    id: `move-right-in-layout`,
    icon: 46,
    label: y4({
      id: `actions.moveRightInLayout`,
      defaultMessage: `Move right in layout`,
    }),
    category: 3,
    scopes: 1,
    flags: 5,
    shortcuts: [
      {
        keyCode: h7.ArrowRight,
        modifiers: 0,
        ignoredModifiers: 6,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0 && arg1.movableCount === 0;
    },
    run(arg1) {
      nC(arg1, 2);
    },
  }),
  uC({
    id: `move-down-in-layout`,
    icon: 47,
    label: y4({
      id: `actions.moveDownInLayout`,
      defaultMessage: `Move down in layout`,
    }),
    category: 3,
    scopes: 1,
    flags: 5,
    shortcuts: [
      {
        keyCode: h7.ArrowDown,
        modifiers: 0,
        ignoredModifiers: 6,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0 && arg1.movableCount === 0;
    },
    run(arg1) {
      nC(arg1, 3);
    },
  }),
  uC({
    id: `show-interface`,
    icon: 81,
    label: y4({
      id: `actions.showInterface`,
      defaultMessage: `Show UI`,
    }),
    category: 9,
    scopes: 1,
    flags: 4,
    requiresUi: 9,
    analytics: {
      action: `show-interface`,
    },
    shortcuts: [
      {
        keyCode: h7.Escape,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 11);
    },
  }),
  uC({
    id: `deselect`,
    icon: 48,
    label: y4({
      id: `actions.deselect`,
      defaultMessage: `Deselect`,
    }),
    category: 6,
    scopes: 1,
    keywords: [`clear selection`, `select none`],
    unavailableHint: US.nothingSelected,
    flags: 0,
    shortcuts: [
      {
        keyCode: h7.Escape,
        modifiers: 0,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0;
    },
    run(arg1) {
      let selectedNodes = arg1.selectionManager.selectedNodes,
        [value] = selectedNodes;
      selectedNodes.size === 1 && value instanceof Xw && value.isPickerEngaged
        ? arg1.eventEmitter.emit(`cancelBrowserNodePicker`, value)
        : arg1.selectionManager.clearSelection();
    },
  }),
  uC({
    id: `select-all`,
    icon: 49,
    label: y4({
      id: `actions.selectAll`,
      defaultMessage: `Select all`,
    }),
    category: 6,
    scopes: 1,
    keywords: [`everything`, `siblings`],
    flags: 2,
    analytics: {
      action: `select-all`,
    },
    shortcuts: [
      {
        keyCode: h7.A,
        modifiers: 1,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      if (arg1.selectionManager.selectedNodes.size === 0)
        arg1.selectionManager.setSelection(new Set(arg1.activePage.children));
      else {
        let value = null;
        for (let value2 of arg1.selectionManager.selectedNodes)
          if (value == null) value = value2.parent;
          else if (value2.parent !== value) {
            value = null;
            break;
          }
        value && arg1.selectionManager.setSelection(new Set(value.children));
      }
    },
  }),
  uC({
    id: `select-parent`,
    icon: 50,
    label: y4({
      id: `actions.selectParent`,
      defaultMessage: `Select parent`,
    }),
    category: 6,
    scopes: 1,
    keywords: [`up`, `container`],
    unavailableHint: US.nothingSelected,
    flags: 0,
    analytics: {
      action: `select-parent`,
    },
    shortcuts: [
      {
        keyCode: h7.Enter,
        modifiers: 2,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0;
    },
    run(arg1) {
      let value = new Set(arg1.selectionManager.selectedNodes);
      for (let value2 of arg1.selectionManager.selectedNodes) {
        let parent = value2.parent;
        parent && !parent.isPage && (value.add(parent), value.delete(value2));
      }
      arg1.selectionManager.setSelection(value);
    },
  }));
var o_t = uC({
  id: `import-browser`,
  icon: 115,
  label: y4({
    id: `actions.importBrowser`,
    defaultMessage: `Import browser page as editable layers`,
  }),
  category: 1,
  keywords: [`capture`, `browser`, `page`, `html`, `layers`],
  flags: 1,
  scopes: 1,
  requiresUi: 0,
  analytics: {
    action: `import-browser`,
  },
  shortcuts: [
    {
      keyCode: h7.Enter,
      modifiers: 0,
    },
  ],
  enabled(arg1) {
    return arg1.hasInteractiveBrowsers;
  },
  run(arg1) {
    for (let value of c_t(arg1)) value.isLive && arg1.eventEmitter.emit(`importBrowserNode`, value);
  },
});
(uC({
  id: `enter-selection`,
  icon: 51,
  label: y4({
    id: `actions.enterSelection`,
    defaultMessage: `Edit selection`,
  }),
  category: 6,
  scopes: 1,
  keywords: [`enter`, `select children`, `edit text`, `edit path`, `crop`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `enter-selection`,
  },
  shortcuts: [
    {
      keyCode: h7.Enter,
      modifiers: 0,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    let selectedNodes = arg1.selectionManager.selectedNodes,
      singleSelectedNode = arg1.selectionManager.getSingleSelectedNode();
    if (singleSelectedNode instanceof TextNode) {
      arg1.textEditorManager.startTextEditing(new LXe(singleSelectedNode, arg1));
      return;
    }
    if (singleSelectedNode instanceof qx) {
      arg1.textEditorManager.startTextEditing(new Jx(singleSelectedNode, arg1));
      return;
    }
    let value = new Set(selectedNodes),
      value2 = false;
    for (let value4 of selectedNodes)
      if ((value4.type === `frame` || value4.type === `group`) && value4.children.length > 0) {
        for (let value5 of value4.children) value.add(value5);
        value.delete(value4);
        value2 = true;
      }
    if (value2) {
      arg1.selectionManager.setSelection(value);
      return;
    }
    if (
      singleSelectedNode &&
      (singleSelectedNode.type === `frame` || singleSelectedNode.type === `rectangle`) &&
      rrt.enterForNode(arg1, singleSelectedNode)
    )
      return;
    let value3 = true;
    for (let value4 of selectedNodes)
      if (!(value4 instanceof Bx)) {
        value3 = false;
        break;
      }
    value3 && MS.enterForNodes(arg1, Array.from(selectedNodes));
  },
}),
  uC({
    id: `replace-inside-instance`,
    icon: 33,
    label: y4({
      id: `actions.replaceInsideInstance`,
      defaultMessage: `Replace inside instance`,
    }),
    category: 5,
    scopes: 1,
    keywords: [`swap`, `override`, `restore`],
    unavailableHint: US.nothingSelected,
    flags: 1,
    analytics: {
      action: `replace-inside-instance`,
    },
    shortcuts: [
      {
        keyCode: h7.R,
        modifiers: 6,
        ignoredModifiers: 1,
      },
    ],
    enabled(arg1) {
      return arg1.selectionCount > 0;
    },
    run(arg1) {
      let selectedNodes = arg1.selectionManager.selectedNodes;
      if (selectedNodes.size === 2) {
        let result = selectedNodes.values().find((item) => item.parent?.prototype?.node === void 0),
          result2 = selectedNodes.values().find((item) => item.parent?.prototype?.node !== void 0);
        if (result && result2) {
          let result3 = arg1.scenegraph.beginUpdate();
          if (!result3) return;
          let parent = result2.parent,
            result4 = parent.childIndex(result2),
            { x, y } = result2.getParentSpaceBounds();
          result3.deleteNode(result2);
          result3.changeParent(result, parent, result4, true);
          result3.update(result, result.layoutPositionToLocalPosition(x, y));
          arg1.scenegraph.commitBlock(result3, {
            undo: true,
          });
          arg1.scenegraph.documentModified();
        }
      } else if (selectedNodes.size === 1) {
        let value = [...selectedNodes][0];
        if (value.prototype?.node) {
          let result = arg1.scenegraph.beginUpdate();
          if (!result) return;
          value.prototype.childrenOverridden
            ? result.restoreInstanceChildren(value)
            : result.clearChildren(value);
          arg1.scenegraph.commitBlock(result, {
            undo: true,
          });
        }
      }
    },
  }));
var rC = uC({
  id: `start-presentation`,
  icon: 52,
  label: y4({
    id: `actions.startPresentation`,
    defaultMessage: `Start presentation`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`slides`, `present`, `play`, `slideshow`],
  flags: 0,
  analytics: {
    action: `start-presentation`,
  },
  shortcuts: [
    {
      keyCode: h7.Enter,
      modifiers: 1,
      ignoredModifiers: 2,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    iC.enabled(arg1.actions.getState()) ? arg1.actions.run(iC) : arg1.slidesManager.startPresentation();
  },
});
var iC = uC({
  id: `present-browser`,
  icon: 52,
  label: y4({
    id: `actions.presentBrowser`,
    defaultMessage: `Present browser`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`present`, `browser`, `page`, `fullscreen`],
  flags: 0,
  analytics: {
    action: `present-browser`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.allBrowsersWithPages;
  },
  run(arg1) {
    arg1.stateManager.presentBrowsers(
      Array.from(arg1.selectionManager.selectedNodes)
        .filter((item) => item instanceof Xw)
        .slice(-5)
        .sort((left, right) => left.getWorldBounds().x - right.getWorldBounds().x),
    );
  },
});
function s_t(arg1) {
  return arg1 instanceof Xw && arg1.isInteracting && !arg1.isHandedOff;
}

function c_t(arg1) {
  if (arg1.browserManager?.isSidebarFocused()) return [];
  let state = arg1.stateManager.state;
  return state instanceof LS ? state.nodes : Array.from(arg1.selectionManager.selectedNodes).filter(s_t);
}

var l_t = uC({
  id: `reload-browser`,
  icon: 111,
  label: y4({
    id: `actions.reloadBrowser`,
    defaultMessage: `Reload browser`,
  }),
  category: 9,
  keywords: [`refresh`, `browser`, `page`],
  flags: 0,
  scopes: 3,
  requiresUi: 0,
  analytics: {
    action: `reload-browser`,
  },
  shortcuts: [
    {
      keyCode: h7.R,
      modifiers: 1,
    },
  ],
  enabled(arg1) {
    return arg1.hasBrowserTargets || window.IS_DEV === true;
  },
  run(arg1) {
    let result = c_t(arg1);
    if (result.length > 0) for (let value of result) arg1.eventEmitter.emit(`reloadBrowserNode`, value);
    else
      arg1.actions.hasUiFlag(11)
        ? arg1.browserManager?.navigatePanel(`reload`)
        : window.IS_DEV === true && window.location.reload();
  },
});
function u_t(arg1, arg2) {
  let result = c_t(arg1);
  if (result.length === 0) arg1.browserManager?.navigatePanel(arg2);
  else for (let value of result) arg1.eventEmitter.emit(`navigateBrowserNode`, value, arg2);
}

(uC({
  id: `browser-back`,
  icon: 44,
  label: y4({
    id: `actions.browserBack`,
    defaultMessage: `Browser back`,
  }),
  category: 9,
  keywords: [`history`, `previous page`, `navigate`],
  flags: 0,
  scopes: 3,
  requiresUi: 0,
  analytics: {
    action: `browser-back`,
  },
  shortcuts: [
    {
      keyCode: h7.ArrowLeft,
      modifiers: 1,
    },
  ],
  enabled(arg1) {
    return arg1.hasBrowserTargets;
  },
  run(arg1) {
    u_t(arg1, `back`);
  },
}),
  uC({
    id: `browser-forward`,
    icon: 46,
    label: y4({
      id: `actions.browserForward`,
      defaultMessage: `Browser forward`,
    }),
    category: 9,
    keywords: [`history`, `next page`, `navigate`],
    flags: 0,
    scopes: 3,
    requiresUi: 0,
    analytics: {
      action: `browser-forward`,
    },
    shortcuts: [
      {
        keyCode: h7.ArrowRight,
        modifiers: 1,
      },
    ],
    enabled(arg1) {
      return arg1.hasBrowserTargets;
    },
    run(arg1) {
      u_t(arg1, `forward`);
    },
  }),
  uC({
    id: `edit-browser-url`,
    icon: 113,
    label: y4({
      id: `actions.editBrowserUrl`,
      defaultMessage: `Edit browser URL`,
    }),
    category: 9,
    keywords: [`address`, `location`, `link`, `open`],
    flags: 0,
    scopes: 3,
    requiresUi: 0,
    analytics: {
      action: `edit-browser-url`,
    },
    shortcuts: [
      {
        keyCode: h7.L,
        modifiers: 1,
      },
    ],
    enabled(arg1) {
      return arg1.canEditBrowserUrl;
    },
    run(arg1) {
      let singleSelectedNode = arg1.selectionManager.getSingleSelectedNode();
      singleSelectedNode != null &&
      s_t(singleSelectedNode) &&
      !(arg1.stateManager.state instanceof LS) &&
      !arg1.browserManager?.isSidebarFocused()
        ? arg1.textEditorManager.startTextEditing(new TC(singleSelectedNode, arg1))
        : arg1.eventEmitter.emit(`uiCommand`, 37);
    },
  }),
  uC({
    id: `stop-presentation`,
    icon: 112,
    label: y4({
      id: `actions.stopPresentation`,
      defaultMessage: `Stop presenting`,
    }),
    category: 9,
    scopes: 6,
    flags: 0,
    shortcuts: [
      {
        keyCode: h7.Escape,
        modifiers: 0,
      },
      {
        keyCode: h7.Enter,
        modifiers: 1,
        ignoredModifiers: 2,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      let state = arg1.stateManager.state;
      (state instanceof RS || state instanceof LS) && state.stop();
    },
  }),
  uC({
    id: `next-slide`,
    icon: 46,
    label: y4({
      id: `actions.nextSlide`,
      defaultMessage: `Next slide`,
    }),
    category: 9,
    scopes: 4,
    flags: 0,
    shortcuts: [
      {
        keyCode: h7.ArrowRight,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      let state = arg1.stateManager.state;
      state instanceof RS && state.step(1);
    },
  }),
  uC({
    id: `previous-slide`,
    icon: 44,
    label: y4({
      id: `actions.previousSlide`,
      defaultMessage: `Previous slide`,
    }),
    category: 9,
    scopes: 4,
    flags: 0,
    shortcuts: [
      {
        keyCode: h7.ArrowLeft,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      let state = arg1.stateManager.state;
      state instanceof RS && state.step(-1);
    },
  }));
var d_t = uC({
  id: `add-page`,
  icon: 108,
  label: y4({
    id: `actions.addPage`,
    defaultMessage: `Add page`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`new page`, `create page`, `insert page`, `blank page`, `canvas`],
  flags: 1,
  analytics: {
    action: `add-page`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    let document2 = arg1.documentManager.document,
      result = arg1.scenegraph.beginUpdate();
    if (!result) return;
    let result2 = arg1.scenegraph.createAndInsertNode(
      result,
      void 0,
      `page`,
      lb(`page`),
      document2.rootNode,
      document2.pages.indexOf(arg1.activePage) + 1,
    );
    arg1.scenegraph.commitBlock(result, {
      undo: true,
    });
    arg1.setActivePage(result2);
  },
});
(uC({
  id: `duplicate-page`,
  icon: 110,
  label: y4({
    id: `actions.duplicatePage`,
    defaultMessage: `Duplicate page`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`copy page`, `clone page`, `pages`],
  flags: 1,
  analytics: {
    action: `duplicate-page`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    f_t(arg1, [arg1.activePage]);
  },
}),
  uC({
    id: `delete-page`,
    icon: 109,
    label: y4({
      id: `actions.deletePage`,
      defaultMessage: `Delete page`,
    }),
    category: 1,
    scopes: 1,
    keywords: [`remove page`, `pages`],
    unavailableHint: US.lastPage,
    flags: 1,
    analytics: {
      action: `delete-page`,
    },
    shortcuts: [],
    enabled(arg1) {
      return arg1.pageCount > 1;
    },
    run(arg1) {
      m_t(arg1, [arg1.activePage]);
    },
  }));
function f_t(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  if (!result) return [];
  let items = [];
  for (let value of arg2) {
    if (value.destroyed) continue;
    let parent = value.parent;
    items.push(
      arg1.fileManager.copyPage(result, value, void 0, parent, parent.children.indexOf(value) + 1),
    );
  }
  arg1.scenegraph.commitBlock(result, {
    undo: true,
  });
  items.length !== 0 && arg1.setActivePage(items[0]);
  return items;
}

function p_t(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  if (!result) return;
  let rootNode = arg1.documentManager.document.rootNode;
  for (let number = 0; number < arg2.length; number++)
    result.changeParent(arg2[number], rootNode, number);
  arg1.scenegraph.commitBlock(result, {
    undo: true,
  });
}

function m_t(arg1, arg2) {
  let number = 0;
  for (let value of arg2) value.destroyed || number++;
  if (number === 0 || number >= arg1.documentManager.document.pages.length) return;
  let result = arg1.scenegraph.beginUpdate();
  if (result) {
    for (let value of arg2) value.destroyed || result.deleteNode(value);
    arg1.scenegraph.commitBlock(result, {
      undo: true,
    });
  }
}

(uC({
  id: `toggle-snap-to-pixel-grid`,
  icon: 53,
  label: y4({
    id: `actions.toggleSnapToPixelGrid`,
    defaultMessage: `Snap to pixel grid`,
  }),
  category: 11,
  scopes: 1,
  keywords: [`toggle`, `round to pixels`, `pixel perfect`],
  flags: 0,
  analytics: {
    action: `toggle-snap-to-pixel-grid`,
  },
  shortcuts: [
    {
      keyCode: h7.Quote,
      modifiers: 3,
    },
  ],
  setting: `roundToPixels`,
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.config.set(`roundToPixels`, !arg1.config.data.roundToPixels);
    arg1.config.data.roundToPixels
      ? _x.info(
          j4().formatMessage({
            id: `actions.toast.snapToPixelGridOn`,
            defaultMessage: `Snap to pixel grid enabled`,
          }),
        )
      : _x.info(
          j4().formatMessage({
            id: `actions.toast.snapToPixelGridOff`,
            defaultMessage: `Snap to pixel grid disabled`,
          }),
        );
  },
}),
  uC({
    id: `toggle-pixel-grid`,
    icon: 54,
    label: y4({
      id: `actions.togglePixelGrid`,
      defaultMessage: `Show pixel grid`,
    }),
    category: 11,
    scopes: 1,
    keywords: [`toggle`, `hide grid`],
    flags: 0,
    analytics: {
      action: `toggle-pixel-grid`,
    },
    shortcuts: [
      {
        keyCode: h7.Quote,
        modifiers: 1,
      },
    ],
    setting: `showPixelGrid`,
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.config.set(`showPixelGrid`, !arg1.config.data.showPixelGrid);
      arg1.requestFrame();
      arg1.config.data.showPixelGrid
        ? _x.info(
            j4().formatMessage({
              id: `actions.toast.pixelGridVisible`,
              defaultMessage: `Pixel grid visible`,
            }),
          )
        : _x.info(
            j4().formatMessage({
              id: `actions.toast.pixelGridHidden`,
              defaultMessage: `Pixel grid hidden`,
            }),
          );
    },
  }));
var h_t = uC({
  id: `open-settings`,
  icon: 55,
  label: y4({
    id: `actions.openSettings`,
    defaultMessage: `Open settings…`,
  }),
  category: 11,
  keywords: [`preferences`, `options`, `config`],
  flags: 0,
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 1);
  },
});
(uC({
  id: `open-agent-settings`,
  icon: 56,
  label: y4({
    id: `actions.openAgentSettings`,
    defaultMessage: `Open agent settings…`,
  }),
  category: 11,
  keywords: [`agents`, `ai`, `claude`, `codex`, `models`, `preferences`],
  flags: 0,
  requiresUi: 3,
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 2);
  },
}),
  uC({
    id: `keyboard-shortcuts`,
    icon: 77,
    label: y4({
      id: `actions.keyboardShortcuts`,
      defaultMessage: `Keyboard shortcuts`,
    }),
    category: 12,
    keywords: [`help`, `hotkeys`, `keys`, `cheatsheet`],
    flags: 0,
    analytics: {
      action: `keyboard-shortcuts`,
    },
    shortcuts: [
      {
        keyCode: h7.Slash,
        modifiers: 2,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 5);
    },
  }));
var g_t = uC({
  id: `toggle-theme`,
  icon: 61,
  label: y4({
    id: `actions.toggleTheme`,
    defaultMessage: `Switch to dark mode`,
  }),
  activeLabel: {
    when: 12,
    label: y4({
      id: `actions.toggleThemeActive`,
      defaultMessage: `Switch to light mode`,
    }),
  },
  category: 11,
  keywords: [`light mode`, `theme`, `appearance`, `color scheme`, `night`],
  flags: 0,
  analytics: {
    action: `toggle-theme`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 8);
  },
});
var __t = uC({
  id: `goodies`,
  icon: 60,
  label: y4({
    id: `actions.goodies`,
    defaultMessage: `Goodies…`,
  }),
  category: 12,
  scopes: 1,
  keywords: [`design kits`, `styles`, `templates`, `shaders`, `scripts`, `library`],
  flags: 0,
  analytics: {
    action: `goodies`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 6);
  },
});
var v_t = uC({
  id: `open-dashboard`,
  icon: 62,
  label: y4({
    id: `actions.openDashboard`,
    defaultMessage: `Open dashboard`,
  }),
  category: 0,
  keywords: [`home`, `files`, `projects`, `recent`],
  flags: 0,
  requiresUi: 1,
  analytics: {
    action: `open-dashboard`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 21);
  },
});
(uC({
  id: `save-file`,
  icon: 65,
  label: y4({
    id: `actions.saveFile`,
    defaultMessage: `Save`,
  }),
  category: 0,
  keywords: [`write`, `store`, `disk`],
  flags: 0,
  requiresUi: 0,
  analytics: {
    action: `save-file`,
  },
  shortcuts: [
    {
      keyCode: h7.S,
      modifiers: 1,
      displayOnly: true,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 22);
  },
}),
  uC({
    id: `save-file-as`,
    icon: 66,
    label: y4({
      id: `actions.saveFileAs`,
      defaultMessage: `Save as…`,
    }),
    category: 0,
    keywords: [`copy`, `duplicate file`, `disk`],
    flags: 0,
    requiresUi: 0,
    analytics: {
      action: `save-file-as`,
    },
    shortcuts: [
      {
        keyCode: h7.S,
        modifiers: 3,
        displayOnly: true,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 23);
    },
  }),
  uC({
    id: `new-file`,
    icon: 67,
    label: y4({
      id: `actions.newFile`,
      defaultMessage: `New file`,
    }),
    category: 0,
    keywords: [`create`, `document`, `blank`],
    flags: 0,
    requiresUi: 0,
    analytics: {
      action: `new-file`,
    },
    shortcuts: [
      {
        keyCode: h7.N,
        modifiers: 3,
        displayOnly: true,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 24);
    },
  }),
  uC({
    id: `open-file`,
    icon: 68,
    label: y4({
      id: `actions.openFile`,
      defaultMessage: `Open file…`,
    }),
    category: 0,
    keywords: [`browse`, `pen file`, `document`],
    flags: 0,
    requiresUi: 0,
    analytics: {
      action: `open-file`,
    },
    shortcuts: [
      {
        keyCode: h7.O,
        modifiers: 1,
        displayOnly: true,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 25);
    },
  }),
  uC({
    id: `close-tab`,
    icon: 69,
    label: y4({
      id: `actions.closeTab`,
      defaultMessage: `Close tab`,
    }),
    category: 0,
    keywords: [`close file`, `close document`, `close window`],
    flags: 0,
    requiresUi: 0,
    analytics: {
      action: `close-tab`,
    },
    shortcuts: [
      {
        keyCode: h7.W,
        modifiers: 1,
        displayOnly: true,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 26);
    },
  }),
  uC({
    id: `rename-file`,
    icon: 70,
    label: y4({
      id: `actions.renameFile`,
      defaultMessage: `Rename document`,
    }),
    category: 0,
    scopes: 1,
    keywords: [`title`, `document name`],
    flags: 1,
    unavailableHint: US.sampleFileRename,
    requiresUi: 0,
    analytics: {
      action: `rename-file`,
    },
    shortcuts: [],
    enabled(arg1) {
      return !arg1.bundledDocument;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 27);
    },
  }));
var y_t = uC({
  id: `export-snapshot`,
  icon: 71,
  label: y4({
    id: `actions.exportSnapshot`,
    defaultMessage: `Export snapshot…`,
  }),
  category: 0,
  scopes: 1,
  keywords: [`backup`, `archive`, `bundle`],
  flags: 0,
  requiresUi: 0,
  analytics: {
    action: `export-snapshot`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 28);
  },
});
uC({
  id: `import-snapshot`,
  icon: 72,
  label: y4({
    id: `actions.importSnapshot`,
    defaultMessage: `Import snapshot…`,
  }),
  category: 0,
  scopes: 1,
  keywords: [`restore`, `archive`, `bundle`],
  flags: 0,
  requiresUi: 0,
  analytics: {
    action: `import-snapshot`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 29);
  },
});
var b_t = uC({
  id: `turn-into-cloud-file`,
  icon: 73,
  label: y4({
    id: `actions.turnIntoCloudFile`,
    defaultMessage: `Turn into cloud file`,
  }),
  category: 0,
  scopes: 1,
  keywords: [`save to cloud`, `upload`, `sync`, `convert`, `copy`],
  flags: 0,
  requiresUi: 15,
  analytics: {
    action: `turn-into-cloud-file`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 30);
  },
});
var x_t = uC({
  id: `copy-as-code`,
  icon: 28,
  label: y4({
    id: `actions.copyAsCode`,
    defaultMessage: `Copy as code`,
  }),
  category: 7,
  scopes: 1,
  keywords: [`html`, `css`, `tailwind`, `export`, `clipboard`],
  unavailableHint: US.nothingSelected,
  flags: 6,
  analytics: {
    action: `copy-as-code`,
    format: `configured`,
  },
  shortcuts: [
    {
      keyCode: h7.C,
      modifiers: 5,
    },
  ],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 32);
  },
});
var S_t = uC({
  id: `export-code-file`,
  icon: 28,
  label: y4({
    id: `actions.exportCodeFile`,
    defaultMessage: `Export code to file…`,
  }),
  category: 8,
  scopes: 1,
  keywords: [`html`, `css`, `tailwind`, `download`, `save`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `export-code-file`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 31);
  },
});
uC({
  id: `new-agent`,
  icon: 59,
  label: y4({
    id: `actions.newChat`,
    defaultMessage: `New chat`,
  }),
  category: 12,
  scopes: 9,
  keywords: [`chat`, `conversation`, `ai`, `prompt`],
  flags: 8,
  requiresUi: 3,
  analytics: {
    action: `new-agent`,
  },
  shortcuts: [
    {
      keyCode: h7.T,
      modifiers: 1,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 33);
  },
});
async function aC(arg1, arg2) {
  let result = Array.from(arg1.selectionManager.selectedNodes);
  if (result.length !== 0) {
    _x.info(
      j4().formatMessage(
        {
          id: `actions.toast.exporting`,
          defaultMessage: `{count, plural, one {Exporting # layer…} other {Exporting # layers…}}`,
        },
        {
          count: result.length,
        },
      ),
    );
    try {
      F3t(
        await P3t(arg1, result, {
          type: arg2,
          scale: arg2 === Ib.PDF ? 1 : 2,
        }),
      );
    } catch (error) {
      v2(error);
      _x.error(
        j4().formatMessage({
          id: `actions.toast.exportFailed`,
          defaultMessage: `Export failed`,
        }),
      );
    }
  }
}

var C_t = uC({
  id: `export-selection-png`,
  icon: 63,
  label: y4({
    id: `actions.exportSelectionPng`,
    defaultMessage: `Export selection as PNG`,
  }),
  category: 8,
  scopes: 1,
  keywords: [`download`, `image`, `save`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `export-selection`,
    format: `png`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    aC(arg1, Ib.PNG);
  },
});
var w_t = uC({
  id: `export-selection-jpeg`,
  icon: 63,
  label: y4({
    id: `actions.exportSelectionJpeg`,
    defaultMessage: `Export selection as JPEG`,
  }),
  category: 8,
  scopes: 1,
  keywords: [`download`, `image`, `save`, `jpg`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `export-selection`,
    format: `jpeg`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    aC(arg1, Ib.JPEG);
  },
});
var T_t = uC({
  id: `export-selection-webp`,
  icon: 63,
  label: y4({
    id: `actions.exportSelectionWebp`,
    defaultMessage: `Export selection as WebP`,
  }),
  category: 8,
  scopes: 1,
  keywords: [`download`, `image`, `save`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `export-selection`,
    format: `webp`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    aC(arg1, Ib.WEBP);
  },
});
var E_t = uC({
  id: `export-selection-pdf`,
  icon: 63,
  label: y4({
    id: `actions.exportSelectionPdf`,
    defaultMessage: `Export selection as PDF`,
  }),
  category: 8,
  scopes: 1,
  keywords: [`download`, `document`, `print`, `save`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `export-selection`,
    format: `pdf`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    aC(arg1, Ib.PDF);
  },
});
var D_t = uC({
  id: `export-selection-svg`,
  icon: 63,
  label: y4({
    id: `actions.exportSelectionSvg`,
    defaultMessage: `Export selection as SVG`,
  }),
  category: 8,
  scopes: 1,
  keywords: [`download`, `vector`, `image`, `save`],
  unavailableHint: US.nothingSelected,
  flags: 0,
  analytics: {
    action: `export-selection`,
    format: `svg`,
  },
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    aC(arg1, Ib.SVG);
  },
});
(uC({
  id: `update-app`,
  icon: 64,
  label: y4({
    id: `actions.updateApp`,
    defaultMessage: `Check for updates…`,
  }),
  activeLabel: {
    when: 13,
    label: y4({
      id: `actions.updateAppActive`,
      defaultMessage: `Restart and install update`,
    }),
  },
  category: 12,
  keywords: [`new version`, `relaunch`, `install`],
  flags: 0,
  requiresUi: 0,
  analytics: {
    action: `update-app`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 34);
  },
}),
  uC({
    id: `sign-in`,
    icon: 74,
    label: y4({
      id: `actions.signIn`,
      defaultMessage: `Sign in`,
    }),
    category: 12,
    keywords: [`log in`, `login`, `account`],
    flags: 0,
    requiresUi: 5,
    analytics: {
      action: `sign-in`,
    },
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 35);
    },
  }),
  uC({
    id: `open-account`,
    icon: 75,
    label: y4({
      id: `actions.openAccount`,
      defaultMessage: `Open account…`,
    }),
    category: 11,
    keywords: [`profile`, `email`, `name`, `workspace`],
    flags: 0,
    requiresUi: 4,
    analytics: {
      action: `open-account`,
    },
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 3);
    },
  }),
  uC({
    id: `open-usage`,
    icon: 76,
    label: y4({
      id: `actions.openUsage`,
      defaultMessage: `Open usage…`,
    }),
    category: 11,
    keywords: [`limits`, `credits`, `billing`, `quota`],
    flags: 0,
    requiresUi: 6,
    analytics: {
      action: `open-usage`,
    },
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 4);
    },
  }),
  uC({
    id: `share`,
    icon: 58,
    label: y4({
      id: `actions.share`,
      defaultMessage: `Share…`,
    }),
    category: 12,
    scopes: 1,
    keywords: [`publish`, `link`, `invite`, `collaborate`],
    flags: 1,
    requiresUi: 2,
    analytics: {
      action: `share`,
    },
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 7);
    },
  }));
var O_t = uC({
  id: `toggle-layers-panel`,
  icon: 79,
  label: y4({
    id: `actions.toggleLayersPanel`,
    defaultMessage: `Show left sidebar`,
  }),
  activeLabel: {
    when: 7,
    label: y4({
      id: `actions.toggleLayersPanelActive`,
      defaultMessage: `Hide left sidebar`,
    }),
  },
  category: 9,
  scopes: 9,
  keywords: [`layers panel`, `show`, `hide`, `panel`],
  flags: 0,
  analytics: {
    action: `toggle-layers-panel`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 9);
  },
});
uC({
  id: `toggle-properties-panel`,
  icon: 80,
  label: y4({
    id: `actions.togglePropertiesPanel`,
    defaultMessage: `Show right sidebar`,
  }),
  activeLabel: {
    when: 8,
    label: y4({
      id: `actions.togglePropertiesPanelActive`,
      defaultMessage: `Hide right sidebar`,
    }),
  },
  category: 9,
  scopes: 1,
  keywords: [`properties panel`, `inspector`, `design panel`, `show`, `hide`],
  flags: 0,
  analytics: {
    action: `toggle-properties-panel`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 10);
  },
});
var oC = uC({
  id: `toggle-interface`,
  icon: 81,
  label: y4({
    id: `actions.toggleInterface`,
    defaultMessage: `Hide UI`,
  }),
  activeLabel: {
    when: 9,
    label: y4({
      id: `actions.toggleInterfaceActive`,
      defaultMessage: `Show UI`,
    }),
  },
  category: 9,
  scopes: 9,
  keywords: [`hide interface`, `show interface`, `focus`, `zen`, `panels`],
  flags: 8,
  analytics: {
    action: `toggle-interface`,
  },
  shortcuts: [
    {
      keyCode: h7.Backslash,
      modifiers: 1,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 11);
  },
});
uC({
  id: `show-agent-chat`,
  icon: 82,
  label: y4({
    id: `actions.showChat`,
    defaultMessage: `Show chat`,
  }),
  category: 9,
  scopes: 9,
  keywords: [`sidebar`, `ai`, `prompt`, `conversation`],
  flags: 8,
  requiresUi: 3,
  analytics: {
    action: `show-sidebar-tab`,
    tab: `agent`,
  },
  shortcuts: [
    {
      keyCode: h7.K,
      modifiers: 1,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 14);
  },
});
var sC = uC({
  id: `toggle-chat-fullscreen`,
  icon: 107,
  label: y4({
    id: `actions.toggleChatFullscreen`,
    defaultMessage: `Full screen chat`,
  }),
  activeLabel: {
    when: 14,
    label: y4({
      id: `actions.toggleChatFullscreenActive`,
      defaultMessage: `Exit full screen chat`,
    }),
  },
  category: 9,
  scopes: 9,
  keywords: [`agent`, `ai`, `conversation`, `maximize`, `expand`, `focus`],
  flags: 8,
  requiresUi: 3,
  analytics: {
    action: `toggle-chat-fullscreen`,
  },
  shortcuts: [
    {
      keyCode: h7.Backslash,
      modifiers: 3,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 36);
  },
});
uC({
  id: `show-layers`,
  icon: 83,
  label: y4({
    id: `actions.showLayers`,
    defaultMessage: `Show layers`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`sidebar`, `tree`, `outline`, `hierarchy`, `pages`],
  flags: 0,
  analytics: {
    action: `show-sidebar-tab`,
    tab: `layers`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 15);
  },
});
var cC = uC({
  id: `find-layers`,
  icon: 84,
  label: y4({
    id: `actions.findLayers`,
    defaultMessage: `Find layers`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`search`, `filter`, `text`],
  flags: 8,
  analytics: {
    action: `find-layers`,
  },
  shortcuts: [
    {
      keyCode: h7.F,
      modifiers: 1,
    },
    {
      keyCode: h7.F,
      modifiers: 3,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 19);
  },
});
(uC({
  id: `show-slides`,
  icon: 85,
  label: y4({
    id: `actions.showSlides`,
    defaultMessage: `Show slides`,
  }),
  category: 9,
  scopes: 1,
  keywords: [`sidebar`, `presentation`, `deck`],
  flags: 0,
  analytics: {
    action: `show-sidebar-tab`,
    tab: `slides`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 16);
  },
}),
  uC({
    id: `show-components`,
    icon: 86,
    label: y4({
      id: `actions.showComponents`,
      defaultMessage: `Show components`,
    }),
    category: 9,
    scopes: 1,
    keywords: [`sidebar`, `reusable`, `symbols`, `assets`],
    flags: 0,
    analytics: {
      action: `show-sidebar-tab`,
      tab: `components`,
    },
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 17);
    },
  }),
  uC({
    id: `show-libraries`,
    icon: 87,
    label: y4({
      id: `actions.showLibraries`,
      defaultMessage: `Show libraries`,
    }),
    category: 9,
    scopes: 1,
    keywords: [`sidebar`, `imports`, `design systems`, `assets`],
    flags: 0,
    analytics: {
      action: `show-sidebar-tab`,
      tab: `libraries`,
    },
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.eventEmitter.emit(`uiCommand`, 18);
    },
  }));
var k_t = uC({
  id: `toggle-variables-panel`,
  icon: 88,
  label: y4({
    id: `actions.toggleVariablesPanel`,
    defaultMessage: `Show variables panel`,
  }),
  activeLabel: {
    when: 10,
    label: y4({
      id: `actions.toggleVariablesPanelActive`,
      defaultMessage: `Hide variables panel`,
    }),
  },
  category: 9,
  scopes: 1,
  keywords: [`tokens`, `themes`, `design tokens`, `show`, `hide`],
  flags: 0,
  analytics: {
    action: `toggle-variables-panel`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 12);
  },
});
uC({
  id: `toggle-browser-panel`,
  icon: 78,
  label: y4({
    id: `actions.toggleBrowserPanel`,
    defaultMessage: `Show browser panel`,
  }),
  activeLabel: {
    when: 11,
    label: y4({
      id: `actions.toggleBrowserPanelActive`,
      defaultMessage: `Hide browser panel`,
    }),
  },
  category: 9,
  scopes: 1,
  keywords: [`web`, `website`, `preview`, `show`, `hide`],
  flags: 0,
  requiresUi: 0,
  analytics: {
    action: `toggle-browser-panel`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 13);
  },
});
var A_t = uC({
  id: `import-image`,
  icon: 89,
  label: y4({
    id: `actions.importImage`,
    defaultMessage: `Import image or SVG…`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`place`, `insert`, `picture`, `photo`, `file`, `upload`],
  flags: 1,
  analytics: {
    action: `import-image`,
  },
  shortcuts: [],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 20);
  },
});
var lC = uC({
  id: `command-palette`,
  icon: 57,
  label: y4({
    id: `actions.commandPalette`,
    defaultMessage: `Command palette`,
  }),
  category: 12,
  flags: 4,
  analytics: {
    action: `command-palette`,
  },
  shortcuts: [
    {
      keyCode: h7.P,
      modifiers: 1,
      ignoredModifiers: 2,
      displayOnly: true,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 0);
  },
});
(uC({
  id: `move-tool`,
  icon: 98,
  label: y4({
    id: `actions.moveTool`,
    defaultMessage: `Move tool`,
  }),
  category: 10,
  scopes: 1,
  keywords: [`select`, `pointer`, `cursor`, `arrow`],
  flags: 0,
  shortcuts: [
    {
      keyCode: h7.V,
      modifiers: 0,
    },
  ],
  enabled() {
    return true;
  },
  run(arg1) {
    arg1.setActiveTool(`move`, {
      userInitiated: true,
    });
  },
}),
  uC({
    id: `hand-tool`,
    icon: 99,
    label: y4({
      id: `actions.handTool`,
      defaultMessage: `Hand tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`pan`, `scroll`],
    flags: 0,
    shortcuts: [
      {
        keyCode: h7.H,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`hand`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `comment-tool`,
    icon: 100,
    label: y4({
      id: `actions.commentTool`,
      defaultMessage: `Comment tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`feedback`, `annotate`],
    flags: 0,
    shortcuts: [
      {
        keyCode: h7.C,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`comment`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `scale-tool`,
    icon: 101,
    label: y4({
      id: `actions.scaleTool`,
      defaultMessage: `Scale tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`resize`, `proportional`],
    flags: 1,
    shortcuts: [
      {
        keyCode: h7.K,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`scale`, {
        userInitiated: true,
      });
      arg1.stateManager.scaleTool.requestInputFocus();
    },
  }),
  uC({
    id: `frame-tool`,
    icon: 1,
    label: y4({
      id: `actions.frameTool`,
      defaultMessage: `Frame tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`artboard`, `board`, `container`],
    flags: 1,
    shortcuts: [
      {
        keyCode: h7.A,
        modifiers: 0,
      },
      {
        keyCode: h7.F,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`frame`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `text-tool`,
    icon: 102,
    label: y4({
      id: `actions.textTool`,
      defaultMessage: `Text tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`type`, `typography`, `font`, `label`],
    flags: 1,
    shortcuts: [
      {
        keyCode: h7.T,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`text`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `sticky-note-tool`,
    icon: 103,
    label: y4({
      id: `actions.stickyNoteTool`,
      defaultMessage: `Sticky note tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`note`, `post-it`],
    flags: 1,
    shortcuts: [
      {
        keyCode: h7.N,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`sticky_note`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `rectangle-tool`,
    icon: 104,
    label: y4({
      id: `actions.rectangleTool`,
      defaultMessage: `Rectangle tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`box`, `square`, `shape`],
    flags: 1,
    shortcuts: [
      {
        keyCode: h7.R,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`rectangle`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `ellipse-tool`,
    icon: 105,
    label: y4({
      id: `actions.ellipseTool`,
      defaultMessage: `Ellipse tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`circle`, `oval`, `shape`],
    flags: 1,
    shortcuts: [
      {
        keyCode: h7.O,
        modifiers: 0,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`ellipse`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `pen-tool`,
    icon: 106,
    label: y4({
      id: `actions.penTool`,
      defaultMessage: `Pen tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`path`, `vector`, `bezier`, `draw`],
    flags: 1,
    shortcuts: [
      {
        keyCode: h7.P,
        modifiers: 0,
        ignoredModifiers: 2,
      },
    ],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`pen`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `polygon-tool`,
    icon: 94,
    label: y4({
      id: `actions.polygonTool`,
      defaultMessage: `Polygon tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`triangle`, `star`, `shape`],
    flags: 1,
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`polygon`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `icon-tool`,
    icon: 95,
    label: y4({
      id: `actions.iconTool`,
      defaultMessage: `Icon tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`symbol`, `glyph`, `lucide`, `material`],
    flags: 1,
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`icon`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `script-tool`,
    icon: 96,
    label: y4({
      id: `actions.scriptTool`,
      defaultMessage: `Script tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`code`, `generative`, `javascript`],
    flags: 1,
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`script`, {
        userInitiated: true,
      });
    },
  }),
  uC({
    id: `browser-tool`,
    icon: 97,
    label: y4({
      id: `actions.browserTool`,
      defaultMessage: `Browser tool`,
    }),
    category: 10,
    scopes: 1,
    keywords: [`web`, `website`, `embed`, `page`],
    flags: 1,
    requiresUi: 0,
    shortcuts: [],
    enabled() {
      return true;
    },
    run(arg1) {
      arg1.setActiveTool(`browser`, {
        userInitiated: true,
      });
    },
  }));
function uC(arg1) {
  egt.push(arg1);
  for (let value of arg1.shortcuts) {
    if (value.displayOnly === true) continue;
    let result = $ht.get(value.keyCode);
    result ?? ((result = []), $ht.set(value.keyCode, result));
    let value2 = value.ignoredModifiers ?? 0;
    result.push({
      modifiers: value.modifiers & ~value2,
      ignoredModifiers: value2,
      platform: value.platform ?? 0,
      action: arg1,
    });
  }
  return arg1;
}

function j_t(arg1) {
  return $ht.get(arg1);
}

function M_t() {
  return egt;
}

function N_t(arg1) {
  return arg1.prototype?.node != null && !arg1.prototype.childrenOverridden;
}

function P_t(arg1) {
  return (
    (arg1.type === `group` || arg1.type === `frame`) &&
    !arg1.prototype &&
    arg1.parent != null &&
    !N_t(arg1.parent)
  );
}

function F_t(arg1, arg2) {
  let options = {
      selectionCount: arg1.selectionManager.selectedNodes.size,
      hasUngroupableNode: false,
      insideInstanceStructure: false,
      singleFrameWithoutLayout: false,
      hasLayout: false,
      flexLayoutActive: false,
      hasScript: false,
      hasInstance: false,
      allComponents: false,
      hasNonReusable: false,
      canCreateVariants: false,
      canAddVariant:
        arg1.selectionManager.selectedNodes.size === 1 &&
        $Fe(arg1.selectionManager.selectedNodes.values().next().value),
      hasFrameWithSlot: false,
      hasFrameWithoutSlot: false,
      singleInstanceHasComponent: kgt(arg1) != null,
      canReturnToInstance: arg1.selectionManager.getReturnInstance() != null,
      movableCount: 0,
      singleHasMovableChildren: false,
      singleParentIsContainer: false,
      bundledDocument: arg1.documentManager.document.kind === wi.Bundled,
      hasDocumentLink: arg1.documentLink != null,
      allBrowsersWithPages: false,
      hasBrowserTargets: false,
      hasInteractiveBrowsers: false,
      canEditBrowserUrl: false,
      supportsTextAlign: false,
      pageCount: arg1.documentManager.document.pages.length,
    },
    number = 0,
    number2 = 0,
    number3 = 0,
    number4 = 0;
  for (let value2 of arg1.selectionManager.selectedNodes)
    (value2 instanceof Xw && r1(value2.properties.resolved.url) && number3++,
      s_t(value2) && number4++,
      value2.isInLayout() || options.movableCount++,
      P_t(value2) && (options.hasUngroupableNode = true),
      value2.parent && N_t(value2.parent) && (options.insideInstanceStructure = true),
      options.selectionCount === 1 &&
        value2.type === `frame` &&
        !value2.hasLayout() &&
        (options.singleFrameWithoutLayout = true),
      value2.hasLayout() && (options.hasLayout = true),
      value2 instanceof Qx && (options.hasScript = true),
      value2.supportedProperties[J.textAlign] && (options.supportsTextAlign = true),
      value2.isUnique &&
        (number++,
        value2.prototype?.node && (options.hasInstance = true),
        value2.reusable && value2.canBeReusable && number2++,
        value2.canBeReusable || (options.hasNonReusable = true)),
      value2 instanceof Xx &&
        value2.canBeSlot &&
        (value2.slot ? (options.hasFrameWithSlot = true) : (options.hasFrameWithoutSlot = true)));
  if (
    ((options.allComponents = number > 0 && number === number2),
    options.allComponents && number === options.selectionCount)
  ) {
    let [value2] = arg1.selectionManager.selectedNodes;
    options.canCreateVariants =
      value2.parent != null &&
      !options.insideInstanceStructure &&
      A2(value2.parent) === void 0 &&
      arg1.selectionManager.selectedNodes.values().every((item) => item.parent === value2.parent) &&
      (number > 1 || (!O2(value2) && j2(value2) === void 0));
  }
  options.allBrowsersWithPages =
    arg1.browserManager !== void 0 &&
    number3 > 0 &&
    number3 === arg1.selectionManager.selectedNodes.size;
  let value = arg1.stateManager.state instanceof LS,
    result = arg2.has(11);
  options.hasBrowserTargets = value || number4 > 0 || result;
  options.hasInteractiveBrowsers =
    !value && number4 > 0 && number4 === arg1.selectionManager.selectedNodes.size;
  options.canEditBrowserUrl =
    value || (number4 === 1 && arg1.selectionManager.selectedNodes.size === 1) || result;
  let result2 = n5(arg1.selectionManager.selectedNodes, e5.CombineTopLevelFrames, t5.Unordered);
  options.flexLayoutActive = result2.length > 0;
  for (let value2 of result2)
    (value2.nodes.length === 1 && value2.nodes[0].hasLayout()) || (options.flexLayoutActive = false);
  let singleSelectedNode = arg1.selectionManager.getSingleSelectedNode();
  if (singleSelectedNode) {
    if (singleSelectedNode.type === `frame` || singleSelectedNode.type === `group`) {
      for (let value2 of singleSelectedNode.children)
        if (!value2.isInLayout()) {
          options.singleHasMovableChildren = true;
          break;
        }
    }
    options.singleParentIsContainer =
      singleSelectedNode.parent?.type === `frame` || singleSelectedNode.parent?.type === `group`;
  }
  return options;
}

function dC(arg1) {
  if (arg1.shortcuts.length > 0) {
    let value = arg1.shortcuts[0],
      items = [];
    value.modifiers & 8 && items.push(`Ctrl`);
    value.modifiers & 1 && items.push(`Mod`);
    value.modifiers & 2 && items.push(`Shift`);
    value.modifiers & 4 && items.push(`Alt`);
    items.push(crt[value.keyCode]);
    return items;
  }
}

var fC = (function (arg1) {
  arg1[(arg1.Interface = 0)] = `Interface`;
  arg1[(arg1.Shortcut = 1)] = `Shortcut`;
  arg1[(arg1.CommandPalette = 2)] = `CommandPalette`;
  return arg1;
})({});
function I_t(arg1) {
  switch (arg1) {
    case 0:
      return `interface`;
    case 1:
      return `shortcut`;
    case 2:
      return `command-palette`;
    default:
      throw Error(`Unknown action source: ${arg1}`);
  }
}

var pC = (function (arg1) {
  arg1[(arg1.Unavailable = 0)] = `Unavailable`;
  arg1[(arg1.ReadOnly = 1)] = `ReadOnly`;
  arg1[(arg1.Available = 2)] = `Available`;
  return arg1;
})({});
var L_t = class {
  constructor(arg1) {
    this.state = void 0;
    this.uiFlags = new Set();
    this.handlePropertyChange = (arg12, arg2) => {
      (arg2 === `children` ||
        arg2 === `prototype` ||
        arg2 === `reusable` ||
        arg2 === `slot` ||
        arg2 === `layoutMode` ||
        arg2 === `layoutPosition` ||
        arg2 === `enabled` ||
        arg2 === `url`) &&
        this.invalidate();
    };
    this.invalidate = () => {
      this.state != null &&
        ((this.state = void 0), this.manager.queueFrameEvent(`actionStateChangeDebounced`));
    };
    this.manager = arg1;
    arg1.eventEmitter.on(`selectionChange`, this.invalidate);
    arg1.eventEmitter.on(`stateChange`, this.invalidate);
    arg1.eventEmitter.on(`activePageChange`, this.invalidate);
    arg1.scenegraph.on(`nodeAdded`, this.invalidate);
    arg1.scenegraph.on(`nodeRemoved`, this.invalidate);
    arg1.scenegraph.on(`nodePropertyChange`, this.handlePropertyChange);
  }
  destroy() {
    let manager = this.manager;
    manager.eventEmitter.off(`selectionChange`, this.invalidate);
    manager.eventEmitter.off(`stateChange`, this.invalidate);
    manager.eventEmitter.off(`activePageChange`, this.invalidate);
    manager.scenegraph.off(`nodeAdded`, this.invalidate);
    manager.scenegraph.off(`nodeRemoved`, this.invalidate);
    manager.scenegraph.off(`nodePropertyChange`, this.handlePropertyChange);
  }
  getState() {
    this.state ??= F_t(this.manager, this.uiFlags);
    return this.state;
  }
  setUiFlag(arg1, arg2) {
    this.uiFlags.has(arg1) !== arg2 &&
      (arg2 ? this.uiFlags.add(arg1) : this.uiFlags.delete(arg1),
      (this.state = void 0),
      this.manager.queueFrameEvent(`actionStateChangeDebounced`));
  }
  hasUiFlag(arg1) {
    return this.uiFlags.has(arg1);
  }
  getLabel(arg1) {
    return arg1.activeLabel != null && this.uiFlags.has(arg1.activeLabel.when)
      ? arg1.activeLabel.label
      : arg1.label;
  }
  scope() {
    if (this.uiFlags.has(14)) return 8;
    let state = this.manager.stateManager.state;
    return state instanceof LS ? 2 : state instanceof RS ? 4 : 1;
  }
  isOffered(arg1) {
    return !(
      (arg1.scopes !== void 0 && (arg1.scopes & this.scope()) === 0) ||
      (arg1.featureFlag != null && !this.manager.isFeatureEnabled(arg1.featureFlag)) ||
      (arg1.requiresUi != null && !this.uiFlags.has(arg1.requiresUi))
    );
  }
  getAvailability(arg1) {
    return !this.isOffered(arg1) || !arg1.enabled(this.getState())
      ? 0
      : arg1.flags & 1 && this.manager.scenegraph.isReadonly
        ? 1
        : 2;
  }
  run(arg1, arg2) {
    let availability = this.getAvailability(arg1);
    switch (availability) {
      case 2:
        (arg1.analytics != null &&
          this.manager.telemetry(`document-action`, {
            ...arg1.analytics,
            source: I_t(arg2?.source ?? 0),
          }),
          this.manager.scenegraph.updateLayout(),
          arg1.run(this.manager));
        break;
      case 1:
        this.manager.scenegraph.emit(`rejectedUpdates`);
        break;
      case 0:
        break;
      default:
        throw Error(`Unknown action availability: ${availability}`);
    }
  }
};
var mC = defineMessages({
  copy: {
    id: `contextMenu.copy`,
    defaultMessage: `Copy`,
  },
  cut: {
    id: `contextMenu.cut`,
    defaultMessage: `Cut`,
  },
  paste: {
    id: `contextMenu.paste`,
    defaultMessage: `Paste`,
  },
  pasteHere: {
    id: `contextMenu.pasteHere`,
    defaultMessage: `Paste here`,
  },
  delete: {
    id: `contextMenu.delete`,
    defaultMessage: `Delete`,
  },
  renamePage: {
    id: `actions.renamePage`,
    defaultMessage: `Rename page`,
  },
  copyPageId: {
    id: `contextMenu.copyPageId`,
    defaultMessage: `Copy page ID`,
  },
  duplicatePages: {
    id: `contextMenu.duplicatePages`,
    defaultMessage: `{count, plural, one {Duplicate page} other {Duplicate # pages}}`,
  },
  deletePages: {
    id: `contextMenu.deletePages`,
    defaultMessage: `{count, plural, one {Delete page} other {Delete # pages}}`,
  },
  copyAs: {
    id: `contextMenu.copyAs`,
    defaultMessage: `Copy as`,
    description: `Submenu of formats to copy the selection as`,
  },
  showPixelGrid: {
    id: `contextMenu.showPixelGrid`,
    defaultMessage: `Show pixel grid`,
  },
  snapToPixelGrid: {
    id: `contextMenu.snapToPixelGrid`,
    defaultMessage: `Snap to pixel grid`,
  },
  snapToObjects: {
    id: `contextMenu.snapToObjects`,
    defaultMessage: `Snap to objects`,
  },
  settings: {
    id: `contextMenu.settings`,
    defaultMessage: `Settings`,
  },
});
function hC(arg1, arg2, arg3, arg4) {
  arg2.actions.getAvailability(arg3) === pC.Available &&
    arg1.push({
      kind: `action`,
      id: arg3.id,
      label: arg3.label,
      shortcut: dC(arg3),
      destructive: arg4?.destructive,
      run: () => arg2.actions.run(arg3),
    });
}

function gC(arg1) {
  arg1.length > 0 &&
    arg1[arg1.length - 1].kind !== `separator` &&
    arg1.push({
      kind: `separator`,
      id: `separator-${arg1.length}`,
    });
}

var _C = defineMessages({
  moreOptions: {
    id: `browser.panel.moreOptions`,
    defaultMessage: `More options`,
  },
  reload: {
    id: `browser.toolbar.reload`,
    defaultMessage: `Reload Browser`,
  },
  openSidebar: {
    id: `browser.caption.openSidebar`,
    defaultMessage: `Open in Browser Sidebar`,
  },
  changeDevice: {
    id: `browser.presentation.changeDevice`,
    defaultMessage: `Change Device`,
  },
  openInSystemBrowser: {
    id: `browser.panel.menu.openInSystemBrowser`,
    defaultMessage: `Open in System Browser`,
  },
  present: {
    id: `browser.toolbar.present`,
    defaultMessage: `Present Browser`,
  },
  presentShortcut: {
    id: `browser.toolbar.presentShortcut`,
    defaultMessage: `{shortcut} or double-click`,
    description: `Tooltip hint for presenting a browser; {shortcut} is a key combination`,
  },
  capture: {
    id: `browser.toolbar.capture`,
    defaultMessage: `Capture`,
  },
  captureSelection: {
    id: `browser.toolbar.captureSelection`,
    defaultMessage: `Capture Selection`,
  },
  importEditableLayers: {
    id: `browser.toolbar.importEditableLayers`,
    defaultMessage: `Import as Editable Layers`,
  },
  screenshotFullPage: {
    id: `browser.toolbar.screenshotFullPage`,
    defaultMessage: `Screenshot Full Page`,
  },
  screenshotVisibleArea: {
    id: `browser.toolbar.screenshotVisibleArea`,
    defaultMessage: `Screenshot Visible Area`,
  },
  screenshotElement: {
    id: `browser.toolbar.screenshotElement`,
    defaultMessage: `Screenshot {name}`,
    description: `{name} is the selected page element, like a component name`,
  },
});
function R_t(arg1) {
  return arg1.path[arg1.pathIndex]?.componentName ?? arg1.element.tag;
}

function z_t(arg1, arg2) {
  return arg2.isLive && !arg1.scenegraph.isReadonly;
}

function B_t(arg1, arg2) {
  return z_t(arg1, arg2)
    ? [
        {
          kind: `separator`,
          id: `browser-capture-separator`,
        },
        ...V_t(arg1, arg2),
      ]
    : [];
}

function V_t(arg1, arg2) {
  let pick = arg2.pick,
    items = [
      {
        kind: `action`,
        id: `browser-import`,
        icon: HS.BrowserImport,
        label: _C.importEditableLayers,
        shortcut: dC(o_t),
        run: () => arg1.eventEmitter.emit(`importBrowserNode`, arg2),
      },
    ];
  pick &&
    items.push({
      kind: `action`,
      id: `browser-screenshot-element`,
      icon: HS.BrowserScreenshotElement,
      label: _C.screenshotElement,
      labelValues: {
        name: R_t(pick),
      },
      run: () => arg1.eventEmitter.emit(`screenshotBrowserNode`, arg2, `element`),
    });
  items.push(
    {
      kind: `action`,
      id: `browser-screenshot-full-page`,
      icon: HS.BrowserScreenshot,
      label: _C.screenshotFullPage,
      run: () => arg1.eventEmitter.emit(`screenshotBrowserNode`, arg2, `full-page`),
    },
    {
      kind: `action`,
      id: `browser-screenshot-visible-area`,
      icon: HS.BrowserScreenshotVisibleArea,
      label: _C.screenshotVisibleArea,
      run: () => arg1.eventEmitter.emit(`screenshotBrowserNode`, arg2, `viewport`),
    },
  );
  return items;
}

var H_t = (function (arg1) {
  arg1[(arg1.Reload = 0)] = `Reload`;
  arg1[(arg1.ChangeDevice = 1)] = `ChangeDevice`;
  arg1[(arg1.OpenSidebar = 2)] = `OpenSidebar`;
  arg1[(arg1.OpenInSystemBrowser = 3)] = `OpenInSystemBrowser`;
  arg1[(arg1.Present = 4)] = `Present`;
  return arg1;
})({});
var U_t = [0, 1, 2, 3];
function W_t(arg1) {
  switch (arg1) {
    case 0:
      return {
        id: l_t.id,
        icon: l_t.icon,
        label: _C.reload,
        shortcut: dC(l_t),
        isAvailable: (arg12, arg2) => arg2.hasPage,
        run: (arg12, arg2) => arg12.eventEmitter.emit(`reloadBrowserNode`, arg2),
      };
    case 1:
      return {
        id: `browser-change-device`,
        icon: HS.Devices,
        label: _C.changeDevice,
        isAvailable: (arg12) => !arg12.scenegraph.isReadonly,
        run: (arg12, arg2) => {
          let result = arg12.scenegraph.beginUpdate();
          result &&
            (arg2.cycleViewportDevice(result),
            arg12.scenegraph.commitBlock(result, {
              undo: true,
            }));
        },
      };
    case 2:
      return {
        id: `browser-open-sidebar`,
        icon: HS.RightSidebar,
        label: _C.openSidebar,
        isAvailable: (arg12) => arg12.browserManager != null,
        run: (arg12, arg2) => arg12.eventEmitter.emit(`openBrowserNodePanel`, arg2),
      };
    case 3:
      return {
        id: `browser-open-in-system-browser`,
        icon: HS.OpenInSystemBrowser,
        label: _C.openInSystemBrowser,
        isAvailable: (arg12, arg2) => {
          let url = arg2.properties.resolved.url;
          return arg2.hasPage && !!url && !url.startsWith(`about:`);
        },
        run: (arg12, arg2) => {
          let url = arg2.properties.resolved.url;
          url &&
            arg12.ipc.notify(`open-external-url`, {
              url,
            });
        },
      };
    case 4:
      return {
        id: iC.id,
        icon: iC.icon,
        label: _C.present,
        shortcut: dC(rC),
        shortcutMessage: _C.presentShortcut,
        isAvailable: (arg12, arg2) => arg2.hasPage,
        run: (arg12, arg2) => {
          arg12.selectionManager.setSelection(new Set([arg2]));
          arg12.actions.run(iC);
        },
      };
    default:
      throw Error(`Unhandled browser toolbar command ${arg1}`);
  }
}

function G_t(arg1, arg2, arg3) {
  arg1.isAvailable(arg2, arg3) && arg1.run(arg2, arg3);
}

function K_t(arg1, arg2, arg3) {
  let items = [],
    value = arg3 ? [...U_t, 4] : U_t;
  for (let value2 of value) {
    let result = W_t(value2);
    result.isAvailable(arg1, arg2) &&
      items.push({
        kind: `action`,
        id: result.id,
        icon: result.icon,
        label: result.label,
        shortcut: result.shortcut,
        run: () => G_t(result, arg1, arg2),
      });
  }
  arg3 && items.push(...B_t(arg1, arg2));
  return items;
}

function q_t(arg1, arg2, arg3) {
  let items = [];
  if (arg2.length === 0) return items;
  if (arg2.length === 1) {
    let value = arg2[0];
    items.push({
      kind: `action`,
      id: `copy-page-id`,
      label: mC.copyPageId,
      run: () => J_t(value),
    });
  }
  arg1.scenegraph.isReadonly ||
    (arg2.length === 1 &&
      items.push({
        kind: `action`,
        id: `rename-page`,
        label: mC.renamePage,
        run: arg3,
      }),
    items.push({
      kind: `action`,
      id: `duplicate-pages`,
      label: mC.duplicatePages,
      labelValues: {
        count: arg2.length,
      },
      run: () => f_t(arg1, arg2),
    }),
    arg2.length < arg1.documentManager.document.pages.length &&
      (items.push({
        kind: `separator`,
        id: `separator-delete`,
      }),
      items.push({
        kind: `action`,
        id: `delete-pages`,
        label: mC.deletePages,
        labelValues: {
          count: arg2.length,
        },
        destructive: true,
        run: () => m_t(arg1, arg2),
      })));
  return items;
}

async function J_t(arg1) {
  try {
    await navigator.clipboard.writeText(arg1.id);
    _x.info(
      j4().formatMessage({
        id: `pages.toast.idCopied`,
        defaultMessage: `Copied page ID`,
      }),
    );
  } catch (error) {
    v2(error);
    _x.error(
      j4().formatMessage({
        id: `pages.toast.idCopyFailed`,
        defaultMessage: `Failed to copy the page ID`,
      }),
    );
  }
}

var requestChangeAction = uC({
  id: `request-change`,
  icon: 82,
  label: y4({
    id: `contextMenu.requestChange`,
    defaultMessage: `Request change`,
  }),
  category: 1,
  scopes: 1,
  keywords: [`request`, `change`, `ai`, `prompt`, `edit`, `modify`, `agent`, `chat`],
  unavailableHint: US.nothingSelected,
  flags: 1,
  requiresUi: 3,
  shortcuts: [],
  enabled(arg1) {
    return arg1.selectionCount > 0;
  },
  run(arg1) {
    arg1.eventEmitter.emit(`uiCommand`, 14);
  },
});
function Y_t(arg1, arg2) {
  let value = arg1.stateManager.state.contextMenuItems?.(arg2);
  if (value != null) return value;
  let items = [];
  hC(items, arg1, requestChangeAction);
  gC(items);
  arg1.selectionManager.selectedNodes.size > 0 &&
    items.push({
      kind: `action`,
      id: `copy`,
      label: mC.copy,
      shortcut: [`Mod`, `C`],
      run: () => void arg1.selectionManager.copyToClipboard(),
    });
  let items2 = [];
  if (
    (hC(items2, arg1, Fgt),
    hC(items2, arg1, Igt),
    hC(items2, arg1, Rgt),
    hC(items2, arg1, Bgt),
    hC(items2, arg1, Hgt),
    hC(items2, arg1, Wgt),
    items2.length > 0 &&
      items.push({
        kind: `submenu`,
        id: `copy-as`,
        label: mC.copyAs,
        items: items2,
      }),
    !arg1.scenegraph.isReadonly)
  ) {
    let paste = mC.paste,
      options = {
        kind: tS.Auto,
      };
    arg2 &&
      ((paste = mC.pasteHere),
      (options = {
        kind: tS.AtPosition,
        x: arg2.x,
        y: arg2.y,
      }));
    items.push({
      kind: `action`,
      id: `paste`,
      label: paste,
      run: () => void arg1.selectionManager.pasteFromClipboard(options),
    });
  }
  hC(items, arg1, Qgt);
  gC(items);
  hC(items, arg1, iC);
  gC(items);
  hC(items, arg1, Cgt);
  hC(items, arg1, wgt);
  gC(items);
  hC(items, arg1, rgt);
  hC(items, arg1, igt);
  hC(items, arg1, agt);
  hC(items, arg1, ogt);
  hC(items, arg1, sgt);
  gC(items);
  hC(items, arg1, ZS);
  hC(items, arg1, QS);
  hC(items, arg1, Tgt);
  hC(items, arg1, Agt);
  hC(items, arg1, jgt);
  hC(items, arg1, eC);
  hC(items, arg1, Mgt);
  hC(items, arg1, Ngt);
  gC(items);
  hC(items, arg1, ygt);
  hC(items, arg1, bgt);
  gC(items);
  hC(items, arg1, a_t, {
    destructive: true,
  });
  gC(items);
  let items3 = [
    {
      kind: `config-toggle`,
      id: `show-pixel-grid`,
      label: mC.showPixelGrid,
      configKey: `showPixelGrid`,
    },
    {
      kind: `config-toggle`,
      id: `snap-to-pixel-grid`,
      label: mC.snapToPixelGrid,
      configKey: `roundToPixels`,
    },
    {
      kind: `config-toggle`,
      id: `snap-to-objects`,
      label: mC.snapToObjects,
      configKey: `snapToObjects`,
    },
    {
      kind: `separator`,
      id: `open-settings-separator`,
    },
  ];
  hC(items3, arg1, h_t);
  items.push({
    kind: `submenu`,
    id: `settings`,
    label: mC.settings,
    items: items3,
  });
  return items;
}

var vC = 13;
var X_t = 5;
var Z_t = 9;
var Q_t = 20;
var $_t = 28;
var yC = 17;
var e1t = 4;
var t1t = 4;
var n1t = 4;
var r1t = 6;
var i1t = 30;
var bC = 7;
var a1t = 0.7;
var o1t = 89;
var xC = 36;
var s1t = `M12 2v20M2 12h20M5 9l-3 3 3 3M19 9l3 3-3 3M9 5l3-3 3 3M9 19l3 3 3-3`;
var c1t = 260;
var l1t = 640;
var u1t = 40;
var d1t = 16;
var f1t = `M12 2a10 10 0 1 0 0 20a10 10 0 1 0 0-20 M12 2a14.5 14.5 0 0 0 0 20a14.5 14.5 0 0 0 0-20 M2 12h20`;
var p1t = `M9 10l-5 5 5 5 M20 4v7a4 4 0 0 1-4 4H4`;
var m1t = `M21 11V5a2 2 0 00-2-2H5a2 2 0 00-2 2v14a2 2 0 002 2h6 M12.5 12.5l9 3.5-3.9 1.2-1.2 3.9Z`;
var SC = defineMessages({
  addressPlaceholder: {
    id: `browser.caption.urlPlaceholder`,
    defaultMessage: `Search or enter a URL`,
  },
  selectElement: {
    id: `browser.caption.selectElement`,
    defaultMessage: `Click to select an element or drag to measure spacing`,
  },
  stopSelecting: {
    id: `browser.caption.stopSelecting`,
    defaultMessage: `Stop selecting an element`,
  },
});
var h1t = (function (arg1) {
  arg1[(arg1.Caption = 0)] = `Caption`;
  arg1[(arg1.MoveHandle = 1)] = `MoveHandle`;
  arg1[(arg1.BrowserToolbar = 2)] = `BrowserToolbar`;
  return arg1;
})({});
var g1t = [
  {
    controls: 6,
    width: 42,
  },
  {
    controls: 8,
    width: 34,
  },
];
var _1t = 360;
var v1t = g1t.reduce((total, item) => total + item.width, o1t);
function y1t(arg1, arg2) {
  let number = 31;
  arg2 < _1t && (number &= -18);
  let value = v1t;
  for (let value2 of g1t) {
    if (arg2 >= value) break;
    number &= ~value2.controls;
    value -= value2.width;
  }
  arg1.canGoBack || (number &= -3);
  arg1.canGoForward || (number &= -5);
  arg1.isInteracting || (number &= -9);
  return number;
}

var b1t = {
  text: `#52525b`,
  fill: `#f4f4f5`,
  border: t6(Gb.BROWSER_BORDER_LIGHT),
  hover: `#e4e4e7`,
};
var x1t = {
  text: `#c8c8c8`,
  fill: `#27272a`,
  border: t6(Gb.BROWSER_BORDER_DARK),
  hover: `#3f3f46`,
};
function S1t(arg1) {
  return arg1.colorScheme === `dark` ? x1t : b1t;
}

var C1t = 100;
var w1t = 150;
var T1t = 110;
var E1t = `https://pen.dev/download`;
var D1t = {
  component: {
    path: `M8 1L15 8L8 15L1 8L8 1Z M5 5L11 11 M11 5L5 11`,
    bounds: Q4.MakeXYWH(0, 0, 16, 16),
    outlineWidth: 1,
  },
  instance: {
    path: `M2.7 10.3a2.4 2.4 0 000 3.4l7.6 7.6a2.4 2.4 0 003.4 0l7.6-7.6a2.4 2.4 0 000-3.4L13.7 2.7a2.4 2.4 0 00-3.4 0Z`,
    bounds: Q4.MakeXYWH(0, 0, 24, 24),
    outlineWidth: 2,
  },
};
var CC = Q4.MakeXYWH(0, 0, 24, 24);
var O1t = `M4 6h16 M4 12h16 M4 18h16`;
var k1t = `M8 5a1 1 0 102 0 1 1 0 10-2 0 M8 12a1 1 0 102 0 1 1 0 10-2 0 M8 19a1 1 0 102 0 1 1 0 10-2 0 M14 5a1 1 0 102 0 1 1 0 10-2 0 M14 12a1 1 0 102 0 1 1 0 10-2 0 M14 19a1 1 0 102 0 1 1 0 10-2 0`;
var A1t = `M15 3h6v6 M9 21H3v-6 M21 3l-7 7 M3 21l7-7`;
var j1t = `M19 12H5 M12 19l-7-7 7-7`;
var M1t = `M5 12h14 M12 5l7 7-7 7`;
var N1t = 14;
var P1t = 26;
var F1t = 14;
function I1t(arg1, arg2, arg3) {
  if (arg3 === 1) return arg2;
  let result = u6(arg2);
  return t6([
    h3(arg1[0], result[0], arg3),
    h3(arg1[1], result[1], arg3),
    h3(arg1[2], result[2], arg3),
    1,
  ]);
}

function L1t() {
  let value = new Wx({
    width: xC,
    height: xC,
    layout: z6.Vertical,
    alignItems: H6.Center,
    justifyContent: V6.Center,
    cornerRadius: xC / 2,
    outlineColor: `#ffffff99`,
    outlineWidth: 1,
    shadow: {
      offsetY: 2,
      blur: 8,
      color: `#00000020`,
    },
    cursor: `grab`,
    children: [
      new Zx({
        width: 20,
        height: 20,
        path: s1t,
        pathBounds: CC,
        outlineColor: `#ffffff`,
        outlineWidth: 1.5,
      }),
    ],
  });
  value.performLayout();
  return value;
}

function R1t(arg1, arg2) {
  return (arg1 && e1(arg1.trim(), false, arg2)) || j4().formatMessage(SC.addressPlaceholder);
}

var z1t = [96 / 255, 125 / 255, 1, 1];
var wC = class extends Gx {
  constructor(...value) {
    super(...value);
    this.slide = 0;
    this.centers = true;
    this.hoverFill = void 0;
  }
  getParagraphWidth() {
    return this.centers ? Math.floor(this.width * a1t) : super.getParagraphWidth();
  }
  layoutGetOuterSize(arg1) {
    switch (arg1) {
      case R6.Horizontal:
        return this.width;
      case R6.Vertical:
        return this.getRelativeBounds().height;
      default:
        throw Error(`Unhandled axis: ${arg1}`);
    }
  }
  get labelWidth() {
    let paragraph = this.getParagraph();
    return Math.min(paragraph.getMaxWidth(), paragraph.getLongestLine());
  }
  centeredOffset() {
    if (!this.centers) return 0;
    let labelWidth = this.labelWidth,
      value = this.parent?.width ?? this.width;
    return Math.max(0, Math.min((value - labelWidth) / 2 - this.x, this.width - labelWidth));
  }
  hoverSpan(arg1) {
    let labelWidth = this.labelWidth;
    if (labelWidth <= 0) return;
    let value = arg1 + this.slide;
    return [
      Math.max(value - bC, arg1 - e1t),
      Math.min(value + labelWidth + bC, arg1 + this.width + e1t),
    ];
  }
  getViewAtPoint(arg1, arg2) {
    if (this.props.visible === false) return;
    let nodeBounds = this.getNodeBounds(),
      result = this.hoverSpan(nodeBounds.minX);
    if (
      result &&
      result[0] <= arg1 &&
      arg1 <= result[1] &&
      nodeBounds.minY <= arg2 &&
      arg2 <= nodeBounds.maxY
    )
      return this;
  }
  render(arg1, arg2, arg3) {
    if (this.props.visible !== false) {
      if (this.hovered && this.hoverFill) {
        let relativeBounds = this.getRelativeBounds(),
          result = this.hoverSpan(relativeBounds.minX);
        if (result) {
          let paint = new q.Paint();
          paint.setAntiAlias(true);
          paint.setColor(u6(this.hoverFill));
          arg2.drawRRect(
            q.RRectXY(
              q.XYWHRect(
                result[0],
                relativeBounds.minY + (relativeBounds.height - yC) / 2,
                result[1] - result[0],
                yC,
              ),
              yC / 2,
              yC / 2,
            ),
            paint,
          );
          paint.delete();
        }
      }
      arg2.save();
      arg2.translate(this.slide, 0);
      super.render(arg1, arg2, arg3);
      arg2.restore();
    }
  }
};
var frameDeviceTools = [
  {
    id: `phone`,
    name: `Mobile`,
    label: `Mobile version`,
    width: 390,
    height: 844,
    path: `M9 3h6a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H9a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2z M11 18h2`,
  },
  {
    id: `tablet`,
    name: `Tablet`,
    label: `Tablet version`,
    width: 768,
    height: 1024,
    path: `M7 3h10a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2z M11 18h2`,
  },
  {
    id: `desktop`,
    name: `Desktop`,
    label: `Desktop version`,
    width: 1440,
    height: 900,
    path: `M3 4h18v12H3z M8 20h8 M12 16v4`,
  },
];
var framePlusIcon = `M12 5v14 M5 12h14`;
var frameMoreIcon = `M5 12h.01 M12 12h.01 M19 12h.01`;
var frameShowAllIcon = `M3 5h8v14H3z M13 5h8v14h-8z`;
function frameNodeDeviceKind(arg1) {
  let name = String(arg1?.properties?.resolved?.name ?? ``).toLowerCase();
  if (/(mobile|phone|iphone|android|handset)/.test(name)) return `phone`;
  if (/(tablet|ipad)/.test(name)) return `tablet`;
  if (/(desktop|web|laptop|macbook|monitor|responsive)/.test(name)) return `desktop`;
  let bounds = arg1?.localBounds?.(),
    width = arg1?.properties?.resolved?.width ?? bounds?.width ?? 0;
  if (width > 0 && width <= 520) return `phone`;
  if (width > 0 && width <= 1024) return `tablet`;
  return `desktop`;
}
function frameVersionNodes(arg1) {
  if (O2(arg1)) return arg1.children.filter((item) => item.type === `frame`);
  let parent = arg1?.parent;
  if (parent && parent.schemaType === `variants`)
    return parent.children.filter((item) => item.type === `frame`);
  return [arg1];
}
function frameFindVersion(arg1, arg2) {
  for (let value of frameVersionNodes(arg1)) if (frameNodeDeviceKind(value) === arg2) return value;
}

var B1t = class {
  constructor(arg1, arg2) {
    this.view = void 0;
    this.icon = void 0;
    this.text = void 0;
    this.iconKind = void 0;
    this.controls = 0;
    this.menuButton = void 0;
    this.palette = void 0;
    this.pickerOn = false;
    this.pickerEnabled = false;
    this.hasPick = false;
    this.isTextHidden = false;
    this.highlight = 0;
    this.settle = 1;
    this.notice = void 0;
    this.noticeWidth = 0;
    this.noticeTransform = new w6();
    this.moveHandle = void 0;
    this.moveHandleTransform = new w6();
    this.entry = void 0;
    this.entryText = void 0;
    this.entryWidth = 0;
    this.entryPalette = void 0;
    this.entryTransform = new w6();
    this.renderTransform = new w6();
    this.tempPoint = new C6(0, 0);
    this.toolbar = void 0;
    this.toolbarKey = ``;
    this.toolbarTransform = new w6();
    this.toolbarShown = false;
    this.confirmView = void 0;
    this.confirmKey = ``;
    this.confirmTransform = new w6();
    this.confirmShown = false;
    this.pendingConfirm = void 0;
    this.node = arg1;
    this.sceneManager = arg2;
    this.browserNode = arg1.type === `browser` ? arg1 : void 0;
    this.captionGap = this.browserNode ? n1t : 0;
    this.captionOutset = this.browserNode ? 2 : 0;
  }
  hideText() {
    this.isTextHidden ||
      ((this.isTextHidden = true),
      this.text != null && (this.text.props.visible = false),
      this.entryText != null && (this.entryText.props.visible = false),
      this.sceneManager.requestFrame());
  }
  showText() {
    if (!this.isTextHidden) return;
    this.isTextHidden = false;
    this.text != null && (this.text.props.visible = true);
    this.entryText != null && (this.entryText.props.visible = true);
    let input = this.sceneManager.input;
    this.browserNode &&
      input &&
      !this.browserNode.hasPointer &&
      this.handleActionsPointerMove(input.mouse.canvas.x, input.mouse.canvas.y);
    this.sceneManager.requestFrame();
  }
  getEditInfo() {
    let result = this.syncView(),
      value = new w6(),
      value2;
    if (this.entry && this.entryText)
      ((value2 = this.entryText),
        value.translate(value2.x, value2.y),
        value.prepend(this.entryTransform));
    else if (this.view && this.text)
      ((value2 = this.text),
        value.translate(value2.x, value2.y - this.viewOffset(this.view)),
        value.prepend(result));
    else return;
    let paragraph = value2.getParagraph(),
      result2 = PXe(paragraph);
    return {
      transform: value,
      textWidth: value2.width,
      textHeight: Math.max(value2.height, result2),
      inputIndent: value2 instanceof wC ? value2.slide : 0,
      fontSize: value2.props.fontSize,
      fontFamily: value2.cssFontFamily,
      fontWeight: value2.props.fontWeight ?? `normal`,
      lineHeight: result2,
      lineBaseline: NXe(paragraph),
      color: value2.props.color ?? `#000000`,
    };
  }
  destroy() {
    this.sceneManager.closeCanvasMenu(this);
    this.destroyFrameTools();
    this.view &&= (this.view.destroy(), void 0);
    this.notice?.destroy();
    this.notice = void 0;
    this.moveHandle?.destroy();
    this.moveHandle = void 0;
    this.destroyEntry();
    this.icon = void 0;
    this.text = void 0;
  }
  destroyFrameTools() {
    this.toolbar?.destroy();
    this.toolbar = void 0;
    this.toolbarKey = ``;
    this.toolbarShown = false;
    this.confirmView?.destroy();
    this.confirmView = void 0;
    this.confirmKey = ``;
    this.confirmShown = false;
    this.pendingConfirm = void 0;
  }
  getFrameToolState() {
    let sceneManager = this.sceneManager,
      node = this.node;
    if (!node || node.type !== `frame` || node.parent !== sceneManager.activePage) return;
    if (sceneManager.scenegraph.isReadonly || this.isTextHidden) return;
    let selectedNodes = sceneManager.selectionManager.selectedNodes,
      active = selectedNodes.has(node) || sceneManager.highlightedNode === node;
    if (!active && O2(node))
      for (let value of selectedNodes)
        if (value.parent === node) {
          active = true;
          break;
        }
    if (!active) return;
    let versions = frameVersionNodes(node),
      current = O2(node) ? void 0 : node;
    if (O2(node)) {
      for (let value of selectedNodes) if (value.parent === node) current = value;
    }
    return {
      versions,
      current,
      allShown:
        versions.length > 1 &&
        versions.every((version) => version.properties.resolved.enabled !== false),
    };
  }
  getFrameLabelWidth() {
    let width = this.icon ? vC + X_t : 0;
    if (this.text)
      try {
        let paragraph = this.text.getParagraph(),
          textWidth =
            this.text instanceof wC
              ? this.text.labelWidth
              : Math.min(paragraph.getMaxWidth(), paragraph.getLongestLine());
        width += Math.max(0, Math.ceil(textWidth));
      } catch {
        width += Math.max(0, Math.min(this.text.width ?? 0, 80));
      }
    return width;
  }
  buildFrameToolbar(arg1) {
    let palette = S1t(this.sceneManager),
      currentKind = arg1.current ? frameNodeDeviceKind(arg1.current) : ``,
      makeButton = (options) => {
        let active = options.active === true;
        return new Wx({
          width: 24,
          height: 24,
          layout: z6.Vertical,
          alignItems: H6.Center,
          justifyContent: V6.Center,
          cornerRadius: 4,
          backgroundColor: active ? palette.text : void 0,
          hoverBackgroundColor: active ? palette.text : palette.hover,
          cursor: `pointer`,
          tooltip: {
            label: options.label,
          },
          onPointerDown: (event) => {
            event?.preventDefault?.();
            event?.stopPropagation?.();
            options.onPointerDown();
          },
          children: [
            new Zx({
              width: 14,
              height: 14,
              path: options.path,
              pathBounds: CC,
              outlineColor: active ? palette.fill : palette.text,
              outlineWidth: 2,
            }),
          ],
        });
      },
      buttons = [];
    for (let device of frameDeviceTools)
      buttons.push(
        makeButton({
          path: device.path,
          label: device.label,
          active: currentKind === device.id,
          onPointerDown: () => this.onFrameDeviceTool(device.id),
        }),
      );
    buttons.push(
      makeButton({
        path: framePlusIcon,
        label: `Add variant`,
        onPointerDown: () => this.onFrameAddVariantTool(),
      }),
    );
    if (arg1.versions.length > 1)
      buttons.push(
        makeButton({
          path: frameShowAllIcon,
          label: arg1.allShown ? `Show one version` : `Show all versions`,
          active: arg1.allShown,
          onPointerDown: () => this.onFrameShowAllTool(),
        }),
      );
    buttons.push(
      makeButton({
        path: frameMoreIcon,
        label: `More frame tools`,
        onPointerDown: () => this.onFrameMoreTools(),
      }),
    );
    let bar = new Wx({
      layout: z6.Horizontal,
      alignItems: H6.Center,
      childSpacing: 2,
      padding: [2, 2, 2, 2],
      cornerRadius: 6,
      backgroundColor: palette.fill,
      outlineColor: palette.border,
      outlineWidth: 1,
      shadow: {
        offsetY: 2,
        blur: 8,
        color: `#00000026`,
      },
      children: buttons,
    });
    bar.performLayout();
    return bar;
  }
  buildFrameConfirm(arg1) {
    let renderer = this.sceneManager.skiaRenderer,
      labelText = (text, color) =>
        new Gx(renderer, {
          renderAsPath: false,
          fontSize: 11,
          lineHeight: 14,
          fontFamily: `Inter`,
          fontWeight: 500,
          color,
          content: text,
        }),
      makeAction = (text, primary, run) =>
        new Wx({
          padding: [3, 8, 3, 8],
          cornerRadius: 100,
          backgroundColor: primary ? `#f4f4f5` : void 0,
          hoverBackgroundColor: primary ? `#ffffff` : `#3f3f46`,
          cursor: `pointer`,
          onPointerDown: (event) => {
            event?.preventDefault?.();
            event?.stopPropagation?.();
            run();
          },
          children: [labelText(text, primary ? `#18181b` : `#ffffff`)],
        }),
      chip = new Wx({
        layout: z6.Horizontal,
        alignItems: H6.Center,
        childSpacing: 6,
        padding: [4, 6, 4, 10],
        cornerRadius: 100,
        backgroundColor: `#18181b`,
        outlineColor: `#3f3f46`,
        outlineWidth: 1,
        shadow: {
          offsetY: 2,
          blur: 8,
          color: `#00000033`,
        },
        children: [
          labelText(`This cannot be undone`, `#ffffff`),
          makeAction(`Cancel`, false, () => this.cancelFrameConfirm()),
          makeAction(
            arg1.kind === `create` ? `Add` : arg1.kind === `all` ? `Show all` : `Show`,
            true,
            () => this.confirmFramePending(),
          ),
        ],
      });
    chip.performLayout();
    return chip;
  }
  syncFrameTools() {
    let state = this.getFrameToolState(),
      visibleView = this.visibleView;
    if (!state || !visibleView) {
      this.toolbarShown = false;
      this.confirmShown = false;
      if (this.pendingConfirm) this.pendingConfirm = void 0;
      return;
    }
    let pending = this.pendingConfirm,
      key =
        frameDeviceTools.map((item) => (frameFindVersion(this.node, item.id) ? `1` : `0`)).join(``) +
        `|` + (state.current ? frameNodeDeviceKind(state.current) : ``) +
        `|` + (state.allShown ? `1` : `0`) +
        `|` + state.versions.length +
        `|` + (pending ? pending.kind + (pending.device ?? ``) : ``);
    if (!this.toolbar || this.toolbarKey !== key) {
      this.toolbar?.destroy();
      this.toolbar = this.buildFrameToolbar(state);
      this.toolbarKey = key;
    }
    let confirmKey = pending ? `${pending.kind}:${pending.device}` : ``;
    if (this.confirmKey !== confirmKey) {
      this.confirmView?.destroy();
      this.confirmView = pending ? this.buildFrameConfirm(pending) : void 0;
      this.confirmKey = confirmKey;
    }
    let transform = this.renderTransform,
      labelWidth = this.getFrameLabelWidth(),
      toolbarX = labelWidth + 8,
      toolbarY = -Z_t - this.toolbar.height,
      confirmX = toolbarX,
      confirmY = toolbarY - (this.confirmView ? this.confirmView.height + 6 : 0);
    this.toolbarTransform.set(
      transform.a,
      transform.b,
      transform.c,
      transform.d,
      transform.a * toolbarX + transform.c * toolbarY + transform.tx,
      transform.b * toolbarX + transform.d * toolbarY + transform.ty,
    );
    this.confirmTransform.set(
      transform.a,
      transform.b,
      transform.c,
      transform.d,
      transform.a * confirmX + transform.c * confirmY + transform.tx,
      transform.b * confirmX + transform.d * confirmY + transform.ty,
    );
    this.toolbarShown = true;
    this.confirmShown = this.confirmView != null;
  }
  onFrameDeviceTool(arg1) {
    let node = this.node,
      state = this.getFrameToolState(),
      target = frameFindVersion(node, arg1);
    if (target && state?.current === target) {
      if (state.allShown) this.openFrameConfirm({ kind: `one`, target });
      else this.showFrameVersion(target);
      return;
    }
    this.openFrameConfirm(
      target ? { kind: `show`, device: arg1, target } : { kind: `create`, device: arg1 },
    );
  }
  openFrameConfirm(arg1) {
    let node = this.node,
      sceneManager = this.sceneManager;
    if (!node || node.destroyed) return;
    sceneManager.closeCanvasMenu(this);
    this.pendingConfirm = void 0;
    sceneManager.requestFrame();
    let device = frameDeviceTools.find((item) => item.id === arg1.device),
      title,
      confirmLabel;
    if (arg1.kind === `create`) {
      title = `Add ${device?.name ?? `new`} version`;
      confirmLabel = `Add`;
    } else if (arg1.kind === `show`) {
      title = `Show ${device?.name ?? `this`} version`;
      confirmLabel = `Show`;
    } else if (arg1.kind === `all`) {
      title = `Show all versions`;
      confirmLabel = `Show all`;
    } else {
      title = `Show one version`;
      confirmLabel = `Show`;
    }
    wL.emit(
      `openModal`,
      jsxRuntime.jsx(FrameConfirmDialog, {
        title,
        confirmLabel,
        onConfirm: () => this.runFrameConfirm(arg1),
      }),
    );
  }
  runFrameConfirm(arg1) {
    let node = this.node;
    if (!node || node.destroyed) return;
    if (arg1.kind === `show` || arg1.kind === `one`) {
      if (arg1.target && !arg1.target.destroyed) this.showFrameVersion(arg1.target);
    } else if (arg1.kind === `all`) this.showAllFrameVersions();
    else this.addFrameDeviceVersion(arg1.device);
  }
  cancelFrameConfirm() {
    this.pendingConfirm = void 0;
    this.sceneManager.requestFrame();
  }
  confirmFramePending() {
    let pending = this.pendingConfirm;
    this.pendingConfirm = void 0;
    if (!pending) return;
    this.runFrameConfirm(pending);
  }
  onFrameShowAllTool() {
    let state = this.getFrameToolState();
    if (!state || state.versions.length < 2) return;
    this.openFrameConfirm(
      state.allShown
        ? { kind: `one`, target: state.current ?? state.versions[0] }
        : { kind: `all` },
    );
  }
  setFrameVersionsVisible(arg1, arg2) {
    let sceneManager = this.sceneManager;
    if (!arg1 || arg1.destroyed || sceneManager.scenegraph.isReadonly) return;
    let versions = frameVersionNodes(arg1);
    if (versions.length < 2) return;
    let needs = versions.some(
      (version) => (version.properties.resolved.enabled !== false) !== (arg2(version) !== false),
    );
    if (!needs) return;
    let update = sceneManager.scenegraph.beginUpdate();
    if (!update) return;
    try {
      for (let version of versions) {
        let want = arg2(version) !== false;
        if ((version.properties.resolved.enabled !== false) !== want)
          update.update(version, {
            enabled: want,
          });
      }
      sceneManager.scenegraph.commitBlock(update, {
        undo: true,
      });
    } catch (error) {
      _x.error(error?.message ?? String(error));
    }
  }
  showAllFrameVersions() {
    let node = this.node;
    if (!node || !O2(node) && node.parent?.schemaType !== `variants`) return;
    this.setFrameVersionsVisible(node, () => true);
    this.sceneManager.requestFrame();
  }
  showFrameVersion(arg1) {
    let sceneManager = this.sceneManager;
    if (!arg1 || arg1.destroyed) return;
    this.setFrameVersionsVisible(arg1, (version) => version === arg1);
    sceneManager.selectionManager.setSelection(new Set([arg1]));
    sceneManager.camera.zoomToBounds(arg1.getWorldBounds(), 40, {
      animate: true,
      maxZoom: 1,
    });
    sceneManager.requestFrame();
  }
  addFrameDeviceVersion(arg1) {
    let sceneManager = this.sceneManager,
      node = this.node,
      device = frameDeviceTools.find((item) => item.id === arg1);
    if (!device || !node || sceneManager.scenegraph.isReadonly) return;
    try {
      let isContainer = O2(node);
      if (!isContainer && node.parent?.schemaType !== `variants`) {
        sceneManager.selectionManager.setSelection(new Set([node]));
        if (!node.reusable && sceneManager.actions.getAvailability(ZS) === 2)
          sceneManager.actions.run(ZS);
        sceneManager.selectionManager.setSelection(new Set([node]));
        if (sceneManager.actions.getAvailability(Tgt) === 2) sceneManager.actions.run(Tgt);
      } else {
        sceneManager.selectionManager.setSelection(new Set([node]));
        if (sceneManager.actions.getAvailability(Egt) !== 2) return;
        sceneManager.actions.run(Egt);
      }
      let created = sceneManager.selectionManager.getSingleSelectedNode();
      if (!created || created === node || created.destroyed) return;
      let update = sceneManager.scenegraph.beginUpdate();
      if (update) {
        update.update(created, {
          width: device.width,
          height: device.height,
          name: device.name,
        });
        sceneManager.scenegraph.commitBlock(update, {
          undo: true,
        });
      }
      this.showFrameVersion(created);
    } catch (error) {
      _x.error(error?.message ?? String(error));
    }
  }
  onFrameAddVariantTool() {
    let sceneManager = this.sceneManager,
      node = this.node;
    if (!node || sceneManager.scenegraph.isReadonly) return;
    sceneManager.selectionManager.setSelection(new Set([node]));
    if (sceneManager.actions.getAvailability(Egt) === 2) {
      sceneManager.actions.run(Egt);
      return;
    }
    if (sceneManager.actions.getAvailability(Tgt) === 2) {
      sceneManager.actions.run(Tgt);
      return;
    }
    if (sceneManager.actions.getAvailability(ZS) === 2) {
      sceneManager.actions.run(ZS);
      sceneManager.selectionManager.setSelection(new Set([node]));
      if (sceneManager.actions.getAvailability(Tgt) === 2) sceneManager.actions.run(Tgt);
    }
  }
  onFrameMoreTools() {
    let sceneManager = this.sceneManager,
      node = this.node;
    if (!node || sceneManager.scenegraph.isReadonly || !this.toolbar) return;
    sceneManager.selectionManager.setSelection(new Set([node]));
    let items = [];
    hC(items, sceneManager, Egt);
    hC(items, sceneManager, Tgt);
    hC(items, sceneManager, ZS);
    hC(items, sceneManager, QS);
    if (items.length === 0) return;
    let localX = this.toolbar.width - 16,
      localY = this.toolbar.height,
      transform = this.toolbarTransform,
      point = {
        x: transform.a * localX + transform.c * localY + transform.tx,
        y: transform.b * localX + transform.d * localY + transform.ty,
      };
    sceneManager.setCanvasMenu({
      owner: this,
      anchor: Q4.MakeXYWH(point.x, point.y, 1, 1),
      items,
    });
  }
  onLocaleChanged() {
    this.destroyEntry();
    this.browserNode && (this.view?.destroy(), (this.view = void 0));
  }
  onFontsChanged() {
    return this.view?.onFontsChanged() ? (this.view.performLayout(), true) : false;
  }
  syncView() {
    let node = this.node,
      sceneManager = this.sceneManager,
      result = node.localBounds(),
      worldMatrix = node.getWorldMatrix(),
      result2 = Math.sqrt(worldMatrix.a * worldMatrix.a + worldMatrix.b * worldMatrix.b),
      result3 = Math.sqrt(worldMatrix.c * worldMatrix.c + worldMatrix.d * worldMatrix.d),
      result4 = s3(worldMatrix.a, result2),
      result5 = o3(worldMatrix.c, result3),
      value,
      value2,
      value3;
    Math.abs(result4) >= Math.abs(result5)
      ? ((value = result4), (value2 = o3(worldMatrix.b, result2)), (value3 = result.width * result2))
      : ((value = result5), (value2 = s3(worldMatrix.d, result3)), (value3 = result.height * result3));
    value < 0 && ((value = -value), (value2 = -value2));
    let value4 = value2,
      value5 = -value,
      value6 = value4 - value,
      value7 = value5 - value2,
      value8 = _3(worldMatrix.a, worldMatrix.b, value6, value7) > 0 ? result.maxX : result.minX,
      value9 = _3(worldMatrix.c, worldMatrix.d, value6, value7) > 0 ? result.maxY : result.minY,
      result6 = Math.max(
        1,
        Math.floor(value3 * sceneManager.camera.zoom) +
          this.captionOutset * 2 -
          sceneManager.resizeHandles.getTopEdgeReservedWidth(node),
      ),
      placeholder = node.properties.resolved.placeholder,
      value10 = node.type === `browser`,
      text = ``;
    placeholder && (text += `Generating`);
    value10 && !placeholder
      ? (text = R1t(node.properties.resolved.url, node.page?.document?.uri))
      : node.properties.resolved.name &&
        (text.length && (text += `: `), (text += node.properties.resolved.name));
    let result7 = sceneManager.selectionManager.selectedNodes.has(node),
      value11 = sceneManager.highlightedNode === node,
      value12;
    value12 =
      result7 || value11
        ? node.getUIColor()
        : placeholder
          ? z1t
          : node.reusable || node.prototype?.node
            ? node.getUIColor()
            : Gb.GRAY;
    let result8 = t6(value12),
      value13;
    value13 = node.reusable ? `component` : node.prototype?.node ? `instance` : void 0;
    this.syncNotice(this.browserNode?.needsDesktopApp === true, worldMatrix, result);
    this.browserNode
      ? (this.syncEntry(this.browserNode, worldMatrix, result),
        this.syncBrowserView(this.browserNode, result6, text))
      : this.syncFrameView(result6, text, result8, value13);
    this.tempPoint.set(value8, value9);
    worldMatrix.apply(this.tempPoint, this.tempPoint);
    let result9 = sceneManager.camera.toScreen(this.tempPoint.x, this.tempPoint.y),
      pixelRatio = sceneManager.camera.pixelRatio,
      captionOutset = this.captionOutset;
    this.renderTransform.set(
      value,
      value2,
      -value2,
      value,
      Math.round((result9.x - value * captionOutset) * pixelRatio) / pixelRatio,
      Math.round((result9.y - value2 * captionOutset) * pixelRatio) / pixelRatio,
    );
    this.syncFrameTools();
    return this.renderTransform;
  }
  makeText(arg1, arg2) {
    return new (this.browserNode ? wC : Gx)(this.sceneManager.skiaRenderer, {
      renderAsPath: false,
      fontSize: 11,
      strut: {
        fontSize: 11,
        lineHeight: 13,
      },
      color: arg2,
      fontFamily: `Inter`,
      fontWeight: `500`,
      content: arg1,
      width: `fill`,
      textGrowth: `fixed-width`,
      ellipsis: `...`,
      maxLines: 1,
      visible: !this.isTextHidden,
    });
  }
  patchView(arg1, arg2, arg3, arg4) {
    let value = false;
    arg1.width !== arg2 && ((arg1.width = arg2), (value = true));
    this.text != null &&
      this.text.props.content !== arg3 &&
      ((this.text.props.content = arg3), (this.text.dirtyParagraph = true), (value = true));
    this.text != null &&
      this.text.props.color !== arg4 &&
      ((this.text.props.color = arg4), (this.text.dirtyParagraph = true));
    return value;
  }
  finishLayout() {
    this.view?.performLayout();
  }
  syncFrameView(arg1, arg2, arg3, arg4) {
    if (!this.view || this.iconKind !== arg4) {
      this.view?.destroy();
      this.iconKind = arg4;
      let value = arg4 == null ? void 0 : D1t[arg4];
      this.icon = value
        ? new Zx({
            width: vC,
            height: vC,
            path: value.path,
            pathBounds: value.bounds,
            outlineColor: arg3,
            outlineWidth: value.outlineWidth,
          })
        : void 0;
      this.text = this.makeText(arg2, arg3);
      this.view = new Wx({
        layout: z6.Horizontal,
        childSpacing: X_t,
        alignItems: H6.End,
        padding: [0, 0, Z_t, 0],
        width: arg1,
        children: [this.icon, this.text],
      });
      this.finishLayout();
      return;
    }
    let result = this.patchView(this.view, arg1, arg2, arg3);
    this.icon != null && this.icon.props.outlineColor !== arg3 && (this.icon.props.outlineColor = arg3);
    result && this.finishLayout();
  }
  syncBrowserView(arg1, arg2, arg3) {
    let sceneManager = this.sceneManager,
      result = y1t(arg1, arg2),
      result2 = S1t(sceneManager),
      isPickerEngaged = arg1.isPickerEngaged,
      value = arg1.isLive && !sceneManager.scenegraph.isReadonly,
      value2 = arg1.pick !== void 0;
    if (
      !this.view ||
      this.controls !== result ||
      this.palette !== result2 ||
      this.pickerOn !== isPickerEngaged ||
      this.pickerEnabled !== value ||
      this.hasPick !== value2
    ) {
      let value3 = this.view?.hovered ?? false;
      this.view?.destroy();
      sceneManager.closeCanvasMenu(this);
      this.controls = result;
      this.palette = result2;
      this.pickerOn = isPickerEngaged;
      this.pickerEnabled = value;
      this.hasPick = value2;
      this.text = this.makeText(arg3, result2.text);
      this.text instanceof wC &&
        ((this.text.centers = arg2 >= _1t), (this.text.hoverFill = result2.hover));
      this.text.props.cursor = `text`;
      this.text.props.onPointerDown = (arg12) => {
        arg12.preventDefault();
        arg12.stopPropagation();
        sceneManager.textEditorManager.startTextEditing(new TC(arg1, sceneManager));
      };
      this.view = this.buildBrowserView(arg1, result, result2, arg2);
      this.view.hovered = value3;
      this.finishLayout();
    } else this.patchView(this.view, arg2, arg3, result2.text) && this.finishLayout();
  }
  approach(arg1, arg2, arg3) {
    if (arg1 === arg2) return arg1;
    let sceneManager = this.sceneManager;
    sceneManager.requestFrame();
    let result = C3(arg1, arg2, arg3, sceneManager.deltaTime);
    return f3(result, arg2, 0.01) ? arg2 : result;
  }
  syncBrowserMotion(arg1) {
    let isTextHidden = this.isTextHidden,
      palette = this.palette;
    if (arg1 && palette) {
      let value = isTextHidden || arg1.hovered;
      this.highlight = this.approach(this.highlight, +!!value, value ? P1t : F1t);
      this.settle = this.approach(this.settle, +!isTextHidden, N1t);
      let backgroundColor = this.sceneManager.getBackgroundColor();
      arg1.props.backgroundColor = I1t(backgroundColor, palette.fill, this.highlight);
      arg1.props.outlineColor = I1t(backgroundColor, palette.border, this.highlight);
    } else ((this.highlight = 0), (this.settle = +!isTextHidden));
    if (this.text instanceof wC) {
      let pixelRatio = this.sceneManager.camera.pixelRatio;
      this.text.slide = Math.round(this.text.centeredOffset() * this.settle * pixelRatio) / pixelRatio;
    }
  }
  syncNotice(arg1, arg2, arg3) {
    let sceneManager = this.sceneManager,
      value = arg3.width * sceneManager.camera.zoom,
      value2 = arg3.height * sceneManager.camera.zoom;
    if (!arg1 || value < C1t || value2 < T1t) {
      this.notice?.destroy();
      this.notice = void 0;
      return;
    }
    let result = Math.round(Math.min(w1t, value - 48));
    (this.notice && this.noticeWidth === result) ||
      (this.notice?.destroy(), (this.notice = this.buildNotice(result)), (this.noticeWidth = result));
    this.tempPoint.set(arg3.minX + arg3.width / 2, arg3.minY + arg3.height / 2);
    arg2.apply(this.tempPoint, this.tempPoint);
    let result2 = sceneManager.camera.toScreen(this.tempPoint.x, this.tempPoint.y);
    this.noticeTransform.set(
      1,
      0,
      0,
      1,
      Math.round(result2.x - this.notice.width / 2),
      Math.round(result2.y - this.notice.height / 2),
    );
  }
  destroyEntry() {
    this.entry?.destroy();
    this.entry = void 0;
    this.entryText = void 0;
  }
  syncEntry(arg1, arg2, arg3) {
    let sceneManager = this.sceneManager,
      value = arg3.width * sceneManager.camera.zoom;
    if (
      arg1.properties.resolved.url ||
      sceneManager.scenegraph.isReadonly ||
      sceneManager.isOpeningDocument ||
      sceneManager.selectionManager.getSingleSelectedNode() !== arg1 ||
      value < $_t
    ) {
      this.destroyEntry();
      return;
    }
    let result = Math.round(Math.min(l1t, Math.max(c1t, value - 32))),
      result2 = S1t(sceneManager);
    (this.entry && this.entryWidth === result && this.entryPalette === result2) ||
      (this.destroyEntry(),
      (this.entry = this.buildEntry(arg1, result, result2)),
      (this.entryWidth = result),
      (this.entryPalette = result2));
    this.tempPoint.set(arg3.centerX, arg3.centerY);
    arg2.apply(this.tempPoint, this.tempPoint);
    let result3 = sceneManager.camera.toScreen(this.tempPoint.x, this.tempPoint.y);
    this.entryTransform.set(
      1,
      0,
      0,
      1,
      Math.round(result3.x - this.entry.width / 2),
      Math.round(result3.y - this.entry.height / 2),
    );
  }
  buildEntry(arg1, arg2, arg3) {
    let sceneManager = this.sceneManager,
      handleAction = (arg12, arg22, arg32) =>
        new Zx({
          width: arg22,
          height: arg22,
          path: arg12,
          pathBounds: CC,
          outlineColor: arg3.text,
          outlineWidth: arg32,
        }),
      value = new Gx(sceneManager.skiaRenderer, {
        renderAsPath: false,
        fontSize: d1t,
        strut: {
          fontSize: d1t,
          lineHeight: 32,
        },
        color: arg3.text,
        fontFamily: `Inter`,
        fontWeight: `400`,
        content: j4().formatMessage(SC.addressPlaceholder),
        width: `fill`,
        textGrowth: `fixed-width`,
        ellipsis: `...`,
        maxLines: 1,
        visible: !this.isTextHidden,
      });
    this.entryText = value;
    let value2 = new Wx({
      width: arg2,
      height: u1t,
      layout: z6.Horizontal,
      alignItems: H6.Center,
      childSpacing: 8,
      padding: [0, 12, 0, 12],
      cornerRadius: u1t / 2,
      backgroundColor: arg3.fill,
      outlineColor: arg3.border,
      outlineWidth: 1,
      shadow: {
        offsetY: 4,
        blur: 16,
        color: `#00000026`,
      },
      cursor: `text`,
      onPointerDown: (event) => {
        event.preventDefault();
        event.stopPropagation();
        sceneManager.textEditorManager.startTextEditing(new TC(arg1, sceneManager));
      },
      children: [handleAction(f1t, 16, 1.5), value, handleAction(p1t, 16, 1.5)],
    });
    value2.performLayout();
    return value2;
  }
  buildNotice(arg1) {
    let sceneManager = this.sceneManager,
      value = new Wx({
        width: arg1,
        height: `fit`,
        layout: z6.Vertical,
        alignItems: H6.Center,
        childSpacing: 10,
        children: [
          new Gx(sceneManager.skiaRenderer, {
            renderAsPath: false,
            width: arg1,
            fontSize: 11,
            lineHeight: 15,
            fontFamily: `Inter`,
            fontWeight: `500`,
            color: `#ffffff`,
            textAlign: `center`,
            textGrowth: `fixed-width`,
            content: `Browsing pages requires the OpenCanvas desktop app.`,
          }),
          new Wx({
            layout: z6.Horizontal,
            alignItems: H6.Center,
            padding: [4, 10, 4, 10],
            cornerRadius: 100,
            backgroundColor: `#2f86ea`,
            hoverBackgroundColor: `#4a9bf0`,
            cursor: `pointer`,
            onPointerDown: (event) => {
              event.preventDefault();
              event.stopPropagation();
              sceneManager.ipc.notify(`open-external-url`, {
                url: E1t,
              });
            },
            children: [
              new Gx(sceneManager.skiaRenderer, {
                renderAsPath: false,
                fontSize: 11,
                fontFamily: `Inter`,
                fontWeight: `500`,
                color: `#ffffff`,
                content: `Download`,
              }),
            ],
          }),
        ],
      });
    value.performLayout();
    return value;
  }
  get visibleView() {
    let view = this.view;
    if (!view) return;
    let browserNode = this.browserNode;
    return browserNode
      ? view.width >= o1t &&
        browserNode.properties.resolved.url &&
        browserNode.isInteracting &&
        this.sceneManager.selectionManager.selectedNodes.has(browserNode)
        ? view
        : void 0
      : view.width < Q_t
        ? void 0
        : view;
  }
  viewOffset(arg1) {
    return arg1.height + this.captionGap;
  }
  visibleMoveHandle() {
    let browserNode = this.browserNode,
      sceneManager = this.sceneManager,
      input = sceneManager.input;
    if (
      !browserNode ||
      !input ||
      !(input.enabled() & d5.Editing) ||
      sceneManager.scenegraph.isReadonly ||
      sceneManager.activeTool !== `move` ||
      !browserNode.properties.resolved.url ||
      browserNode.isInteracting ||
      browserNode.isPickerEngaged ||
      browserNode.isCapturing
    )
      return;
    let selectedNodes = sceneManager.selectionManager.selectedNodes;
    if (
      sceneManager.highlightedNode !== browserNode &&
      !(selectedNodes.size === 1 && selectedNodes.has(browserNode))
    )
      return;
    let worldBounds = browserNode.getWorldBounds();
    if (!(Math.min(worldBounds.width, worldBounds.height) * sceneManager.camera.zoom < xC))
      return (
        (this.moveHandle ??= L1t()),
        (this.moveHandle.props.backgroundColor = t6(browserNode.getUIColor())),
        this.moveHandle
      );
  }
  syncMoveHandle() {
    let sceneManager = this.sceneManager,
      worldBounds = this.node.getWorldBounds(),
      result = sceneManager.camera.toScreen(worldBounds.centerX, worldBounds.centerY),
      value = xC / 2,
      pixelRatio = sceneManager.camera.pixelRatio;
    this.moveHandleTransform.set(
      1,
      0,
      0,
      1,
      Math.round((result.x - value) * pixelRatio) / pixelRatio,
      Math.round((result.y - value) * pixelRatio) / pixelRatio,
    );
    return this.moveHandleTransform;
  }
  isVisible() {
    if (this.browserNode != null) return true;
    let camera = this.sceneManager.camera,
      renderBounds = camera.renderBounds,
      worldBounds = this.node.getWorldBounds(),
      value = 22 / camera.zoom;
    return (
      worldBounds.maxX + value >= renderBounds.minX &&
      worldBounds.minX - value <= renderBounds.maxX &&
      worldBounds.maxY + value >= renderBounds.minY &&
      worldBounds.minY - value <= renderBounds.maxY
    );
  }
  render(arg1, arg2) {
    let result = this.syncView();
    this.notice &&
      (arg2.save(),
      arg2.concat(this.noticeTransform.toArray(arg1.matrixArrayScratch)),
      this.notice.render(arg1, arg2, Ow.Canvas),
      arg2.restore());
    this.entry &&
      (arg2.save(),
      arg2.concat(this.entryTransform.toArray(arg1.matrixArrayScratch)),
      this.entry.render(arg1, arg2, Ow.Canvas),
      arg2.restore());
    let result2 = this.visibleMoveHandle();
    result2 &&
      (arg2.save(),
      arg2.concat(this.syncMoveHandle().toArray(arg1.matrixArrayScratch)),
      result2.render(arg1, arg2, Ow.Canvas),
      arg2.restore());
    let visibleView = this.visibleView;
    this.browserNode && this.syncBrowserMotion(visibleView);
    visibleView &&
      (arg2.save(),
      arg2.concat(result.toArray(arg1.matrixArrayScratch)),
      arg2.translate(0, -this.viewOffset(visibleView)),
      visibleView.render(arg1, arg2, Ow.Canvas),
      arg2.restore());
    this.toolbarShown &&
      this.toolbar &&
      (arg2.save(),
      arg2.concat(this.toolbarTransform.toArray(arg1.matrixArrayScratch)),
      this.toolbar.render(arg1, arg2, Ow.Canvas),
      arg2.restore());
    this.confirmShown &&
      this.confirmView &&
      (arg2.save(),
      arg2.concat(this.confirmTransform.toArray(arg1.matrixArrayScratch)),
      this.confirmView.render(arg1, arg2, Ow.Canvas),
      arg2.restore());
  }
  handlePointerMove(arg1, arg2) {
    if (
      this.entry &&
      (this.tempPoint.set(arg1, arg2),
      this.entryTransform.applyInverse(this.tempPoint, this.tempPoint),
      this.entry.getViewAtPoint(this.tempPoint.x, this.tempPoint.y))
    )
      return {
        node: this.node,
        kind: 0,
      };
    let result = this.visibleMoveHandle();
    if (
      result &&
      (this.tempPoint.set(arg1, arg2),
      this.syncMoveHandle().applyInverse(this.tempPoint, this.tempPoint),
      result.getViewAtPoint(this.tempPoint.x, this.tempPoint.y))
    )
      return {
        node: this.node,
        kind: 1,
      };
    let visibleView = this.visibleView;
    if (!visibleView) return;
    let result2 = this.syncView();
    this.tempPoint.set(arg1, arg2);
    result2.applyInverse(this.tempPoint, this.tempPoint);
    let viewAtPoint = visibleView.getViewAtPoint(
      this.tempPoint.x,
      this.tempPoint.y + this.viewOffset(visibleView),
    );
    if (viewAtPoint)
      return {
        node: this.node,
        kind:
          this.browserNode &&
          viewAtPoint !== this.text &&
          !(viewAtPoint === visibleView && this.isOverAddress(this.tempPoint.x))
            ? 2
            : 0,
      };
  }
  isOverAddress(arg1) {
    let text = this.text;
    if (!text || text.props.visible === false) return false;
    let minX = text.getNodeBounds().minX;
    return minX <= arg1 && arg1 <= minX + text.width;
  }
  buildBrowserView(arg1, arg2, arg3, arg4) {
    let sceneManager = this.sceneManager,
      handleAction = (arg12) => (arg2 & arg12) !== 0,
      handleAction2 = (arg12) =>
        new Zx({
          width: vC,
          height: vC,
          path: arg12,
          pathBounds: CC,
          outlineColor: arg3.text,
          outlineWidth: 2,
        }),
      handleAction3 = (arg12, arg22, arg32) =>
        new Wx({
          width: yC,
          height: yC,
          layout: z6.Vertical,
          alignItems: H6.Center,
          justifyContent: V6.Center,
          cornerRadius: 4,
          hoverBackgroundColor: arg3.hover,
          cursor: `pointer`,
          tooltip: arg32,
          onPointerDown: (event) => {
            event.preventDefault();
            event.stopPropagation();
            arg22();
          },
          children: [arg12],
        }),
      value = new Wx({
        width: vC,
        height: yC,
        layout: z6.Vertical,
        alignItems: H6.Center,
        justifyContent: V6.Center,
        cursor: `grab`,
        children: [
          new Zx({
            width: 16,
            height: 16,
            path: k1t,
            pathBounds: CC,
            outlineColor: arg3.border,
            outlineWidth: 2,
          }),
        ],
      }),
      result = handleAction2(m1t);
    result.props.outlineColor = this.pickerOn ? arg3.fill : arg3.text;
    let result2 = handleAction3(
      result,
      () => {
        arg1.isLive &&
          !sceneManager.scenegraph.isReadonly &&
          (sceneManager.resizeHandles.quickActions.close(),
          sceneManager.eventEmitter.emit(`toggleBrowserNodePicker`, arg1));
      },
      {
        label: j4().formatMessage(arg1.isPickerEngaged ? SC.stopSelecting : SC.selectElement),
      },
    );
    result2.props.backgroundColor = this.pickerOn ? arg3.text : void 0;
    result2.props.hoverBackgroundColor = this.pickerEnabled
      ? this.pickerOn
        ? arg3.text
        : arg3.hover
      : void 0;
    result2.props.opacity = this.pickerEnabled ? 1 : 0.5;
    result2.props.cursor = this.pickerEnabled ? `pointer` : `default`;
    let handleAction4 = (arg12, arg22, arg32, arg42) => {
        let value7 = new Wx({
          width: arg22,
          height: yC,
          layout: z6.Vertical,
          alignItems: H6.Center,
          justifyContent: V6.Center,
          padding: arg22 === `fit` ? [0, bC, 0, bC] : void 0,
          cornerRadius: yC / 2,
          backgroundColor: arg3.hover,
          hoverBackgroundColor: arg32 ? arg3.text : void 0,
          opacity: arg32 ? 1 : 0.5,
          cursor: arg32 ? `pointer` : `default`,
          onPointerDown: (event) => {
            event.preventDefault();
            event.stopPropagation();
            arg32 && arg42(value7);
          },
          children: [
            new Gx(sceneManager.skiaRenderer, {
              renderAsPath: false,
              fontSize: 10,
              fontFamily: `Inter`,
              fontWeight: `500`,
              color: arg3.text,
              hoverColor: arg32 ? arg3.fill : void 0,
              content: arg12,
            }),
          ],
        });
        return value7;
      },
      value2 = handleAction(16)
        ? handleAction4(
            j4().formatMessage(this.hasPick ? _C.captureSelection : _C.capture),
            `fit`,
            this.pickerEnabled,
            (arg12) => {
              z_t(sceneManager, arg1) && this.toggleBrowserMenu(arg12, () => V_t(sceneManager, arg1));
            },
          )
        : void 0;
    value2 && (value2.props.backgroundColor = void 0);
    let handleAction5 = (arg12, arg22) => {
        let result4 = W_t(arg12);
        return handleAction3(arg22, () => G_t(result4, sceneManager, arg1), {
          get label() {
            return j4().formatMessage(result4.label);
          },
          shortcut: result4.shortcut,
          shortcutMessage: result4.shortcutMessage,
        });
      },
      value3 = handleAction(2)
        ? handleAction3(handleAction2(j1t), () => {
            sceneManager.eventEmitter.emit(`navigateBrowserNode`, arg1, `back`);
          })
        : void 0,
      value4 = handleAction(4)
        ? handleAction3(handleAction2(M1t), () => {
            sceneManager.eventEmitter.emit(`navigateBrowserNode`, arg1, `forward`);
          })
        : void 0,
      value5 = handleAction(1) ? handleAction5(H_t.Present, handleAction2(A1t)) : void 0,
      result3 = handleAction3(handleAction2(O1t), () =>
        this.toggleBrowserMenu(result3, () => K_t(sceneManager, arg1, !handleAction(1))),
      ),
      value6 = handleAction(8)
        ? handleAction4(`Esc`, i1t, true, () =>
            sceneManager.eventEmitter.emit(`stopBrowserInteraction`, arg1),
          )
        : void 0;
    return new Wx({
      layout: z6.Horizontal,
      childSpacing: e1t,
      alignItems: H6.Center,
      padding: [t1t, t1t, t1t, r1t],
      cornerRadius: 12.5,
      outlineWidth: 1,
      cursor: `grab`,
      clip: true,
      width: arg4,
      children: [value, result3, result2, value3, value4, this.text, value5, value2, value6],
    });
  }
  toggleBrowserMenu(arg1, arg2) {
    let sceneManager = this.sceneManager,
      visibleView = this.visibleView;
    if (sceneManager.canvasMenu?.owner === this && this.menuButton === arg1) {
      sceneManager.setCanvasMenu(void 0);
      return;
    }
    if (!visibleView) return;
    this.menuButton = arg1;
    let result = arg1.getNodeBounds().clone();
    result.transform(
      this.renderTransform.clone().append(new w6().set(1, 0, 0, 1, 0, -this.viewOffset(visibleView))),
    );
    sceneManager.hideCanvasTooltip();
    sceneManager.setCanvasMenu({
      owner: this,
      anchor: result,
      items: arg2(),
    });
  }
  handleActionsPointerDown(arg1, arg2, arg3) {
    let result = this.syncView();
    if (this.confirmShown && this.confirmView) {
      this.tempPoint.set(arg2, arg3);
      this.confirmTransform.applyInverse(this.tempPoint, this.tempPoint);
      if (this.confirmView.handleViewPointerDown(arg1, this.tempPoint.x, this.tempPoint.y))
        return true;
    }
    if (this.toolbarShown && this.toolbar) {
      this.tempPoint.set(arg2, arg3);
      this.toolbarTransform.applyInverse(this.tempPoint, this.tempPoint);
      if (this.toolbar.handleViewPointerDown(arg1, this.tempPoint.x, this.tempPoint.y))
        return true;
    }
    if (
      (this.notice &&
        (this.tempPoint.set(arg2, arg3),
        this.noticeTransform.applyInverse(this.tempPoint, this.tempPoint),
        this.notice.handleViewPointerDown(arg1, this.tempPoint.x, this.tempPoint.y))) ||
      (this.entry &&
        (this.tempPoint.set(arg2, arg3),
        this.entryTransform.applyInverse(this.tempPoint, this.tempPoint),
        this.entry.handleViewPointerDown(arg1, this.tempPoint.x, this.tempPoint.y)))
    )
      return true;
    let visibleView = this.visibleView;
    return visibleView
      ? (this.tempPoint.set(arg2, arg3),
        result.applyInverse(this.tempPoint, this.tempPoint),
        visibleView.handleViewPointerDown(
          arg1,
          this.tempPoint.x,
          this.tempPoint.y + this.viewOffset(visibleView),
        ))
      : false;
  }
  handleActionsPointerMove(arg1, arg2) {
    let result = this.syncView();
    if (this.toolbarShown && this.toolbar) {
      this.tempPoint.set(arg1, arg2);
      this.toolbarTransform.applyInverse(this.tempPoint, this.tempPoint);
      let overToolbar =
          this.tempPoint.x >= 0 &&
          this.tempPoint.x <= this.toolbar.width &&
          this.tempPoint.y >= 0 &&
          this.tempPoint.y <= this.toolbar.height,
        toolbarCursor = this.toolbar.handlePointerMove(this.tempPoint.x, this.tempPoint.y);
      if (overToolbar) return toolbarCursor ?? `default`;
    }
    if (this.confirmShown && this.confirmView) {
      this.tempPoint.set(arg1, arg2);
      this.confirmTransform.applyInverse(this.tempPoint, this.tempPoint);
      let overConfirm =
          this.tempPoint.x >= 0 &&
          this.tempPoint.x <= this.confirmView.width &&
          this.tempPoint.y >= 0 &&
          this.tempPoint.y <= this.confirmView.height,
        confirmCursor = this.confirmView.handlePointerMove(this.tempPoint.x, this.tempPoint.y);
      if (overConfirm) return confirmCursor ?? `default`;
    }
    if (this.notice) {
      this.tempPoint.set(arg1, arg2);
      this.noticeTransform.applyInverse(this.tempPoint, this.tempPoint);
      let result3 = this.notice.handlePointerMove(this.tempPoint.x, this.tempPoint.y);
      if (result3) return result3;
    }
    if (this.entry) {
      this.tempPoint.set(arg1, arg2);
      this.entryTransform.applyInverse(this.tempPoint, this.tempPoint);
      let result3 = this.entry.handlePointerMove(this.tempPoint.x, this.tempPoint.y);
      if (result3) return result3;
    }
    let visibleView = this.visibleView;
    if (!visibleView) return;
    this.tempPoint.set(arg1, arg2);
    result.applyInverse(this.tempPoint, this.tempPoint);
    let { x, y } = this.tempPoint,
      result2 = visibleView.handlePointerMove(x, y + this.viewOffset(visibleView));
    x >= 0 && x <= visibleView.width && y > -this.captionGap && y <= 0 && (visibleView.hovered = true);
    return result2;
  }
  hoveredTooltip() {
    if (this.toolbarShown && this.toolbar?.hoveredTooltipView)
      return D2(this.toolbar.hoveredTooltipView, this.toolbarTransform);
    let visibleView = this.visibleView,
      hoveredTooltipView = visibleView?.hoveredTooltipView;
    return visibleView && hoveredTooltipView
      ? D2(
          hoveredTooltipView,
          this.renderTransform
            .clone()
            .append(new w6().set(1, 0, 0, 1, 0, -this.viewOffset(visibleView))),
        )
      : void 0;
  }
  clearHover() {
    this.notice?.clearHover();
    this.entry?.clearHover();
    this.view?.clearHover();
  }
};
var V1t = class {
  constructor(arg1) {
    this.activeCaptions = new Map();
    this.editingFrame = void 0;
    this.localeChanged = () => {
      for (let [value, value2] of this.activeCaptions) value2.onLocaleChanged();
      this.sceneManager.requestFrame();
    };
    this.fontsChanged = () => {
      let value = false;
      for (let [value2, value3] of this.activeCaptions) value3.onFontsChanged() && (value = true);
      value && this.sceneManager.requestFrame();
    };
    this.activePageChanged = () => {
      for (let [value, value2] of this.activeCaptions) value2.destroy();
      this.activeCaptions.clear();
      let activePage = this.sceneManager.activePage;
      for (let value of activePage.children) this.frameVisibilityChanged(value);
      for (let value of activePage.browserNodes) this.frameVisibilityChanged(value);
    };
    this.sceneManager = arg1;
    this.sceneManager.skiaRenderer.fontManager.events.on(`fontsChanged`, this.fontsChanged);
    this.unsubscribeLocale = subscribeLocale(this.localeChanged);
    this.sceneManager.eventEmitter.on(`activePageChange`, this.activePageChanged);
  }
  destroy() {
    this.unsubscribeLocale();
    this.sceneManager.skiaRenderer.fontManager.events.off(`fontsChanged`, this.fontsChanged);
    this.sceneManager.eventEmitter.off(`activePageChange`, this.activePageChanged);
    for (let [value, value2] of this.activeCaptions) value2.destroy();
    this.activeCaptions.clear();
  }
  shouldFrameBeVisible(arg1) {
    let activePage = this.sceneManager.activePage;
    return arg1.destroyed || !arg1.properties.resolved.enabled || arg1.page !== activePage
      ? false
      : arg1.type === `browser` || (arg1.type === `frame` && arg1.parent === activePage);
  }
  frameVisibilityChanged(arg1) {
    let result = this.activeCaptions.get(arg1);
    if (this.shouldFrameBeVisible(arg1)) {
      if (result) return;
      let value = new B1t(arg1, this.sceneManager);
      arg1 === this.editingFrame && value.hideText();
      this.activeCaptions.set(arg1, value);
    } else result && (result.destroy(), this.activeCaptions.delete(arg1));
  }
  render(arg1, arg2) {
    for (let [value, value2] of this.activeCaptions) value2.isVisible() && value2.render(arg1, arg2);
  }
  handlePointerMove(arg1, arg2) {
    let result = this.sceneManager.camera.toScreen(arg1, arg2);
    for (let [value, value2] of this.activeCaptions)
      if (value2.isVisible()) {
        let result2 = value2.handlePointerMove(result.x, result.y);
        if (result2) return result2;
      }
  }
  handleBrowserActionsPointerDown(arg1, arg2, arg3) {
    for (let [value, value2] of this.activeCaptions)
      if (value2.isVisible() && value2.handleActionsPointerDown(arg1, arg2, arg3)) return true;
    return false;
  }
  handleBrowserActionsPointerMove(arg1, arg2) {
    for (let [value, value2] of this.activeCaptions)
      if (value2.isVisible()) {
        let result = value2.handleActionsPointerMove(arg1, arg2);
        if (result)
          return {
            node: value,
            cursor: result,
          };
      }
  }
  hoveredTooltip() {
    for (let [value, value2] of this.activeCaptions)
      if (value2.isVisible()) {
        let result = value2.hoveredTooltip();
        if (result) return result;
      }
  }
  clearHover() {
    for (let [value, value2] of this.activeCaptions) value2.clearHover();
  }
  setEditingFrame(arg1) {
    this.editingFrame !== arg1 &&
      (this.editingFrame != null && this.activeCaptions.get(this.editingFrame)?.showText(),
      (this.editingFrame = arg1),
      arg1 != null && this.activeCaptions.get(arg1)?.hideText());
  }
  getEditInfoForFrame(arg1) {
    let result = this.activeCaptions.get(arg1);
    if (result) return result.getEditInfo();
  }
};
var H1t = class {
  constructor(arg1, arg2) {
    this.node = arg1;
    this.sceneManager = arg2;
  }
  get framesManager() {
    return this.sceneManager.guidesGraph.frameNamesManager;
  }
  onEnter(arg1) {
    arg1.snapshotProperties(this.node, [`name`]);
    this.framesManager?.setEditingFrame(this.node);
  }
  onExit(arg1) {
    this.framesManager?.setEditingFrame(void 0);
    this.sceneManager.selectionManager.selectNode(this.node, false, true);
  }
  getOverlayInfo() {
    let value = this.framesManager?.getEditInfoForFrame(this.node);
    if (!value) return;
    let value2 = value.textHeight + 8,
      value3 = value.textWidth + 6;
    return {
      bounds: Q4.MakeXYWH(-3, -4, value3, value2),
      transform: value.transform,
      lineBaseline: value.lineBaseline,
      style: {
        fontSize: `${value.fontSize}px`,
        fontFamily: value.fontFamily,
        fontWeight: value.fontWeight,
        lineHeight: `${value.lineHeight}px`,
        color: `#000000`,
        backgroundColor: `#ffffff`,
        boxShadow: `0 0 0 1px #3b82f6`,
        borderRadius: `3px`,
        paddingTop: `4px`,
        paddingBottom: `4px`,
        paddingLeft: `3px`,
        paddingRight: `3px`,
        boxSizing: `border-box`,
        maxWidth: `${value3}px`,
        height: `${value2}px`,
        textIndent: `${value.inputIndent}px`,
      },
    };
  }
  allowsMultiline() {
    return false;
  }
  getText() {
    return this.node.properties.resolved.name ?? ``;
  }
  setText(arg1, arg2) {
    arg1.update(this.node, {
      name: arg2.length === 0 ? void 0 : arg2,
    });
  }
};
var TC = class extends H1t {
  constructor(...value) {
    super(...value);
    this.finishOnBlur = true;
    this.submitted = false;
  }
  onSubmit() {
    this.submitted = true;
  }
  getOverlayInfo() {
    let overlayInfo = super.getOverlayInfo();
    if (overlayInfo) {
      overlayInfo.style.boxShadow = `none`;
      overlayInfo.style.backgroundColor = `transparent`;
      let text = S1t(this.sceneManager).text;
      overlayInfo.style.color = text;
      overlayInfo.style.caretColor = text;
      overlayInfo.style.minWidth = `${overlayInfo.bounds.width}px`;
    }
    return overlayInfo;
  }
  onEnter(arg1) {
    arg1.snapshotProperties(this.node, [`url`]);
    this.framesManager?.setEditingFrame(this.node);
    this.sceneManager.camera.ensureVisible(this.node.getWorldBounds(), {
      animate: true,
    });
    this.sceneManager.requestFrame();
  }
  onExit(arg1) {
    if (this.submitted && this.draft !== void 0) {
      let result = $_(
        this.draft.trim(),
        this.node.page?.document?.uri,
        this.sceneManager.config.data.browserSearchEngine,
      );
      result !== (this.node.properties.url ?? ``) &&
        (arg1.update(this.node, {
          url: result.length === 0 ? void 0 : result,
        }),
        result.length > 0 &&
          this.sceneManager.eventEmitter.emit(`startBrowserInteraction`, this.node, true));
    }
    super.onExit(arg1);
  }
  getText() {
    return e1(this.node.properties.resolved.url ?? ``, true, this.node.page?.document?.uri);
  }
  placeholder() {
    return j4().formatMessage(SC.addressPlaceholder);
  }
  setText(arg1, arg2) {
    this.draft = arg2;
  }
};
var U1t = class {
  constructor(arg1) {
    this.drawingGuideType = null;
    this.drawingGuideStartX = 0;
    this.drawingGuideStartY = 0;
    this.drawingGuideCurrentX = 0;
    this.drawingGuideCurrentY = 0;
    this.drawingGuideShiftKey = false;
    this.drawingGuideAltKey = false;
    this.sceneManager = arg1;
    mx || (this.frameNamesManager = new V1t(arg1));
  }
  startDrawingGuide(arg1, arg2, arg3) {
    this.drawingGuideType = arg1;
    this.drawingGuideStartX = arg2;
    this.drawingGuideStartY = arg3;
    this.drawingGuideCurrentX = arg2;
    this.drawingGuideCurrentY = arg3;
    this.drawingGuideShiftKey = false;
    this.drawingGuideAltKey = false;
    this.sceneManager.requestFrame();
  }
  updateDrawingGuide(arg1, arg2, arg3, arg4) {
    this.drawingGuideType != null &&
      ((this.drawingGuideCurrentX = arg1),
      (this.drawingGuideCurrentY = arg2),
      (this.drawingGuideShiftKey = arg3),
      (this.drawingGuideAltKey = arg4));
  }
  finishDrawingGuide() {
    this.drawingGuideType != null && ((this.drawingGuideType = null), this.sceneManager.requestFrame());
  }
  render(arg1, arg2) {
    if (this.drawingGuideType == null) return;
    let result = g5.calculateRectFromPoints(
        {
          x: this.drawingGuideStartX,
          y: this.drawingGuideStartY,
        },
        {
          x: this.drawingGuideCurrentX,
          y: this.drawingGuideCurrentY,
        },
        this.drawingGuideShiftKey,
        this.drawingGuideAltKey,
      ),
      camera = this.sceneManager.camera,
      result2 = camera.toScreen(result.minX, result.minY),
      result3 = camera.toScreen(result.maxX, result.maxY),
      result4 = Math.min(result2.x, result3.x),
      result5 = Math.min(result2.y, result3.y),
      result6 = Math.abs(result3.x - result2.x),
      result7 = Math.abs(result3.y - result2.y),
      pathBuilder = new q.PathBuilder();
    switch (this.drawingGuideType) {
      case `rectangle`:
      case `marquee`:
      case `frame`:
      case `text`:
      case `sticky_note`:
        pathBuilder.addRect([0, 0, result6, result7]);
        break;
      case `ellipse`:
        hZe(pathBuilder, xZe(result6, result7, 0, 0, void 0));
        break;
      case `polygon`:
        hZe(pathBuilder, wZe(result6, result7, 3, 0));
    }
    let result8 = pathBuilder.detachAndDelete(),
      paint = new q.Paint();
    paint.setStyle(q.PaintStyle.Stroke);
    paint.setAntiAlias(true);
    paint.setStrokeWidth(1);
    paint.setColor(Gb.LIGHT_BLUE);
    arg2.save();
    arg2.translate(result4, result5);
    arg2.drawPath(result8, paint);
    arg2.restore();
    paint.delete();
    result8.delete();
  }
  clear() {
    this.finishDrawingGuide();
  }
};
var W1t = class extends $e {
  get isUndoing() {
    return this._isUndoing;
  }
  get isRedoing() {
    return this._isRedoing;
  }
  constructor(arg1) {
    super();
    this.undoStack = [];
    this.redoStack = [];
    this._isUndoing = false;
    this._isRedoing = false;
    this.manager = arg1;
  }
  hasUndo() {
    return this.undoStack.length > 0;
  }
  hasRedo() {
    return this.redoStack.length > 0;
  }
  clear() {
    this.undoStack.length = 0;
    this.redoStack.length = 0;
  }
  pushUndo(arg1) {
    if (arg1.length) {
      let value;
      for (let value3 of arg1) if (((value = value3.pageAfter()), value != null)) break;
      let value2;
      for (let value3 of arg1) if (((value2 = value3.pageBefore()), value2 != null)) break;
      this.undoStack.push({
        actions: arg1,
        page: value,
        inversePage: value2,
      });
      this.redoStack.length = 0;
      this.emit(`changed`);
    }
  }
  replay(arg1, arg2) {
    for (let value = arg1.length - 1; value >= 0; value--) arg1[value].perform(this.manager, arg2);
    this.manager.scenegraph.components.refreshPrototypeChainInstances();
    this.manager.scenegraph.components.refreshVariantClones();
  }
  applyFromStack(arg1, arg2) {
    let result = arg1.at(-1);
    result?.page != null && result.page !== this.manager.activePage && this.manager.endInteraction();
    let result2 = arg1.pop();
    if (!result2) return;
    let items = [];
    this.replay(result2.actions, items);
    result2.page != null &&
      this.manager.canBeActive(result2.page) &&
      this.manager.setActivePage(result2.page);
    items.length &&
      arg2.push({
        actions: items,
        page: result2.inversePage,
        inversePage: result2.page,
      });
    this.emit(`changed`);
  }
  undo() {
    if (this.manager.stateManager.handleUndo() === a7.Consumed) return;
    let value = this.undoStack.length > 0;
    this._isUndoing = true;
    try {
      this.applyFromStack(this.undoStack, this.redoStack);
    } finally {
      this._isUndoing = false;
    }
    value && this.manager.telemetry(`undo`);
  }
  redo() {
    if (this.manager.stateManager.handleRedo() === a7.Consumed) return;
    let value = this.redoStack.length > 0;
    this._isRedoing = true;
    try {
      this.applyFromStack(this.redoStack, this.undoStack);
    } finally {
      this._isRedoing = false;
    }
    value && this.manager.telemetry(`redo`);
  }
};
var G1t = {
  small: 24,
  medium: 40,
  large: 56,
};
function K1t(arg1, arg2) {
  let chatManager = arg1.chatManager,
    value = chatManager?.getAgentProfile(arg2);
  if (!value) return;
  let value2 = chatManager?.conversations.get(arg2),
    value3 = value2?.pendingModelID ?? value2?.modelID ?? value.modelID ?? chatManager?.defaultModel,
    value4 =
      (value3
        ? chatManager?.agentConfig.allSupportedModels.find((arg12) => arg12.id === value3)?.displayName
        : void 0) ?? value3,
    agentCursorLabel = arg1.config.data.agentCursorLabel,
    name = value.name,
    value5;
  agentCursorLabel === `agent-and-model` && value4
    ? (value5 = value4)
    : agentCursorLabel === `model` && (name = value4 ?? value.name);
  return {
    color: value.color,
    label: name,
    detail: value5,
    size: arg1.config.data.agentCursorSize,
  };
}

function q1t(arg1, arg2) {
  let options = {},
    value = arg2 ? K1t(arg1, arg2) : void 0;
  if (!value) return options;
  let [value2, value3, value4] = value.color;
  options.color = t6([value2, value3, value4, 1]);
  options.label = value.label;
  options.detail = value.detail;
  options.cursorSizePx = value.size === `hidden` ? void 0 : G1t[value.size];
  return options;
}

export {
  $gt,
  A_t,
  Agt,
  C_t,
  D_t,
  E_t,
  Egt,
  G1t,
  GS,
  H1t,
  I_t,
  Jgt,
  K1t,
  Kgt,
  L_t,
  M_t,
  Mgt,
  Ngt,
  O_t,
  QS,
  Qht,
  R_t,
  S_t,
  TC,
  T_t,
  Tgt,
  U1t,
  W1t,
  Y_t,
  ZS,
  Zgt,
  Zht,
  _C,
  __t,
  _gt,
  b_t,
  bgt,
  cC,
  cgt,
  dC,
  d_t,
  dgt,
  eC,
  e_t,
  fC,
  fgt,
  g_t,
  ggt,
  h1t,
  h_t,
  hgt,
  iC,
  i_t,
  j_t,
  jgt,
  k_t,
  lC,
  lgt,
  mC,
  mgt,
  n_t,
  oC,
  ogt,
  pC,
  p_t,
  pgt,
  q1t,
  q_t,
  rC,
  r_t,
  sC,
  sgt,
  t_t,
  ugt,
  v_t,
  w_t,
  x_t,
  xgt,
  y_t,
  ygt,
};
