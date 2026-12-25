import { SHARE_MAX_FILES, type SharedDocumentManifest } from "@ha/shared";
import { z } from "zod";

/** Max files (and pending upload slots) allowed in one share version. */
export { SHARE_MAX_FILES } from "@ha/shared";

/**
 * Snapshot = immutable versions, no edit. Cloud = live A/B slots, edit allowed.
 * Document = a cloud document stored as versioned files (`/d/<id>`).
 */
export const shareLinkKindSchema = z.enum(["snapshot", "cloud", "document"]);
export type ShareLinkKind = z.infer<typeof shareLinkKindSchema>;

const shareTooManyFilesMessage = `A share can include at most ${SHARE_MAX_FILES} files`;

/** Extensible share permission capabilities. */
export const shareCapabilities = [
  "view",
  "comment",
  "download",
  "copy",
  "edit",
] as const;

export const shareCapabilitySchema = z.enum(shareCapabilities);
export type ShareCapability = z.infer<typeof shareCapabilitySchema>;

export const shareAccessRuleTypes = [
  "anyone",
  "email",
  "domain",
  "organization",
  "workspace",
] as const;

export const shareAccessRuleTypeSchema = z.enum(shareAccessRuleTypes);
export type ShareAccessRuleType = z.infer<typeof shareAccessRuleTypeSchema>;

export const shareCapabilityPolicyModes = ["inherit", "explicit"] as const;
export const shareCapabilityPolicyModeSchema = z.enum(
  shareCapabilityPolicyModes,
);
export type ShareCapabilityPolicyMode = z.infer<
  typeof shareCapabilityPolicyModeSchema
>;

export const shareAccessRuleSchema = z.object({
  id: z.uuid().optional(),
  capability: shareCapabilitySchema,
  ruleType: shareAccessRuleTypeSchema,
  organizationId: z.uuid().optional(),
  organizationName: z.string().min(1).optional(),
  workspaceId: z.uuid().optional(),
  workspaceName: z.string().min(1).optional(),
  email: z.string().email().optional(),
  domain: z
    .string()
    .trim()
    .min(1)
    .regex(/^[a-z0-9.-]+\.[a-z]{2,}$/i, "Invalid domain")
    .optional(),
});

export type ShareAccessRule = z.infer<typeof shareAccessRuleSchema>;

export const shareAccessModeSchema = z.enum(["anyone", "restricted"]);
export type ShareAccessMode = z.infer<typeof shareAccessModeSchema>;

export const shareAccessStateSchema = z.object({
  mode: shareAccessModeSchema,
  viewRules: z.array(shareAccessRuleSchema),
  commentRules: z.array(shareAccessRuleSchema),
  editRules: z.array(shareAccessRuleSchema).optional(),
  downloadRules: z.array(shareAccessRuleSchema).optional(),
  commentPolicyMode: shareCapabilityPolicyModeSchema,
  editPolicyMode: shareCapabilityPolicyModeSchema.optional(),
  downloadPolicyMode: shareCapabilityPolicyModeSchema,
});

export type ShareAccessState = z.infer<typeof shareAccessStateSchema>;

/** Identity providers that can issue a verified identity for share access. */
export const identityProviders = ["google", "microsoft", "email_otp"] as const;
export type IdentityProvider = (typeof identityProviders)[number];

/** OAuth-only providers used by /api/share-viewer/start. */
export const identityOAuthProviders = ["google", "microsoft"] as const;
export const identityOAuthProviderSchema = z.enum(identityOAuthProviders);
export type IdentityOAuthProvider = z.infer<typeof identityOAuthProviderSchema>;

const sha256Hex = z
  .string()
  .length(64)
  .regex(/^[0-9a-f]+$/, "sha256 must be lowercase hex");

const shareFileWithPathSchema = z.object({
  path: z.string().trim().min(1),
  sha256: sha256Hex,
  size: z.number().int().positive(),
  contentType: z.string().trim().min(1),
});

const shareFileMetaSchema = z.object({
  sha256: sha256Hex,
  size: z.number().int().positive(),
  contentType: z.string().trim().min(1),
});

const sharePreviewMetaSchema = z.object({
  sha256: sha256Hex,
  size: z.number().int().positive(),
  contentType: z.literal("image/png"),
});

/**
 * `live` — A/B slots + mutable root for auto-publish (web-editor).
 * `snapshot` (default) — append immutable versions.
 */
export const sharePublishModeSchema = z.enum(["snapshot", "live"]);

