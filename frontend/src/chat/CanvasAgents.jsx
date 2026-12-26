import { VoiceDraft } from "./VoiceDraft.jsx";
import {
  React, Button, BotIcon, Popover, PopoverTrigger, PropertyPopover,
  PropertyGroup, PropertyRow, PropertyButton, PropertyInput, PropertySelect,
  ToolbarToggle, ToggleGroup, FieldLabel, useSceneManager, useOptionalSceneManager, wL,
} from "../runtime.js";
import { ranges, reviewSession, focusLayer, labelOf, resolveChanges } from "./agent-review.js";
import { inspectPage, pageFrames } from "./design-checks.js";
import { PagePreviewDialog } from "../properties/Metadata.jsx";
import { buildPagesHtml } from "../../../engine/own/page.mjs";

const noop = () => () => {};
const empty = { conversations: [] };
function useReview(manager) {
  const session = reviewSession(manager);
  React.useSyncExternalStore(session?.subscribe ?? noop, () => session?.revision);
  return session;
}
function displayNumber(key,n) {
  return key==="rotation" && typeof n==="number" ? -n*180/Math.PI : n;
}
function format(value,field) {
  if (field==="rotation" && typeof value==="number") return String(Math.round(displayNumber(field,value)*100)/100)+"°";
  if (value == null) return "Default";
  if (typeof value === "number") return String(Math.round(value*100)/100);
  if (Array.isArray(value)) return value.map(v=>v?.color ?? v?.type ?? "Item").join(", ") || "None";
  if (typeof value === "object") return value.name ?? value.id ?? "Custom";
  return String(value).slice(0,64);
}
function Adjustment({manager,node,field,label,min,max}) {
  const [number,setNumber] = React.useState(node.properties[field]);
  React.useEffect(()=>{
    const sync=()=>{if (!node.destroyed) setNumber(node.properties[field]);};
    manager.undoManager.on("changed",sync);
    return ()=>manager.undoManager.off("changed",sync);
  },[manager,node,field]);
  if (!Object.hasOwn(ranges,field) || typeof number !== "number" || node.destroyed) return null;
  const [low,high] = ranges[field];
  const a = Number.isFinite(min) ? Math.max(low,min) : low;
  const b = Number.isFinite(max) ? Math.min(high,max) : high;
  if (a>b) return null;
  return <FieldLabel label={label}>
    <PropertyInput aria-label={label} value={displayNumber(field,number)} letter={field.slice(0,1).toUpperCase()}
      step={field==="opacity" ? .01 : 1} allowArrowKeysChange
      onCommit={(raw,block)=>{
        const n = Number(raw);
        if (!block || !Number.isFinite(n) || manager.scenegraph.isReadonly || node.destroyed || manager.vectorDraft) return;
        const clamped = Math.min(b,Math.max(a,n));
        const value = field==="rotation" ? -clamped*Math.PI/180 : clamped;
        block.update(node,{[field]:value});
        setNumber(value);
      }} />
  </FieldLabel>;
}
function ChangeList({manager,session,selected,setSelected}) {
  const run = session.runs.find(r=>r.id===selected) ?? session.runs[0];
  const [message,setMessage] = React.useState("");
  React.useEffect(()=>setMessage(""),[run?.id]);
  if (!run) return <PropertyGroup><PropertyRow title="No agent edits this session" /></PropertyGroup>;
  const pending = run.entries.filter(e=>!e.status);
  const resolve = (entries,revert) => {
    try { resolveChanges(manager,run,entries,revert); setMessage(""); }
    catch(error){ setMessage(error.message); }
  };
  const busy = session.chat?.conversations.get(run.agent)?.isRunning;
  return <React.Fragment>
    <PropertyGroup>
      <PropertySelect aria-label="Checkpoint" className="w-full" value={run.id}
        options={session.runs.map(r=>({value:r.id,label:new Date(r.time).toLocaleTimeString([], {hour:"2-digit",minute:"2-digit"})+" · "+r.title}))}
        onChange={id=>{setSelected(id);setMessage("")}} />
      <PropertyRow title={busy ? "Agent working…" : pending.length+" pending"}>
        <PropertyButton disabled={!pending.length || busy} onClick={()=>resolve(pending,false)}>Keep all</PropertyButton>
        <PropertyButton disabled={!pending.length || busy} onClick={()=>resolve(pending,true)}>Restore all</PropertyButton>
      </PropertyRow>
      {message && <div role="alert" className="text-xxs text-muted-foreground">{message}</div>}
    </PropertyGroup>
    {!!run.controls?.length && (!run.entries.length || run.entries.some(e=>e.status!=="Restored")) && !busy && !manager.scenegraph.isReadonly && <PropertyGroup>
      <PropertyRow title="Adjust result"/>
      {run.controls.map((c,i)=><Adjustment key={run.id+i} manager={manager} {...c}/>)}
    </PropertyGroup>}
    {run.entries.map((entry,i)=><PropertyGroup key={run.id+i}>
      <PropertyRow title={entry.name}>
        <PropertyButton disabled={!entry.primary || entry.primary.destroyed} onClick={()=>focusLayer(manager,entry.primary)}>Locate</PropertyButton>
      </PropertyRow>
      {[...entry.fields].map(([node,fields],index)=><div key={index} className="grid gap-1">
        {entry.fields.size>1 && <div className="truncate text-muted-foreground">{labelOf(node)}</div>}
        {[...fields].map(([key,pair])=><div key={key} className="truncate" title={key+" · "+format(pair.before,key)+" → "+format(pair.after,key)}>
          {key[0].toUpperCase()+key.slice(1)} · {format(pair.before,key)} → {format(pair.after,key)}
        </div>)}
        {!busy && !node.destroyed && !manager.scenegraph.isReadonly && entry.status!=="Restored" &&
          [...fields.keys()].filter(k=>Object.hasOwn(ranges,k)).map(k=>
            <Adjustment key={k} manager={manager} node={node} field={k} label={k==="rotation" ? "Angle" : k[0].toUpperCase()+k.slice(1)}/>)}
      </div>)}
      <PropertyRow title={entry.status ?? entry.summary}>
        {!entry.status && !busy && <React.Fragment>
          <PropertyButton onClick={()=>resolve([entry],false)}>Keep</PropertyButton>
          <PropertyButton onClick={()=>resolve([entry],true)}>Revert</PropertyButton>
        </React.Fragment>}
      </PropertyRow>
    </PropertyGroup>)}
  </React.Fragment>;
}

