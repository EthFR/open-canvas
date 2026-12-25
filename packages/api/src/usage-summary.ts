import { z } from "zod";

export const featureUsageSummarySchema = z.object({
  key: z.string(),
  name: z.string(),
  description: z.string().nullable(),
  unit: z.string(),
  scope: z.enum(["per_organization", "per_seat"]),
  pooled: z.boolean().optional(),
  used: z.number(),
  limit: z.union([z.number(), z.literal("unlimited")]),
  remaining: z.union([z.number(), z.literal("unlimited")]),
  binary: z.boolean(),
  percentage: z.boolean().optional(),
});

export type FeatureUsageSummary = z.infer<typeof featureUsageSummarySchema>;

/**
 * GET /api/usage/summary — current-period usage of every active metered
 * feature for an organization. Accepts a web session or device credentials;
 * without `organizationId` it uses the caller's personal organization.
 */
export const usageSummaryApi = {
  method: "GET" as const,
  path: "/api/usage/summary",
  queryParams: z.object({
    organizationId: z.string().min(1).optional(),
  }),
  bodySchema: z.undefined().optional(),
  responseSchema: z.object({
    billingEnabled: z.boolean(),
    periodStart: z.string().nullable(),
    periodEnd: z.string().nullable(),
    /** When usage resets: the subscription's renewal, or the first day of
     * next month on the free tier. */
    resetsAt: z.string().nullable(),
    features: z.array(featureUsageSummarySchema),
  }),
} as const;

export type UsageSummaryResponse = z.infer<
  typeof usageSummaryApi.responseSchema
>;