export type SharePublishMode = z.infer<typeof sharePublishModeSchema>;

/**
 * POST /api/share/start — create share link, draft version + file mappings.
 */
export const shareStartApi = {
  method: "POST" as const,
  path: "/api/share/start",
  bodySchema: z
    .object({
      rootFilePath: z.string().trim().min(1),
      files: z
        .array(shareFileWithPathSchema)
        .min(1)
        .max(SHARE_MAX_FILES, shareTooManyFilesMessage),
      /** Omit for a new share link (created here). Pass when appending a version. */
      shareId: z.uuid().optional(),
      /** Required when creating a new share link. Ignored when appending a version. */
      fileToken: z.uuid().optional(),
      /** Path on disk when the link was first created (audit / hint only). */
      sourcePathAtShare: z.string().trim().min(1).optional(),
      /** Target workspace for a new link. Omit to use personal Shared workspace. */
      workspaceId: z.uuid().optional(),
      expiresAt: z.iso.datetime().optional(),
      maxDownloads: z.number().int().positive().optional(),
      /** Optional PNG preview for Open Graph link unfurling. */
      preview: sharePreviewMetaSchema.optional(),
      mode: sharePublishModeSchema.optional(),
    })
    .refine(
      (body) => body.shareId !== undefined || body.fileToken !== undefined,
      {
        message: "fileToken is required when creating a new share link",
      },
    ),
  responseSchema: z.object({
    workspaceId: z.string(),
    shareId: z.string(),
    shareToken: z.string().min(1),
    shareUrl: z.url(),
    versionId: z.uuid(),
    missing: z.array(sha256Hex),
    /**
     * Live mode only: head was already flipped because nothing needed upload.
     * Client should skip `/api/share/finish`.
     */
    complete: z.boolean().optional(),
    /**
     * Present for `mode: "live"` when blobs still need upload — signed PUT URLs
     * so the client can skip a separate `/api/share/sign` round trip.
     */
    uploads: z
      .array(
        z.object({
          sha256: sha256Hex,
          signedUploadUrl: z.url(),
          headers: z.record(z.string().min(1), z.string().min(1)),
        }),
      )
      .optional(),
  }),
} as const;

/**
 * POST /api/share/sign — signed PUT URLs for blobs still uploading in the draft version.
 */
export const shareSignApi = {
  method: "POST" as const,
  path: "/api/share/sign",
  bodySchema: z.object({
    shareId: z.uuid(),
    versionId: z.uuid(),
    uploads: z
      .array(shareFileMetaSchema)
      .max(SHARE_MAX_FILES, shareTooManyFilesMessage),
  }),
  responseSchema: z.object({
    uploads: z.array(
      z.object({
        sha256: sha256Hex,
        signedUploadUrl: z.url(),
        headers: z.record(z.string().min(1), z.string().min(1)),
      }),
    ),
  }),
} as const;

/**
 * POST /api/share/finish — mark draft version ready after blobs are uploaded.
 */
export const shareFinishApi = {
  method: "POST" as const,
  path: "/api/share/finish",
  bodySchema: z.object({
    shareId: z.uuid(),
    versionId: z.uuid(),
    rootFilePath: z.string().trim().min(1),
    files: z
      .array(shareFileWithPathSchema)
      .min(1)
      .max(SHARE_MAX_FILES, shareTooManyFilesMessage),
    preview: sharePreviewMetaSchema.optional(),
    mode: sharePublishModeSchema.optional(),
  }),
  responseSchema: z.object({
    workspaceId: z.string(),
    shareId: z.string(),
    shareToken: z.string().min(1),
    versionId: z.string(),
    versionNumber: z.number().int().positive(),
    shareUrl: z.url(),
  }),
} as const;

/**
 * GET /api/share?shareId=<uuid> — list versions for a share link (workspace versions modal).
 */
export const listShareVersionsApi = {
  method: "GET" as const,
  path: "/api/share",
  queryParams: z.object({
    shareId: z.uuid("shareId must be a valid UUID"),
  }),
  responseSchema: z.object({
    versions: z.array(
      z.object({
        id: z.uuid(),
        versionNumber: z.number().int().positive(),
        createdAt: z.string(),
      }),
    ),
  }),
  bodySchema: z.undefined().optional(),
} as const;

