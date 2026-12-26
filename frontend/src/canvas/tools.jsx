import { svgTarget } from "./svg-draft.js";
import {
  $mt,
  Bmt,
  Bx,
  CQe,
  CS,
  Cmt,
  Dmt,
  Dx,
  E3,
  ES,
  Emt,
  GBe,
  Gb,
  H1t,
  Int,
  JBe,
  Jw,
  Jx,
  LXe,
  Logger,
  Nx,
  OS,
  Omt,
  Ox,
  Q4,
  Qmt,
  Rmt,
  S3,
  SceneGraph,
  Smt,
  T6,
  TC,
  TS,
  TextNode,
  Tmt,
  Umt,
  VBe,
  W$e,
  Xmt,
  Xw,
  Xx,
  Y6t,
  Ymt,
  Yw,
  Zmt,
  _S,
  _mt,
  a7,
  aS,
  b3,
  bmt,
  cS,
  cht,
  d3,
  dS,
  defineMessages,
  e3,
  e8,
  eht,
  ept,
  f3,
  f5,
  fQe,
  fS,
  frt,
  gS,
  h1t,
  h3,
  hS,
  iS,
  jmt,
  kmt,
  lQe,
  lS,
  lb,
  m6,
  m7,
  mC,
  mS,
  n3,
  nS,
  nVe,
  o7,
  oS,
  oht,
  p5,
  pS,
  q,
  qBe,
  qx,
  r1,
  r3,
  r7,
  rS,
  rrt,
  sS,
  sht,
  srt,
  t1,
  tS,
  tht,
  tpt,
  u6,
  uS,
  w3,
  wS,
  wmt,
  x3,
  xmt,
  y3,
  y5,
  ymt,
  zmt,
} from "../runtime.js";

function lht(arg1, arg2) {
  let result = arg1.anchorHitRadius(),
    value = result * result,
    options = {
      x: 0,
      y: 0,
    };
  for (let value2 of arg2.entries) {
    let result2 = value2.model.geometryToWorld(),
      items = [];
    for (let value3 of value2.movedAnchors) items.push(result2.apply(value3));
    for (let value3 of value2.model.contours)
      for (let value4 of value3.anchors)
        if (!arg2.movedSet.has(value4)) {
          result2.apply(value4, options);
          for (let value5 of items) if (e3(value5, options) <= value) return true;
        }
  }
  return false;
}

function uht(arg1, arg2, arg3) {
  let result = fS(arg2.contours, arg3);
  if (result == null || !pS(result.contour)) return;
  let result2 = arg2.geometryToWorld(),
    result3 = arg1.anchorHitRadius(),
    result4 = result2.apply(arg3),
    value,
    In2 = nS.In,
    value2 = result3 * result3;
  for (let value3 of arg2.contours)
    if (!value3.closed && pS(value3))
      for (let value4 of rS) {
        let result5 = dS(value3, value4);
        if (result5 === arg3) continue;
        let result6 = e3(result4, result2.apply(result5));
        result6 <= value2 && ((value2 = result6), (value = value3), (In2 = value4));
      }
  let contour = result.contour;
  if (value === contour) {
    if (contour.anchors.length >= 3) {
      let result5 = iS(result.end),
        result6 = dS(contour, result5),
        result7 = aS(arg3, result5);
      result7 == null ? sS(result6, result5) : oS(result6, result5, result7);
      bmt(contour, result.end);
      contour.closed = true;
      arg1.selection.clear();
      arg1.resetHover();
      arg1.selection.anchors.add(result6);
      arg2.write(arg1.updateBatch);
    }
  } else if (value != null) {
    let result5 = Tmt(arg2.contours, contour, result.end, value, In2, true);
    arg1.selection.clear();
    arg1.resetHover();
    arg1.selection.anchors.add(result5);
    arg2.write(arg1.updateBatch);
  }
}

function dht(arg1, arg2) {
  if (!arg1.didDrag)
    arg1.pendingClickAction != null && AS(arg1, arg1.manager.input.worldMouse, arg1.pendingClickAction);
  else
    switch (arg2.kind) {
      case 0:
        if (arg2.capture.entries.length === 1 && arg2.capture.entries[0].movedAnchors.length === 1) {
          let value = arg2.capture.entries[0];
          uht(arg1, value.model, value.movedAnchors[0]);
        }
        break;
      case 1:
      case 2: {
        let anchor = arg2.anchor,
          result = arg2.model.geometryToWorld(),
          value = 4 / arg1.manager.camera.zoom,
          value2 = value * value,
          result2 = result.apply(anchor),
          value3 = false;
        for (let value4 of rS) {
          if (arg2.kind === 2 && arg2.side !== value4) continue;
          let result3 = aS(anchor, value4);
          result3 != null &&
            e3(result2, result.apply(result3)) <= value2 &&
            (sS(anchor, value4), (value3 = true));
        }
        value3 && arg2.model.write(arg1.updateBatch);
        break;
      }
      case 3:
      case 4:
      case 5:
      case 6:
      case 7:
      case 8:
        break;
      default:
        throw Error(`Unhandled pen drag kind: ${arg2.kind}`);
    }
}

function fht(arg1, arg2) {
  switch (arg2.kind) {
    case 0:
      return lht(arg1, arg2.capture)
        ? Xmt
        : arg1.duplicateOnDrag
          ? wS
          : arg1.selectionBoundsWorld() == null
            ? CS
            : Ymt;
    case 6:
    case 8:
      return CS;
    case 1:
      return arg2.mirrored ? ES : arg1.handleBadgeCursor();
    case 2:
      return ES;
    case 3:
      return tht;
    case 4:
      return y5(`resize`, arg2.dirX, arg2.dirY, 0);
    case 5:
      return y5(`rotate`, arg2.dirX, arg2.dirY, 0);
    case 7:
      return arg1.viewBoxResizeCursor(arg2.matrix, arg2.dirX, arg2.dirY);
    default:
      throw Error(`Unhandled pen drag kind: ${arg2.kind}`);
  }
}

var kS = (function (arg1) {
  arg1[(arg1.BoxSelect = 0)] = `BoxSelect`;
  arg1[(arg1.MoveSelection = 1)] = `MoveSelection`;
  arg1[(arg1.ResizeSelection = 2)] = `ResizeSelection`;
  arg1[(arg1.RotateSelection = 3)] = `RotateSelection`;
  arg1[(arg1.MovePoints = 4)] = `MovePoints`;
  arg1[(arg1.DragHandle = 5)] = `DragHandle`;
  arg1[(arg1.PullHandles = 6)] = `PullHandles`;
  arg1[(arg1.BendSegment = 7)] = `BendSegment`;
  arg1[(arg1.StraightenSegment = 8)] = `StraightenSegment`;
  arg1[(arg1.InsertPoint = 9)] = `InsertPoint`;
  arg1[(arg1.ResizeViewBox = 10)] = `ResizeViewBox`;
  arg1[(arg1.DragAppendingHandle = 11)] = `DragAppendingHandle`;
  arg1[(arg1.ResumeEndpoint = 12)] = `ResumeEndpoint`;
  arg1[(arg1.StartContour = 13)] = `StartContour`;
  arg1[(arg1.PlacePoint = 14)] = `PlacePoint`;
  arg1[(arg1.CloseContour = 15)] = `CloseContour`;
  arg1[(arg1.JoinContour = 16)] = `JoinContour`;
  arg1[(arg1.Blocked = 17)] = `Blocked`;
  arg1[(arg1.CutAnchor = 18)] = `CutAnchor`;
  arg1[(arg1.CutSegment = 19)] = `CutSegment`;
  arg1[(arg1.RetargetSelection = 20)] = `RetargetSelection`;
  arg1[(arg1.ToggleSelection = 21)] = `ToggleSelection`;
  arg1[(arg1.ToggleSmooth = 22)] = `ToggleSmooth`;
  arg1[(arg1.AddNodeToEditing = 23)] = `AddNodeToEditing`;
  return arg1;
})({});
function pht(arg1, arg2, arg3) {
  let value = arg1.manager.input.modifiers.shift
    ? {
        kind: 21,
        target: arg3,
      }
    : {
        kind: 20,
        target: arg3,
      };
  arg1.selection.isHitSelected(arg3) ? (arg1.pendingClickAction = value) : AS(arg1, arg2, value);
}

function mht(arg1, arg2) {
  switch (arg2.kind) {
    case 0:
      return CS;
    case 1:
      return arg1.manager.activeTool === `pen_move` && arg1.manager.input.modifiers.alt ? wS : Ymt;
    case 2:
      return y5(`resize`, arg2.target.dirX, arg2.target.dirY, 0);
    case 3:
      return y5(`rotate`, arg2.target.dirX, arg2.target.dirY, 0);
    case 4:
      return arg1.manager.activeTool === `pen_move` && arg1.manager.input.modifiers.alt ? wS : CS;
    case 5:
    case 11:
      return arg1.handleBadgeCursor();
    case 6:
      return ES;
    case 7:
      return tht;
    case 9:
      return arg1.manager.activeTool === `pen_move` && arg1.manager.input.modifiers.alt ? wS : Zmt;
    case 10:
      return arg1.viewBoxResizeCursor(
        arg2.target.model.geometryToWorld(),
        arg2.target.dirX,
        arg2.target.dirY,
      );
    case 15:
    case 16:
    case 12:
      return Qmt;
    case 13:
    case 14:
      return arg2.target?.kind === _S.Anchor ? Qmt : TS;
    case 17:
      return TS;
    case 18:
    case 19:
      return eht;
    case 20:
    case 21:
    case 22:
    case 8:
    case 23:
      return CS;
    default:
      throw Error(`Unhandled pen action: ${arg2.kind}`);
  }
}

function hht(arg1) {
  switch (arg1.kind) {
    case 0:
    case 1:
    case 2:
    case 3:
    case 23:
      return;
    case 4:
    case 5:
    case 6:
    case 7:
    case 9:
    case 10:
    case 11:
    case 12:
    case 15:
    case 16:
    case 17:
    case 18:
    case 19:
    case 21:
    case 22:
      return arg1.target.model;
    case 14:
    case 20:
      return arg1.target?.model;
    case 8:
    case 13:
      return arg1.model;
    default:
      throw Error(`Unhandled pen action: ${arg1.kind}`);
  }
}

function AS(arg1, arg2, arg3) {
  let result = hht(arg3);
  switch (
    (result != null &&
      result !== arg1.primaryModel &&
      ((arg1.primaryModel = result), arg1.manager.eventEmitter.emit(`pathEditingChange`)),
    arg3.kind)
  ) {
    case 0: {
      arg1.pinDisplayAnchors();
      let value;
      arg1.manager.input.modifiers.shift
        ? (value = arg1.selection.clone())
        : ((value = new Bmt()), arg1.selection.clear());
      arg1.dragTarget = {
        kind: OS.BoxSelect,
        startPoint: {
          x: arg2.x,
          y: arg2.y,
        },
        endPoint: {
          x: arg2.x,
          y: arg2.y,
        },
        selectionBase: value,
      };
      break;
    }
    case 1: {
      let inner = arg3.target.inner;
      arg1.pendingClickAction =
        inner != null && arg1.manager.input.modifiers.shift
          ? {
              kind: 21,
              target: inner,
            }
          : {
              kind: 20,
              target: inner,
            };
      arg1.dragTarget = {
        kind: OS.MovePoints,
        startWorld: {
          x: arg2.x,
          y: arg2.y,
        },
        capture: arg1.captureSelectionOrigins(),
      };
      break;
    }
    case 2:
      arg1.dragTarget = {
        kind: OS.ResizeSelection,
        dirX: arg3.target.dirX,
        dirY: arg3.target.dirY,
        box: arg3.target.bounds.clone(),
        capture: arg1.captureSelectionOrigins(),
      };
      break;
    case 3: {
      let bounds = arg3.target.bounds,
        options = {
          x: bounds.centerX,
          y: bounds.centerY,
        };
      arg1.dragTarget = {
        kind: OS.RotateSelection,
        dirX: arg3.target.dirX,
        dirY: arg3.target.dirY,
        center: options,
        startAngle: r3(options, arg2),
        capture: arg1.captureSelectionOrigins(),
      };
      break;
    }
    case 4:
      (pht(arg1, arg2, arg3.target),
        (arg1.dragTarget = {
          kind: OS.MovePoints,
          startWorld: arg3.startWorld,
          capture: arg1.captureSelectionOrigins(),
        }));
      break;
    case 5: {
      if ((pht(arg1, arg2, arg3.target), arg1.selection.hasPoints())) {
        arg1.dragTarget = {
          kind: OS.MovePoints,
          startWorld: {
            x: arg2.x,
            y: arg2.y,
          },
          capture: arg1.captureSelectionOrigins(),
        };
        break;
      }
      if (arg1.selection.handleCount() < 2) {
        arg1.dragTarget = {
          kind: OS.Handle,
          model: arg3.target.model,
          anchor: arg3.target.anchor,
          side: arg3.target.side,
          mirrored: lS(arg3.target.anchor),
        };
        break;
      }
      let items = [];
      for (let [value, value2] of arg1.selection.handles) {
        let result2 = arg1.modelForAnchor(value);
        if (result2 == null) continue;
        let value3 = value2 !== (nS.In | nS.Out) && lS(value);
        for (let value4 of rS) {
          if ((value2 & value4) === 0) continue;
          let result3 = aS(value, value4);
          result3 != null &&
            items.push({
              model: result2,
              anchor: value,
              side: value4,
              origin: {
                x: result3.x,
                y: result3.y,
              },
              mirrored: value3,
            });
        }
      }
      arg1.dragTarget = {
        kind: OS.MoveHandles,
        startWorld: {
          x: arg2.x,
          y: arg2.y,
        },
        entries: items,
      };
      break;
    }
    case 6:
      (arg1.selection.clear(),
        arg1.selection.addHit(arg3.target),
        (arg1.dragTarget = {
          kind: OS.Handle,
          model: arg3.target.model,
          anchor: arg3.target.anchor,
          side: nS.Out,
          mirrored: true,
        }));
      break;
    case 7: {
      let target = arg3.target;
      arg1.selection.clear();
      arg1.selection.segments.add(target.from);
      arg1.dragTarget = {
        kind: OS.BendSegment,
        model: target.model,
        from: target.from,
        to: target.to,
        t: d3(0.05, target.t, 0.95),
        fromMirrored: lS(target.from),
        toMirrored: lS(target.to),
        fromAngleSmooth: _mt(target.from),
        toAngleSmooth: _mt(target.to),
      };
      break;
    }
    case 8:
      Dx(arg3.from, arg3.to) &&
        ((arg3.from.out = void 0), (arg3.to.in = void 0), arg3.model.write(arg1.updateBatch));
      break;
    case 9: {
      let result2 = arg1.splitSegmentAt(arg3.target, arg3.t);
      arg3.target.model.write(arg1.updateBatch);
      arg1.manager.snapManager.reset();
      pht(arg1, arg2, result2);
      arg1.dragTarget = {
        kind: OS.MovePoints,
        startWorld: arg3.target.model.geometryToWorld().apply(result2.anchor),
        capture: arg1.captureSelectionOrigins(),
      };
      break;
    }
    case 10: {
      let model = arg3.target.model;
      arg1.dragTarget = {
        kind: OS.ResizeViewBox,
        model,
        dirX: arg3.target.dirX,
        dirY: arg3.target.dirY,
        matrix: model.geometryToWorld().clone(),
        scale: model.viewBoxScale(),
        origMin: {
          x: model.viewBox.minX,
          y: model.viewBox.minY,
        },
        origMax: {
          x: model.viewBox.maxX,
          y: model.viewBox.maxY,
        },
      };
      break;
    }
    case 11:
      (arg1.selection.handles.clear(),
        arg1.selection.handles.set(arg3.target.anchor, arg3.target.side),
        (arg1.dragTarget = {
          kind: OS.Handle,
          model: arg3.target.model,
          anchor: arg3.target.anchor,
          side: arg3.target.side,
          mirrored: lS(arg3.target.anchor),
        }));
      break;
    case 12: {
      let anchor = arg3.target.anchor;
      sS(anchor, arg3.end);
      arg1.selection.clear();
      arg1.selection.anchors.add(anchor);
      arg1.penTool.appending = {
        model: arg3.target.model,
        contour: arg3.contour,
        end: arg3.end,
      };
      arg1.dragTarget = {
        kind: OS.Handle,
        model: arg3.target.model,
        side: arg3.end,
        anchor,
        mirrored: false,
      };
      break;
    }
    case 13:
      arg1.penTool.startContour(arg3.model, arg3.geometryPoint);
      break;
    case 14: {
      arg1.manager.snapManager.reset();
      let appending = arg1.penTool.appending,
        options = {
          x: arg3.geometryPoint.x,
          y: arg3.geometryPoint.y,
        };
      ymt(appending.contour, appending.end, options);
      arg1.selection.clear();
      arg1.selection.anchors.add(options);
      appending.model.write(arg1.updateBatch);
      arg1.dragTarget = {
        kind: OS.Handle,
        model: appending.model,
        side: appending.end,
        anchor: options,
        mirrored: true,
      };
      break;
    }
    case 15: {
      let appending = arg1.penTool.appending;
      appending.contour.closed = true;
      sS(arg3.target.anchor, arg3.side);
      arg1.penTool.stopAppending();
      arg1.selection.clear();
      arg1.selection.anchors.add(arg3.target.anchor);
      appending.model.write(arg1.updateBatch);
      arg1.dragTarget = {
        kind: OS.ConnectHandle,
        model: appending.model,
        anchor: arg3.target.anchor,
        side: arg3.side,
      };
      break;
    }
    case 16: {
      let appending = arg1.penTool.appending;
      Tmt(appending.model.contours, appending.contour, appending.end, arg3.contour, arg3.end, false);
      sS(arg3.target.anchor, nS.In);
      arg1.penTool.stopAppending();
      arg1.selection.clear();
      arg1.selection.anchors.add(arg3.target.anchor);
      appending.model.write(arg1.updateBatch);
      arg1.dragTarget = {
        kind: OS.ConnectHandle,
        model: appending.model,
        anchor: arg3.target.anchor,
        side: nS.In,
      };
      break;
    }
    case 17:
      arg1.manager.snapManager.reset();
      break;
    case 18:
      if (!Smt(arg3.target.model.contours, arg3.target.contourIndex, arg3.target.index)) break;
      (arg1.selection.clear(),
        arg1.resetHover(),
        arg1.commit([arg3.target.model]),
        arg1.manager.setActiveTool(`pen_move`));
      break;
    case 19: {
      let result2 = arg1.splitSegmentAt(arg3.target, arg3.t);
      if (!Smt(arg3.target.model.contours, result2.contourIndex, result2.index)) break;
      arg1.selection.clear();
      arg1.resetHover();
      arg1.commit([arg3.target.model]);
      arg1.manager.setActiveTool(`pen_move`);
      break;
    }
    case 20:
      (arg1.selection.clear(), arg3.target != null && arg1.selection.addHit(arg3.target));
      break;
    case 21:
      arg1.selection.isHitSelected(arg3.target)
        ? arg1.selection.deselectHit(arg3.target)
        : arg1.selection.addHit(arg3.target);
      break;
    case 22: {
      let anchor = arg3.target.anchor,
        value = anchor.in,
        out2 = anchor.out;
      if (value != null && out2 != null) ((anchor.in = void 0), (anchor.out = void 0));
      else if (value != null) cS(anchor, nS.Out, value);
      else if (out2 != null) cS(anchor, nS.In, out2);
      else {
        let { previous, next } = Emt(
            arg3.target.model.contours[arg3.target.contourIndex],
            arg3.target.index,
          ),
          value2 = previous == null ? void 0 : (previous.out ?? previous),
          value3 = next == null ? void 0 : (next.in ?? next),
          number = 0,
          number2 = 0;
        value2 != null && value3 != null
          ? ((number = (value3.x - value2.x) / 6), (number2 = (value3.y - value2.y) / 6))
          : value3 == null
            ? value2 != null &&
              ((number = (anchor.x - value2.x) / 3), (number2 = (anchor.y - value2.y) / 3))
            : ((number = (value3.x - anchor.x) / 3), (number2 = (value3.y - anchor.y) / 3));
        (number !== 0 || number2 !== 0) &&
          (value2 != null &&
            (anchor.in = {
              x: anchor.x - number,
              y: anchor.y - number2,
            }),
          value3 != null &&
            (anchor.out = {
              x: anchor.x + number,
              y: anchor.y + number2,
            }));
      }
      arg3.target.model.write(arg1.updateBatch);
      break;
    }
    case 23:
      arg1.addNodeToEditing(arg3.node);
      break;
    default:
      throw Error(`Unhandled pen action: ${arg3.kind}`);
  }
}

