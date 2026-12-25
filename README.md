# Pen editor 2.0.6

This project combines the recovered React editor, the packaged Electron modules, shared TypeScript and a new local Node.js server. See [AGENTS.md](AGENTS.md) for the file tree and development guide.

## Run locally

Use Node.js 20.10 or newer with npm and a browser with WebGL 2. From the project root run

```sh
npm ci
npm start
```

Open the address printed in the terminal. The server listens on 127.0.0.1 and defaults to port 5173. Set the PORT environment variable to change the port.

Click **Save** in the title bar to write the current design to `backend/data/demo.pen`. Reloading opens the last saved version. The server supports one self-contained document up to 32 MiB. To restore the example, stop the server, move your saved file somewhere safe, then restart. The bundled example stays in `frontend/preview/demo.pen`.

The local editor opens without a Pen account. The composer displays the bundled models. AI generation requires a provider integration. Pen's hosted account and cloud services were absent from the desktop archive.

## Navigation and source

Use the desktop tabs to switch between Home, demo.pen and Chat. The address fragments `#/home`, `#/editor` and `#/chat` also work on reload. Save your canvas edits before reloading.

See [the package inventory](packages.csv) for dependencies, [the archive index](archive-files.csv) for individual recovery results and [the contributor guide](AGENTS.md) for editable entry points. The modules folder contains reference package snapshots. Generated C and headers for the editor's WebAssembly modules are in the wasm folder.

## Edit and run the engine

The [engine guide](engine/README.md) covers the Pencil renderer and both QuickJS modules. Read the pseudocode, edit the WAT, and install native [WABT 1.0.39](https://github.com/WebAssembly/wabt/releases/tag/1.0.39) with wat2wasm on PATH. After npm ci, run `npm run start:engine` from this folder to build and launch the editor with your changes. For a static preview use `npm run build:preview:engine`. Run `npm run test:engine` to compare an unmodified rebuild with the shipped binaries and exercise the three modules.

## Other builds

| Command | Result |
| --- | --- |
| `npm run build:local` | Compile the editor for the local server into `frontend/dist-local` |
| `npm run preview` | Serve a temporary browser demo with edits held in memory |
| `npm run build:preview` | Build the standalone guest demo in `frontend/dist` for static HTTP hosting |
| `npm run build` | Build the renderer for a host that supplies initialization and IPC |

The Electron code and packaged libraries are available for inspection and editing. A full desktop rebuild requires the original workspace tooling and native dependencies. Some variable names and module boundaries were inferred during recovery. The rendering engine includes compiled WebAssembly.
