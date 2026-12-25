import { describe, expect, it } from "vitest";
import { cssColorFilterFragment, parseCssFilterFunctions } from "./css-filter";

describe("CSS filter parsing", () => {
  it("parses nested function arguments", () => {
    expect(
      parseCssFilterFunctions(
        "invert(1) blur(4px) drop-shadow(0 2px 4px #000)",
      ),
    ).toEqual([
      { name: "invert", args: "1", raw: "invert(1)" },
      { name: "blur", args: "4px", raw: "blur(4px)" },
      {
        name: "drop-shadow",
        args: "0 2px 4px #000",
        raw: "drop-shadow(0 2px 4px #000)",
      },
    ]);
  });

  it("separates color filters from supported effects", () => {
    const filter = "invert(1) grayscale(0.5) blur(4px)";
    expect(cssColorFilterFragment(filter)).toBe("invert(1) grayscale(0.5)");
    expect(cssColorFilterFragment("blur(4px)")).toBeUndefined();
  });
});