function ght(arg1) {
  let items = [];
  for (let value of arg1.models) {
    let value2 = new Set(arg1.selection.anchorsToMove(value.contours)),
      contours = Dmt(value.contours, value2).contours;
    if (contours.length === 0) continue;
    let result2 = value.geometryToWorld();
    for (let value3 of contours) {
      for (let value4 of value3.anchors) Omt(value4, result2);
      items.push(value3);
    }
  }
  if (items.length === 0) return;
  let result = kmt(items);
  if (result == null) return;
  let minX = result.minX,
    minY = result.minY,
    width = result.width,
    height = result.height;
  for (let value of items) for (let value2 of value.anchors) mS(value2, -minX, -minY);
  let properties = arg1.primaryModel.node.properties,
    options = {
      x: minX,
      y: minY,
      width,
      height,
      opacity: properties.opacity,
      pathData: Nx(items),
      strokeFills: properties.strokeFills,
      strokeWidth: properties.strokeWidth,
      strokeAlignment: properties.strokeAlignment,
      lineJoin: properties.lineJoin,
      lineCap: properties.lineCap,
      lineDash: properties.lineDash,
      effects: properties.effects,
      fills: properties.fills,
      fillRule: properties.fillRule,
    };
  return SceneGraph.createNode(void 0, `path`, lb(`path`, options));
}

function _ht(arg1, arg2) {
  let result = ght(arg1);
  if (result == null) return a7.NotConsumed;
  let result2 = ept([result], arg1.manager, arg1.manager.selectionManager.clipboardSourceId, {
    includeLocalData: false,
  });
  arg2.setData(`text/html`, tpt(result2));
  return a7.Consumed;
}

async function vht(arg1, arg2) {
  let result = arg1.manager.scenegraph.beginUpdate();
  if (result == null) return a7.NotConsumed;
  try {
    let value = await arg1.manager.selectionManager.decodeClipboardNodes(
      arg2,
      result,
      arg1.manager.activePage,
    );
    if (value == null || value.nodes.length === 0 || arg1.exitIfNotEditable()) return a7.NotConsumed;
    let primaryModel = arg1.primaryModel,
      result2 = primaryModel.geometryToWorld(),
      result3 = result2.clone().invert(),
      items = [];
    for (let value2 of value.nodes) {
      if (!(value2 instanceof Bx)) continue;
      let editableContours = value2.getEditableContours();
      if (editableContours == null) continue;
      let result4 = value2.geometryToWorldMatrix(value2.geometryViewBox());
      result4.prepend(result3);
      for (let value3 of editableContours) {
        for (let value4 of value3.anchors) Omt(value4, result4);
        items.push(value3);
      }
    }
    {
      let value2 = new Q4();
      for (let value3 of items)
        for (let value4 of value3.anchors) {
          let result4 = result2.apply(value4);
          value2.minX = Math.min(value2.minX, result4.x);
          value2.minY = Math.min(value2.minY, result4.y);
          value2.maxX = Math.max(value2.maxX, result4.x);
          value2.maxY = Math.max(value2.maxY, result4.y);
        }
      if (!arg1.manager.camera.bounds.intersects(value2)) {
        let result4 = x3(result2, {
          x: arg1.manager.camera.centerX - value2.centerX,
          y: arg1.manager.camera.centerY - value2.centerY,
        });
        for (let value3 of items) for (let value4 of value3.anchors) mS(value4, result4.x, result4.y);
      }
    }
    arg1.selection.clear();
    for (let value2 of items) {
      primaryModel.contours.push(value2);
      for (let value3 of value2.anchors) arg1.selection.anchors.add(value3);
    }
    arg1.exitIfEmpty() || arg1.commit([primaryModel]);
    return a7.Consumed;
  } finally {
    arg1.manager.scenegraph.rollbackBlock(result);
  }
}

