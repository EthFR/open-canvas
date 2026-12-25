import type { AppStateDocument } from "./app-state.js";
import { cloudDocumentIdFromLink } from "./cloud-document-uri.js";

export interface OpenDocumentRequest {
  uri?: string;
  name?: string;
}

export interface MCPAppHost {
  getAppState(): string;
  openDocument(request: OpenDocumentRequest): Promise<string>;
  closeDocument(uri: string): Promise<string>;
}

export const OPEN_DOCUMENT_REQUEST = "open-document";
export const CLOSE_DOCUMENT_REQUEST = "close-document";

export interface DocumentToolsHost {
  documents(): AppStateDocument[];
  isDirty(uri: string): boolean;
  // Creates an empty document and returns its uri.
  createDocument(fileName: string | undefined): Promise<string>;
  // The uri a cloud document's link opens under, undefined for any other
  // uri. Hosts without cloud documents leave it out.
  cloudDocumentURI?(link: string): Promise<string | undefined>;
  // The .pen file a file:// uri names, created empty when it's missing.
  // Undefined for any other uri.
  ensureFile(
    uri: string,
  ): Promise<{ uri: string; created: boolean } | undefined>;
  // Opens the document, or focuses it when it's open. False when it didn't.
  open(uri: string): Promise<boolean>;
  waitForDocumentReady(uri: string): Promise<void>;
  // False when the document stayed open.
  close(uri: string): Promise<boolean>;
}

// `<name>.pen` for the name an agent gives a new document, undefined when
// nothing of the name is usable.
export function penFileName(name: string | undefined): string | undefined {
  if (name == null) {
    return undefined;
  }

  const slug = name
    .normalize("NFC")
    .toLowerCase()
    .replace(/\.pen$/, "")
    .replace(/[^\p{L}\p{N}]+/gu, "-")
    .replace(/^-+|-+$/g, "");
  const short = Array.from(slug).slice(0, 60).join("").replace(/-+$/, "");
  return short ? `${short}.pen` : undefined;
}

export function openedDocumentText({
  uri,
  name,
  created,
}: {
  uri: string;
  name: string;
  created: boolean;
}): string {
  const action = created ? "Created" : "Opened";
  return `${action} ${name}. Pass its uri to the other tools: \`${uri}\``;
}

// open_document and close_document for external agents.
export function documentTools(
  host: DocumentToolsHost,
): Pick<MCPAppHost, "openDocument" | "closeDocument"> {
  const findOpen = (uri: string): AppStateDocument | undefined => {
    const cloudId = cloudDocumentIdFromLink(uri);
    return host
      .documents()
      .find((document) =>
        cloudId === undefined
          ? document.uri === uri
          : cloudDocumentIdFromLink(document.uri) === cloudId,
      );
  };

  const resolve = async ({
    uri,
    name,
  }: OpenDocumentRequest): Promise<{ uri: string; created: boolean }> => {
    if (!uri) {
      return {
        uri: await host.createDocument(penFileName(name)),
        created: true,
      };
    }

    const cloudURI = await host.cloudDocumentURI?.(uri);
    if (cloudURI !== undefined) {
      return { uri: cloudURI, created: false };
    }

    const file = await host.ensureFile(uri);
    if (file !== undefined) {
      return file;
    }

    throw new Error(
      host.cloudDocumentURI === undefined
        ? `${uri} isn't the file:// uri of a .pen file. Cloud documents open in the pen.dev desktop app or the web editor.`
        : `${uri} is neither the file:// uri of a .pen file nor the link of a pen.dev cloud document.`,
    );
  };

  return {
    async openDocument(request) {
      const target = await resolve(request);
      if (!(await host.open(target.uri))) {
        throw new Error(`pen.dev couldn't open ${target.uri}.`);
      }

      // A cloud document that was already open keeps the uri it opened under.
      const uri = findOpen(target.uri)?.uri ?? target.uri;
      await host.waitForDocumentReady(uri);
      const document = findOpen(uri);
      if (document === undefined) {
        throw new Error(`pen.dev couldn't open ${target.uri}.`);
      }

      return openedDocumentText({ ...document, created: target.created });
    },

    async closeDocument(uri) {
      const document = findOpen(uri);
      if (document === undefined) {
        throw new Error(
          `${uri} isn't open, so there is nothing to close. get_app_state lists the open documents.`,
        );
      }

      if (host.isDirty(document.uri)) {
        throw new Error(
          `${document.name} has unsaved changes, so it stays open. Call save, then close_document again.`,
        );
      }

      if (!(await host.close(document.uri))) {
        throw new Error(`${document.name} stayed open.`);
      }

      return `Closed ${document.name}.`;
    },
  };
}
