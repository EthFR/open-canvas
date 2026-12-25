# Pen editor — contributor guide

## Start here

Use Node.js 20.10 or newer. Run `npm ci` and `npm start` in the project root. The local Node server serves the built frontend and a single editable document on the same port. Restart after changing the frontend or server. Set `PORT` before starting to change the default port of 5173.

## File tree

```text
pen-editor/
├── AGENTS.md                        Contributor guide and detailed tree
├── README.md                        Setup and build commands
├── package.json                     Root npm scripts
├── package-lock.json                Locked build and server dependencies
├── packages.csv                    Package paths, versions and source counts
├── archive-files.csv               File-by-file recovery status and destinations
├── modules/                        Third-party package snapshots by npm path
├── engine/                         Rebuildable WebAssembly project
│   ├── README.md                   Assembly and source navigation
│   ├── pencil/                     Renderer WAT, pseudocode and indexes
│   ├── quickjs-async/              Async JavaScript runtime
│   ├── quickjs-sync/               Synchronous JavaScript runtime
│   ├── bindings/                   JavaScript wrappers for tests
│   ├── build.mjs                   Assemble WAT with native WABT
│   └── verify.mjs                  Hash, pixel and QuickJS checks
├── wasm/                           Generated C, headers and inspection reports
├── frontend/
│   ├── build.mjs                    esbuild modes and asset copying
│   ├── preview/
│   │   ├── navigation.js            Home, editor and chat URL state
│   │   ├── host.js                  Browser initialization and IPC handlers
│   │   ├── local-document.js        Load, serialize and save over HTTP
│   │   └── demo.pen                 Original sample document
│   ├── public/                      HTML, WebAssembly, lazy chunks and media
│   └── src/
│       ├── main.js                  Renderer entry point
│       ├── runtime.js               Ordered shared exports
│       ├── jsx-runtime.js           Adapter for the bundled React runtime
│       ├── app/                     Routing, editor layout and canvas mounting
│       ├── canvas/                  Scene graph, tools, selection and rendering
│       ├── chat/                    Composer, model picker and messages
│       ├── core/                    Editor lifecycle and IPC commands
│       ├── dashboard/               Home, recent files and chats
│       ├── workers/                 Editable browser and headless worker scripts
│       ├── documents/               Import, export and serialization
│       ├── layers/                  Pages and layer tree
│       ├── layout/                  Title bar, tools and menus
│       ├── properties/              Inspector panels
│       └── styles/                  Editor CSS and mobile layout
├── backend/
│   ├── server.mjs                   New browser backend and document storage
│   ├── data/demo.pen                Created on first save, excluded from the ZIP
│   └── desktop/                     Recovered Electron main process
│       ├── main.js                  Electron entry point
│       ├── app.js                   Desktop app and IPC wiring
│       ├── file-io.js               Desktop file operations
│       ├── chat-database.js         Local conversation storage
│       └── agent-config-manager.js  Desktop agent configuration
└── packages/                        Libraries recovered from the distribution
    ├── agent/src/                   Claude, Codex, Cursor and Pi adapters
    ├── api/src/                     HTTP client and endpoint definitions
    ├── ipc/src/                     Device communication
    ├── schema/src/                  Document types and validation
    └── shared/src/                  Document, IPC and agent contracts
```

## Modify the rendering engine

Read engine/README.md and use engine/pencil/exports.csv to find a public function. Edit WAT fragments and run npm run start:engine. Pseudocode, indexes and generated C document the original build. Use npm run test:engine after an unedited build or npm --prefix engine run smoke after deliberate changes.

## Build the Windows desktop app

Follow `desktop/AGENTS.md`. `desktop/build.mjs` packages `frontend/` and `backend/desktop/` into an Electron installer and ZIP.

The original QuickJS C and the closest public Skia C++ are in `engine/original-source/`. Read its README before searching for a renderer function.

## Follow an edit

1. Start at `frontend/src/app/App.jsx`. The browser host initializes before React mounts. `EditorPage.jsx`, `Editor.jsx` and `mount.jsx` assemble the workspace and canvas.
2. Change the tool rail in `frontend/src/layout/Toolbar.jsx`, canvas actions in `frontend/src/canvas/actions.jsx`, and inspector controls in `frontend/src/properties/`. The chat composer lives in `frontend/src/chat/ChatInput.jsx` and its layout lives in `Spotlight.jsx`.
3. The local Save button in `frontend/src/layout/Titlebar.jsx` sends `desktop-save-file` through the browser host. The `save-document` handler in `frontend/src/core/editor.jsx` waits for pending assets. The local bridge requests `serialize`, then writes the returned JSON to the server.
4. For desktop behavior start in `backend/desktop/`. The browser build uses the recovered renderer and local bridge. The desktop modules and original library sources are reference code for this build. Changes there require integrating those modules into the active runtime.

## Browser pages

- The top bar opens Home at `#/home`, demo.pen at `#/editor` and Chat at `#/chat`. The root opens the editor. The browser keeps one EditorPage mounted to preserve the canvas during navigation. See `frontend/preview/navigation.js` and `frontend/src/app/Editor.jsx`.
- The browser adapts the recovered `layout/DesktopTabBar.jsx` inside `layout/Titlebar.jsx`. Home renders `dashboard/Dashboard.jsx` with a local file and an empty chat history. The file times reflect the current preview session. Chat uses the editor's fullscreen `chat/ChatPanel.jsx`. Generation and persistent conversations need a provider and chat backend.
- The desktop host has separate HomePage and TabBarPage entry points. A full Electron build also needs native tools and the original workspace configuration.

