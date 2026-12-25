import { describe, expect, it } from "vitest";
import { DOM_PICKER_CONFIG } from "./dom-picker";
import {
  PAGE_API_SOURCE,
  pageApiNotify,
  pageApiQuery,
} from "./page-api-source";

describe("page API picker", () => {
  it("bundles the typed picker and its configuration", () => {
    expect(PAGE_API_SOURCE).toContain("DomPicker = class");
    expect(PAGE_API_SOURCE).toContain(DOM_PICKER_CONFIG.measureColor);
    expect(() => new Function(PAGE_API_SOURCE)).not.toThrow();
  });

  it("voids the reset call so executeJavaScript never clones the picker", () => {
    expect(pageApiNotify("resetPicker")).toBe(
      "window.__pencil && void window.__pencil.resetPicker()",
    );
  });

  it("waits on picker events through the page API", () => {
    expect(PAGE_API_SOURCE).toContain("waitForPickerEvent");
    expect(pageApiQuery("waitForPickerEvent")).toBe(
      "window.__pencil ? window.__pencil.waitForPickerEvent() : null",
    );
  });

  it("exposes selectBySelector for the browser tool's query target", () => {
    expect(PAGE_API_SOURCE).toContain("selectBySelector");
    expect(PAGE_API_SOURCE).toContain("document.querySelector");
  });

  it("exposes hoverBySelector for host-driven hover", () => {
    expect(PAGE_API_SOURCE).toContain("hoverBySelector");
  });

  it("includes computed-style summarization for the selection strip", () => {
    expect(PAGE_API_SOURCE).toContain("getComputedStyle");
    expect(PAGE_API_SOURCE).toContain("backgroundColor");
    expect(PAGE_API_SOURCE).toContain("summarizeStyles");
    expect(PAGE_API_SOURCE).toContain("backgroundImage");
    expect(PAGE_API_SOURCE).toContain("flexGrow");
    expect(PAGE_API_SOURCE).toContain("flexBasis");
    expect(PAGE_API_SOURCE).toContain('getAttribute("class")');
  });

  it("leaves color conversion to the host", () => {
    expect(PAGE_API_SOURCE).not.toContain("toHexColor");
    expect(PAGE_API_SOURCE).not.toContain("hexifyColorsInValue");
  });

  it("marks picked elements with a queryable pick id", () => {
    expect(PAGE_API_SOURCE).toContain("data-pencil-pick-id");
    expect(PAGE_API_SOURCE).toContain("ensurePickSelector");
  });

  it("reports component names along the breadcrumb path", () => {
    expect(PAGE_API_SOURCE).toContain("componentName: name");
  });
});
