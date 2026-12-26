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
  SparklesIcon,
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
} from "../runtime.js";
import css from "./SvgEditor.css";
import { useSvgCamera } from "./svg-camera.js";

const tools = [
  ["select", "Select", "V", SquareMousePointerIcon],
  ["path", "Pencil", "P", PencilIcon],
  ["line", "Line", "L", MinusIcon],
  ["rect", "Rectangle", "R", SquareIcon],
  ["ellipse", "Ellipse", "O", CircleIcon],
];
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
const round = (n) => Math.round(n * 1000) / 1000;
const clamp = (n, min, max) => Math.min(max, Math.max(min, n));
const number = (n) => Number(n.toFixed(2));

// The scene adapter provides flat paths. Never mount document markup in the editor.
function readDraft(source) {
  const svg = new DOMParser().parseFromString(source, "image/svg+xml").documentElement;
  const [x, y, width, height] = (svg.getAttribute("viewBox") || "0 0 24 24").split(/[ ,]+/).map(Number);
  const shapes = Array.from(svg.querySelectorAll("path"), (path) => {
    const attrs = { fill: "#000000", stroke: "none" };
    for (const [key, name] of Object.entries(attributes)) {
      const value = path.getAttribute(name);
      if (
        value &&
        (!["fill", "stroke"].includes(key) || value === "none" || CSS.supports("color", value))
      )
        attrs[key] = value;
    }
    return { type: "path", attrs };
  });
  return { x, y, width, height, shapes };
}