var yht = class {
  constructor(arg1) {
    this.state = arg1;
  }
  onDoubleClick(arg1) {
    return arg1?.kind === kS.BendSegment
      ? (AS(this.state, this.state.manager.input.worldMouse, arg1),
        (this.state.pendingClickAction = {
          kind: kS.StraightenSegment,
          model: arg1.target.model,
          from: arg1.target.from,
          to: arg1.target.to,
        }),
        a7.Consumed)
      : arg1?.kind === kS.PullHandles
        ? (AS(this.state, this.state.manager.input.worldMouse, arg1),
          (this.state.pendingClickAction = {
            kind: kS.ToggleSmooth,
            target: arg1.target,
          }),
          a7.Consumed)
        : a7.NotConsumed;
  }
  onKeyDown(arg1) {
    return a7.NotConsumed;
  }
  onUndo() {
    return a7.NotConsumed;
  }
  render(arg1, arg2, arg3, arg4) {}
};
var bht = class extends yht {
  constructor(...value) {
    super(...value);
    this.defaultCursor = eht;
  }
  resolveAction(arg1) {
    let result = this.state.hitAnchor(arg1);
    if (result != null)
      return {
        kind: kS.CutAnchor,
        target: result,
      };
    let result2 = this.state.hitSegment([arg1]);
    if (result2 != null) {
      let result3 = this.state.segmentPlacementTarget(result2, this.state.snapCandidates(), false);
      return {
        kind: kS.CutSegment,
        target: result2,
        t: result3.t,
        preview: result2.model.geometryToWorld().apply(result3.geometryPoint),
      };
    }
  }
  render(arg1, arg2, arg3, arg4) {
    if (arg4?.kind === kS.CutSegment) {
      let preview = arg4.preview;
      arg3.setStyle(q.PaintStyle.Fill);
      arg3.setColor(Gb.LIGHT_BLUE);
      arg1.drawCircle(preview.x, preview.y, 3.5 / arg2, arg3);
      arg3.setStyle(q.PaintStyle.Stroke);
      arg3.setColor(Gb.WHITE);
      arg3.setStrokeWidth(1 / arg2);
      arg1.drawCircle(preview.x, preview.y, 3.5 / arg2, arg3);
    }
  }
};
var xht = class extends yht {
  constructor(...value) {
    super(...value);
    this.defaultCursor = CS;
  }
  hitTest(arg1) {
    let modifiers = this.state.manager.input.modifiers,
      value = this.state.hitHandle(arg1) ?? this.state.hitAnchor(arg1),
      result = this.state.hitSelectionBox(arg1);
    if (result != null) {
      if (result.kind === _S.SelectionBoxHandle) return value ?? result;
      let value2 = value ?? this.state.hitSegment([arg1]);
      return value2 != null && modifiers.platformMod ? value2 : ((result.inner = value2), result);
    }
    if (value != null) return value;
    let result2 = this.state.hitSegment([arg1]);
    if (result2 != null && !modifiers.platformMod && !Dx(result2.from, result2.to)) {
      let result4 = result2.model.geometryToWorld().apply(gS(result2.from, result2.to, 0.5)),
        value2 = 8 / this.state.manager.camera.zoom;
      if (e3(arg1, result4) <= value2 * value2)
        return {
          ...result2,
          kind: _S.SegmentMidpoint,
        };
    }
    if (result2 != null) return result2;
    let result3 = this.hitViewBoxHandle(arg1);
    if (result3 != null) return result3;
  }
  hitOutsideNode() {
    let input = this.state.manager.input;
    if (!input.modifiers.shift) return;
    let result = this.state.manager.selectionManager.findNodeAtPosition(
      input.mouse.canvas.x,
      input.mouse.canvas.y,
      true,
    );
    if (
      result != null &&
      this.state.modelForNode(result) == null &&
      MS.pathModelForNode(this.state.manager, result) != null
    )
      return {
        kind: kS.AddNodeToEditing,
        node: result,
      };
  }
  resolveAction(arg1) {
    let modifiers = this.state.manager.input.modifiers,
      result = this.hitTest(arg1);
    if (result == null)
      return (
        this.hitOutsideNode() ?? {
          kind: kS.BoxSelect,
        }
      );
    switch (result.kind) {
      case _S.SelectionBoxInterior:
        return {
          kind: kS.MoveSelection,
          target: result,
        };
      case _S.SelectionBoxHandle:
        return result.rotate
          ? {
              kind: kS.RotateSelection,
              target: result,
            }
          : {
              kind: kS.ResizeSelection,
              target: result,
            };
      case _S.Handle:
        return {
          kind: kS.DragHandle,
          target: result,
        };
      case _S.Anchor:
        return modifiers.platformMod
          ? {
              kind: kS.PullHandles,
              target: result,
            }
          : {
              kind: kS.MovePoints,
              target: result,
              startWorld: result.model.geometryToWorld().apply(result.anchor),
            };
      case _S.Segment:
        return modifiers.platformMod
          ? {
              kind: kS.BendSegment,
              target: result,
            }
          : {
              kind: kS.MovePoints,
              target: result,
              startWorld: {
                x: arg1.x,
                y: arg1.y,
              },
            };
      case _S.SegmentMidpoint:
        return {
          kind: kS.InsertPoint,
          target: result,
          t: 0.5,
          preview: result.model.geometryToWorld().apply(gS(result.from, result.to, 0.5)),
        };
      case _S.ViewBoxEdge:
        return {
          kind: kS.ResizeViewBox,
          target: result,
        };
      default:
        throw Error(`Unhandled hit target: ${result.kind}`);
    }
  }
  onDoubleClick(arg1) {
    if (arg1?.kind === kS.BoxSelect) return (this.state.exit(), a7.Consumed);
    if (arg1?.kind === kS.MovePoints && arg1.target.kind === _S.Anchor)
      return (
        this.state.selection.clear(),
        this.state.selection.addHit(arg1.target),
        (this.state.pendingClickAction = {
          kind: kS.ToggleSmooth,
          target: arg1.target,
        }),
        (this.state.dragTarget = {
          kind: OS.MovePoints,
          startWorld: arg1.startWorld,
          capture: this.state.captureSelectionOrigins(),
        }),
        a7.Consumed
      );
    if (arg1?.kind === kS.MovePoints && arg1.target.kind === _S.Segment) {
      let value = arg1.target.model.contours[arg1.target.contourIndex];
      value != null &&
        (this.state.selection.clear(),
        this.state.selection.addContour(value),
        (this.state.dragTarget = {
          kind: OS.MovePoints,
          startWorld: arg1.startWorld,
          capture: this.state.captureSelectionOrigins(),
        }));
      return a7.Consumed;
    }
    return super.onDoubleClick(arg1);
  }
  onKeyDown(arg1) {
    let modifiers = this.state.manager.input.modifiers;
    return arg1.key.toLowerCase() === `j` && modifiers.platformMod && !modifiers.shift && !modifiers.alt
      ? (arg1.preventDefault(), this.joinSelectedPoints(), a7.Consumed)
      : a7.NotConsumed;
  }
  joinSelectedPoints() {
    let selection = this.state.selection;
    if (selection.anchors.size < 2) return;
    let items = [];
    for (let value of this.state.models) {
      let contours = value.contours,
        items2 = [];
      for (let value4 of contours)
        for (let value5 of value4.anchors) selection.anchors.has(value5) && items2.push(value5);
      if (items2.length < 2) continue;
      let value2 = false,
        value3 = new Set();
      for (let number = 0; number < items2.length; number++)
        for (let value4 = number + 1; value4 < items2.length; value4++) {
          let value5 = items2[number],
            value6 = items2[value4];
          if (value3.has(value5) || value3.has(value6) || xmt(contours, value5, value6)) continue;
          let result = fS(contours, value5),
            result2 = fS(contours, value6);
          if (
            (result != null && sS(value5, result.end),
            result2 != null && sS(value6, result2.end),
            result != null && result2 != null && result.contour === result2.contour)
          )
            result.contour.closed = true;
          else {
            if (result == null) {
              let options = {
                anchors: [
                  {
                    x: value5.x,
                    y: value5.y,
                  },
                ],
                closed: false,
              };
              contours.push(options);
              result = {
                contour: options,
                end: nS.Out,
              };
            }
            if (result2 == null) {
              let options = {
                anchors: [
                  {
                    x: value6.x,
                    y: value6.y,
                  },
                ],
                closed: false,
              };
              contours.push(options);
              result2 = {
                contour: options,
                end: nS.In,
              };
            }
            Tmt(contours, result.contour, result.end, result2.contour, result2.end, false);
          }
          value2 = true;
          value3.add(value5);
          value3.add(value6);
        }
      value2 && items.push(value);
    }
    items.length > 0 && (selection.segments.clear(), this.state.resetHover(), this.state.commit(items));
  }
  hitViewBoxHandle(arg1) {
    let zoom = this.state.manager.camera.zoom;
    for (let value of this.state.models) {
      if (!value.hasExplicitViewBox) continue;
      let viewBox = value.viewBox,
        result = value.viewBoxScale(),
        result2 = value.geometryToWorld().applyInverse(arg1),
        value2 = 8 / (result.x * zoom),
        value3 = 8 / (result.y * zoom),
        value4 = result2.x >= viewBox.minX - value2 && result2.x <= viewBox.maxX + value2,
        value5 = result2.y >= viewBox.minY - value3 && result2.y <= viewBox.maxY + value3,
        number = 0;
      if (value5) {
        let result3 = Math.abs(result2.x - viewBox.minX),
          result4 = Math.abs(result2.x - viewBox.maxX);
        result3 <= value2 && result3 <= result4 ? (number = -1) : result4 <= value2 && (number = 1);
      }
      let number2 = 0;
      if (value4) {
        let result3 = Math.abs(result2.y - viewBox.minY),
          result4 = Math.abs(result2.y - viewBox.maxY);
        result3 <= value3 && result3 <= result4 ? (number2 = -1) : result4 <= value3 && (number2 = 1);
      }
      if (number !== 0 || number2 !== 0)
        return {
          kind: _S.ViewBoxEdge,
          model: value,
          dirX: number,
          dirY: number2,
        };
    }
  }
  render(arg1, arg2, arg3, arg4) {
    {
      let value,
        number = 8;
      if (
        (arg4?.kind === kS.MovePoints && arg4.target.kind === _S.Segment && (value = arg4.target),
        arg4?.kind === kS.InsertPoint &&
          arg4.target.kind === _S.SegmentMidpoint &&
          ((value = arg4.target), (number = 11)),
        value != null && !Dx(value.from, value.to))
      ) {
        let result2 = value.model.geometryToWorld().apply(gS(value.from, value.to, 0.5)),
          value2 = number / 2 / arg2;
        arg3.setStyle(q.PaintStyle.Fill);
        arg3.setColor(Gb.WHITE);
        arg1.drawCircle(result2.x, result2.y, value2, arg3);
        arg3.setStyle(q.PaintStyle.Stroke);
        arg3.setStrokeWidth(1 / arg2);
        arg3.setColor(Gb.LIGHT_BLUE);
        arg1.drawCircle(result2.x, result2.y, value2, arg3);
      }
    }
    let result = this.state.selectionBoundsWorld();
    result != null &&
      (arg3.setStyle(q.PaintStyle.Stroke),
      arg3.setColor(Gb.LIGHT_BLUE),
      arg3.setStrokeWidth(1 / arg2),
      arg1.drawRect4f(result.minX, result.minY, result.maxX, result.maxY, arg3));
    let dragTarget = this.state.dragTarget;
    this.state.didDrag &&
      dragTarget?.kind === OS.BoxSelect &&
      srt(arg1, arg2, dragTarget.startPoint, dragTarget.endPoint);
  }
};
var Sht = class extends yht {
  constructor(...value) {
    super(...value);
    this.defaultCursor = TS;
    this.appending = void 0;
  }
  placementTarget(arg1, arg2, arg3) {
    if (arg3 != null) {
      let result = GBe(
        arg3,
        {
          x: arg1.x,
          y: arg1.y,
        },
        Math.PI / 4,
      );
      if (arg2) {
        let result2 = this.state.snapAlongRay(arg3, result, this.state.snapCandidates());
        if (result2 != null) return result2;
      }
      this.state.manager.roundToPixelGridAlongRay(arg3, result, jS);
      return result;
    }
    if (arg2) {
      let result = this.state.snapPoints(
        [
          {
            x: arg1.x,
            y: arg1.y,
          },
        ],
        this.state.snapCandidates(),
      );
      return {
        x: arg1.x + result.x,
        y: arg1.y + result.y,
      };
    }
    let options = {
      x: arg1.x,
      y: arg1.y,
    };
    this.state.manager.roundToPixelGrid(options, jS);
    return options;
  }
  resolveAction(arg1) {
    let modifiers = this.state.manager.input.modifiers;
    if (this.appending != null) {
      let result2 = this.state.hitHandle(arg1);
      if (result2 != null)
        return {
          kind: kS.DragAppendingHandle,
          target: result2,
        };
      let appending = this.appending,
        result3 = appending.model.geometryToWorld(),
        result4 = this.extendingAnchor();
      if (result4 == null) return;
      let result5 = this.placementTarget(
          arg1,
          this.state.manager.snapManager.shouldSnap(),
          modifiers.shift ? result3.apply(result4) : void 0,
        ),
        result6 = this.state.hitAnchor(result5);
      if (result6 != null && result6.model === appending.model) {
        if (result6.anchor === result4)
          return {
            kind: kS.Blocked,
            target: result6,
          };
        if (result6.anchor === this.closingAnchor())
          return {
            kind: kS.CloseContour,
            target: result6,
            side: iS(appending.end),
            preview: result5,
          };
        let result7 = fS(appending.model.contours, result6.anchor);
        if (result7 != null && result7.contour !== appending.contour)
          return {
            kind: kS.JoinContour,
            target: result6,
            contour: result7.contour,
            end: result7.end,
            preview: result5,
          };
      }
      return {
        kind: kS.PlacePoint,
        target: result6 != null && result6.model === appending.model ? result6 : void 0,
        geometryPoint: result3.applyInverse(result5),
        preview: result5,
      };
    }
    let value =
      this.state.hitAnchor(arg1) ?? this.state.hitHandle(arg1) ?? this.state.hitSegment([arg1]);
    if (value != null)
      switch (value.kind) {
        case _S.Handle:
          return {
            kind: kS.DragHandle,
            target: value,
          };
        case _S.Anchor: {
          if (modifiers.platformMod)
            return {
              kind: kS.PullHandles,
              target: value,
            };
          if (modifiers.alt)
            return {
              kind: kS.MovePoints,
              target: value,
              startWorld: value.model.geometryToWorld().apply(value.anchor),
            };
          let result2 = fS(value.model.contours, value.anchor);
          return result2 == null
            ? {
                kind: kS.StartContour,
                target: value,
                model: value.model,
                geometryPoint: {
                  x: value.anchor.x,
                  y: value.anchor.y,
                },
                preview: value.model.geometryToWorld().apply(value.anchor),
              }
            : {
                kind: kS.ResumeEndpoint,
                target: value,
                contour: result2.contour,
                end: result2.end,
              };
        }
        case _S.Segment: {
          if (modifiers.platformMod)
            return {
              kind: kS.BendSegment,
              target: value,
            };
          let result2 = value.model.geometryToWorld(),
            result3 = this.state.segmentPlacementTarget(value, this.state.snapCandidates(), true),
            value2 = result3.midpoint == null ? void 0 : result2.apply(result3.midpoint);
          return modifiers.alt
            ? {
                kind: kS.InsertPoint,
                target: value,
                t: result3.t,
                preview: result2.apply(result3.geometryPoint),
                midpoint: value2,
              }
            : {
                kind: kS.StartContour,
                target: value,
                model: value.model,
                geometryPoint: result3.geometryPoint,
                preview: result2.apply(result3.geometryPoint),
                midpoint: value2,
              };
        }
        default:
          throw Error(`Unhandled hit target: ${value.kind}`);
      }
    let result = this.placementTarget(arg1, this.state.manager.snapManager.shouldSnap()),
      primaryModel = this.state.primaryModel;
    return {
      kind: kS.StartContour,
      model: primaryModel,
      geometryPoint: primaryModel.geometryToWorld().applyInverse(result),
      preview: result,
    };
  }
  onUndo() {
    return this.appending != null && !pS(this.appending.contour)
      ? (this.state.exitIfEmpty(), a7.Consumed)
      : a7.NotConsumed;
  }
  onKeyDown(arg1) {
    if (this.appending != null) {
      if (arg1.key === `Escape`) return (this.state.exitIfEmpty(), a7.Consumed);
      if (arg1.key === `Enter`) return (this.state.exit(), a7.Consumed);
    }
    return a7.NotConsumed;
  }
  render(arg1, arg2, arg3, arg4) {
    if (this.state.dragTarget == null && arg4 != null)
      switch (arg4.kind) {
        case kS.PlacePoint:
        case kS.CloseContour:
        case kS.JoinContour: {
          let appending = this.appending,
            result = this.extendingAnchor();
          if (appending == null || result == null) break;
          let result2 = appending.model.geometryToWorld(),
            result3 = result2.apply(result),
            result4 = aS(result, appending.end),
            pathBuilder = new q.PathBuilder();
          if ((pathBuilder.moveTo(result3.x, result3.y), result4 != null)) {
            let result6 = result2.apply(result4);
            pathBuilder.cubicTo(
              result6.x,
              result6.y,
              arg4.preview.x,
              arg4.preview.y,
              arg4.preview.x,
              arg4.preview.y,
            );
          } else pathBuilder.lineTo(arg4.preview.x, arg4.preview.y);
          let result5 = pathBuilder.detachAndDelete();
          result5.setIsVolatile(true);
          arg3.setStyle(q.PaintStyle.Stroke);
          arg3.setColor(Gb.LIGHT_BLUE);
          arg3.setStrokeWidth(1 / arg2);
          arg1.drawPath(result5, arg3);
          result5.delete();
          arg4.kind === kS.PlacePoint &&
            arg4.target == null &&
            NS(arg1, arg4.preview.x, arg4.preview.y, arg2);
          break;
        }
        case kS.InsertPoint:
          (arg4.midpoint != null && NS(arg1, arg4.midpoint.x, arg4.midpoint.y, arg2),
            NS(arg1, arg4.preview.x, arg4.preview.y, arg2));
          break;
        case kS.StartContour:
          if (arg4.target?.kind === _S.Anchor) break;
          (arg4.midpoint != null && NS(arg1, arg4.midpoint.x, arg4.midpoint.y, arg2),
            NS(arg1, arg4.preview.x, arg4.preview.y, arg2));
      }
  }
  startContour(arg1, arg2) {
    this.state.manager.snapManager.reset();
    let options = {
        x: arg2.x,
        y: arg2.y,
      },
      options2 = {
        anchors: [options],
        closed: false,
      };
    arg1.contours.push(options2);
    this.appending = {
      model: arg1,
      contour: options2,
      end: nS.Out,
    };
    this.state.selection.clear();
    this.state.selection.anchors.add(options);
    this.state.dragTarget = {
      kind: OS.Handle,
      model: arg1,
      anchor: options,
      side: nS.Out,
      mirrored: true,
    };
  }
  extendingAnchor() {
    if (this.appending != null) return dS(this.appending.contour, this.appending.end);
  }
  closingAnchor() {
    if (this.appending != null && pS(this.appending.contour))
      return dS(this.appending.contour, iS(this.appending.end));
  }
  stopAppending() {
    if (this.appending != null) {
      this.appending = void 0;
      this.state.manager.snapManager.reset();
      for (let value of this.state.models)
        for (let value2 = value.contours.length - 1; value2 >= 0; value2--) {
          let value3 = value.contours[value2];
          !value3.closed &&
            !pS(value3) &&
            (this.state.selection.removeAnchors(value3.anchors), value.contours.splice(value2, 1));
        }
      this.state.manager.requestFrame();
    }
  }
  reattachSession(arg1, arg2) {
    let appending = this.appending;
    if (
      appending == null ||
      appending.model !== arg1 ||
      ((this.appending = void 0), !pS(appending.contour))
    )
      return;
    let value = -1,
      number = 0;
    for (let value3 of arg2) pS(value3) && (value3 === appending.contour && (value = number), number++);
    if (value < 0 || number !== arg1.contours.length) return;
    let value2 = arg1.contours[value];
    !value2.closed &&
      pS(value2) &&
      (this.appending = {
        model: arg1,
        contour: value2,
        end: appending.end,
      });
  }
};
var Cht = 9;
var wht = 10;
var Tht = 5;
var Eht = 10;
var Dht = 20;
var Oht = 2;
var kht = 7;
var Aht = 3;
var jS = 0.5;
var jht = 4;
var Mht = 1;
var Nht = 1e-4;
var Pht = 1e-4;
var Fht = 2;
var Iht = 1e-12;
var MS = class value {
  get hover() {
    return this.action?.target;
  }
  constructor(arg1, arg2) {
    this.hidesSelectionOutline = true;
    this.selection = new Bmt();
    this.dragTarget = void 0;
    this.dragStartCanvas = void 0;
    this.didDrag = false;
    this.duplicateOnDrag = false;
    this.pendingClickAction = void 0;
    this.pinnedDisplayAnchors = new Map();
    this.pendingReload = new Set();
    this.stickyEdgeGuide = void 0;
    this.action = void 0;
    this.penTool = new Sht(this);
    this.moveTool = new xht(this);
    this.cutTool = new bht(this);
    this.handleNodePropertyChange = (arg12, arg22) => {
      let result = this.modelForNode(arg12);
      if (result != null) {
        if (arg22 === `fillRule`) this.manager.eventEmitter.emit(`pathEditingChange`);
        else if (!result.writingNode && result.isGeometryProperty(arg22)) {
          if (this.manager.undoManager.isUndoing || this.manager.undoManager.isRedoing) {
            this.pendingReload.add(result);
            return;
          }
          this.exit();
        }
      }
    };
    this.handleUndoChanged = () => {
      if (this.pendingReload.size !== 0) {
        for (let value2 = this.models.length - 1; value2 >= 0; value2--) {
          let value3 = this.models[value2];
          this.pendingReload.has(value3) && this.reloadGeometryFromNode(value3);
        }
        this.pendingReload.clear();
      }
    };
    this.manager = arg1;
    this.models = arg2;
    this.primaryModel = arg2[0];
    this.updateBatch = arg1.scenegraph.createUpdateBatch();
  }
  static startPenPath(arg1, arg2) {
    let result = arg1.scenegraph.beginUpdate();
    if (result == null) return;
    let result2 = Rht(arg1, arg2),
      value2 =
        arg1.selectionManager.findFrameForPosition(result2.x, result2.y, void 0, void 0) ??
        arg1.activePage,
      result3 = value2.worldToLocal(result2.x, result2.y),
      result4 = arg1.scenegraph.createAndInsertNode(
        result,
        void 0,
        `path`,
        lb(`path`, {
          x: result3.x,
          y: result3.y,
          width: 0,
          height: 0,
          pathData: `M0 0`,
          strokeFills: [
            {
              type: T6.Color,
              enabled: true,
              color: `#000000`,
            },
          ],
          strokeWidth: [1, 1, 1, 1],
        }),
        value2,
      ),
      createObject2 = new value(arg1, [new zmt(arg1, result4, [], result)]);
    arg1.stateManager.transitionTo(createObject2);
    createObject2.penTool.startContour(createObject2.primaryModel, {
      x: 0,
      y: 0,
    });
    createObject2.dragStartCanvas = {
      x: arg1.input.mouse.canvas.x,
      y: arg1.input.mouse.canvas.y,
    };
    createObject2.updateCursor();
  }
  static pathModelForNode(arg1, arg2) {
    if (!(arg2 instanceof Bx) || arg2.prototype?.node != null) return;
    let editableContours = arg2.getEditableContours();
    if (editableContours != null && editableContours.length !== 0)
      return new zmt(arg1, arg2, editableContours);
  }
  static enterForNodes(arg1, arg2, arg3) {
    if (arg1.scenegraph.isReadonly) return false;
    let items = [];
    for (let value2 of arg2) {
      let result = value.pathModelForNode(arg1, value2);
      result != null && items.push(result);
    }
    if (items.length === 0) return false;
    let createObject2 = new value(arg1, items);
    arg1.stateManager.transitionTo(createObject2);
    arg1.setActiveTool(arg3?.activeTool ?? `pen_move`);
    createObject2.updateInteraction();
    return true;
  }
  static enterForNode(arg1, arg2) {
    return value.enterForNodes(arg1, [arg2]);
  }
  onEnter() {
    this.manager.resizeHandles.enabled = false;
    this.selectEditedNodes();
    this.manager.scenegraph.on(`nodePropertyChange`, this.handleNodePropertyChange);
    this.manager.undoManager.on(`changed`, this.handleUndoChanged);
  }
  onExit() {
    this.manager.undoManager.off(`changed`, this.handleUndoChanged);
    this.manager.scenegraph.off(`nodePropertyChange`, this.handleNodePropertyChange);
    this.manager.resizeHandles.enabled = true;
    this.manager.unlockCursor();
    this.endDrag();
    for (let value2 of this.models) value2.rollbackCreation();
  }
  selectEditedNodes() {
    let value2 = new Set();
    for (let value3 of this.models) value2.add(value3.node);
    this.manager.selectionManager.setSelection(value2);
  }
  modelForNode(arg1) {
    for (let value2 of this.models) if (value2.node === arg1) return value2;
  }
  modelForAnchor(arg1) {
    for (let value2 of this.models) if (value2.hasAnchor(arg1)) return value2;
  }
  addNodeToEditing(arg1) {
    let result = value.pathModelForNode(this.manager, arg1);
    result != null &&
      (this.models.push(result),
      (this.primaryModel = result),
      this.selectEditedNodes(),
      this.manager.eventEmitter.emit(`pathEditingChange`),
      this.manager.requestFrame());
  }
  removeModel(arg1) {
    let result = this.models.indexOf(arg1);
    if (!(result < 0)) {
      for (let value2 of arg1.contours) this.selection.removeAnchors(value2.anchors);
      this.pinnedDisplayAnchors.delete(arg1);
      this.penTool.appending?.model === arg1 && (this.penTool.appending = void 0);
      this.models.splice(result, 1);
      this.primaryModel === arg1 && this.models.length > 0 && (this.primaryModel = this.models[0]);
      this.resetHover();
    }
  }
  commit(arg1) {
    for (let value2 of arg1) value2.write(this.updateBatch);
    this.updateBatch.end();
  }
  setViewBoxExplicit(arg1) {
    for (let value2 of this.models) value2.setViewBoxExplicit(this.updateBatch, arg1);
    this.updateBatch.end();
    this.manager.eventEmitter.emit(`pathEditingChange`);
  }
  setFillRule(arg1) {
    for (let value2 of this.models) value2.setFillRule(this.updateBatch, arg1);
    this.updateBatch.end();
  }
  reloadGeometryFromNode(arg1) {
    let editableContours = arg1.node.getEditableContours();
    if (editableContours == null) {
      this.removeModel(arg1);
      this.models.length === 0 && this.exit();
      return;
    }
    this.endDrag();
    let contours = arg1.contours;
    arg1.contours = editableContours;
    arg1.viewBox = arg1.computeViewBox();
    this.penTool.reattachSession(arg1, contours);
    this.selection.clear();
    this.updateInteraction();
    this.manager.eventEmitter.emit(`pathEditingChange`);
    this.manager.requestFrame();
  }
  deleteSelectedPoints() {
    if (this.exitIfNotEditable() || this.dragTarget != null) return;
    let value2 = new Set();
    for (let [value3, value4] of this.selection.handles) {
      if (this.selection.anchors.has(value3)) continue;
      let value5 = false;
      if (
        ((value4 & nS.In) !== 0 && value3.in != null && ((value3.in = void 0), (value5 = true)),
        (value4 & nS.Out) !== 0 && value3.out != null && ((value3.out = void 0), (value5 = true)),
        value5)
      ) {
        let result = this.modelForAnchor(value3);
        result != null && value2.add(result);
      }
    }
    if ((this.selection.handles.clear(), this.selection.segments.size > 0)) {
      for (let value3 of this.models) {
        let items2 = [],
          value4 = false;
        for (let value5 of value3.contours)
          Cmt(value5, this.selection.segments, items2) && (value4 = true);
        value4 && ((value3.contours = items2), value2.add(value3));
      }
      this.selection.segments.clear();
      this.resetHover();
    }
    if (this.selection.anchors.size === 0) {
      this.pruneAndCommit(value2);
      return;
    }
    let items = [];
    for (let value3 of this.models) {
      let items2 = [],
        value4 = false;
      for (let value5 of value3.contours) {
        let items3 = [],
          items4 = [],
          value6 = false;
        for (let value7 of value5.anchors)
          this.selection.anchors.has(value7)
            ? ((value4 = true),
              items3.length > 0 ? items4.push(items3[items3.length - 1]) : (value6 = true))
            : (items3.push(value7), (value6 &&= (items4.push(value7), false)));
        let options = {
          anchors: items3,
          closed: value5.closed,
        };
        if (pS(options)) {
          items2.push(options);
          for (let value7 of items4) items.push(value7);
        }
      }
      value4 && ((value3.contours = items2), value2.add(value3));
    }
    this.selection.clear();
    this.resetHover();
    for (let value3 of items) this.selection.anchors.add(value3);
    this.pruneAndCommit(value2);
  }
  pruneAndCommit(arg1) {
    if (this.exitIfEmpty()) return;
    let items = [];
    for (let value2 of this.models) arg1.has(value2) && items.push(value2);
    items.length > 0 && this.commit(items);
  }
  resetHover() {
    this.action = void 0;
    this.manager.snapManager.reset();
  }
  pruneEmpty() {
    this.penTool.stopAppending();
    let items = [];
    for (let value3 of this.models) wmt(value3.contours) || items.push(value3);
    if (items.length === 0) return;
    this.updateBatch.end();
    let value2;
    for (let value3 of items)
      (value3.hasPendingCreation
        ? value3.rollbackCreation()
        : value3.node.destroyed ||
          ((value2 ??= this.manager.scenegraph.beginUpdate()), value2?.deleteNode(value3.node)),
        this.removeModel(value3));
    value2 != null &&
      this.manager.scenegraph.commitBlock(value2, {
        undo: true,
      });
    this.models.length > 0 && this.selectEditedNodes();
  }
  leaveEditing() {
    this.models.length === 0 && this.manager.selectionManager.clearSelection();
    let value2 = this.activePathTool() != null;
    this.manager.stateManager.transitionTo(new FS(this.manager));
    value2 && this.manager.setActiveTool(this.manager.defaultTool);
  }
  exit() {
    this.pruneEmpty();
    this.leaveEditing();
  }
  exitIfEmpty() {
    this.pruneEmpty();
    return this.models.length > 0 ? false : (this.leaveEditing(), true);
  }
  anyModelDestroyed() {
    for (let value2 of this.models) if (value2.node.destroyed) return true;
    return false;
  }
  exitIfNotEditable() {
    if (this.manager.scenegraph.isReadonly) return (this.exit(), true);
    let value2 = false;
    for (let value3 = this.models.length - 1; value3 >= 0; value3--) {
      let value4 = this.models[value3],
        destroyed = value4.node.destroyed;
      if (!destroyed) {
        let result = b3(value4.geometryToWorld());
        destroyed = !Number.isFinite(result) || f3(result, 0, Iht);
      }
      destroyed && (this.removeModel(value4), (value2 = true));
    }
    return this.models.length === 0
      ? (this.exit(), true)
      : (value2 && (this.endDrag(), this.selectEditedNodes(), this.manager.requestFrame()), false);
  }
  handleDisplayAnchors(arg1) {
    let value2 = new Set();
    for (let value3 of arg1.contours) {
      let anchors = value3.anchors;
      for (let number = 0; number < anchors.length; number++) {
        let value4 = anchors[number],
          result2 = this.selection.anchors.has(value4),
          value5 = this.selection.handles.get(value4) ?? 0;
        if (!result2 && value5 === 0) continue;
        value2.add(value4);
        let { previous, next } = Emt(value3, number);
        previous != null && (result2 || (value5 & nS.In) !== 0) && value2.add(previous);
        next != null && (result2 || (value5 & nS.Out) !== 0) && value2.add(next);
      }
    }
    for (let value3 of this.selection.resolveSegments(arg1.contours))
      (value2.add(value3[0]), value2.add(value3[1]));
    let result = this.pinnedDisplayAnchors.get(arg1);
    if (result != null) for (let value3 of result) value2.add(value3);
    return value2;
  }
  pinDisplayAnchors() {
    this.pinnedDisplayAnchors.clear();
    for (let value2 of this.models)
      this.pinnedDisplayAnchors.set(value2, this.handleDisplayAnchors(value2));
  }
  unpinDisplayAnchors() {
    this.pinnedDisplayAnchors.clear();
  }
  hitHandle(arg1) {
    let value2 = 4 / this.manager.camera.zoom,
      value3 = 9.5 / this.manager.camera.zoom,
      options = {
        distanceSq: value3 * value3,
      };
    for (let value4 of this.models)
      value4.hitHandle(arg1, this.handleDisplayAnchors(value4), value2 * value2, options);
    return options.hit;
  }
  selectionBoundsWorld() {
    let size = this.selection.anchors.size,
      items = [1 / 0, -1 / 0],
      items2 = [1 / 0, -1 / 0];
    for (let value2 of this.models) {
      let result = value2.geometryToWorld();
      for (let value3 of value2.contours)
        for (let value4 of value3.anchors) {
          if (!this.selection.anchors.has(value4)) continue;
          let result2 = result.apply(value4);
          items[0] = Math.min(items[0], result2.x);
          items[1] = Math.max(items[1], result2.x);
          items2[0] = Math.min(items2[0], result2.y);
          items2[1] = Math.max(items2[1], result2.y);
        }
      for (let [value3, value4] of this.selection.resolveSegments(value2.contours)) {
        size++;
        let result2 = hS(result, value3, value4);
        items[0] = Math.min(items[0], result2.p0.x, result2.p3.x);
        items[1] = Math.max(items[1], result2.p0.x, result2.p3.x);
        items2[0] = Math.min(items2[0], result2.p0.y, result2.p3.y);
        items2[1] = Math.max(items2[1], result2.p0.y, result2.p3.y);
        Dx(value3, value4) &&
          (E3(result2.p0.x, result2.p1.x, result2.p2.x, result2.p3.x, items),
          E3(result2.p0.y, result2.p1.y, result2.p2.y, result2.p3.y, items2));
      }
    }
    if (!(size < 2 || items[0] > items[1])) return new Q4(items[0], items2[0], items[1], items2[1]);
  }
  captureSelectionOrigins() {
    let items = [],
      value2 = new Set();
    for (let value3 of this.models) {
      let result = this.selection.anchorsToMove(value3.contours);
      if (result.length === 0) continue;
      let items2 = [];
      for (let value4 of result) (items2.push(uS(value4)), value2.add(value4));
      items.push({
        model: value3,
        movedAnchors: result,
        movedOrigins: items2,
      });
    }
    return {
      entries: items,
      movedSet: value2,
    };
  }
  pointSnapOffset(arg1, arg2) {
    let value2 = 8 / this.manager.camera.zoom,
      value3,
      value4 = value2 * value2;
    for (let value5 of arg1)
      for (let value6 of arg2) {
        let value7 = value6[0] - value5.x,
          value8 = value6[1] - value5.y,
          value9 = value7 * value7 + value8 * value8;
        value9 <= value4 &&
          ((value4 = value9),
          (value3 = {
            x: value7,
            y: value8,
          }));
      }
    return value3;
  }
  snapToCandidates(arg1, arg2, arg3) {
    let items = [];
    for (let value2 of arg1) items.push([value2.x, value2.y]);
    let result = this.manager.snapManager.snapPointsToCandidates(items, arg2, arg3);
    return {
      x: result[0],
      y: result[1],
    };
  }
  snapAlongRay(arg1, arg2, arg3) {
    let result = this.manager.snapManager.snapPointAlongRay(
      [arg1.x, arg1.y],
      [arg2.x, arg2.y],
      arg3,
      8 / this.manager.camera.zoom,
    );
    if (result != null)
      return {
        x: result[0],
        y: result[1],
      };
  }
  snapPoints(arg1, arg2, arg3) {
    let result = this.pointSnapOffset(arg1, arg2);
    if (result != null) return ((this.stickyEdgeGuide = void 0), result);
    let result2 = this.hitSegment(arg1, arg3, kht);
    if (result2 != null) {
      let value2 = arg1[result2.pointIndex],
        result5 = this.segmentPlacementTarget(result2, arg2, true);
      return n3(result2.model.geometryToWorld().apply(result5.geometryPoint), value2);
    }
    this.stickyEdgeGuide = void 0;
    let result3 = this.gridPullOffset(arg1),
      result4 = this.snapToCandidates(arg1, arg2);
    result3.x += result4.x;
    result3.y += result4.y;
    return result3;
  }
  gridPullOffset(arg1) {
    let options = {
      x: 0,
      y: 0,
    };
    if (!this.manager.config.data.roundToPixels || arg1.length === 0) return options;
    let value2 = 1 / 0,
      value3 = 1 / 0;
    for (let value4 of arg1) {
      let value5 = S3(value4.x, jS) - value4.x;
      Math.abs(value5) < Math.abs(value2) && (value2 = value5);
      let value6 = S3(value4.y, jS) - value4.y;
      Math.abs(value6) < Math.abs(value3) && (value3 = value6);
    }
    for (let value4 of arg1) ((value4.x += value2), (value4.y += value3));
    options.x = value2;
    options.y = value3;
    return options;
  }
  translationSnapOffset(arg1, arg2, arg3) {
    return this.manager.snapManager.shouldSnap()
      ? this.snapPoints(arg1, this.snapCandidates(arg2), arg3)
      : this.gridPullOffset(arg1);
  }
  edgeGuideIntersection(arg1, arg2, arg3) {
    let value2 = kht / this.manager.camera.zoom,
      value3 = Aht / this.manager.camera.zoom,
      result = Dx(arg1.from, arg1.to),
      result2 = hS(arg1.model.geometryToWorld(), arg1.from, arg1.to),
      value4,
      number = 0,
      value5 = value2 * value2,
      value6,
      value7,
      value8,
      number2 = 0,
      value9 = value2 * value2,
      value10 = new Set(),
      value11 = new Set();
    for (let value12 of arg3)
      for (let number3 = 0; number3 < 2; number3++) {
        let value13 = value12[number3],
          value14 = number3 === 0 ? arg2.x : arg2.y;
        if (Math.abs(value14 - value13) > value2) continue;
        let value15 = number3 === 0 ? value10 : value11;
        if (!value15.has(value13)) {
          value15.add(value13);
          for (let value16 of Lht(result2, result, number3 === 0, value13)) {
            let value17 = value16.x - arg2.x,
              value18 = value16.y - arg2.y,
              value19 = value17 * value17 + value18 * value18;
            value19 < value5 &&
              ((value5 = value19),
              (value4 = {
                x: value16.x,
                y: value16.y,
              }),
              (number = value16.t),
              (value6 = number3),
              (value7 = value13));
            this.stickyEdgeGuide != null &&
              this.stickyEdgeGuide.axis === number3 &&
              this.stickyEdgeGuide.value === value13 &&
              value19 < value9 &&
              ((value9 = value19),
              (value8 = {
                x: value16.x,
                y: value16.y,
              }),
              (number2 = value16.t));
          }
        }
      }
    if (value8 != null) {
      let value12 = Math.sqrt(value5) + value3;
      if (value9 <= value12 * value12)
        return {
          t: number2,
          point: value8,
        };
    }
    if (
      ((this.stickyEdgeGuide =
        value6 != null && value7 != null
          ? {
              value: value7,
              axis: value6,
            }
          : void 0),
      value4 != null)
    )
      return {
        t: number,
        point: value4,
      };
  }
  pointInsideSelectionBounds(arg1, arg2) {
    let value2 = Eht / this.manager.camera.zoom,
      value3 = arg1.width <= value2 * 2 ? value2 : 0,
      value4 = arg1.height <= value2 * 2 ? value2 : 0;
    return (
      arg2.x >= arg1.minX - value3 &&
      arg2.x <= arg1.maxX + value3 &&
      arg2.y >= arg1.minY - value4 &&
      arg2.y <= arg1.maxY + value4
    );
  }
  nearestBoxCorner(arg1, arg2, arg3) {
    let value2 = arg3 * arg3,
      value3;
    for (let number = 0; number < 2; number++)
      for (let number2 = 0; number2 < 2; number2++) {
        let value4 = arg2.x - (number2 === 0 ? arg1.minX : arg1.maxX),
          value5 = arg2.y - (number === 0 ? arg1.minY : arg1.maxY),
          value6 = value4 * value4 + value5 * value5;
        value6 <= value2 &&
          ((value2 = value6),
          (value3 = {
            dirX: number2 === 0 ? -1 : 1,
            dirY: number === 0 ? -1 : 1,
          }));
      }
    return value3;
  }
  hitFlatSelectionHandle(arg1, arg2, arg3, arg4, arg5) {
    let value2 = arg5 ? arg1.minX : arg1.minY,
      value3 = arg5 ? arg1.maxX : arg1.maxY,
      value4 = arg5 ? arg2.x : arg2.y,
      value5 = arg5 ? arg2.y : arg2.x,
      value6 = arg5 ? arg1.centerY : arg1.centerX,
      result = Math.abs(value4 - value2),
      result2 = Math.abs(value4 - value3);
    if (Math.min(result, result2) > arg4) return;
    let value7 = result <= result2 ? -1 : 1,
      result3 = Math.abs(value5 - value6);
    if (result3 <= arg3)
      return arg5
        ? {
            dirX: value7,
            dirY: 0,
            rotate: false,
          }
        : {
            dirX: 0,
            dirY: value7,
            rotate: false,
          };
    if (result3 <= arg4) {
      let value8 = value5 <= value6 ? -1 : 1;
      return arg5
        ? {
            dirX: value7,
            dirY: value8,
            rotate: true,
          }
        : {
            dirX: value8,
            dirY: value7,
            rotate: true,
          };
    }
  }
  hitSelectionBoxHandle(arg1, arg2) {
    let zoom = this.manager.camera.zoom,
      value2 = Tht / zoom,
      value3 = Eht / zoom,
      value4 = Dht / zoom,
      value5 = Oht / zoom,
      value6 = arg1.width <= value5,
      value7 = arg1.height <= value5;
    if (value6 !== value7)
      return this.hitFlatSelectionHandle(arg1, arg2, Math.max(value2, value3), value4, value7);
    let result = this.nearestBoxCorner(arg1, arg2, value3);
    if (result != null)
      return {
        ...result,
        rotate: false,
      };
    let value8 = arg2.x >= arg1.minX - value2 && arg2.x <= arg1.maxX + value2;
    if (arg2.y >= arg1.minY - value2 && arg2.y <= arg1.maxY + value2) {
      let result2 = Math.abs(arg2.x - arg1.minX),
        result3 = Math.abs(arg2.x - arg1.maxX);
      if (result2 <= value2 || result3 <= value2)
        return {
          dirX: result2 <= result3 ? -1 : 1,
          dirY: 0,
          rotate: false,
        };
    }
    if (value8) {
      let result2 = Math.abs(arg2.y - arg1.minY),
        result3 = Math.abs(arg2.y - arg1.maxY);
      if (result2 <= value2 || result3 <= value2)
        return {
          dirX: 0,
          dirY: result2 <= result3 ? -1 : 1,
          rotate: false,
        };
    }
    if (!arg1.containsPoint(arg2.x, arg2.y)) {
      let result2 = this.nearestBoxCorner(arg1, arg2, value4);
      if (result2 != null)
        return {
          ...result2,
          rotate: true,
        };
    }
  }
  anchorSnapCandidates(arg1) {
    let items = [];
    for (let value2 of this.models) value2.appendAnchorCandidates(items, arg1);
    return items;
  }
  snapCandidates(arg1) {
    let result = this.anchorSnapCandidates(arg1);
    for (let value2 of this.models) value2.appendViewBoxCandidates(result);
    return result;
  }
  anchorHitRadius() {
    return 9 / this.manager.camera.zoom;
  }
  hitAnchor(arg1) {
    let result = this.anchorHitRadius(),
      options = {
        distanceSq: result * result,
      };
    for (let value2 of this.models) value2.hitAnchor(arg1, options);
    return options.hit;
  }
  hitSelectionBox(arg1) {
    let result = this.selectionBoundsWorld();
    if (result == null) return;
    let result2 = this.hitSelectionBoxHandle(result, arg1);
    if (result2 != null)
      return {
        kind: _S.SelectionBoxHandle,
        bounds: result,
        dirX: result2.dirX,
        dirY: result2.dirY,
        rotate: result2.rotate,
      };
    if (this.pointInsideSelectionBounds(result, arg1))
      return {
        kind: _S.SelectionBoxInterior,
      };
  }
  hitSelectable(arg1) {
    return this.hitHandle(arg1) ?? this.hitAnchor(arg1) ?? this.hitSegment([arg1]);
  }
  hitSegment(arg1, arg2, value2 = wht) {
    let value3 = value2 / this.manager.camera.zoom,
      options = {
        distanceSq: value3 * value3,
      },
      options2 = {
        p0: {
          x: 0,
          y: 0,
        },
        p1: {
          x: 0,
          y: 0,
        },
        p2: {
          x: 0,
          y: 0,
        },
        p3: {
          x: 0,
          y: 0,
        },
      };
    for (let value4 of this.models) value4.hitSegment(arg1, arg2, options2, options);
    return options.hit;
  }
  segmentPlacementTarget(arg1, arg2, arg3) {
    let result = arg1.model.geometryToWorld(),
      result2 = result.apply(arg1.geometryPoint),
      zoom = this.manager.camera.zoom,
      result3 = Dx(arg1.from, arg1.to),
      value2 = Fht / zoom,
      value3 = value2 * value2,
      result4 = hS(result, arg1.from, arg1.to),
      value4 = result3 ? void 0 : gS(arg1.from, arg1.to, 0.5);
    if (this.manager.snapManager.shouldSnap()) {
      let value5 = 8 / zoom,
        value6,
        value7,
        value8 = value5 * value5,
        value9;
      if (value4 != null) {
        let result6 = result.apply(value4),
          result7 = e3(result2, result6);
        result7 <= value8 &&
          e3(result6, result4.p0) > value3 &&
          e3(result6, result4.p3) > value3 &&
          ((value6 = 0.5), (value7 = value4), (value8 = result7));
      }
      let result5 = this.edgeGuideIntersection(arg1, result2, arg2);
      if (
        (result5 != null &&
          e3(result5.point, result2) < value8 &&
          e3(result5.point, result4.p0) > value3 &&
          e3(result5.point, result4.p3) > value3 &&
          ((value6 = result5.t),
          (value7 = result.applyInverse(result5.point)),
          (value9 = result5.point)),
        value6 != null && value7 != null)
      )
        return (
          arg3 && value9 != null && this.snapToCandidates([value9], arg2),
          {
            t: value6,
            geometryPoint: value7,
            midpoint: value4,
          }
        );
    }
    if (this.manager.config.data.roundToPixels) {
      let value5 = jht / zoom,
        value6,
        value7,
        value8 = value5 * value5;
      for (let number = 0; number < 2; number++) {
        let value9 = number === 0,
          result5 = S3(value9 ? result2.x : result2.y, Mht);
        for (let value10 of Lht(result4, result3, value9, result5)) {
          if (value9) {
            let result7 = S3(value10.y, Mht);
            f3(result7, value10.y, Nht) && (value10.y = result7);
          } else {
            let result7 = S3(value10.x, Mht);
            f3(result7, value10.x, Nht) && (value10.x = result7);
          }
          let result6 = e3(value10, result2);
          result6 < value8 &&
            e3(value10, result4.p0) > value3 &&
            e3(value10, result4.p3) > value3 &&
            ((value8 = result6), (value6 = value10.t), (value7 = value10));
        }
      }
      if (value6 != null && value7 != null)
        return {
          t: value6,
          geometryPoint: result.applyInverse(value7),
          midpoint: value4,
        };
    }
    return {
      t: arg1.t,
      geometryPoint: arg1.geometryPoint,
      midpoint: value4,
    };
  }
  splitSegmentAt(arg1, arg2) {
    let result = Rmt(arg1.from, arg1.to, d3(Pht, arg2, 0.9999)),
      value2 = arg1.segmentIndex + 1;
    arg1.model.contours[arg1.contourIndex].anchors.splice(value2, 0, result);
    return {
      kind: _S.Anchor,
      model: arg1.model,
      anchor: result,
      contourIndex: arg1.contourIndex,
      index: value2,
    };
  }
  activePathTool() {
    switch (this.manager.activeTool) {
      case `pen`:
        return this.penTool;
      case `pen_move`:
        return this.moveTool;
      case `pen_cut`:
        return this.cutTool;
      default:
        return;
    }
  }
  onPointerDown(arg1, arg2) {
    if (arg1.button !== 0 || this.exitIfNotEditable()) return;
    let input = this.manager.input,
      worldMouse = input.worldMouse;
    this.didDrag = false;
    this.dragStartCanvas = {
      x: input.mouse.canvas.x,
      y: input.mouse.canvas.y,
    };
    this.duplicateOnDrag = input.modifiers.alt && this.manager.activeTool === `pen_move`;
    this.resetHover();
    let result = this.activePathTool();
    if (result != null) {
      let result2 = result.resolveAction(worldMouse);
      if (arg2 === o7.Double && result.onDoubleClick(result2) === a7.Consumed) return;
      result2 != null && AS(this, worldMouse, result2);
    }
    this.updateCursor();
  }
  onPointerMove(arg1) {
    if (this.exitIfNotEditable()) return;
    let input = this.manager.input;
    if (this.dragTarget != null && !this.didDrag && this.dragStartCanvas != null) {
      if (e3(input.mouse.canvas, this.dragStartCanvas) < 9) return;
      this.didDrag = true;
      this.duplicateOnDrag && this.dragTarget.kind === OS.MovePoints && sht(this, this.dragTarget);
    }
    this.updateInteraction();
  }
  updateInteraction() {
    if (this.dragTarget != null) {
      this.didDrag &&
        (cht(this, this.dragTarget, this.manager.input.worldMouse), this.manager.requestFrame());
      return;
    }
    this.resetHover();
    let result = this.activePathTool();
    this.models.length === 0 ||
      this.anyModelDestroyed() ||
      result == null ||
      ((this.action = result.resolveAction(this.manager.input.worldMouse)),
      this.updateCursor(),
      this.manager.requestFrame());
  }
  updateCursor() {
    if (this.manager.stateManager.state !== this) return;
    let dragTarget = this.dragTarget;
    if (dragTarget == null) {
      this.manager.unlockCursor();
      let result = this.activePathTool(),
        text = `default`;
      result != null && (text = this.action == null ? result.defaultCursor : mht(this, this.action));
      this.manager.setCursor(text);
    } else
      this.didDrag ? this.manager.lockCursor(fht(this, dragTarget)) : this.manager.lockCurrentCursor();
  }
  handleBadgeCursor() {
    let modifiers = this.manager.input.modifiers;
    return modifiers.platformMod ? ES : modifiers.alt ? $mt : CS;
  }
  viewBoxResizeCursor(arg1, arg2, arg3) {
    return y5(`resize`, arg1.a * arg2 + arg1.c * arg3, arg1.b * arg2 + arg1.d * arg3, 0);
  }
  onPointerUp(arg1) {
    this.dragTarget != null && (dht(this, this.dragTarget), this.endDrag());
    this.updateInteraction();
  }
  onWindowBlur() {
    this.endDrag();
    this.updateCursor();
  }
  contextMenuItems(arg1) {
    if (this.exitIfNotEditable()) return;
    if (arg1 != null && this.dragTarget == null && this.penTool.appending == null) {
      let result = this.hitSelectable(arg1);
      result == null && this.manager.activeTool === `pen_move` && (result = this.hitSelectionBox(arg1));
      result == null
        ? this.selection.hasAny() && (this.selection.clear(), this.manager.requestFrame())
        : result.kind !== _S.SelectionBoxHandle &&
          result.kind !== _S.SelectionBoxInterior &&
          !this.selection.isHitSelected(result) &&
          (this.selection.clear(), this.selection.addHit(result), this.manager.requestFrame());
    }
    let items = [];
    ght(this) != null &&
      (items.push({
        kind: `action`,
        id: `cut`,
        label: mC.cut,
        shortcut: [`Mod`, `X`],
        run: () => void this.manager.selectionManager.cutToClipboard(),
      }),
      items.push({
        kind: `action`,
        id: `copy`,
        label: mC.copy,
        shortcut: [`Mod`, `C`],
        run: () => void this.manager.selectionManager.copyToClipboard(),
      }));
    items.push({
      kind: `action`,
      id: `paste`,
      label: mC.paste,
      shortcut: [`Mod`, `V`],
      run: () =>
        void this.manager.selectionManager.pasteFromClipboard({
          kind: tS.Auto,
        }),
    });
    this.selection.hasAny() &&
      (items.push({
        kind: `separator`,
        id: `delete-separator`,
      }),
      items.push({
        kind: `action`,
        id: `delete`,
        label: mC.delete,
        shortcut: [`Backspace`],
        destructive: true,
        run: () => this.deleteSelectedPoints(),
      }));
    return items;
  }
  onCopy(arg1) {
    return _ht(this, arg1);
  }
  onCut(arg1) {
    this.onCopy(arg1) === a7.Consumed && this.deleteSelectedPoints();
    return a7.Consumed;
  }
  onPaste(arg1) {
    return vht(this, arg1);
  }
  onKeyDown(arg1) {
    if (this.exitIfNotEditable()) return a7.NotConsumed;
    let result = arg1.key.toLowerCase(),
      modifiers = this.manager.input.modifiers;
    if (arg1.key === `Shift` || arg1.key === `Meta` || arg1.key === `Alt` || arg1.key === `Control`)
      return (this.updateInteraction(), a7.NotConsumed);
    if (this.dragTarget != null)
      return arg1.key === `Escape`
        ? (this.endDrag(), this.updateInteraction(), a7.Consumed)
        : result === `z` && modifiers.platformMod
          ? a7.NotConsumed
          : a7.Consumed;
    if (this.activePathTool()?.onKeyDown(arg1) === a7.Consumed) return a7.Consumed;
    if (arg1.key === `Escape`)
      return (
        this.selection.hasAny()
          ? (this.selection.clear(), this.manager.requestFrame())
          : this.manager.activeTool === `pen` || this.manager.activeTool === `pen_cut`
            ? this.manager.setActiveTool(`pen_move`)
            : this.exit(),
        a7.Consumed
      );
    if (arg1.key === `Enter`) return (this.exit(), a7.Consumed);
    if (result === `v` && !modifiers.platformMod && !modifiers.alt)
      return (
        this.manager.setActiveTool(`pen_move`, {
          userInitiated: true,
        }),
        a7.Consumed
      );
    if (result === `p` && !modifiers.platformMod && !modifiers.alt)
      return (
        this.manager.setActiveTool(`pen`, {
          userInitiated: true,
        }),
        a7.Consumed
      );
    if (result === `x` && !modifiers.platformMod && !modifiers.alt)
      return (
        this.manager.setActiveTool(`pen_cut`, {
          userInitiated: true,
        }),
        a7.Consumed
      );
    if (result === `a` && modifiers.platformMod && !modifiers.shift && !modifiers.alt) {
      arg1.preventDefault();
      this.selection.clear();
      for (let value2 of this.models) this.selection.addAllAnchors(value2.contours);
      this.manager.requestFrame();
      return a7.Consumed;
    }
    if (result === `d` && modifiers.platformMod && !modifiers.shift && !modifiers.alt) {
      arg1.preventDefault();
      let result2 = oht(this);
      if (result2.length > 0) {
        let items = [];
        for (let value2 of result2) {
          let result3 = x3(value2.model.geometryToWorld(), {
            x: 10,
            y: 10,
          });
          for (let value3 of value2.fragments.contours)
            for (let value4 of value3.anchors) mS(value4, result3.x, result3.y);
          items.push(value2.model);
        }
        this.commit(items);
      }
      return a7.Consumed;
    }
    if (arg1.key === `Backspace` || arg1.key === `Delete`)
      return (this.deleteSelectedPoints(), a7.Consumed);
    if (
      arg1.key === `ArrowLeft` ||
      arg1.key === `ArrowRight` ||
      arg1.key === `ArrowUp` ||
      arg1.key === `ArrowDown`
    ) {
      arg1.preventDefault();
      let value2 = modifiers.shift
          ? this.manager.config.data.bigNudge
          : this.manager.config.data.smallNudge,
        options = {
          x: 0,
          y: 0,
        };
      arg1.key === `ArrowLeft`
        ? (options.x = -value2)
        : arg1.key === `ArrowRight`
          ? (options.x = value2)
          : (options.y = arg1.key === `ArrowUp` ? -value2 : value2);
      let value3 = new Set();
      if (this.selection.hasPoints())
        for (let value4 of this.models) {
          let result2 = this.selection.anchorsToMove(value4.contours);
          if (result2.length === 0) continue;
          let result3 = x3(value4.geometryToWorld(), options);
          for (let value5 of result2) mS(value5, result3.x, result3.y);
          value3.add(value4);
        }
      else
        for (let [value4, value5] of this.selection.handles) {
          let result2 = this.modelForAnchor(value4);
          if (result2 == null) continue;
          let result3 = x3(result2.geometryToWorld(), options),
            value6 = value5 !== (nS.In | nS.Out) && lS(value4);
          for (let value7 of rS) {
            if ((value5 & value7) === 0) continue;
            let result4 = aS(value4, value7);
            result4 != null &&
              ((result4.x += result3.x),
              (result4.y += result3.y),
              value6 && cS(value4, iS(value7), result4),
              value3.add(result2));
          }
        }
      for (let value4 of value3) value4.write(this.updateBatch);
      return a7.Consumed;
    }
    return a7.NotConsumed;
  }
  endDrag() {
    this.dragTarget = void 0;
    this.dragStartCanvas = void 0;
    this.didDrag = false;
    this.duplicateOnDrag = false;
    this.pendingClickAction = void 0;
    this.stickyEdgeGuide = void 0;
    this.unpinDisplayAnchors();
    this.manager.snapManager.reset();
    this.updateBatch.end();
  }
  onUndo() {
    this.endDrag();
    this.updateInteraction();
    return this.activePathTool()?.onUndo() ?? a7.NotConsumed;
  }
  onRedo() {
    this.endDrag();
    this.updateInteraction();
    return a7.NotConsumed;
  }
  onKeyUp(arg1) {
    (arg1.key === `ArrowLeft` ||
      arg1.key === `ArrowRight` ||
      arg1.key === `ArrowUp` ||
      arg1.key === `ArrowDown`) &&
      (this.dragTarget ?? this.updateBatch.end());
    (arg1.key === `Shift` || arg1.key === `Meta` || arg1.key === `Alt` || arg1.key === `Control`) &&
      this.updateInteraction();
  }
  onToolChange(arg1, arg2) {
    this.activePathTool() == null
      ? this.exit()
      : (arg2 !== `pen` && this.exitIfEmpty()) ||
        (arg2 === `pen_cut` && this.selection.clear(), this.updateInteraction());
  }
  render(arg1, arg2) {
    if (this.models.length === 0 || this.anyModelDestroyed()) return;
    let zoom = this.manager.camera.zoom;
    this.action?.kind === kS.AddNodeToEditing && arg1.renderNodeOutline(this.action.node, 2 / zoom);
    let hover = this.hover,
      value2;
    if (hover != null)
      switch (hover.kind) {
        case _S.Anchor:
        case _S.Handle:
        case _S.Segment:
          value2 = hover;
          break;
        case _S.SelectionBoxInterior:
          value2 = hover.inner;
          break;
        case _S.SegmentMidpoint:
          value2 = {
            ...hover,
            kind: _S.Segment,
          };
          break;
        case _S.SelectionBoxHandle:
        case _S.ViewBoxEdge:
          break;
        default:
          throw Error(`Unhandled hit target: ${hover.kind}`);
      }
    let paint = new q.Paint();
    paint.setAntiAlias(true);
    for (let value3 of this.models) {
      if (!value3.hasExplicitViewBox) continue;
      let result = value3.geometryToWorld(),
        viewBox = value3.viewBox,
        items = [
          {
            x: viewBox.minX,
            y: viewBox.minY,
          },
          {
            x: viewBox.maxX,
            y: viewBox.minY,
          },
          {
            x: viewBox.maxX,
            y: viewBox.maxY,
          },
          {
            x: viewBox.minX,
            y: viewBox.maxY,
          },
        ],
        pathBuilder = new q.PathBuilder(),
        result2 = result.apply(items[0]);
      pathBuilder.moveTo(result2.x, result2.y);
      for (let number = 1; number < items.length; number++) {
        let result4 = result.apply(items[number]);
        pathBuilder.lineTo(result4.x, result4.y);
      }
      pathBuilder.close();
      let result3 = pathBuilder.detachAndDelete();
      result3.setIsVolatile(true);
      paint.setStyle(q.PaintStyle.Stroke);
      paint.setStrokeWidth(1 / zoom);
      paint.setColor(Gb.GRAY);
      arg2.drawPath(result3, paint);
      result3.delete();
    }
    {
      let pathBuilder = new q.PathBuilder(),
        value3 = new Ox();
      for (let value4 of this.models) {
        let result2 = value4.geometryToWorld();
        for (let value5 of value4.contours) {
          let anchors = value5.anchors;
          if (anchors.length === 0) continue;
          let result3 = result2.apply(anchors[0]);
          for (
            pathBuilder.moveTo(result3.x, result3.y), value3.reset(value5);
            value3.valid;
            value3.next()
          )
            jmt(pathBuilder, result2, value3.from, value3.to);
        }
      }
      let result = pathBuilder.detachAndDelete();
      result.setIsVolatile(true);
      paint.setStyle(q.PaintStyle.Stroke);
      paint.setColor(Gb.GRAY);
      paint.setStrokeWidth(1 / zoom);
      arg2.drawPath(result, paint);
      result.delete();
    }
    {
      let pathBuilder = new q.PathBuilder(),
        value3 = false;
      for (let value4 of this.models) {
        let result2 = value4.geometryToWorld();
        for (let value5 of this.selection.resolveSegments(value4.contours)) {
          value3 = true;
          let value6 = value5[0],
            value7 = value5[1],
            result3 = result2.apply(value6);
          pathBuilder.moveTo(result3.x, result3.y);
          jmt(pathBuilder, result2, value6, value7);
        }
      }
      let result = pathBuilder.detachAndDelete();
      result.setIsVolatile(true);
      value3 &&
        (paint.setStyle(q.PaintStyle.Stroke),
        paint.setColor(Gb.LIGHT_BLUE),
        paint.setStrokeWidth(2.5 / zoom),
        arg2.drawPath(result, paint));
      result.delete();
    }
    if (
      value2?.kind === _S.Segment &&
      (this.manager.activeTool !== `pen` || this.manager.input.modifiers.alt)
    ) {
      let result = value2.model.geometryToWorld(),
        from = value2.from,
        to2 = value2.to,
        pathBuilder = new q.PathBuilder(),
        result2 = result.apply(from);
      pathBuilder.moveTo(result2.x, result2.y);
      jmt(pathBuilder, result, from, to2);
      let result3 = pathBuilder.detachAndDelete();
      result3.setIsVolatile(true);
      paint.setStyle(q.PaintStyle.Stroke);
      paint.setColor(Gb.LIGHT_BLUE);
      this.selection.isHitSelected(value2)
        ? paint.setStrokeWidth(4 / zoom)
        : (paint.setStrokeWidth(2.5 / zoom), paint.setAlphaf(0.4));
      arg2.drawPath(result3, paint);
      result3.delete();
    }
    for (let value3 of this.models) {
      let result = value3.geometryToWorld(),
        options = {
          x: 0,
          y: 0,
        },
        options2 = {
          x: 0,
          y: 0,
        };
      for (let value4 of this.handleDisplayAnchors(value3)) {
        result.apply(value4, options);
        for (let value5 of rS) {
          let result2 = aS(value4, value5),
            value6 = false;
          if (
            this.dragTarget?.kind === OS.ConnectHandle &&
            this.dragTarget.anchor === value4 &&
            this.dragTarget.side !== value5
          ) {
            let result3 = aS(value4, this.dragTarget.side);
            result3 != null && ((result2 = VBe(value4, result3)), (value6 = true));
          }
          if (result2 == null) continue;
          result.apply(result2, options2);
          let value7 =
              (!value6 &&
              value2?.kind === _S.Handle &&
              value2.anchor === value4 &&
              value2.side === value5
                ? 12
                : Cht) /
              2 /
              zoom,
            value8 = value6 ? 0.8 : 1;
          paint.setStyle(q.PaintStyle.Stroke);
          paint.setColor(Gb.LIGHT_BLUE);
          paint.setAlphaf(value8);
          paint.setStrokeWidth(1 / zoom);
          arg2.drawLine(options.x, options.y, options2.x, options2.y, paint);
          let value9 = !value6 && ((this.selection.handles.get(value4) ?? 0) & value5) !== 0,
            value10 = value7 * Math.SQRT1_2;
          arg2.save();
          arg2.rotate(45, options2.x, options2.y);
          paint.setStyle(q.PaintStyle.Fill);
          paint.setColor(value9 ? Gb.LIGHT_BLUE : Gb.WHITE);
          paint.setAlphaf(value6 ? 0.7 : 1);
          arg2.drawRect4f(
            options2.x - value10,
            options2.y - value10,
            options2.x + value10,
            options2.y + value10,
            paint,
          );
          paint.setStyle(q.PaintStyle.Stroke);
          paint.setColor(value9 ? Gb.WHITE : Gb.LIGHT_BLUE);
          paint.setAlphaf(value8);
          arg2.drawRect4f(
            options2.x - value10,
            options2.y - value10,
            options2.x + value10,
            options2.y + value10,
            paint,
          );
          arg2.restore();
        }
      }
    }
    for (let value3 of this.models) {
      let result = value3.geometryToWorld(),
        options = {
          x: 0,
          y: 0,
        };
      for (let value4 of value3.contours)
        for (let value5 of value4.anchors) {
          result.apply(value5, options);
          let value6 =
              (value2?.kind === _S.Anchor && value2.anchor === value5 && this.penTool.appending == null
                ? 11
                : 8) /
              2 /
              zoom,
            result2 = this.selection.anchors.has(value5);
          paint.setStyle(q.PaintStyle.Fill);
          paint.setColor(result2 ? Gb.LIGHT_BLUE : Gb.WHITE);
          arg2.drawCircle(options.x, options.y, value6, paint);
          paint.setStyle(q.PaintStyle.Stroke);
          paint.setStrokeWidth(1 / zoom);
          paint.setColor(result2 ? Gb.WHITE : Gb.LIGHT_BLUE);
          arg2.drawCircle(options.x, options.y, value6, paint);
        }
    }
    this.activePathTool()?.render(arg2, zoom, paint, this.action);
    paint.delete();
  }
};
function Lht(arg1, arg2, arg3, arg4) {
  let value = arg3 ? arg1.p0.x : arg1.p0.y,
    value2 = arg3 ? arg1.p1.x : arg1.p1.y,
    value3 = arg3 ? arg1.p2.x : arg1.p2.y,
    value4 = arg3 ? arg1.p3.x : arg1.p3.y,
    value5 = arg3 ? arg1.p0.y : arg1.p0.x,
    value6 = arg3 ? arg1.p1.y : arg1.p1.x,
    value7 = arg3 ? arg1.p2.y : arg1.p2.x,
    value8 = arg3 ? arg1.p3.y : arg1.p3.x,
    items = [];
  if (arg2) {
    for (let value9 of nVe(value, value2, value3, value4, arg4)) {
      let result = w3(value5, value6, value7, value8, value9);
      items.push({
        t: value9,
        x: arg3 ? arg4 : result,
        y: arg3 ? result : arg4,
      });
    }
    return items;
  }
  if (value4 !== value) {
    let value9 = (arg4 - value) / (value4 - value);
    if (value9 >= 0 && value9 <= 1) {
      let result = h3(value5, value8, value9);
      items.push({
        t: value9,
        x: arg3 ? arg4 : result,
        y: arg3 ? result : arg4,
      });
    }
  }
  return items;
}

