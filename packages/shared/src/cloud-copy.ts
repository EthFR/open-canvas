import { DocumentKind } from "./client-types.js";

export enum CloudCopyStatus {
  Confirming,
  Running,
  Done,
  Failed,
  Dismissed,
}

/** Whether a copy with this status is still under way. */
export function isCloudCopyActive(status: CloudCopyStatus): boolean {
  return (
    status === CloudCopyStatus.Confirming || status === CloudCopyStatus.Running
  );
}

/**
 * Whether a document can be turned into a cloud file: a local `.pen` that is
 * neither a library nor one of pen.dev's own.
 */
export function canCopyToCloud(uri: string, kind: DocumentKind): boolean {
  const lower = uri.toLowerCase();
  return (
    kind !== DocumentKind.Bundled &&
    lower.startsWith("file:") &&
    lower.endsWith(".pen") &&
    !lower.endsWith(".lib.pen")
  );
}

export enum CloudCopyFailure {
  Save,
  Read,
  Prepare,
  TooManyFiles,
  Upload,
}

export interface CloudCopyState {
  id: string;
  sourceURI: string;
  name: string;
  status: CloudCopyStatus;
  cause?: CloudCopyFailure;
  canRetry?: boolean;
  skippedFiles?: number;
}

export interface CloudCopyList {
  revision: number;
  jobs: CloudCopyState[];
}

export interface CloudCopyChange {
  revision: number;
  job: CloudCopyState;
}
