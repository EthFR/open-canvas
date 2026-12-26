import paper from "paper";
import { q } from "../runtime.js";

function itemFor({type, attrs: a}) {
  if (!paper.project) paper.setup(new paper.Size(1, 1));
  const detached = {insert: false};
  let item;
  switch (type) {
    case "path": item = paper.PathItem.create({pathData: a.d, ...detached}); break;
    case "rect": item = new paper.Path.Rectangle({point: [a.x, a.y], size: [a.width,a.height], ...detached}); break;
    case "ellipse": item = new paper.Path.Ellipse({center: [a.cx,a.cy], radius: [a.rx,a.ry], ...detached}); break;
    case "line": item = new paper.Path.Line({from: [a.x1,a.y1], to: [a.x2,a.y2], ...detached}); break;
    default: throw Error("Convert the selected artwork to paths first.");
  }
  item.fillRule = a.fillRule || "nonzero";
  if (a.transform) {
    const path = document.createElementNS("http://www.w3.org/2000/svg", "path");
    path.setAttribute("transform", a.transform);
    const m = path.transform.baseVal.consolidate()?.matrix;
    if (m) item.transform(new paper.Matrix(m.a,m.b,m.c,m.d,m.e,m.f));
  }
  return item;
}

function asShape(shape, item) {
  const attrs = {...shape.attrs, d: item.getPathData(null, 6)};
  for (const key of ["transform","x","y","width","height","rx","ry","cx","cy","x1","y1","x2","y2"]) delete attrs[key];
  return {...shape, type: "path", attrs};
}

function outline(shape) {
  const { stroke, strokeWidth, strokeLinecap, strokeLinejoin, d } = shape.attrs;
  if (!stroke || stroke === "none") throw Error("Select a shape with a stroke.");
  const path = q.Path.MakeFromSVGString(d);
  let result;
  try {
    result = path.makeStroked({
      width: Number(strokeWidth ?? 1), precision: 100,
      cap: ({round:q.StrokeCap.Round,square:q.StrokeCap.Square})[strokeLinecap],
      join: ({round:q.StrokeJoin.Round,bevel:q.StrokeJoin.Bevel})[strokeLinejoin],
    });
    if (!result) throw Error("Could not outline the stroke.");
    return {...shape,gradient:undefined,attrs:{d:result.toSVGString(),fill:stroke,stroke:"none",opacity:shape.attrs.opacity ?? 1}};
  } finally {
    result?.delete();
    path?.delete();
  }
}

const booleanMethods = new Map([
  ["union","unite"], ["subtract","subtract"], ["intersect","intersect"], ["exclude","exclude"],
]);

function align(items, edge, bounds) {
  if (edge === "distributeX" || edge === "distributeY") {
    if (items.length < 3) throw Error("Select at least three shapes to distribute.");
    const axis = edge === "distributeX" ? "x" : "y";
    const ordered = [...items].sort((a,b) => a.position[axis]-b.position[axis]);
    const first = ordered[0].position[axis];
    const spacing = (ordered.at(-1).position[axis]-first)/(items.length-1);
    ordered.forEach((item,i) => {item.position[axis] = first+i*spacing;});
    return;
  }
  if (!["left","right","top","bottom","centerX","centerY"].includes(edge)) throw Error("Unknown alignment.");
  const horizontal = ["left","right","centerX"].includes(edge);
  for (const item of items) {
    const delta = bounds[edge]-item.bounds[edge];
    item.translate(horizontal ? [delta,0] : [0,delta]);
  }
}

function contours(item) {
  return item.children ? [...item.children] : [item];
}

export function vectorAction(shapes, indices, action, params = {}) {
  const ids = [...new Set(indices)].sort((a,b) => a-b);
  if (!ids.length || ids.some(i=>!Number.isInteger(i) || !shapes[i])) throw Error("Select a valid layer.");
  if (ids.some(i=>shapes[i].locked)) throw Error("Unlock the selected layers first.");
  const next = shapes.slice();
  if (action === "group" || action === "ungroup") {
    const group = action === "group" ? crypto.randomUUID() : undefined;
    ids.forEach(i=>{ next[i] = {...shapes[i],group}; });
    return {shapes:next, indices:ids};
  }
  const items = ids.map(i => itemFor(shapes[i]));
  const bounds = items.map(item => item.bounds.clone()).reduce((a,b)=>a.unite(b));
  const first = ids[0];
  const combined = results => {
    const rest = shapes.filter((_,i)=>!ids.includes(i));
    const replacements = results.filter(item=>item && !item.isEmpty() && item.pathData)
      .map(item=>asShape(shapes[first],item));
    rest.splice(first,0,...replacements);
    return {shapes:rest, indices:replacements.map((_,i)=>first+i)};
  };
  const options = {insert:false};
  if (booleanMethods.has(action) || action === "divide") {
    if (items.length < 2) throw Error("Select two or more shapes.");
    const areas = items.map(item => {
      if (item.fillRule === "evenodd") item.reorient(false);
      return item;
    });
    if (action === "divide") {
      let parts = [areas[0]];
      for (const cutter of areas.slice(1)) {
        if (parts.length > 128) throw Error("Divide fewer shapes at once.");
        parts = parts.flatMap(p=>[p.subtract(cutter,options),p.intersect(cutter,options)]).filter(p=>!p.isEmpty());
      }
      return combined(parts);
    }
    const method = booleanMethods.get(action);
    return combined([areas.reduce((a,b)=>a[method](b,options))]);
  }
  if (action === "flatten") {
    return combined([new paper.CompoundPath({children:items.flatMap(contours),insert:false})]);
  }
  if (action === "join") {
    const paths = items.flatMap(contours);
    if (paths.some(path=>path.closed)) throw Error("Join requires open paths.");
    const path = paths.shift();
    for (const other of paths) path.join(other);
    return combined([path]);
  }
  if (action === "split") {
    const pieces = items.flatMap(contours);
    if (pieces.length === 1) {
      const path = pieces[0];
      const tail = path.splitAt(path.length/2);
      if (tail && tail !== path) pieces.push(tail);
    }
    return combined(pieces);
  }
  if (action === "align") align(items,params.edge,bounds);
  const degrees = Number(params.degrees ?? 90);
  if (!Number.isFinite(degrees)) throw Error("Invalid angle.");
  items.forEach((item,i)=>{
    switch (action) {
      case "rotate": item.rotate(degrees,bounds.center); break;
      case "skew": item.skew(degrees,0,bounds.center); break;
      case "flipX": item.scale(-1,1,bounds.center); break;
      case "flipY": item.scale(1,-1,bounds.center); break;
      case "close": contours(item).forEach(path=>{path.closed=true;}); break;
      case "reverse": contours(item).forEach(path=>path.reverse()); break;
      case "simplify": contours(item).forEach(path=>path.simplify(Math.max(.01,Math.min(10,params.tolerance ?? .25)))); break;
      case "convert": case "outline": case "align": break;
      default: throw Error("Unknown drawing action.");
    }
    const shape = asShape(shapes[ids[i]],item);
    next[ids[i]] = action === "outline" ? outline(shape) : shape;
  });
  return {shapes:next, indices:ids};
}
