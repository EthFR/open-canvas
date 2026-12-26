import { React, PropertyButton } from "../runtime.js";

// Start only on explicit press. Recognition may be provided by an online service.
export function VoiceDraft({insert}) {
  const Speech = window.SpeechRecognition ?? window.webkitSpeechRecognition;
  const engine = React.useRef(null);
  const [recording,setRecording] = React.useState(false);
  const [draft,setDraft] = React.useState("");
  const [error,setError] = React.useState("");
  React.useEffect(()=>()=>{
    const active=engine.current;
    engine.current=null;
    active?.abort();
  },[]);
  if (!Speech) return <div className="text-muted-foreground">Speech recognition unavailable in this browser. Use system dictation in the composer.</div>;
  function start() {
    if (engine.current) return;
    const active = new Speech();
    active.lang = navigator.language;
    active.continuous = true;
    active.interimResults = true;
    const before=draft;
    active.onresult = e=>{
      if (active === engine.current)
        setDraft([before,...Array.from(e.results,r=>r[0].transcript)].join(" ").trim());
    };
    active.onerror = e=>{if (active===engine.current) setError("Dictation stopped · "+e.error)};
    active.onend = ()=>{
      if (active!==engine.current) return;
      engine.current=null;
      setRecording(false);
    };
    setError("");
    try { engine.current=active;active.start();setRecording(true); }
    catch { engine.current=null;setError("Unable to start dictation"); }
  }
  const stop = ()=>engine.current?.stop();
  return <React.Fragment>
    <div className="text-muted-foreground">Your browser may send audio to its speech service.</div>
    <PropertyButton aria-pressed={recording} onPointerDown={e=>{
      if (e.button!==0) return;
      e.currentTarget.setPointerCapture(e.pointerId);start();
    }} onPointerUp={stop} onPointerCancel={stop}
      onKeyDown={e=>{if (e.key===" " && !e.repeat) start()}} onKeyUp={e=>{if(e.key===" ") stop()}} onBlur={stop}>
      {recording ? "● Recording · release to stop" : "Hold to dictate"}
    </PropertyButton>
    {error && <div role="alert">{error}</div>}
    {draft && <React.Fragment>
      <textarea className="w-full rounded-sm bg-control p-2" aria-label="Transcript" rows={3}
        value={draft} onChange={e=>setDraft(e.target.value)}/>
      <PropertyButton disabled={recording} onClick={()=>insert(draft)}>Add transcript to prompt</PropertyButton>
    </React.Fragment>}
  </React.Fragment>;
}
