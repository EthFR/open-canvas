import type { Base64ImageSource, FileAttachment } from "./agent.js";
import { bytesToBase64 } from "./base64.js";
import {
  AGENT_IMAGE_ATTACHMENT_MAX_HEIGHT,
  AGENT_IMAGE_ATTACHMENT_MAX_WIDTH,
} from "./consts.js";
import { detectFileType } from "./file-type.js";

export const MAX_ATTACHMENT_BYTES = 20 * 1024 * 1024;

// NOTE(sedivy): A file with no path on disk is copied through the window to a
// temp file, so its whole contents are held in memory once.
export const MAX_COPIED_ATTACHMENT_BYTES = 100 * 1024 * 1024;
export const MAX_IMAGE_ATTACHMENT_BASE64_BYTES = 5 * 1024 * 1024;

export class AttachmentError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "AttachmentError";
  }
}

export type ImageFileAttachment = Extract<FileAttachment, { type: "image" }>;
export type AttachmentImageMime = Base64ImageSource["media_type"];

// NOTE(sedivy): The editor resizes with a canvas and the CLI with sharp.
export type CreateImageAttachment = (
  name: string,
  bytes: Uint8Array<ArrayBuffer>,
  mime: AttachmentImageMime,
) => Promise<ImageFileAttachment>;

// NOTE(sedivy): PNG, JPEG, GIF and WebP images, PDFs and text up to
// MAX_ATTACHMENT_BYTES go in the message. Anything else returns undefined and
// goes as a path the agent opens with its tools. The bytes decide the type,
// because file names and the browser's type are often wrong or missing.
export async function createInlineAttachment(
  name: string,
  bytes: Uint8Array<ArrayBuffer>,
  createImage: CreateImageAttachment,
): Promise<FileAttachment | undefined> {
  if (bytes.length > MAX_ATTACHMENT_BYTES) {
    return undefined;
  }

  const mime = detectFileType(bytes)?.mime;
  if (mime === "application/pdf") {
    return { type: "pdf", name, data: bytesToBase64(bytes) };
  }
  if (mime != null) {
    if (isAgentImageMime(mime)) {
      return createImage(name, bytes, mime);
    }
    return undefined;
  }
  if (isText(bytes)) {
    return { type: "text", name, content: new TextDecoder().decode(bytes) };
  }
  return undefined;
}

export function noPathAttachmentError(name: string): AttachmentError {
  return new AttachmentError(
    `${name} can't be attached here. Only images, PDFs, and text files up to ${megabytes(MAX_ATTACHMENT_BYTES)} MB can.`,
  );
}

export function tooLargeToCopyError(name: string): AttachmentError {
  return new AttachmentError(
    `${name} is larger than ${megabytes(MAX_COPIED_ATTACHMENT_BYTES)} MB. Attach it from a file on disk instead.`,
  );
}

export function undecodableImageError(name: string): AttachmentError {
  return new AttachmentError(`${name} couldn't be read as an image.`);
}

export function checkResizedImageSize(name: string, byteLength: number): void {
  if (base64Length(byteLength) > MAX_IMAGE_ATTACHMENT_BASE64_BYTES) {
    throw new AttachmentError(
      `${name} is still larger than ${megabytes(MAX_IMAGE_ATTACHMENT_BASE64_BYTES)} MB after resizing.`,
    );
  }
}

export function isAgentImageMime(mime: string): mime is AttachmentImageMime {
  switch (mime) {
    case "image/png":
    case "image/jpeg":
    case "image/gif":
    case "image/webp":
      return true;
    default:
      return false;
  }
}

export function imageAttachmentFitsAsIs(
  width: number,
  height: number,
  byteLength: number,
): boolean {
  return (
    width <= AGENT_IMAGE_ATTACHMENT_MAX_WIDTH &&
    height <= AGENT_IMAGE_ATTACHMENT_MAX_HEIGHT &&
    base64Length(byteLength) <= MAX_IMAGE_ATTACHMENT_BASE64_BYTES
  );
}

export function fitImageAttachmentSize(
  width: number,
  height: number,
): { width: number; height: number } {
  const scale = Math.min(
    1,
    AGENT_IMAGE_ATTACHMENT_MAX_WIDTH / width,
    AGENT_IMAGE_ATTACHMENT_MAX_HEIGHT / height,
  );
  return {
    width: Math.max(1, Math.round(width * scale)),
    height: Math.max(1, Math.round(height * scale)),
  };
}

// NOTE(sedivy): A resized GIF becomes a PNG.
export function resizedImageMime(
  mime: AttachmentImageMime,
): "image/png" | "image/jpeg" | "image/webp" {
  switch (mime) {
    case "image/png":
    case "image/jpeg":
    case "image/webp":
      return mime;
    case "image/gif":
      return "image/png";
    default: {
      const missing: never = mime;
      throw new Error(`Unknown image type ${missing}`);
    }
  }
}

function base64Length(byteLength: number): number {
  return Math.ceil(byteLength / 3) * 4;
}

// NOTE(sedivy): Valid UTF-8 without NUL bytes, and mostly printable.
export function isText(bytes: Uint8Array): boolean {
  if (bytes.length === 0) {
    return true;
  }

  let controls = 0;
  for (let i = 0; i < bytes.length; i++) {
    const byte = bytes[i];
    if (byte === 0) {
      return false;
    }
    if (byte < 9 || (byte > 13 && byte < 32)) {
      controls++;
    }
  }

  try {
    new TextDecoder("utf-8", { fatal: true }).decode(bytes);
  } catch {
    return false;
  }

  return controls / bytes.length <= 0.3;
}

function megabytes(bytes: number): number {
  return Math.round(bytes / (1024 * 1024));
}
