import { ToolButton } from "../layout/Toolbar.jsx";
import {
  React,
  Button,
  ScanIcon,
  PropertySelect,
  ColorInput,
  PropertyInput,
  PropertyButton,
  PropertyGroup,
  PropertyRow,
  PropertySection,
  ToggleGroup,
  ToolbarToggle,
  FieldLabel,
  Dh,
  SquareMousePointerIcon,
  PencilIcon,
  MinusIcon,
  SquareIcon,
  CircleIcon,
  Undo2Icon,
  ChevronLeftIcon,
  ChevronRightIcon,
  ChevronDownIcon,
  ChevronUpIcon,
  FilePlusIcon,
  ImagePlusIcon,
  Redo2Icon,
  Grid3x3Icon,
  CopyIcon,
  TrashIcon,
  BringToFrontIcon,
  SendToBackIcon,
  PlusIcon,
  SunMoonIcon,
  LinkIcon,
  EyeIcon,
  EyeOffIcon,
  LockIcon,
  DownloadIcon,
  RotateCcwIcon,
  RotateCwIcon,
  ZoomInIcon,
  ZoomOutIcon,
  ClipboardPasteIcon,
} from "../runtime.js";
import css from "./SvgEditor.css";
import { useSvgCamera } from "./svg-camera.js";
import { useVectorTools, vectorTools } from "./use-vector-tools.jsx";
import { vectorAction } from "./vector-actions.js";
import { serializeSvg, boundsOfShape, transformBox, boxesIntersect } from "../../../engine/own/svg.mjs";

const tools = [
  ["select", "Select", "V", SquareMousePointerIcon],
  ["path", "Pencil", "P", PencilIcon],
  ["line", "Line", "L", MinusIcon],
  ["rect", "Rectangle", "R", SquareIcon],
  ["ellipse", "Ellipse", "O", CircleIcon],
];
const allTools = [...tools, ...vectorTools];
const toolGroups = [
  { id: "select", label: "Select", tools: ["select"] },
  { id: "draw", label: "Draw", tools: ["path", "pen", "line", "rect", "ellipse", "polygon", "star"] },
  { id: "refine", label: "Refine", tools: ["node", "scissors", "eraser"] },
  { id: "text", label: "Text", tools: ["text"] },
  { id: "color", label: "Color", tools: ["eyedropper", "gradient"] },
];
const toolInfo = (id) => allTools.find(([tid]) => tid === id);
const attributes = {
  d: "d",
  transform: "transform",
  opacity: "opacity",
  fill: "fill",
  stroke: "stroke",
  strokeWidth: "stroke-width",
  strokeLinecap: "stroke-linecap",
  strokeLinejoin: "stroke-linejoin",
  strokeDasharray: "stroke-dasharray",
  "stroke-alignment": "stroke-alignment",
  fillRule: "fill-rule",
  fillOpacity: "fill-opacity",
  strokeOpacity: "stroke-opacity",
};
const styleKeys = ["fill", "stroke", "strokeWidth", "strokeLinecap", "strokeLinejoin", "strokeDasharray", "fillRule", "opacity"];
const round = (n) => Math.round(n * 1000) / 1000;
const clamp = (n, min, max) => Math.min(max, Math.max(min, n));
const number = (n) => Number(n.toFixed(2));
const clone = (value) => JSON.parse(JSON.stringify(value));
let noticeTimer;

