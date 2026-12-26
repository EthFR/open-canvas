import { React } from "../runtime.js";

// Only store stable identifiers. The caller owns the icons, actions and permissions.
function restore(key, defaults) {
  try {
    const saved = JSON.parse(localStorage.getItem(key));
    const ids = defaults.flatMap(slot => slot.tools);
    const actual = saved.flatMap(slot => slot.tools);
    const groups = defaults.filter(slot => slot.group);
    if (actual.length === ids.length && ids.every(id => actual.includes(id)) &&
        groups.length === saved.filter(slot => slot.group).length &&
        groups.every(group => saved.some(slot => slot.group && slot.id === group.id)) &&
        saved.every(slot => Array.isArray(slot.tools) && (slot.group ||
          (slot.tools.length === 1 && slot.id === slot.tools[0])))) return saved;
  } catch {}
  return defaults;
}

function move(slots, id, group, index) {
  const next = slots.map(slot => ({ ...slot, tools: [...slot.tools] }));
  const source = next.find(slot => slot.tools.includes(id));
  const target = group ? next.find(slot => slot.id === group).tools : next;
  const list = source.group ? source.tools : next;
  const from = list.indexOf(source.group ? id : source);
  list.splice(from, 1);
  if (target === list && from < index) index--;
  target.splice(index, 0, group ? id : { id, tools: [id] });
  return next;
}