function Rht(arg1, arg2) {
  let options = {
    x: arg2.x,
    y: arg2.y,
  };
  arg1.roundToPixelGrid(options, jS);
  return options;
}

function NS(arg1, arg2, arg3, arg4) {
  let value = 4 / arg4,
    paint = new q.Paint();
  paint.setAntiAlias(true);
  paint.setStyle(q.PaintStyle.Fill);
  paint.setColor(Gb.WHITE);
  arg1.drawCircle(arg2, arg3, value, paint);
  paint.setStyle(q.PaintStyle.Stroke);
  paint.setColor(Gb.LIGHT_BLUE);
  paint.setStrokeWidth(1 / arg4);
  arg1.drawCircle(arg2, arg3, value, paint);
  paint.delete();
}

var textToolStateLogger = new Logger(`pencil-editor:text-tool-state`);
var Bht = class {
  constructor(arg1, arg2) {
    this.startPoint = null;
    this.isGuideStarted = false;
    this.frameParent = null;
    this.sceneManager = arg1;
    this.startPoint = arg2 || null;
  }
  onEnter() {
    this.sceneManager.selectionManager.clearSelection();
    this.frameParent = this.startPoint
      ? this.sceneManager.selectionManager.findFrameForPosition(
          this.startPoint.x,
          this.startPoint.y,
          void 0,
          void 0,
        )
      : null;
  }
  onExit() {
    this.sceneManager.guidesGraph.finishDrawingGuide();
    this.sceneManager.nodeManager.setIsDrawing(false);
    this.isGuideStarted = false;
    this.startPoint = null;
    this.frameParent = null;
  }
  onPointerMove(arg1) {
    if (!this.startPoint || !this.sceneManager.input) return;
    let sceneManager = this.sceneManager,
      worldMouse = this.sceneManager.input.worldMouse;
    this.sceneManager.config.data.roundToPixels &&
      ((worldMouse.x = Math.round(worldMouse.x)), (worldMouse.y = Math.round(worldMouse.y)));
    sceneManager.didDrag = true;
    this.isGuideStarted ||=
      (sceneManager.guidesGraph.startDrawingGuide(`text`, this.startPoint.x, this.startPoint.y), true);
    sceneManager.guidesGraph.updateDrawingGuide(worldMouse.x, worldMouse.y, arg1.shiftKey, arg1.altKey);
  }
  onPointerUp() {
    if (!this.startPoint) {
      this.sceneManager.stateManager.transitionTo(new FS(this.sceneManager));
      return;
    }
    if (!this.sceneManager.input) return;
    let sceneManager = this.sceneManager,
      worldMouse = this.sceneManager.input.worldMouse;
    this.sceneManager.config.data.roundToPixels &&
      ((worldMouse.x = Math.round(worldMouse.x)), (worldMouse.y = Math.round(worldMouse.y)));
    sceneManager.guidesGraph.finishDrawingGuide();
    sceneManager.textEditorManager.createAndEditTextNode(worldMouse, this.startPoint, this.frameParent);
    this.frameParent = null;
  }
  onToolChange(arg1) {
    arg1 !== `text` &&
      (textToolStateLogger.debug(`TextToolState: Tool changed away from text, transitioning to Idle.`),
      this.sceneManager.stateManager.transitionTo(new FS(this.sceneManager)));
  }
  onPointerDown() {}
  onKeyUp() {}
  render() {}
};
var toolCursorLogger = new Logger(`pencil-editor:tool-cursor`);
function PS(arg1) {
  switch (arg1) {
    case `rectangle`:
    case `ellipse`:
    case `frame`:
    case `text`:
    case `line`:
    case `polygon`:
    case `icon`:
    case `image`:
    case `sticky_note`:
    case `script`:
    case `comment`:
    case `browser`:
      return Umt;
    case `pen`:
      return TS;
    case `hand`:
      return `grab`;
    case `move`:
    case `pen_move`:
    case `pen_cut`:
    case `scale`:
      return;
    default: {
      let value = arg1;
      toolCursorLogger.error(`Unhandled tool cursor: ${value}`);
      return;
    }
  }
}

