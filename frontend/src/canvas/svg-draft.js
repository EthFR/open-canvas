import { layerInfo, validVersion } from "./vector-history.js";
import { G6, K6, React, T5t, T6, W6, Xb, _x, w6 } from "../runtime.js";

const vectorTypes = new Set(["path", "icon", "rectangle", "ellipse", "line", "polygon"]);
const isContainer = node => node.type === "group" || node.type === "frame";

function isVectorTree(node) {
  if (vectorTypes.has(node.type)) return true;
  return isContainer(node) && !node.hasLayout() && node.children.length > 0 &&
    node.children.every(isVectorTree);
}

function isSvgContainer(node) {
  if (!isContainer(node) || node.hasLayout()) return false;
  const p = node.properties.resolved;
  if (p.metadata?.type === "svg" || p.metadata?.svgEditor || /\.svg$/i.test(p.name))
    return isVectorTree(node);
  if (p.fills?.some(fill => fill.enabled) || p.strokeFills?.some(fill => fill.enabled)) return false;
  if (node.type === "frame" && !node.reusable && !node.prototype?.node && !/^(svg|icon)\b/i.test(p.name))
    return false;
  return node.children.some(child => child.type === "path" || child.type === "icon") &&
    isVectorTree(node);
}

export function svgTarget(node) {
  // Canvas hit testing can return a child when its frame is already selected.
  for (let parent = node.parent; parent && !parent.isPage; parent = parent.parent) {
    if (isSvgContainer(parent)) return parent;
  }
  if (node.type === "icon" || node.type === "path" || isSvgContainer(node)) return node;
}

function paint(fills) {
  const paints = fills?.filter(fill => fill.enabled) ?? [];
  if (!paints.length) return "none";
  if (paints.length !== 1 || paints[0].type !== T6.Color)
    throw Error("Only solid colors are supported. Alt-double-click to use the original path editor.");
  return paints[0].color;
}

// Build a flat draft from local geometry. Root placement stays in the scene.
function createDraft(root, preset) {
  const ns = "http://www.w3.org/2000/svg";
  const svg = document.createElementNS(ns, "svg");
  const width = Math.max(1, root?.localBounds().width ?? 24);
  const height = Math.max(1, root?.localBounds().height ?? 24);
  svg.setAttribute("viewBox", [0, 0, width, height].join(" "));
  function visit(node, matrix, opacity) {
    const p = node.properties.resolved;
    if (node !== root) {
      matrix = matrix.clone().append(node.getLocalMatrix());
      opacity *= p.opacity ?? 1;
      if ((p.enabled === false && !p.metadata?.vectorLayer?.hidden) || p.effects?.length || node.reusable || (node.prototype?.node && node.isUnique))
        throw Error("This SVG contains hidden layers, effects or nested components. Alt-double-click to edit a path directly.");
    }
    if (isContainer(node)) {
      for (const child of node.children) visit(child, matrix, opacity);
      return;
    }
    const d = node.shapePath().toSVGString();
    if (!d) throw Error("This vector has no editable outline.");
    const path = document.createElementNS(ns, "path");
    path.setAttribute("d", d);
    const info = layerInfo(p.metadata?.vectorLayer);
    if (p.enabled !== false) delete info.hidden;
    if (Object.keys(info).length) path.setAttribute("data-layer", JSON.stringify(info));
    path.setAttribute("fill", info.gradient ? info.gradient.stops[0].color : paint(p.fills));
    path.setAttribute("stroke", paint(p.strokeFills));
    path.setAttribute("stroke-width", p.strokeWidth?.length ? Math.max(...p.strokeWidth) : 1);
    path.setAttribute("stroke-linecap", K6[p.lineCap ?? K6.Butt].toLowerCase());
    path.setAttribute("stroke-linejoin", G6[p.lineJoin ?? G6.Miter].toLowerCase());
    if (p.lineDash?.length) path.setAttribute("stroke-dasharray", p.lineDash.join(" "));
    if (p.strokeAlignment === W6.Inside) path.setAttribute("stroke-alignment", "inner");
    if (p.strokeAlignment === W6.Outside) path.setAttribute("stroke-alignment", "outer");
    path.setAttribute("opacity", opacity);
    if (p.fillRule) path.setAttribute("fill-rule", p.fillRule);
    if (node !== root) {
      const { a, b, c, d, tx, ty } = matrix;
      path.setAttribute("transform", "matrix(" + [a,b,c,d,tx,ty].join(" ") + ")");
    }
    svg.append(path);
  }
  if (root) visit(root, new w6(), isContainer(root) ? 1 : root.properties.resolved.opacity ?? 1);
  else if (preset === "landscape") {
    const layers = [
      ["#20244B", "M16 4H48Q60 4 60 16V48Q60 60 48 60H16Q4 60 4 48V16Q4 4 16 4Z"],
      ["#FFC378", "M50 21A8 8 0 1 1 34 21A8 8 0 1 1 50 21Z"],
      ["#8479FF", "M4 43L20 23Q22 20 24 23L51 59Q50 60 48 60H16Q4 60 4 48Z"],
      ["#44D5C4", "M15 60L42 34Q44 32 46 34L60 46V48Q60 60 48 60Z"],
      ["#FFFFFF", "M15 11L16.5 15.5L21 17L16.5 18.5L15 23L13.5 18.5L9 17L13.5 15.5Z"],
    ];
    for (const [fill, geometry] of layers) {
      const path = document.createElementNS(ns, "path");
      path.setAttribute("fill", fill);
      path.setAttribute("d", geometry);
      svg.append(path);
    }
  } else {
    const path = document.createElementNS(ns, "path");
    path.setAttribute("d", "M12 8 H52 Q56 8 56 12 V52 Q56 56 52 56 H12 Q8 56 8 52 V12 Q8 8 12 8 Z M14 46 L25 32 L33 41 L41 30 L50 46 Z M43 19 A4 4 0 1 0 43 27 A4 4 0 1 0 43 19 Z");
    path.setAttribute("fill", "#6785BA");
    path.setAttribute("fill-rule", "evenodd");
    svg.append(path);
  }
  if (!root) for (const path of svg.children) path.setAttribute("transform","scale(0.375)");
  return new XMLSerializer().serializeToString(svg);
}

