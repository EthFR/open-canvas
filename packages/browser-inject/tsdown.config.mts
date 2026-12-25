import { defineConfig } from "tsdown";

export default defineConfig({
  entry: { index: "src/index.ts" },
  loader: { ".txt": "text" },
  format: "esm",
  platform: "node",
  target: "node18",
  fixedExtension: true,
  dts: { sourcemap: true },
  exports: true,
});