## Source inventory

- Use `packages.csv` to find all 418 top-level dependencies in the ASAR. Counts cover shipped paths under each dependency, including its nested dependencies. The 12 @ha libraries live under `packages/`. The other 406 snapshots live under `modules/`. npm installs the browser project's dependencies separately into the root node_modules directory.
- `archive-files.csv` maps every ASAR entry to a project path or an omission reason. The renderer bundle maps to the entry point for the 242 JSX modules. The desktop distribution is the source of record for the reconstruction. The alternate generated React split in the download covers the same renderer.
- The archive provides 204 TypeScript files in @ha packages, including type declarations. The JavaScript regions for fonts and MCP were split into individual .mjs modules in their src directories. Locale tables were extracted under packages/i18n/src/compiled. Packaged dist files remain reference builds. The headless renderer reads the four shared worker scripts from frontend/src/workers. The browser bundles them as text.
- No usable embedded source maps were found. Formatted JavaScript retains some generated identifiers and compiler output. Type declarations describe interfaces. The generated C under wasm/ represents the three bundled editor WebAssembly binaries. The browser loads the .wasm files in frontend/public. Some third-party modules ship only binaries, metadata or declarations.
- Of 20,485 ASAR entries, 88 referenced external files were unavailable, including native programs, libraries, notices and desktop skills. Eight build cache files and eight certificate fixture files were excluded. For external dependencies, 144 npm files matched ASAR hashes before formatting and six package manifests use registry metadata. An incomplete historical JavaScript draft in node-domexception/.history is preserved as .js.txt.
- The local backend and browser adapter are additions. The recovered Electron modules, third-party snapshots and generated C are for inspection and porting. Rebuild the active renderer through the root npm scripts.

## Local API

- `GET /api/document` returns the saved JSON and an ETag. Before the first save it reads the sample.
- `PUT /api/document` accepts JSON with a string `version` and an array of `children`. Send `Content-Type: application/json` and the last ETag as `If-Match`. Success returns 204 with the new ETag. The server writes a temporary file and renames it into place.
- A competing write returns 409 and a stale revision returns 412. Preserve unsaved changes before reloading. Oversized requests return 413. The limit is 32 MiB.

## Build and check changes

- Keep browser-only behavior behind `__PEN_PREVIEW__` and local server integration behind `__PEN_LOCAL__`. Run `npm run build`, `npm run build:preview` and `npm run build:local` to check all three modes.
- Edit source under `frontend/src/` and `frontend/preview/`. The build regenerates `frontend/dist/` and `frontend/dist-local/`. Keep the shared export order and the short lazy-chunk aliases in `main.js` intact when renaming bindings.
- With `npm start`, change a shape, save and reload. Check the toolbar, Pages, zoom and chat composer at desktop and phone widths. The separate `npm run preview` command runs a temporary guest demo.
- The desktop distribution supplied compiled Electron JavaScript, 204 TypeScript files and binary WebAssembly. Some renderer names are inferred. Pen's remote backend was absent. The local server handles document storage only. AI generation needs a connected model provider.

## Detailed file tree

<details>
<summary>Expand the source folders and files. Asset and generated library folders are summarized by file count.</summary>

