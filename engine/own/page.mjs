import { PAGE_CLASSES_CSS, classForPage } from "./classes.mjs";

// Builds a real HTML/CSS page bundle from the active design page. Every top
// level frame becomes an interactive page, its elements become absolute HTML
// elements, and per element CSS (metadata.css) is applied as written.
const escapeHtml = (value) =>
  String(value ?? "").replace(
    /[&<>"']/g,
    (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c],
  );

const HEX = /^#([0-9a-f]{3}|[0-9a-f]{6}|[0-9a-f]{8})$/i;

function colorOf(fills) {
  if (!Array.isArray(fills)) return undefined;
  for (let i = fills.length - 1; i >= 0; i--) {
    const fill = fills[i];
    if (fill && fill.enabled !== false && typeof fill.color === "string" && HEX.test(fill.color)) {
      return fill.color;
    }
  }
  return undefined;
}

function slug(node) {
  return String(node?.properties?.name ?? node?.properties?.resolved?.name ?? node?.id ?? "");
}

function styleOf(node, origin) {
  const p = node.properties.resolved;
  const b = node.getWorldBounds();
  const parts = [
    `left:${(b.minX - origin.minX).toFixed(2)}px`,
    `top:${(b.minY - origin.minY).toFixed(2)}px`,
    `width:${Math.max(0, b.maxX - b.minX).toFixed(2)}px`,
    `height:${Math.max(0, b.maxY - b.minY).toFixed(2)}px`,
  ];
  const background = colorOf(p.fills);
  if (background) parts.push(`background:${background}`);
  if (p.opacity != null && p.opacity !== 1) parts.push(`opacity:${p.opacity}`);
  if (node.type === "ellipse") parts.push("border-radius:50%");
  else if (p.cornerRadius?.some((r) => r)) {
    parts.push(`border-radius:${p.cornerRadius.map((r) => `${r}px`).join(" ")}`);
  }
  if (node.type === "text") {
    if (p.fontSize) parts.push(`font-size:${p.fontSize}px`);
    if (p.fontFamily) parts.push(`font-family:${p.fontFamily}`);
    if (p.fontWeight) parts.push(`font-weight:${p.fontWeight}`);
    if (p.lineHeight) parts.push(`line-height:${p.lineHeight}`);
    if (p.textAlign) parts.push(`text-align:${p.textAlign}`);
    if (background) parts.push(`color:${background}`);
  }
  const stroke = colorOf(p.strokeFills);
  if (stroke) parts.push(`outline:${p.strokeWidth?.[0] ?? 1}px solid ${stroke}`);
  return parts.join(";");
}

function collect(node, out) {
  for (const child of node.children ?? []) {
    if (!child || child.destroyed) continue;
    const p = child.properties?.resolved;
    if (!p || p.enabled === false) continue;
    out.push(child);
    if (child.children?.length) collect(child, out);
  }
}

function unionBounds(nodes) {
  let minX = Infinity,
    minY = Infinity,
    maxX = -Infinity,
    maxY = -Infinity;
  for (const node of nodes) {
    const b = node.getWorldBounds();
    minX = Math.min(minX, b.minX);
    minY = Math.min(minY, b.minY);
    maxX = Math.max(maxX, b.maxX);
    maxY = Math.max(maxY, b.maxY);
  }
  if (!Number.isFinite(minX)) return { minX: 0, minY: 0, maxX: 400, maxY: 300 };
  return { minX, minY, maxX, maxY };
}

function elementHtml(node, origin, cssOut) {
  const p = node.properties.resolved;
  const meta = p.metadata && typeof p.metadata === "object" ? p.metadata : undefined;
  if (meta && typeof meta.css === "string" && meta.css.trim()) cssOut.push(meta.css);
  const picked = meta ? classForPage(meta.class) : "";
  const attrs = [
    `class="oc-el${picked ? ` ${picked}` : ``}"`,
    `data-id="${escapeHtml(node.id)}"`,
    `data-type="${escapeHtml(node.type)}"`,
  ];
  const name = slug(node);
  if (name) attrs.push(`data-name="${escapeHtml(name)}"`);
  if (meta && typeof meta.goto === "string" && meta.goto.trim()) {
    attrs.push(`data-goto="${escapeHtml(meta.goto.trim())}"`);
    attrs.push(`style="${escapeHtml(styleOf(node, origin))};cursor:pointer"`);
  } else {
    attrs.push(`style="${escapeHtml(styleOf(node, origin))}"`);
  }
  let content = "";
  if (node.type === "text" && typeof p.textContent === "string") {
    content = escapeHtml(p.textContent).replace(/\n/g, "<br>");
  }
  return `<div ${attrs.join(" ")}>${content}</div>`;
}

// Returns a full HTML document for the active page. Each top level frame is a
// page; an element with metadata.goto="Page name" switches to that page on click.
export function buildPagesHtml(manager, startFrame) {
  const activePage = manager?.activePage;
  if (!activePage) {
    return `<!doctype html><html><body style="margin:0;background:#111;color:#eee;font:14px system-ui,sans-serif;padding:24px">No page is open.</body></html>`;
  }
  const top = (activePage.children ?? []).filter(
    (node) => node && !node.destroyed && node.properties?.resolved?.enabled !== false && !node.isPage,
  );
  const frames = top.filter(
    (node) => (node.type === "frame" || node.type === "group") && (node.children?.length ?? 0) > 0,
  );
  let pages;
  if (frames.length) {
    pages = frames.map((frame, index) => {
      const nodes = [];
      collect(frame, nodes);
      return {
        id: String(frame.id),
        title: slug(frame) || `Page ${index + 1}`,
        node: frame,
        bounds: frame.getWorldBounds(),
        nodes,
      };
    });
  } else {
    const nodes = [];
    collect(activePage, nodes);
    pages = [
      {
        id: String(activePage.id ?? "page-1"),
        title: activePage.name || "Page 1",
        node: undefined,
        bounds: unionBounds(top),
        nodes: top.length ? nodes : top,
      },
    ];
  }
  const css = [];
  const bodies = [];
  const nav = [];
  const ids = new Set();
  pages.forEach((page, index) => {
    let id = page.id;
    while (ids.has(id)) id += `-${index}`;
    ids.add(id);
    page.id = id;
    const width = Math.max(1, page.bounds.maxX - page.bounds.minX);
    const height = Math.max(1, page.bounds.maxY - page.bounds.minY);
    const body = page.nodes.map((node) => elementHtml(node, page.bounds, css)).join("\n");
    bodies.push(
      `<section class="oc-page" data-page="${escapeHtml(id)}" data-title="${escapeHtml(page.title)}" data-width="${width}" data-height="${height}" style="width:${width}px;height:${height}px">\n${body}\n</section>`,
    );
    nav.push(
      `<button type="button" data-target="${escapeHtml(id)}">${escapeHtml(page.title)}</button>`,
    );
  });
  const defaultCss = `
*{box-sizing:border-box}
html,body{margin:0;height:100%;background:#111;overflow:hidden}
.oc-stage{position:relative;width:100%;height:100%}
.oc-page{position:absolute;left:0;top:0;transform-origin:0 0;display:none}
.oc-page.oc-active{display:block}
.oc-el{position:absolute;box-sizing:border-box}
.oc-nav{position:fixed;top:10px;right:10px;display:flex;flex-wrap:wrap;justify-content:flex-end;gap:6px;z-index:10;max-width:70vw}
.oc-nav button{font:12px system-ui,sans-serif;padding:4px 10px;border-radius:999px;border:1px solid #3a3a3a;background:#1c1c1c;color:#ddd;cursor:pointer}
.oc-nav button.oc-current{background:#fff;color:#000}
${PAGE_CLASSES_CSS}`;
  const script = `
(function(){
  var pages = Array.prototype.slice.call(document.querySelectorAll(".oc-page"));
  var buttons = Array.prototype.slice.call(document.querySelectorAll(".oc-nav button"));
  function find(value){
    var key = String(value || "").trim().toLowerCase();
    return pages.find(function(p){
      return p.dataset.page.toLowerCase() === key || p.dataset.title.toLowerCase() === key;
    });
  }
  function show(id){
    var page = find(id) || pages[0];
    if (!page) return;
    pages.forEach(function(p){ p.classList.toggle("oc-active", p === page); });
    buttons.forEach(function(b){ b.classList.toggle("oc-current", b.dataset.target === page.dataset.page); });
    var w = Number(page.dataset.width) || 1, h = Number(page.dataset.height) || 1;
    var s = Math.min((window.innerWidth - 40) / w, (window.innerHeight - 56) / h, 1);
    var left = Math.max(10, (window.innerWidth - w * s) / 2);
    var top = Math.max(48, (window.innerHeight - h * s) / 2);
    page.style.left = left + "px";
    page.style.top = top + "px";
    page.style.transform = "scale(" + s + ")";
  }
  document.addEventListener("click", function(event){
    var nav = event.target.closest("button[data-target]");
    if (nav) { show(nav.dataset.target); return; }
    var go = event.target.closest("[data-goto]");
    if (go) show(go.dataset.goto);
  });
  window.addEventListener("resize", function(){
    var current = document.querySelector(".oc-page.oc-active");
    if (current) show(current.dataset.page);
  });
  show(pages.length ? pages[${Math.max(0, pages.findIndex(page => page.node === startFrame))}].dataset.page : "");
})();`;
  return `<!doctype html>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Interactive page</title>
<style>${defaultCss}
${css.join("\n")}</style>
</head>
<body>
<nav class="oc-nav">${nav.join("")}</nav>
<main class="oc-stage">
${bodies.join("\n")}
</main>
<script>${script}</script>
</body>
</html>`;
}
