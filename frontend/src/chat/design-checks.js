import { labelOf } from "./agent-review.js";

export function pageFrames(manager) {
  return manager.activePage.children.filter(n => ["frame","group"].includes(n.type) &&
    n.children.length && !n.destroyed && n.properties.resolved.enabled !== false);
}

function luminance(fills) {
  const visible = fills?.filter(f => f.enabled !== false);
  if (visible?.length !== 1 || visible[0].opacity < 1) return;
  const hex = visible[0].color;
  if (typeof hex !== "string" || !/^#[0-9a-f]{6}(ff)?$/i.test(hex)) return;
  const rgb = [1,3,5].map(i => parseInt(hex.slice(i,i+2),16)/255)
    .map(v => v <= .04045 ? v/12.92 : ((v+.055)/1.055)**2.4);
  return rgb[0]*.2126 + rgb[1]*.7152 + rgb[2]*.0722;
}

export function inspectPage(manager) {
  manager.scenegraph.updateLayout();
  const frames = pageFrames(manager);
  const issues = [], links = [];
  const normal = name => String(name).trim().toLowerCase();
  function visit(node, frame, background) {
    const p = node.properties.resolved;
    if (node.destroyed || p.enabled === false || p.opacity === 0) return;
    if (frames.includes(node)) frame = node;
    const goto = p.metadata?.goto;
    if (typeof goto === "string" && goto.trim()) {
      const destinations = frames.filter(n => [n.id,n.properties.resolved.name].some(v => v && normal(v) === normal(goto)));
      links.push({ node, from: labelOf(frame ?? node), goto, target: destinations[0] });
      if (destinations.length !== 1) issues.push({node, message: (destinations.length ? "Ambiguous link · " : "Missing page · ") + goto});
    }
    const ink = luminance(p.fills);
    if (node.type === "text") {
      if (ink != null && background != null && p.opacity === 1) {
        const ratio = (Math.max(ink, background)+.05)/(Math.min(ink,background)+.05);
        if (ratio < (p.fontSize >= 24 ? 3 : 4.5)) issues.push({node, message: "Low contrast · " + ratio.toFixed(2) + "∶1"});
      }
      if (node.parent?.properties.resolved.clip) {
        const a = node.parent.getWorldBounds(), b = node.getWorldBounds();
        if (b.x < a.x-.5 || b.y < a.y-.5 || b.x+b.width > a.x+a.width+.5 || b.y+b.height > a.y+a.height+.5)
          issues.push({node, message:"Text extends beyond clipped frame"});
      }
    }
    const children = node.children.filter(n => n.properties.resolved.enabled !== false);
    if (children.length >= 4 && children.length <= 200) {
      const boxes = children.map(n => n.getWorldBounds()).sort((a,b) => a.y-b.y);
      if (boxes.every(b => Math.abs(b.x-boxes[0].x) < 1)) {
        const gaps = boxes.slice(1).map((b,i) => Math.round(b.y-boxes[i].y-boxes[i].height));
        const typical = [...gaps].sort((a,b)=>a-b)[Math.floor(gaps.length/2)];
        if (Math.min(...gaps) >= 0 && gaps.filter(g=>g===typical).length > gaps.length/2 &&
          gaps.some(g=>Math.abs(g-typical)>1)) issues.push({node, message:"Uneven vertical spacing · " + typical + " px typical"});
      }
    }
    for (const child of children) visit(child, frame, p.fills?.length ? ink : background);
  }
  for (const node of manager.activePage.children) visit(node);
  return {issues,links};
}
