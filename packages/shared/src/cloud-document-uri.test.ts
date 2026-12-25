import { describe, expect, it } from "vitest";
import {
  cloudDocumentFileURI,
  cloudDocumentIdentity,
  cloudDocumentIdFromLink,
  cloudDocumentPath,
  cloudDocumentURI,
  isValidCloudDocumentPath,
  parseCloudDocumentURI,
} from "./cloud-document-uri.js";
import { URI, uriWithFilePath } from "./uri.js";

const ORIGIN = "https://pen.dev";
const ID = "2f1c8a4e-7b6d-4c1a-9e3f-5a8b7c6d5e4f";

describe("isValidCloudDocumentPath", () => {
  it.each([
    "design.pen",
    "images/a.png",
    "shaders/deep/glow.glsl",
    "my file.png",
    "changes/x.png",
  ])("accepts %s", (path) => {
    expect(isValidCloudDocumentPath(path)).toBe(true);
  });

  it.each([
    "",
    "/abs.png",
    "trailing/",
    "a//b",
    "./a",
    "a/../b",
    "..",
    "a\\b",
    "a\u0000b",
    "x".repeat(1025),
  ])("rejects %j", (path) => {
    expect(isValidCloudDocumentPath(path)).toBe(false);
  });
});

describe("cloud document URIs", () => {
  const uri = cloudDocumentURI(`${ORIGIN}/`, ID, "Landing page.pen");

  it("round-trips the id and file name", () => {
    expect(uri).toBe(`${ORIGIN}/d/${ID}/Landing%20page.pen`);
    expect(parseCloudDocumentURI(uri, ORIGIN)).toEqual({
      id: ID,
      fileName: "Landing page.pen",
    });
  });

  it("keeps its identity when the document is renamed", () => {
    expect(cloudDocumentIdentity(uri)).toBe(`${ORIGIN}/d/${ID}`);
    expect(
      cloudDocumentIdentity(cloudDocumentURI(ORIGIN, ID, "Renamed.pen")),
    ).toBe(`${ORIGIN}/d/${ID}`);
    expect(cloudDocumentIdentity("file:///Users/me/a.pen")).toBeUndefined();
    expect(cloudDocumentIdentity(`${ORIGIN}/d/abc/a.pen`)).toBeUndefined();
  });

  it.each([
    ["another origin", `https://evil.dev/d/${ID}/a.pen`],
    ["a file URI", "file:///Users/me/a.pen"],
    ["a non-uuid id", `${ORIGIN}/d/abc/a.pen`],
    ["a nested path", `${ORIGIN}/d/${ID}/images/a.pen`],
    ["a non-.pen name", `${ORIGIN}/d/${ID}/a.png`],
    ["a query", `${ORIGIN}/d/${ID}/a.pen?x=1`],
  ])("rejects %s", (_name, value) => {
    expect(parseCloudDocumentURI(value, ORIGIN)).toBeUndefined();
  });

  it("finds paths in the document folder as the engine resolves them", () => {
    const asset = uriWithFilePath("images/my image.png")
      .withBase(URI.from(uri)!)
      .toString();

    expect(cloudDocumentPath(asset, uri)).toBe("images/my image.png");
    expect(cloudDocumentFileURI(uri, "images/my image.png")).toBe(asset);
  });

  it("rejects paths outside the document folder", () => {
    expect(cloudDocumentPath(`${ORIGIN}/d/${ID}`, uri)).toBeUndefined();
    expect(cloudDocumentPath(`${ORIGIN}/d/other/x.png`, uri)).toBeUndefined();
    expect(
      cloudDocumentPath(`https://cdn.dev/d/${ID}/x.png`, uri),
    ).toBeUndefined();
    expect(cloudDocumentPath("file:///tmp/x.png", uri)).toBeUndefined();
  });
});

describe("cloudDocumentIdFromLink", () => {
  it.each([
    `${ORIGIN}/d/${ID}/Landing%20page.pen`,
    `https://app.pen.dev/d/${ID}`,
    `https://app.pen.dev/d/${ID}/`,
    `  https://app.pen.dev/d/${ID.toUpperCase()}?x=1#y `,
  ])("reads the id from %s", (link) => {
    expect(cloudDocumentIdFromLink(link)).toBe(ID);
  });

  it.each([
    `file:///d/${ID}/a.pen`,
    `https://app.pen.dev/d/not-an-id`,
    `https://app.pen.dev/x/${ID}`,
    `https://app.pen.dev/d/${ID}/a/b.pen`,
    `/d/${ID}`,
  ])("rejects %s", (link) => {
    expect(cloudDocumentIdFromLink(link)).toBeUndefined();
  });
});
