import { describe, expect, it } from "vitest";
import type { FileAttachment } from "./agent";
import {
  type CreateImageAttachment,
  createInlineAttachment,
  isText,
} from "./chat-attachments";

const createImage: CreateImageAttachment = async (name, bytes, mime) => ({
  type: "image",
  name,
  source: {
    type: "base64",
    media_type: "image/png",
    data: `${mime}:${bytes.length}`,
  },
});

function attach(
  bytes: Uint8Array<ArrayBuffer>,
): Promise<FileAttachment | undefined> {
  return createInlineAttachment("file", bytes, createImage);
}

function encode(text: string): Uint8Array<ArrayBuffer> {
  return new TextEncoder().encode(text) as Uint8Array<ArrayBuffer>;
}

describe("createInlineAttachment", () => {
  it("reads the type from the bytes, not the name", async () => {
    expect(await attach(encode("%PDF-1.7\n"))).toEqual({
      type: "pdf",
      name: "file",
      data: "JVBERi0xLjcK",
    });
    expect(
      await attach(
        new Uint8Array([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]),
      ),
    ).toMatchObject({ type: "image", source: { data: "image/png:8" } });
    expect(await attach(encode("<svg></svg>"))).toEqual({
      type: "text",
      name: "file",
      content: "<svg></svg>",
    });
  });

  it("leaves binary files and other image formats to go as a path", async () => {
    expect(await attach(new Uint8Array([0x61, 0x00, 0x62]))).toBeUndefined();
    expect(await attach(new Uint8Array([0x42, 0x4d, 0, 0]))).toBeUndefined();
  });
});

describe("isText", () => {
  it("accepts UTF-8 text and rejects binary", () => {
    expect(isText(encode("héllo\twörld\n"))).toBe(true);
    expect(isText(new Uint8Array())).toBe(true);
    expect(isText(new Uint8Array([0x61, 0x00, 0x62]))).toBe(false);
    expect(isText(new Uint8Array([0xc3, 0x28]))).toBe(false);
    expect(isText(new Uint8Array([0x61, 0xc3]))).toBe(false);
    expect(isText(new Uint8Array([1, 2, 3, 0x61]))).toBe(false);
  });
});
