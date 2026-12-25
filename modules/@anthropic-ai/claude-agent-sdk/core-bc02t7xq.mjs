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
import { r } from "./core-j7zpwb3c.mjs";
import { b } from "./core-8et0tpj6.mjs";
import * as e from "zod/v4";
var c = "subdirectory",
  _ = r(() =>
    e.looseObject({
      version: e.literal(1),
      session_ingress_token: e.string().min(1),
      api_base_url: e.string(),
      environment_variables: e
        .object({ CLAUDE_CODE_JOYFUL_DOVE: e.literal("1") })
        .optional()
        .catch(void 0),
      claude_code_args: e
        .record(e.string(), e.string())
        .optional()
        .catch(void 0),
      mcp_config: e
        .looseObject({ content: e.string(), path: e.string().optional(), mode: e.number().optional() })
        .optional()
        .catch(void 0),
      auto_mode_environment: e
        .array(e.string())
        .optional()
        .catch(void 0),
      worktree: e
        .boolean()
        .optional()
        .catch(void 0),
      [c]: e.unknown().optional(),
    }),
  ),
  d = {
    secret_did_not_decode: "Work secret is not valid JSON",
    unsupported_version: "Unsupported work secret version",
    missing_session_ingress_token: "Invalid work secret: missing or empty session_ingress_token",
    missing_api_base_url: "Invalid work secret: missing api_base_url",
  };
class s extends Error {
  verdict;
  constructor(n) {
    super(d[n]);
    this.verdict = n;
    this.name = "WorkSecretShapeError";
  }
}
function l(n) {
  let i;
  try {
    i = b(Buffer.from(n, "base64url").toString("utf-8"));
  } catch {
    throw new s("secret_did_not_decode");
  }
  let o = _().safeParse(i);
  if (o.success) return o.data;
  let t = new Set(o.error.issues.map((a) => a.path[0]));
  if (t.has(void 0) || t.has("version")) throw new s("unsupported_version");
  if (t.has("session_ingress_token")) throw new s("missing_session_ingress_token");
  throw new s("missing_api_base_url");
}
export { l as decodeWorkSecret };
