import paper from "paper";
import {
  React, q, yx, PenToolIcon, VectorSquareIcon, ScissorsIcon, PencilOffIcon,
  TypeIcon, PentagonIcon, AstroidIcon, PipetteIcon, PaletteIcon,
  PropertyInput, FieldLabel, Input, ColorInput,
} from "../runtime.js";
import { vectorAction } from "./vector-actions.js";

export const vectorTools = [
  ["pen", "Bézier pen", "B", PenToolIcon],
  ["node", "Edit nodes", "N", VectorSquareIcon],
  ["scissors", "Scissors", "C", ScissorsIcon],
  ["eraser", "Eraser", "E", PencilOffIcon],
  ["text", "Outline text", "T", TypeIcon],
  ["polygon", "Polygon", "Y", PentagonIcon],
  ["star", "Star", "S", AstroidIcon],
  ["eyedropper", "Eyedropper", "I", PipetteIcon],
  ["gradient", "Linear gradient", "G", PaletteIcon],
];
const hints = {
  pen: "Click to add points. Drag to curve. Click the first point to close, or press Enter to finish.",
  node: "Drag nodes or handles. Alt-drag a node for curves. Double-click an edge to insert a node.",
  scissors: "Click a path to cut it. Cut a closed outline twice to separate it.",
  eraser: "Drag over the parts to remove.",
  text: "Click the canvas to place the text as outlines.",
  polygon: "Drag from the center to draw a polygon.",
  star: "Drag from the center to draw a star.",
  eyedropper: "Select a target, then click a shape to sample its color. Shift applies it to the stroke.",
  gradient: "Drag across a shape to set its gradient direction.",
};
const round = n => Math.round(n * 10000) / 10000;
const coords = p => [round(p.x), round(p.y)].join(" ");
const distance = (a,b) => Math.hypot(a.x-b.x, a.y-b.y);
const pt = p => new paper.Point(p.x,p.y);

export function constrainPoint(tool, start, end) {
  const dx = end.x-start.x, dy = end.y-start.y;
  if (tool === "rect" || tool === "ellipse") {
    const side = Math.max(Math.abs(dx),Math.abs(dy));
    return { x:start.x+(dx<0?-side:side), y:start.y+(dy<0?-side:side) };
  }
  if (tool === "select") return Math.abs(dx)>Math.abs(dy) ? {x:end.x,y:start.y} : {x:start.x,y:end.y};
  if (tool === "path") return end;
  const angle = Math.round(Math.atan2(dy,dx)*4/Math.PI)*Math.PI/4;
  const r = Math.hypot(dx,dy);
  return { x:start.x+Math.cos(angle)*r, y:start.y+Math.sin(angle)*r };
}

function radialPath(center,end,count,star) {
  const radius = distance(center,end), angle = Math.atan2(end.y-center.y,end.x-center.x);
  const n = star ? 2*count : count;
  return Array.from({length:n}, (_,i) => {
    const a = angle+2*Math.PI*i/n, r = star && i%2 ? radius*.45 : radius;
    return (i ? "L" : "M") + coords({x:center.x+r*Math.cos(a), y:center.y+r*Math.sin(a)});
  }).join("")+"Z";
}

function penPath(nodes,close=false) {
  if (!nodes.length) return "";
  let d = "M"+coords(nodes[0]);
  for (let i=1; i<nodes.length+Number(close); i++) {
    const a=nodes[i-1], b=nodes[i%nodes.length];
    if (a.out || b.out) {
      const incoming = b.out ? {x:2*b.x-b.out.x,y:2*b.y-b.out.y} : b;
      d += "C"+coords(a.out || a)+" "+coords(incoming)+" "+coords(b);
    } else d += "L"+coords(b);
  }
  return d+(close?"Z":"");
}

function editable(shape) {
  if (!paper.project) paper.setup(new paper.Size(1,1));
  const source = vectorAction([shape],[0],"convert").shapes[0];
  return { source, path:new paper.CompoundPath({pathData:source.attrs.d,insert:false}) };
}
function withGeometry(source,path) {
  return {...source, attrs:{...source.attrs,d:path.getPathData(null,6)}};
}