var Hht = 4;
var FS = class {
  constructor(arg1) {
    this.dragStartPoint = void 0;
    this.didMovePastThreshold = false;
    this.startBoxSelectOnDrag = false;
    this.nodeUnderCursor = null;
    this.captionUnderCursor = false;
    this.selectionBoundingBoxUnderCursor = false;
    this.browserBodyPress = void 0;
    this.pointerDownNode = null;
    this.didMouseDown = false;
    this.isPointerDown = false;
    this.doubleClicked = false;
    this.selectNodeOnMouseUp = false;
    this.mouseDownNode = void 0;
    this.shaderEditBinding = void 0;
    this.onSelectionChange = () => {
      this.setShaderEditBinding(void 0);
    };
    this.onNodePropertyChange = (arg12, arg2) => {
      let shaderEditBinding = this.shaderEditBinding;
      shaderEditBinding != null &&
        arg2 === shaderEditBinding.property &&
        this.sceneManager.selectionManager.selectedNodes.has(arg12) &&
        !arg12.hasShaderBinding(shaderEditBinding) &&
        this.setShaderEditBinding(void 0);
    };
    this.sceneManager = arg1;
  }
  onEnter() {
    this.sceneManager.didDrag = false;
    this.dragStartPoint = void 0;
    this.didMovePastThreshold = false;
    this.startBoxSelectOnDrag = false;
    this.sceneManager.setCursor(PS(this.sceneManager.activeTool) ?? `default`);
    this.selectionBoundingBoxUnderCursor = false;
    this.didMouseDown = false;
    this.isPointerDown = false;
    this.mouseDownNode = void 0;
    this.browserBodyPress = void 0;
    this.sceneManager.eventEmitter.on(`selectionChange`, this.onSelectionChange);
    this.sceneManager.scenegraph.on(`nodePropertyChange`, this.onNodePropertyChange);
  }
  onExit() {
    this.dragStartPoint = void 0;
    this.didMovePastThreshold = false;
    this.startBoxSelectOnDrag = false;
    this.selectionBoundingBoxUnderCursor = false;
    this.didMouseDown = false;
    this.isPointerDown = false;
    this.mouseDownNode = void 0;
    this.browserBodyPress = void 0;
    this.sceneManager.setHighlight();
    this.sceneManager.eventEmitter.off(`selectionChange`, this.onSelectionChange);
    this.sceneManager.scenegraph.off(`nodePropertyChange`, this.onNodePropertyChange);
  }
  setShaderEditBinding(arg1) {
    this.shaderEditBinding !== arg1 &&
      ((this.shaderEditBinding = arg1), this.sceneManager.eventEmitter.emit(`shaderEditBindingChange`));
  }
  onWindowBlur() {
    this.dragStartPoint = void 0;
    this.didMovePastThreshold = false;
    this.startBoxSelectOnDrag = false;
    this.selectionBoundingBoxUnderCursor = false;
    this.didMouseDown = false;
    this.isPointerDown = false;
    this.mouseDownNode = void 0;
    this.browserBodyPress = void 0;
    this.sceneManager.setHighlight();
  }
  onDoubleClick(arg1) {
    let sceneManager = this.sceneManager;
    if (!sceneManager.input) return;
    this.doubleClicked = true;
    let canvas = sceneManager.input.mouse.canvas,
      worldMouse = sceneManager.input.worldMouse,
      pointerDownNode = this.pointerDownNode;
    if (
      ((pointerDownNode ??= (this.updateIntersection(), this.nodeUnderCursor)),
      !(pointerDownNode == null || pointerDownNode.destroyed))
    ) {
      if (!arg1.shiftKey) {
        // Alt retains the original drill-down and path point editor.
        const vector = !arg1.altKey && !sceneManager.scenegraph.isReadonly && svgTarget(pointerDownNode);
        if (vector) {
          // Finish this canvas press before handing input to the SVG editor.
          this.svgTarget = vector;
          return;
        }
        if (pointerDownNode instanceof TextNode) {
          sceneManager.textEditorManager.startTextEditing(new LXe(pointerDownNode, sceneManager));
          return;
        }
        if (pointerDownNode instanceof qx) {
          sceneManager.textEditorManager.startTextEditing(new Jx(pointerDownNode, sceneManager));
          return;
        }
        if (pointerDownNode instanceof Xx || pointerDownNode instanceof Xw) {
          let value = sceneManager.guidesGraph.frameNamesManager?.handlePointerMove(
              worldMouse.x,
              worldMouse.y,
            ),
            value2 = value?.node === pointerDownNode && value.kind === h1t.Caption;
          if (pointerDownNode instanceof Xw) {
            if (value2 && pointerDownNode.properties.resolved.url)
              sceneManager.textEditorManager.startTextEditing(new TC(pointerDownNode, sceneManager));
            else if (value?.node === pointerDownNode && value.kind === h1t.BrowserToolbar) return;
            else
              r1(pointerDownNode.properties.resolved.url)
                ? sceneManager.stateManager.presentBrowsers([pointerDownNode])
                : this.openBrowser(pointerDownNode, false);
            return;
          }
          if (value2) {
            sceneManager.textEditorManager.startTextEditing(new H1t(pointerDownNode, sceneManager));
            return;
          }
        }
      }
      if (pointerDownNode.type === `group` || pointerDownNode.type === `frame`) {
        let result = sceneManager.selectionManager.findNodeAtPosition(
          canvas.x,
          canvas.y,
          false,
          void 0,
          pointerDownNode,
        );
        if (result) {
          this.nodeUnderCursor = result;
          arg1.shiftKey && sceneManager.selectionManager.deselectNode(pointerDownNode, false);
          sceneManager.selectionManager.selectNode(result, arg1.shiftKey);
          this.selectNodeOnMouseUp = false;
          return;
        }
      }
      arg1.shiftKey ||
        ((pointerDownNode.type === `frame` || pointerDownNode.type === `rectangle`) &&
          rrt.enterForNode(sceneManager, pointerDownNode)) ||
        (pointerDownNode instanceof Bx && MS.enterForNode(sceneManager, pointerDownNode));
    }
  }
  onPointerDown(arg1, arg2) {
    if (arg1.button !== 0 || !this.sceneManager.input) return;
    this.svgTarget = undefined;
    this.doubleClicked = false;
    this.didMouseDown = true;
    this.isPointerDown = true;
    this.selectNodeOnMouseUp = true;
    let sceneManager = this.sceneManager;
    sceneManager.hideCanvasTooltip();
    let canvas = this.sceneManager.input.mouse.canvas,
      worldMouse = this.sceneManager.input.worldMouse;
    sceneManager.didDrag = false;
    this.didMovePastThreshold = false;
    this.startBoxSelectOnDrag = false;
    this.selectionBoundingBoxUnderCursor = false;
    this.mouseDownNode = void 0;
    let activeTool = sceneManager.getActiveTool();
    if (activeTool === `script`) {
      let value =
          sceneManager.selectionManager.findFrameForPosition(
            worldMouse.x,
            worldMouse.y,
            void 0,
            void 0,
          ) ?? sceneManager.activePage,
        result = value.worldToLocal(worldMouse.x, worldMouse.y),
        options = {
          x: result.x - 100,
          y: result.y - 100,
          width: 200,
          height: 200,
          scriptUri: ``,
        },
        result2 = sceneManager.scenegraph.beginUpdate();
      if (!result2) return;
      let result3 = sceneManager.scenegraph.createAndInsertNode(
        result2,
        void 0,
        `script`,
        lb(`script`, options),
        value,
      );
      sceneManager.trackCreatedNodes([result3], `tool`);
      sceneManager.scenegraph.commitBlock(result2, {
        undo: true,
      });
      sceneManager.selectionManager.selectNode(result3);
      sceneManager.setActiveTool(sceneManager.defaultTool);
    } else if (activeTool === `browser`) {
      let value =
          sceneManager.selectionManager.findFrameForPosition(
            worldMouse.x,
            worldMouse.y,
            void 0,
            void 0,
          ) ?? sceneManager.activePage,
        result = value.worldToLocal(worldMouse.x, worldMouse.y),
        value2 = Jw,
        value3 = Yw,
        options = {
          x: result.x - value2 / 2,
          y: result.y - value3 / 2,
          width: value2,
          height: value3,
          url: ``,
        },
        result2 = sceneManager.scenegraph.beginUpdate();
      if (!result2) return;
      let result3 = sceneManager.scenegraph.createAndInsertNode(
        result2,
        void 0,
        `browser`,
        lb(`browser`, options),
        value,
      );
      sceneManager.trackCreatedNodes([result3], `tool`);
      sceneManager.scenegraph.commitBlock(result2, {
        undo: true,
      });
      sceneManager.selectionManager.selectNode(result3);
      sceneManager.setActiveTool(sceneManager.defaultTool);
      this.openBrowser(result3, false);
    } else if (activeTool === `sticky_note`) {
      let value =
          sceneManager.selectionManager.findFrameForPosition(
            worldMouse.x,
            worldMouse.y,
            void 0,
            void 0,
          ) ?? sceneManager.activePage,
        result = value.worldToLocal(worldMouse.x, worldMouse.y),
        options = {
          x: result.x - 125,
          y: result.y - 109.5,
          width: 250,
          height: 219,
        },
        result2 = sceneManager.scenegraph.beginUpdate();
      if (!result2) return;
      let result3 = sceneManager.scenegraph.createAndInsertNode(
        result2,
        void 0,
        `note`,
        lb(`note`, options),
        value,
      );
      sceneManager.trackCreatedNodes([result3], `tool`);
      sceneManager.scenegraph.commitBlock(result2, {
        undo: true,
      });
      sceneManager.setActiveTool(sceneManager.defaultTool);
      sceneManager.textEditorManager.startTextEditing(new Jx(result3, sceneManager));
    } else if (activeTool === `icon`) {
      let value =
          sceneManager.selectionManager.findFrameForPosition(
            worldMouse.x,
            worldMouse.y,
            void 0,
            void 0,
          ) ?? sceneManager.activePage,
        result = value.worldToLocal(worldMouse.x, worldMouse.y),
        result2 = sceneManager.tileRenderer.readPixel(canvas.x, canvas.y),
        value2 = result2 ? lQe(result2[0] / 255, result2[1] / 255, result2[2] / 255) : `#000000`,
        options = {
          x: result.x - 12,
          y: result.y - 12,
          width: 24,
          height: 24,
          iconFontName: `heart`,
          iconFontFamily: `lucide`,
          fills: [
            {
              type: T6.Color,
              enabled: true,
              color: value2,
            },
          ],
        },
        result3 = sceneManager.scenegraph.beginUpdate();
      if (!result3) return;
      let result4 = sceneManager.scenegraph.createAndInsertNode(
        result3,
        SceneGraph.createUniqueID(),
        `icon`,
        lb(`icon`, options),
        value,
      );
      sceneManager.trackCreatedNodes([result4], `tool`);
      sceneManager.scenegraph.commitBlock(result3, {
        undo: true,
      });
      sceneManager.selectionManager.selectNode(result4);
      sceneManager.setActiveTool(sceneManager.defaultTool);
    } else if (activeTool === `text`)
      sceneManager.stateManager.transitionTo(new Bht(sceneManager, worldMouse));
    else if (activeTool === `pen`) MS.startPenPath(sceneManager, worldMouse);
    else if (
      activeTool === `rectangle` ||
      activeTool === `ellipse` ||
      activeTool === `frame` ||
      activeTool === `polygon`
    )
      sceneManager.stateManager.transitionTo(new Int(sceneManager, activeTool, worldMouse));
    else if (Uht(activeTool)) {
      if (
        sceneManager.guidesGraph.frameNamesManager?.handleBrowserActionsPointerDown(
          arg1,
          canvas.x,
          canvas.y,
        )
      ) {
        sceneManager.stateManager.pressTracker.reset();
        this.didMouseDown = false;
        this.isPointerDown = false;
        return;
      }
      switch (arg2) {
        case o7.Double:
          this.onDoubleClick(arg1);
          return;
        case o7.Single:
      }
      switch (
        (this.updateIntersection(),
        this.captionUnderCursor && this.nodeUnderCursor instanceof Xw
          ? r7.None
          : this.sceneManager.resizeHandles.handlePointerDown(arg1, worldMouse.x, worldMouse.y))
      ) {
        case r7.None:
          break;
        case r7.QuickAction:
          (sceneManager.stateManager.pressTracker.reset(),
            (this.didMouseDown = false),
            (this.isPointerDown = false));
          return;
        case r7.Handle:
          ((this.didMouseDown = false), (this.isPointerDown = false));
          return;
      }
      if (
        ((this.pointerDownNode = this.nodeUnderCursor), this.sceneManager.input.modifiers.platformMod)
      ) {
        arg1.shiftKey || sceneManager.selectionManager.clearSelection();
        this.startBoxSelectOnDrag = true;
        this.dragStartPoint = {
          x: worldMouse.x,
          y: worldMouse.y,
        };
        return;
      }
      if (
        ((this.browserBodyPress =
          this.nodeUnderCursor instanceof Xw && !this.captionUnderCursor
            ? this.nodeUnderCursor
            : void 0),
        this.nodeUnderCursor &&
          this.nodeUnderCursor.getViewAtPoint(worldMouse.x, worldMouse.y)?.isInteractive())
      ) {
        this.mouseDownNode = this.nodeUnderCursor;
        this.selectNodeOnMouseUp = false;
        this.dragStartPoint = {
          x: worldMouse.x,
          y: worldMouse.y,
        };
        return;
      }
      if (
        !this.selectionBoundingBoxUnderCursor &&
        this.nodeUnderCursor &&
        !sceneManager.selectionManager.isInTheSelectionTree(this.nodeUnderCursor)
      ) {
        sceneManager.selectionManager.selectNode(this.nodeUnderCursor, arg1.shiftKey);
        this.selectNodeOnMouseUp = false;
        this.dragStartPoint = {
          x: worldMouse.x,
          y: worldMouse.y,
        };
        return;
      }
      !this.selectionBoundingBoxUnderCursor &&
        !this.nodeUnderCursor &&
        (arg1.shiftKey || sceneManager.selectionManager.clearSelection(),
        (this.startBoxSelectOnDrag = true));
      this.dragStartPoint = {
        x: worldMouse.x,
        y: worldMouse.y,
      };
    }
  }
  updateIntersection() {
    if (!this.sceneManager.input) return;
    let sceneManager = this.sceneManager,
      platformMod = this.sceneManager.input.modifiers.platformMod,
      canvas = this.sceneManager.input.mouse.canvas,
      worldMouse = this.sceneManager.input.worldMouse;
    if (
      ((this.selectionBoundingBoxUnderCursor = false),
      (this.captionUnderCursor = false),
      Uht(sceneManager.activeTool))
    ) {
      if (!this.isPointerDown) {
        let value2 = sceneManager.guidesGraph.frameNamesManager?.handleBrowserActionsPointerMove(
          canvas.x,
          canvas.y,
        );
        if (value2) {
          sceneManager.setCursor(value2.cursor);
          this.nodeUnderCursor = null;
          sceneManager.setHighlight(value2.node);
          return;
        }
        let result = sceneManager.resizeHandles.handlePointerMove(worldMouse.x, worldMouse.y);
        if (result) {
          sceneManager.setCursor(result);
          this.nodeUnderCursor = null;
          sceneManager.setHighlight();
          return;
        }
      }
      let value = sceneManager.guidesGraph.frameNamesManager?.handlePointerMove(
        worldMouse.x,
        worldMouse.y,
      );
      if (value) {
        this.nodeUnderCursor = value.node;
        this.captionUnderCursor = true;
        sceneManager.setHighlight(value.node);
        value.kind === h1t.MoveHandle && sceneManager.setCursor(`grab`);
        return;
      }
    }
    let allowedNestedSearch = sceneManager.selectionManager.getAllowedNestedSearch();
    if (
      ((this.nodeUnderCursor = sceneManager.selectionManager.findNodeAtPosition(
        canvas.x,
        canvas.y,
        platformMod,
        allowedNestedSearch,
        null,
        {
          selectBackground: sceneManager.measurementManager.shouldMeasure(),
        },
      )),
      sceneManager.setHighlight(
        Uht(sceneManager.activeTool) ? (this.nodeUnderCursor ?? void 0) : void 0,
      ),
      this.nodeUnderCursor)
    ) {
      let result = this.nodeUnderCursor.handleCursorForView(worldMouse.x, worldMouse.y);
      result && sceneManager.setCursor(result);
    }
    !platformMod &&
      sceneManager.resizeHandles.selectionContainsPoint(worldMouse.x, worldMouse.y) &&
      (this.selectionBoundingBoxUnderCursor = true);
  }
  onPointerMove(arg1) {
    if (!this.sceneManager.input) return;
    let worldMouse = this.sceneManager.input.worldMouse;
    this.updateIntersection();
    let sceneManager = this.sceneManager,
      result = PS(sceneManager.activeTool);
    if (
      (result != null && sceneManager.setCursor(result),
      this.dragStartPoint && this.didMouseDown && !this.didMovePastThreshold)
    ) {
      let value = Hht / sceneManager.camera.zoom;
      if (e3(worldMouse, this.dragStartPoint) > value * value) {
        if (this.startBoxSelectOnDrag) {
          this.didMovePastThreshold = true;
          sceneManager.didDrag = true;
          sceneManager.stateManager.transitionTo(new m7(sceneManager, this.dragStartPoint));
          return;
        }
        if (this.sceneManager.scenegraph.isReadonly) return;
        this.mouseDownNode &&
          !this.sceneManager.selectionManager.isInTheSelectionTree(this.mouseDownNode) &&
          this.sceneManager.selectionManager.selectNode(this.mouseDownNode, arg1.shiftKey);
        this.didMovePastThreshold = true;
        sceneManager.didDrag = true;
        sceneManager.stateManager.transitionTo(new frt(sceneManager, this.dragStartPoint));
      }
    }
  }
  onPointerUp(arg1) {
    if (!this.didMouseDown || !this.sceneManager.input) return;
    let sceneManager = this.sceneManager;
    this.updateIntersection();
    let worldMouse = this.sceneManager.input.worldMouse;
    !this.doubleClicked &&
      this.selectNodeOnMouseUp &&
      !this.didMovePastThreshold &&
      this.nodeUnderCursor &&
      sceneManager.selectionManager.selectNode(this.nodeUnderCursor, arg1.shiftKey);
    this.browserBodyPress &&
      this.browserBodyPress === this.nodeUnderCursor &&
      this.browserBodyPress.properties.resolved.url &&
      !this.doubleClicked &&
      !this.didMovePastThreshold &&
      !arg1.shiftKey &&
      this.openBrowser(this.browserBodyPress, false);
    let value = false;
    !value &&
      this.nodeUnderCursor &&
      this.nodeUnderCursor.handleViewClick(arg1, worldMouse.x, worldMouse.y) &&
      (value = true);
    value ||
      arg1.shiftKey ||
      this.didMovePastThreshold ||
      this.nodeUnderCursor ||
      this.pointerDownNode ||
      (sceneManager.selectionManager.clearSelection(), (value = true));
    this.dragStartPoint = void 0;
    this.startBoxSelectOnDrag = false;
    this.didMovePastThreshold = false;
    this.doubleClicked = false;
    this.isPointerDown = false;
    this.browserBodyPress = void 0;
    sceneManager.didDrag = false;
    if (this.svgTarget) {
      sceneManager.eventEmitter.emit(`openSvgEditor`, this.svgTarget);
      this.svgTarget = undefined;
    }
  }
  openBrowser(arg1, arg2) {
    let sceneManager = this.sceneManager;
    arg1.properties.resolved.url
      ? sceneManager.eventEmitter.emit(`startBrowserInteraction`, arg1, arg2)
      : sceneManager.textEditorManager.startTextEditing(new TC(arg1, sceneManager));
  }
  onPointerLeave() {
    this.nodeUnderCursor = null;
    this.selectionBoundingBoxUnderCursor = false;
    this.sceneManager.clearCanvasHover();
  }
  refreshHover() {
    let sceneManager = this.sceneManager;
    sceneManager.stateManager.handState.active || sceneManager.stateManager.zoomState.active
      ? ((this.nodeUnderCursor = null),
        (this.selectionBoundingBoxUnderCursor = false),
        sceneManager.setHighlight(),
        sceneManager.clearCanvasHover())
      : this.updateIntersection();
  }
  render(arg1, arg2) {
    if (this.sceneManager.activeTool === `sticky_note` && this.sceneManager.input) {
      let worldMouse = this.sceneManager.input.worldMouse,
        result = u6(fQe);
      result[3] = 0.8;
      let paint = new q.Paint();
      paint.setStyle(q.PaintStyle.Fill);
      paint.setColor(result);
      paint.setAntiAlias(true);
      arg2.drawRRect(
        q.RRectXY(q.XYWHRect(worldMouse.x - 125, worldMouse.y - 109.5, 250, 219), 24, 24),
        paint,
      );
      paint.delete();
    }
    if (this.sceneManager.activeTool === `script` && this.sceneManager.input) {
      let worldMouse = this.sceneManager.input.worldMouse,
        paint = new q.Paint();
      paint.setStyle(q.PaintStyle.Fill);
      paint.setColor(u6(`#F3F4F6cc`));
      paint.setAntiAlias(true);
      let result = q.XYWHRect(worldMouse.x - 100, worldMouse.y - 100, 200, 200);
      arg2.drawRect(result, paint);
      paint.setStyle(q.PaintStyle.Stroke);
      paint.setColor(u6(`#9CA3AFcc`));
      arg2.drawRect(result, paint);
      paint.delete();
    }
    if (this.sceneManager.activeTool === `browser` && this.sceneManager.input) {
      let worldMouse = this.sceneManager.input.worldMouse,
        value = Jw,
        value2 = Yw,
        value3 = worldMouse.x - value / 2,
        value4 = worldMouse.y - value2 / 2,
        pathBuilder = new q.PathBuilder();
      pathBuilder.addRRect(m6(value3, value4, value, value2, [16, 16, 16, 16]));
      let result = pathBuilder.detachAndDelete();
      Y6t(arg2, result);
      result.delete();
    }
    if (this.sceneManager.activeTool === `icon` && this.sceneManager.input) {
      let worldMouse = this.sceneManager.input.worldMouse,
        paint = new q.Paint(),
        result = q.XYWHRect(worldMouse.x - 12, worldMouse.y - 12, 24, 24);
      paint.setStyle(q.PaintStyle.Stroke);
      paint.setColor(Gb.LIGHT_BLUE);
      paint.setStrokeWidth(0);
      arg2.drawRect(result, paint);
      paint.delete();
    }
    if (this.sceneManager.activeTool === `pen` && this.sceneManager.input) {
      let zoom = this.sceneManager.camera.zoom,
        result = Rht(this.sceneManager, this.sceneManager.input.worldMouse);
      NS(arg2, result.x, result.y, zoom);
    }
  }
  onKeyDown(arg1) {
    let sceneManager = this.sceneManager,
      [value] = sceneManager.selectionManager.selectedNodes,
      value2 =
        sceneManager.selectionManager.selectedNodes.size === 1 && value instanceof Xw ? value : void 0;
    return value2 && arg1.key === `Enter` && !arg1.metaKey && !arg1.ctrlKey && !arg1.altKey
      ? (arg1.shiftKey
          ? sceneManager.eventEmitter.emit(`openBrowserNodePanel`, value2)
          : this.openBrowser(value2, true),
        a7.Consumed)
      : arg1.key === `Escape`
        ? this.shaderEditBinding
          ? (this.setShaderEditBinding(void 0), a7.Consumed)
          : value2?.isPickerEngaged
            ? (sceneManager.eventEmitter.emit(`cancelBrowserNodePicker`, value2), a7.Consumed)
            : value2?.isInteracting
              ? (sceneManager.eventEmitter.emit(`stopBrowserInteraction`, value2), a7.Consumed)
              : this.sceneManager.activeTool === this.sceneManager.defaultTool
                ? a7.NotConsumed
                : (this.sceneManager.setActiveTool(this.sceneManager.defaultTool), a7.Consumed)
        : a7.NotConsumed;
  }
  onKeyUp() {}
  onToolChange(arg1, arg2) {
    if ((this.sceneManager.setCursor(PS(arg2) ?? `default`), arg2 === `pen`)) {
      let items = [];
      for (let value of this.sceneManager.selectionManager.selectedNodes)
        value instanceof Bx &&
          this.sceneManager.camera.bounds.intersects(value.getWorldBounds()) &&
          items.push(value);
      items.length > 0 &&
        MS.enterForNodes(this.sceneManager, items, {
          activeTool: `pen`,
        });
    }
  }
};
function Uht(arg1) {
  return arg1 === `move` || arg1 === `scale`;
}

