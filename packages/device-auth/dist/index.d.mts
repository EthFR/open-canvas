import { HostWebAuthResult, StartWebAuthOptions, WebAuthHandle } from "./device-code.mjs";
//#region src/index.d.ts
/**
 * Host-side wrapper: runs loopback, device-code, or OOB web auth, maps the token
 * response to the ResourceDevice signInViaWeb shape, and converts cancel/timeout
 * into IPCError codes the editor can check across the IPC boundary.
 */
export declare function runHostWebAuth(options: StartWebAuthOptions & {
  mode: "loopback" | "device_code" | "oob";
}, onHandle: (handle: WebAuthHandle) => void): Promise<HostWebAuthResult>;
//#endregion
export type { WebAuthHandle };
//# sourceMappingURL=index.d.mts.map