"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.cloudCopyName = cloudCopyName;
exports.uploadCloudCopy = uploadCloudCopy;
const promises_1 = require("node:fs/promises");
const shared_1 = require("@ha/shared");
const cloud_documents_1 = require("./cloud-documents");
const logger_1 = require("./logger");
/** Files go up a group at a time, so this much of a copy is in memory. */
const UPLOAD_GROUP_BYTES = 64 * 1024 * 1024;
function cloudCopyName(name) {
    return (name
        .replace(/[/\\\p{Cc}]/gu, " ")
        .trim()
        .slice(0, 200)
        .replace(/[\uD800-\uDBFF]$/u, "")
        .trimEnd() || "untitled");
}
/** A file's bytes, or undefined for one that is left out of the copy. */
async function readCopyFile(file) {
    const isRoot = file.path === shared_1.CLOUD_DOCUMENT_ROOT_PATH;
    try {
        // NOTE: The document goes up compressed, so the server measures it.
        if (!isRoot &&
            (await (0, promises_1.stat)(file.source)).size > shared_1.CLOUD_DOCUMENT_MAX_BLOB_SIZE) {
            throw new Error("The file is larger than a cloud document allows");
        }
        return await (0, promises_1.readFile)(file.source);
    }
    catch (error) {
        if (isRoot) {
            throw error;
        }
        logger_1.logger.warn("Left a file out of the cloud copy", file.source, error);
        return undefined;
    }
}
/**
 * Fills the pending document at `uri` with the prepared copy and shows it:
 * uploads every file, then has OpenCanvas write them as one version. A file
 * that can't be read, or is too large, is left out and stays out of
 * `uploaded`.
 */
async function uploadCloudCopy({ prepared, uri, token, uploaded, signal, }) {
    var _a;
    const client = (0, cloud_documents_1.createCloudCopyClient)({ uri, token, signal });
    let group = [];
    let groupBytes = 0;
    const send = async () => {
        for (const { path, sha256 } of await client.uploadImportFiles(group)) {
            uploaded.set(path, sha256);
        }
        group = [];
        groupBytes = 0;
    };
    for (const file of prepared.files) {
        signal.throwIfAborted();
        if (uploaded.has(file.path)) {
            continue;
        }
        const bytes = await readCopyFile(file);
        if (!bytes) {
            continue;
        }
        if (group.length > 0 &&
            groupBytes + bytes.byteLength > UPLOAD_GROUP_BYTES) {
            await send();
        }
        group.push({ path: file.path, bytes });
        groupBytes += bytes.byteLength;
    }
    if (group.length > 0) {
        await send();
    }
    signal.throwIfAborted();
    try {
        await client.finishImport(Array.from(uploaded, ([path, sha256]) => ({ path, sha256 })));
    }
    catch (error) {
        // NOTE: OpenCanvas doesn't have a file it was sent, so the next attempt
        // sends them all again.
        if (error instanceof shared_1.CloudDocumentHttpError &&
            ((_a = error.body) === null || _a === void 0 ? void 0 : _a.code) ===
                "MISSING_BLOBS") {
            uploaded.clear();
        }
        throw error;
    }
}
