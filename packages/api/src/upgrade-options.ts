import { z } from "zod";

export enum SubscriptionCancellation {
  /** Stripe couldn't be reached, so the cancellation state is unknown. */
  Unknown = 0,
  NotScheduled = 1,
  /** Set to cancel at the end of the period; still active until then. */
  Scheduled = 2,
}

/** A single recurring price for a plan, on a given billing interval. */
export const planPriceSchema = z.object({
  priceId: z.string(),
  unitAmount: z.number().nullable(),
  currency: z.string(),
  interval: z.enum(["month", "year"]),
});

export type PlanPrice = z.infer<typeof planPriceSchema>;

/** A purchasable plan a user can upgrade to, with monthly and annual prices. */
export const upgradeOptionSchema = z.object({
  id: z.string(),
  name: z.string(),
  description: z.string().nullable(),
  monthly: planPriceSchema.nullable(),
  annual: planPriceSchema.nullable(),
});

export type UpgradeOption = z.infer<typeof upgradeOptionSchema>;

/**
 * Early-user discount applied to new subscriptions for eligible organizations.
 * Present only when the org qualifies (created before the cutoff, no active
 * subscription); used to show struck-out vs. discounted pricing.
 */
export const earlyBirdOfferSchema = z.object({
  percentOff: z.number(),
  durationInMonths: z.number(),
  endsAt: z.iso.datetime().optional(),
});

export type EarlyBirdOffer = z.infer<typeof earlyBirdOfferSchema>;

/**
 * Discount applied to the first subscription bought by an account that signed
 * up from a partner ad.
 */
export const partnerOfferSchema = z.object({
  percentOff: z.number(),
  durationInMonths: z.number(),
});

export type PartnerOffer = z.infer<typeof partnerOfferSchema>;

/**
 * POST /api/public/upgrade-options — device-authenticated, read-only list of
 * upgrade plans for the editor's upgrade modal.
 */
export const upgradeOptionsApi = {
  method: "POST" as const,
  path: "/api/public/upgrade-options",
  bodySchema: z.object({
    organizationId: z.string().min(1).optional(),
  }),
  responseSchema: z.object({
    billingEnabled: z.boolean(),
    planName: z.string(),
    canManageBilling: z.boolean(),
    /** Whether the organization has a paid subscription it can cancel. */
    hasSubscription: z.boolean(),
    /** Only set when `hasSubscription` is true. */
    cancellation: z.enum(SubscriptionCancellation).optional(),
    /** When a paid subscription renews. */
    renewsAt: z.iso.datetime().optional(),
    /** When a scheduled cancellation takes effect. */
    cancelsAt: z.iso.datetime().optional(),
    /** A subscription payment failed or needs confirmation. */
    paymentIssue: z.boolean().optional(),
    upgradeOptions: z.array(upgradeOptionSchema),
    upgradeUrl: z.url(),
    earlyBird: earlyBirdOfferSchema.nullable(),
    partnerOffer: partnerOfferSchema.optional(),
  }),
} as const;

export type UpgradeOptionsResponse = z.infer<
  typeof upgradeOptionsApi.responseSchema
>;
