import {
  type AgentSessionUsage,
  estimateTokensFromChars,
  type FileAttachment,
} from "./agent.js";
import type { NewChatWorkspace } from "./client-types.js";
import type { PenFeedbackRating, PenFeedbackTarget } from "./inference.js";
import type { IPCHost } from "./ipc-host.js";

export type AgentProfile = {
  name: string;
  color: [number, number, number];
  modelID?: string;
};

export interface ToolUseInfo {
  name: string;
  input: any;
  output?: any;
  toolUseId?: string;
  isError?: boolean;
}

export interface PermissionRequestInfo {
  toolName: string;
  input: Record<string, unknown>;
}

// NOTE(sedivy): An attachment whose contents aren't in the message. Loaded
// messages point at the stored contents. Ones saved before contents were kept
// have nothing to point at.
export interface OmittedFileAttachment {
  type: "omitted";
  name: string;
  originalType: FileAttachment["type"];
  hidden?: boolean;
  estimatedTokens: number;
  storedFile?: ChatStoredFile;
}

export interface ChatStoredFile {
  request: ChatMessageDataRequest;
  mime: string;
}

export type ChatSessionFile = FileAttachment | OmittedFileAttachment;

// NOTE(sedivy): A stored message the store sends as a short notice instead,
// and never overwrites from it.
export enum ChatMessageUnavailable {
  TooLarge,
  Unreadable,
}

export interface ChatMessageFeedback extends PenFeedbackTarget {
  rating?: PenFeedbackRating;
  comment?: string;
  annotationIds?: string[];
}

export interface ChatSessionMessage {
  id: string;
  role: "user" | "assistant" | "system" | "tool";
  text: string;
  thinking?: boolean;
  thinkingDurationMs?: number;
  createdAt: number;
  toolUse?: ToolUseInfo;
  permissionRequest?: PermissionRequestInfo;
  files?: ChatSessionFile[];
  agentError?: string;
  /** When set, the UI shows this instead of `text` for user messages. */
  displayText?: string;
  stopped?: boolean;
  usage?: AgentSessionUsage;
  /** On a run's usage message when the run's model can be rated. */
  feedback?: ChatMessageFeedback;
  unavailable?: ChatMessageUnavailable;
}

export interface ChatSessionConversation {
  id: string;
  title: string;
  // The user renamed the chat, so generated titles no longer replace it.
  hasCustomTitle?: boolean;
  profile: AgentProfile;
  sessionId?: string;
  messages: ChatSessionMessage[];
  isRunning: false;
  lastUpdatedAt: number;
  parentConversationId?: string;
  modelID?: string;
  pendingModelID?: string;
  tempFilePaths?: string[];
}

export interface ChatSession {
  // NOTE(sedivy): The stores' old format with every message inline. Only
  // importers of old data read it.
  version: 1;
  updatedAt: number;
  conversation: ChatSessionConversation;
  bindings?: Record<string, unknown>;
}

export type ChatConversationData = Omit<
  ChatSessionConversation,
  "id" | "title" | "parentConversationId" | "messages"
>;

export interface ChatConversationUsage {
  inputTokens: number;
  outputTokens: number;
  cacheReadInputTokens: number;
  cacheCreationInputTokens: number;
  modelRequests: number;
  totalCostUsd: number;
  injectedContext: number;
  // NOTE(sedivy): From the last turn that reported them.
  skillDocs?: number;
  contextTokens?: number;
  contextWindow?: number;
}

export interface ChatConversationRecord {
  id: string;
  title: string;
  parentConversationId?: string;
  updatedAt: number;
  startingFile?: string;
  data: ChatConversationData;
  messageCount: number;
  // NOTE(sedivy): One past the highest stored seq.
  nextSeq: number;
}

// NOTE(sedivy): What opening a conversation needs beyond its record.
export interface ChatConversationDetails extends ChatConversationRecord {
  // NOTE(sedivy): Across every stored message, so totals stay whole while
  // only the newest page is loaded.
  usage: ChatConversationUsage;
  bindings?: string;
}