function applyDraft(fileManager, block, draft, frame) {
  const { node, page } = draft;
  const versions = draft.versions?.length ? { vectorVersions: draft.versions } : {};
  const metadataFor = source => ({ ...(source ?? {}), ...versions });
  if (frame && draft.state?.shapes) {
    if (frame.children.length !== draft.state.shapes.length)
      throw Error("One or more layers could not be converted. The drawing has not been saved.");
    frame.children.forEach((child,i)=>{
      const info = layerInfo(draft.state.shapes[i]);
      if (info.name) child.name=info.name;
      if (info.hidden) child.enabled=false;
      if (Object.keys(info).length) child.metadata={...child.metadata,vectorLayer:info};
    });
  }
  let result;
  if (!node) {
    if (!frame) throw Error("Could not insert the SVG.");
    frame.x = draft.matrix.tx;
    frame.y = draft.matrix.ty;
    if (draft.versions?.length) frame.metadata = metadataFor(frame.metadata);
    [result] = fileManager.insertNodes(block, page, undefined, [frame]);
  } else if (draft.versionsDirty && !frame) {
    // Only the saved versions changed. Keep the artwork untouched.
    result = fileManager.updateNodeProperties(block, node, {
      metadata: metadataFor(node.properties.resolved.metadata),
    });
  } else if (isContainer(node)) {
    // Keep the component root, including instance links and layout, in place.
    result = fileManager.updateNodeProperties(block, node, draft.versions?.length
      ? { children: frame.children, metadata: metadataFor(node.properties.resolved.metadata) }
      : { children: frame.children });
  } else if (node.type === "path" && frame.children.length === 1 && frame.children[0].type === "path") {
    // The SVG importer normalizes geometry to the tight bounds of each path.
    // Offset its viewBox to retain the original local editing coordinates.
    const path = frame.children[0];
    result = fileManager.updateNodeProperties(block, node, {
      geometry: path.geometry,
      viewBox: [-path.x, -path.y, frame.width, frame.height],
      opacity: path.opacity ?? 1,
      fill: path.fill,
      stroke: path.stroke ?? [],
      strokeWidth: path.strokeWidth ?? 0,
      strokeAlignment: path.strokeAlignment ?? "center",
      strokeLinecap: path.strokeLinecap ?? "butt",
      strokeLinejoin: path.strokeLinejoin ?? "miter",
      strokeDash: path.strokeDash ?? [],
      fillRule: path.fillRule ?? "nonzero",
      enabled: path.enabled !== false,
      metadata: { ...metadataFor(node.properties.resolved.metadata), vectorLayer: path.metadata?.vectorLayer ?? {} },
    });
  } else {
    const source = Xb(node, { resolveInstances: true });
    for (const key of ["name", "x", "y", "rotation", "flipX", "flipY", "effect",
                       "layoutPosition", "reusable", "theme", "context"]) {
      if (source[key] !== undefined) frame[key] = source[key];
    }
    if (source.metadata || draft.versions?.length)
      frame.metadata = { ...metadataFor(source.metadata), svgEditor: true };
    if (node.isUnique) frame.id = node.id;
    frame.clip = false;
    result = fileManager.updateNodeProperties(block, node, frame);
  }
  if (!result) throw Error("Could not insert the SVG.");
  return result;
}

