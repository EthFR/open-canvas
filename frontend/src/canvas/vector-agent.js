import { serializeSvg } from "../../../engine/own/svg.mjs";
import { vectorAction } from "./vector-actions.js";

const geometry = new Map([
  ["rect", ["x", "y", "width", "height"]],
  ["ellipse", ["cx", "cy", "rx", "ry"]],
  ["line", ["x1", "y1", "x2", "y2"]],
  ["path", ["d"]],
]);
const actions = new Map([
  ["rotate", "Rotate"], ["flipX", "Flip H"], ["flipY", "Flip V"], ["skew", "Skew"],
  ["align", "Align"], ["union", "Union"], ["subtract", "Subtract"], ["intersect", "Intersect"],
  ["exclude", "Exclude"], ["divide", "Divide"], ["group", "Group"], ["ungroup", "Ungroup"],
  ["join", "Join"], ["split", "Split"], ["close", "Close"], ["reverse", "Reverse"],
  ["simplify", "Simplify"], ["convert", "To path"], ["outline", "Outline stroke"], ["flatten", "Flatten"],
]);

export function vectorInstructions(manager, extension) {
  const active = manager?.vectorDraft;
  if (!active) return [extension,"For editable design adjustments, you may call SuggestControl(nodeId,field,label,min,max) in execute with an existing numeric width, height, opacity (0–1), fontSize, gap, or rotation. Give each a short label and a safe range. This adds a control in Agent tools → Review."].filter(Boolean).join("\n");
  return [extension, `The user is editing vector draft "${active.id}". For edits to this drawing use these JavaScript helpers in execute. Print(VectorRead()) shows width, height, the selected layer indices and shapes in back-to-front order. Use VectorAdd("${active.id}", type, attrs), VectorUpdate("${active.id}", zeroBasedIndex, attrs), VectorDelete("${active.id}", zeroBasedIndex), VectorSelect("${active.id}", [zeroBasedIndex, ...]) and VectorAction("${active.id}", action, params). VectorExport(id) returns SVG text. VectorRestore(id,versionId) restores a saved version. Geometry: rect x y width height, ellipse cx cy rx ry, line x1 y1 x2 y2, path d. Paint: fill and stroke as hex or "none", strokeWidth, opacity 0–1, strokeLinecap butt|round|square, strokeLinejoin miter|round|bevel, strokeDasharray as numbers, fillRule nonzero|evenodd. Update also accepts locked, hidden, name and group. Actions: rotate {degrees}, flipX, flipY, skew {degrees}, align {edge: left|right|top|bottom|centerX|centerY|distributeX|distributeY}, union, subtract, intersect, exclude, divide, group, ungroup, join, split, close, reverse, simplify {tolerance}, convert, outline, flatten. Align, boolean, group and divide actions use the selected layers. Combine edits in one call. The user applies drafts with Done. If the active ID changes, ask before editing another drawing.`]
    .filter(Boolean).join("\n\n");
}

