import { describe, expect, it, vi } from "vitest";
import { openImage } from "./page-capture.js";

class FakeImage {
  complete = false;
  naturalWidth = 0;
  naturalHeight = 0;
  #listeners = new Map<string, () => void>();
  set src(_value: string) {}
  addEventListener(type: string, listener: () => void) {
    this.#listeners.set(type, listener);
  }
  decode(): Promise<void> {
    return new Promise(() => {});
  }
  emit(type: "load" | "error", width = 0, height = 0) {
    this.naturalWidth = width;
    this.naturalHeight = height;
    this.#listeners.get(type)?.();
  }
}

function stubImageEnvironment(image: FakeImage) {
  vi.stubGlobal(
    "Blob",
    class {
      constructor(
        public parts: unknown[],
        public options: unknown,
      ) {}
    },
  );
  vi.stubGlobal("URL", {
    createObjectURL: () => "blob:stub",
    revokeObjectURL: () => {},
  });
  vi.stubGlobal("Image", function Image() {
    return image;
  });
}

describe("openImage", () => {
  it("resolves from the load event so a never-rendered document cannot hang it", async () => {
    const image = new FakeImage();
    stubImageEnvironment(image);
    const opened = openImage({ bytes: "", mime: "image/jpeg" });
    image.emit("load", 96, 96);
    await expect(opened).resolves.toEqual({
      id: expect.any(Number),
      width: 96,
      height: 96,
    });
    vi.unstubAllGlobals();
  });

  it("reports an error instead of hanging when the image fails to load", async () => {
    const image = new FakeImage();
    stubImageEnvironment(image);
    const opened = openImage({ bytes: "", mime: "image/jpeg" });
    image.emit("error");
    await expect(opened).resolves.toEqual({
      error: "Error: The image failed to load.",
    });
    vi.unstubAllGlobals();
  });
});