// Ask the same text shaper used by the canvas to produce actual glyph outlines.
async function outlineText(manager,text,size,p) {
  const layout = new yx(manager.skiaRenderer.fontManager);
  let path;
  try {
    do {
      layout.build(text,{fontSize:size,fontFamily:"Inter",fontWeight:"normal",fontStyle:"normal"});
      if (!layout.isWaitingForFonts) break;
      await layout.waitForFonts();
    } while (!manager.destroyed);
    layout.layoutAutoWidth();
    path = layout.paragraph.getPath();
    const d = path.toSVGString();
    if (!d) throw Error("This text has no outline.");
    const [left,top] = path.computeTightBounds();
    return { d, transform:"matrix(1 0 0 1 " + (p.x-left) + " " + (p.y-top) + ")" };
  } finally {
    path?.delete();
    layout.delete();
  }
}

function strokeOutline(d,width,cap,join) {
  const path=q.Path.MakeFromSVGString(d);
  let stroke;
  try {
    stroke=path?.makeStroked({
      width,
      cap: ({round:q.StrokeCap.Round,square:q.StrokeCap.Square})[cap],
      join: ({round:q.StrokeJoin.Round,bevel:q.StrokeJoin.Bevel})[join],
    });
    if (!stroke) throw Error("Unable to create stroke outline.");
    return new paper.CompoundPath({pathData:stroke.toSVGString(),insert:false});
  } finally {
    stroke?.delete();
    path?.delete();
  }
}
function erase(shapes,points,size) {
  if (!paper.project) paper.setup(new paper.Size(1,1));
  const mask = points.length===1
    ? new paper.Path.Circle({center:pt(points[0]),radius:size/2,insert:false})
    : strokeOutline("M"+points.map(coords).join("L"),size,"round","round");
  const next = [];
  for (let index=0; index<shapes.length; index++) {
    const shape = shapes[index];
    if (shape.locked || shape.hidden) { next.push(shape); continue; }
    let parts;
    let source;
    let path;
    try {
      ({source,path} = editable(shape));
      const {fill,stroke,strokeWidth} = source.attrs;
      const width=Number(strokeWidth??1);
      if (!path.bounds.expand(width).intersects(mask.bounds)) { next.push(shape); path.remove(); continue; }
      parts=[];
      if (fill && fill!=="none" || source.gradient) parts.push([path,fill,source.gradient]);
      if (stroke && stroke!=="none" && width>0)
        parts.push([strokeOutline(source.attrs.d,width,source.attrs.strokeLinecap,source.attrs.strokeLinejoin),stroke]);
      const sample = mask.getPointAt?.(0) ?? mask.firstSegment?.point;
      const touches = item => item.intersects(mask) || item.contains(sample) || mask.contains(item.firstSegment?.point);
      if (!parts.some(([item])=>touches(item))) { next.push(shape); path.remove(); continue; }
      for (const [item,color,gradient] of parts) {
        const result = item.subtract(mask,{insert:false});
        if (!result.isEmpty() && Math.abs(result.area)>1e-10) {
          const attrs={...source.attrs,d:result.getPathData(null,4),fill:color,stroke:"none"};
          if (!gradient) delete attrs.fillRule;
          next.push({...source,gradient,attrs});
        }
        if (item !== path) item.remove();
      }
    } catch (error) {
      next.push(shape);
    } finally {
      path?.remove();
    }
  }
  return next;
}

