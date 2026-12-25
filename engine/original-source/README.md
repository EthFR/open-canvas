# Public source behind the engine

| Module | Source here | Status |
| --- | --- | --- |
| quickjs-sync, quickjs-async | quickjs-emscripten/ (0.32.0, QuickJS 2025-09-13) | Original C. Built with Emscripten 5.0.1, both modules match Pen's files byte for byte. |
| pencil | skia/ (commit 168ddb88c5) plus the third-party files it compiles | Closest public Skia revision found. Names 8,434 of 12,910 functions. |

Pencil's own C++ wrapper (a private project called pencil-wasm) was not found
in public. The pencil_* exports and any private changes to Skia remain
available only as WAT and pseudocode in ../pencil/.

## Finding a function

Search ../pencil/public-source-names.csv for a C++ name or function ID. The
same names appear as "Public source" comments in ../pencil/wat and
../pencil/decompiled. The match column means:

- exact: same instructions, ignoring addresses, call targets and local numbers (6,336)
- close: at least 90% similar (958)
- likely: 50 to 90% similar, or builds disagreed on the name (1,140)

An exact match can still be one of several identical functions. Large
functions often contain code from others that the compiler merged into them.

## How the Skia revision was found

The renderer stores source file and line numbers for its error checks. 172 of
185 extracted references fit the revisions from 2026-11-24 to 2026-11-30.
Emscripten 4.0.7 with -O3 -msimd128 gave the most matches of the settings tried.

## Rebuild QuickJS

Use Linux or Docker image emscripten/emsdk:5.0.1. In quickjs-emscripten/ run
"corepack yarn install", then "make" in each packages/variant-* folder. If
scripts/generate.ts fails to start through npx, run it with
node_modules/.bin/tsx.

## Editing the renderer

Edit ../pencil/wat and rebuild with the scripts in ../. skia/ is reference
source and does not build a drop-in renderer, because the private wrapper is
missing. tools/ holds the scripts used for the comparison. Their paths are
specific to the original workspace.