function Wht(arg1) {
  return !qBe(e8(arg1.getWorldMatrix()).rotation);
}

function IS(arg1) {
  switch (arg1) {
    case 0:
      return 0.5;
    case 1:
      return 0.25;
    default:
      throw Error(`Unhandled transition ${arg1}`);
  }
}

function Ght(arg1, arg2) {
  switch (arg1) {
    case 0:
      return JBe(arg2);
    case 1:
      return arg2;
    default:
      throw Error(`Unhandled transition ${arg1}`);
  }
}

function Kht(arg1, arg2, arg3) {
  return {
    x: h3(arg1.x, arg2.x, arg3),
    y: h3(arg1.y, arg2.y, arg3),
    width: h3(arg1.width, arg2.width, arg3),
    height: h3(arg1.height, arg2.height, arg3),
  };
}

function qht(arg1, arg2, arg3) {
  let cornerRadius = arg1.properties.resolved.cornerRadius;
  return [
    h3((cornerRadius?.[0] ?? 0) * arg2, 16, arg3),
    h3((cornerRadius?.[1] ?? 0) * arg2, 16, arg3),
    h3((cornerRadius?.[2] ?? 0) * arg2, 16, arg3),
    h3((cornerRadius?.[3] ?? 0) * arg2, 16, arg3),
  ];
}

