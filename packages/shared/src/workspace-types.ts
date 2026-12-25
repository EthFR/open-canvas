/**
 * The user's current cloud workspace (and its organization), persisted per
 * device. `workspaceId` is undefined when only an organization is selected
 * (e.g. the personal org default). Used to scope billing/usage to an org.
 */
export interface UserCurrentWorkspace {
  organizationId: string;
  workspaceId?: string;
  /** Human-readable slug path, e.g. "alice" or "alice/designs". */
  slug: string;
  /** Display label, e.g. "Personal" or "Acme / Marketing". */
  label: string;
}

export const WORKSPACE_MEMBER_ROLES = [
  "owner",
  "admin",
  "contributor",
  "viewer",
] as const;
export type PencilWorkspaceMemberRole = (typeof WORKSPACE_MEMBER_ROLES)[number];

export interface WorkspaceSummary {
  id: string;
  name: string;
  slug: string;
  role: PencilWorkspaceMemberRole;
}

export interface WorkspaceOrgGroup {
  id: string;
  name: string;
  isPersonal: boolean;
  createdBy?: string;
  ownerSlug?: string;
  workspaces: WorkspaceSummary[];
}

export interface UserWorkspacesResponse {
  userId?: string;
  userSlug?: string;
  organizations: WorkspaceOrgGroup[];
}
