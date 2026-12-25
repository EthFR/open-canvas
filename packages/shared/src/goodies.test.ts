import { describe, expect, it } from "vitest";
import { goodiesFilePath } from "./goodies.js";

describe("Goodies urls", () => {
  it.each([
    ["pencil://shaders/paper.glsl", "shader-library/assets/paper.glsl"],
    ["pencil://scripts/dot-field.js", "scripts/dot-field.js"],
  ])("finds the file of %s", (url, path) => {
    expect(goodiesFilePath(url)).toBe(path);
  });

  it.each([
    "pencil://shaders/paper.js",
    "pencil://scripts/clock.glsl",
    "pencil://shaders/deep/paper.glsl",
    "pencil://shaders/../SKILL.md",
    "pencil://shaders/x/../paper.glsl",
    "pencil://shaders/.hidden.glsl",
    "pencil://shaders/pap%65r.glsl",
    "pencil://shaders/paper.glsl?v=2",
    "pencil://shaders/paper.glsl#main",
    "pencil://shaders/",
    "pencil://shaders",
    "shaders/paper.glsl",
    "pencil:object",
    "pencil:background",
    "pencil://deferred-generation/v1/ai?prompt=a",
    "pencil://shaders:80/paper.glsl",
    "pencil://Shaders/paper.glsl",
    "PENCIL://shaders/paper.glsl",
    "pencil://user@shaders/paper.glsl",
    "pencil:shaders/paper.glsl",
    "https://shaders/paper.glsl",
    "file:///work/shaders/paper.glsl",
    "",
  ])("finds no file for %s", (url) => {
    expect(goodiesFilePath(url)).toBeUndefined();
  });
});
