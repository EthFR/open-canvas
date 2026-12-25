// (c) Anthropic PBC. All rights reserved. Use is subject to the Legal Agreements outlined here: https://code.claude.com/docs/en/legal-and-compliance.

// Version: 0.3.354

//! symbol-dispose-prelude: defines Symbol.dispose and Symbol.asyncDispose if missing, for this bundle's `using`.
if (typeof Symbol.dispose !== "symbol") {
  try {
    Symbol.dispose = Symbol.for("Symbol.dispose");
  } catch {}
}
if (typeof Symbol.asyncDispose !== "symbol") {
  try {
    Symbol.asyncDispose = Symbol.for("Symbol.asyncDispose");
  } catch {}
}
import { ut, Co } from "./core-agx2z01r.mjs";
import { H } from "./core-8et0tpj6.mjs";
var t = (e) => ut(e, "environmentId");
function d(e, o) {
  return `/v1/environments/${t(e)}/work/${ut(o, "workId")}`;
}
function l(e) {
  return `/v1/code/environments/${t(e)}/host_requests`;
}
var h = {
  register: (e) => ({ method: "POST", path: "/v1/environments/bridge", body: e }),
  deregister: (e) => ({ method: "DELETE", path: `/v1/environments/bridge/${t(e)}` }),
  markOffline: (e) => ({ method: "POST", path: `/v1/environments/bridge/${t(e)}/offline` }),
  pollForWork: (e) => ({ method: "GET", path: `/v1/environments/${t(e)}/work/poll` }),
  acknowledgeWork: (e, o) => ({ method: "POST", path: `${d(e, o)}/ack`, body: {} }),
  stopWork: (e, o, n) => ({ method: "POST", path: `${d(e, o)}/stop`, body: { force: n } }),
  reconnectSession: (e, o) => ({
    method: "POST",
    path: `/v1/environments/${t(e)}/bridge/reconnect`,
    body: { session_id: ut(o, "sessionId") },
  }),
  refuseToolHost: (e, o, n) => ({
    method: "POST",
    path: `/v1/code/sessions/${Co(ut(e, "sessionId"))}/tool_hosts/refuse`,
    body: { work_id: ut(o, "workId"), code: n },
  }),
  pollHostRequests: (e) => ({ method: "GET", path: l(e) }),
  answerHostRequest: (e, o, n) => ({
    method: "POST",
    path: `${l(e)}/${ut(o, "requestId")}/result`,
    body: n,
  }),
};
function a(e) {
  return H(e) && typeof e.id === "string" && H(e.data);
}
function p(e) {
  return H(e) && Array.isArray(e.requests) ? e.requests.filter(H) : [];
}
function v(e) {
  let { toolHost: o, directoryBrowse: n } = e,
    r = o.kind === "advertise" ? o.advert : void 0,
    f = {
      ...(o.kind !== "unknown" && {
        tool_host: r && "2",
        tool_host_cc_version: r?.cliVersion,
        tool_host_platform: r?.platform,
        tool_host_only: r && e.isToolHostOnly ? "1" : void 0,
        tool_host_blocker: o.kind === "withdraw" ? o.blocker : void 0,
      }),
      ...(n !== void 0 && { dir_browse: n ? "1" : void 0 }),
    },
    s = {};
  for (let [u, i] of Object.entries(f)) if (i !== void 0 || e.isReused) s[u] = i ?? "";
  return s;
}
export { h as environmentCalls, v as folderOfferMetadata, p as hostRequestsOf, a as isWorkItem };
