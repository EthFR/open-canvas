import {
  bundledDocumentFileName,
  findBundledDocument,
} from "./bundled-documents.js";
import { DocumentKind, DocumentSaveResult } from "./client-types.js";
import { URI, uriBasename } from "./uri.js";

interface SaveFailureCopy {
  cause: string;
  advice: string;
}

const SAVE_FAILURE_COPY: Record<DocumentSaveResult, SaveFailureCopy> = {
  [DocumentSaveResult.DiskFull]: {
    cause: "The disk is full.",
    advice: "Free up space and try again.",
  },
  [DocumentSaveResult.NotPermitted]: {
    cause: "You don't have permission to save here.",
    advice: "Use File > Save As to pick another location.",
  },
  [DocumentSaveResult.ReadOnlyDisk]: {
    cause: "This disk is read only.",
    advice: "Use File > Save As to pick another location.",
  },
  [DocumentSaveResult.FolderMissing]: {
    cause: "This folder no longer exists.",
    advice: "Use File > Save As to pick another location.",
  },
  [DocumentSaveResult.FileInUse]: {
    cause: "Another program is using this file.",
    advice: "Close that program and try again.",
  },
  [DocumentSaveResult.DocumentUnreadable]: {
    cause: "Something went wrong while preparing your document.",
    advice: "Try saving again.",
  },
  [DocumentSaveResult.WriteFailed]: {
    cause: "Something went wrong while writing the file.",
    advice: "Try saving again.",
  },
  [DocumentSaveResult.Saved]: {
    cause: "Something went wrong while writing the file.",
    advice: "Try saving again.",
  },
  [DocumentSaveResult.Cancelled]: {
    cause: "Something went wrong while writing the file.",
    advice: "Try saving again.",
  },
  [DocumentSaveResult.NothingToSave]: {
    cause: "Something went wrong while writing the file.",
    advice: "Try saving again.",
  },
};

export function describeSaveFailure(failure: DocumentSaveResult): string {
  return SAVE_FAILURE_COPY[failure].cause;
}

const CHAT_URI_PREFIX = "pen-session:";

/** The resource URI of a chat that has no document yet, by its conversation. */
export function chatDocumentURI(id: string): string {
  return `${CHAT_URI_PREFIX}${id}`;
}

export function chatDocumentId(documentURI: string): string | undefined {
  return documentURI.startsWith(CHAT_URI_PREFIX)
    ? documentURI.slice(CHAT_URI_PREFIX.length)
    : undefined;
}

export function getDocumentFileName(documentURI: string): string {
  const bundledFileName = bundledDocumentFileName(documentURI);
  if (bundledFileName != null && !bundledFileName.includes("/")) {
    return bundledFileName;
  }

  const uri = URI.from(documentURI);
  if (uri == null) {
    return documentURI;
  }

  return uriBasename(uri);
}

export function getDocumentDisplayName(
  fileName: string,
  kind: DocumentKind,
): string {
  switch (kind) {
    case DocumentKind.Bundled: {
      const bundled = findBundledDocument(fileName);
      if (bundled != null) {
        return bundled.title;
      }

      return fileName;
    }

    case DocumentKind.Managed:
    case DocumentKind.File: {
      return fileName;
    }

    default: {
      const missing: never = kind;
      throw new Error(`Unhandled document kind: ${missing}`);
    }
  }
}

export function isValidDocumentFileName(
  name: string,
  isWindows: boolean,
): boolean {
  if (
    name.includes("/") ||
    name.includes("\\") ||
    !name.toLowerCase().endsWith(".pen") ||
    name.length === ".pen".length ||
    name.length > 255
  ) {
    return false;
  }

  if (isWindows) {
    if (/[:*?"<>|]/.test(name)) {
      return false;
    }

    if (/^(con|prn|aux|clock\$|nul|lpt[0-9]|com[0-9])(\..*)?$/i.test(name)) {
      return false;
    }

    if (name.length !== name.trim().length) {
      return false;
    }
  }

  return true;
}
