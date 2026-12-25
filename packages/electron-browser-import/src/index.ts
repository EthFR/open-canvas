export * from "./pen-capturer";
export {
  captureRegion,
  ensureDebugger,
  ensurePageApi,
  maxCaptureCssSize,
  toArrayBuffer,
  waitForPageRepaint,
} from "./web-contents";
export type { CapturedAssets } from "./web-contents-capture";