function Checks({manager,close}) {
  const [audit,setAudit]=React.useState(()=>inspectPage(manager));
  const frames = pageFrames(manager);
  const [start,setStart]=React.useState(frames[0]?.id);
  const selected = [...manager.selectionManager.selectedNodes];
  const compare = selected.length>=2 ? selected : frames;
  const [base,setBase]=React.useState(compare[0]?.id);
  const [other,setOther]=React.useState(compare[1]?.id);
  const options = nodes=>nodes.map(node=>({value:node.id,label:labelOf(node)}));
  const pair = [base,other].map(id=>compare.find(n=>n.id===id));
  return <React.Fragment>
    <PropertyGroup>
      <PropertyRow title={"Design checks · "+audit.issues.length}>
        <PropertyButton onClick={()=>setAudit(inspectPage(manager))}>Check again</PropertyButton>
      </PropertyRow>
      {!audit.issues.length && <div className="text-muted-foreground">No issues detected on this page.</div>}
      {audit.issues.map(({node,message},i)=><PropertyButton key={i} onClick={()=>focusLayer(manager,node)} title={labelOf(node)}>
        <span className="truncate">{message}</span>
      </PropertyButton>)}
    </PropertyGroup>
    <PropertyGroup>
      <PropertyRow title="Page flow" />
      {!!frames.length && <FieldLabel label="Start"><PropertySelect aria-label="Starting frame" className="w-full" value={start} options={options(frames)} onChange={setStart}/></FieldLabel>}
      {audit.links.map(({node,from,goto,target},i)=><PropertyRow key={i} title={from+" → "+goto}>
        <PropertyButton onClick={()=>focusLayer(manager,node)}>Source</PropertyButton>
        {target && <PropertyButton onClick={()=>focusLayer(manager,target)}>Target</PropertyButton>}
      </PropertyRow>)}
      <PropertyButton onClick={()=>{
        close();
        wL.emit("openModal",<PagePreviewDialog html={buildPagesHtml(manager,frames.find(f=>f.id===start))}/>);
      }}>Preview flow</PropertyButton>
    </PropertyGroup>
    {compare.length>1 && <PropertyGroup>
      <PropertyRow title="Compare variations"/>
      <FieldLabel label="Base"><PropertySelect aria-label="Base" className="w-full" value={base} options={options(compare)} onChange={setBase}/></FieldLabel>
      <FieldLabel label="Other"><PropertySelect aria-label="Other" className="w-full" value={other} options={options(compare)} onChange={setOther}/></FieldLabel>
      <PropertyButton disabled={!pair.every(Boolean)||base===other} onClick={()=>{
        manager.selectionManager.setSelection(new Set(pair));
        manager.camera.zoomToBounds(manager.selectionManager.getWorldspaceBounds(),50,{animate:!matchMedia("(prefers-reduced-motion: reduce)").matches});
        close();
      }}>Fit both on canvas</PropertyButton>
      {pair[1]?.children.map(node=><PropertyRow title={labelOf(node)} key={node.id}>
        <PropertyButton onClick={()=>{
          manager.selectionManager.setSelection(new Set([node]));
          manager.selectionManager.copyToClipboard();
        }}>Copy layer</PropertyButton>
      </PropertyRow>)}
    </PropertyGroup>}
  </React.Fragment>;
}

