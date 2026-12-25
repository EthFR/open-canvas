import { describe, expect, it } from "vitest";
import { cssBackgroundBounds } from "./css-background-sprite.js";
import {
  cropSvgSpriteMarkup,
  svgRootIntrinsicSize,
} from "./svg-sprite-crop.js";

describe("cssBackgroundBounds", () => {
  const intrinsic = { width: 176, height: 811 };

  it("crops an offset tile", () => {
    expect(
      cssBackgroundBounds(
        { width: 176, height: 32 },
        {
          backgroundImage: "url(sprite.svg)",
          backgroundSize: "auto",
          backgroundPosition: "0px -304px",
        },
        intrinsic,
      ),
    ).toEqual({ x: 0, y: 304, width: 176, height: 32 });
  });

  it("does not treat a contained icon positioned with calc() as a sprite", () => {
    expect(
      cssBackgroundBounds(
        { width: 18, height: 19.9 },
        {
          backgroundImage: "url(chevron.svg)",
          backgroundSize: "contain",
          backgroundPosition: "calc(50% + 2px) 50%",
        },
        { width: 14, height: 24 },
      ),
    ).toBeUndefined();
  });

  it("uses the url() layer when a transparent gradient is stacked first", () => {
    expect(
      cssBackgroundBounds(
        { width: 176, height: 32 },
        {
          backgroundImage:
            'linear-gradient(rgba(0, 0, 0, 0), rgba(0, 0, 0, 0)), url("sprite.svg")',
          backgroundSize: "auto, auto",
          backgroundPosition: "0% 0%, 0px -304px",
        },
        intrinsic,
      ),
    ).toEqual({ x: 0, y: 304, width: 176, height: 32 });
  });

  it("recovers a tile when size is stretched to the box but position offsets into the sheet", () => {
    const crop = cssBackgroundBounds(
      { width: 150, height: 25 },
      {
        backgroundImage: "url(sprite.svg)",
        backgroundSize: "100% 100%",
        backgroundPosition: "0px -260px",
      },
      intrinsic,
    );
    expect(crop).toMatchObject({ x: 0 });
    expect(crop!.y).toBeGreaterThan(280);
    expect(crop!.y).toBeLessThan(330);
  });
});

describe("cropSvgSpriteMarkup", () => {
  it("extracts the overlapping nested tile", () => {
    const markup =
      '<svg xmlns="http://www.w3.org/2000/svg" width="176" height="811" viewBox="0 0 176 811">' +
      '<svg width="47" height="47"><circle r="10"/></svg>' +
      '<svg width="176" height="32" y="304" id="target-tile"><rect width="176" height="32"/></svg>' +
      "</svg>";
    expect(svgRootIntrinsicSize(markup)).toEqual({ width: 176, height: 811 });
    const tile = cropSvgSpriteMarkup(markup, {
      x: 0,
      y: 304,
      width: 176,
      height: 32,
    });
    expect(tile).toContain("target-tile");
    expect(tile).not.toContain('height="811"');
  });
});
