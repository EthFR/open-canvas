import { execFileSync } from "node:child_process";
import { cp, mkdir, readdir, readFile, rename, rm, writeFile } from "node:fs/promises";
import { existsSync } from "node:fs";
import { dirname, join, relative, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import * as asar from "@electron/asar";
import rcedit from "rcedit";

// Builds the Electron app from this source tree only. It assembles the desktop
// main process (backend/desktop), the desktop renderer (frontend/dist), the
// @ha packages (packages/) and the npm snapshots (modules/) into one app folder,
// then packs that folder with the local Electron runtime. No official ZIP is
// used. Agent CLI programs (claude.exe, codex.exe, rg.exe) are not in modules/,
// so AI agents need those programs installed separately.
const here = dirname(fileURLToPath(import.meta.url));
const root = resolve(here, "..");
const stage = join(here, "stage");
const app = join(stage, "app");
const packaged = join(stage, "win-unpacked");
const resources = join(packaged, "resources");
const electronDist = join(here, "node_modules", "electron", "dist");
const icon = join(root, "backend/desktop/assets/icon.ico");
const run = (...args) => execFileSync(process.execPath, args, { cwd: here, stdio: "inherit" });

if (!existsSync(join(electronDist, "electron.exe"))) {
  throw new Error("Electron is missing. Run \"npm ci\" and \"node node_modules/electron/install.js\" in desktop/ first.");
}

const { productName, version } = JSON.parse(await readFile(join(here, "package.json"), "utf8"));

// 1. Renderer for the desktop host (the plain build, not --local or --preview).
run(join(root, "frontend/build.mjs"));

// 2. Assemble the app folder.
await rm(stage, { recursive: true, force: true });
await mkdir(join(app, "out"), { recursive: true });
await mkdir(join(app, "node_modules", "@ha"), { recursive: true });
for (const entry of await readdir(join(root, "modules"))) {
  await cp(join(root, "modules", entry), join(app, "node_modules", entry), { recursive: true });
}
for (const entry of await readdir(join(root, "packages"))) {
  await cp(join(root, "packages", entry), join(app, "node_modules", "@ha", entry), { recursive: true });
}
await cp(join(root, "backend/desktop"), join(app, "out"), {
  recursive: true,
  filter: (source) => !source.endsWith("manifest.json"),
});
await cp(join(root, "frontend/dist"), join(app, "out/editor"), { recursive: true });

const manifest = JSON.parse(await readFile(join(root, "backend/desktop/manifest.json"), "utf8"));
delete manifest.dependencies;
await writeFile(join(app, "package.json"), JSON.stringify({ ...manifest, recoveredBuild: true }, null, 2));

// 3. Copy the Electron runtime and give it the app name, icon and version.
await cp(electronDist, packaged, { recursive: true });
await rm(join(resources, "default_app.asar"), { force: true });
const exe = join(packaged, `${productName}.exe`);
await rename(join(packaged, "electron.exe"), exe);
await rcedit(exe, {
  icon,
  "file-version": version,
  "product-version": version,
  "version-string": {
    ProductName: productName,
    FileDescription: productName,
    InternalName: productName,
    OriginalFilename: `${productName}.exe`,
    CompanyName: "",
    LegalCopyright: "",
  },
});

// 4. Pack the app into app.asar. Programs and native modules stay outside the
// archive because Windows cannot run them from inside it. The agent skill
// files stay outside too: the app reads them from app.asar.unpacked/out/skills.
await asar.createPackageWithOptions(app, join(resources, "app.asar"), {
  unpack: "{**/*.exe,**/*.dll,**/*.node,**/*.cmd,**/*.bat}",
  unpackDir: join("out", "skills"),
});
await mkdir(resources, { recursive: true });
if (!existsSync(join(resources, "app.asar.unpacked/out/skills/pen-dev/SKILL.md"))) {
  throw new Error("The pen-dev skill files are not unpacked. Check backend/desktop/skills.");
}
await rm(app, { recursive: true, force: true });
console.log(`Staged ${relative(root, packaged)} from source`);

// 5. Installer and ZIP, unless only the staged app was asked for.
if (!process.argv.includes("--stage")) {
  run(join(here, "node_modules/electron-builder/cli.js"), "--win", "--x64", "--prepackaged", packaged, "--publish", "never");
}