const paints = /^(none|#(?:[a-f0-9]{3,4}|[a-f0-9]{6}|[a-f0-9]{8}))$/i;
function checkedAttributes(type, patch, previous) {
  const keys = geometry.get(type);
  if (!keys || !patch || typeof patch !== "object" || Array.isArray(patch))
    throw Error("Expected a supported shape type and attributes.");
  const attrs = { ...previous };
  for (const [key, value] of Object.entries(patch)) {
    if (key === "fill" || key === "stroke") {
      if (typeof value !== "string" || !paints.test(value)) throw Error("Use a hex color or none.");
    } else if (key === "d" && type === "path") {
      if (typeof value !== "string" || value.length > 65536 || !/^\s*[Mm]/.test(value) ||
          !CSS.supports("d", 'path(' + JSON.stringify(value) + ')'))
        throw Error("Invalid SVG path.");
    } else if (key === "strokeLinecap") {
      if (!["butt", "round", "square"].includes(value)) throw Error("Use butt, round or square.");
    } else if (key === "strokeLinejoin") {
      if (!["miter", "round", "bevel"].includes(value)) throw Error("Use miter, round or bevel.");
    } else if (key === "fillRule") {
      if (!["nonzero", "evenodd"].includes(value)) throw Error("Use nonzero or evenodd.");
    } else if (key === "strokeDasharray") {
      if (typeof value !== "string" || !/^\s*[\d.]+(?:[ ,]+[\d.]+)*\s*$/.test(value))
        throw Error("strokeDasharray must be numbers.");
      if (!value.trim()) { delete attrs[key]; continue; }
    } else if (key === "locked" || key === "hidden") {
      if (typeof value !== "boolean") throw Error(key + " must be true or false.");
      attrs[key] = value;
      continue;
    } else if (key === "name" || key === "group") {
      if (typeof value !== "string" || value.length > 120) throw Error("Invalid " + key + ".");
      attrs[key] = value;
      continue;
    } else {
      if (!keys.includes(key) && key !== "strokeWidth" && key !== "opacity")
        throw Error("Unsupported shape attribute: " + key);
      if (!Number.isFinite(value) || Math.abs(value) > 1e6 ||
          (["width", "height", "rx", "ry"].includes(key) && value <= 0) ||
          (key === "strokeWidth" && value < 0) ||
          (key === "opacity" && (value < 0 || value > 1)))
        throw Error("Invalid value for " + key);
    }
    attrs[key] = value;
  }
  if (keys.some(key => attrs[key] == null)) throw Error("Required geometry: " + keys.join(", "));
  return attrs;
}

function updatedShape(source,attrs) {
  const result = {...source,attrs};
  for (const key of ["name","group","locked","hidden"]) {
    if (Object.hasOwn(attrs,key)) {
      result[key]=attrs[key];
      delete attrs[key];
    }
  }
  return result;
}
function selectionOf(batch) {
  return (batch.index ?? []).filter(i => Number.isInteger(i) && i >= 0 && i < batch.shapes.length);
}

// Stage each execute call separately so a failed command never changes the draft.
export function vectorOperation(manager, call, operation, id, target, attrs) {
  const active = manager.vectorDraft;
  if (!active || (operation !== "read" && id !== active.id))
    throw Error("Open the intended vector and read its current ID first.");
  const batch = call.vectorBatch ??= {
    source: active, shapes: active.shapes,
    index: active.selected ?? (active.index >= 0 ? [active.index] : []),
  };
  if (batch.source !== active) throw Error("The drawing changed. Read it again.");
  if (operation === "read") {
    return {
      id: active.id, width: active.width, height: active.height,
      selected: selectionOf(batch), shapes: batch.shapes, versions: active.versions ?? [],
    };
  }
  if (operation === "export") return serializeSvg(active, batch.shapes);
  if (operation === "restore") {
    const saved = active.versions.find(v=>v.id===target);
    if (!saved || batch.shapes.some(s=>s.locked)) throw Error("Unknown version or locked layers.");
    batch.shapes=structuredClone(saved.shapes);
    batch.index=saved.indices;
    return batch.index;
  }
  const shapes = batch.shapes.slice();
  if (operation === "add") {
    const paint = target === "line" ? { fill: "none", stroke: "#18181b", strokeWidth: 1 }
      : { fill: "#18181b", stroke: "none" };
    shapes.push(updatedShape({type:target}, checkedAttributes(target, attrs, paint)));
    batch.index = [shapes.length - 1];
  } else if (operation === "select") {
    const list = Array.isArray(target) ? target : [target];
    if (list.some(i => !Number.isInteger(i) || i < 0 || i >= shapes.length))
      throw Error("Invalid layer index.");
    batch.index = [...new Set(list)];
    batch.selected = true;
    return batch.index;
  } else if (operation === "action") {
    if (!actions.has(target)) throw Error("Unknown vector action: " + target);
    const result = vectorAction(shapes, selectionOf(batch), target, attrs ?? {});
    batch.shapes = result.shapes;
    batch.index = result.indices;
    return { selected: batch.index, shapes: batch.shapes };
  } else {
    if (!Number.isInteger(target) || target < 0 || target >= shapes.length) throw Error("Invalid layer index.");
    const shape = shapes[target];
    if (shape.locked && (operation !== "update" || attrs?.locked !== false || Object.keys(attrs).length !== 1)) throw Error("Unlock the layer before editing.");
    if (operation === "update") {
      shapes[target] = updatedShape(shape, checkedAttributes(shape.type, attrs, shape.attrs));
      if (attrs && "fill" in attrs) delete shapes[target].gradient;
    } else if (operation === "delete") {
      shapes.splice(target, 1);
    } else throw Error("Unknown vector operation.");
    const kept = selectionOf(batch).filter(i => operation !== "delete" || i !== target).map(i => operation === "delete" && i > target ? i-1 : i);
    batch.shapes = shapes;
    batch.index = kept.length ? kept : shapes.length ? [Math.min(target, shapes.length - 1)] : [];
  }
  batch.shapes = shapes;
  return batch.index;
}