function Notes({session,prompt}) {
  const key=session.memoryKey;
  const [value,setValue]=React.useState(()=>{try{return key && localStorage.getItem(key) || ""}catch{return ""}});
  const [status,setStatus]=React.useState("");
  function save(text) {
    try {
      if (text) localStorage.setItem(key,text);
      else localStorage.removeItem(key);
      setValue(text);
      setStatus(text?"Saved on this device":"Removed");
    } catch {setStatus("Storage unavailable")}
  }
  return <PropertyGroup>
    <PropertyRow title="Project notes">
      <PropertyButton disabled={!key} onClick={()=>save("")}>Clear</PropertyButton>
      <PropertyButton disabled={!key} onClick={()=>save(value.trim())}>Save</PropertyButton>
    </PropertyRow>
    <textarea className="w-full rounded-sm bg-control p-2 text-xxs" rows={5} maxLength={4000}
      aria-label="Project notes" placeholder="Decisions for this design" value={value}
      onChange={e=>{setValue(e.target.value);setStatus("")}}/>
    <div className="text-muted-foreground">{status || "Private to this file on this device. Add to a prompt to share."}</div>
    <PropertyButton disabled={!value.trim()} onClick={()=>prompt("Project notes · "+value.trim())}>Add to prompt</PropertyButton>
  </PropertyGroup>;
}

function useFollow(manager,agent,setAgent) {
  React.useEffect(()=>{
    if (!agent) return;
    const stop = e=>{if(!e.target.closest?.("[data-agent-tools]")) setAgent(null)};
    window.addEventListener("wheel",stop,true);
    window.addEventListener("pointerdown",stop,true);
    const timer=setInterval(()=>{
      const cursor=manager.agentCursors.cursors.get(agent);
      if (!cursor || cursor.page!==manager.activePage || manager.vectorDraft) return;
      const {x,y}=cursor.motion, c=manager.camera;
      if (!Number.isFinite(x+y)) return;
      const point=c.toScreen(x,y);
      if (point.x>100 && point.x<c.screenWidth-100 && point.y>100 && point.y<c.screenHeight-100) return;
      const t=matchMedia("(prefers-reduced-motion: reduce)").matches ? 1 : .3;
      c.setView(c.centerX+(x-c.centerX)*t,c.centerY+(y-c.centerY)*t,c.zoom);
    },80);
    return ()=>{clearInterval(timer);window.removeEventListener("wheel",stop,true);window.removeEventListener("pointerdown",stop,true)};
  },[manager,agent]);
}

export function ReviewSummary({conversation}) {
  const manager=useOptionalSceneManager();
  const session=useReview(manager);
  const run=session?.runs.find(r=>r.agent===conversation.id);
  if (!run || conversation.isRunning) return null;
  const count=run.entries.filter(e=>!e.status).length;
  return count ? <PropertyButton className="w-full" onClick={()=>manager.eventEmitter.emit("openReview",run.id)}>
    Review changes · {count}
  </PropertyButton> : null;
}

