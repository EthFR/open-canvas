import type { ComponentNameResolver } from "./component-name-source.js";

export type DomAgentExportKind = "element" | "styled-tree";

export interface DomAgentExportConfig {
  kind: DomAgentExportKind;
  styleKeys: readonly string[];
}

export function exportDomForAgent(
  config: DomAgentExportConfig,
  resolver?: ComponentNameResolver,
  pickedElement?: Element | null,
): string | null {
  const kind = config.kind;
  const STYLE_KEYS = config.styleKeys;

  const componentNameFor = (el: Element): string | null =>
    resolver?.resolve(el) ?? null;

  // Nearest-component lookups repeat the parent's name on every child, so
  // report a name only on the element where the component's DOM starts.
  function componentBoundaryName(el: Element): string | null {
    const name = componentNameFor(el);
    if (!name) return null;
    const parent = el.parentElement;
    if (parent && componentNameFor(parent) === name) return null;
    return name;
  }
  const picked = pickedElement ?? null;
  const wholePage =
    !picked?.isConnected ||
    picked === document.body ||
    picked === document.documentElement;
  const element = wholePage ? document.body : picked;
  if (!element?.isConnected) {
    return null;
  }
  if (kind === "element" && wholePage) {
    return null;
  }

  const KEEP_ATTRS = new Set([
    "id",
    "class",
    "href",
    "src",
    "alt",
    "role",
    "type",
    "name",
    "placeholder",
  ]);

  const VOID_TAGS = new Set([
    "area",
    "base",
    "br",
    "col",
    "embed",
    "hr",
    "img",
    "input",
    "link",
    "meta",
    "param",
    "source",
    "track",
    "wbr",
  ]);

  const SKIP_TAGS = new Set([
    "script",
    "style",
    "noscript",
    "link",
    "meta",
    "template",
  ]);

  const NOISE = new Set([
    "",
    "none",
    "normal",
    "auto",
    "rgba(0, 0, 0, 0)",
    "transparent",
    "0px",
    "0%",
    "0s",
    "matrix(1, 0, 0, 1, 0, 0)",
  ]);

  const MAX_NODES = 300;
  const MAX_CHARS = 100_000;

  function describe(el: Element): string {
    let label = el.tagName.toLowerCase();
    if (el.id) label += `#${el.id}`;
    const classAttr = el.getAttribute?.("class");
    if (classAttr) {
      const classes = classAttr.trim().split(/\s+/);
      for (let i = 0; i < classes.length && i < 2; i++) {
        if (classes[i]) label += `.${classes[i]}`;
      }
    }
    return label.length > 48 ? `${label.slice(0, 48)}\u2026` : label;
  }

  function buildPath(el: Element): string {
    const chain: string[] = [];
    let cur: Element | null = el;
    while (cur && cur !== document.documentElement) {
      const component = componentBoundaryName(cur);
      chain.unshift(
        component ? `${component} · ${describe(cur)}` : describe(cur),
      );
      cur = cur.parentElement;
    }
    return chain.join(" > ");
  }

  function escapeAttr(value: string): string {
    return value
      .replace(/&/g, "&amp;")
      .replace(/"/g, "&quot;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;");
  }

  function escapeText(value: string): string {
    return value
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;");
  }

  function ownText(el: Element): string {
    let text = "";
    for (let i = 0; i < el.childNodes.length; i++) {
      const child = el.childNodes[i];
      if (child.nodeType === Node.TEXT_NODE) {
        text += child.textContent ?? "";
      }
    }
    return text.replace(/\s+/g, " ").trim();
  }

  function serializeShallow(el: Element): string {
    const tag = el.tagName.toLowerCase();
    const attrs: string[] = [];
    for (let i = 0; i < el.attributes.length; i++) {
      const attr = el.attributes[i];
      if (!KEEP_ATTRS.has(attr.name) && !attr.name.startsWith("aria-")) {
        continue;
      }
      attrs.push(`${attr.name}="${escapeAttr(attr.value)}"`);
    }
    const attrStr = attrs.length > 0 ? ` ${attrs.join(" ")}` : "";
    if (VOID_TAGS.has(tag)) {
      return `<${tag}${attrStr}>`;
    }
    let text = ownText(el);
    if (text.length > 500) {
      text = `${text.slice(0, 500)}\u2026`;
    }
    if (text) {
      return `<${tag}${attrStr}>${escapeText(text)}</${tag}>`;
    }
    return `<${tag}${attrStr}></${tag}>`;
  }

  function toKebab(key: string): string {
    const kebab = key.replace(/[A-Z]/g, (m) => `-${m.toLowerCase()}`);
    return key.startsWith("webkit") ? `-${kebab}` : kebab;
  }

  function isNoise(value: string): boolean {
    if (NOISE.has(value)) return true;
    if (/^rgba?\(\s*0\s*,\s*0\s*,\s*0\s*,\s*0\s*\)$/.test(value)) return true;
    return false;
  }

  const defaultCache = new Map<string, CSSStyleDeclaration>();

  function defaultsFor(tag: string): CSSStyleDeclaration {
    let cached = defaultCache.get(tag);
    if (cached) return cached;
    const probe = document.createElement(tag);
    probe.setAttribute("data-pencil-agent-export", "");
    probe.style.cssText =
      "position:absolute;left:-99999px;top:0;visibility:hidden;pointer-events:none;";
    document.documentElement.appendChild(probe);
    cached = getComputedStyle(probe);
    defaultCache.set(tag, cached);
    // Keep probe in DOM while we read styles for this export; cleaned up after.
    return cached;
  }

  function styleDeclarations(el: Element): string {
    const tag = el.tagName.toLowerCase();
    const cs = getComputedStyle(el);
    const defaults = defaultsFor(tag);
    const parts: string[] = [];
    for (const key of STYLE_KEYS) {
      const value = String(Reflect.get(cs, key) ?? "");
      if (!value || isNoise(value)) continue;
      const fallback = String(Reflect.get(defaults, key) ?? "");
      if (value === fallback) continue;
      parts.push(`${toKebab(key)}: ${value}`);
    }
    return parts.join("; ");
  }

  function openingTag(el: Element, style: string): string {
    const tag = el.tagName.toLowerCase();
    const attrs: string[] = [];
    const component = componentBoundaryName(el);
    if (component) {
      attrs.push(`data-component="${escapeAttr(component)}"`);
    }
    for (let i = 0; i < el.attributes.length; i++) {
      const attr = el.attributes[i];
      if (attr.name === "style") continue;
      if (!KEEP_ATTRS.has(attr.name) && !attr.name.startsWith("aria-")) {
        continue;
      }
      attrs.push(`${attr.name}="${escapeAttr(attr.value)}"`);
    }
    if (style) {
      attrs.push(`style="${escapeAttr(style)}"`);
    }
    const attrStr = attrs.length > 0 ? ` ${attrs.join(" ")}` : "";
    return `<${tag}${attrStr}>`;
  }

  function serializeStyledTree(root: Element): string {
    let nodes = 0;
    let truncated = false;
    const chunks: string[] = [];

    function walk(el: Element, depth: number): void {
      if (truncated) return;
      const tag = el.tagName.toLowerCase();
      if (
        SKIP_TAGS.has(tag) ||
        el.hasAttribute("data-pencil-picker") ||
        el.hasAttribute("data-pencil-agent")
      ) {
        return;
      }
      if (nodes >= MAX_NODES) {
        truncated = true;
        chunks.push(`<!-- truncated: node limit reached -->`);
        return;
      }
      nodes++;

      const style = styleDeclarations(el);
      if (VOID_TAGS.has(tag)) {
        chunks.push(openingTag(el, style).replace(/>$/, " />"));
        return;
      }

      chunks.push(openingTag(el, style));

      for (let i = 0; i < el.childNodes.length; i++) {
        if (truncated) break;
        const child = el.childNodes[i];
        if (child.nodeType === Node.TEXT_NODE) {
          const text = (child.textContent ?? "").replace(/\s+/g, " ");
          if (text.trim()) {
            chunks.push(escapeText(text));
          }
        } else if (child.nodeType === Node.ELEMENT_NODE) {
          walk(child as Element, depth + 1);
        }
      }

      chunks.push(`</${tag}>`);
    }

    try {
      walk(root, 0);
    } finally {
      document
        .querySelectorAll("[data-pencil-agent-export]")
        .forEach((probe) => {
          probe.remove();
        });
      defaultCache.clear();
    }

    let html = chunks.join("");
    if (html.length > MAX_CHARS) {
      html = `${html.slice(0, MAX_CHARS)}\n<!-- truncated: size limit reached -->`;
    }
    return html;
  }

  if (kind === "styled-tree") {
    const html = serializeStyledTree(element);
    return `Styled tree for ${describe(element)}:\n${html}`;
  }

  const rect = element.getBoundingClientRect();
  const top = Math.round(rect.top);
  const left = Math.round(rect.left);
  const width = Math.round(rect.width);
  const height = Math.round(rect.height);
  const elementComponent = componentNameFor(element);

  return [
    `DOM Path: ${buildPath(element)}`,
    ...(elementComponent ? [`Component: ${elementComponent}`] : []),
    `Position: top=${top}px, left=${left}px, width=${width}px, height=${height}px`,
    `HTML Element: ${serializeShallow(element)}`,
  ].join("\n");
}