var LS = class {
  constructor(arg1, arg2, arg3) {
    this.sceneManager = arg1;
    this.browserManager = arg2;
    this.hidesSelectionOutline = true;
    this.phase = 0;
    this.cancelled = false;
    this.stageStills = [];
    this.nodes = [];
    this.handles = [];
    this.advance = () => {
      if (this.transitionTime === void 0) {
        this.phase === 2 && this.finish();
        return;
      }
      if (this.nodes.some((item) => item.destroyed)) {
        this.finish();
        return;
      }
      let result = IS(this.transition),
        value = this.phase === 0 && this.cancelled;
      if (this.phase !== 1) {
        let deltaTime = this.sceneManager.deltaTime;
        this.transitionTime = value
          ? Math.max(0, this.transitionTime - deltaTime)
          : Math.min(result, this.transitionTime + deltaTime);
        (value ? this.transitionTime > 0 : this.transitionTime < result) &&
          this.sceneManager.requestFrame();
      }
      let value2 = this.transitionTime === result;
      switch (this.phase) {
        case 0:
          if (value) {
            if (this.transitionTime === 0) {
              this.finish();
              return;
            }
          } else value2 && ((this.phase = 1), this.handles[0].focus(), this.sceneManager.requestFrame());
          break;
        case 1:
          if (this.resize) {
            let result2 = IS(0);
            this.resize.time = Math.min(result2, this.resize.time + this.sceneManager.deltaTime);
            this.resize.time < result2 ? this.sceneManager.requestFrame() : (this.resize = void 0);
          }
          break;
        case 2:
          if (value2) {
            this.finish();
            return;
          }
          break;
        default: {
          let phase = this.phase;
          throw Error(`Unhandled phase ${phase}`);
        }
      }
      this.place();
    };
    for (let value of arg3) {
      let result = arg2.present(value, () => this.stop());
      result && (this.nodes.push(value), this.handles.push(result));
    }
    this.transition =
      this.nodes.length === 1 &&
      Wht(this.nodes[0]) &&
      arg1.camera.renderBounds.includes(this.nodes[0].getWorldBounds())
        ? 0
        : 1;
  }
  onEnter() {
    let sceneManager = this.sceneManager;
    sceneManager.setActiveTool(sceneManager.defaultTool);
    sceneManager.unlockCursor();
    sceneManager.setCursor(`default`);
    sceneManager.setHighlight();
    sceneManager.eventEmitter.on(`afterUpdate`, this.advance);
    this.enter();
  }
  onExit() {
    this.sceneManager.eventEmitter.off(`afterUpdate`, this.advance);
    for (let value of this.nodes) value.visualOpacity = 1;
    for (let value of this.handles) value.end();
    for (let value of this.stageStills) for (let value2 of value) value2.image.delete();
    this.stageStills = [];
  }
  stop() {
    switch (this.phase) {
      case 0:
        (this.transitionTime === void 0 ? (this.phase = 2) : (this.cancelled = true),
          this.sceneManager.requestFrame());
        break;
      case 1:
        this.leave();
        break;
      case 2:
        break;
      default: {
        let phase = this.phase;
        throw Error(`Unhandled phase ${phase}`);
      }
    }
  }
  toggleSize() {
    if (this.phase !== 1) return;
    let browserPresentationSize = this.sceneManager.config.data.browserPresentationSize;
    switch (browserPresentationSize) {
      case p5.ActualSize:
        this.changeSize(p5.Fill);
        break;
      case p5.Fill:
        this.changeSize(p5.ActualSize);
        break;
      default:
        throw Error(`Unhandled browser presentation size ${browserPresentationSize}`);
    }
  }
  async changeSize(arg1) {
    await this.refreshSnapshots();
    this.phase === 1 &&
      ((this.resize = {
        from: this.layout().map((item) => item.box),
        time: 0,
      }),
      this.sceneManager.config.set(`browserPresentationSize`, arg1));
  }
  onPointerDown() {}
  onPointerMove() {}
  onPointerUp() {}
  onUndo() {
    return a7.Consumed;
  }
  onRedo() {
    return a7.Consumed;
  }
  onCut() {
    return a7.Consumed;
  }
  async onPaste() {
    return a7.Consumed;
  }
  render(arg1, arg2) {
    if (this.transitionTime === void 0) return;
    let value = this.transition === 1,
      backgroundColor = this.sceneManager.getBackgroundColor(),
      paint = new q.Paint();
    paint.setColorComponents(...backgroundColor);
    paint.setAlphaf(backgroundColor[3] * this.progress);
    arg2.drawPaint(paint);
    paint.delete();
    this.layout().forEach((item, index) => {
      let number = 1,
        holeAlpha = this.holeAlpha,
        value2;
      switch (this.phase) {
        case 0:
          value && (number = 0);
          break;
        case 1:
          break;
        case 2:
          ((value2 = this.stageStills[index]), value && ((number = this.progress), (holeAlpha = 0)));
          break;
        default: {
          let phase = this.phase;
          throw Error(`Unhandled phase ${phase}`);
        }
      }
      this.drawPage(arg2, this.nodes[index], item.box, item.cornerRadius, number, holeAlpha, value2);
    });
  }
  get progress() {
    if (this.transitionTime === void 0) return 0;
    let result = Math.min(1, this.transitionTime / IS(this.transition));
    switch (this.phase) {
      case 0:
        return Ght(this.transition, result);
      case 1:
        return 1;
      case 2:
        return 1 - Ght(this.transition, result);
      default: {
        let phase = this.phase;
        throw Error(`Unhandled phase ${phase}`);
      }
    }
  }
  get resizeProgress() {
    return this.resize === void 0 ? 1 : Ght(0, Math.min(1, this.resize.time / IS(0)));
  }
  get holeAlpha() {
    switch (this.phase) {
      case 0:
        return this.progress;
      case 1:
        return this.resizeProgress;
      case 2:
        return 1 - this.progress;
      default: {
        let phase = this.phase;
        throw Error(`Unhandled phase ${phase}`);
      }
    }
  }
  async enter() {
    this.transition === 0 && (await this.refreshSnapshots());
    this.phase === 0 && ((this.transitionTime = 0), this.place(), this.sceneManager.requestFrame());
  }
  async leave() {
    let result = (
      await Promise.all(this.nodes.map((item) => this.browserManager.captureStill(item)))
    ).map((item) =>
      item
        ? [
            {
              image: item,
            },
          ]
        : [],
    );
    if (this.phase !== 1) for (let value of result) for (let value2 of value) value2.image.delete();
    else {
      if (
        ((this.stageStills = result), (this.phase = 2), (this.transitionTime = 0), this.transition === 1)
      )
        for (let value of this.handles) value.end();
      this.place();
      this.sceneManager.requestFrame();
    }
  }
  async refreshSnapshots() {
    await Promise.all(this.nodes.map((item) => this.browserManager.refreshSnapshot(item)));
  }
  finish() {
    let result = this.nodes.some((item) => item.destroyed);
    this.sceneManager.stateManager.transitionTo(new FS(this.sceneManager));
    result || this.sceneManager.selectionManager.setSelection(new Set(this.nodes));
  }
  place() {
    let value = this.transition === 1,
      value2 = this.phase === 2;
    for (let value3 of this.nodes) value3.visualOpacity = value && value2 ? 1 : 0;
    (value && value2) ||
      this.layout().forEach((item, index) => {
        this.handles[index].place(item.placement);
      });
  }
  drawPage(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let camera = this.sceneManager.camera,
      result = camera.toWorld(arg3.x, arg3.y);
    arg1.save();
    arg1.translate(result.x, result.y);
    arg1.scale(1 / camera.zoom, 1 / camera.zoom);
    arg1.clipRRect(m6(0, 0, arg3.width, arg3.height, arg4), q.ClipOp.Intersect, true);
    arg2.renderPage(
      arg1,
      arg3.width,
      arg3.height,
      this.sceneManager.camera.pixelRatio,
      arg5,
      arg6,
      arg4,
      arg7,
    );
    arg1.restore();
  }
  get canToggleSize() {
    let result = this.stage(),
      result2 = W$e(result, this.nodes, p5.ActualSize),
      result3 = W$e(result, this.nodes, p5.Fill);
    return result2.some(
      (item, index) =>
        item.rect.width !== result3[index].rect.width || item.rect.height !== result3[index].rect.height,
    );
  }
  stage() {
    let camera = this.sceneManager.camera;
    return {
      x: camera.screenInsets[3],
      y: camera.screenInsets[0],
      width: camera.visibleScreenWidth,
      height: camera.visibleScreenHeight,
    };
  }
  layout() {
    let camera = this.sceneManager.camera,
      result = this.stage(),
      result2 = W$e(result, this.nodes, this.sceneManager.config.data.browserPresentationSize),
      value = this.phase === 2;
    return this.nodes.map((item, index) => {
      let worldBounds = item.getWorldBounds(),
        result3 = camera.toScreen(worldBounds.x, worldBounds.y),
        options = {
          x: result3.x,
          y: result3.y,
          width: worldBounds.width * camera.zoom,
          height: worldBounds.height * camera.zoom,
        },
        value2 = this.resize
          ? Kht(this.resize.from[index], result2[index].rect, this.resizeProgress)
          : result2[index].rect,
        value3,
        value4;
      switch (this.transition) {
        case 0:
          ((value3 = Kht(options, value2, this.progress)),
            (value4 = qht(item, camera.zoom, this.progress)));
          break;
        case 1:
          ((value3 = value2), (value4 = qht(item, camera.zoom, 1)));
          break;
        default: {
          let transition = this.transition;
          throw Error(`Unhandled transition ${transition}`);
        }
      }
      let value5 = value ? item.viewport : result2[index].viewport,
        result4 = y3(value5, Q4.MakeXYWH(value3.x, value3.y, value3.width, value3.height));
      return {
        placement: {
          host: t1.Stage,
          interactive: this.holeAlpha >= 1,
          rect: {
            x: result4.x,
            y: result4.y,
            width: result4.width,
            height: result4.height,
          },
          clip: result,
          viewport: value5,
        },
        cornerRadius: value4,
        box: value3,
      };
    });
  }
};
var Jht = {
  animate: true,
  duration: 500,
  easing: JBe,
};
var RS = class {
  constructor(arg1, arg2) {
    this.sceneManager = arg1;
    this.hidesSelectionOutline = true;
    this.entering = false;
    this.handleAnimationEnd = () => {
      this.entering && ((this.entering = false), (this.page.isolatedChild = this.slide));
    };
    this.slide = arg2;
    this.startSlide = arg2;
    this.page = arg1.activePage;
    this.viewBeforePresentation = arg1.camera.bounds.clone();
  }
  get toggleZoomsIn() {
    let result = this.sceneManager.camera.fitZoom(this.slide.getWorldBounds(), 40),
      presentationZoom = this.sceneManager.config.data.presentationZoom;
    switch (presentationZoom) {
      case f5.Fit:
        return result < 1;
      case f5.ActualSize:
        return result > 1;
      default:
        throw Error(`Unhandled presentation zoom ${presentationZoom}`);
    }
  }
  get currentSlide() {
    return this.slide;
  }
  onEnter() {
    this.sceneManager.setActiveTool(this.sceneManager.defaultTool);
    this.sceneManager.unlockCursor();
    this.sceneManager.setCursor(`default`);
    this.sceneManager.setHighlight();
    this.sceneManager.camera.on(`animationEnd`, this.handleAnimationEnd);
    this.sceneManager.invalidateAnimatingNodes();
    this.entering = true;
    this.zoomToSlide({
      animate: true,
    });
  }
  onExit() {
    this.page.isolatedChild = void 0;
    this.sceneManager.camera.off(`animationEnd`, this.handleAnimationEnd);
    this.sceneManager.invalidateAnimatingNodes();
    this.sceneManager.camera.clearConstraint();
  }
  stop() {
    let camera = this.sceneManager.camera;
    this.sceneManager.stateManager.transitionTo(new FS(this.sceneManager));
    this.slide === this.startSlide || this.slide.destroyed
      ? camera.zoomToBounds(this.viewBeforePresentation, 0, Jht)
      : camera.zoomToBounds(this.slide.getWorldBounds(), 40, Jht);
    this.slide.destroyed || this.sceneManager.selectionManager.selectNode(this.slide);
  }
  step(arg1) {
    let adjacentSlide = this.sceneManager.slidesManager.getAdjacentSlide(this.slide, arg1);
    adjacentSlide != null &&
      ((this.slide = adjacentSlide),
      this.sceneManager.invalidateAnimatingNodes(),
      (this.entering = false),
      (this.page.isolatedChild = this.slide),
      this.zoomToSlide());
  }
  toggleZoom() {
    let config = this.sceneManager.config,
      presentationZoom = config.data.presentationZoom;
    switch (presentationZoom) {
      case f5.Fit:
        config.set(`presentationZoom`, f5.ActualSize);
        break;
      case f5.ActualSize:
        config.set(`presentationZoom`, f5.Fit);
        break;
      default:
        throw Error(`Unhandled presentation zoom ${presentationZoom}`);
    }
    this.entering = false;
    this.zoomToSlide({
      animate: true,
    });
  }
  onPointerDown() {}
  onPointerMove() {}
  onPointerUp() {}
  onUndo() {
    return a7.Consumed;
  }
  onRedo() {
    return a7.Consumed;
  }
  onCut() {
    return a7.Consumed;
  }
  async onPaste() {
    return a7.Consumed;
  }
  render(arg1, arg2) {
    if (this.slide instanceof Xx) {
      let number = 1;
      if (this.entering) {
        let zoomToBoundsTime = this.sceneManager.camera.getZoomToBoundsTime();
        zoomToBoundsTime != null && (number = JBe(d3(0, zoomToBoundsTime / 0.3, 1)));
      }
      let backgroundColor = this.sceneManager.getBackgroundColor(),
        paint = new q.Paint();
      paint.setColorComponents(
        backgroundColor[0],
        backgroundColor[1],
        backgroundColor[2],
        backgroundColor[3] * number,
      );
      arg2.save();
      arg2.concat(this.slide.getWorldMatrix().toArray(arg1.matrixArrayScratch));
      arg2.clipPath(this.slide.getFillPath(), q.ClipOp.Difference, true);
      arg2.drawPaint(paint);
      arg2.restore();
      paint.delete();
    }
  }
  zoomToSlide(arg1) {
    let camera = this.sceneManager.camera,
      worldBounds = this.slide.getWorldBounds(),
      value,
      value2,
      presentationZoom = this.sceneManager.config.data.presentationZoom;
    switch (presentationZoom) {
      case f5.Fit:
        ((value = {
          kind: CQe.FitBounds,
        }),
          (value2 = worldBounds));
        break;
      case f5.ActualSize:
        ((value = {
          kind: CQe.Fixed,
          zoom: 1,
        }),
          (value2 = Q4.MakeXYWH(worldBounds.x, worldBounds.y, worldBounds.width, 0)));
        break;
      default:
        throw Error(`Unhandled presentation zoom ${presentationZoom}`);
    }
    camera.constrainTo(
      {
        bounds: worldBounds,
        padding: 40,
        zoom: value,
      },
      value2,
      arg1?.animate ? Jht : void 0,
    );
  }
};
var Yht = (function (arg1) {
  arg1[(arg1.None = 0)] = `None`;
  arg1[(arg1.RequiresEditableDocument = 1)] = `RequiresEditableDocument`;
  arg1[(arg1.StopsEventPropagation = 2)] = `StopsEventPropagation`;
  arg1[(arg1.HiddenFromCommandPalette = 4)] = `HiddenFromCommandPalette`;
  arg1[(arg1.ShortcutWorksInTextFields = 8)] = `ShortcutWorksInTextFields`;
  return arg1;
})({});
var zS = (function (arg1) {
  arg1[(arg1.Canvas = 1)] = `Canvas`;
  arg1[(arg1.BrowserPresentation = 2)] = `BrowserPresentation`;
  arg1[(arg1.SlidePresentation = 4)] = `SlidePresentation`;
  arg1[(arg1.ChatFullscreen = 8)] = `ChatFullscreen`;
  return arg1;
})({});
var Xht = (function (arg1) {
  arg1[(arg1.File = 0)] = `File`;
  arg1[(arg1.Edit = 1)] = `Edit`;
  arg1[(arg1.Arrange = 2)] = `Arrange`;
  arg1[(arg1.Layout = 3)] = `Layout`;
  arg1[(arg1.Text = 4)] = `Text`;
  arg1[(arg1.Components = 5)] = `Components`;
  arg1[(arg1.Selection = 6)] = `Selection`;
  arg1[(arg1.CopyAs = 7)] = `CopyAs`;
  arg1[(arg1.Export = 8)] = `Export`;
  arg1[(arg1.View = 9)] = `View`;
  arg1[(arg1.Tools = 10)] = `Tools`;
  arg1[(arg1.Settings = 11)] = `Settings`;
  arg1[(arg1.Application = 12)] = `Application`;
  return arg1;
})({});
var BS = (function (arg1) {
  arg1[(arg1.DesktopApp = 0)] = `DesktopApp`;
  arg1[(arg1.Dashboard = 1)] = `Dashboard`;
  arg1[(arg1.Sharing = 2)] = `Sharing`;
  arg1[(arg1.AgentChat = 3)] = `AgentChat`;
  arg1[(arg1.SignedIn = 4)] = `SignedIn`;
  arg1[(arg1.SignedOut = 5)] = `SignedOut`;
  arg1[(arg1.Usage = 6)] = `Usage`;
  arg1[(arg1.LeftSidebarOpen = 7)] = `LeftSidebarOpen`;
  arg1[(arg1.RightSidebarOpen = 8)] = `RightSidebarOpen`;
  arg1[(arg1.InterfaceHidden = 9)] = `InterfaceHidden`;
  arg1[(arg1.VariablesPanelOpen = 10)] = `VariablesPanelOpen`;
  arg1[(arg1.BrowserPanelOpen = 11)] = `BrowserPanelOpen`;
  arg1[(arg1.DarkMode = 12)] = `DarkMode`;
  arg1[(arg1.UpdateDownloaded = 13)] = `UpdateDownloaded`;
  arg1[(arg1.ChatFullscreen = 14)] = `ChatFullscreen`;
  arg1[(arg1.CloudCopy = 15)] = `CloudCopy`;
  return arg1;
})({});
var VS = (function (arg1) {
  arg1[(arg1.ToggleCommandPalette = 0)] = `ToggleCommandPalette`;
  arg1[(arg1.OpenSettings = 1)] = `OpenSettings`;
  arg1[(arg1.OpenAgentSettings = 2)] = `OpenAgentSettings`;
  arg1[(arg1.OpenAccount = 3)] = `OpenAccount`;
  arg1[(arg1.OpenUsage = 4)] = `OpenUsage`;
  arg1[(arg1.OpenKeyboardShortcuts = 5)] = `OpenKeyboardShortcuts`;
  arg1[(arg1.OpenGoodies = 6)] = `OpenGoodies`;
  arg1[(arg1.Share = 7)] = `Share`;
  arg1[(arg1.ToggleTheme = 8)] = `ToggleTheme`;
  arg1[(arg1.ToggleLeftSidebar = 9)] = `ToggleLeftSidebar`;
  arg1[(arg1.ToggleRightSidebar = 10)] = `ToggleRightSidebar`;
  arg1[(arg1.ToggleInterface = 11)] = `ToggleInterface`;
  arg1[(arg1.ToggleVariablesPanel = 12)] = `ToggleVariablesPanel`;
  arg1[(arg1.ToggleBrowserPanel = 13)] = `ToggleBrowserPanel`;
  arg1[(arg1.ShowAgentChat = 14)] = `ShowAgentChat`;
  arg1[(arg1.ShowLayers = 15)] = `ShowLayers`;
  arg1[(arg1.ShowSlides = 16)] = `ShowSlides`;
  arg1[(arg1.ShowComponents = 17)] = `ShowComponents`;
  arg1[(arg1.ShowLibraries = 18)] = `ShowLibraries`;
  arg1[(arg1.ShowFind = 19)] = `ShowFind`;
  arg1[(arg1.ImportImage = 20)] = `ImportImage`;
  arg1[(arg1.OpenDashboard = 21)] = `OpenDashboard`;
  arg1[(arg1.SaveFile = 22)] = `SaveFile`;
  arg1[(arg1.SaveFileAs = 23)] = `SaveFileAs`;
  arg1[(arg1.NewFile = 24)] = `NewFile`;
  arg1[(arg1.OpenFile = 25)] = `OpenFile`;
  arg1[(arg1.CloseTab = 26)] = `CloseTab`;
  arg1[(arg1.RenameFile = 27)] = `RenameFile`;
  arg1[(arg1.ExportSnapshot = 28)] = `ExportSnapshot`;
  arg1[(arg1.ImportSnapshot = 29)] = `ImportSnapshot`;
  arg1[(arg1.TurnIntoCloudFile = 30)] = `TurnIntoCloudFile`;
  arg1[(arg1.ExportCodeFile = 31)] = `ExportCodeFile`;
  arg1[(arg1.CopyAsCode = 32)] = `CopyAsCode`;
  arg1[(arg1.NewAgent = 33)] = `NewAgent`;
  arg1[(arg1.UpdateApp = 34)] = `UpdateApp`;
  arg1[(arg1.SignIn = 35)] = `SignIn`;
  arg1[(arg1.ToggleChatFullscreen = 36)] = `ToggleChatFullscreen`;
  arg1[(arg1.FocusBrowserUrl = 37)] = `FocusBrowserUrl`;
  return arg1;
})({});
var HS = (function (arg1) {
  arg1[(arg1.Group = 0)] = `Group`;
  arg1[(arg1.Frame = 1)] = `Frame`;
  arg1[(arg1.Ungroup = 2)] = `Ungroup`;
  arg1[(arg1.AddLayout = 3)] = `AddLayout`;
  arg1[(arg1.RemoveLayout = 4)] = `RemoveLayout`;
  arg1[(arg1.AlignLeft = 5)] = `AlignLeft`;
  arg1[(arg1.AlignCenter = 6)] = `AlignCenter`;
  arg1[(arg1.AlignRight = 7)] = `AlignRight`;
  arg1[(arg1.AlignTop = 8)] = `AlignTop`;
  arg1[(arg1.AlignMiddle = 9)] = `AlignMiddle`;
  arg1[(arg1.AlignBottom = 10)] = `AlignBottom`;
  arg1[(arg1.TextAlignLeft = 11)] = `TextAlignLeft`;
  arg1[(arg1.TextAlignCenter = 12)] = `TextAlignCenter`;
  arg1[(arg1.TextAlignRight = 13)] = `TextAlignRight`;
  arg1[(arg1.TextAlignJustify = 14)] = `TextAlignJustify`;
  arg1[(arg1.FlipHorizontal = 15)] = `FlipHorizontal`;
  arg1[(arg1.FlipVertical = 16)] = `FlipVertical`;
  arg1[(arg1.RotateRight = 17)] = `RotateRight`;
  arg1[(arg1.BringToFront = 18)] = `BringToFront`;
  arg1[(arg1.BringForward = 19)] = `BringForward`;
  arg1[(arg1.SendBackward = 20)] = `SendBackward`;
  arg1[(arg1.SendToBack = 21)] = `SendToBack`;
  arg1[(arg1.Component = 22)] = `Component`;
  arg1[(arg1.Unlink = 23)] = `Unlink`;
  arg1[(arg1.GoToComponent = 24)] = `GoToComponent`;
  arg1[(arg1.ReturnToInstance = 25)] = `ReturnToInstance`;
  arg1[(arg1.Slot = 26)] = `Slot`;
  arg1[(arg1.Variants = 27)] = `Variants`;
  arg1[(arg1.Code = 28)] = `Code`;
  arg1[(arg1.Json = 29)] = `Json`;
  arg1[(arg1.Image = 30)] = `Image`;
  arg1[(arg1.Eyedropper = 31)] = `Eyedropper`;
  arg1[(arg1.Layers = 32)] = `Layers`;
  arg1[(arg1.Replace = 33)] = `Replace`;
  arg1[(arg1.CommentMarkers = 34)] = `CommentMarkers`;
  arg1[(arg1.ZoomIn = 35)] = `ZoomIn`;
  arg1[(arg1.ZoomOut = 36)] = `ZoomOut`;
  arg1[(arg1.ActualSize = 37)] = `ActualSize`;
  arg1[(arg1.ZoomToFit = 38)] = `ZoomToFit`;
  arg1[(arg1.ZoomToSelection = 39)] = `ZoomToSelection`;
  arg1[(arg1.Undo = 40)] = `Undo`;
  arg1[(arg1.Redo = 41)] = `Redo`;
  arg1[(arg1.Duplicate = 42)] = `Duplicate`;
  arg1[(arg1.Delete = 43)] = `Delete`;
  arg1[(arg1.ArrowLeft = 44)] = `ArrowLeft`;
  arg1[(arg1.ArrowUp = 45)] = `ArrowUp`;
  arg1[(arg1.ArrowRight = 46)] = `ArrowRight`;
  arg1[(arg1.ArrowDown = 47)] = `ArrowDown`;
  arg1[(arg1.Deselect = 48)] = `Deselect`;
  arg1[(arg1.SelectAll = 49)] = `SelectAll`;
  arg1[(arg1.SelectParent = 50)] = `SelectParent`;
  arg1[(arg1.EnterSelection = 51)] = `EnterSelection`;
  arg1[(arg1.Presentation = 52)] = `Presentation`;
  arg1[(arg1.SnapToPixels = 53)] = `SnapToPixels`;
  arg1[(arg1.PixelGrid = 54)] = `PixelGrid`;
  arg1[(arg1.Settings = 55)] = `Settings`;
  arg1[(arg1.AgentSettings = 56)] = `AgentSettings`;
  arg1[(arg1.CommandPalette = 57)] = `CommandPalette`;
  arg1[(arg1.Share = 58)] = `Share`;
  arg1[(arg1.NewAgent = 59)] = `NewAgent`;
  arg1[(arg1.Goodies = 60)] = `Goodies`;
  arg1[(arg1.Theme = 61)] = `Theme`;
  arg1[(arg1.Dashboard = 62)] = `Dashboard`;
  arg1[(arg1.Export = 63)] = `Export`;
  arg1[(arg1.Update = 64)] = `Update`;
  arg1[(arg1.Save = 65)] = `Save`;
  arg1[(arg1.SaveAs = 66)] = `SaveAs`;
  arg1[(arg1.NewFile = 67)] = `NewFile`;
  arg1[(arg1.OpenFile = 68)] = `OpenFile`;
  arg1[(arg1.CloseTab = 69)] = `CloseTab`;
  arg1[(arg1.RenameFile = 70)] = `RenameFile`;
  arg1[(arg1.ExportSnapshot = 71)] = `ExportSnapshot`;
  arg1[(arg1.ImportSnapshot = 72)] = `ImportSnapshot`;
  arg1[(arg1.TurnIntoCloudFile = 73)] = `TurnIntoCloudFile`;
  arg1[(arg1.SignIn = 74)] = `SignIn`;
  arg1[(arg1.Account = 75)] = `Account`;
  arg1[(arg1.Usage = 76)] = `Usage`;
  arg1[(arg1.KeyboardShortcuts = 77)] = `KeyboardShortcuts`;
  arg1[(arg1.BrowserPanel = 78)] = `BrowserPanel`;
  arg1[(arg1.LeftSidebar = 79)] = `LeftSidebar`;
  arg1[(arg1.RightSidebar = 80)] = `RightSidebar`;
  arg1[(arg1.Interface = 81)] = `Interface`;
  arg1[(arg1.AgentChat = 82)] = `AgentChat`;
  arg1[(arg1.LayersTab = 83)] = `LayersTab`;
  arg1[(arg1.FindLayers = 84)] = `FindLayers`;
  arg1[(arg1.SlidesTab = 85)] = `SlidesTab`;
  arg1[(arg1.ComponentsTab = 86)] = `ComponentsTab`;
  arg1[(arg1.LibrariesTab = 87)] = `LibrariesTab`;
  arg1[(arg1.VariablesPanel = 88)] = `VariablesPanel`;
  arg1[(arg1.ImportImage = 89)] = `ImportImage`;
  arg1[(arg1.Copy = 90)] = `Copy`;
  arg1[(arg1.Cut = 91)] = `Cut`;
  arg1[(arg1.Paste = 92)] = `Paste`;
  arg1[(arg1.RotateLeft = 93)] = `RotateLeft`;
  arg1[(arg1.PolygonTool = 94)] = `PolygonTool`;
  arg1[(arg1.IconTool = 95)] = `IconTool`;
  arg1[(arg1.ScriptTool = 96)] = `ScriptTool`;
  arg1[(arg1.BrowserTool = 97)] = `BrowserTool`;
  arg1[(arg1.MoveTool = 98)] = `MoveTool`;
  arg1[(arg1.HandTool = 99)] = `HandTool`;
  arg1[(arg1.CommentTool = 100)] = `CommentTool`;
  arg1[(arg1.ScaleTool = 101)] = `ScaleTool`;
  arg1[(arg1.TextTool = 102)] = `TextTool`;
  arg1[(arg1.StickyNoteTool = 103)] = `StickyNoteTool`;
  arg1[(arg1.RectangleTool = 104)] = `RectangleTool`;
  arg1[(arg1.EllipseTool = 105)] = `EllipseTool`;
  arg1[(arg1.PenTool = 106)] = `PenTool`;
  arg1[(arg1.ChatFullscreen = 107)] = `ChatFullscreen`;
  arg1[(arg1.AddPage = 108)] = `AddPage`;
  arg1[(arg1.DeletePage = 109)] = `DeletePage`;
  arg1[(arg1.DuplicatePage = 110)] = `DuplicatePage`;
  arg1[(arg1.ReloadBrowser = 111)] = `ReloadBrowser`;
  arg1[(arg1.Exit = 112)] = `Exit`;
  arg1[(arg1.EditBrowserUrl = 113)] = `EditBrowserUrl`;
  arg1[(arg1.Devices = 114)] = `Devices`;
  arg1[(arg1.BrowserImport = 115)] = `BrowserImport`;
  arg1[(arg1.BrowserScreenshot = 116)] = `BrowserScreenshot`;
  arg1[(arg1.BrowserScreenshotVisibleArea = 117)] = `BrowserScreenshotVisibleArea`;
  arg1[(arg1.BrowserScreenshotElement = 118)] = `BrowserScreenshotElement`;
  arg1[(arg1.OpenInSystemBrowser = 119)] = `OpenInSystemBrowser`;
  arg1[(arg1.Link = 120)] = `Link`;
  return arg1;
})({});
var US = defineMessages({
  lastPage: {
    id: `actions.unavailable.lastPage`,
    defaultMessage: `A document needs at least one page`,
  },
  nothingSelected: {
    id: `actions.unavailable.nothingSelected`,
    defaultMessage: `Nothing selected`,
  },
  selectLayersToAlign: {
    id: `actions.unavailable.selectLayersToAlign`,
    defaultMessage: `Select layers to align`,
  },
  selectInstance: {
    id: `actions.unavailable.selectInstance`,
    defaultMessage: `Select an instance`,
  },
  goToComponentFirst: {
    id: `actions.unavailable.goToComponentFirst`,
    defaultMessage: `Go to a component from one of its instances first`,
  },
  selectEmptyFrameInComponent: {
    id: `actions.unavailable.selectEmptyFrameInComponent`,
    defaultMessage: `Select an empty frame inside a component`,
  },
  selectSlot: {
    id: `actions.unavailable.selectSlot`,
    defaultMessage: `Select a slot`,
  },
  selectText: {
    id: `actions.unavailable.selectText`,
    defaultMessage: `Select a text layer`,
  },
  selectScript: {
    id: `actions.unavailable.selectScript`,
    defaultMessage: `Select a script`,
  },
  selectNonComponent: {
    id: `actions.unavailable.selectNonComponent`,
    defaultMessage: `Select a layer that isn't a component`,
  },
  selectGroupOrFrame: {
    id: `actions.unavailable.selectGroupOrFrame`,
    defaultMessage: `Select a group or frame`,
  },
  selectFlexFrame: {
    id: `actions.unavailable.selectFlexFrame`,
    defaultMessage: `Select a frame with flex layout`,
  },
  selectComponent: {
    id: `actions.unavailable.selectComponent`,
    defaultMessage: `Select a component`,
  },
  selectSiblingComponents: {
    id: `actions.unavailable.selectSiblingComponents`,
    defaultMessage: `Select components that share a parent`,
  },
  sampleFileRename: {
    id: `actions.unavailable.sampleFileRename`,
    defaultMessage: `Sample files can't be renamed`,
  },
  notSupportedHere: {
    id: `actions.unavailable.notSupportedHere`,
    defaultMessage: `Not supported here`,
  },
});

export { BS, Bht, FS, HS, LS, MS, PS, RS, US, VS, Xht, Yht, jS, zS };
