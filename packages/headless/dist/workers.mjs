import { readFileSync } from "node:fs";

// The headless renderer and browser use the same editable worker scripts.
function workerSource(name) {
  const url = new URL(`../../../frontend/src/workers/${name}.worker.js`, import.meta.url);
  return readFileSync(url, "utf8");
}

export const imageStitchWorker = workerSource("image-stitch");
export const imageCodecWorker = workerSource("image-codec");
export const shaderParseWorker = workerSource("shader-parse");
export const shareCompressionWorker = workerSource("share-compression");
