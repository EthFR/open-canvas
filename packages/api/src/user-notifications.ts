import { z } from "zod";

export const notificationOrganizationSchema = z.object({
  organizationId: z.uuid(),
  name: z.string(),
  slug: z.string().nullable(),
  /** True only for the signed-in user's own personal organization, not other users' personal orgs they belong to. */
  isOwnPersonalOrganization: z.boolean(),
  /** True when the user is an owner or admin of the organization. */
  canManageOrganization: z.boolean(),
  emailEnabled: z.boolean(),
});

export type NotificationOrganization = z.infer<
  typeof notificationOrganizationSchema
>;

export const listUserNotificationPreferencesResponseSchema = z.object({
  organizations: z.array(notificationOrganizationSchema),
});

export type ListUserNotificationPreferencesResponse = z.infer<
  typeof listUserNotificationPreferencesResponseSchema
>;

export const patchUserNotificationPreferenceItemSchema = z.object({
  organizationId: z.uuid(),
  channel: z.literal("email"),
  enabled: z.boolean(),
});

export type PatchUserNotificationPreferenceItem = z.infer<
  typeof patchUserNotificationPreferenceItemSchema
>;

export const patchUserNotificationPreferencesBodySchema = z.object({
  preferences: z.array(patchUserNotificationPreferenceItemSchema).min(1),
});

export type PatchUserNotificationPreferencesBody = z.infer<
  typeof patchUserNotificationPreferencesBodySchema
>;

export const patchUserNotificationPreferencesResponseSchema = z.object({
  preferences: z.array(
    z.object({
      organizationId: z.uuid(),
      emailEnabled: z.boolean(),
    }),
  ),
});

export type PatchUserNotificationPreferencesResponse = z.infer<
  typeof patchUserNotificationPreferencesResponseSchema
>;

/** GET /api/user/notifications — org-scoped share comment email preferences. */
export const listUserNotificationPreferencesApi = {
  method: "GET" as const,
  path: "/api/user/notifications",
  bodySchema: z.undefined().optional(),
  responseSchema: listUserNotificationPreferencesResponseSchema,
} as const;

/** PATCH /api/user/notifications — update share comment email prefs for multiple orgs. */
export const patchUserNotificationPreferencesApi = {
  method: "PATCH" as const,
  path: "/api/user/notifications",
  bodySchema: patchUserNotificationPreferencesBodySchema,
  responseSchema: patchUserNotificationPreferencesResponseSchema,
} as const;
