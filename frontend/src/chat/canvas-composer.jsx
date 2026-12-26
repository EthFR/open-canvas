import { React } from "../runtime.js";
import { setScope } from "./agent-review.js";

export function useAgentScope(manager, chat, account, workspace, uri) {
  const user = account.getState().session?.user?.id;
  React.useLayoutEffect(() => {
    if (!manager) return;
    setScope(manager,chat,uri && JSON.stringify(["pen.notes.v1", user ?? "local", workspace, String(uri)]));
  }, [manager, chat, user, workspace, uri]);
}

// Reuse the live composer. All provider selection, queueing and permission checks
// remain on its normal submit path, including after switching model.
export function useCanvasPrompt(manager, panel, input, conversation, fullscreen) {
  const [anchor, setAnchor] = React.useState(null);
  React.useEffect(() => {
    if (!manager || fullscreen) return;
    function dismiss() { setAnchor(null); }
    function open(text = "") {
      const editor = input.current;
      if (!editor) return;
      const bounds = manager.selectionManager.getWorldspaceBounds();
      if (bounds && panel.current) {
        const camera = manager.camera;
        const point = camera.toScreen(bounds.centerX, bounds.y + bounds.height);
        const host = panel.current.offsetParent?.getBoundingClientRect() ?? {left:0,top:0};
        const width = Math.min(450, window.innerWidth - 32);
        const left = Math.max(12, Math.min(window.innerWidth-width-12,point.x-width/2));
        const top = Math.max(64, Math.min(window.innerHeight-160,point.y+18));
        setAnchor({left:left-host.left,top:top-host.top,bottom:"auto",right:"auto",width,transform:"none"});
      }
      if (text) {
        const current = editor.getValue();
        editor.setValue(current ? current + "\n" + text : text);
      }
      if (bounds) editor.attachSelection?.();
      editor.focus();
    }
    function key(e) {
      if (e.key === "Escape" && anchor) {
        e.stopImmediatePropagation();
        e.preventDefault();
        input.current?.blur();
        dismiss();
      } else if ((e.metaKey || e.ctrlKey) && e.key === "/" && !manager.vectorDraft) {
        e.preventDefault();
        open();
      }
    }
    manager.eventEmitter.on("canvasPrompt",open);
    manager.eventEmitter.on("selectionChange",dismiss);
    manager.eventEmitter.on("promptSent",dismiss);
    window.addEventListener("keydown",key,true);
    return () => {
      manager.eventEmitter.off("canvasPrompt",open);
      manager.eventEmitter.off("selectionChange",dismiss);
      manager.eventEmitter.off("promptSent",dismiss);
      window.removeEventListener("keydown",key,true);
    };
  }, [manager,panel,input,anchor,conversation,fullscreen]);
  React.useEffect(() => setAnchor(null), [manager,conversation,fullscreen]);
  return anchor;
}