export function createConversationUsage(): ChatConversationUsage {
  return {
    inputTokens: 0,
    outputTokens: 0,
    cacheReadInputTokens: 0,
    cacheCreationInputTokens: 0,
    modelRequests: 0,
    totalCostUsd: 0,
    injectedContext: 0,
  };
}

export function addConversationUsage(
  total: ChatConversationUsage,
  usage: AgentSessionUsage,
): void {
  total.inputTokens += usage.inputTokens;
  total.outputTokens += usage.outputTokens;
  total.cacheReadInputTokens += usage.cacheReadInputTokens;
  total.cacheCreationInputTokens += usage.cacheCreationInputTokens;
  total.modelRequests += usage.numTurns;
  total.totalCostUsd += usage.totalCostUsd;
  total.injectedContext += usage.injectedPromptTokensEstimate ?? 0;
  // NOTE(sedivy): Skill docs ride the system prompt, one copy in context, so
  // the latest size wins instead of a sum per turn.
  if (usage.skillDocsTokensEstimate !== undefined) {
    total.skillDocs = usage.skillDocsTokensEstimate;
  }
  if (usage.contextTokens !== undefined) {
    total.contextTokens = usage.contextTokens;
    total.contextWindow = usage.contextWindow;
  }
}

export interface ChatStoredMessage {
  // NOTE(sedivy): Orders a conversation's messages and never changes once
  // assigned, so removing a message leaves the others where they are.
  seq: number;
  json: string;
}

export interface ChatPage<T> {
  // NOTE(sedivy): In order within the page. Message pages run from newest to
  // oldest, so a later page holds older messages.
  items: T[];
  // NOTE(sedivy): Opaque. Absent on the last page.
  nextCursor?: string;
}

export interface ChatConversationsRequest {
  cursor?: string;
}

export interface ChatMessagesRequest {
  conversationId: string;
  cursor?: string;
}

export interface ChatConversationRequest {
  conversationId: string;
}

export interface ChatRenameRequest {
  conversationId: string;
  title: string;
}

export const CHAT_TITLE_MAX_LENGTH = 100;

export function normalizeChatTitle(title: string): string {
  return title.trim().slice(0, CHAT_TITLE_MAX_LENGTH);
}

export enum ChatMessageDataKind {
  ToolOutputImage,
  File,
}

// NOTE(sedivy): Large data inside a stored message. Images and PDFs come back
// as base64, text files as their text, path attachments as their path.
export interface ChatMessageDataRequest {
  conversationId: string;
  seq: number;
  kind: ChatMessageDataKind;
  index: number;
}

export interface ChatConversationChanges {
  conversation: Omit<ChatConversationRecord, "messageCount" | "nextSeq">;
  upsert: ChatStoredMessage[];
  remove: number[];
  bindings?: string;
  // NOTE(sedivy): The document the conversation started in, filled in by the
  // host.
  startingFile?: string;
}

export interface ChatOpenRequest {
  // A new chat when missing.
  conversationId?: string;
  fileURI?: string;
  // For a new chat. Missing, it starts where the last new chat did.
  workspace?: NewChatWorkspace;
}

export interface ChatSessionStore {
  listConversations(
    request: ChatConversationsRequest,
  ): Promise<ChatPage<ChatConversationRecord>>;
  // NOTE(sedivy): Images and attachments come as references, fetched one at a
  // time through getMessageData.
  listMessages(
    request: ChatMessagesRequest,
  ): Promise<ChatPage<ChatStoredMessage>>;
  getConversation(
    request: ChatConversationRequest,
  ): Promise<ChatConversationDetails | undefined>;
  getMessageData(request: ChatMessageDataRequest): Promise<string | undefined>;
  saveChanges(changes: ChatConversationChanges): Promise<void>;
  deleteConversation(request: ChatConversationRequest): Promise<void>;
}

