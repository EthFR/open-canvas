import { z } from "zod";

export const ORGANIZATION_DOMAIN_VERIFICATION_PROVIDERS = ["google"] as const;

export const organizationDomainVerificationProviderSchema = z.enum(
  ORGANIZATION_DOMAIN_VERIFICATION_PROVIDERS,
);

export type OrganizationDomainVerificationProvider = z.infer<
  typeof organizationDomainVerificationProviderSchema
>;

export const organizationWithSlugSchema = z.object({
  id: z.uuid(),
  name: z.string(),
  description: z.string().nullish(),
  is_personal: z.boolean(),
  is_disabled: z.boolean(),
  storage_provider_id: z.uuid().nullish(),
  verified_domain: z.string().nullish(),
  domain_verified_via: organizationDomainVerificationProviderSchema.nullish(),
  domain_verified_at: z.union([z.string(), z.date()]).nullish(),
  domain_verified_by: z.uuid().nullish(),
  domain_verification_meta: z.record(z.string(), z.unknown()).nullish(),
  created_by: z.uuid(),
  created_at: z.union([z.string(), z.date()]),
  slug: z.string().nullable(),
});

export type OrganizationWithSlug = z.infer<typeof organizationWithSlugSchema>;

/**
 * POST /api/org/:id/domain/start
 * Begin IdP domain verification for an organization.
 * Body may be empty; provider defaults to google.
 */
export const startOrganizationDomainVerificationApi = {
  method: "POST" as const,
  path: "/api/org/:id/domain/start",
  pathParams: z.object({
    id: z.uuid(),
  }),
  bodySchema: z
    .object({
      provider: organizationDomainVerificationProviderSchema.optional(),
    })
    .default({}),
  responseSchema: z.object({
    authUrl: z.url(),
  }),
} as const;

/**
 * DELETE /api/org/:id/domain
 * Clear the verified domain claim from an organization.
 */
export const clearOrganizationVerifiedDomainApi = {
  method: "DELETE" as const,
  path: "/api/org/:id/domain",
  pathParams: z.object({
    id: z.uuid(),
  }),
  bodySchema: z.undefined().optional(),
  responseSchema: organizationWithSlugSchema,
} as const;
