# Pen 2.0.6 WebAssembly engine

Open `pencil/decompiled/api/canvas/11615-pencil_canvas_draw_rect_array.dcmp` to read the rectangle entry point. Edit its counterpart under `pencil/wat/api/canvas/` to change the executable. The supplied JavaScript method `Canvas.drawRect` writes the four coordinates to memory and calls this array variant. It forwards to `canvas_sort_rect_and_dispatch_559`. Search for that function in `pencil/functions.csv` to locate its body and callers.

## Rebuild and test

Use Node.js 20.10+ and **native WABT 1.0.39**. Download the release for your OS and add its bin directory to PATH, or set the WAT2WASM environment variable to the absolute path of the wat2wasm executable. The npm version of wat2wasm ran out of bounds assembling the async QuickJS module during recovery. The build scripts use Node's standard library. [WABT releases](https://github.com/WebAssembly/wabt/releases/tag/1.0.39)

From the engine folder run

```sh
npm run build
npm test
```

The build joins each module's WAT fragments using its order.txt, assembles with thread support, restores the DataCount section if needed and validates the result. Output goes to dist/ using the editor's original asset names. The unedited sources reproduce all three files byte for byte with the tested toolchain. npm test checks each full SHA-256 from modules.json, renders a rectangle and checks every pixel, then evaluates 6 * 7 in both QuickJS variants and checks that each returns 42.

After editing, run `npm run build` and `npm run smoke` to check behavior while allowing new hashes. Update the pixel expectations in verify.mjs if you deliberately change rectangle rendering. A failed build may leave an earlier dist/ output in place.

## Run the editor with the rebuilt modules

From the project root one level up, run `npm ci` once. Use `npm run start:engine` to assemble the WAT, build the local editor and launch it with the new modules. Use `npm run build:preview:engine` for a static preview with the rebuilt engine. These commands copy rebuilt binaries into the generated frontend output. Regular `npm start` uses the packaged binaries as a baseline.

## File tree

```text
engine/
  bindings/                Formatted JavaScript wrappers used for the tests
  pencil/                  Renderer, 12,910 defined functions
  quickjs-async/           Asyncify runtime, 1,357 defined functions
  quickjs-sync/            Synchronous runtime, 1,321 defined functions
  modules.json             Asset names, module counts and original hashes
  build.mjs                Native WABT assembly
  verify.mjs               Hash and behavior checks
  package.json             npm commands

Each of the three module folders contains
  wat/module.wat           Types and imports
  wat/api/                 Exported functions grouped by feature
  wat/internal/            Internal functions grouped by numeric range
  wat/exports-and-data.wat Tables, globals, exports and data
  order.txt                Exact fragment order for assembly
  decompiled/              WABT pseudocode, with matching function paths
  exports.csv              Binding name, binary export, ID and source paths
  functions.csv            Paths, line numbers, direct calls and callers
  imports.csv              Imported functions and available host mappings
```

## How to read the recovery

The distribution contained optimized WebAssembly. The original Pencil and Skia C++ files, comments and private symbol names were absent. The .dcmp files are generated pseudocode for reading. The .wat fragments form the editable build input. The indexes and pseudocode describe the original snapshot and stay static when you edit WAT.

The recovery matched JavaScript assignments such as `t._pencil_canvas_draw_rect_array = e.bd` to the WASM export table. It added temporary function names for wasm2wat and wasm-decompile. The binary export strings stay intact. A binding line in exports.csv identifies a wrapper assignment, with the leading underscore omitted from the recovered name. The renderer has 399 such mappings. Blank lines in the binding column indicate inferred runtime names or export placeholders. Multiple exports can point to one shared body. Names beginning with fn_ use the WASM function index. Parameter labels on selected functions and WebGL host labels are inferred from wrapper usage. Direct call lists omit indirect dispatch. Preserve numeric indices, signatures, fragment order and memory layout when editing.

## Finding internal functions

The inference column in functions.csv explains names added in this pass. A via_ prefix identifies a single public Pencil or QuickJS operation that reaches the function through direct calls across internal bodies. The search stops at exports and excludes indirect calls. Other paths through function tables can also reach that code. The numeric suffix preserves the function ID. The initial table slots column maps functions to their indices in the module's element segment. The table can change at runtime.

For example, pencil_canvas_rotate passes the angle and pivot to set_rotation_matrix_5545 and then calls canvas_concat_matrix_469. These names describe behavior inferred from the instructions. Parameter labels describe inputs at entry. Optimized code sometimes reuses a parameter for an unrelated temporary value later in the body.

The async QuickJS indirect_call_ helpers encode their signature in the suffix. The first letter gives the result and subsequent letters give the argument types after the table index. The letters i, j, f, d and v mean i32, i64, f32, f64 and void respectively.

## Original and public source

See `original-source/README.md` for the original QuickJS C, the matching Skia C++, and the function name list.
