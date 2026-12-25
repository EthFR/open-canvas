"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.CloudRecents = void 0;
const shared_1 = require("@ha/shared");
class CloudRecents {
    constructor(onChange) {
        this.onChange = onChange;
        this.entries = new Map();
        this.localOpens = new Map();
        this.revision = 0;
    }
    async load(fetchRecents) {
        var _a;
        var _b;
        const revision = this.revision;
        if (((_a = this.loading) === null || _a === void 0 ? void 0 : _a.revision) === revision &&
            this.loading.renamedURIs.size === 0) {
            return this.loading.promise;
        }
        // A read started before the open report settled may still return the old list.
        const settledOpens = [...this.localOpens].filter(([, open]) => open.settled);
        const loading = {
            revision,
            promise: fetchRecents(),
            renamedURIs: new Map(),
        };
        this.loading = loading;
        try {
            const result = await loading.promise;
            if (this.loading === loading && revision === this.revision) {
                this.entries.clear();
                for (const { uri, timestamps } of result.documents) {
                    const identity = (0, shared_1.cloudDocumentIdentity)(uri);
                    if (identity && (timestamps === null || timestamps === void 0 ? void 0 : timestamps.lastOpenedAt) !== undefined) {
                        this.entries.set(identity, {
                            uri: (_b = loading.renamedURIs.get(identity)) !== null && _b !== void 0 ? _b : uri,
                            openedAt: timestamps.lastOpenedAt,
                        });
                    }
                }
                for (const [identity, open] of settledOpens) {
                    if (this.localOpens.get(identity) === open) {
                        this.localOpens.delete(identity);
                    }
                }
                this.onChange();
            }
            return result;
        }
        finally {
            if (this.loading === loading) {
                this.loading = undefined;
            }
        }
    }
    record(uri, openedAt) {
        const identity = (0, shared_1.cloudDocumentIdentity)(uri);
        if (!identity) {
            return;
        }
        const open = { uri, openedAt, settled: false };
        this.localOpens.set(identity, open);
        if (this.localOpens.size > shared_1.CLOUD_DOCUMENT_RECENTS_LIMIT) {
            const oldest = [...this.localOpens].reduce((a, b) => a[1].openedAt <= b[1].openedAt ? a : b);
            this.localOpens.delete(oldest[0]);
        }
        this.onChange();
        return () => {
            open.settled = true;
        };
    }
    rename(uri) {
        var _a;
        const identity = (0, shared_1.cloudDocumentIdentity)(uri);
        if (!identity) {
            return;
        }
        (_a = this.loading) === null || _a === void 0 ? void 0 : _a.renamedURIs.set(identity, uri);
        const entry = this.entries.get(identity);
        const localOpen = this.localOpens.get(identity);
        if (entry) {
            entry.uri = uri;
        }
        if (localOpen) {
            localOpen.uri = uri;
        }
        if (entry || localOpen) {
            this.onChange();
        }
    }
    forget(uris) {
        this.revision++;
        let changed = false;
        for (const uri of uris) {
            const identity = (0, shared_1.cloudDocumentIdentity)(uri);
            if (identity) {
                const removedEntry = this.entries.delete(identity);
                const removedOpen = this.localOpens.delete(identity);
                changed || (changed = removedEntry || removedOpen);
            }
        }
        if (changed) {
            this.onChange();
        }
    }
    clear() {
        this.revision++;
        this.entries.clear();
        this.localOpens.clear();
        this.onChange();
    }
    list(local, limit) {
        var _a;
        var _b;
        const cloud = new Map(this.entries);
        for (const [identity, open] of this.localOpens) {
            cloud.set(identity, {
                uri: (_b = (_a = cloud.get(identity)) === null || _a === void 0 ? void 0 : _a.uri) !== null && _b !== void 0 ? _b : open.uri,
                openedAt: open.openedAt,
            });
        }
        return [...local, ...cloud.values()]
            .sort((a, b) => b.openedAt - a.openedAt)
            .slice(0, limit)
            .map(({ uri }) => uri);
    }
}
exports.CloudRecents = CloudRecents;
