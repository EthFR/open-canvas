import { defineConfig } from "tsdown";

export default defineConfig([
  {
    entry: { index: "src/index.ts" },
    format: "esm",
    platform: "node",
    target: "node20",
    fixedExtension: true,
    dts: { sourcemap: true },
  },
  {
    entry: {
      "preview-process": "src/preview-process.ts",
      "cloud-export-process": "src/cloud-export-process.ts",
    },
    format: "esm",
    platform: "node",
    target: "node20",
    fixedExtension: true,
    clean: false,
    minify: true,
    deps: {
      onlyBundle: false,
      // NOTE(sedivy): These load a wasm file from next to their own module.
      neverBundle: [
        "@highagency/pencil-wasm",
        "@jitl/quickjs-wasmfile-release-asyncify",
        "@jitl/quickjs-wasmfile-release-sync",
      ],
      alwaysBundle: [/.*/],
    },
    alias: {
      // NOTE(sedivy): The default css-tree entry reads its data JSON from
      // disk at runtime. This build has it inlined.
      "css-tree": "css-tree/dist/csstree.esm",
    },
  },
]);
