import type { FileAttachment, IterationMode } from "./agent.js";
import type { DocumentKind, NewChatWorkspace } from "./client-types.js";
import type { CloudDocumentListRequest } from "./cloud-document-types.js";
import type { EffortByModel } from "./effort.js";

export enum DashboardPreviewKind {
  None,
  Snapshot,
  Artwork,
}

export type DashboardPreview =
  | { kind: DashboardPreviewKind.None }
  | { kind: DashboardPreviewKind.Snapshot; url: string }
  | { kind: DashboardPreviewKind.Artwork; imageName: string };

export interface DashboardTimestamps {
  createdAt: number;
  lastEditedAt: number;
  lastOpenedAt?: number;
}

export interface DashboardDocument {
  uri: string;
  kind: DocumentKind;
  name: string;
  preview: DashboardPreview;
  description?: string;
  folderName?: string;
  timestamps?: DashboardTimestamps;
  cloud?: {
    canEdit: boolean;
    isOwner: boolean;
    workspaceId: string;
    workspaceName?: string;
    organizationId?: string;
    organizationName?: string;
  };
}

export type DashboardCloudRequest = CloudDocumentListRequest;

export interface DashboardCloudDocuments {
  documents: DashboardDocument[];
}

export interface DashboardChat {
  id: string;
  title: string;
  updatedAt: number;
  fileURI?: string;
  workspace?: string;
}

export interface DashboardPreviewChange {
  uri: string;
  preview: DashboardPreview;
}

export enum DashboardRemoval {
  FromRecents,
  Delete,
}

export interface DashboardRemoveRequest {
  uris: string[];
  removal: DashboardRemoval;
}

// Hosts that can't show their own confirmation, such as a browser in a frame
// sandboxed without allow-modals, ask the dashboard to show one.
export interface DashboardConfirmRequest {
  title: string;
  description: string;
  confirmLabel: string;
}

export enum DashboardOpenKind {
  NewFile,
  Document,
  OpenDialog,
  Chat,
  NewCloudFile,
}

export interface DashboardCreateSubmission {
  prompt: string;
  files?: FileAttachment[];
  modelID?: string;
  agentMultiplier?: number;
  agentModels?: string[];
  parallelMode?: "split" | "side-by-side";
  designCount?: number;
  iterateMode?: IterationMode;
  effortByModel?: EffortByModel;
}

export type DashboardOpenRequest =
  | { kind: DashboardOpenKind.NewFile }
  | { kind: DashboardOpenKind.NewCloudFile }
  | { kind: DashboardOpenKind.Document; uri: string }
  | { kind: DashboardOpenKind.OpenDialog }
  | {
      kind: DashboardOpenKind.Chat;
      // A new chat when missing.
      conversationId?: string;
      fileURI?: string;
      workspace?: NewChatWorkspace;
    };