/** GET /s/<token>/manifest (?v=<version> for a specific version) */
export const shareRuntimeManifestSchema = z.object({
  version: z.number().int().positive(),
  rootPath: z.string().min(1),
  previewObjectId: z.uuid().optional(),
  etag: z.string().min(1).optional(),
  files: z.record(
    z.string(),
    z.object({
      id: z.uuid(),
      contentType: z.string().min(1),
      sha256: z.string().optional(),
    }),
  ),
  /** Granted capabilities for the caller's identity (view is always true when manifest returns 200). */
  capabilities: z
    .object({
      view: z.literal(true),
      comment: z.boolean(),
      download: z.boolean(),
      /** Anonymous caller; commenting requires a verified identity. */
      commentAuthRequired: z.boolean().optional(),
      commentRestriction: z.enum(["membership", "recipients"]).optional(),
      /** Anonymous caller; downloading requires a verified identity. */
      downloadAuthRequired: z.boolean().optional(),
      downloadRestriction: z.enum(["membership", "recipients"]).optional(),
      /** Caller may edit the live share (pen.dev account with an edit grant, or the owner). */
      edit: z.boolean().optional(),
      /** Edit is granted to specific people; sign in with a pen.dev account to use it. */
      editAuthRequired: z.boolean().optional(),
      /** Share link id the publish endpoints take. Present only with `edit`. */
      shareId: z.uuid().optional(),
      /** Verified share-viewer email when the caller has an identity session. */
      viewerEmail: z.email().optional(),
    })
    .optional(),
});

export type ShareRuntimeManifest = z.infer<typeof shareRuntimeManifestSchema>;

/** Fails to compile when the manifest stops fitting the readers in `@ha/shared`. */
type AssertExtends<_Sub extends Super, Super> = true;
type _ManifestFitsSharedReaders = AssertExtends<
  ShareRuntimeManifest,
  SharedDocumentManifest
>;

/** GET /s/<token>/objects/<id>?format=url — signed download URL for direct client fetch */
export const shareObjectSignedUrlSchema = z.object({
  url: z.url(),
});

export type ShareObjectSignedUrl = z.infer<typeof shareObjectSignedUrlSchema>;

/**
 * GET /api/share/status?shareId=<uuid>|fileToken=<uuid>&targetWorkspaceId=<uuid?>
 * Share link metadata and workspace mismatch check for the editor.
 */
export const shareStatusApi = {
  method: "GET" as const,
  path: "/api/share/status",
  queryParams: z
    .object({
      shareId: z.uuid().optional(),
      fileToken: z.uuid().optional(),
      targetWorkspaceId: z.uuid().optional(),
      hintPath: z.string().optional(),
    })
    .refine(
      (query) =>
        (query.shareId !== undefined) !== (query.fileToken !== undefined),
      { message: "Exactly one of shareId or fileToken is required" },
    ),
  responseSchema: z.object({
    shareId: z.string(),
    shareToken: z.string(),
    shareUrl: z.url(),
    /** False for comments-only drafts and in-flight uploads with no ready snapshot. */
    hasReadyVersion: z.boolean(),
    /** Snapshot or cloud. Source of truth for what the link allows. */
    kind: shareLinkKindSchema,
    /** True when kind is cloud. Kept for older clients. */
    isLive: z.boolean().optional(),
    workspaceId: z.string(),
    workspaceName: z.string().min(1),
    isDisabled: z.boolean(),
    targetWorkspaceId: z.string(),
    targetWorkspaceName: z.string().min(1),
    workspaceMismatch: z.boolean(),
    sourcePathAtShare: z.string().optional(),
    pathMismatch: z.boolean().optional(),
    access: shareAccessStateSchema,
    expiresAt: z.iso.datetime().nullable().optional(),
    maxDownloads: z.number().int().positive().nullable().optional(),
  }),
  bodySchema: z.undefined().optional(),
} as const;

export type ShareStatus = z.infer<typeof shareStatusApi.responseSchema>;

/**
 * POST /api/share/convert — flip a share between snapshot and cloud in place.
 * Owner-only. Same shareId and token; freeze keeps the active head pointer and
 * clears edit grants.
 */
export const convertShareApi = {
  method: "POST" as const,
  path: "/api/share/convert",
  bodySchema: z.object({
    shareId: z.uuid("shareId must be a valid UUID"),
    kind: z.enum(["snapshot", "cloud"]),
  }),
  responseSchema: z.object({
    shareId: z.uuid(),
    shareToken: z.string().min(1),
    shareUrl: z.url(),
    kind: shareLinkKindSchema,
  }),
} as const;

export type ConvertShareBody = z.infer<typeof convertShareApi.bodySchema>;
export type ConvertShareResponse = z.infer<
  typeof convertShareApi.responseSchema
