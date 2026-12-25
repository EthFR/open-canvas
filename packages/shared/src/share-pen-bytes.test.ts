import { describe, expect, it } from "vitest";
import {
  decompressSharePenBytes,
  SHARE_PEN_MAX_DECODED_BYTES,
  SHARE_PEN_ZSTD_CONTENT_TYPE,
  SharePenDecompressLimitError,
} from "./share-pen-bytes.js";

const SAMPLE_JSON = JSON.stringify({
  version: "2.6",
  fileToken: "11111111-1111-4111-8111-111111111111",
  children: [],
});

/** node:zlib zstdCompressSync of SAMPLE_JSON */
const SAMPLE_ZSTD_B64 =
  "KLUv/SBSLQIANAN7InZlcnNpb24iOiIyLjYiLCJmaWxlVG9rZTEtLTQxMTEtOCIsImNoaWxkcmVuIjpbXX0GACDATgIoYSnhcMksa+IB";

/** node:zlib zstdCompressSync of 64 KiB of ASCII 'a' */
const COMPRESSIBLE_64K_ZSTD_B64 = "KLUv/WAA/1UAABBhYQEA+38dYAE=";

function fromBase64(b64: string): Uint8Array {
  const binary = atob(b64);
  const bytes = new Uint8Array(binary.length);
  for (let i = 0; i < binary.length; i++) {
    bytes[i] = binary.charCodeAt(i);
  }
  return bytes;
}

describe("share-pen-bytes", () => {
  it("leaves plain JSON bytes unchanged for non-zstd contentType", () => {
    const plain = new TextEncoder().encode(SAMPLE_JSON);
    expect(
      new TextDecoder("utf-8").decode(
        decompressSharePenBytes(plain, "application/octet-stream"),
      ),
    ).toBe(SAMPLE_JSON);
  });

  it("does not treat octet-stream as zstd even when contentType constant differs", () => {
    const plain = new TextEncoder().encode(SAMPLE_JSON);
    expect(SHARE_PEN_ZSTD_CONTENT_TYPE).toBe("application/zstd");
    expect(SHARE_PEN_MAX_DECODED_BYTES).toBe(512 * 1024 * 1024);
    expect(
      new TextDecoder("utf-8").decode(
        decompressSharePenBytes(plain, "application/octet-stream"),
      ),
    ).toBe(SAMPLE_JSON);
  });

  it("round-trips zstd-compressed JSON under the decode cap", () => {
    const decoded = decompressSharePenBytes(
      fromBase64(SAMPLE_ZSTD_B64),
      SHARE_PEN_ZSTD_CONTENT_TYPE,
    );
    expect(new TextDecoder("utf-8").decode(decoded)).toBe(SAMPLE_JSON);
  });

  it("rejects zstd output that exceeds the decode cap", () => {
    const compressed = fromBase64(COMPRESSIBLE_64K_ZSTD_B64);
    expect(compressed.byteLength).toBeLessThan(1024);

    expect(() =>
      decompressSharePenBytes(compressed, SHARE_PEN_ZSTD_CONTENT_TYPE, {
        maxDecodedBytes: 1024,
      }),
    ).toThrow(SharePenDecompressLimitError);
  });
});