function writeDraft({ x, y, width, height }, shapes) {
  const ns = "http://www.w3.org/2000/svg";
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", [x, y, width, height].join(" "));
  svg.setAttribute("width", width);
  svg.setAttribute("height", height);
  for (const { type, attrs } of shapes) {
    const shape = document.createElementNS(ns, type);
    for (const [key, value] of Object.entries(attrs)) shape.setAttribute(attributes[key] || key, value);
    svg.append(shape);
  }
  return new XMLSerializer().serializeToString(svg);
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
  inspectorHost, targetName, hasPrevious, hasNext, onNavigate, onNew, onLandscape, onOpenAgent,
}) {
  const [doc] = React.useState(() => (draft.document ??= readDraft(initialSvg)));
  const { x, y, width, height } = doc;
  const { stage, boardStyle, zoom, fit, spacing } = useSvgCamera(draft, width, height);
  const unit = Math.max(width, height) / 24;
  const step = spacing;
  const [past, setPast] = React.useState(draft.state?.past ?? []);
  const [future, setFuture] = React.useState(draft.state?.future ?? []);
  const [shapes, setShapes] = React.useState(draft.state?.shapes ?? doc.shapes);
  const [index, select] = React.useState(draft.state?.index ?? shapes.length - 1);
  const [historyOpen, setHistoryOpen] = React.useState(draft.session.historyOpen ?? false);
  const [tool, choose] = React.useState(shapes.length ? "select" : "path");
  const [snap, setSnap] = React.useState(false);
  const [contrast, setContrast] = React.useState(false);
  const [ratio, setRatio] = React.useState(false);
  const dark = (draft.manager.colorScheme === "dark") !== contrast;
  const [box, setBox] = React.useState(null);
  const [saving, setSaving] = React.useState(false);
  const [error, setError] = React.useState("");
  const board = React.useRef(null),
    selection = React.useRef(null),
    drag = React.useRef(null);
  const selected = shapes[index];
  const gridId = React.useId().replace(/:/g, "");
  const [agentId] = React.useState(() => crypto.randomUUID());
  React.useLayoutEffect(() => {
    const manager = draft.manager;
    const active = {
      id: agentId, width, height, shapes, index,
      ready: () => !leaving && !saving && !drag.current && draft.session.active === draft,
      apply(next, nextIndex) {
        manager.vectorDraft = undefined;
        commit(next, nextIndex, { shapes, index }, "Agent edit");
        choose("select");
      },
    };
    manager.vectorDraft = active;
    return () => {
      if (manager.vectorDraft === active) manager.vectorDraft = undefined;
    };
  }, [draft, agentId, width, height, shapes, index, saving, leaving]);

  function showHistory(open) {
    draft.session.historyOpen = open;
    setHistoryOpen(open);
  }
  React.useLayoutEffect(() => {
    setBox(selection.current?.getBBox() || null);
  }, [selected, index, tool]);

  React.useLayoutEffect(() => {
    if (drag.current) return;
    draft.state = { past, future, shapes, index };
    draft.output = !draft.node || shapes !== doc.shapes ? writeDraft(doc, shapes) : undefined;
  }, [draft, doc, past, future, shapes, index]);

  function commit(next, nextIndex = index, before = { shapes, index }, label = "Edit shape") {
    const edit = { before, after: { shapes: next, index: nextIndex }, label, time: Date.now() };
    setPast((history) => [...history.slice(-79), edit]);
    setFuture([]);
    setShapes(next);
    select(nextIndex);
    setError("");
  }
  function restore(undo) {
    const stack = undo ? past : future;
    if (!stack.length || drag.current) return;
    const edit = stack[stack.length - 1];
    const next = undo ? edit.before : edit.after;
    (undo ? setPast : setFuture)(stack.slice(0, -1));
    (undo ? setFuture : setPast)((history) => [...history, edit]);
    setShapes(next.shapes);
    select(next.index);
  }
  function restoreVersion(position) {
    const timeline = [...past, ...future.slice().reverse()];
    const next = position === 0 ? timeline[0]?.before : timeline[position - 1]?.after;
    if (!next || position === past.length) return;
    setPast(timeline.slice(0, position));
    setFuture(timeline.slice(position).reverse());
    setShapes(next.shapes);
    select(next.index);
  }

  function replace(shape, label) {
    commit(shapes.map((item, i) => (i === index ? shape : item)), index, undefined, label);
  }
  function patch(attrs) {
    const next = { ...selected.attrs, ...attrs };
    for (const [key, value] of Object.entries(attrs)) if (value === undefined) delete next[key];
    replace({ ...selected, attrs: next }, "Change appearance");
  }
  function arrange(target) {
    const next = shapes.filter((_, i) => i !== index);
    next.splice(target, 0, selected);
    commit(next, target, undefined, "Reorder layer");
  }
  function remove() {
    commit(
      shapes.filter((_, i) => i !== index),
      Math.min(index, shapes.length - 2),
      undefined,
      "Delete shape",
    );
  }
  function duplicate() {
    const offset = Math.min(step, unit);
    commit([...shapes, moved(selected, offset, offset)], shapes.length, undefined, "Duplicate shape");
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
  function point(event) {
    const p = new DOMPoint(event.clientX, event.clientY).matrixTransform(
      board.current.getScreenCTM().inverse(),
    );
    const align = (v) => (snap ? Math.round(v / step) * step : round(v));
    return { x: clamp(align(p.x), x, x + width), y: clamp(align(p.y), y, y + height) };
  }
  function start(event) {
    if (event.defaultPrevented || event.button !== 0 || drag.current || saving) return;
    event.preventDefault();
    board.current.focus();
    const p = point(event);
    const handle = event.target.dataset.handle;
    const i =
      tool === "select" ? (handle ? index : Number(event.target.dataset.index ?? -1)) : shapes.length;
    select(i);
    if (i < 0) return;
    board.current.setPointerCapture(event.pointerId);
    drag.current = {
      id: event.pointerId,
      p,
      i,
      handle,
      box,
      before: shapes,
      index,
      d: "M" + p.x + " " + p.y,
    };
  }
  function move(event) {
    const action = drag.current;
    if (!action || action.id !== event.pointerId) return;
    const { p, i, before, handle, box: b } = action;
    const end = point(event);
    const dx = end.x - p.x,
      dy = end.y - p.y;
    if (!action.next && !dx && !dy) return;
    const next = [...before];
    if (handle) {
      const left = handle.includes("w"),
        top = handle.includes("n");
      next[i] = resized(
        before[i],
        b,
        Math.max(unit / 10, b.width + (left ? -dx : dx)),
        Math.max(unit / 10, b.height + (top ? -dy : dy)),
        left ? b.x + b.width : b.x,
        top ? b.y + b.height : b.y,
      );
    } else if (tool === "select") {
      next[i] = moved(before[i], dx, dy);
    } else {
      const coords = geometry(tool, p, end, action.d);
      if (coords.d) action.d = coords.d;
      next[i] = {
        type: tool,
        attrs: {
          fill: "none",
          stroke: dark ? "#ffffff" : "#18181b",
          strokeWidth: round(unit),
          strokeLinecap: "round",
          strokeLinejoin: "round",
          ...coords,
        },
      };
      action.empty = tool !== "path" && ((!dx && !dy) || (tool !== "line" && (!dx || !dy)));
    }
    action.next = next;
    setShapes(next);
  }
  function finish(event) {
    const action = drag.current;
    if (!action || action.id !== event.pointerId) return;
    drag.current = null;
    if (event.type === "pointerup" && action.next && !action.empty) {
      const label = tool === "select"
        ? (action.handle ? "Resize shape" : "Move shape")
        : "Draw " + (tools.find(([id]) => id === tool)?.[1] ?? "shape").toLowerCase();
      commit(action.next, action.i, { shapes: action.before, index: action.index }, label);
      choose("select");
    } else {
      setShapes(action.before);
      if (action.i >= action.before.length) select(action.index);
    }
  }

  React.useEffect(() => {
    function keyboard(event) {
      if (event.target.closest?.("input, textarea, [contenteditable=true]")) return;
      if (leaving || saving || drag.current) return;
      event.stopPropagation();
      const key = event.key.toLowerCase();
      if (event.altKey && (key === "arrowleft" || key === "arrowright")) {
        onNavigate(key === "arrowleft" ? -1 : 1);
        event.preventDefault();
        return;
      }
      const shortcut = tools.find(([, , k]) => k.toLowerCase() === key);
      if (event.ctrlKey || event.metaKey) {
        if (key === "z") restore(!event.shiftKey);
        else if (key === "y") restore(false);
        else if (key === "d" && selected) duplicate();
        else return;
      } else if (key === "escape") onCancel();
      else if (shortcut) choose(shortcut[0]);
      else if (selected && ["delete", "backspace"].includes(key)) remove();
      else if (selected && key.startsWith("arrow")) {
        const delta = (snap ? step : 1) * (event.shiftKey ? 10 : 1);
        replace(
          moved(
            selected,
            key === "arrowleft" ? -delta : key === "arrowright" ? delta : 0,
            key === "arrowup" ? -delta : key === "arrowdown" ? delta : 0,
          ),
        );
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
    const color = selected.attrs[key];
    const enabled = color && color !== "none";
    return (
      <React.Fragment>
        <PropertyRow title={label}>
          {action((enabled ? "Remove " : "Add ") + label, enabled ? MinusIcon : PlusIcon, () =>
            patch({ [key]: enabled ? "none" : dark ? "#ffffff" : "#18181b" }))}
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
              {tools.map(([id, label, shortcut, icon]) => (
                <ToolButton
                  key={id}
                  label={label}
                  shortcut={shortcut}
                  icon={icon}
                  active={tool === id}
                  onAction={() => choose(id)}
                />
              ))}
              <ToolButton
                label="Undo"
                icon={Undo2Icon}
                onAction={() => restore(true)}
                disabled={!past.length}
              />
              <ToolButton
                label="Redo"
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
              <ToolButton label="New vector" icon={FilePlusIcon} onAction={onNew} disabled={leaving || saving} />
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
                    <circle cx={step / 2} cy={step / 2} r={1 / zoom} fill="currentColor" />
                  </pattern>
                  <clipPath id={gridId + "-bounds"}>
                    <rect x={x} y={y} width={width} height={height} />
                  </clipPath>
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
                  {shapes.map(({ type, attrs }, i) => (
                    <g key={i} ref={index === i ? selection : null}>
                      {React.createElement(type, {
                        ...attrs,
                        "data-index": i,
                        style: { cursor: tool === "select" ? "move" : "crosshair" },
                      })}
                    </g>
                  ))}
                </g>
                {box && selected && tool === "select" && (
                  <g stroke="var(--accent-active)" strokeWidth={1.25 / zoom} fill="white">
                    <rect
                      x={box.x}
                      y={box.y}
                      width={box.width}
                      height={box.height}
                      fill="none"
                      pointerEvents="none"
                    />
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
              </svg>
            </div>
          </div>
        </div>
        {inspectorHost && Dh.createPortal(
          <div inert={leaving} aria-busy={saving}>
            <PropertyGroup>
              <div className="svg-head">
                <div className="svg-head-info">
                  <span className="svg-head-title">{targetName || "Vector"}</span>
                  <span className="svg-head-size">{number(width)} × {number(height)}</span>
                </div>
                <div className="svg-inline">
                  {action("Previous vector", ChevronLeftIcon, () => onNavigate(-1), !hasPrevious || saving)}
                  {action("Next vector", ChevronRightIcon, () => onNavigate(1), !hasNext || saving)}
                </div>
              </div>
              <div className="svg-actions">
                <div className="svg-inline">
                  {action("Fit", ScanIcon, fit)}
                  {action("Landscape preset", ImagePlusIcon, onLandscape, saving)}
                  {onOpenAgent && action("Ask agent", SparklesIcon, () => onOpenAgent())}
                </div>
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
              <PropertyGroup>
                <PropertyRow title={`History · ${past.length + future.length + 1}`} />
                <div className="svg-history">
                  {[{ label: "Opened drawing" }, ...past, ...future.slice().reverse()].map((edit, position) => (
                    <PropertyButton key={position}
                      className="min-w-0 justify-between"
                      aria-current={position === past.length ? "step" : undefined}
                      onClick={() => restoreVersion(position)} disabled={saving}>
                      <span className="min-w-0 truncate">{edit.label}</span>
                      {edit.time && <time>{new Date(edit.time).toLocaleTimeString([], {
                        hour: "numeric", minute: "2-digit", second: "2-digit",
                      })}</time>}
                    </PropertyButton>
                  )).reverse()}
                </div>
              </PropertyGroup>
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
            {selected && box && (
              <React.Fragment>
                <PropertyGroup>
                  <PropertyRow title="Transform">
                    <div className="svg-inline">
                      {action(
                        ratio ? "Unlock aspect ratio" : "Lock aspect ratio",
                        LinkIcon,
                        () => setRatio(!ratio),
                        false,
                        ratio,
                      )}
                      {action("Duplicate", CopyIcon, duplicate)}
                      {action("Delete", TrashIcon, remove)}
                    </div>
                  </PropertyRow>
                  <PropertySection>
                    {numeric("X", box.x, (v) => replace(moved(selected, v - box.x, 0)))}
                    {numeric("Y", box.y, (v) => replace(moved(selected, 0, v - box.y)))}
                    {numeric(
                      "W",
                      box.width,
                      (v) =>
                        replace(
                          resized(
                            selected,
                            box,
                            v,
                            ratio && box.width ? (box.height * v) / box.width : box.height,
                          ),
                        ),
                      0.001,
                      undefined,
                      !box.width,
                    )}
                    {numeric(
                      "H",
                      box.height,
                      (v) =>
                        replace(
                          resized(
                            selected,
                            box,
                            ratio && box.height ? (box.width * v) / box.height : box.width,
                            v,
                          ),
                        ),
                      0.001,
                      undefined,
                      !box.height,
                    )}
                  </PropertySection>
                </PropertyGroup>
                <PropertyGroup>
                  <PropertyRow title="Appearance" />
                  {paint("fill", "Fill")}
                  {paint("stroke", "Stroke")}
                  {attrs.stroke && attrs.stroke !== "none" && (
                    <React.Fragment>
                      <FieldLabel label="Weight">
                        {numeric(
                          "Weight",
                          Number(attrs.strokeWidth ?? 1),
                          (v) => patch({ strokeWidth: v }),
                          0,
                          undefined,
                          false,
                          "px",
                        )}
                      </FieldLabel>
                      {choice(
                        "Cap",
                        attrs.strokeLinecap ?? "butt",
                        [["butt", "Flat"], ["round", "Round"], ["square", "Square"]],
                        (v) => patch({ strokeLinecap: v }),
                      )}
                      {choice(
                        "Join",
                        attrs.strokeLinejoin ?? "miter",
                        [["miter", "Miter"], ["round", "Round"], ["bevel", "Bevel"]],
                        (v) => patch({ strokeLinejoin: v }),
                      )}
                      {choice(
                        "Line",
                        strokeStyle,
                        [["solid", "Solid"], ["dashed", "Dashed"], ["dotted", "Dotted"]],
                        changeStrokeStyle,
                      )}
                    </React.Fragment>
                  )}
                  <FieldLabel label="Opacity">
                    {numeric("Opacity", Number(attrs.opacity ?? 1) * 100,
                      (v) => patch({ opacity: v / 100 }), 0, 100, false, "%")}
                  </FieldLabel>
                  {selected.type === "path" &&
                    choice(
                      "Fill rule",
                      attrs.fillRule === "evenodd" ? "evenodd" : "nonzero",
                      [["nonzero", "Nonzero"], ["evenodd", "Even-odd"]],
                      (v) => patch({ fillRule: v }),
                    )}
                </PropertyGroup>
              </React.Fragment>
            )}
            <PropertyGroup>
              <PropertyRow title={"Layers · " + shapes.length}>
                <div className="svg-inline">
                  {action("Send to back", SendToBackIcon, () => arrange(0), index <= 0)}
                  {action(
                    "Bring to front",
                    BringToFrontIcon,
                    () => arrange(shapes.length - 1),
                    !selected || index === shapes.length - 1,
                  )}
                </div>
              </PropertyRow>

              {shapes
                .map(({ type, attrs: shapeAttrs }, i) => {
                  const [, label, , Icon] = tools.find(([id]) => type === id);
                  const color =
                    shapeAttrs.fill && shapeAttrs.fill !== "none"
                      ? shapeAttrs.fill
                      : shapeAttrs.stroke && shapeAttrs.stroke !== "none"
                        ? shapeAttrs.stroke
                        : null;
                  return (
                    <PropertyButton
                      key={i}
                      className="svg-layer"
                      variant={0}
                      onClick={() => {
                        select(i);
                        choose("select");
                      }}
                      aria-pressed={index === i}
                    >
                      <Icon className="size-3.5 shrink-0" />
                      <span className="min-w-0 flex-1 truncate text-left">
                        {type === "path" ? "Path" : label} {i + 1}
                      </span>
                      <span
                        className="svg-swatch"
                        style={{ background: color || "transparent" }}
                        title={color ? color : "No fill"}
                      />
                    </PropertyButton>
                  );
                })
                .reverse()}
            </PropertyGroup>
            </React.Fragment>}
          </div>,
          inspectorHost,
        )}
        {error && <p role="alert">{error}</p>}
      </section>
    </div>
  );
}