export function handleChatSessions(
  ipc: IPCHost,
  store: ChatSessionStore,
  options: {
    startingFile?: () => string | undefined;
    activeConversationId?: () => string | undefined;
    onSaved?: (conversation: ChatConversationChanges["conversation"]) => void;
  } = {},
): void {
  ipc.handle<void, string | undefined>("chat-active-conversation", () =>
    options.activeConversationId?.(),
  );
  ipc.handle<ChatConversationsRequest, ChatPage<ChatConversationRecord>>(
    "chat-conversations",
    (request) => store.listConversations(request),
  );
  ipc.handle<ChatMessagesRequest, ChatPage<ChatStoredMessage>>(
    "chat-messages",
    (request) => store.listMessages(request),
  );
  ipc.handle<ChatConversationRequest, ChatConversationDetails | undefined>(
    "chat-conversation",
    (request) => store.getConversation(request),
  );
  ipc.handle<ChatMessageDataRequest, string | undefined>(
    "chat-message-data",
    (request) => store.getMessageData(request),
  );
  ipc.handle<ChatConversationChanges, string | undefined>(
    "chat-save",
    async (changes) => {
      changes.startingFile = options.startingFile?.();
      await store.saveChanges(changes);
      options.onSaved?.(changes.conversation);
      return changes.startingFile;
    },
  );
  ipc.handle<ChatConversationRequest, void>("chat-delete", (request) =>
    store.deleteConversation(request),
  );
}

export interface ChatImageData {
  data: string;
  chatImage?: ChatMessageDataRequest;
}

const IMAGE_ATTACHMENT_TOKENS_ESTIMATE = 400;
const PDF_ATTACHMENT_TOKENS_ESTIMATE = 2000;

export function estimateChatSessionFileTokens(file: ChatSessionFile): number {
  switch (file.type) {
    case "text":
      return estimateTokensFromChars(file.content.length);
    case "image":
      return IMAGE_ATTACHMENT_TOKENS_ESTIMATE;
    case "pdf":
      return PDF_ATTACHMENT_TOKENS_ESTIMATE;
    case "path":
      return estimateTokensFromChars(file.path.length);
    case "omitted":
      return file.estimatedTokens;
    default: {
      const missing: never = file;
      throw new Error(`Unknown attachment ${missing}`);
    }
  }
}

function chatSessionFileMime(file: FileAttachment): string {
  switch (file.type) {
    case "image":
      return file.source.media_type;
    case "text":
      return "text/plain";
    case "pdf":
      return "application/pdf";
    case "path":
      return file.mime;
    default: {
      const missing: never = file;
      throw new Error(`Unknown attachment ${missing}`);
    }
  }
}

export function omitChatSessionFile(
  file: ChatSessionFile,
  request: ChatMessageDataRequest,
): OmittedFileAttachment {
  switch (file.type) {
    case "text":
    case "image":
    case "pdf":
    case "path":
      return {
        type: "omitted",
        name: file.name,
        originalType: file.type,
        hidden: file.hidden,
        estimatedTokens: estimateChatSessionFileTokens(file),
        storedFile: { request, mime: chatSessionFileMime(file) },
      };
    case "omitted":
      return file;
    default: {
      const missing: never = file;
      throw new Error(`Unknown attachment ${missing}`);
    }
  }
}

// NOTE(sedivy): Past this a loaded message shows as a notice, so one message
// can't take the window's memory.
export const MAX_LOADED_MESSAGE_CHARS = 4 * 1024 * 1024;

// NOTE(sedivy): A message page ends at whichever comes first, and always
// holds at least one message.
export const MAX_PAGE_MESSAGES = 200;
export const MAX_PAGE_CHARS = 8 * 1024 * 1024;

export function unavailableChatMessage(
  seq: number,
  reason: ChatMessageUnavailable,
): ChatSessionMessage {
  let text: string;
  switch (reason) {
    case ChatMessageUnavailable.TooLarge:
      text = "This message is too large to show.";
      break;
    case ChatMessageUnavailable.Unreadable:
      text = "This message couldn't be read.";
      break;
    default: {
      const missing: never = reason;
      throw new Error(`Unknown unavailable reason ${missing}`);
    }
  }
  return {
    id: `unavailable-${seq}`,
    role: "system",
    text,
    createdAt: 0,
    unavailable: reason,
  };
}

