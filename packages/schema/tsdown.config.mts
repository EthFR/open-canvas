import { defineConfig } from "tsdown";

export default defineConfig({
  entry: { index: "src/index.ts", validator: "src/validator.generated.ts" },
  format: "esm",
  platform: "neutral",
  target: "es2020",
  fixedExtension: true,
  dts: { sourcemap: true },
  exports: {
    customExports(exports) {
      exports["./pen.schema.json"] = "./pen.schema.json";
      return exports;
    },
  },
});
