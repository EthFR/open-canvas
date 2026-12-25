import { defineConfig } from "tsdown";

export default defineConfig({
  entry: { index: "src/index.ts" },
  format: "esm",
  platform: "neutral",
  target: "es2020",
  fixedExtension: true,
  dts: { sourcemap: true },
  exports: true,
});
