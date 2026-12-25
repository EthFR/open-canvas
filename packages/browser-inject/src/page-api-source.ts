import { type BrowserAgentPresence, getAgentCursorGeometry } from "@ha/shared";
import type {
  AgentOverlay,
  DomAgentPresencePayload,
} from "./dom-agent-overlay.js";
import type { DomPicker } from "./dom-picker.js";
import type { PencilPageApi } from "./page-api.js";

export type { DomAgentExportKind } from "./dom-agent-export.js";
export {
  type AgentOverlay,
  DOM_AGENT_ATTRIBUTE,
  type DomAgentCursorOptions,
  type DomAgentFlashOptions,
  type DomAgentPresencePayload,
} from "./dom-agent-overlay.js";
export type {
  DomPicker,
  DomPickerConfig,
  DomPickerEvent,
} from "./dom-picker.js";
export { DOM_PICKER_OVERLAY_BINDING } from "./dom-picker.js";
// Idempotently installs window.__pencil.
export { default as PAGE_API_SOURCE } from "./gen/page-api.iife.txt";
export type { PencilPageApi } from "./page-api.js";
export type {
  PageImageDecodeOptions,
  PageImageDecodeResult,
} from "./page-capture.js";
export type { PageContentEdges } from "./page-utils.js";

// Non-method keys collapse the args tuple to never, so misuse still fails to
// compile; a mapped method-name union here breaks call-site inference on some
// TypeScript versions.
type MethodArgs<T, K extends keyof T> = T[K] extends (
  ...args: infer A
) => unknown
  ? A
  : never;

const argList = (args: readonly unknown[]): string =>
  args.map((value) => JSON.stringify(value) ?? "null").join(", ");

export function pageApiCall<K extends keyof PencilPageApi & string>(
  method: K,
  ...args: MethodArgs<PencilPageApi, K>
): string {
  return `window.__pencil.${method}(${argList(args)})`;
}

// Discards the return value: executeJavaScript rejects completion values that
// are not structured-cloneable (resetPicker returns the live DomPicker).
export function pageApiNotify<K extends keyof PencilPageApi & string>(
  method: K,
  ...args: MethodArgs<PencilPageApi, K>
): string {
  return `window.__pencil && void window.__pencil.${method}(${argList(args)})`;
}

export function pageApiQuery<K extends keyof PencilPageApi & string>(
  method: K,
  ...args: MethodArgs<PencilPageApi, K>
): string {
  return `window.__pencil ? window.__pencil.${method}(${argList(args)}) : null`;
}

export function pickerCall<K extends keyof DomPicker & string>(
  method: K,
  ...args: MethodArgs<DomPicker, K>
): string {
  return `window.__pencil.picker.${method}(${argList(args)})`;
}

export function pickerNotify<K extends keyof DomPicker & string>(
  method: K,
  ...args: MethodArgs<DomPicker, K>
): string {
  return `window.__pencil && window.__pencil.picker && ${pickerCall(method, ...args)}`;
}

export function pickerQuery<K extends keyof DomPicker & string>(
  method: K,
  ...args: MethodArgs<DomPicker, K>
): string {
  return `window.__pencil && window.__pencil.picker ? ${pickerCall(method, ...args)} : null`;
}

export function agentNotify<K extends keyof AgentOverlay & string>(
  method: K,
  ...args: MethodArgs<AgentOverlay, K>
): string {
  return `window.__pencil && window.__pencil.agent.${method}(${argList(args)})`;
}

export function buildSelectBySelectorCall(selector: string): string {
  return `window.__pencil ? window.__pencil.resetPicker().selectBySelector(${JSON.stringify(selector)}) : null`;
}

export function buildHoverBySelectorCall(selector: string | null): string {
  return `window.__pencil && void (window.__pencil.picker || window.__pencil.resetPicker()).hoverBySelector(${JSON.stringify(selector)})`;
}

export interface DomAgentPresenceOptions extends BrowserAgentPresence {
  selector?: string;
  pageZoom?: number;
  longHold?: boolean;
}

export function buildAgentPresenceCall(
  options: DomAgentPresenceOptions,
): string {
  const payload: DomAgentPresencePayload = {
    zoom: options.pageZoom && options.pageZoom > 0 ? options.pageZoom : 1,
    cursor: options.cursorSizePx
      ? {
          selector: options.selector,
          color: options.color,
          label: options.label,
          detail: options.detail,
          geometry: getAgentCursorGeometry(options.cursorSizePx),
        }
      : null,
    flash: {
      selector: options.selector,
      color: options.color,
      longHold: options.longHold,
    },
  };
  return agentNotify("applyPresence", payload);
}

export {
  MAX_SPACING_LABELS,
  SPACING_LABEL_ATTRIBUTE,
  type SpacingLabel,
  SpacingLabelKind,
  spacingLabelBackground,
} from "./spacing-label.js";
