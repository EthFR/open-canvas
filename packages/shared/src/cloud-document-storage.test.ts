import { beforeEach, describe, expect, it, vi } from "vitest";
import { DocumentSaveResult } from "./client-types.js";
import { CloudDocumentClient } from "./cloud-document-client.js";
import {
  FakeCloudDocumentServer,
  fakeCompress,
  fakeDecompress,
  text,
  utf8,
} from "./cloud-document-fake-server.test-support.js";
import { CloudDocumentStorage } from "./cloud-document-storage.js";
import type { ILogger } from "./logger.js";

const logger: ILogger = {
  debug: vi.fn(),
  info: vi.fn(),
  warn: vi.fn(),
  error: vi.fn(),
} as unknown as ILogger;

let server: FakeCloudDocumentServer;
let client: CloudDocumentClient;

function storage(onAssetStaged = vi.fn()) {
  return new CloudDocumentStorage(client, {
    emptyContent: "EMPTY",
    logger,
    onAssetStaged,
  });
}

describe("CloudDocumentStorage", () => {
  beforeEach(async () => {
    server = new FakeCloudDocumentServer();
    client = new CloudDocumentClient({
      origin: server.origin,
      shareId: server.shareId,
      getAuthToken: () => "t",
      compressPen: fakeCompress,
      decompressPen: fakeDecompress,
      fetch: server.fetch,
    });
    await client.load();
  });

  it("loads the empty content at version 0", async () => {
    const record = await storage().load();

    expect(record.content).toBe("EMPTY");
    expect(record.filePath).toBe("design.pen");
  });

  it("loads design.pen once it exists", async () => {
    await client.commit('{"x":1}');

    expect((await storage().load()).content).toBe('{"x":1}');
  });

  it("commits on write", async () => {
    const result = await storage().write("https://pen.test/d/x/a.pen", "doc");

    expect(result).toBe(DocumentSaveResult.Saved);
    expect(server.head).toBe(1);
  });

  it.each([401, 403, 404, 410])(
    "maps HTTP %d to NotPermitted",
    async (status) => {
      server.failNext.set("commit", status);

      expect(await storage().write("uri", "doc")).toBe(
        DocumentSaveResult.NotPermitted,
      );
    },
  );

  it("maps other failures to WriteFailed", async () => {
    server.failNext.set("uploads", 500);

    expect(await storage().write("uri", "doc")).toBe(
      DocumentSaveResult.WriteFailed,
    );
  });

  it("stages an asset and reports it", async () => {
    const onAssetStaged = vi.fn();
    const s = storage(onAssetStaged);

    await s.writeAsset("shaders/a.glsl", utf8("void main() {}"));

    expect(onAssetStaged).toHaveBeenCalledTimes(1);
    expect(text(await s.readAsset("shaders/a.glsl"))).toBe("void main() {}");
    expect(await s.hasAsset("shaders/a.glsl")).toBe(true);
    expect(await s.hasAsset("shaders/b.glsl")).toBe(false);
  });
});