// The scene adapter provides flat paths. Never mount document markup in the editor.
function readDraft(source) {
  const svg = new DOMParser().parseFromString(source, "image/svg+xml").documentElement;
  const [x, y, width, height] = (svg.getAttribute("viewBox") || "0 0 24 24").split(/[ ,]+/).map(Number);
  const gradients = new Map();
  for (const node of svg.querySelectorAll("linearGradient")) {
    const id = node.getAttribute("id");
    if (!id) continue;
    const stops = Array.from(node.querySelectorAll("stop"), (stop) => ({
      offset: parseFloat(stop.getAttribute("offset") ?? "0") || 0,
      color: stop.getAttribute("stop-color") || "#000000",
    }));
    gradients.set(id, {
      type: "linear",
      from: [Number(node.getAttribute("x1") ?? 0) || 0, Number(node.getAttribute("y1") ?? 0) || 0],
      to: [Number(node.getAttribute("x2") ?? 1) || 0, Number(node.getAttribute("y2") ?? 1) || 0],
      stops: stops.length ? stops : [{ offset: 0, color: "#000000" }, { offset: 1, color: "#ffffff" }],
    });
  }
  const shapes = Array.from(svg.querySelectorAll("path"), (path) => {
    const attrs = { fill: "#000000", stroke: "none" };
    let gradient;
    for (const [key, name] of Object.entries(attributes)) {
      const value = path.getAttribute(name);
      if (key === "fill") {
        const match = /^url\(#([^)]+)\)$/.exec(value?.trim() ?? "");
        if (match && gradients.has(match[1])) { gradient = clone(gradients.get(match[1])); attrs.fill = gradient.stops[0]?.color ?? "#000000"; continue; }
      }
      if (
        value &&
        (!["fill", "stroke"].includes(key) || value === "none" || CSS.supports("color", value))
      )
        attrs[key] = value;
    }
    return { type: "path", attrs, ...(gradient ? { gradient } : {}) };
  });
  return { x, y, width, height, shapes };
}

// The own SVG engine writes the markup. Hidden layers are left out.
function writeDraft(doc, shapes) {
  return serializeSvg(doc, shapes);
}

function transformed(shape, matrix) {
  const base = document.createElementNS("http://www.w3.org/2000/svg", "path");
  if (shape.attrs.transform) base.setAttribute("transform", shape.attrs.transform);
  const previous = base.transform.baseVal.consolidate();
  if (previous) matrix.multiplySelf(previous.matrix);
  return { ...shape, attrs: { ...shape.attrs, transform: matrix.toString() } };
}
function moved(shape, dx, dy) {
  return transformed(shape, new DOMMatrix().translate(dx, dy));
}
function resized(shape, box, width, height, anchorX = box.x, anchorY = box.y) {
  return transformed(
    shape,
    new DOMMatrix()
      .translate(anchorX, anchorY)
      .scale(box.width ? width / box.width : 1, box.height ? height / box.height : 1)
      .translate(-anchorX, -anchorY),
  );
}

function geometry(tool, start, end, d) {
  const x = Math.min(start.x, end.x),
    y = Math.min(start.y, end.y);
  const width = Math.abs(end.x - start.x),
    height = Math.abs(end.y - start.y);
  if (tool === "rect") return { x, y, width, height };
  if (tool === "ellipse")
    return { cx: x + width / 2, cy: y + height / 2, rx: width / 2, ry: height / 2 };
  if (tool === "line") return { x1: start.x, y1: start.y, x2: end.x, y2: end.y };
  return { d: d + " L" + end.x + " " + end.y };
}

export function SvgEditor({
  draft, initialSvg, onSave, onCancel, leaving, toolbarHost,
  inspectorHost, targetName, hasPrevious, hasNext, onNavigate, onNew, onLandscape,
}) {
  const [doc] = React.useState(() => (draft.document ??= readDraft(initialSvg)));
  const { x, y, width, height } = doc;
  const { stage, boardStyle, zoom, fit, spacing } = useSvgCamera(draft, width, height);
  const manager = draft.manager;
  const unit = Math.max(width, height) / 24;
  const step = spacing;
  const [past, setPast] = React.useState(draft.state?.past ?? []);
  const [future, setFuture] = React.useState(draft.state?.future ?? []);
  const [shapes, setShapes] = React.useState(draft.state?.shapes ?? doc.shapes);
  const [indices, setIndices] = React.useState(
    draft.state?.indices ?? (shapes.length ? [shapes.length - 1] : []),
  );
  const index = indices.length ? indices[indices.length - 1] : -1;
  const selected = shapes[index];
  const [historyOpen, setHistoryOpen] = React.useState(draft.session.historyOpen ?? false);
  const [tool, choose] = React.useState(shapes.length ? "select" : "path");
  const [snap, setSnap] = React.useState(false);
  const [contrast, setContrast] = React.useState(false);
  const [ratio, setRatio] = React.useState(false);
  const dark = (manager.colorScheme === "dark") !== contrast;
  const [boxes, setBoxes] = React.useState({});
  const [marquee, setMarquee] = React.useState(null);
  const [guides, setGuides] = React.useState(null);
  const [renaming, setRenaming] = React.useState(-1);
  const [versions, setVersions] = React.useState(() => draft.versions ?? []);
  const [notice, setNotice] = React.useState("");
  const [presetOpen, setPresetOpen] = React.useState(false);
  const [flyout, setFlyout] = React.useState(null);
  const [flyoutPos, setFlyoutPos] = React.useState(null);
  const lastTools = React.useRef({});
  const [saving, setSaving] = React.useState(false);
  const [error, setError] = React.useState("");
  const board = React.useRef(null),
    drag = React.useRef(null),
    nodeRefs = React.useRef(new Map()),
    bounds = React.useRef({}),
    clipboard = React.useRef([]),
    copiedStyle = React.useRef(null);
  const gridId = React.useId().replace(/:/g, "");
  const [agentId] = React.useState(() => crypto.randomUUID());

  function notify(message) {
    setNotice(message);
    clearTimeout(noticeTimer);
    noticeTimer = setTimeout(() => setNotice(""), 1800);
  }
  function select(nextIndices) {
    const next = [...new Set(nextIndices)].filter((i) => Number.isInteger(i) && i >= 0 && i < shapes.length);
    setIndices(next);
  }
  function pickTool(id) {
    const group = toolGroups.find((item) => item.tools.includes(id));
    if (group) lastTools.current[group.id] = id;
    choose(id);
    setFlyout(null);
  }
  React.useEffect(() => {
    if (!flyout) return;
    const close = (event) => {
      if (event.type === "keydown" && event.key !== "Escape") return;
      if (event.type === "pointerdown" && event.target.closest?.(".svg-tool-group, .svg-flyout")) return;
      setFlyout(null);
    };
    window.addEventListener("pointerdown", close, true);
    window.addEventListener("keydown", close, true);
    return () => {
      window.removeEventListener("pointerdown", close, true);
      window.removeEventListener("keydown", close, true);
    };
  }, [flyout]);

  const vector = useVectorTools({
    tool, choose, shapes, indices, index,
    commit: (next, nextIndices, before, label) => commit(next, nextIndices, before, label),
    select: (nextIndices) => commitSelect(nextIndices),
    point: (event) => point(event),
    unit, zoom, board, dark, setError, drag, draft,
  });

  React.useLayoutEffect(() => {
    const active = {
      id: agentId, width, height, shapes, indices, selected: indices, index, versions,
      ready: () => !leaving && !saving && !drag.current && draft.session.active === draft,
      apply(next, nextIndex) {
        manager.vectorDraft = undefined;
        const nextIndices = Array.isArray(nextIndex) ? nextIndex : [nextIndex ?? 0];
        commit(next, nextIndices, { shapes, indices, index }, "Agent edit");
        choose("select");
      },
    };
    manager.vectorDraft = active;
    return () => {
      if (manager.vectorDraft === active) manager.vectorDraft = undefined;
    };
  }, [draft, agentId, width, height, shapes, indices, index, versions, saving, leaving]);

  function showHistory(open) {
    draft.session.historyOpen = open;
    setHistoryOpen(open);
  }
  React.useLayoutEffect(() => {
    const next = {},
      all = {};
    nodeRefs.current.forEach((element, i) => {
      if (!element?.getBBox) return;
      try {
        const b = element.getBBox();
        all[i] = { x: b.x, y: b.y, width: b.width, height: b.height };
        if (indices.includes(i)) next[i] = all[i];
      } catch {}
    });
    bounds.current = all;
    setBoxes(next);
  }, [shapes, indices, vector.live]);

  React.useLayoutEffect(() => {
    if (drag.current) return;
    draft.state = { past, future, shapes, indices, index };
    draft.output = !draft.node || shapes !== doc.shapes ? writeDraft(doc, shapes) : undefined;
  }, [draft, doc, past, future, shapes, indices, index]);

  function commit(next, nextIndices = indices, before, label = "Edit shape") {
    const list = [...new Set(nextIndices ?? [])].filter((i) => Number.isInteger(i) && i >= 0 && i < next.length);
    const prior = before ?? { shapes, indices, index };
    const edit = {
      before: prior,
      after: { shapes: next, indices: list, index: list.at(-1) ?? -1 },
      label,
      time: Date.now(),
    };
    setPast((history) => [...history.slice(-79), edit]);
    setFuture([]);
    setShapes(next);
    setIndices(list);
    setError("");
  }
  function commitSelect(nextIndices) {
    setIndices([...new Set(nextIndices)].filter((i) => i >= 0 && i < shapes.length));
  }
  function restore(undo) {
    const stack = undo ? past : future;
    if (!stack.length || drag.current) return;
    const edit = stack[stack.length - 1];
    const next = undo ? edit.before : edit.after;
    (undo ? setPast : setFuture)(stack.slice(0, -1));
    (undo ? setFuture : setPast)((history) => [...history, edit]);
    setShapes(next.shapes);
    setIndices((next.indices ?? (next.index >= 0 ? [next.index] : [])).filter((i) => i < next.shapes.length));
    setError("");
  }
  const timeline = [...past, ...future.slice().reverse()];
  function stateAt(position) {
    if (position === 0) return timeline[0]?.before ?? { shapes: doc.shapes, indices: [] };
    return timeline[position - 1].after;
  }
  function restoreVersion(position) {
    if (position === past.length || position < 0 || position > timeline.length) return;
    const target = stateAt(position);
    commit(clone(target.shapes), target.indices ?? [], undefined, "Restore: " + (timeline[position]?.label ?? (position ? timeline[position - 1].label : "Opened drawing")));
  }

  function patch(attrs) {
    const targets = indices.filter((i) => shapes[i] && !shapes[i].locked);
    if (!targets.length) return;
    const next = shapes.map((shape, i) => {
      if (!targets.includes(i)) return shape;
      const nextAttrs = { ...shape.attrs, ...attrs };
      for (const [key, value] of Object.entries(attrs)) if (value === undefined) delete nextAttrs[key];
      return { ...shape, attrs: nextAttrs, ...("fill" in attrs ? { gradient: undefined } : {}) };
    });
    commit(next, indices, undefined, "Change appearance");
  }
  function arrange(target) {
    if (!selected) return;
    const next = shapes.filter((_, i) => i !== index);
    next.splice(target, 0, selected);
    commit(next, [target], undefined, "Reorder layer");
  }
  function moveLayer(direction) {
    if (!selected) return;
    const target = index + direction;
    if (target < 0 || target >= shapes.length) return;
    const next = shapes.slice();
    [next[index], next[target]] = [next[target], next[index]];
    commit(next, [target], undefined, "Reorder layer");
  }
  function remove() {
    if (!indices.length) return;
    if (indices.some((i) => shapes[i]?.locked)) {
      setError("Unlock the selected layers first.");
      return;
    }
    const next = shapes.filter((_, i) => !indices.includes(i));
    const target = Math.min(indices[0], next.length - 1);
    commit(next, target >= 0 ? [target] : [], undefined, "Delete shape");
  }
  function duplicate() {
    if (!indices.length) return;
    if (indices.some((i) => shapes[i]?.locked)) {
      setError("Unlock the selected layers first.");
      return;
    }
    const offset = Math.min(step, unit);
    const copies = indices.map((i) => moved(shapes[i], offset, offset));
    const start = shapes.length;
    commit([...shapes, ...copies], copies.map((_, i) => start + i), undefined, "Duplicate shape");
  }
  function copy() {
    clipboard.current = indices.filter((i) => shapes[i] && !shapes[i].locked).map((i) => clone(shapes[i]));
    if (clipboard.current.length) notify("Copied");
  }
  function cut() {
    copy();
    if (clipboard.current.length) remove();
  }
  function paste() {
    if (!clipboard.current.length) return;
    const start = shapes.length;
    const copies = clone(clipboard.current);
    commit([...shapes, ...copies], copies.map((_, i) => start + i), undefined, "Paste shapes");
  }
  function copyStyle() {
    if (!selected) return;
    const style = {};
    for (const key of styleKeys) if (selected.attrs[key] !== undefined) style[key] = selected.attrs[key];
    copiedStyle.current = style;
    notify("Style copied");
  }
  function pasteStyle() {
    if (!copiedStyle.current) return;
    patch(copiedStyle.current);
  }
  function run(action, params, label) {
    try {
      if (!indices.length) throw Error("Select a shape first.");
      const result = vectorAction(shapes, indices, action, params);
      commit(result.shapes, result.indices, undefined, label);
    } catch (reason) {
      setError(reason.message || "Could not run this command");
    }
  }
  function toggleShape(i, key) {
    if (key === "locked" && !shapes[i]?.locked && indices.length > 1) {
      // Only lock the selected layer; other layers stay editable.
    }
    const next = shapes.map((shape, k) => (k === i ? { ...shape, [key]: !shape[key] } : shape));
    commit(next, indices, undefined, key === "hidden" ? "Toggle visibility" : "Toggle lock");
  }
  function renameShape(i, name) {
    const value = name.trim();
    const next = shapes.map((shape, k) => {
      if (k !== i) return shape;
      const copy = { ...shape };
      if (value) copy.name = value;
      else delete copy.name;
      return copy;
    });
    commit(next, indices, undefined, "Rename layer");
  }
  function saveVersion() {
    const version = {
      id: crypto.randomUUID(),
      name: "Version " + (versions.length + 1),
      time: Date.now(),
      shapes: clone(shapes),
      indices: [...indices],
    };
    const next = [...versions, version];
    draft.versions = next;
    draft.versionsDirty = true;
    setVersions(next);
    notify("Version saved");
  }
  function restoreSaved(version) {
    commit(clone(version.shapes), version.indices ?? [], undefined, "Restore " + version.name);
    notify("Restored " + version.name);
  }
  async function save() {
    if (saving || !shapes.length) return;
    setSaving(true);
    try {
      await onSave();
    } catch (reason) {
      setError(reason.message || "Unable to save SVG");
      setSaving(false);
    }
  }

  function exportMarkup() {
    const visible = shapes.filter((shape) => !shape.hidden);
    return visible.length ? writeDraft(doc, visible) : null;
  }
  function filename(extension) {
    const base = (targetName || "vector").replace(/[^\w\-]+/g, "-").replace(/^-+|-+$/g, "") || "vector";
    return base + "." + extension;
  }
  function download(blob, name) {
    const url = URL.createObjectURL(blob);
    const link = document.createElement("a");
    link.href = url;
    link.download = name;
    document.body.append(link);
    link.click();
    link.remove();
    setTimeout(() => URL.revokeObjectURL(url), 2000);
  }
  async function copySvg() {
    const markup = exportMarkup();
    if (!markup) {
      setError("There is no visible artwork to export.");
      return;
    }
    try {
      await navigator.clipboard.writeText(markup);
      notify("SVG copied");
    } catch {
      setError("Could not copy the SVG.");
    }
  }
  function downloadSvg() {
    const markup = exportMarkup();
    if (!markup) {
      setError("There is no visible artwork to export.");
      return;
    }
    download(new Blob([markup], { type: "image/svg+xml" }), filename("svg"));
    notify("SVG saved");
  }
  async function downloadPng(scale) {
    const markup = exportMarkup();
    if (!markup) {
      setError("There is no visible artwork to export.");
      return;
    }
    const url = URL.createObjectURL(new Blob([markup], { type: "image/svg+xml" }));
    try {
      const image = new Image();
      await new Promise((resolve, reject) => {
        image.onload = resolve;
        image.onerror = () => reject(Error("Could not render the PNG."));
        image.src = url;
      });
      const canvas = document.createElement("canvas");
      canvas.width = Math.max(1, Math.round(width * scale));
      canvas.height = Math.max(1, Math.round(height * scale));
      canvas.getContext("2d").drawImage(image, 0, 0, canvas.width, canvas.height);
      const blob = await new Promise((resolve) => canvas.toBlob(resolve, "image/png"));
      if (!blob) throw Error("Could not render the PNG.");
      download(blob, filename(scale === 1 ? "png" : "png@" + scale + "x"));
      notify("PNG saved at " + scale + "×");
    } catch (reason) {
      setError(reason.message || "Could not render the PNG.");
    } finally {
      URL.revokeObjectURL(url);
    }
  }

  function point(event) {
    const p = new DOMPoint(event.clientX, event.clientY).matrixTransform(
      board.current.getScreenCTM().inverse(),
    );
    const align = (v) => (snap ? Math.round(v / step) * step : round(v));
    return { x: clamp(align(p.x), x, x + width), y: clamp(align(p.y), y, y + height) };
  }
  function moveSelection(action, dx, dy) {
    const snapDistance = 6 / zoom;
    let guideX = null,
      guideY = null;
    if (!snap && action.primaryBox) {
      const b = action.primaryBox;
      const moving = [
        { key: "left", value: b.x + dx },
        { key: "center", value: b.x + b.width / 2 + dx },
        { key: "right", value: b.x + b.width + dx },
      ];
      const vertical = [
        { key: "top", value: b.y + dy },
        { key: "middle", value: b.y + b.height / 2 + dy },
        { key: "bottom", value: b.y + b.height + dy },
      ];
      let bestX = null,
        bestY = null;
      for (const [i, other] of Object.entries(bounds.current)) {
        if (action.targets.includes(Number(i))) continue;
        const linesX = [other.x, other.x + other.width / 2, other.x + other.width];
        const linesY = [other.y, other.y + other.height / 2, other.y + other.height];
        for (const m of moving)
          for (const line of linesX) {
            const delta = line - m.value;
            if (Math.abs(delta) <= snapDistance && (!bestX || Math.abs(delta) < Math.abs(bestX.delta)))
              bestX = { delta, line };
          }
        for (const m of vertical)
          for (const line of linesY) {
            const delta = line - m.value;
            if (Math.abs(delta) <= snapDistance && (!bestY || Math.abs(delta) < Math.abs(bestY.delta)))
              bestY = { delta, line };
          }
      }
      if (bestX) { dx += bestX.delta; guideX = bestX.line; }
      if (bestY) { dy += bestY.delta; guideY = bestY.line; }
    }
    action.moved = Math.abs(dx) > 1e-9 || Math.abs(dy) > 1e-9;
    setGuides(guideX == null && guideY == null ? null : { x: guideX, y: guideY });
    return action.before.map((shape, i) =>
      action.targets.includes(i) ? moved(shape, dx, dy) : shape,
    );
  }
  function start(event) {
    if (event.defaultPrevented || event.button !== 0 || drag.current || saving) return;
    if (vector.tool && vector.start(event)) return;
    event.preventDefault();
    board.current.focus();
    const p = point(event);
    const data = event.target.dataset;
    const handle = data.handle;
    const target = Number(data.index ?? -1);
    if (tool === "select") {
      if (handle) {
        const startBox = boxes[index] ?? bounds.current[index];
        if (indices.length !== 1 || !selected || selected.locked || !startBox) return;
        board.current.setPointerCapture(event.pointerId);
        drag.current = {
          id: event.pointerId, resize: true, handle, p, i: index,
          box: startBox, before: shapes, indices, index,
        };
        return;
      }
      if (target >= 0 && shapes[target] && !shapes[target].hidden) {
        let nextIndices;
        if (event.shiftKey) {
          nextIndices = indices.includes(target) ? indices.filter((i) => i !== target) : [...indices, target];
          setIndices(nextIndices);
          if (!nextIndices.includes(target)) return;
        } else {
          nextIndices = indices.includes(target) ? indices : [target];
          setIndices(nextIndices);
        }
        const targets = nextIndices.filter((i) => shapes[i] && !shapes[i].hidden && !shapes[i].locked);
        if (!targets.length) return;
        board.current.setPointerCapture(event.pointerId);
        drag.current = {
          id: event.pointerId, move: true, p, targets, before: shapes,
          indices: nextIndices, index: nextIndices.at(-1),
          primaryBox: bounds.current[target],
        };
        return;
      }
      const base = event.shiftKey ? indices : [];
      if (!event.shiftKey) setIndices([]);
      board.current.setPointerCapture(event.pointerId);
      drag.current = { id: event.pointerId, marquee: true, p, base };
      setMarquee({ x: p.x, y: p.y, width: 0, height: 0 });
      return;
    }
    // Pencil, line, rectangle and ellipse draw a new shape.
    const i = shapes.length;
    setIndices([i]);
    board.current.setPointerCapture(event.pointerId);
    drag.current = {
      id: event.pointerId, draw: true, p, i, tool,
      before: shapes, indices, index, d: "M" + p.x + " " + p.y,
    };
  }
  function move(event) {
    if (vector.move(event)) return;
    const action = drag.current;
    if (!action || action.id !== event.pointerId || action.vector) return;
    const end = point(event);
    const { p, before } = action;
    const dx = end.x - p.x,
      dy = end.y - p.y;
    if (action.marquee) {
      const box = {
        x: Math.min(p.x, end.x), y: Math.min(p.y, end.y),
        width: Math.abs(end.x - p.x), height: Math.abs(end.y - p.y),
      };
      action.box = box;
      setMarquee(box);
      return;
    }
    if (action.resize) {
      if (!action.next && !dx && !dy) return;
      const b = action.box;
      const left = action.handle.includes("w"),
        top = action.handle.includes("n");
      const next = before.slice();
      next[action.i] = resized(
        before[action.i], b,
        Math.max(unit / 10, b.width + (left ? -dx : dx)),
        Math.max(unit / 10, b.height + (top ? -dy : dy)),
        left ? b.x + b.width : b.x,
        top ? b.y + b.height : b.y,
      );
      action.next = next;
      setShapes(next);
      return;
    }
    if (action.move) {
      if (!action.moved && !dx && !dy) return;
      const next = moveSelection(action, dx, dy);
      action.next = next;
      setShapes(next);
      return;
    }
    if (action.draw) {
      if (!action.next && !dx && !dy) return;
      const coords = geometry(action.tool, p, end, action.d);
      if (coords.d) action.d = coords.d;
      const next = before.slice();
      next[action.i] = {
        type: action.tool,
        attrs: {
          fill: "none",
          stroke: dark ? "#ffffff" : "#18181b",
          strokeWidth: round(unit),
          strokeLinecap: "round",
          strokeLinejoin: "round",
          ...coords,
        },
      };
      action.empty = action.tool !== "path" && ((!dx && !dy) || (action.tool !== "line" && (!dx || !dy)));
      action.next = next;
      setShapes(next);
    }
  }
  function finish(event) {
    if (vector.finish(event)) return;
    const action = drag.current;
    if (!action || action.id !== event.pointerId || action.vector) return;
    drag.current = null;
    const accepted = event.type === "pointerup";
    if (action.marquee) {
      setMarquee(null);
      if (accepted && action.box && action.box.width + action.box.height > 0) {
        const b = action.box;
        const hit = shapes
          .map((shape, i) => {
            // The SVG engine box covers shapes the DOM box does not know yet.
            const box = bounds.current[i] ?? transformBox(boundsOfShape(shape), shape.attrs?.transform);
            return !shape.locked && !shape.hidden && boxesIntersect(box, b) ? i : -1;
          })
          .filter((i) => i >= 0);
        if (action.base.length) setIndices([...new Set([...action.base, ...hit])]);
        else setIndices(hit);
      }
      return;
    }
    if (action.resize || action.move) {
      setGuides(null);
      if (accepted && action.next && (action.moved || action.resize)) {
        const label = action.resize ? "Resize shape" : action.targets.length > 1 ? "Move shapes" : "Move shape";
        commit(action.next, action.indices ?? [action.i], { shapes: action.before, indices: action.indices ?? [action.i], index: action.index }, label);
      } else setShapes(action.before);
      return;
    }
    if (action.draw) {
      if (accepted && action.next && !action.empty) {
        const label = "Draw " + (allTools.find(([id]) => id === action.tool)?.[1] ?? "shape").toLowerCase();
        commit(action.next, [action.i], { shapes: action.before, indices: action.indices, index: action.index }, label);
        choose("select");
      } else {
        setShapes(action.before);
        setIndices(action.indices);
      }
    }
  }

  function zoomStep(factor) {
    const camera = manager.camera;
    camera.zoomTowardsPoint(camera.centerX, camera.centerY, camera.constrainZoom(zoom * factor));
  }

  React.useEffect(() => {
    function keyboard(event) {
      if (event.target.closest?.("input, textarea, [contenteditable=true]")) return;
      if (leaving || saving || drag.current) return;
      if (vector.key(event)) {
        event.preventDefault();
        event.stopPropagation();
        return;
      }
      event.stopPropagation();
      const key = event.key.toLowerCase();
      if (event.altKey && (key === "arrowleft" || key === "arrowright")) {
        onNavigate(key === "arrowleft" ? -1 : 1);
        event.preventDefault();
        return;
      }
      const shortcut = allTools.find(([, , k]) => k.toLowerCase() === key);
      if (event.ctrlKey || event.metaKey) {
        if (key === "z") restore(!event.shiftKey);
        else if (key === "y") restore(false);
        else if (key === "a") commitSelect(shapes.map((_, i) => i).filter((i) => !shapes[i].locked));
        else if (key === "c") copy();
        else if (key === "x") cut();
        else if (key === "v") paste();
        else if (key === "d") duplicate();
        else if (key === "g" && event.shiftKey) run("ungroup", {}, "Ungroup");
        else if (key === "g") run("group", {}, "Group");
        else if (key === "s" && event.shiftKey) {
          event.preventDefault();
          downloadSvg();
          return;
        } else return;
      } else if (key === "escape") {
        if (indices.length) setIndices([]);
        else onCancel();
      } else if (shortcut) pickTool(shortcut[0]);
      else if (selected && ["delete", "backspace"].includes(key)) remove();
      else if (indices.length && key.startsWith("arrow")) {
        const delta = (snap ? step : 1) * (event.shiftKey ? 10 : 1);
        if (indices.some((i) => shapes[i]?.locked)) return;
        const next = shapes.map((shape, i) =>
          indices.includes(i) && !shape.locked
            ? moved(
                shape,
                key === "arrowleft" ? -delta : key === "arrowright" ? delta : 0,
                key === "arrowup" ? -delta : key === "arrowdown" ? delta : 0,
              )
            : shape,
        );
        commit(next, indices, undefined, "Nudge shape");
      } else return;
      event.preventDefault();
    }
    window.addEventListener("keydown", keyboard, true);
    return () => window.removeEventListener("keydown", keyboard, true);
  });

  function numeric(label, value, change, min, max, disabled = false, suffix) {
    return (
      <PropertyInput
        letter={suffix ? undefined : label || undefined}
        aria-label={label}
        suffix={suffix}
        value={number(value)}
        disabled={disabled}
        allowArrowKeysChange
        onCommit={(value) => {
          if (value == null || String(value).trim() === "") return;
          const parsed = parseFloat(value);
          if (Number.isFinite(parsed)) change(clamp(parsed, min ?? -Infinity, max ?? Infinity));
        }}
      />
    );
  }
  function action(title, Icon, click, disabled = false, active = false) {
    return (
      <Button
        variant="ghost"
        size="icon"
        className="svg-icon-action"
        title={title}
        aria-label={title}
        aria-pressed={active || undefined}
        onClick={click}
        disabled={disabled}
      >
        <Icon className="size-3.5" />
      </Button>
    );
  }
  function cmd(label, click, disabled = false, title) {
    return (
      <PropertyButton className="svg-cmd" disabled={disabled} onClick={click} title={title ?? label}>
        {label}
      </PropertyButton>
    );
  }
  function choice(label, value, options, change) {
    return (
      <FieldLabel label={label}>
        <PropertySelect
          aria-label={label}
          value={value}
          options={options.map(([value, label]) => ({ value, label }))}
          onChange={change}
        />
      </FieldLabel>
    );
  }
  function paint(key, label) {
    const color = selected?.attrs[key];
    const enabled = color && color !== "none";
    return (
      <React.Fragment>
        <PropertyRow title={label}>
          {action((enabled ? "Remove " : "Add ") + label, enabled ? MinusIcon : PlusIcon, () =>
            patch({ [key]: enabled ? "none" : dark ? "#ffffff" : "#18181b" }),
            indices.some((i) => shapes[i]?.locked))}
        </PropertyRow>
        {enabled && (
          <ColorInput value={color} onChange={(next) => {
            if (typeof next === "string" && next !== color) patch({ [key]: next });
          }} />
        )}
      </React.Fragment>
    );
  }

  const attrs = selected?.attrs;
  const strokeWidth = Number(attrs?.strokeWidth ?? 1) || 1;
  const dash = attrs?.strokeDasharray
    ? String(attrs.strokeDasharray).trim().split(/[ ,]+/).map(Number)
    : null;
  const strokeStyle = !dash ? "solid" : dash[0] <= strokeWidth ? "dotted" : "dashed";
  function changeStrokeStyle(style) {
    if (style === "solid") patch({ strokeDasharray: undefined });
    else if (style === "dashed") patch({ strokeDasharray: round(strokeWidth * 4) + " " + round(strokeWidth * 2) });
    else patch({ strokeDasharray: "0 " + round(strokeWidth * 2), strokeLinecap: "round" });
  }
  const handleSize = 8 / zoom;
  const box = boxes[index] ?? bounds.current[index] ?? null;
  const single = indices.length === 1;
  const lockedSelection = indices.some((i) => shapes[i]?.locked);
  const canBoolean = indices.length >= 2;
  const timelineItems = [{ label: "Opened drawing" }, ...past, ...future.slice().reverse()];

  return (
    <div
      className={"svg-workspace" + (dark ? " is-dark" : "") + (leaving ? " is-leaving" : "")}
      onWheel={(e) => e.stopPropagation()}
      onPointerDown={(e) => e.stopPropagation()}
      onMouseDown={(e) => e.stopPropagation()}
      onDoubleClick={(e) => e.stopPropagation()}
    >
      <style>{css}</style>
      <section
        className="svg-panel"
        role="region"
        aria-label="Vector drawing"
        aria-busy={saving}
        inert={leaving}
      >
        {toolbarHost &&
          Dh.createPortal(
            <React.Fragment>
              {toolGroups.map((group) => {
                const members = group.tools.map((id) => toolInfo(id)).filter(Boolean);
                if (!members.length) return null;
                const active = members.some(([id]) => id === tool);
                const currentId = active ? tool : lastTools.current[group.id] ?? members[0][0];
                const [, label, shortcut, icon] = toolInfo(currentId) ?? members[0];
                return (
                  <div className="svg-tool-group" key={group.id}>
                    <ToolButton
                      label={label}
                      shortcut={shortcut}
                      icon={icon}
                      active={active}
                      onAction={() => pickTool(currentId)}
                    />
                    {members.length > 1 && (
                      <button
                        type="button"
                        className="svg-tool-more"
                        title={group.label + " tools"}
                        aria-label={group.label + " tools"}
                        aria-haspopup="menu"
                        aria-expanded={flyout === group.id}
                        onClick={(event) => {
                          if (flyout === group.id) {
                            setFlyout(null);
                            return;
                          }
                          const rect = event.currentTarget.getBoundingClientRect();
                          setFlyoutPos({
                            left: Math.min(rect.right + 10, window.innerWidth - 196),
                            top: Math.max(8, Math.min(rect.top - 4, window.innerHeight - 236)),
                          });
                          setFlyout(group.id);
                        }}
                      >
                        <ChevronDownIcon className="size-2" />
                      </button>
                    )}
                    {flyout === group.id && flyoutPos && Dh.createPortal(
                      <div className="svg-flyout" role="menu" aria-label={group.label + " tools"}
                        style={{ left: flyoutPos.left, top: flyoutPos.top }}>
                        {members.map(([id, name, key, Icon]) => (
                          <button
                            key={id}
                            type="button"
                            role="menuitemradio"
                            aria-checked={tool === id}
                            className={"svg-flyout-item" + (tool === id ? " is-active" : "")}
                            onClick={() => pickTool(id)}
                          >
                            <Icon className="size-3.5 shrink-0" />
                            <span className="min-w-0 flex-1 truncate text-left">{name}</span>
                            <kbd>{key}</kbd>
                          </button>
                        ))}
                      </div>,
                      document.body,
                    )}
                  </div>
                );
              })}
              <ToolButton
                label="Undo"
                shortcut="Ctrl+Z"
                icon={Undo2Icon}
                onAction={() => restore(true)}
                disabled={!past.length}
              />
              <ToolButton
                label="Redo"
                shortcut="Ctrl+Shift+Z"
                icon={Redo2Icon}
                onAction={() => restore(false)}
                disabled={!future.length}
              />
              <ToolButton
                label="Snap to grid"
                icon={Grid3x3Icon}
                active={snap}
                onAction={() => setSnap(!snap)}
              />
              <ToolButton
                label="Switch canvas contrast"
                icon={SunMoonIcon}
                active={contrast}
                onAction={() => setContrast(!contrast)}
              />
            </React.Fragment>,
            toolbarHost,
          )}
        <div className="svg-main">
          <div className="svg-stage">
            <div className="svg-artboard" ref={stage}>
              <svg
                ref={board}
                tabIndex={0}
                aria-label="SVG drawing canvas"
                style={{
                  ...boardStyle,
                  cursor: tool === "select" ? "default" : "crosshair",
                }}
                viewBox={[x, y, width, height].join(" ")}
                onPointerDown={start}
                onPointerMove={move}
                onPointerUp={finish}
                onPointerCancel={finish}
                onLostPointerCapture={finish}
              >
                <defs>
                  <pattern
                    id={gridId}
                    patternUnits="userSpaceOnUse"
                    width={step}
                    height={step}
                    patternTransform={"translate(" + -step / 2 + " " + -step / 2 + ")"}
                  >
                    <circle cx={step / 2} cy={step / 2} r={1 / zoom} fill="currentColor"
                      opacity={clamp((zoom - 0.5) / 4, 0.15, 1)} />
                  </pattern>
                  <clipPath id={gridId + "-bounds"}>
                    <rect x={x} y={y} width={width} height={height} />
                  </clipPath>
                  {shapes.map((shape, i) => {
                    const gradient = shape.gradient;
                    if (gradient?.type !== "linear" || shape.hidden) return null;
                    return (
                      <linearGradient key={i} id={gridId + "-g" + i} gradientUnits="userSpaceOnUse"
                        x1={gradient.from[0]} y1={gradient.from[1]} x2={gradient.to[0]} y2={gradient.to[1]}>
                        {gradient.stops.map((stop, k) => (
                          <stop key={k} offset={stop.offset} stopColor={stop.color} />
                        ))}
                      </linearGradient>
                    );
                  })}
                </defs>
                <g clipPath={"url(#" + gridId + "-bounds)"}>
                  <rect
                    x={x}
                    y={y}
                    width={width}
                    height={height}
                    fill={"url(#" + gridId + ")"}
                    pointerEvents="none"
                  />
                  {shapes.map((shape, i) => {
                    const display = vector.live?.[i] ?? shape;
                    if (display.hidden) return null;
                    const shapeAttrs = display.gradient?.type === "linear"
                      ? { ...display.attrs, fill: "url(#" + gridId + "-g" + i + ")" }
                      : display.attrs;
                    return (
                      <g key={i} ref={(element) => {
                        if (element) nodeRefs.current.set(i, element);
                        else nodeRefs.current.delete(i);
                      }}>
                        {React.createElement(display.type, {
                          ...shapeAttrs,
                          "data-index": i,
                          style: { cursor: tool === "select" ? "move" : "crosshair" },
                        })}
                      </g>
                    );
                  })}
                  {vector.overlay}
                </g>
                {indices.map((i) => {
                  const b = boxes[i];
                  if (!b) return null;
                  return (
                    <rect key={i} x={b.x} y={b.y} width={b.width} height={b.height} fill="none"
                      stroke="var(--accent-active)" strokeWidth={1.25 / zoom} pointerEvents="none" />
                  );
                })}
                {single && box && selected && tool === "select" && !selected.locked && (
                  <g stroke="var(--accent-active)" strokeWidth={1.25 / zoom} fill="white">
                    {["nw", "ne", "sw", "se"].map((h) => (
                      <rect
                        key={h}
                        data-handle={h}
                        style={{ cursor: h + "-resize" }}
                        width={handleSize}
                        height={handleSize}
                        x={box.x + (h.includes("e") ? box.width : 0) - handleSize / 2}
                        y={box.y + (h.includes("s") ? box.height : 0) - handleSize / 2}
                      />
                    ))}
                  </g>
                )}
                {guides?.x != null && (
                  <line x1={guides.x} y1={y} x2={guides.x} y2={y + height} stroke="var(--accent-active)"
                    strokeWidth={1 / zoom} strokeDasharray={3 / zoom + " " + 3 / zoom} pointerEvents="none" />
                )}
                {guides?.y != null && (
                  <line x1={x} y1={guides.y} x2={x + width} y2={guides.y} stroke="var(--accent-active)"
                    strokeWidth={1 / zoom} strokeDasharray={3 / zoom + " " + 3 / zoom} pointerEvents="none" />
                )}
                {marquee && (
                  <rect x={marquee.x} y={marquee.y} width={marquee.width} height={marquee.height}
                    fill="color-mix(in srgb, var(--accent-active) 12%, transparent)"
                    stroke="var(--accent-active)" strokeWidth={1 / zoom} pointerEvents="none" />
                )}
              </svg>
            </div>
            {vector.hint && <p className="svg-hint">{vector.hint}</p>}
            <div className="svg-zoom" onPointerDown={(e) => e.stopPropagation()}>
              {action("Zoom out", ZoomOutIcon, () => zoomStep(1 / 1.25))}
              <span className="svg-zoom-value">{Math.round(zoom * 100)}%</span>
              {action("Zoom in", ZoomInIcon, () => zoomStep(1.25))}
              {action("Fit artwork", ScanIcon, fit)}
            </div>
          </div>
        </div>
        {inspectorHost && Dh.createPortal(
          <div inert={leaving} aria-busy={saving}>
            <PropertyGroup>
              <div className="svg-head">
                <div className="svg-head-info">
                  <span className="svg-head-title">{targetName || "Vector"}</span>
                  <span className="svg-head-size">
                    {number(width)} × {number(height)}
                    {indices.length > 1 ? " · " + indices.length + " selected" : ""}
                  </span>
                </div>
                <div className="svg-pills">
                  <div className="svg-pill" role="group" aria-label="Vectors">
                    <button type="button" className="svg-pill-button" title="Previous vector"
                      aria-label="Previous vector" disabled={!hasPrevious || saving}
                      onClick={() => onNavigate(-1)}>
                      <ChevronLeftIcon className="size-3.5" />
                    </button>
                    <button type="button" className="svg-pill-button" title="Next vector"
                      aria-label="Next vector" disabled={!hasNext || saving}
                      onClick={() => onNavigate(1)}>
                      <ChevronRightIcon className="size-3.5" />
                    </button>
                  </div>
                  <div className="svg-pill">
                    <button type="button" className="svg-pill-button" title="New vector"
                      aria-label="New vector" disabled={leaving || saving} onClick={onNew}>
                      <PlusIcon className="size-3.5" />
                    </button>
                    <button type="button" className="svg-pill-button" title="Presets"
                      aria-label="Presets" aria-expanded={presetOpen}
                      onClick={() => setPresetOpen(!presetOpen)}>
                      <ImagePlusIcon className="size-3.5" />
                    </button>
                  </div>
                </div>
              </div>
              {presetOpen && (
                <div className="svg-menu" role="menu">
                  <button type="button" role="menuitem" className="svg-menu-item" disabled={saving}
                    onClick={() => { setPresetOpen(false); onNew(); }}>
                    <PlusIcon className="size-3.5" /> Blank 24 × 24
                  </button>
                  <button type="button" role="menuitem" className="svg-menu-item" disabled={saving}
                    onClick={() => { setPresetOpen(false); onLandscape(); }}>
                    <ImagePlusIcon className="size-3.5" /> Landscape preset
                  </button>
                </div>
              )}
              <div className="svg-actions">
                <Button size="sm" variant="ghost" className="svg-cancel" disabled={saving} onClick={onCancel}>
                  Cancel
                </Button>
                <PropertyButton variant={1} disabled={!shapes.length || saving} onClick={save}>
                  {saving ? "Saving…" : "Done"}
                </PropertyButton>
              </div>
              <ToggleGroup>
                <ToolbarToggle tooltip="Properties" active={!historyOpen} onClick={() => showHistory(false)}>
                  Properties
                </ToolbarToggle>
                <ToolbarToggle tooltip="Editing history" active={historyOpen} onClick={() => showHistory(true)}>
                  History
                </ToolbarToggle>
              </ToggleGroup>
            </PropertyGroup>
            {historyOpen ? (
              <React.Fragment>
                <PropertyGroup>
                  <PropertyRow title={"Saved versions · " + versions.length}>
                    <div className="svg-inline">
                      <PropertyButton className="svg-cmd" onClick={saveVersion} disabled={saving} title="Save a named version with the document">
                        Save version
                      </PropertyButton>
                    </div>
                  </PropertyRow>
                  {versions.length === 0 && <p className="svg-empty">No saved versions yet. Save a version to keep it with the document.</p>}
                  <div className="svg-history">
                    {versions.slice().reverse().map((version) => (
                      <PropertyButton key={version.id} className="min-w-0 justify-between"
                        onClick={() => restoreSaved(version)} disabled={saving} title={"Restore " + version.name}>
                        <span className="min-w-0 truncate">{version.name}</span>
                        <time>{new Date(version.time).toLocaleTimeString([], { hour: "numeric", minute: "2-digit" })}</time>
                      </PropertyButton>
                    ))}
                  </div>
                </PropertyGroup>
                <PropertyGroup>
                  <PropertyRow title={`History · ${past.length + future.length + 1}`} />
                  <div className="svg-history">
                    {timelineItems.map((edit, position) => (
                      <PropertyButton key={position}
                        className="min-w-0 justify-between"
                        aria-current={position === past.length ? "step" : undefined}
                        onClick={() => restoreVersion(position)} disabled={saving}
                        title="Restore this step as a new edit">
                        <span className="min-w-0 truncate">{edit.label}</span>
                        {edit.time && <time>{new Date(edit.time).toLocaleTimeString([], {
                          hour: "numeric", minute: "2-digit", second: "2-digit",
                        })}</time>}
                      </PropertyButton>
                    )).reverse()}
                  </div>
                </PropertyGroup>
              </React.Fragment>
            ) : <React.Fragment>
              {!selected && (
                <PropertyGroup>
                  <p className="svg-empty">
                    {shapes.length
                      ? "Select a shape on the canvas or in the layer list to edit it."
                      : "Drag on the dotted canvas to draw your first shape."}
                  </p>
                </PropertyGroup>
              )}
              {vector.controls && (
                <PropertyGroup>
                  <PropertyRow title={(allTools.find(([id]) => id === tool)?.[1] ?? "Tool") + " options"} />
                  {vector.controls}
                </PropertyGroup>
              )}
              {selected && single && boxes[index] && (
                <PropertyGroup>
                  <PropertyRow title="Transform">
                    <div className="svg-inline">
                      {action(
                        ratio ? "Unlock aspect ratio" : "Lock aspect ratio",
                        LinkIcon,
                        () => setRatio(!ratio),
                        selected.locked,
                        ratio,
                      )}
                      {action("Duplicate", CopyIcon, duplicate, lockedSelection)}
                      {action("Delete", TrashIcon, remove, lockedSelection)}
                    </div>
                  </PropertyRow>
                  <PropertySection>
                    {numeric("X", boxes[index].x, (v) => commit(shapes.map((s, i) => i === index ? moved(s, v - boxes[index].x, 0) : s), indices, undefined, "Move shape"), undefined, undefined, selected.locked)}
                    {numeric("Y", boxes[index].y, (v) => commit(shapes.map((s, i) => i === index ? moved(s, 0, v - boxes[index].y) : s), indices, undefined, "Move shape"), undefined, undefined, selected.locked)}
                    {numeric(
                      "W",
                      boxes[index].width,
                      (v) =>
                        commit(shapes.map((s, i) => i === index ? resized(s, boxes[index], v, ratio && boxes[index].width ? (boxes[index].height * v) / boxes[index].width : boxes[index].height) : s), indices, undefined, "Resize shape"),
                      0.001, undefined, selected.locked || !boxes[index].width,
                    )}
                    {numeric(
                      "H",
                      boxes[index].height,
                      (v) =>
                        commit(shapes.map((s, i) => i === index ? resized(s, boxes[index], ratio && boxes[index].height ? (boxes[index].width * v) / boxes[index].height : boxes[index].width, v) : s), indices, undefined, "Resize shape"),
                      0.001, undefined, selected.locked || !boxes[index].height,
                    )}
                  </PropertySection>
                </PropertyGroup>
              )}
              {selected && (
                <React.Fragment>
                  <PropertyGroup>
                    <PropertyRow title={indices.length > 1 ? "Appearance · " + indices.length + " shapes" : "Appearance"}>
                      <div className="svg-inline">
                        {action("Copy style", CopyIcon, copyStyle, false)}
                        {action("Paste style", ClipboardPasteIcon, pasteStyle, !copiedStyle.current || lockedSelection)}
                      </div>
                    </PropertyRow>
                    {paint("fill", "Fill")}
                    {paint("stroke", "Stroke")}
                    {attrs.stroke && attrs.stroke !== "none" && (
                      <React.Fragment>
                        <FieldLabel label="Weight">
                          {numeric("Weight", Number(attrs.strokeWidth ?? 1), (v) => patch({ strokeWidth: v }), 0, undefined, lockedSelection, "px")}
                        </FieldLabel>
                        {choice("Cap", attrs.strokeLinecap ?? "butt",
                          [["butt", "Flat"], ["round", "Round"], ["square", "Square"]],
                          (v) => patch({ strokeLinecap: v }))}
                        {choice("Join", attrs.strokeLinejoin ?? "miter",
                          [["miter", "Miter"], ["round", "Round"], ["bevel", "Bevel"]],
                          (v) => patch({ strokeLinejoin: v }))}
                        {choice("Line", strokeStyle,
                          [["solid", "Solid"], ["dashed", "Dashed"], ["dotted", "Dotted"]],
                          changeStrokeStyle)}
                      </React.Fragment>
                    )}
                    <FieldLabel label="Opacity">
                      {numeric("Opacity", Number(attrs.opacity ?? 1) * 100, (v) => patch({ opacity: v / 100 }), 0, 100, lockedSelection, "%")}
                    </FieldLabel>
                    {single && selected.type === "path" &&
                      choice("Fill rule", attrs.fillRule === "evenodd" ? "evenodd" : "nonzero",
                        [["nonzero", "Nonzero"], ["evenodd", "Even-odd"]],
                        (v) => patch({ fillRule: v }))}
                  </PropertyGroup>
                  <PropertyGroup>
                    <PropertyRow title="Arrange" />
                    <PropertySection className="svg-cmd-grid">
                      {cmd("Rotate left", () => run("rotate", { degrees: -90 }, "Rotate shape"), lockedSelection, "Rotate 90° left")}
                      {cmd("Rotate right", () => run("rotate", { degrees: 90 }, "Rotate shape"), lockedSelection, "Rotate 90° right")}
                      {cmd("Flip H", () => run("flipX", {}, "Flip horizontally"), lockedSelection, "Flip horizontally")}
                      {cmd("Flip V", () => run("flipY", {}, "Flip vertically"), lockedSelection, "Flip vertically")}
                      {cmd("Left", () => run("align", { edge: "left" }, "Align left"), indices.length < 2 || lockedSelection)}
                      {cmd("Center", () => run("align", { edge: "centerX" }, "Align center"), indices.length < 2 || lockedSelection)}
                      {cmd("Right", () => run("align", { edge: "right" }, "Align right"), indices.length < 2 || lockedSelection)}
                      {cmd("Top", () => run("align", { edge: "top" }, "Align top"), indices.length < 2 || lockedSelection)}
                      {cmd("Middle", () => run("align", { edge: "centerY" }, "Align middle"), indices.length < 2 || lockedSelection)}
                      {cmd("Bottom", () => run("align", { edge: "bottom" }, "Align bottom"), indices.length < 2 || lockedSelection)}
                      {cmd("Distribute H", () => run("align", { edge: "distributeX" }, "Distribute horizontally"), indices.length < 3 || lockedSelection)}
                      {cmd("Distribute V", () => run("align", { edge: "distributeY" }, "Distribute vertically"), indices.length < 3 || lockedSelection)}
                      {cmd("Group", () => run("group", {}, "Group shapes"), indices.length < 2 || lockedSelection, "Group selection (Ctrl+G)")}
                      {cmd("Ungroup", () => run("ungroup", {}, "Ungroup shapes"), !selected.group || lockedSelection, "Ungroup (Ctrl+Shift+G)")}
                    </PropertySection>
                    <PropertyRow title="Paths" />
                    <PropertySection className="svg-cmd-grid">
                      {cmd("Union", () => run("union", {}, "Union paths"), !canBoolean || lockedSelection)}
                      {cmd("Subtract", () => run("subtract", {}, "Subtract paths"), !canBoolean || lockedSelection)}
                      {cmd("Intersect", () => run("intersect", {}, "Intersect paths"), !canBoolean || lockedSelection)}
                      {cmd("Exclude", () => run("exclude", {}, "Exclude overlap"), !canBoolean || lockedSelection)}
                      {cmd("Divide", () => run("divide", {}, "Divide paths"), !canBoolean || lockedSelection)}
                      {cmd("Join", () => run("join", {}, "Join paths"), lockedSelection)}
                      {cmd("Split", () => run("split", {}, "Split path"), lockedSelection)}
                      {cmd("Close", () => run("close", {}, "Close path"), lockedSelection)}
                      {cmd("Reverse", () => run("reverse", {}, "Reverse path"), lockedSelection)}
                      {cmd("Simplify", () => run("simplify", {}, "Simplify path"), lockedSelection)}
                      {cmd("To path", () => run("convert", {}, "Convert to path"), lockedSelection)}
                      {cmd("Outline stroke", () => run("outline", {}, "Outline stroke"), lockedSelection)}
                      {cmd("Flatten", () => run("flatten", {}, "Flatten paths"), lockedSelection)}
                    </PropertySection>
                  </PropertyGroup>
                </React.Fragment>
              )}
              <PropertyGroup>
                <PropertyRow title={"Layers · " + shapes.length}>
                  <div className="svg-inline">
                    {action("Send to back", SendToBackIcon, () => arrange(0), !selected || index <= 0)}
                    {action("Move down", ChevronDownIcon, () => moveLayer(-1), !selected || index <= 0)}
                    {action("Move up", ChevronUpIcon, () => moveLayer(1), !selected || index >= shapes.length - 1)}
                    {action("Bring to front", BringToFrontIcon, () => arrange(shapes.length - 1), !selected || index === shapes.length - 1)}
                  </div>
                </PropertyRow>
                {shapes.map((shape, i) => {
                  const [, fallback, , Icon] = allTools.find(([id]) => id === shape.type) ?? allTools[0];
                  const display = shape.name || (shape.type === "path" ? "Path" : fallback) + " " + (i + 1);
                  const color = shape.attrs.fill && shape.attrs.fill !== "none" ? shape.attrs.fill
                    : shape.attrs.stroke && shape.attrs.stroke !== "none" ? shape.attrs.stroke : null;
                  if (renaming === i)
                    return (
                      <input key={i} className="svg-rename" autoFocus defaultValue={display}
                        aria-label="Layer name"
                        onFocus={(event) => event.currentTarget.select()}
                        onBlur={(event) => { renameShape(i, event.target.value); setRenaming(-1); }}
                        onKeyDown={(event) => {
                          if (event.key === "Enter") event.currentTarget.blur();
                          if (event.key === "Escape") setRenaming(-1);
                        }} />
                    );
                  return (
                    <div key={i} className={"svg-layer-row" + (indices.includes(i) ? " is-selected" : "")}>
                      <button type="button" className="svg-layer" aria-pressed={indices.includes(i)}
                        onClick={(event) => {
                          if (event.shiftKey) {
                            select(indices.includes(i) ? indices.filter((k) => k !== i) : [...indices, i]);
                          } else select([i]);
                          choose("select");
                        }}
                        onDoubleClick={() => setRenaming(i)}>
                        <Icon className="size-3.5 shrink-0" />
                        <span className="min-w-0 flex-1 truncate text-left">{display}</span>
                        <span className="svg-swatch" style={{ background: shape.gradient ? "linear-gradient(90deg," + shape.gradient.stops.map(s => s.color).join(",") + ")" : color || "transparent" }}
                          title={color || "No fill"} />
                      </button>
                      <button type="button" className="svg-layer-toggle" title={shape.locked ? "Unlock layer" : "Lock layer"}
                        aria-label={shape.locked ? "Unlock layer" : "Lock layer"} aria-pressed={!!shape.locked}
                        onClick={() => toggleShape(i, "locked")}>
                        <LockIcon className="size-3" />
                      </button>
                      <button type="button" className="svg-layer-toggle" title={shape.hidden ? "Show layer" : "Hide layer"}
                        aria-label={shape.hidden ? "Show layer" : "Hide layer"} aria-pressed={!!shape.hidden}
                        onClick={() => toggleShape(i, "hidden")}>
                        {shape.hidden ? <EyeOffIcon className="size-3" /> : <EyeIcon className="size-3" />}
                      </button>
                    </div>
                  );
                }).reverse()}
              </PropertyGroup>
              <PropertyGroup>
                <PropertyRow title="Export" />
                <PropertySection className="svg-cmd-grid">
                  {cmd("Copy SVG", copySvg)}
                  {cmd("Download SVG", downloadSvg)}
                  {cmd("PNG 1×", () => downloadPng(1))}
                  {cmd("PNG 2×", () => downloadPng(2))}
                  {cmd("PNG 4×", () => downloadPng(4))}
                </PropertySection>
                <p className="svg-empty">Exports include visible artwork only. Hidden layers are left out.</p>
              </PropertyGroup>
            </React.Fragment>}
          </div>,
          inspectorHost,
        )}
        {error && <p role="alert">{error}</p>}
        {notice && <p className="svg-notice" role="status">{notice}</p>}
      </section>
    </div>
  );
}
