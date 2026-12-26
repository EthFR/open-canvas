// Keep native undo actions in memory, scoped to this editor and document.
const sessions = new WeakMap();
const scopes = new WeakMap();
const expired = new WeakMap();
export function setScope(manager, chat, memoryKey) {
  const old = scopes.get(manager);
  if (old && old.memoryKey !== memoryKey) {
    const ids = expired.get(manager) ?? new Set();
    for (const id of sessions.get(manager)?.active.keys() ?? []) ids.add(id);
    expired.set(manager,ids);
    resetReview(manager);
  }
  scopes.set(manager,{chat,memoryKey});
  const session = reviewSession(manager);
  Object.assign(session,{chat,memoryKey});
  session.notify();
}
export const ranges = {width:[1,10000],height:[1,10000],opacity:[0,1],fontSize:[1,512],gap:[0,1000],rotation:[-360,360]};
export function suggest(manager,call,id,field,label,min,max) {
  const node = typeof id==="string" && manager.scenegraph.getNodeByPath(id);
  if (!node || node.destroyed || node.page?.document !== call.document ||
    !Object.hasOwn(ranges,field) || typeof node.properties[field]!=="number" ||
    typeof label!=="string" || !label.trim() || label.length>24 ||
    !Number.isFinite(min) || !Number.isFinite(max) || min>=max ||
    min<ranges[field][0] || max>ranges[field][1]) throw Error("Invalid adjustment target or range");
  const items = call.suggestions ??= [];
  if(items.length>=8) throw Error("Up to eight controls per call");
  items.push({node,field,label,min,max});
}
const changes = new WeakMap();
export function rememberProperties(action, previous) {
  changes.set(action, previous);
}
export function reviewSession(manager) {
  if (!manager) return;
  const document = manager.documentManager.document;
  let session = sessions.get(manager);
  if (!session || session.document !== document) {
    const listeners = new Set();
    session = {
      ...scopes.get(manager), document, runs: [], active: new Map(), revision: 0,
      subscribe(fn) { listeners.add(fn); return () => listeners.delete(fn); },
      notify() { session.revision++; for (const fn of listeners) fn(); },
    };
    sessions.set(manager, session);
  }
  return session;
}
export function resetReview(manager) {
  const session = sessions.get(manager);
  sessions.delete(manager);
  session?.notify();
}
export function beginRun(manager, conversation, prompt) {
  const session = reviewSession(manager);
  if (!session) return;
  const run = { id: crypto.randomUUID(), agent: conversation, time: Date.now(),
    title: prompt.slice(0, 90), critique: prompt.includes("[Design critique]"), entries: [] };
  expired.get(manager)?.delete(conversation);
  session.active.set(conversation, run);
  return run;
}
export function reviewContext(manager, agent, call) {
  const session = reviewSession(manager);
  const run = session.active.get(agent) ?? { id: call, agent, time: Date.now(), title: agent || "Canvas edit", entries: [] };
  return { session, run };
}
export function validContext(manager, context) {
  const current = reviewSession(manager);
  const active = current.active.get(context.run.agent);
  return !expired.get(manager)?.has(context.run.agent) && current === context.session && (!active || active === context.run);
}
export function labelOf(node) {
  return node?.properties?.resolved?.name || node?.type || "Layer";
}
function currentValue(node, key) { return node.properties[key]; }
function makeEntry(actions, structural, added) {
  const nodes = [...new Set(actions.map(a => a.node).filter(Boolean))];
  const primary = added[0] ?? nodes.find(n => !n.isPage) ?? nodes[0];
  const fields = new Map();
  for (const action of actions) {
    const node = action.node;
    if (!node) continue;
    if (!fields.has(node)) fields.set(node, new Map());
    const keys = fields.get(node);
    for (const [key, before] of Object.entries(changes.get(action) ?? {}))
      if (!keys.has(key)) keys.set(key, { before, after: currentValue(node,key) });
  }
  const checks = [];
  for (const [node, keys] of fields) {
    const parent = node.parent, destroyed = node.destroyed;
    checks.push(() => node.destroyed === destroyed && node.parent === parent);
    for (const [key, pair] of keys)
      checks.push(() => Object.is(currentValue(node,key), pair.after));
  }
  if (structural) {
    const parents = new Set(actions.flatMap(a => [a.parent, a.node?.parent]).filter(Boolean));
    for (const parent of parents) {
      const order = [...parent.children];
      checks.push(() => order.length === parent.children.length && order.every((n,i) => n === parent.children[i]));
    }
  }
  return { actions, fields, primary, structural, name: labelOf(primary), nodes,
    summary: added.length ? "Added " + added.length : structural ? "Structure" : "Updated",
    safe: () => checks.every(check => check()) };
}
export function recordChanges(manager, call) {
  const {session, run} = call.review;
  const actions = call.block.rollback;
  if (call.suggestions?.length) run.controls = call.suggestions.filter(s=>!s.node.destroyed);
  if (!actions.length && !call.suggestions?.length) return;
  const structural = actions.some(a => !changes.has(a) || !a.node || a.node.prototype);
  const groups = new Map();
  for (const action of actions) {
    const key = structural ? null : action.node;
    if (!groups.has(key)) groups.set(key, []);
    groups.get(key).push(action);
  }
  for (const group of groups.values()) {
    const entry = makeEntry(group, structural, structural ? call.block.topLevelAddedNodes() : []);
    entry.stack = actions;
    entry.call = call.id;
    run.entries.push(entry);
  }
  session.runs = [run, ...session.runs.filter(r => r !== run)].slice(0, 30);
  session.notify();
}
export function resolveChanges(manager, run, entries, revert) {
  const session = reviewSession(manager);
  if (!session.runs.includes(run)) throw Error("This checkpoint is no longer available.");
  if (revert) {
    if (manager.scenegraph.isReadonly || manager.vectorDraft) throw Error("Return to an editable canvas first.");
    const stack = manager.undoManager.undoStack;
    const ordered = [...entries].sort((a,b) => run.entries.indexOf(a) - run.entries.indexOf(b));
    const inverses = [];
    try {
      for (const entry of ordered.reverse()) {
        const index = stack.findIndex(item => item.actions === entry.stack);
        if (index < 0 || !entry.safe() || (entry.structural && stack.slice(index + 1).some(item =>
          !entries.some(e => e.stack === item.actions)))) {
          throw Error("Later edits overlap this change. Keep it or undo those edits first.");
        }
        manager.undoManager.replay(entry.actions, inverses);
      }
      manager.undoManager.pushUndo(inverses);
    } catch (error) {
      if (inverses.length) manager.undoManager.replay(inverses, null);
      throw error;
    }
  }
  for (const entry of entries) entry.status = revert ? "Restored" : "Kept";
  session.notify();
}
export function focusLayer(manager, node, select = true) {
  if (!node || node.destroyed || !node.page || manager.vectorDraft) return;
  if (node.page !== manager.activePage && manager.canBeActive(node.page)) manager.setActivePage(node.page);
  if (select) manager.selectionManager.selectNode(node);
  manager.camera.zoomToBounds(node.getWorldBounds(), 72, { animate: !matchMedia("(prefers-reduced-motion: reduce)").matches });
}