// NOTE(sedivy): What a store sends out for a stored message: attachments and
// tool output images as references. Returns whether anything changed.
export function prepareStoredMessage(
  message: ChatSessionMessage,
  conversationId: string,
  seq: number,
): boolean {
  let changed = false;

  const files = message.files;
  if (files != null) {
    for (let i = 0; i < files.length; i++) {
      if (files[i].type !== "omitted") {
        files[i] = omitChatSessionFile(files[i], {
          conversationId,
          seq,
          kind: ChatMessageDataKind.File,
          index: i,
        });
        changed = true;
      }
    }
  }

  const images = collectToolOutputImages(message.toolUse?.output);
  for (let i = 0; i < images.length; i++) {
    images[i].data = "";
    images[i].chatImage = {
      conversationId,
      seq,
      kind: ChatMessageDataKind.ToolOutputImage,
      index: i,
    };
    changed = true;
  }

  return changed;
}

// NOTE(sedivy): Puts the stored data back into references a message came
// back with.
export function restoreStoredData(
  message: ChatSessionMessage,
  stored: ChatSessionMessage | undefined,
): void {
  const files = message.files;
  if (files != null) {
    for (let i = 0; i < files.length; i++) {
      const file = files[i];
      if (file.type !== "omitted" || file.storedFile == null) {
        continue;
      }
      const storedFile = stored?.files?.[file.storedFile.request.index];
      if (storedFile != null && storedFile.type !== "omitted") {
        files[i] = storedFile;
      } else {
        delete file.storedFile;
      }
    }
  }

  const storedImages = collectToolOutputImages(stored?.toolUse?.output);
  for (const image of collectToolOutputImages(message.toolUse?.output)) {
    if (image.chatImage != null) {
      image.data = storedImages[image.chatImage.index]?.data ?? "";
      delete image.chatImage;
    }
  }
}

export function hasStoredDataReferences(json: string): boolean {
  return json.includes('"chatImage"') || json.includes('"storedFile"');
}

export function readStoredMessageData(
  message: ChatSessionMessage | undefined,
  request: ChatMessageDataRequest,
): string | undefined {
  switch (request.kind) {
    case ChatMessageDataKind.ToolOutputImage:
      return collectToolOutputImages(message?.toolUse?.output)[request.index]
        ?.data;
    case ChatMessageDataKind.File: {
      const file = message?.files?.[request.index];
      if (file == null) {
        return undefined;
      }
      switch (file.type) {
        case "image":
          return file.source.data;
        case "text":
          return file.content;
        case "pdf":
          return file.data;
        case "path":
          return file.path;
        case "omitted":
          return undefined;
        default: {
          const missing: never = file;
          throw new Error(`Unknown attachment ${missing}`);
        }
      }
    }
    default: {
      const missing: never = request.kind;
      throw new Error(`Unknown message data ${missing}`);
    }
  }
}

// NOTE(sedivy): Images are visited in a fixed order, so an index found while
// stripping a message finds the same image in the stored row.
export function collectToolOutputImages(output: unknown): ChatImageData[] {
  const images: ChatImageData[] = [];
  collectToolOutputImagesAt(output, images, 0);
  return images;
}

// NOTE(sedivy): Tool outputs nest image blocks at most a few levels deep, as
// `{ type: "image", source: { data } }` or `{ type: "image", data }`.
const MAX_TOOL_OUTPUT_IMAGE_DEPTH = 4;

function collectToolOutputImagesAt(
  value: unknown,
  out: ChatImageData[],
  depth: number,
): void {
  if (depth > MAX_TOOL_OUTPUT_IMAGE_DEPTH || value == null) {
    return;
  }
  if (typeof value !== "object") {
    return;
  }

  if (Array.isArray(value)) {
    for (const item of value) {
      collectToolOutputImagesAt(item, out, depth + 1);
    }
    return;
  }

  const block = value as Record<string, any>;
  if (block.type === "image") {
    if (block.source != null && typeof block.source.data === "string") {
      out.push(block.source);
      return;
    }
    if (typeof block.data === "string") {
      out.push(block as ChatImageData);
      return;
    }
  }

  for (const key in block) {
    collectToolOutputImagesAt(block[key], out, depth + 1);
  }
}