export function useToolLayout(mode, defaults, disabled) {
  const key = "pen.toolbar.v1." + mode;
  const [slots, setSlots] = React.useState(() => restore(key, defaults));
  const [open, setOpen] = React.useState(null);
  const cleanup = React.useRef(null);
  const positions = React.useRef(null);
  const selector = '[data-rail="' + mode + '"]';
  const rail = () => Array.from(document.querySelectorAll(selector));
  React.useEffect(() => () => cleanup.current?.(), [disabled]);
  React.useLayoutEffect(() => {
    const old = positions.current;
    positions.current = null;
    if (!old || matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    for (const el of rail()) {
      const dy = old.get(el.dataset.slot) - el.getBoundingClientRect().top;
      if (dy) el.animate([{ transform: "translateY(" + dy + "px)" }, { transform: "none" }],
        { duration: 150, easing: "ease-out" });
    }
  }, [slots]);

  function save(next) {
    positions.current = new Map(rail().map(el => [el.dataset.slot, el.getBoundingClientRect().top]));
    setSlots(next);
    setOpen(null);
    try { localStorage.setItem(key, JSON.stringify(next)); } catch {}
  }

  function start(event, id) {
    if (disabled || !id || event.button !== 0 || !event.isPrimary) return;
    cleanup.current?.();
    const { pointerId, clientX, clientY } = event;
    const source = event.currentTarget;
    const controller = new AbortController();
    const listen = (type, fn) => window.addEventListener(type, fn, { capture: true, signal: controller.signal });
    let ghost, marker, hover, timer;
    function targetAt(x, y) {
      const menu = document.elementFromPoint(x, y)?.closest('[data-tool-menu="' + mode + '"]');
      const rows = menu ? Array.from(menu.querySelectorAll("[data-member]")) : rail();
      const group = menu?.dataset.slot;
      if (!rows.length && menu) return { group, index: 0, box: menu.getBoundingClientRect() };
      for (const [index, row] of rows.entries()) {
        const r = row.getBoundingClientRect();
        if (!menu && (x < r.left - 6 || x > r.right + 6 || y < r.top - 5 || y > r.bottom + 5)) continue;
        if (menu && y > r.bottom && index < rows.length - 1) continue;
        if (!menu && row.dataset.group && y > r.top + 7 && y < r.bottom - 7)
          return { group: row.dataset.slot, index: Infinity, box: r };
        const after = y >= r.top + r.height / 2;
        return { group, index: index + Number(after), line: after ? r.bottom + 1 : r.top - 2, rect: r };
      }
    }
    function update(e) {
      if (e.pointerId !== pointerId) return;
      const x = e.clientX, y = e.clientY;
      if (!ghost) {
        if (Math.hypot(x - clientX, y - clientY) < 5) return;
        ghost = document.createElement("div");
        ghost.className = "bg-island rounded-island shadow-island";
        ghost.setAttribute("aria-hidden", "true");
        ghost.style.cssText = "position:fixed;pointer-events:none;z-index:2147483647;display:grid;place-items:center;width:30px;height:30px;opacity:.9";
        const icon = source.querySelector("svg:not(.size-3)");
        if (icon) ghost.append(icon.cloneNode(true));
        marker = document.createElement("div");
        document.body.append(ghost, marker);
        source.setPointerCapture?.(pointerId);
        document.documentElement.dataset.movingTool = mode;
      }
      e.preventDefault();
      e.stopImmediatePropagation();
      ghost.style.left = x + 11 + "px";
      ghost.style.top = y + 11 + "px";
      const target = targetAt(x, y);
      const group = target?.box && target.group;
      if (hover !== group) {
        clearTimeout(timer);
        hover = group;
        if (group) timer = setTimeout(() => setOpen(group), 320);
      }
      marker.hidden = !target;
      if (!target) return;
      const r = target.box || target.rect;
      const color = "var(--accent-active, #56b6f5)";
      Object.assign(marker.style, {
        position: "fixed", pointerEvents: "none", zIndex: 2147483646,
        left: r.left + "px", width: r.width + "px", top: (target.line ?? r.top) + "px",
        height: target.box ? r.height + "px" : "2px", borderRadius: "6px",
        background: target.box ? "transparent" : color, outline: target.box ? "2px solid " + color : "none",
      });
    }
    function end(cancelled = false) {
      controller.abort();
      clearTimeout(timer);
      cleanup.current = null;
      if (!ghost) return;
      ghost.remove();
      marker.remove();
      delete document.documentElement.dataset.movingTool;
      setOpen(null);
      // A release on the original button can still synthesize a click.
      const block = e => { e.preventDefault(); e.stopImmediatePropagation(); };
      window.addEventListener("click", block, true);
      const release = () => {
        window.removeEventListener("click", block, true);
        window.removeEventListener("pointerdown", release, true);
      };
      if (cancelled) window.addEventListener("pointerdown", release, true);
      else setTimeout(release, 0);
    }
    cleanup.current = end;
    listen("pointermove", update);
    listen("pointerup", e => {
      if (e.pointerId !== pointerId) return;
      if (ghost) {
        e.preventDefault();
        e.stopImmediatePropagation();
        const target = targetAt(e.clientX, e.clientY);
        if (target) save(move(slots, id, target.group, target.index));
      }
      end();
    });
    listen("keydown", e => {
      if (e.key === "Escape" && ghost) {
        e.preventDefault();
        e.stopImmediatePropagation();
        end(true);
      }
    });
    listen("pointercancel", () => end());
    listen("blur", e => { if (e.target === window) end(); });
  }

  function actions(slot, id) {
    const items = [];
    function add(name, run) {
      items.push({ kind: "action", id: name, label: { id: "toolbar." + name, defaultMessage: name }, run });
    }
    if (id) {
      const list = slot.group ? slot.tools : slots;
      const index = list.indexOf(slot.group ? id : slot);
      const parent = slot.group ? slot.id : null;
      const place = (group, at) => () => save(move(slots, id, group, at));
      if (index > 0) add("Move up", place(parent, index - 1));
      if (index < list.length - 1) add("Move down", place(parent, index + 2));
      if (parent) add("Move to toolbar", place(null, slots.indexOf(slot) + 1));
      for (const group of defaults.filter(g => g.group && g.id !== parent))
        add("Move to " + group.label, place(group.id, Infinity));
    }
    add("Reset toolbar", () => save(defaults));
    return items;
  }
  return { slots: disabled ? defaults : slots, open, setOpen, start, actions, reset: () => save(defaults) };
}
