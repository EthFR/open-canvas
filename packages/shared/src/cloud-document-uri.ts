import { URI } from "./uri.js";

/** Every cloud document stores its root `.pen` at this path. */
export const CLOUD_DOCUMENT_ROOT_PATH = "design.pen";

export const CLOUD_DOCUMENT_PATH_MAX_LENGTH = 1024;

const UUID_PATTERN =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

// biome-ignore lint/suspicious/noControlCharactersInRegex: control characters are what this rejects.
const FORBIDDEN_PATH_CHARACTERS = /[\\\u0000-\u001f\u007f]/;

/**
 * A path inside a cloud document: relative, `/`-separated, with no empty,
 * `.` or `..` segment, and no backslash or control character.
 */
export function isValidCloudDocumentPath(path: string): boolean {
  if (path.length === 0 || path.length > CLOUD_DOCUMENT_PATH_MAX_LENGTH) {
    return false;
  }

  if (FORBIDDEN_PATH_CHARACTERS.test(path)) {
    return false;
  }

  return !path.split("/").some((s) => s === "" || s === "." || s === "..");
}

export function isCloudDocumentId(value: string): boolean {
  return UUID_PATTERN.test(value);
}

function originPrefix(origin: string): string | undefined {
  const uri = URI.from(origin.replace(/\/+$/, ""));

  if (!uri?.scheme || !uri.authority || uri.path !== "") {
    return undefined;
  }

  return `${uri.scheme}${uri.authority}`.toLowerCase();
}

function encodePath(path: string): string {
  return path.split("/").map(encodeURIComponent).join("/");
}

function decodeSegments(segments: string[]): string[] | undefined {
  try {
    return segments.map((s) => decodeURIComponent(s));
  } catch {
    return undefined;
  }
}

/**
 * The URI a cloud document opens under: `<origin>/d/<id>/<fileName>`. The file
 * name carries the document's name, so title bars and export names work as
 * they do for files. Nothing fetches this URI: the root is stored at
 * `design.pen`.
 */
export function cloudDocumentURI(
  origin: string,
  id: string,
  fileName: string,
): string {
  return `${origin.replace(/\/+$/, "")}/d/${id}/${encodeURIComponent(fileName)}`;
}

/**
 * What stays of a cloud document's URI when the document is renamed:
 * `<origin>/d/<id>`. Undefined for any other URI.
 */
export function cloudDocumentIdentity(uri: string): string | undefined {
  const match = uri.match(/^(https?:\/\/[^/?#]+\/d\/([^/?#]+))\/[^/?#]+$/i);

  return match && isCloudDocumentId(match[2]) ? match[1] : undefined;
}

export type ParsedCloudDocumentURI = {
  id: string;
  fileName: string;
};

export function parseCloudDocumentURI(
  uri: string,
  origin: string,
): ParsedCloudDocumentURI | undefined {
  const prefix = originPrefix(origin);
  const parsed = URI.from(uri);

  if (
    !prefix ||
    !parsed?.scheme ||
    !parsed.authority ||
    parsed.query !== undefined ||
    parsed.fragment !== undefined ||
    `${parsed.scheme}${parsed.authority}`.toLowerCase() !== prefix
  ) {
    return undefined;
  }

  const match = parsed.path.match(/^\/d\/([^/]+)\/([^/]+)$/);

  if (!match || !isCloudDocumentId(match[1])) {
    return undefined;
  }

  const decoded = decodeSegments([match[2]]);

  if (!decoded || !decoded[0].toLowerCase().endsWith(".pen")) {
    return undefined;
  }

  return { id: match[1], fileName: decoded[0] };
}

/**
 * The path of `uri` relative to the folder of the cloud document at
 * `documentURI`, or undefined when `uri` is outside that folder.
 */
export function cloudDocumentPath(
  uri: string,
  documentURI: string,
): string | undefined {
  const document = URI.from(documentURI);
  const target = URI.from(uri);

  if (
    !document?.scheme ||
    !document.authority ||
    !target?.scheme ||
    !target.authority ||
    target.query !== undefined ||
    target.fragment !== undefined
  ) {
    return undefined;
  }

  if (
    `${document.scheme}${document.authority}`.toLowerCase() !==
    `${target.scheme}${target.authority}`.toLowerCase()
  ) {
    return undefined;
  }

  const folder = document.path.substring(0, document.path.lastIndexOf("/") + 1);

  if (!/^\/d\/[^/]+\/$/.test(folder) || !target.path.startsWith(folder)) {
    return undefined;
  }

  const segments = decodeSegments(
    target.path.substring(folder.length).split("/"),
  );

  if (!segments) {
    return undefined;
  }

  const path = segments.join("/");

  return isValidCloudDocumentPath(path) ? path : undefined;
}

export function cloudDocumentFileURI(
  documentURI: string,
  path: string,
): string {
  const folder = documentURI.substring(0, documentURI.lastIndexOf("/") + 1);

  return `${folder}${encodePath(path)}`;
}

/**
 * The link people open a cloud document with: the web editor's
 * `<editorOrigin>/d/<id>`.
 */
export function cloudDocumentPageURL(editorOrigin: string, id: string): string {
  return `${editorOrigin.replace(/\/+$/, "")}/d/${id}`;
}

export function cloudDocumentIdFromLink(link: string): string | undefined {
  const parsed = URI.from(link.trim());

  if (
    !parsed?.authority ||
    (parsed.scheme?.toLowerCase() !== "https:" &&
      parsed.scheme?.toLowerCase() !== "http:")
  ) {
    return undefined;
  }

  const match = parsed.path.match(/^\/d\/([^/]+)(?:\/[^/]*)?\/?$/);

  return match && isCloudDocumentId(match[1])
    ? match[1].toLowerCase()
    : undefined;
}