async function saveDrafts(manager, drafts) {
  const changes = drafts.filter(draft => draft.output || draft.versionsDirty);
  if (!changes.length) return;
  const frames = await Promise.all(changes.map(draft => draft.output
    ? T5t(manager.skiaRenderer.fontManager, draft.name ?? "Vector", draft.output)
    : null,
  ));
  if (changes.some((draft, index) => draft.output && !frames[index]?.children?.length))
    throw Error("Each drawing needs at least one shape.");
  if (manager.destroyed || changes.some(draft => draft.node?.destroyed || manager.activePage !== draft.page))
    throw Error("The original canvas is no longer available.");
  const { scenegraph, fileManager } = manager;
  const block = scenegraph.beginUpdate();
  if (!block) throw Error("This document is read-only.");
  let result;
  try {
    changes.forEach((draft, index) => {
      result = applyDraft(fileManager, block, draft, frames[index]);
    });
  } catch (error) {
    scenegraph.rollbackBlock(block);
    throw error;
  }
  scenegraph.commitBlock(block, { undo: true });
  changes.forEach(draft => { if (draft.output) draft.versionsDirty = false; });
  if (result?.node) manager.selectionManager.selectNode(result);
}

function vectorNodes(page) {
  const nodes = [];
  function visit(node) {
    if (node.properties.resolved.enabled === false) return;
    if (svgTarget(node) === node) nodes.push(node);
    else for (const child of node.children ?? []) visit(child);
  }
  for (const child of page.children) visit(child);
  return nodes;
}

function makeDraft(session, node, preset) {
  const { manager, page } = session;
  const initialSvg = createDraft(node, preset);
  const offset = session.drafts.filter(item => !item.node).length * 80;
  const matrix = node ? node.getWorldMatrix().clone() : {
    a: 1, b: 0, c: 0, d: 1, tx: session.centerX - 12 + offset, ty: session.centerY - 12,
  };
  const name = preset === "landscape" ? "Landscape" : undefined;
  const versions = node?.properties.resolved.metadata?.vectorVersions;
  const draft = {
    node, manager, page, matrix, initialSvg, session, name, key: session.drafts.length,
    versions: Array.isArray(versions) ? versions.filter(validVersion) : [], versionsDirty: false,
  };
  session.drafts.push(draft);
  return draft;
}

export function useSvgDraft(manager) {
  const [draft, setDraft] = React.useState(null);
  const [leaving, setLeaving] = React.useState(false);
  React.useEffect(() => {
    if (!manager) return;
    const open = node => {
      if (manager.scenegraph.isReadonly || manager.inputBlocked) return;
      try {
        const camera = manager.camera;
        camera.stopGlide();
        camera.endAnimation();
        const session = {
          manager, page: manager.activePage, drafts: [],
          previous: { left: camera.left, top: camera.top, zoom: camera.zoom },
          centerX: camera.centerX, centerY: camera.centerY,
        };
        session.active = makeDraft(session, node);
        setLeaving(false);
        setDraft(session.active);
      } catch (error) {
        _x.error(error.message);
      }
    };
    const close = () => setDraft(null);
    manager.eventEmitter.on("openSvgEditor", open);
    manager.eventEmitter.on("activePageChange", close);
    return () => {
      manager.eventEmitter.off("openSvgEditor", open);
      manager.eventEmitter.off("activePageChange", close);
      close();
    };
  }, [manager]);
  if (!draft) return null;
  const { session } = draft;
  const targets = [
    ...vectorNodes(draft.page),
    ...session.drafts.filter(item => !item.node),
  ];
  const current = targets.indexOf(draft.node ?? draft);
  function activate(next) {
    session.active = next;
    setDraft(next);
  }
  function navigate(direction) {
    for (let index = current + direction; index >= 0 && index < targets.length; index += direction) {
      const target = targets[index];
      const existing = session.drafts.find(item => item.node === target || item === target);
      try {
        activate(existing ?? makeDraft(session, target));
        return;
      } catch (error) {
        if (index + direction < 0 || index + direction >= targets.length) _x.error(error.message);
      }
    }
  }
  function finish() {
    if (leaving) return;
    setLeaving(true);
    draft.exit(() => setDraft(null));
  }
  return {
    draft,
    leaving,
    targetName: draft.node?.properties.resolved.name || draft.name || "New vector",
    hasPrevious: current > 0,
    hasNext: current >= 0 && current < targets.length - 1,
    onNavigate: navigate,
    onNew: () => activate(makeDraft(session)),
    onLandscape: () => {
      // Replace an untouched placeholder without inserting an extra drawing.
      if (!draft.node && !draft.name && !draft.state?.past.length && !draft.state?.future.length) {
        const next = {
          manager, page: draft.page, matrix: draft.matrix, session,
          initialSvg: createDraft(null, "landscape"), name: "Landscape",
          key: draft.key + "-landscape", versions: draft.versions, versionsDirty: draft.versionsDirty,
        };
        session.drafts[session.drafts.indexOf(draft)] = next;
        activate(next);
      } else {
        activate(makeDraft(session, null, "landscape"));
      }
    },
    initialSvg: draft.initialSvg,
    onCancel: finish,
    async onSave() {
      await saveDrafts(manager, session.drafts);
      finish();
    },
  };
}

