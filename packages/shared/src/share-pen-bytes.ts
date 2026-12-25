import * as fzstd from "fzstd";
import { Logger } from "./logger.js";

const logger = new Logger("share-pen-bytes");

/** MIME type written to share manifests for zstd-compressed `.pen` objects. */
export const SHARE_PEN_ZSTD_CONTENT_TYPE = "application/zstd";

/**
 * Max decompressed size for a share `.pen` object.
 * Stops compression-bomb OOM attacks in viewers/exporters.
 */
export const SHARE_PEN_MAX_DECODED_BYTES = 512 * 1024 * 1024;

export class SharePenDecompressLimitError extends Error {
  readonly maxDecodedBytes: number;

  constructor(maxDecodedBytes: number) {
    super(`Share .pen zstd output exceeds the ${maxDecodedBytes} byte limit`);
    this.name = "SharePenDecompressLimitError";
    this.maxDecodedBytes = maxDecodedBytes;
  }
}

function concatUint8(parts: Uint8Array[]): Uint8Array {
  let total = 0;
  for (const part of parts) {
    total += part.byteLength;
  }
  const out = new Uint8Array(total);
  let offset = 0;
  for (const part of parts) {
    out.set(part, offset);
    offset += part.byteLength;
  }
  return out;
}

function decompressZstdCapped(
  bytes: Uint8Array,
  maxDecodedBytes: number,
): Uint8Array {
  const parts: Uint8Array[] = [];
  let total = 0;

  const stream = new fzstd.Decompress((chunk) => {
    total += chunk.byteLength;
    if (total > maxDecodedBytes) {
      const error = new SharePenDecompressLimitError(maxDecodedBytes);
      logger.warn(`decompressZstdCapped() ${error.message}`, {
        maxDecodedBytes,
        compressedByteLength: bytes.byteLength,
        decodedByteLength: total,
      });
      throw error;
    }
    // fzstd may reuse the chunk buffer; copy before the next push.
    const copy = new Uint8Array(chunk.byteLength);
    copy.set(chunk);
    parts.push(copy);
  });

  stream.push(bytes, true);
  return concatUint8(parts);
}

/**
 * Decompress share `.pen` bytes when the manifest contentType is zstd;
 * otherwise return the input unchanged (legacy UTF-8 JSON objects).
 * Zstd output is capped at {@link SHARE_PEN_MAX_DECODED_BYTES} (override via
 * `maxDecodedBytes` for tests).
 */
export function decompressSharePenBytes(
  bytes: Uint8Array,
  contentType: string,
  options?: { maxDecodedBytes?: number },
): Uint8Array {
  if (contentType === SHARE_PEN_ZSTD_CONTENT_TYPE) {
    return decompressZstdCapped(
      bytes,
      options?.maxDecodedBytes ?? SHARE_PEN_MAX_DECODED_BYTES,
    );
  }
  return bytes;
}
