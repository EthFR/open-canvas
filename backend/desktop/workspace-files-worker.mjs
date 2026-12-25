"use strict";
import { spawn } from "node:child_process";
import { parentPort, workerData } from "node:worker_threads";
import { byLengthAsc, Fzf } from "fzf";
const MAX_FILES = 500000;
const MAX_RESULTS = 50;
const MAX_CACHED_WORKSPACES = 4;
const ALWAYS_IGNORED = [".git", ".hg", ".svn", "node_modules", ".DS_Store"];
const { rgPath } = workerData;
const RG_ARGS = [
    "--files",
    "--hidden",
    // Symlinked files are listed like VS Code does; ripgrep skips loops.
    "--follow",
    // Honor .gitignore in folders that aren't a git repository too.
    "--no-require-git",
    "--no-config",
    "--no-messages",
    "--null",
    "--path-separator",
    "/",
    ...ALWAYS_IGNORED.flatMap((name) => ["--glob", `!${name}`]),
];
const workspaces = new Map();
function listFiles(root) {
    return new Promise((resolve, reject) => {
        const rg = spawn(rgPath, RG_ARGS, {
            cwd: root,
            stdio: ["ignore", "pipe", "ignore"],
            windowsHide: true,
        });
        const files = [];
        let pending = "";
        let capped = false;
        rg.stdout.setEncoding("utf8");
        rg.stdout.on("data", (chunk) => {
            var _a;
            if (capped) {
                return;
            }
            const parts = (pending + chunk).split("\0");
            pending = (_a = parts.pop()) !== null && _a !== void 0 ? _a : "";
            for (const part of parts) {
                files.push(part);
            }
            if (files.length >= MAX_FILES) {
                capped = true;
                rg.kill();
            }
        });
        // A missing cwd also surfaces as ENOENT on the binary itself.
        rg.on("error", (error) => {
            reject(new Error(`ripgrep failed in ${root}: ${error.message}`));
        });
        // ripgrep exits with 2 when it skipped unreadable paths, broken links or
        // symlink loops, but the listing is still complete.
        rg.on("close", (_code, signal) => {
            if (signal && !capped) {
                reject(new Error(`ripgrep was killed by ${signal}`));
                return;
            }
            resolve(sortShallowFirst(files.slice(0, MAX_FILES)));
        });
    });
}
// ripgrep lists in parallel, so its order isn't stable. Shallow files first
// gives a useful default list and a deterministic tiebreak for equal scores.
function sortShallowFirst(files) {
    const depths = new Map();
    for (const file of files) {
        let depth = 0;
        for (let i = 0; i < file.length; i++) {
            if (file.charCodeAt(i) === 47) {
                depth++;
            }
        }
        depths.set(file, depth);
    }
    return files.sort((a, b) => {
        var _a, _b;
        const depthA = (_a = depths.get(a)) !== null && _a !== void 0 ? _a : 0;
        const depthB = (_b = depths.get(b)) !== null && _b !== void 0 ? _b : 0;
        if (depthA !== depthB) {
            return depthA - depthB;
        }
        return a < b ? -1 : a > b ? 1 : 0;
    });
}
function getWorkspace(root) {
    let workspace = workspaces.get(root);
    if (workspace) {
        // Re-insert to keep the map in least-recently-used order.
        workspaces.delete(root);
    }
    else {
        workspace = {};
    }
    workspaces.set(root, workspace);
    for (const key of workspaces.keys()) {
        if (workspaces.size <= MAX_CACHED_WORKSPACES) {
            break;
        }
        workspaces.delete(key);
    }
    return workspace;
}
function reindex(root, workspace) {
    if (workspace.indexing) {
        return workspace.indexing;
    }
    const indexing = listFiles(root)
        .then((files) => {
        const index = {
            files,
            fzf: new Fzf(files, {
                limit: MAX_RESULTS,
                fuzzy: "v1",
                tiebreakers: [byLengthAsc],
            }),
        };
        workspace.index = index;
        return index;
    })
        .finally(() => {
        workspace.indexing = undefined;
    });
    workspace.indexing = indexing;
    return indexing;
}
async function search({ root, query, refresh, }) {
    const workspace = getWorkspace(root);
    let index = workspace.index;
    if (!index) {
        index = await reindex(root, workspace);
    }
    else if (refresh) {
        // Answer from the cached list; the refreshed one serves later keystrokes.
        void reindex(root, workspace).catch(() => { });
    }
    if (!query) {
        return index.files.slice(0, MAX_RESULTS);
    }
    return index.fzf.find(query).map((result) => result.item);
}
parentPort === null || parentPort === void 0 ? void 0 : parentPort.on("message", async (request) => {
    let response;
    try {
        response = { id: request.id, files: await search(request) };
    }
    catch (error) {
        response = {
            id: request.id,
            error: error instanceof Error ? error.message : String(error),
        };
    }
    parentPort === null || parentPort === void 0 ? void 0 : parentPort.postMessage(response);
});