export function CanvasAgents() {
  const manager=useSceneManager(), session=useReview(manager), chat=session.chat;
  const snapshot=React.useSyncExternalStore(chat?.subscribe ?? noop,()=>chat?.getSnapshot() ?? empty);
  const [open,setOpen]=React.useState(false), [tab,setTab]=React.useState("Agents");
  const [selected,setSelected]=React.useState(null), [follow,setFollow]=React.useState(null);
  useFollow(manager,follow,setFollow);
  React.useEffect(()=>{
    function review(id){setSelected(id);setTab("Review");setOpen(true)}
    manager.eventEmitter.on("openReview",review);
    return ()=>manager.eventEmitter.off("openReview",review);
  },[manager]);
  function prompt(text=""){
    setOpen(false);
    requestAnimationFrame(()=>manager.eventEmitter.emit("canvasPrompt",text));
  }
  const running=snapshot.conversations.filter(c=>c.isRunning);
  React.useEffect(()=>{if(follow && !snapshot.conversations.some(c=>c.id===follow && c.isRunning))setFollow(null)},[follow,snapshot]);
  const pending=session.runs.reduce((n,r)=>n+r.entries.filter(e=>!e.status).length,0);
  return <Popover open={open} onOpenChange={setOpen}>
    <PopoverTrigger asChild>
      <Button variant={open?"outline":"ghost"} size="icon" className="relative w-7 h-7" aria-label="Agent tools" title="Agent tools">
        <BotIcon className="size-4"/>
        {!!pending && <span className="absolute right-0 top-0 size-1.5 rounded-full bg-primary"/>}
      </Button>
    </PopoverTrigger>
    <PropertyPopover side="right" align="end" sideOffset={10} className="p-0" data-agent-tools=""
      style={{width:"min(318px, calc(100vw - 76px))",maxHeight:"min(590px, 80vh)",overflowY:"auto"}}>
      <div className="text-xxs">
        <PropertyGroup>
          <PropertyRow title="Agent tools"/>
          <ToggleGroup>{["Agents","Review","Checks","Notes"].map(t=>
            <ToolbarToggle key={t} active={tab===t} tooltip={t} onClick={()=>setTab(t)}>{t}</ToolbarToggle>)}</ToggleGroup>
        </PropertyGroup>
        {tab==="Review" && <ChangeList {...{manager,session,selected,setSelected}}/>}
        {tab==="Checks" && <Checks manager={manager} close={()=>setOpen(false)}/>}
        {tab==="Notes" && <Notes key={session.memoryKey} session={session} prompt={prompt}/>}
        {tab==="Agents" && <React.Fragment>
          <PropertyGroup>
            <PropertyRow title={running.length ? running.length+" running" : "No active tasks"}/>
            <PropertyButton onClick={()=>prompt()}>Ask about selection</PropertyButton>
            <PropertyButton onClick={()=>prompt("[Design critique] Review the selected design without editing. Give prioritized, specific suggestions and wait for approval.")}>Draft a critique request</PropertyButton>
            <div className="text-muted-foreground">Choose a reviewer in the model picker before sending. Provider usage applies.</div>
          </PropertyGroup>
          <PropertyGroup><PropertyRow title="Voice input"/><VoiceDraft insert={prompt}/></PropertyGroup>
          {running.map(c=>{
            const node=manager.agentCursors.cursors.get(c.id)?.nextGesture?.node ?? session.runs.find(r=>r.agent===c.id)?.entries.at(-1)?.primary;
            return <PropertyGroup key={c.id}>
              <PropertyRow title={c.title || c.modelID || "Agent"}>
                <PropertyButton onClick={()=>chat.stopConversation(c.id)}>Stop</PropertyButton>
              </PropertyRow>
              <div className="truncate text-muted-foreground">{c.parentConversationId?"Subtask · ":""}{c.modelID}</div>
              <PropertyRow title={node ? labelOf(node) : "Working"}>
                {node && <PropertyButton onClick={()=>focusLayer(manager,node)}>Locate</PropertyButton>}
                <PropertyButton onClick={()=>setFollow(follow===c.id?null:c.id)}>{follow===c.id?"Unfollow":"Follow"}</PropertyButton>
                {chat.supportsSteering(c.id)&&<PropertyButton onClick={()=>{chat.selectConversation(c.id);prompt()}}>Steer</PropertyButton>}
              </PropertyRow>
            </PropertyGroup>
          })}
        </React.Fragment>}
      </div>
    </PropertyPopover>
  </Popover>;
}
