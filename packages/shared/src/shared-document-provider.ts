import { Logger } from "./logger.js";
import {
  decompressSharePenBytes,
  SharePenDecompressLimitError,
} from "./share-pen-bytes.js";

const logger = new Logger("shared-document-provider");

/**
 * The part of the share manifest (`shareRuntimeManifestSchema` in `@ha/api`)
 * that document readers use. `@ha/api` depends on this package, so the type is
 * declared structurally here; the full manifest is assignable to it.
 */
export type SharedDocumentManifest = {
  version: number;
  rootPath: string;
  etag?: string;
  files: Record<string, { id: string; contentType: string; sha256?: string }>;
};

type SharedDocumentProviderOptions = {
  webHost: string;
  version?: number;
  getAuthToken?: () => string | undefined;
};

type SharedDocumentReadResult = {
  bytes: Uint8Array;
  contentType: string;
};

export class SharedDocumentProvider {
  readonly shareToken: string;

  private manifestPromise: Promise<SharedDocumentManifest>;
  private cachedManifest: SharedDocumentManifest | undefined;
  private manifestEtag: string | undefined;
  private readonly version?: number;
  private readonly webHost: string;
  private readonly getAuthToken: (() => string | undefined) | undefined;

  constructor(shareToken: string, options: SharedDocumentProviderOptions) {
    if (!shareToken) {
      throw new Error("SharedDocumentProvider requires a share token.");
    }

    if (!options.webHost) {
      throw new Error("SharedDocumentProvider requires a webHost.");
    }

    this.shareToken = shareToken;
    this.version = options.version;
    this.webHost = options.webHost;
    this.getAuthToken = options.getAuthToken;
    this.manifestPromise = this.fetchManifest();
  }

  getManifest(): Promise<SharedDocumentManifest> {
    return this.manifestPromise;
  }

  async refreshManifest(): Promise<SharedDocumentManifest> {
    const manifest = await this.fetchManifest();
    this.manifestPromise = Promise.resolve(manifest);
    return manifest;
  }

  async read(filePath: string): Promise<SharedDocumentReadResult> {
    if (filePath.startsWith("/")) {
      filePath = filePath.slice(1);
    }

    const manifest = await this.manifestPromise;
    const file = manifest.files[filePath];

    if (!file) {
      throw new Error(`Shared document file not found: ${filePath}`);
    }

    const downloadUrl = await this.fetchObjectDownloadUrl(file.id);
    // Do not force cache: no-store; GCS images ship Cache-Control for browser reuse.
    const response = await fetch(downloadUrl);

    if (!response.ok) {
      throw new Error(
        `Failed to read shared document file "${filePath}" (${response.status}).`,
      );
    }

    const rawBytes = new Uint8Array(await response.arrayBuffer());
    let bytes: Uint8Array;
    try {
      // Decompress zstd `.pen` / `.lib.pen` so callers can UTF-8 decode as today.
      bytes = decompressSharePenBytes(rawBytes, file.contentType);
    } catch (error) {
      if (error instanceof SharePenDecompressLimitError) {
        logger.warn("read() Share pen decompression limit exceeded", error);
      }
      throw error;
    }
    return {
      bytes,
      contentType: file.contentType,
    };
  }

  private async fetchObjectDownloadUrl(objectId: string): Promise<string> {
    const url = this.buildObjectUrl(objectId);
    url.searchParams.set("format", "url");

    const response = await fetch(url, {
      cache: "no-store",
      credentials: "include",
      headers: this.authHeaders(),
    });

    if (!response.ok) {
      throw new Error(
        `Failed to resolve shared object download URL (${response.status}).`,
      );
    }

    const body = (await response.json()) as { url: string };

    return body.url;
  }

  private async fetchManifest(): Promise<SharedDocumentManifest> {
    const response = await fetch(this.buildManifestUrl(), {
      cache: "no-store",
      credentials: "include",
      headers: this.authHeaders(),
    });

    if (response.status === 204) {
      if (!this.cachedManifest) {
        throw new Error(
          "Shared document manifest returned 204 without a cached body.",
        );
      }
      return this.cachedManifest;
    }

    if (!response.ok) {
      throw new Error(
        `Failed to load shared document manifest (${response.status}).`,
      );
    }

    const manifest = (await response.json()) as SharedDocumentManifest;
    this.cachedManifest = manifest;
    if (manifest.etag) {
      this.manifestEtag = manifest.etag;
    }

    return manifest;
  }

  /** Only for the share API; the signed storage URL must not receive the token. */
  private authHeaders(): HeadersInit | undefined {
    const token = this.getAuthToken?.();
    return token ? { Authorization: `Bearer ${token}` } : undefined;
  }

  private buildManifestUrl(): URL {
    const url = new URL(
      `/s/${encodeURIComponent(this.shareToken)}/manifest`,
      this.webHost,
    );

    if (this.version !== undefined) {
      url.searchParams.set("v", String(this.version));
    } else if (this.manifestEtag) {
      // Conditional poll without CORS ETag / If-None-Match headers.
      url.searchParams.set("etag", this.manifestEtag);
    }

    return url;
  }

  private buildObjectUrl(objectId: string): URL {
    const url = new URL(
      `/s/${encodeURIComponent(this.shareToken)}/objects/${encodeURIComponent(
        objectId,
      )}`,
      this.webHost,
    );

    if (this.version !== undefined) {
      url.searchParams.set("v", String(this.version));
    }

    return url;
  }
}
