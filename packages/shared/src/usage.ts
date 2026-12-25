/**
 * Feature key for the per-organization MCP active-days meter. Rather than
 * counting individual tool calls, this meters the number of distinct calendar
 * days (in the user's local timezone) on which any MCP tool was used during the
 * current billing period. Single source of truth shared by the host gate
 * (lib/ipc) and the editor usage UI (lib/editor).
 */
export const MCP_USAGE_DAYS_FEATURE_KEY = "mcp_usage_days";

/**
 * Feature key for pen.dev Pro inference access. Binary access: a configured
 * limit of 0 disables it, unlimited (or unset) enables it. Gates the inference
 * proxy and the editor's pen.dev model dropdown; the spend cap is a separate
 * metered feature, PEN_INFERENCE_BUDGET_FEATURE_KEY.
 */
export const PEN_INFERENCE_FEATURE_KEY = "pen_inference";

/**
 * Feature key for the pen.dev Pro inference budget. Metered per organization:
 * the limit is whole USD per billing period and usage is the spend recorded
 * by the inference proxy, stored in $0.0001 units. An org needs both this
 * budget and PEN_INFERENCE_FEATURE_KEY access to run pen.dev models.
 */
export const PEN_INFERENCE_BUDGET_FEATURE_KEY = "pen_inference_budget_usd";

/**
 * Feature key for the per-organization parallel-agents cap. Its limit value is
 * the maximum number of parallel agents a user may select in the prompt
 * toolbar.
 */
export const PARALLEL_AGENTS_FEATURE_KEY = "parallel_agents";

/**
 * Feature key for the per-seat image/SVG generation meter. Each member of an
 * organization gets the configured limit for their own seat.
 */
export const IMAGE_GENERATIONS_FEATURE_KEY = "image_generations";

/**
 * Feature key for premium image models, every image generator provider except
 * Nano Banana Lite. Binary access: a configured limit of 0 disables it,
 * unlimited (or unset) enables it.
 */
export const PREMIUM_IMAGE_MODELS_FEATURE_KEY = "premium_image_models";

let _billingEnabled = false;

export function setBillingEnabled(enabled: boolean) {
  _billingEnabled = enabled;
}

export function isBillingEnabled() {
  return _billingEnabled;
}
