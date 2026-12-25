import { mkdirSync, writeFileSync } from "node:fs";
import * as esbuild from "esbuild";

// Page scripts: bundled standalone so executeJavaScript can inject them, then
// imported into the package as text.
const pageScripts = [
  {
    entry: "src/page-api.entry.ts",
    out: "src/gen/page-api.iife.txt",
  },
];

mkdirSync("src/gen", { recursive: true });
for (const { entry, out } of pageScripts) {
  const result = await esbuild.build({
    entryPoints: [entry],
    bundle: true,
    write: false,
    format: "iife",
    platform: "browser",
    target: "es2020",
  });
  writeFileSync(out, result.outputFiles[0].text);
}