```text
pen-editor/
├── backend/
│   ├── desktop/
│   │   ├── assets/
│   │   │   ├── font/
│   │   │   │   └── pencil.woff
│   │   │   ├── icon.icon/
│   │   │   │   ├── Assets/
│   │   │   │   │   └── Image 3.png
│   │   │   │   └── icon.json
│   │   │   ├── 1024x1024.png
│   │   │   ├── 512x512.png
│   │   │   ├── computer-use-permissions.html
│   │   │   ├── icon.icns
│   │   │   ├── icon.ico
│   │   │   └── icon.png
│   │   ├── browser-import/
│   │   │   ├── browser-import-tests.js
│   │   │   ├── browser-view-capture.js
│   │   │   ├── browser-window-open.js
│   │   │   ├── device-user-agent.js
│   │   │   ├── remote-asset.js
│   │   │   └── setup.js
│   │   ├── data/
│   │   │   ├── halo.lib.pen
│   │   │   ├── lunaris.lib.pen
│   │   │   ├── nitro.lib.pen
│   │   │   ├── pencil-demo.pen
│   │   │   ├── pencil-halo.pen
│   │   │   ├── pencil-heroui.pen
│   │   │   ├── pencil-lunaris.pen
│   │   │   ├── pencil-nitro.pen
│   │   │   ├── pencil-shadcn.pen
│   │   │   ├── pencil-welcome.pen
│   │   │   └── shadcn.lib.pen
│   │   ├── goodies/
│   │   │   ├── scripts/
│   │   │   │   ├── candlestick.js
│   │   │   │   ├── chart.js
│   │   │   │   ├── circle-text.js
│   │   │   │   ├── circular-visualizer.js
│   │   │   │   ├── clock.js
│   │   │   │   ├── contours.js
│   │   │   │   ├── digital-spectrum.js
│   │   │   │   ├── digital-time.js
│   │   │   │   ├── dot-field.js
│   │   │   │   ├── flow-field.js
│   │   │   │   ├── gauge.js
│   │   │   │   ├── lines.js
│   │   │   │   └── radar.js
│   │   │   └── shader-library/
│   │   │       └── assets/
│   │   │           ├── ascii-echo.glsl
│   │   │           ├── auro-bevel-content-effect.glsl
│   │   │           ├── auro-bevel.glsl
│   │   │           ├── auro-flow-distributed-pools.glsl
│   │   │           ├── auro-flow-iridescent-folds.glsl
│   │   │           ├── auro-flow.glsl
│   │   │           ├── aurora.glsl
│   │   │           ├── brush-impasto.glsl
│   │   │           ├── brushed-metal.glsl
│   │   │           ├── chromatic-chrome.glsl
│   │   │           ├── chrome-pro.glsl
│   │   │           ├── chrome-studio.glsl
│   │   │           ├── chrome-v10.glsl
│   │   │           ├── chrome-v11.glsl
│   │   │           ├── chrome.glsl
│   │   │           ├── cobalt-glow.glsl
│   │   │           ├── code-data-diff.glsl
│   │   │           ├── code-data.glsl
│   │   │           ├── code-frontend-css.glsl
│   │   │           ├── code-frontend-html.glsl
│   │   │           ├── code-frontend.glsl
│   │   │           ├── code-terminal-build-log.glsl
│   │   │           ├── code-terminal.glsl
│   │   │           ├── color-field.glsl
│   │   │           ├── crt.glsl
│   │   │           ├── digital-echo-content-effect.glsl
│   │   │           ├── digital-echo.glsl
│   │   │           ├── dither.glsl
│   │   │           ├── duotone.glsl
│   │   │           ├── earth.glsl
│   │   │           ├── electric-aurora.glsl
│   │   │           ├── error-glitch.glsl
│   │   │           ├── export-deband-overlay.glsl
│   │   │           ├── extruded-metal.glsl
│   │   │           ├── film-leak-image.glsl
│   │   │           ├── film-leak.glsl
│   │   │           ├── fine-grid.glsl
│   │   │           ├── fluted-glass-optical.glsl
│   │   │           ├── fluted-glass.glsl
│   │   │           ├── frost.glsl
│   │   │           ├── gasfire.glsl
│   │   │           ├── geo-pattern.glsl
│   │   │           ├── glass-lens.glsl
│   │   │           ├── glass-marbles-32-spheres.glsl
│   │   │           ├── glass-marbles-separated.glsl
│   │   │           ├── glass-marbles.glsl
│   │   │           ├── glyph-echo.glsl
│   │   │           ├── glyph-lattice.glsl
│   │   │           ├── gold-cloth.glsl
│   │   │           ├── grain.glsl
│   │   │           ├── grunge-concrete.glsl
│   │   │           ├── gummy.glsl
│   │   │           ├── halftone.glsl
│   │   │           ├── heated-shapes.glsl
│   │   │           ├── inflated-plastic.glsl
│   │   │           ├── jelly-3d-study.glsl
│   │   │           ├── jelly.glsl
│   │   │           ├── landscape-chrome-dense-bloom.glsl
│   │   │           ├── landscape-chrome-soft-bloom.glsl
│   │   │           ├── landscape-chrome.glsl
│   │   │           ├── lava-stone.glsl
│   │   │           ├── linen.glsl
│   │   │           ├── liquid-chrome-core-glow.glsl
│   │   │           ├── liquid-chrome.glsl
│   │   │           ├── liquid-glass-2.glsl
│   │   │           ├── liquid-glass-notifications.glsl
│   │   │           ├── liquid-glass-vibrant-content.glsl
│   │   │           ├── liquid-glass.glsl
│   │   │           ├── liquid-holo.glsl
│   │   │           ├── liquid-metal-rim.glsl
│   │   │           ├── liquid-ramp.glsl
│   │   │           ├── marble-sphere-multicolor.glsl
│   │   │           ├── marble-sphere.glsl
│   │   │           ├── mercury-shape.glsl
│   │   │           ├── noise-strings.glsl
│   │   │           ├── oval-stagger-original.glsl
│   │   │           ├── oval-stagger.glsl
│   │   │           ├── paper.glsl
│   │   │           ├── pencil-sketch.glsl
│   │   │           ├── plaster.glsl
│   │   │           ├── plastic-buttons-capsule-gloss.glsl
│   │   │           ├── plastic-buttons.glsl
│   │   │           ├── print-dots.glsl
│   │   │           ├── puffy-chrome-text.glsl
│   │   │           ├── puffy-chrome.glsl
│   │   │           ├── rainbow-chrome.glsl
│   │   │           ├── ribbed-glass.glsl
│   │   │           ├── rim-glass.glsl
│   │   │           ├── ripple.glsl
│   │   │           ├── rounded-glass-original.glsl
│   │   │           ├── rounded-glass-spectral.glsl
│   │   │           ├── rounded-glass.glsl
│   │   │           ├── rounded-metal.glsl
│   │   │           ├── ruby-gold.glsl
│   │   │           ├── scanlines.glsl
│   │   │           ├── shock-wave.glsl
│   │   │           ├── silk.glsl
│   │   │           ├── silver-bevel-icon.glsl
│   │   │           ├── silver-spark-rounded.glsl
│   │   │           ├── silver-spark.glsl
│   │   │           ├── smoke-original.glsl
│   │   │           ├── smoke.glsl
│   │   │           ├── smoosh.glsl
│   │   │           ├── soft-cap-glass.glsl
│   │   │           ├── soft-shape-chromatic-edges.glsl
│   │   │           ├── soft-shape-original.glsl
│   │   │           ├── soft-shape.glsl
│   │   │           ├── spectral-glass-bright-edge.glsl
│   │   │           ├── spectral-glass.glsl
│   │   │           ├── speed-streaks.glsl
│   │   │           ├── streak-leak.glsl
│   │   │           ├── submerged-type.glsl
│   │   │           ├── thermal.glsl
│   │   │           ├── title-gold.glsl
│   │   │           ├── tube.glsl
│   │   │           ├── water-drop.glsl
│   │   │           ├── wireframe-draw.glsl
│   │   │           └── wireframe-measure.glsl
│   │   ├── agent-config-manager.js
│   │   ├── agent-documents.js
│   │   ├── app-window.js
│   │   ├── app.js
│   │   ├── browser-adblock-worker.js
│   │   ├── browser-adblock.js
│   │   ├── browser-autofill.js
│   │   ├── browser-cdp.js
│   │   ├── browser-element-drag.js
│   │   ├── browser-node-capture.js
│   │   ├── browser-node-ipc.js
│   │   ├── browser-node-preload.js
│   │   ├── browser-page-states.js
│   │   ├── browser-popups.js
│   │   ├── browser-previews.js
│   │   ├── chat-database.js
│   │   ├── chat-rename.js
│   │   ├── chat-store-protocol.js
│   │   ├── chat-store-worker.js
│   │   ├── chat-store.js
│   │   ├── chat-workspace-index.js
│   │   ├── claude.js
│   │   ├── cloud-copies.js
│   │   ├── cloud-document-save-as.js
│   │   ├── cloud-documents.js
│   │   ├── cloud-export-process.js
│   │   ├── cloud-export.js
│   │   ├── cloud-recents.js
│   │   ├── codex.js
│   │   ├── computer-use-preload.js
│   │   ├── computer-use.js
│   │   ├── config.js
│   │   ├── constants.js
│   │   ├── dashboard-documents.js
│   │   ├── dashboard.js
│   │   ├── desktop-app-host.js
│   │   ├── desktop-cloud-document.js
│   │   ├── desktop-mcp-adapter.js
│   │   ├── desktop-resource-device.js
│   │   ├── desktop-tabs.js
│   │   ├── dev-app-name.js
│   │   ├── dev-web-import-preload.js
│   │   ├── dev-web-import.js
│   │   ├── dialog-messages.js
│   │   ├── file-dialog.js
│   │   ├── file-io.js
│   │   ├── file-reference.js
│   │   ├── file-storage.js
│   │   ├── git-refs.js
│   │   ├── ide.js
│   │   ├── ipc-electron.js
│   │   ├── load-document.js
│   │   ├── logger.js
│   │   ├── main.js
│   │   ├── managed-documents.js
│   │   ├── manifest.json
│   │   ├── menu.js
│   │   ├── new-document.js
│   │   ├── pencil-cleanup.js
│   │   ├── png-display-p3.js
│   │   ├── png-encode-worker.js
│   │   ├── preload.js
│   │   ├── preview-process.js
│   │   ├── preview-queue.js
│   │   ├── previews.js
│   │   ├── quit-state.js
│   │   ├── recent-files.js
│   │   ├── rename.js
│   │   ├── save-document-as.js
│   │   ├── save-to-cloud.js
│   │   ├── skills-manager.js
│   │   ├── temp-files.js
│   │   ├── text-stream.js
│   │   ├── transfer-buffers.js
│   │   ├── updater.js
│   │   ├── user-skills.js
│   │   ├── utils.js
│   │   ├── workspace-files-worker.mjs
│   │   ├── workspace-files.js
│   │   └── workspace-folders.js
│   └── server.mjs
├── frontend/
│   ├── preview/
│   │   ├── demo.pen
│   │   ├── host.js
│   │   ├── local-document.js
│   │   └── navigation.js
│   ├── public/  (703 files)
│   ├── src/
│   │   ├── account/
│   │   │   ├── AccountMenu.jsx
│   │   │   ├── ActivationDialog.jsx
│   │   │   ├── BillingAnnouncement.jsx
│   │   │   ├── manager.jsx
│   │   │   └── UpgradeDialog.jsx
│   │   ├── app/
│   │   │   ├── analytics.jsx
│   │   │   ├── App.jsx
│   │   │   ├── AppShell.jsx
│   │   │   ├── config.jsx
│   │   │   ├── CrashBoundary.jsx
│   │   │   ├── Editor.jsx
│   │   │   ├── EditorPage.jsx
│   │   │   ├── HomePage.jsx
│   │   │   ├── ipc.jsx
│   │   │   ├── locale.jsx
│   │   │   ├── LocaleProvider.jsx
│   │   │   ├── mount.jsx
│   │   │   ├── session.jsx
│   │   │   ├── TabBarPage.jsx
│   │   │   ├── WebPreview.jsx
│   │   │   └── workspace.jsx
│   │   ├── browser/
│   │   │   ├── BrowserPanel.jsx
│   │   │   ├── manager.jsx
│   │   │   ├── Presentation.jsx
│   │   │   ├── rendering.jsx
│   │   │   └── StyleStrip.jsx
│   │   ├── canvas/
│   │   │   ├── actions.jsx
│   │   │   ├── assets.jsx
│   │   │   ├── cursors.jsx
│   │   │   ├── effects.jsx
│   │   │   ├── fills.jsx
│   │   │   ├── fonts.jsx
│   │   │   ├── images.jsx
│   │   │   ├── nodes.jsx
│   │   │   ├── renderer.jsx
│   │   │   ├── scene-graph.jsx
│   │   │   ├── scene-manager.jsx
│   │   │   ├── scene-node.jsx
│   │   │   ├── scripts.jsx
│   │   │   ├── selection.jsx
│   │   │   ├── shaders.jsx
│   │   │   ├── skia.jsx
│   │   │   ├── TextEditor.jsx
│   │   │   ├── tools.jsx
│   │   │   ├── transforms.jsx
│   │   │   ├── variables.jsx
│   │   │   └── ZoomControls.jsx
│   │   ├── chat/
│   │   │   ├── AgentEntry.jsx
│   │   │   ├── Attachments.jsx
│   │   │   ├── ChatInput.jsx
│   │   │   ├── ChatPanel.jsx
│   │   │   ├── ContextUsage.jsx
│   │   │   ├── Conversation.jsx
│   │   │   ├── ExamplePrompts.jsx
│   │   │   ├── fileReferences.jsx
│   │   │   ├── GitRefPicker.jsx
│   │   │   ├── History.jsx
│   │   │   ├── Markdown.jsx
│   │   │   ├── MessageAttachments.jsx
│   │   │   ├── Messages.jsx
│   │   │   ├── ModelSelector.jsx
│   │   │   ├── PromptButton.jsx
│   │   │   ├── PromptChips.jsx
│   │   │   ├── PromptQueue.jsx
│   │   │   ├── Spotlight.jsx
│   │   │   ├── ToolMessage.jsx
│   │   │   ├── Tools.jsx
│   │   │   └── Usage.jsx
│   │   ├── comments/
│   │   │   ├── Attachments.jsx
│   │   │   ├── CommentsPanel.jsx
│   │   │   ├── store.jsx
│   │   │   ├── Thread.jsx
│   │   │   └── threads.jsx
│   │   ├── core/
│   │   │   ├── billing.jsx
│   │   │   ├── browser.jsx
│   │   │   ├── commands.jsx
│   │   │   ├── documents.jsx
│   │   │   ├── editor.jsx
│   │   │   ├── geometry.jsx
│   │   │   ├── graphics.jsx
│   │   │   ├── i18n.jsx
│   │   │   ├── managers.jsx
│   │   │   └── utilities.jsx
│   │   ├── dashboard/
│   │   │   ├── Dashboard.jsx
│   │   │   ├── documents.jsx
│   │   │   ├── Learn.jsx
│   │   │   └── RecentChats.jsx
│   │   ├── data/
│   │   │   ├── font-family-names.json
│   │   │   ├── fonts.jsx
│   │   │   ├── html-entities.json
│   │   │   ├── icon-sets.jsx
│   │   │   ├── public-suffixes.txt
│   │   │   ├── shader-examples.json
│   │   │   ├── shaders.jsx
│   │   │   ├── styles.jsx
│   │   │   ├── themes.jsx
│   │   │   └── zstd-encoded.txt
│   │   ├── documents/
│   │   │   ├── CloudCopies.jsx
│   │   │   ├── CloudCopyDialog.jsx
│   │   │   ├── CloudEditLock.jsx
│   │   │   ├── ExtractSnapshot.jsx
│   │   │   ├── FigmaImport.jsx
│   │   │   ├── files.jsx
│   │   │   ├── import.jsx
│   │   │   ├── importer.jsx
│   │   │   ├── Libraries.jsx
│   │   │   ├── RenameDialog.jsx
│   │   │   ├── serialization.jsx
│   │   │   ├── Slides.jsx
│   │   │   ├── SnapshotExport.jsx
│   │   │   ├── styles.jsx
│   │   │   └── svg.jsx
│   │   ├── goodies/
│   │   │   ├── gallery.jsx
│   │   │   └── insert.jsx
│   │   ├── icons/
│   │   │   ├── lucide.jsx
│   │   │   ├── NodeIcons.jsx
│   │   │   ├── PenIcon.jsx
│   │   │   └── providers.jsx
│   │   ├── integrations/
│   │   │   ├── api.jsx
│   │   │   ├── hosted-mcp.jsx
│   │   │   ├── HostedMcp.jsx
│   │   │   └── web-mcp.jsx
│   │   ├── layers/
│   │   │   ├── FindPanel.jsx
│   │   │   ├── LayerTree.jsx
│   │   │   └── PagesPanel.jsx
│   │   ├── layout/
│   │   │   ├── AppMenu.jsx
│   │   │   ├── CommandPalette.jsx
│   │   │   ├── DesktopTabBar.jsx
│   │   │   ├── Shortcuts.jsx
│   │   │   ├── Sidebar.jsx
│   │   │   ├── Titlebar.jsx
│   │   │   ├── Toolbar.jsx
│   │   │   └── WorkspaceMenu.jsx
│   │   ├── locales/  (7 files)
│   │   ├── markdown/
│   │   │   ├── CodeBlock.jsx
│   │   │   ├── Media.jsx
│   │   │   ├── Mermaid.jsx
│   │   │   ├── Streamdown.jsx
│   │   │   └── Table.jsx
│   │   ├── onboarding/
│   │   │   ├── Agents.jsx
│   │   │   ├── state.jsx
│   │   │   └── Wizard.jsx
│   │   ├── properties/
│   │   │   ├── Alignment.jsx
│   │   │   ├── Appearance.jsx
│   │   │   ├── Browser.jsx
│   │   │   ├── ColorPicker.jsx
│   │   │   ├── Components.jsx
│   │   │   ├── Controls.jsx
│   │   │   ├── Effects.jsx
│   │   │   ├── Export.jsx
│   │   │   ├── FillEditor.jsx
│   │   │   ├── Fills.jsx
│   │   │   ├── Fonts.jsx
│   │   │   ├── Generation.jsx
│   │   │   ├── Header.jsx
│   │   │   ├── Icon.jsx
│   │   │   ├── Inspector.jsx
│   │   │   ├── Layout.jsx
│   │   │   ├── MeshGradient.jsx
│   │   │   ├── Metadata.jsx
│   │   │   ├── Note.jsx
│   │   │   ├── Position.jsx
│   │   │   ├── Script.jsx
│   │   │   ├── Shader.jsx
│   │   │   ├── ShaderEditor.jsx
│   │   │   ├── Slots.jsx
│   │   │   ├── Stroke.jsx
│   │   │   ├── Swatches.jsx
│   │   │   ├── Theme.jsx
│   │   │   ├── Typography.jsx
│   │   │   ├── VariableConflict.jsx
│   │   │   ├── VariablePicker.jsx
│   │   │   ├── VariablesPanel.jsx
│   │   │   ├── Variants.jsx
│   │   │   └── Vector.jsx
│   │   ├── runtime/
│   │   │   ├── bootstrap.jsx
│   │   │   ├── share-compression.jsx
│   │   │   └── workers.jsx
│   │   ├── settings/
│   │   │   ├── Account.jsx
│   │   │   ├── Agents.jsx
│   │   │   ├── Chat.jsx
│   │   │   ├── Fields.jsx
│   │   │   ├── General.jsx
│   │   │   ├── Integrations.jsx
│   │   │   ├── Providers.jsx
│   │   │   ├── SettingsDialog.jsx
│   │   │   └── Usage.jsx
│   │   ├── sharing/
│   │   │   ├── access.jsx
│   │   │   ├── AccessEditor.jsx
│   │   │   ├── CloudDocument.jsx
│   │   │   ├── Dependencies.jsx
│   │   │   ├── LiveSync.jsx
│   │   │   ├── ShareButton.jsx
│   │   │   ├── ShareDialog.jsx
│   │   │   ├── ShareLink.jsx
│   │   │   ├── SharePanel.jsx
│   │   │   └── WebHost.jsx
│   │   ├── styles/
│   │   │   ├── editor.css
│   │   │   └── toasts.css
│   │   ├── ui/
│   │   │   ├── Accordion.jsx
│   │   │   ├── Avatar.jsx
│   │   │   ├── BasePopover.jsx
│   │   │   ├── Card.jsx
│   │   │   ├── Checkbox.jsx
│   │   │   ├── ContextMenu.jsx
│   │   │   ├── Dialog.jsx
│   │   │   ├── dropdown.jsx
│   │   │   ├── Hints.jsx
│   │   │   ├── Input.jsx
│   │   │   ├── modal-state.jsx
│   │   │   ├── Popover.jsx
│   │   │   ├── RadioGroup.jsx
│   │   │   ├── ScrollArea.jsx
│   │   │   ├── Select.jsx
│   │   │   ├── Tabs.jsx
│   │   │   ├── toasts.jsx
│   │   │   └── tooltips.jsx
│   │   ├── vendor/  (26 files)
│   │   ├── workers/
│   │   │   ├── image-codec.worker.js
│   │   │   ├── image-stitch.worker.js
│   │   │   ├── shader-parse.worker.js
│   │   │   └── share-compression.worker.js
│   │   ├── jsx-runtime.js
│   │   ├── main.js
│   │   └── runtime.js
│   └── build.mjs
├── modules/  (19106 files)
├── packages/
│   ├── agent/
│   │   ├── dist/  (2 files)
│   │   ├── src/
│   │   │   ├── claude/
│   │   │   │   ├── index.ts
│   │   │   │   └── session-store.ts
│   │   │   ├── codex/
│   │   │   │   └── index.ts
│   │   │   ├── cursor/
│   │   │   │   └── index.ts
│   │   │   ├── pi/
│   │   │   │   ├── custom-providers.ts
│   │   │   │   ├── index.ts
│   │   │   │   ├── mcp-config.ts
│   │   │   │   ├── pencil-provider.ts
│   │   │   │   └── session-events.ts
│   │   │   ├── auth-store.ts
│   │   │   ├── create-agent.ts
│   │   │   ├── index.ts
│   │   │   ├── session-file.ts
│   │   │   ├── types.ts
│   │   │   └── util.ts
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   └── tsdown.config.mts
│   ├── api/
│   │   ├── dist/  (2 files)
│   │   ├── src/
│   │   │   ├── annotations.ts
│   │   │   ├── client.ts
│   │   │   ├── cloud-docs.ts
│   │   │   ├── device-auth.ts
│   │   │   ├── gcp-download-signer.ts
│   │   │   ├── gcp-media-provider.ts
│   │   │   ├── gcp-share-exporter.ts
│   │   │   ├── gcp-website-importer.ts
│   │   │   ├── index.ts
│   │   │   ├── mcp-connect-token.ts
│   │   │   ├── organization.ts
│   │   │   ├── share-comments-client.ts
│   │   │   ├── share.ts
│   │   │   ├── storage-providers.ts
│   │   │   ├── tutorials.ts
│   │   │   ├── upgrade-options.ts
│   │   │   ├── usage-summary.ts
│   │   │   ├── user-notifications.ts
│   │   │   └── workspace.ts
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   └── tsdown.config.mts
│   ├── browser-inject/
│   │   ├── dist/  (3 files)
│   │   ├── scripts/
│   │   │   └── build-page-api.mjs
│   │   ├── src/
│   │   │   ├── gen/
│   │   │   │   └── page-api.iife.txt
│   │   │   ├── component-name-source.ts
│   │   │   ├── dom-agent-export.test.ts
│   │   │   ├── dom-agent-export.ts
│   │   │   ├── dom-agent-overlay.test.ts
│   │   │   ├── dom-agent-overlay.ts
│   │   │   ├── dom-crawl.test.ts
│   │   │   ├── dom-crawl.ts
│   │   │   ├── dom-picker.test.ts
│   │   │   ├── dom-picker.ts
│   │   │   ├── dom-style-keys.ts
│   │   │   ├── embed-thumbnails.ts
│   │   │   ├── index.ts
│   │   │   ├── inline-svg-images.test.ts
│   │   │   ├── inline-svg-images.ts
│   │   │   ├── mask-vectors.test.ts
│   │   │   ├── mask-vectors.ts
│   │   │   ├── page-api-source.ts
│   │   │   ├── page-api.entry.ts
│   │   │   ├── page-api.ts
│   │   │   ├── page-capture.test.ts
│   │   │   ├── page-capture.ts
│   │   │   ├── page-pre-scroll.test.ts
│   │   │   ├── page-pre-scroll.ts
│   │   │   ├── page-utils.ts
│   │   │   ├── remote-assets.test.ts
│   │   │   ├── remote-assets.ts
│   │   │   ├── snapshot-nodes.ts
│   │   │   ├── spacing-label.ts
│   │   │   ├── sprite-extraction.test.ts
│   │   │   ├── sprite-extraction.ts
│   │   │   ├── svg-detector.ts
│   │   │   ├── svg-use-expansion.test.ts
│   │   │   └── svg-use-expansion.ts
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   ├── tsdown.config.mts
│   │   └── vitest.config.ts
│   ├── device-auth/
│   │   ├── dist/  (4 files)
│   │   ├── src/
│   │   │   ├── device-code.ts
│   │   │   └── index.ts
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   └── tsdown.config.mts
│   ├── electron-browser-import/
│   │   ├── dist/  (2 files)
│   │   ├── src/
│   │   │   ├── index.ts
│   │   │   ├── native-picker-overlay.ts
│   │   │   ├── pen-capturer.test.ts
│   │   │   ├── pen-capturer.ts
│   │   │   ├── spacing-labels.ts
│   │   │   ├── web-contents-capture.ts
│   │   │   └── web-contents.ts
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   ├── tsdown.config.mts
│   │   └── vitest.config.ts
│   ├── fonts/
│   │   ├── dist/  (2 files)
│   │   ├── src/
│   │   │   ├── gen/
│   │   │   │   ├── font-fallback-index.mjs
│   │   │   │   ├── font-families.mjs
│   │   │   │   └── font-index.mjs
│   │   │   └── index.mjs
│   │   └── package.json
│   ├── headless/
│   │   ├── dist/  (13 files)
│   │   ├── src/
│   │   │   ├── cloud-export-process.ts
│   │   │   ├── cloud-export-request.ts
│   │   │   ├── headless-resource-device.ts
│   │   │   ├── index.ts
│   │   │   ├── loopback-ipc.ts
│   │   │   ├── preview-process.ts
│   │   │   └── preview-request.ts
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   └── tsdown.config.mts
│   ├── i18n/
│   │   ├── dist/  (2 files)
│   │   ├── lang/
│   │   │   ├── cs.json
│   │   │   ├── es.json
│   │   │   ├── fr.json
│   │   │   ├── id.json
│   │   │   ├── ja.json
│   │   │   ├── pt-BR.json
│   │   │   └── zh-CN.json
│   │   ├── scripts/
│   │   │   ├── compile.mts
│   │   │   ├── extract.mts
│   │   │   └── messages.mts
│   │   ├── src/
│   │   │   ├── compiled/
│   │   │   │   ├── cs.json
│   │   │   │   ├── es.json
│   │   │   │   ├── fr.json
│   │   │   │   ├── id.json
│   │   │   │   ├── ja.json
│   │   │   │   ├── pt-BR.json
│   │   │   │   └── zh-CN.json
│   │   │   ├── index.test.ts
│   │   │   ├── index.ts
│   │   │   ├── messages.test.ts
│   │   │   └── relative-time.ts
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   └── tsdown.config.mts
│   ├── ipc/
│   │   ├── dist/  (2 files)
│   │   ├── src/
│   │   │   ├── browser-previews.ts
│   │   │   ├── index.ts
│   │   │   └── ipc-device-manager.ts
│   │   ├── package.json
│   │   ├── tsconfig.json
│   │   └── tsdown.config.mts
│   ├── mcp/
│   │   ├── dist/  (5 files)
│   │   ├── src/
│   │   │   ├── index.mjs
│   │   │   ├── installer.mjs
│   │   │   ├── mcp-socket-server.mjs
│   │   │   ├── mcp-transport.mjs
│   │   │   ├── schemas.mjs
│   │   │   └── util.mjs
│   │   └── package.json
│   ├── schema/
│   │   ├── dist/  (4 files)
│   │   ├── src/
│   │   │   ├── generate.ts
│   │   │   ├── index.ts
│   │   │   ├── node-keys.generated.ts
│   │   │   ├── schema-to-keys.ts
│   │   │   ├── schema-to-ts.ts
│   │   │   ├── schema-to-validator.ts
│   │   │   ├── test-validator.ts
│   │   │   ├── types.generated.ts
│   │   │   └── validator.generated.ts
│   │   ├── biome.json
│   │   ├── package.json
│   │   ├── pen.schema.json
│   │   ├── tsconfig.json
│   │   └── tsdown.config.mts
│   └── shared/
│       ├── dist/  (43 files)
│       ├── src/
│       │   ├── browser-import/
│       │   │   ├── browser-view.ts
│       │   │   ├── clipboard.test.ts
│       │   │   ├── clipboard.ts
│       │   │   ├── colors.ts
│       │   │   ├── css-background-sprite.test.ts
│       │   │   ├── css-background-sprite.ts
│       │   │   ├── css-filter.test.ts
│       │   │   ├── css-filter.ts
│       │   │   ├── css-url.test.ts
│       │   │   ├── css-url.ts
│       │   │   ├── data-uri.test.ts
│       │   │   ├── data-uri.ts
│       │   │   ├── dom-snapshot.ts
│       │   │   ├── handoff.ts
│       │   │   ├── index.ts
│       │   │   ├── remote-assets.ts
│       │   │   └── svg-sprite-crop.ts
│       │   ├── multiplayer/
│       │   │   ├── api.ts
│       │   │   ├── apiMessages.ts
│       │   │   ├── appProtocolMessages.ts
│       │   │   ├── clientProtocolMessages.ts
│       │   │   ├── enhancedEvents.ts
│       │   │   ├── errors.ts
│       │   │   ├── protocol.ts
│       │   │   ├── README.md
│       │   │   ├── SignalEndpoint.ts
│       │   │   └── types.ts
│       │   ├── agent-cursor.test.ts
│       │   ├── agent-cursor.ts
│       │   ├── agent-flash.test.ts
│       │   ├── agent-flash.ts
│       │   ├── agent.ts
│       │   ├── app-state.ts
│       │   ├── base64.ts
│       │   ├── browser-previews.ts
│       │   ├── bundled-documents.ts
│       │   ├── chat-attachments.test.ts
│       │   ├── chat-attachments.ts
│       │   ├── chat-sessions.ts
│       │   ├── client-types.ts
│       │   ├── cloud-copy.ts
│       │   ├── cloud-document-client.test.ts
│       │   ├── cloud-document-client.ts
│       │   ├── cloud-document-edit-lock.test.ts
│       │   ├── cloud-document-edit-lock.ts
│       │   ├── cloud-document-fake-server.test-support.ts
│       │   ├── cloud-document-storage.test.ts
│       │   ├── cloud-document-storage.ts
│       │   ├── cloud-document-types.ts
│       │   ├── cloud-document-uri.test.ts
│       │   ├── cloud-document-uri.ts
│       │   ├── cloud-document-watcher.test.ts
│       │   ├── cloud-document-watcher.ts
│       │   ├── consts.ts
│       │   ├── cookie-consent.ts
│       │   ├── country.ts
│       │   ├── dashboard.ts
│       │   ├── desktop-tabs.ts
│       │   ├── document-link.ts
│       │   ├── document-tools.ts
│       │   ├── document.ts
│       │   ├── effort.ts
│       │   ├── email.ts
│       │   ├── evangelist.ts
│       │   ├── file-path-key.ts
│       │   ├── file-reference.ts
│       │   ├── file-type.ts
│       │   ├── format-relative-time.ts
│       │   ├── goodies.test.ts
│       │   ├── goodies.ts
│       │   ├── host-settings.test.ts
│       │   ├── host-settings.ts
│       │   ├── hosted-mcp-protocol.ts
│       │   ├── http-error-diagnostics.ts
│       │   ├── image-generator-provider.ts
│       │   ├── image-transform-provider.ts
│       │   ├── index.ts
│       │   ├── inference.test.ts
│       │   ├── inference.ts
│       │   ├── ipc-host.ts
│       │   ├── ipc-types.ts
│       │   ├── logger.ts
│       │   ├── math.ts
│       │   ├── mcp-types.ts
│       │   ├── open-document.ts
│       │   ├── resource-device.ts
│       │   ├── share-live-update.test.ts
│       │   ├── share-live-update.ts
│       │   ├── share-pen-bytes.test.ts
│       │   ├── share-pen-bytes.ts
│       │   ├── shared-document-provider-zstd.test.ts
│       │   ├── shared-document-provider.test.ts
│       │   ├── shared-document-provider.ts
│       │   ├── sse.ts
│       │   ├── subq.ts
│       │   ├── svg-generator-provider.ts
│       │   ├── task-queue.ts
│       │   ├── unique-id.ts
│       │   ├── uri-segment.ts
│       │   ├── uri.test.ts
│       │   ├── uri.ts
│       │   ├── usage.ts
│       │   ├── workspace-types.ts
│       │   └── workspace.ts
│       ├── package.json
│       ├── tsconfig.json
│       └── tsdown.config.mts
├── wasm/
│   ├── emscripten-module-B1g2L2eS-info.txt
│   ├── emscripten-module-B1g2L2eS.c
│   ├── emscripten-module-B1g2L2eS.h
│   ├── emscripten-module-uFzwHH0Y-info.txt
│   ├── emscripten-module-uFzwHH0Y.c
│   ├── emscripten-module-uFzwHH0Y.h
│   ├── pencil.c
│   ├── pencil.h
│   └── wasm-info.txt
├── .gitignore
├── AGENTS.md
├── archive-files.csv
├── package-lock.json
├── package.json
├── packages.csv
└── README.md
```

</details>