>;

/**
 * GET /api/share/resolve?shareId= — ACL-aware open path for a cloud (or
 * snapshot) share by id. Returns the token and the caller's capabilities for
 * view-allowed callers; 404 otherwise so a shareId never reveals existence.
 */
export const resolveShareApi = {
  method: "GET" as const,
  path: "/api/share/resolve",
  queryParams: z.object({
    shareId: z.uuid("shareId must be a valid UUID"),
  }),
  responseSchema: z.object({
    shareId: z.uuid(),
    shareToken: z.string().min(1),
    shareUrl: z.url(),
    kind: shareLinkKindSchema,
    capabilities: z.object({
      view: z.literal(true),
      comment: z.boolean(),
      download: z.boolean(),
      edit: z.boolean(),
      editAuthRequired: z.boolean().optional(),
      shareId: z.uuid().optional(),
      commentAuthRequired: z.boolean().optional(),
      commentRestriction: z.enum(["membership", "recipients"]).optional(),
      downloadAuthRequired: z.boolean().optional(),
      downloadRestriction: z.enum(["membership", "recipients"]).optional(),
      viewerEmail: z.email().optional(),
    }),
  }),
  bodySchema: z.undefined().optional(),
} as const;

export type ResolveShareResponse = z.infer<
  typeof resolveShareApi.responseSchema
>;

/** One cloud document in a dashboard catalog (the share link itself). */
export const cloudDocListItemSchema = z.object({
  shareId: z.uuid(),
  shareToken: z.string().min(1),
  shareUrl: z.url(),
  kind: z.literal("cloud"),
  /** Display name derived from the path recorded at share time. */
  name: z.string().min(1),
  sourcePathAtShare: z.string().optional(),
  workspaceId: z.uuid(),
  workspaceName: z.string().min(1).optional(),
  updatedAt: z.iso.datetime(),
  createdAt: z.iso.datetime(),
  /**
   * owner = link creator; editor = can publish; viewer = can open read-only
   * (workspace catalog only).
   */
  role: z.enum(["owner", "editor", "viewer"]),
});

export type CloudDocListItem = z.infer<typeof cloudDocListItemSchema>;

/**
 * GET /api/share/cloud-docs?workspaceId= — cloud-kind links in a workspace the
 * caller can access, filtered to links they may view.
 */
export const listWorkspaceCloudDocsApi = {
  method: "GET" as const,
  path: "/api/share/cloud-docs",
  queryParams: z.object({
    workspaceId: z.uuid("workspaceId must be a valid UUID"),
  }),
  responseSchema: z.object({
    items: z.array(cloudDocListItemSchema),
  }),
  bodySchema: z.undefined().optional(),
} as const;

export type ListWorkspaceCloudDocsResponse = z.infer<
  typeof listWorkspaceCloudDocsApi.responseSchema
>;

/**
 * GET /api/share/cloud-docs/shared-with-me — cloud links where the caller has
 * edit (not merely view), excluding links they created and links in workspaces
 * they already belong to (those show under the workspace catalog).
 */
export const listSharedWithMeCloudDocsApi = {
  method: "GET" as const,
  path: "/api/share/cloud-docs/shared-with-me",
  responseSchema: z.object({
    items: z.array(cloudDocListItemSchema),
  }),
  bodySchema: z.undefined().optional(),
} as const;

export type ListSharedWithMeCloudDocsResponse = z.infer<
  typeof listSharedWithMeCloudDocsApi.responseSchema
>;

const shareAccessRuleInputSchema = shareAccessRuleSchema
  .omit({ id: true, capability: true })
  .extend({
    ruleType: shareAccessRuleTypeSchema,
  });

/**
 * POST /api/share/access — replace view rules and optional capability policy modes.
 */
