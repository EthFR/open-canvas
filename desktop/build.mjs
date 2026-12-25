import { execFileSync } from "node:child_process";
import { cp, mkdir, readFile, rename, rm, writeFile } from "node:fs/promises";
import { existsSync } from "node:fs";
import { dirname, join, relative, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import * as asar from "@electron/asar";
import rcedit from "rcedit";

// PEN_BASE is an extracted Pen-2.0.6-win-x64.zip. It supplies node_modules and
// the agent executables; everything in out/ that has source here is replaced.
const here = dirname(fileURLToPath(import.meta.url));
const root = resolve(here, "..");
const base = resolve(process.env.PEN_BASE ?? join(here, "base"));
const baseAsar = join(base, "resources", "app.asar");
if (!existsSync(baseAsar)) {
  throw new Error(`Extract Pen-2.0.6-win-x64.zip to ${base}, or set PEN_BASE.`);
}

const { productName, version } = JSON.parse(await readFile(join(here, "package.json"), "utf8"));
const app = join(here, "stage", "app");
const packaged = join(here, "stage", "win-unpacked");
const resources = join(packaged, "resources");
const icon = join(root, "backend/desktop/assets/icon.ico");
const run = (...args) => execFileSync(process.execPath, args, { cwd: here, stdio: "inherit" });

run(join(root, "frontend/build.mjs"), ...process.argv.filter((arg) => arg === "--engine"));

await rm(join(here, "stage"), { recursive: true, force: true });
asar.extractAll(baseAsar, app);

await rm(join(app, "out/editor"), { recursive: true });
await cp(join(root, "frontend/dist"), join(app, "out/editor"), { recursive: true });
await cp(join(root, "backend/desktop"), join(app, "out"), {
  recursive: true,
  filter: (source) => !source.endsWith("manifest.json"),
});
const manifest = JSON.parse(await readFile(join(root, "backend/desktop/manifest.json"), "utf8"));
await writeFile(
  join(app, "package.json"),
  JSON.stringify({ ...manifest, recoveredBuild: true }, null, 2),
);

await cp(join(here, "node_modules/electron/dist"), packaged, { recursive: true });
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

// The agent launchers resolve executables under app.asar.unpacked, so keep
// exactly the files unpacked that the original release did.
const unpacked = [];
const visit = (node, path) => {
  for (const [name, entry] of Object.entries(node.files ?? {})) {
    const child = path ? `${path}/${name}` : name;
    if (entry.files) visit(entry, child);
    else if (entry.unpacked) unpacked.push(child);
  }
};
visit(asar.getRawHeader(baseAsar).header, "");
const slash = (path) => path.replaceAll("\\", "/");
const escape = (path) => path.replace(/[\\{}()[\]!*?,@+]/g, "[$&]");
await mkdir(resources, { recursive: true });
await asar.createPackageWithOptions(app, join(resources, "app.asar"), {
  unpack: `{${unpacked.map((path) => escape(slash(join(app, path)))).join(",")}}`,
});
const missing = unpacked.filter((path) => !existsSync(join(resources, "app.asar.unpacked", path)));
if (missing.length) throw new Error(`Not unpacked: ${missing.slice(0, 5).join(", ")}`);
console.log(`Staged ${relative(root, packaged)} with ${unpacked.length} unpacked files`);

if (!process.argv.includes("--stage")) {
  run(join(here, "node_modules/electron-builder/cli.js"), "--win", "--x64", "--prepackaged", packaged, "--publish", "never");
}
