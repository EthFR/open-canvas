import { URI } from "./uri.js";

const GOODIES_AUTHORITIES = new Map([
  ["//shaders", { folder: "shader-library/assets", extension: ".glsl" }],
  ["//scripts", { folder: "scripts", extension: ".js" }],
]);

const FILE_NAME_PATTERN = /^[a-z0-9-]+\.[a-z]+$/;

/**
 * The file of a Goodies url, like `pencil://shaders/paper.glsl` or
 * `pencil://scripts/clock.js`, relative to the Goodies folder that ships with
 * the editor (`lib/editor/public/goodies`). A host's `read-file` reads it
 * from there.
 */
export function goodiesFilePath(url: string): string | undefined {
  const uri = URI.from(url);
  const location =
    uri?.scheme === "pencil:" && uri.authority !== undefined
      ? GOODIES_AUTHORITIES.get(uri.authority)
      : undefined;

  if (
    !uri ||
    !location ||
    uri.query !== undefined ||
    uri.fragment !== undefined
  ) {
    return undefined;
  }

  const name = uri.path.substring(1);

  return FILE_NAME_PATTERN.test(name) && name.endsWith(location.extension)
    ? `${location.folder}/${name}`
    : undefined;
}
