# Build the Pen desktop app (Windows x64)

You are building Pen 2.0.6 from recovered source. Work from the project root,
the folder that contains frontend/, backend/ and desktop/.

## Requirements

- Windows x64 with about 5 GB of free disk space
- Node.js 24 (built and tested with 24.22.2)
- Pen's official Windows ZIP. It supplies the npm packages and the Claude,
  Codex, Cursor and MCP programs, which are not in this source:
  https://github.com/highagency/pen-desktop-releases/releases/download/v2.0.6/Pen-2.0.6-win-x64.zip
  SHA-256: fab91abadb8b5f9dd78c39e288b8f10c2755b13ab6032b39238b95465884b7b5

## Build (PowerShell)

1. Download the ZIP, compare its hash with the one above, and extract it:

   curl.exe -L -o pen-base.zip https://github.com/highagency/pen-desktop-releases/releases/download/v2.0.6/Pen-2.0.6-win-x64.zip
   (Get-FileHash pen-base.zip).Hash
   Expand-Archive pen-base.zip desktop/base

   desktop/base/resources/app.asar must now exist. To keep the files somewhere
   else, set PEN_BASE to that folder's full path.

2. Install the build tools:

   npm.cmd ci
   cd desktop
   npm.cmd ci
   node node_modules/electron/install.js

3. Build the app, installer and ZIP:

   npm.cmd run dist

Output in desktop/release/:
- Pen-Recovered-2.0.6-win-x64.exe (installer)
- Pen-Recovered-2.0.6-win-x64.zip (portable)

For a quick test build without the installer, run "npm.cmd run stage" and open
"desktop/stage/win-unpacked/Pen Recovered.exe".

## Where to edit

- frontend/src/                      Editor, Home, Chat and toolbar UI
- backend/desktop/main.js            Electron startup, .pen files, pencil:// pages
- backend/desktop/app.js             Windows, tabs, menus and agent setup
- backend/desktop/desktop-mcp-adapter.js  Claude Code, Codex, Gemini, Antigravity,
                                     OpenCode, Kiro and Claude Desktop setup
- backend/desktop/claude.js, codex.js     Paths to the bundled programs
- backend/desktop/assets/icon.ico    App, installer and .pen file icon
- desktop/build.mjs                  Packaging steps
- desktop/package.json               App name, version and installer settings

Never edit desktop/stage/ or frontend/dist/. The build overwrites them.
packages/ is reference source. The app runs the compiled copies from the
official ZIP, so edits in packages/ do not change the app.

## Rules

- Keep Electron at 44.9.3, the version Pen 2.0.6 shipped with.
- Keep the Claude, Codex, Cursor and MCP programs in app.asar.unpacked. Windows
  cannot run them from inside app.asar. desktop/build.mjs handles this.
- Do not use the --preview, --build-preview or --local frontend builds in the
  desktop app. They replace Electron's messaging with browser stand-ins.
- Sign-in is optional. Keep it available for Pen cloud features and Pen-hosted
  AI models, which need an account.
- Keep Pen's automatic updates and crash reports off. An update would replace
  this build.
- To include engine edits, install WABT 1.0.39, run "npm.cmd run build:engine"
  in the project root, then run "node build.mjs --engine" in desktop/.

## Check the result

1. Close every running copy of Pen first. Only one copy can run at a time, and
   this build shares settings with the official app in %APPDATA%\Pen and
   %USERPROFILE%\.pencil.
2. Open the app. It should show the Pen icon and open without requiring sign-in.
3. Open a .pen file with the app. It should load in a new tab.
4. From desktop/stage/win-unpacked/resources/app.asar.unpacked/node_modules, run:
   @anthropic-ai/claude-agent-sdk-win32-x64/claude.exe --version
   @openai/codex-win32-x64/vendor/x86_64-pc-windows-msvc/bin/codex.exe --version
5. Read the newest file in %APPDATA%\Pen\logs. It should contain
   "Successfully set up MCP server for claudeCodeCLI".

Starting the app adds its MCP server to the settings of the agent tools listed
above. The installer is unsigned, so Windows SmartScreen may show a warning.