export function useVectorTools({
  tool,choose,shapes,indices,index,commit,select,point,unit,zoom,board,dark,setError,drag,draft,
}) {
  const [polygon,setPolygon]=React.useState(6);
  const [star,setStar]=React.useState(5);
  const [text,setText]=React.useState("Text");
  const [fontSize,setFontSize]=React.useState(unit*4);
  const [diameter,setDiameter]=React.useState(unit*2);
  const [colors,setColors]=React.useState(["#6675ff","#de5abb"]);
  const [pen,setPen]=React.useState(null);
  const [active,setActive]=React.useState(null);
  const [preview,setPreview]=React.useState(null);
  const [live,setLive]=React.useState(null);
  const pixel=1/zoom;
  const ink=dark?"#ffffff":"#18181b";
  const isVector = vectorTools.some(([id])=>id===tool);
  const selection=shapes[index];
  const editing=React.useMemo(()=>{
    if(tool!=="node"||!selection||selection.locked||selection.hidden) return null;
    if(selection.type!=="path" && selection.type!=="rect" && selection.type!=="ellipse" && selection.type!=="line") return null;
    try { return editable(selection); } catch { return null; }
  },[tool,selection]);
  React.useEffect(()=>{setPen(null);setActive(null);setPreview(null);setLive(null);},[tool]);

  const label=vectorTools.find(([id])=>id===tool)?.[1];
  const style={fill:"none",stroke:ink,strokeWidth:round(unit),strokeLinecap:"round",strokeLinejoin:"round"};
  function replace(i,shape,action=label) {
    commit(shapes.map((s,k)=>k===i?shape:s),[i],undefined,action);
  }
  function append(shape,action=label) {
    commit([...shapes,shape],[shapes.length],undefined,action);
  }
  function capture(event,action) {
    const previous = drag.current;
    drag.current={...action,id:event.pointerId,vector:true,tool,previous};
    board.current.setPointerCapture(event.pointerId);
  }
  function release(action) {
    drag.current = action.previous ?? null;
  }
  function finishPen(close, nodes=pen?.nodes) {
    if(!nodes || nodes.length<2) { setPen(null); setPreview(null); return; }
    append({type:"path",attrs:{...style,d:penPath(nodes,close)}}, close?"Close path":"Finish path");
    setPen(null); setPreview(null); choose("select");
  }
  function cut(i,p,insert) {
    const {source,path}=editable(shapes[i]);
    const loc=path.getNearestLocation(pt(p));
    if(!loc) { path.remove(); return; }
    if(insert) {
      const node=loc.path.divideAt(loc);
      if(node) { setActive([loc.path.index,node.index]); replace(i,withGeometry(source,path),"Insert node"); }
      else path.remove();
      return;
    }
    const closed=loc.path.closed;
    const other=loc.path.splitAt(loc);
    if(!other) { path.remove(); return; }
    const pieces=[];
    if(closed) {
      other.remove();
      pieces.push(withGeometry(source,other));
    }
    pieces.unshift(withGeometry(source,path));
    const next=[...shapes];
    next.splice(i,1,...pieces);
    commit(next,[i],undefined,"Cut path");
  }
  function start(event) {
    if(!isVector) return false;
    event.preventDefault();
    board.current.focus();
    const p=point(event), data=event.target.dataset;
    const target=Number(data.index??-1), source=shapes[target];
    try {
      if (tool==="text") {
        if(!text.trim()) throw Error("Enter text first.");
        const pending={vector:true,tool,previous:drag.current};
        drag.current=pending;
        outlineText(draft.manager,text,fontSize,p).then(attrs=>{
          if(drag.current===pending && draft.session.active===draft) {
            release(pending);
            const shape={type:"path",attrs:{...attrs,fill:colors[0],stroke:"none"}};
            append(shape,"Outline text");
            choose("select");
          }
        }).catch(error=>setError(error.message)).finally(()=>{if(drag.current===pending)release(pending);});
      } else if(tool==="pen") {
        const nodes=pen?.nodes??[];
        if(nodes.length>=3 && distance(nodes[0],p)<8*pixel) {
          finishPen(true);
        } else if (nodes.length>1 && distance(nodes.at(-1),p)<3*pixel) {
          finishPen(false);
        } else {
          const anchor=event.shiftKey&&nodes.length?constrainPoint(tool,nodes.at(-1),p):p;
          capture(event,{pen:true,p:anchor,nodes});
          setPreview({kind:"pen",nodes:[...nodes,anchor]});
        }
      } else if(tool==="node") {
        if(data.node && editing) {
          const [part,n,kind]=data.node.split(":").map(Number);
          const working=editing.path.clone(false);
          setActive([part,n,kind]);
          capture(event,{node:true,part,n,kind,p,source:editing.source,index:target>=0?target:index,working});
        } else if(source && !source.locked) {
          if(event.detail>=2 || (target===index && event.altKey)) cut(target,p,true);
          else select([target]);
        }
      } else if(tool==="scissors") {
        if(source&&!source.locked) cut(target,p,false);
        else throw Error("Click a shape to cut it.");
      } else if(tool==="eyedropper") {
        const targets = indices.length ? indices : [];
        if(!targets.length || targets.some(i=>shapes[i]?.locked)) throw Error("Select an unlocked target before sampling a color.");
        if(source) {
          const color=source.attrs.fill!==undefined&&source.attrs.fill!=="none"&&source.attrs.fill
            ? (source.gradient?.stops?.[0]?.color ?? source.attrs.fill)
            : source.attrs.stroke;
          if(!color||color==="none") throw Error("That shape has no solid color to sample.");
          const key=event.shiftKey?"stroke":"fill";
          const next=shapes.map((s,i)=>targets.includes(i)&&!s.locked?
            {...s,gradient:key==="fill"?undefined:s.gradient,attrs:{...s.attrs,[key]:color}}:s);
          commit(next,targets,undefined,"Sample color");
        }
      } else if(tool==="gradient") {
        const i=target>=0?target:index;
        if(!shapes[i]) throw Error("Select a shape to apply a gradient.");
        if(shapes[i].locked) throw Error("Unlock the selected layer first.");
        const bounds=editable(shapes[i]).path.bounds;
        if(!bounds.width || !bounds.height) throw Error("A fill gradient needs an area.");
        capture(event,{gradient:true,p,bounds,i});
      } else if(tool==="eraser") {
        capture(event,{eraser:true,p,points:[p]});
        setPreview({kind:"eraser",points:[p]});
      } else if(tool==="polygon" || tool==="star") {
        capture(event,{radial:true,p,tool});
      }
    } catch(error) {setError(error.message);}
    return true;
  }
  function move(event) {
    const action=drag.current;
    if(!action || !action.vector || action.id!==event.pointerId) return false;
    const p=point(event);
    if(action.pen) {
      action.out=p;
      const nodes=action.nodes;
      setPreview({kind:"pen",nodes:[...nodes.slice(0,-1),{...nodes.at(-1),out:p}]});
    } else if(action.node && action.working) {
      const list=action.working.children?.length ? action.working.children : [action.working];
      const part=list[action.part];
      const seg=part?.segments?.[action.n];
      if(!seg) return true;
      if(action.kind===0) {
        const delta=pt(p).subtract(pt(action.p));
        seg.point=seg.point.add(delta);
        seg.handleIn=seg.handleIn.add(delta);
        seg.handleOut=seg.handleOut.add(delta);
        action.p=p;
      } else if(action.kind===1) {
        seg.handleIn=pt(p).subtract(seg.point);
        if(event.altKey) seg.handleOut=seg.handleIn.multiply(-1);
      } else {
        seg.handleOut=pt(p).subtract(seg.point);
        if(event.altKey) seg.handleIn=seg.handleOut.multiply(-1);
      }
      setLive({[action.index]:withGeometry(action.source,action.working)});
    } else if(action.gradient) {
      setPreview({kind:"gradient",p:action.p,end:p,index:action.i});
    } else if(action.eraser) {
      action.points.push(p);
      setPreview({kind:"eraser",points:action.points});
    } else if(action.radial) {
      setPreview({kind:"radial",p:action.p,end:p,count:action.tool==="star"?star:polygon,star:action.tool==="star"});
    }
    return true;
  }
  function finish(event) {
    const action=drag.current;
    if(!action || !action.vector || action.id!==event.pointerId) return false;
    const accepted=event.type==="pointerup";
    const p=point(event);
    try {
      if(action.pen) {
        release(action);
        if(accepted) {
          const node=action.out?{x:action.p.x,y:action.p.y,out:action.out}:{x:action.p.x,y:action.p.y};
          const nextNodes=[...(action.nodes??[]),node];
          setPen({nodes:nextNodes});
          setPreview({kind:"pen",nodes:nextNodes});
        } else setPreview(null);
      } else if(action.node) {
        release(action);
        if(accepted && live?.[action.index]) {
          commit(shapes.map((s,i)=>i===action.index?live[action.index]:s),[action.index],undefined,"Move node");
        }
        setLive(null);
      } else if(action.gradient) {
        release(action);
        setPreview(null);
        if(accepted) {
          const b=action.bounds;
          const clampPoint=q=>pt({x:Math.min(b.x+b.width,Math.max(b.x,q.x)),y:Math.min(b.y+b.height,Math.max(b.y,q.y))});
          const from=clampPoint(action.p), to=clampPoint(p);
          if(from.getDistance(to)>pixel) {
            const gradient={type:"linear",from:[round(from.x),round(from.y)],to:[round(to.x),round(to.y)],
              stops:[{offset:0,color:colors[0]},{offset:1,color:colors[1]}]};
            const next=shapes.map((s,i)=>i===action.i?{...s,gradient,attrs:{...s.attrs,fill:colors[0]}}:s);
            commit(next,[action.i],undefined,"Apply gradient");
          }
        }
      } else if(action.eraser) {
        release(action);
        setPreview(null);
        if(accepted) {
          const next=erase(shapes,action.points,Math.max(pixel,diameter));
          if(next.length!==shapes.length || next.some((s,i)=>s!==shapes[i])) {
            const nextIndex=next.length ? Math.min(Math.max(index,0),next.length-1) : -1;
            commit(next,nextIndex>=0?[nextIndex]:[],undefined,"Erase");
          }
        }
      } else if(action.radial) {
        release(action);
        setPreview(null);
        if(accepted && distance(action.p,p)>pixel) {
          const shape={type:"path",attrs:{
            fill:colors[0],stroke:"none",
            d:radialPath(action.p,p,action.tool==="star"?star:polygon,action.tool==="star"),
          }};
          append(shape, action.tool==="star"?"Draw star":"Draw polygon");
          choose("select");
        }
      }
    } catch(error) {setError(error.message); setLive(null); setPreview(null);}
    return true;
  }
  function key(event) {
    if(!isVector) return false;
    if(event.key==="Enter" && pen) { finishPen(false); return true; }
    if(event.key==="Escape" && (pen||preview)) { setPen(null); setPreview(null); drag.current=null; return true; }
    return false;
  }

  const handleSize=6/zoom;
  let overlay=null;
  if(preview?.kind==="pen") {
    overlay=<path d={penPath(preview.nodes,false)} fill="none" stroke={ink} strokeWidth={round(unit)}
      strokeLinecap="round" strokeLinejoin="round" pointerEvents="none" />;
    if(pen?.nodes) overlay=<React.Fragment>{overlay}{pen.nodes.map((n,i)=>
      <circle key={i} cx={n.x} cy={n.y} r={i===0?handleSize*0.9:handleSize*0.65}
        fill={i===0?"var(--accent-active)":"white"} stroke="var(--accent-active)" strokeWidth={1/zoom}
        pointerEvents="none" />)}</React.Fragment>;
    if(preview.nodes.at(-1)?.out) overlay=<React.Fragment>{overlay}
      <path d={"M"+coords(preview.nodes.at(-1))+" L"+coords(preview.nodes.at(-1).out)} stroke="var(--accent-active)"
        strokeWidth={1/zoom} pointerEvents="none" /></React.Fragment>;
  } else if(preview?.kind==="radial") {
    overlay=<path d={radialPath(preview.p,preview.end,preview.count,preview.star)} fill={colors[0]} fillOpacity={0.35}
      stroke={colors[0]} strokeWidth={1.5/zoom} pointerEvents="none" />;
  } else if(preview?.kind==="eraser") {
    overlay=<circle cx={preview.points.at(-1).x} cy={preview.points.at(-1).y} r={Math.max(pixel,diameter)/2}
      fill="none" stroke="var(--accent-active)" strokeWidth={1/zoom} strokeDasharray={4/zoom+" "+3/zoom}
      pointerEvents="none" />;
  } else if(preview?.kind==="gradient") {
    overlay=<g pointerEvents="none">
      <line x1={preview.p.x} y1={preview.p.y} x2={preview.end.x} y2={preview.end.y}
        stroke={colors[0]} strokeWidth={2/zoom} />
      <circle cx={preview.p.x} cy={preview.p.y} r={handleSize} fill={colors[0]} stroke="white" strokeWidth={1/zoom} />
      <circle cx={preview.end.x} cy={preview.end.y} r={handleSize} fill={colors[1]} stroke="white" strokeWidth={1/zoom} />
    </g>;
  } else if(tool==="gradient" && selection?.gradient?.type==="linear") {
    const g=selection.gradient;
    overlay=<g pointerEvents="none">
      <line x1={g.from[0]} y1={g.from[1]} x2={g.to[0]} y2={g.to[1]} stroke={g.stops[0].color} strokeWidth={2/zoom} />
      <circle cx={g.from[0]} cy={g.from[1]} r={handleSize} fill={g.stops[0].color} stroke="white" strokeWidth={1/zoom} />
      <circle cx={g.to[0]} cy={g.to[1]} r={handleSize} fill={g.stops[1].color} stroke="white" strokeWidth={1/zoom} />
    </g>;
  }
  if(tool==="node" && editing) {
    const parts=editing.path.children?.length ? editing.path.children : [editing.path];
    const handles=[];
    parts.forEach((part,pi)=>part.segments.forEach((seg,si)=>{
      const a=seg.point;
      for(const [kind,handle,other] of [[1,seg.handleIn,2],[2,seg.handleOut,1]]) {
        if(!handle || (handle.x===0 && handle.y===0)) continue;
        const h=a.add(handle);
        handles.push(<g key={pi+":"+si+":"+kind}>
          <line x1={a.x} y1={a.y} x2={h.x} y2={h.y} stroke="var(--accent-active)" strokeWidth={1/zoom} pointerEvents="none" />
          <circle data-node={pi+":"+si+":"+kind} cx={h.x} cy={h.y} r={handleSize} fill="white"
            stroke="var(--accent-active)" strokeWidth={1.2/zoom} style={{cursor:"pointer"}} />
        </g>);
      }
    }));
    overlay=<React.Fragment>
      {overlay}
      {handles}
      {parts.map((part,pi)=>part.segments.map((seg,si)=>{
        const a=seg.point;
        const selectedNode=active && active[0]===pi && active[1]===si;
        return <circle key={"n"+pi+":"+si} data-node={pi+":"+si+":0"} cx={a.x} cy={a.y}
          r={selectedNode?handleSize*1.15:handleSize*0.85}
          fill={selectedNode?"var(--accent-active)":"white"} stroke="var(--accent-active)"
          strokeWidth={1.2/zoom} style={{cursor:"pointer"}} />;
      }))}
    </React.Fragment>;
  }

  let controls=null;
  if(tool==="polygon" || tool==="star") {
    controls=<FieldLabel label={tool==="star"?"Points":"Sides"}>
      {numericInput(tool==="star"?"Points":"Sides",tool==="star"?star:polygon,
        value=>{const n=Math.min(12,Math.max(3,Math.round(value))); if(tool==="star") setStar(n); else setPolygon(n);})}
    </FieldLabel>;
  } else if(tool==="text") {
    controls=<React.Fragment>
      <FieldLabel label="Text"><Input value={text} aria-label="Text" onChange={event=>setText(event.target.value)} /></FieldLabel>
      <FieldLabel label="Size">{numericInput("Size",round(fontSize),value=>setFontSize(Math.max(1,value)),"px")}</FieldLabel>
    </React.Fragment>;
  } else if(tool==="eraser") {
    controls=<FieldLabel label="Size">{numericInput("Eraser size",round(diameter),value=>setDiameter(Math.max(pixel,value)),"px")}</FieldLabel>;
  }
  if(tool==="gradient" || tool==="star" || tool==="polygon" || tool==="text") {
    controls=<React.Fragment>{controls}
      <FieldLabel label="Color A"><ColorInput value={colors[0]} onChange={value=>{if(typeof value==="string"&&value!==colors[0])setColors([value,colors[1]]);}} /></FieldLabel>
      <FieldLabel label="Color B"><ColorInput value={colors[1]} onChange={value=>{if(typeof value==="string"&&value!==colors[1])setColors([colors[0],value]);}} /></FieldLabel>
    </React.Fragment>;
  }

  return {
    tool: isVector ? tool : null,
    start, move, finish, key,
    overlay, controls, live,
    hint: hints[tool] ?? null,
  };
}

function numericInput(label,value,change,suffix) {
  return <PropertyInput letter={suffix?undefined:label} aria-label={label} suffix={suffix} value={value}
    allowArrowKeysChange onCommit={text=>{const n=parseFloat(text); if(Number.isFinite(n)) change(n);}} />;
}
