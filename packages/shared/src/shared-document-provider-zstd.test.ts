import { afterEach, describe, expect, it, vi } from "vitest";
import { SHARE_PEN_ZSTD_CONTENT_TYPE } from "./share-pen-bytes.js";
import {
  type SharedDocumentManifest,
  SharedDocumentProvider,
} from "./shared-document-provider.js";

const ROOT_ID = "11111111-1111-4111-8111-111111111111";
const SAMPLE_JSON = JSON.stringify({
  version: "2.6",
  fileToken: ROOT_ID,
  children: [],
});

/** node:zlib zstdCompressSync of SAMPLE_JSON */
const SAMPLE_ZSTD_B64 =
  "KLUv/SBSLQIANAN7InZlcnNpb24iOiIyLjYiLCJmaWxlVG9rZTEtLTQxMTEtOCIsImNoaWxkcmVuIjpbXX0GACDATgIoYSnhcMksa+IB";

function manifest(
  overrides: Partial<SharedDocumentManifest> = {},
): SharedDocumentManifest {
  return {
    version: 1,
    rootPath: "design.pen",
    files: {
      "design.pen": {
        id: ROOT_ID,
        contentType: SHARE_PEN_ZSTD_CONTENT_TYPE,
        sha256: "abc",
      },
    },
    ...overrides,
  };
}

describe("SharedDocumentProvider zstd root", () => {
  afterEach(() => {
    vi.unstubAllGlobals();
    vi.restoreAllMocks();
  });

  it("returns decompressed scene JSON for application/zstd objects", async () => {
    const compressed = Uint8Array.from(atob(SAMPLE_ZSTD_B64), (char) =>
      char.charCodeAt(0),
    );
    const fetchMock = vi.fn(async (input: RequestInfo | URL) => {
      const url = String(input);
      if (url.includes("/manifest")) {
        return new Response(JSON.stringify(manifest()), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        });
      }
      if (url.includes("/objects/") && url.includes("format=url")) {
        return new Response(
          JSON.stringify({ url: "http://cdn.test/object.bin" }),
          {
            status: 200,
            headers: { "Content-Type": "application/json" },
          },
        );
      }
      if (url === "http://cdn.test/object.bin") {
        return new Response(new Uint8Array(compressed), { status: 200 });
      }
      throw new Error(`Unexpected fetch: ${url}`);
    });
    vi.stubGlobal("fetch", fetchMock);

    const provider = new SharedDocumentProvider("share-token", {
      webHost: "http://localhost:3001",
    });
    const result = await provider.read("design.pen");

    expect(result.contentType).toBe(SHARE_PEN_ZSTD_CONTENT_TYPE);
    expect(new TextDecoder("utf-8").decode(result.bytes)).toBe(SAMPLE_JSON);
    expect(JSON.parse(new TextDecoder("utf-8").decode(result.bytes))).toEqual(
      JSON.parse(SAMPLE_JSON),
    );
  });
});
