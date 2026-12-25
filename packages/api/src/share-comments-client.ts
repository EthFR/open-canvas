import {
  type AnnotationComment,
  type AnnotationTarget,
  type AnnotationThread,
  createShareCommentThreadApi,
  getShareCommentReferenceContentApi,
  listShareCommentsApi,
  replyShareCommentThreadApi,
  updateShareCommentThreadStatusApi,
  updateShareCommentThreadTargetApi,
} from "./annotations.js";
import {
  type ApiRequestConfig,
  ApiResponseError,
  apiRequest,
  readJson,
} from "./client.js";
import { ensureDraftShareApi } from "./share.js";

// NOTE: The share owner's comment routes, keyed by the document's file token.
// Shared by the editor's owner backend and the CLI's `comments` tool.

export type ShareCommentsList =
  | { status: "shared"; threads: AnnotationThread[] }
  | { status: "not-shared" }
  | { status: "signed-out" };

/** Uploaded images to attach, from a compose session's draft. */
export type ShareCommentAttachments = {
  referenceIds?: string[];
  draftToken?: string;
};

/** 404: never shared (or not by this user); 401: the session was rejected. */
export async function listShareComments(
  config: ApiRequestConfig,
  fileToken: string,
): Promise<ShareCommentsList> {
  const response = await apiRequest({
    api: listShareCommentsApi,
    queryParams: { fileToken },
    body: undefined,
    config,
  });

  try {
    const { threads } = await readJson(
      response,
      listShareCommentsApi.responseSchema,
    );
    return { status: "shared", threads };
  } catch (error) {
    if (error instanceof ApiResponseError && error.status === 404) {
      return { status: "not-shared" };
    }

    if (error instanceof ApiResponseError && error.status === 401) {
      return { status: "signed-out" };
    }

    throw error;
  }
}

/** Creates or reuses the private comments-only share for a document. */
export async function ensureDraftShare(
  config: ApiRequestConfig,
  fileToken: string,
): Promise<{ shareId: string }> {
  const response = await apiRequest({
    api: ensureDraftShareApi,
    body: { fileToken },
    config,
  });
  const { shareId } = await readJson(
    response,
    ensureDraftShareApi.responseSchema,
  );
  return { shareId };
}

export async function createShareCommentThread(
  config: ApiRequestConfig,
  params: {
    fileToken: string;
    target: AnnotationTarget;
    body: string;
  } & ShareCommentAttachments,
): Promise<AnnotationThread> {
  const response = await apiRequest({
    api: createShareCommentThreadApi,
    body: params,
    config,
  });
  return readJson(response, createShareCommentThreadApi.responseSchema);
}

export async function replyShareCommentThread(
  config: ApiRequestConfig,
  params: { threadId: string; body: string } & ShareCommentAttachments,
): Promise<AnnotationComment> {
  const { threadId, ...body } = params;
  const response = await apiRequest({
    api: replyShareCommentThreadApi,
    pathParams: { threadId },
    body,
    config,
  });
  return readJson(response, replyShareCommentThreadApi.responseSchema);
}

export async function updateShareCommentThreadStatus(
  config: ApiRequestConfig,
  params: { threadId: string; status: AnnotationThread["status"] },
): Promise<AnnotationThread> {
  const response = await apiRequest({
    api: updateShareCommentThreadStatusApi,
    pathParams: { threadId: params.threadId },
    body: { status: params.status },
    config,
  });
  return readJson(response, updateShareCommentThreadStatusApi.responseSchema);
}

export async function updateShareCommentThreadTarget(
  config: ApiRequestConfig,
  params: { threadId: string; target: AnnotationTarget },
): Promise<AnnotationThread> {
  const response = await apiRequest({
    api: updateShareCommentThreadTargetApi,
    pathParams: { threadId: params.threadId },
    body: { target: params.target },
    config,
  });
  return readJson(response, updateShareCommentThreadTargetApi.responseSchema);
}

/** A short-lived URL to a comment image's bytes, optionally resized. */
export async function getShareCommentReferenceUrl(
  config: ApiRequestConfig,
  params: { referenceId: string; size?: number },
): Promise<string> {
  const response = await apiRequest({
    api: getShareCommentReferenceContentApi,
    pathParams: { referenceId: params.referenceId },
    queryParams: { format: "url", size: params.size },
    body: undefined,
    config,
  });
  const { url } = await readJson(
    response,
    getShareCommentReferenceContentApi.responseSchema,
  );
  return url;
}
