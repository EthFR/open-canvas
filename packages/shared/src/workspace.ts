export const SHARED_WORKSPACE_NAME = "Shared";

/** The user's own personal org: personal and created by them. */
export function isOwnPersonalOrganization(
  org: { isPersonal: boolean; createdBy?: string },
  userId: string,
): boolean {
  return org.isPersonal && org.createdBy === userId;
}

export function findOwnPersonalOrganization<
  T extends { isPersonal: boolean; createdBy?: string },
>(organizations: T[], userId: string): T | undefined {
  return organizations.find((org) => isOwnPersonalOrganization(org, userId));
}
