import { afterEach, describe, expect, it, vi } from "vitest";
import {
  type SharedDocumentManifest,
  SharedDocumentProvider,
} from "./shared-document-provider.js";

const ROOT_ID = "11111111-1111-4111-8111-111111111111";

function manifest(
  overrides: Partial<SharedDocumentManifest> = {},
): SharedDocumentManifest {
  return {
    version: 1,
    rootPath: "design.pen",
    files: {
      "design.pen": {
        id: ROOT_ID,
        contentType: "application/json",
        sha256: "abc",
      },
    },
    ...overrides,
  };
}

describe("SharedDocumentProvider manifest ETag", () => {
  afterEach(() => {
    vi.unstubAllGlobals();
    vi.restoreAllMocks();
  });

  it("sends ?etag= and returns the cached body on 204", async () => {
    const first = manifest({ etag: "etag-1" });
    const fetchMock = vi
      .fn()
      .mockResolvedValueOnce(
        new Response(JSON.stringify(first), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        }),
      )
      .mockResolvedValueOnce(new Response(null, { status: 204 }));

    vi.stubGlobal("fetch", fetchMock);

    const provider = new SharedDocumentProvider("share-token", {
      webHost: "http://localhost:3001",
    });

    await expect(provider.getManifest()).resolves.toEqual(first);

    const refreshed = await provider.refreshManifest();
    expect(refreshed).toEqual(first);
    expect(fetchMock).toHaveBeenCalledTimes(2);

    const secondUrl = String(fetchMock.mock.calls[1]![0]);
    expect(secondUrl).toContain("etag=etag-1");
    expect(fetchMock.mock.calls[0]![1]).toMatchObject({
      credentials: "include",
    });
    expect(fetchMock.mock.calls[1]![1]).toMatchObject({
      credentials: "include",
    });
  });

  it("does not send ?etag= for pinned version polls", async () => {
    const first = manifest({ etag: "etag-1" });
    const fetchMock = vi.fn().mockImplementation(() =>
      Promise.resolve(
        new Response(JSON.stringify(first), {
          status: 200,
          headers: { "Content-Type": "application/json" },
        }),
      ),
    );

    vi.stubGlobal("fetch", fetchMock);

    const provider = new SharedDocumentProvider("share-token", {
      webHost: "http://localhost:3001",
      version: 2,
    });

    await provider.getManifest();
    await provider.refreshManifest();

    for (const call of fetchMock.mock.calls) {
      expect(String(call[0])).not.toContain("etag=");
    }
  });
});

describe("SharedDocumentProvider auth", () => {
  afterEach(() => {
    vi.unstubAllGlobals();
    vi.restoreAllMocks();
  });

  function jsonResponse(body: unknown): Response {
    return new Response(JSON.stringify(body), {
      status: 200,
      headers: { "Content-Type": "application/json" },
    });
  }

  it("sends the bearer token to the share API but not to the signed storage URL", async () => {
    const fetchMock = vi
      .fn()
      .mockResolvedValueOnce(jsonResponse(manifest()))
      .mockResolvedValueOnce(jsonResponse({ url: "https://storage.test/file" }))
      .mockResolvedValueOnce(new Response("{}", { status: 200 }));
    vi.stubGlobal("fetch", fetchMock);

    const provider = new SharedDocumentProvider("share-token", {
      webHost: "http://localhost:3001",
      getAuthToken: () => "session-token",
    });
    await provider.read("design.pen");

    const [manifestCall, objectCall, storageCall] = fetchMock.mock.calls;
    expect(manifestCall![1]).toMatchObject({
      headers: { Authorization: "Bearer session-token" },
    });
    expect(objectCall![1]).toMatchObject({
      headers: { Authorization: "Bearer session-token" },
    });
    expect(storageCall).toHaveLength(1);
  });

  it("reads the token on every request so a later sign-in is picked up", async () => {
    const fetchMock = vi
      .fn()
      .mockImplementation(() => Promise.resolve(jsonResponse(manifest())));
    vi.stubGlobal("fetch", fetchMock);
    let token: string | undefined;

    const provider = new SharedDocumentProvider("share-token", {
      webHost: "http://localhost:3001",
      getAuthToken: () => token,
    });
    await provider.getManifest();
    token = "session-token";
    await provider.refreshManifest();

    expect(fetchMock.mock.calls[0]![1].headers).toBeUndefined();
    expect(fetchMock.mock.calls[1]![1].headers).toEqual({
      Authorization: "Bearer session-token",
    });
  });
});

describe("SharedDocumentProvider options", () => {
  it("requires a share token and a web host", () => {
    expect(
      () =>
        new SharedDocumentProvider("", { webHost: "http://localhost:3001" }),
    ).toThrow("share token");
    expect(
      () => new SharedDocumentProvider("share-token", { webHost: "" }),
    ).toThrow("webHost");
  });
});
