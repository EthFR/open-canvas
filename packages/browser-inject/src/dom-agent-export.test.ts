import { describe, expect, it } from "vitest";
import { pageApiCall, pageApiQuery } from "./page-api-source";

describe("page API call builders", () => {
  it("builds an evaluatable guarded export call", () => {
    const source = pageApiQuery("exportDom", "styled-tree");
    expect(source).toBe(
      'window.__pencil ? window.__pencil.exportDom("styled-tree") : null',
    );
    expect(() => new Function(`return ${source}`)).not.toThrow();
  });

  it("serializes arguments as JSON", () => {
    expect(pageApiCall("preScrollPage", 65536)).toBe(
      "window.__pencil.preScrollPage(65536)",
    );
    expect(pageApiCall("closeImage", { id: 3 })).toBe(
      'window.__pencil.closeImage({"id":3})',
    );
  });
});
