"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.listFolder = listFolder;
exports.readTextFile = readTextFile;
exports.writeTextFile = writeTextFile;
exports.createEntry = createEntry;
exports.renameEntry = renameEntry;
exports.removeEntry = removeEntry;
exports.revealEntry = revealEntry;
exports.resolveWorkspacePath = resolveWorkspacePath;
const fs = require("node:fs");
const path = require("node:path");
// The file manager panel works only inside a workspace folder. Every relative
// path from the window is resolved here and must stay inside that folder.
const SKIP_NAMES = new Set(["node_modules", ".git"]);
const MAX_TEXT_BYTES = 2 * 1024 * 1024;
function resolveWorkspacePath(folder, relativePath) {
    if (!folder || !path.isAbsolute(folder)) {
        throw new Error("No workspace folder is open.");
    }
    const root = path.resolve(folder);
    const relative = typeof relativePath === "string" ? relativePath : "";
    if (path.isAbsolute(relative)) {
        throw new Error("Paths must be relative to the workspace folder.");
    }
    const target = path.resolve(root, relative);
    if (target !== root && !target.startsWith(root + path.sep)) {
        throw new Error("Path is outside the workspace folder.");
    }
    return { root, target, relative: path.relative(root, target).replaceAll(path.sep, "/") };
}
function clampText(value, max = 200) {
    if (typeof value !== "string") {
        return "";
    }
    const trimmed = value.trim();
    if (trimmed.length === 0 || trimmed.includes("/") || trimmed.includes("\\") || trimmed === "." || trimmed === "..") {
        throw new Error("Enter a valid name.");
    }
    return trimmed.slice(0, max);
}
async function listFolder(folder, relativePath) {
    const { root, target, relative } = resolveWorkspacePath(folder, relativePath);
    const entries = await fs.promises.readdir(target, { withFileTypes: true });
    const items = entries
        .filter((entry) => !SKIP_NAMES.has(entry.name))
        .map((entry) => {
            const childRelative = relative ? `${relative}/${entry.name}` : entry.name;
            return {
                name: entry.name,
                path: childRelative,
                isDirectory: entry.isDirectory(),
            };
        })
        .sort((a, b) => {
            if (a.isDirectory !== b.isDirectory) {
                return a.isDirectory ? -1 : 1;
            }
            return a.name.localeCompare(b.name, undefined, { numeric: true, sensitivity: "base" });
        });
    return {
        folder: root,
        name: path.basename(root),
        entries: items,
    };
}
async function readTextFile(folder, relativePath) {
    const { target } = resolveWorkspacePath(folder, relativePath);
    const stats = await fs.promises.stat(target);
    if (stats.isDirectory()) {
        throw new Error("This is a folder.");
    }
    if (stats.size > MAX_TEXT_BYTES) {
        throw new Error("This file is too large to edit here (over 2 MB).");
    }
    const buffer = await fs.promises.readFile(target);
    const sample = buffer.subarray(0, Math.min(buffer.length, 8000));
    if (sample.includes(0)) {
        throw new Error("This is a binary file and cannot be edited as text.");
    }
    return buffer.toString("utf8");
}
async function writeTextFile(folder, relativePath, content) {
    const { target } = resolveWorkspacePath(folder, relativePath);
    if (!relativePath) {
        throw new Error("Choose a file first.");
    }
    await fs.promises.mkdir(path.dirname(target), { recursive: true });
    await fs.promises.writeFile(target, typeof content === "string" ? content : "", "utf8");
}
async function createEntry(folder, relativeDir, name, kind) {
    const cleanName = clampText(name);
    const { target } = resolveWorkspacePath(folder, path.join(relativeDir || "", cleanName));
    if (fs.existsSync(target)) {
        throw new Error(`"${cleanName}" already exists.`);
    }
    if (kind === "folder") {
        await fs.promises.mkdir(target, { recursive: true });
    }
    else {
        await fs.promises.mkdir(path.dirname(target), { recursive: true });
        await fs.promises.writeFile(target, "", { encoding: "utf8", flag: "wx" });
    }
    return cleanName;
}
async function renameEntry(folder, relativePath, name) {
    const cleanName = clampText(name);
    const { target } = resolveWorkspacePath(folder, relativePath);
    if (!relativePath) {
        throw new Error("Choose a file or folder first.");
    }
    const next = path.join(path.dirname(target), cleanName);
    if (next !== target && fs.existsSync(next)) {
        throw new Error(`"${cleanName}" already exists.`);
    }
    await fs.promises.rename(target, next);
    return cleanName;
}
async function removeEntry(folder, relativePath) {
    const { target } = resolveWorkspacePath(folder, relativePath);
    if (!relativePath) {
        throw new Error("Choose a file or folder first.");
    }
    try {
        const { shell } = require("electron");
        await shell.trashItem(target);
    }
    catch {
        await fs.promises.rm(target, { recursive: true, force: true });
    }
}
function revealEntry(folder, relativePath) {
    const { target } = resolveWorkspacePath(folder, relativePath);
    require("electron").shell.showItemInFolder(target);
}
