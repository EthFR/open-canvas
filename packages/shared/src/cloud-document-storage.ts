import { DocumentSaveResult } from "./client-types.js";
import {
  type CloudDocumentClient,
  CloudDocumentHttpError,
} from "./cloud-document-client.js";
import { CLOUD_DOCUMENT_ROOT_PATH } from "./cloud-document-uri.js";
import type { ILogger } from "./logger.js";
import type {
  DocumentStorage,
  DocumentStorageRecord,
} from "./open-document.js";

export type CloudDocumentStorageOptions = {
  emptyContent: string;
  logger: ILogger;
  /**
   * Called after an asset is staged. The host marks the document changed so
   * an asset-only change still commits.
   */
  onAssetStaged?: () => void;
};

/**
 * `DocumentStorage` for a cloud document. `OpenDocument` drives it as it does
 * a managed file: every write is a commit, and assets are relative paths in
 * the document's folder.
 */
export class CloudDocumentStorage implements DocumentStorage {
  private readonly client: CloudDocumentClient;
  private readonly options: CloudDocumentStorageOptions;

  constructor(
    client: CloudDocumentClient,
    options: CloudDocumentStorageOptions,
  ) {
    this.client = client;
    this.options = options;
  }

  async load(): Promise<DocumentStorageRecord> {
    const bytes = await this.client.read(CLOUD_DOCUMENT_ROOT_PATH);

    return {
      filePath: CLOUD_DOCUMENT_ROOT_PATH,
      content: bytes
        ? new TextDecoder().decode(bytes)
        : this.options.emptyContent,
      updatedAt: Date.now(),
    };
  }

  async write(_fileURI: string, content: string): Promise<DocumentSaveResult> {
    try {
      await this.client.commit(content);
      return DocumentSaveResult.Saved;
    } catch (e) {
      this.options.logger.warn("Failed to commit the cloud document", e);

      if (e instanceof CloudDocumentHttpError) {
        switch (e.status) {
          case 401:
          case 403:
          case 404:
          case 410: {
            return DocumentSaveResult.NotPermitted;
          }
        }
      }

      return DocumentSaveResult.WriteFailed;
    }
  }

  async writeBackup(_content: string): Promise<DocumentSaveResult> {
    return DocumentSaveResult.NotPermitted;
  }

  async deleteBackup(): Promise<void> {}

  async readAsset(path: string): Promise<Uint8Array | undefined> {
    return this.client.read(path);
  }

  async writeAsset(path: string, data: Uint8Array): Promise<void> {
    this.client.stage(path, data);
    this.options.onAssetStaged?.();
  }

  async hasAsset(path: string): Promise<boolean> {
    return this.client.has(path);
  }
}