export const updateShareAccessApi = {
  method: "POST" as const,
  path: "/api/share/access",
  bodySchema: z
    .object({
      shareId: z.uuid(),
      /**
       * Empty means owner-only restricted access (the share dialog shows the
       * author without requiring an explicit email rule). An empty list must
       * include at least one capability policy mode so persistence leaves a
       * restricted marker — otherwise legacy defaults treat “no rules and no
       * policies” as a public anyone link. Use a single
       * `{ ruleType: "anyone" }` rule for a public link.
       */
      viewRules: z.array(shareAccessRuleInputSchema).max(100),
      commentPolicyMode: shareCapabilityPolicyModeSchema.optional(),
      commentRules: z.array(shareAccessRuleInputSchema).max(100).optional(),
      editPolicyMode: shareCapabilityPolicyModeSchema.optional(),
      editRules: z.array(shareAccessRuleInputSchema).max(100).optional(),
      downloadPolicyMode: shareCapabilityPolicyModeSchema.optional(),
      downloadRules: z.array(shareAccessRuleInputSchema).max(100).optional(),
    })
    .superRefine((body, ctx) => {
      const hasAnyone = body.viewRules.some((r) => r.ruleType === "anyone");
      if (hasAnyone && body.viewRules.length > 1) {
        ctx.addIssue({
          code: "custom",
          message: "Anyone cannot be combined with other view rules",
          path: ["viewRules"],
        });
      }
      if (
        body.viewRules.length === 0 &&
        body.commentPolicyMode === undefined &&
        body.editPolicyMode === undefined &&
        body.downloadPolicyMode === undefined
      ) {
        ctx.addIssue({
          code: "custom",
          message:
            "Empty viewRules requires at least one capability policy mode to mark restricted access",
          path: ["viewRules"],
        });
      }
      if (
        body.commentPolicyMode === "explicit" &&
        body.commentRules === undefined
      ) {
        ctx.addIssue({
          code: "custom",
          message: "commentRules required when commentPolicyMode is explicit",
          path: ["commentRules"],
        });
      }
      if (body.editPolicyMode === "explicit" && body.editRules === undefined) {
        ctx.addIssue({
          code: "custom",
          message: "editRules required when editPolicyMode is explicit",
          path: ["editRules"],
        });
      }
      if (
        body.downloadPolicyMode === "explicit" &&
        body.downloadRules === undefined
      ) {
        ctx.addIssue({
          code: "custom",
          message: "downloadRules required when downloadPolicyMode is explicit",
          path: ["downloadRules"],
        });
      }
    }),
  responseSchema: z.object({
    access: shareAccessStateSchema,
  }),
} as const;

export type UpdateShareAccessBody = z.infer<
  typeof updateShareAccessApi.bodySchema
>;

/**
 * POST /api/share/ensure-draft — create a comments-only share link + version 0
 * without uploading document bytes. Does not return a public share URL.
 */
export const ensureDraftShareApi = {
  method: "POST" as const,
  path: "/api/share/ensure-draft",
  bodySchema: z.object({
    fileToken: z.uuid(),
    workspaceId: z.uuid().optional(),
    sourcePathAtShare: z.string().trim().min(1).optional(),
  }),
  responseSchema: z.object({
    shareId: z.uuid(),
    status: z.enum(["new", "existing"]),
  }),
} as const;

/** DELETE /api/share — revoke, disable, delete link, or delete one version. */
export const revokeShareApi = {
  method: "DELETE" as const,
  path: "/api/share",
  bodySchema: z.object({
    shareId: z.uuid("shareId must be a valid UUID"),
    action: z.enum(["disable", "revoke", "delete", "delete-version"]),
    versionId: z.uuid("versionId must be a valid UUID").optional(),
  }),
  responseSchema: z.object({
    shareUrl: z.url().optional(),
    shareToken: z.string().min(1).optional(),
    disabled: z.literal(true).optional(),
    deletedWholeShare: z.boolean().optional(),
    remainingVersionCount: z.number().int().nonnegative().optional(),
    deletedWorkspaceItemCount: z.number().int().nonnegative().optional(),
  }),
} as const;

/**
 * POST /api/share-viewer/editor-session/mint
 * NextAuth session required. Mints a one-time code for web-editor device JWT handoff.
 */
export const mintEditorSessionHandoffApi = {
  method: "POST" as const,
  path: "/api/share-viewer/editor-session/mint",
  bodySchema: z.undefined().optional(),
  responseSchema: z.object({
    code: z.string().min(1),
    /** The account the code signs in, so the editor can name it. */
    email: z.string().optional(),
  }),
} as const;

/**
 * POST /api/share-viewer/editor-session/exchange
 * Body: { code, deviceId }. Exchanges the handoff code for a web-editor device JWT.
 */
export const exchangeEditorSessionHandoffApi = {
  method: "POST" as const,
  path: "/api/share-viewer/editor-session/exchange",
  bodySchema: z.object({
    code: z.string().trim().min(1, "code is required"),
    deviceId: z.string().trim().min(1, "deviceId is required"),
  }),
  responseSchema: z.object({
    email: z.email(),
    sessionToken: z.string().min(1),
    slug: z.string().optional(),
    profileUrl: z.string().optional(),
  }),
} as const;
