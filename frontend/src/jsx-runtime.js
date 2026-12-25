// Delegate to the React runtime shipped with the editor.
import { jsxRuntime } from "./runtime.js";

export function jsx(type, props, key) {
  return jsxRuntime.jsx(type, props, key);
}

export function jsxs(type, props, key) {
  return jsxRuntime.jsxs(type, props, key);
}
