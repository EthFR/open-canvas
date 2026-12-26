const attributes = new Set(["x","y","x1","x2","y1","y2","width","height","rx","ry","cx","cy",
  "transform","d","fill","stroke","strokeWidth","strokeLinecap","strokeLinejoin","strokeDasharray",
  "opacity","fillRule","fillOpacity","strokeOpacity","stroke-alignment"]);
export function validGradient(g) {
  return g?.type==="linear" && [g.from,g.to].every(p=>Array.isArray(p) && p.length===2 && p.every(Number.isFinite)) &&
    Array.isArray(g.stops) && g.stops.length>=2 && g.stops.every(s=>s && Number.isFinite(s.offset) &&
      typeof s.color==="string" && CSS.supports("color",s.color));
}
function validShape(s) {
  return s && ["rect","ellipse","line","path"].includes(s.type) && s.attrs && typeof s.attrs==="object" &&
    (!s.gradient || validGradient(s.gradient)) &&
    (!s.name || typeof s.name==="string") && (!s.group || typeof s.group==="string") &&
    Object.entries(s.attrs).every(([key,value])=>attributes.has(key) &&
      (typeof value==="string" || Number.isFinite(value)) &&
      (!["fill","stroke"].includes(key) || value==="none" || CSS.supports("color",value)));
}
export function validVersion(version) {
  return version && typeof version.id==="string" && typeof version.name==="string" &&
    Number.isFinite(version.time) && Array.isArray(version.shapes) && version.shapes.length &&
    version.shapes.every(validShape) && Array.isArray(version.indices) && version.indices.every(Number.isInteger);
}
export function layerInfo(source) {
  const info = {};
  if (source?.locked===true) info.locked=true;
  if (source?.hidden===true) info.hidden=true;
  if (typeof source?.group==="string") info.group=source.group;
  if (typeof source?.name==="string") info.name=source.name;
  if (validGradient(source?.gradient)) info.gradient=source.gradient;
  return info;
}
