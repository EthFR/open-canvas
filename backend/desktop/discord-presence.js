"use strict";
// Discord Rich Presence for OpenCanvas.
//
// Shows what you are doing in OpenCanvas on your Discord profile. The card
// uses the same Clawd images as claude-rpc (https://github.com/rar-file/claude-rpc).
// The small dependency-free Discord IPC client below is adapted from
// claude-rpc's src/discord-ipc.js (MIT license, by rar-file).
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.DiscordPresence = exports.presenceActivity = exports.IMAGES = void 0;
const node_net_1 = __importDefault(require("node:net"));
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_crypto_1 = require("node:crypto");
const node_events_1 = require("node:events");
// Same Discord application and image URLs as claude-rpc, so Discord shows the
// same Clawd images. The card title is set to OpenCanvas per activity.
const CLIENT_ID = "1506443909406920948";
const APP_NAME = "OpenCanvas";
const MIN_UPDATE_GAP_MS = 4000; // Discord limits activity updates (~5 per 20s)
const KEEPALIVE_MS = 25000;
const RECONNECT_MIN_MS = 15000;
const RECONNECT_MAX_MS = 60000;
const SOCKET_CONNECT_TIMEOUT_MS = 1500;
const CONNECT_TIMEOUT_MS = 10000;
const IMAGES = {
    designing: "https://claude-rpc.com/img/clawd/clawd-working-building.gif",
    working: "https://claude-rpc.com/img/clawd/clawd-working-typing.gif",
    waiting: "https://claude-rpc.com/img/clawd/clawd-notification.gif",
    idle: "https://claude-rpc.com/img/clawd/clawd-sleeping.gif",
};
exports.IMAGES = IMAGES;
const OP_HANDSHAKE = 0;
const OP_FRAME = 1;
const OP_CLOSE = 2;
const OP_PING = 3;
const OP_PONG = 4;
function clamp(value, max = 128) {
    return typeof value === "string" ? value.slice(0, max) : undefined;
}
// Turn the app state into a Discord activity.
function presenceActivity(info) {
    const name = (info?.name || "").replace(/\s+/g, " ").trim();
    const agent = info?.activity;
    if (agent?.waiting) {
        return {
            key: "waiting",
            details: "Waiting on you",
            state: name || "OpenCanvas",
            largeImageKey: IMAGES.waiting,
            largeImageText: "Waiting on you",
        };
    }
    if (agent?.running) {
        return {
            key: "working",
            details: "Working in OpenCanvas",
            state: name || "Agent",
            largeImageKey: IMAGES.working,
            largeImageText: "Agent at work",
        };
    }
    if (info?.kind === "design") {
        return {
            key: `design:${name}`,
            details: "Designing in OpenCanvas",
            state: name || "Design file",
            largeImageKey: IMAGES.designing,
            largeImageText: "Designing in OpenCanvas",
        };
    }
    if (info?.kind === "chat") {
        return {
            key: `chat:${name}`,
            details: "Chatting in OpenCanvas",
            state: name || "Chat",
            largeImageKey: IMAGES.working,
            largeImageText: "Chatting in OpenCanvas",
        };
    }
    return {
        key: "idle",
        details: "Idle in OpenCanvas",
        state: "No file open",
        largeImageKey: IMAGES.idle,
        largeImageText: "Idle",
    };
}
exports.presenceActivity = presenceActivity;
function getTempDir() {
    const { XDG_RUNTIME_DIR, TMPDIR, TMP, TEMP } = process.env;
    const raw = XDG_RUNTIME_DIR ?? TMPDIR ?? TMP ?? TEMP ?? `${node_path_1.default.sep}tmp`;
    try {
        return node_fs_1.default.realpathSync(raw);
    }
    catch {
        return node_fs_1.default.existsSync(raw) ? raw : `${node_path_1.default.sep}tmp`;
    }
}
function candidatePaths(platform = process.platform) {
    const out = [];
    if (platform === "win32") {
        for (let i = 0; i < 10; i++) {
            out.push(`\\\\?\\pipe\\discord-ipc-${i}`);
        }
        return out;
    }
    let base;
    try {
        base = getTempDir();
    }
    catch {
        base = "/tmp";
    }
    const dirs = [base];
    if (platform === "linux") {
        dirs.push(node_path_1.default.join(base, "snap.discord"));
        dirs.push(node_path_1.default.join(base, "app", "com.discordapp.Discord"));
    }
    for (const dir of dirs) {
        for (let i = 0; i < 10; i++) {
            const p = node_path_1.default.join(dir, `discord-ipc-${i}`);
            if (node_fs_1.default.existsSync(p)) {
                out.push(p);
            }
        }
    }
    return out;
}
function encodeFrame(op, data) {
    const body = data === undefined ? Buffer.alloc(0) : Buffer.from(JSON.stringify(data));
    const header = Buffer.alloc(8);
    header.writeUInt32LE(op, 0);
    header.writeUInt32LE(body.length, 4);
    return Buffer.concat([header, body]);
}
function createFrameDecoder() {
    let buf = Buffer.alloc(0);
    return function push(chunk) {
        buf = buf.length ? Buffer.concat([buf, chunk]) : chunk;
        const frames = [];
        while (buf.length >= 8) {
            const op = buf.readUInt32LE(0);
            const len = buf.readUInt32LE(4);
            if (buf.length < 8 + len) {
                break;
            }
            const body = buf.subarray(8, 8 + len);
            buf = buf.subarray(8 + len);
            let data;
            try {
                data = body.length ? JSON.parse(body.toString()) : undefined;
            }
            catch {
                continue;
            }
            frames.push({ op, data });
        }
        return frames;
    };
}
function formatActivity(activity = {}, pid) {
    const a = {
        name: activity.name,
        type: activity.type ?? 0,
        instance: !!activity.instance,
    };
    if (activity.details) {
        a.details = activity.details;
    }
    if (activity.state) {
        a.state = activity.state;
    }
    if (activity.startTimestamp) {
        a.timestamps = { start: activity.startTimestamp };
    }
    if (activity.largeImageKey || activity.largeImageText) {
        a.assets = {};
        if (activity.largeImageKey) {
            a.assets.large_image = activity.largeImageKey;
        }
        if (activity.largeImageText) {
            a.assets.large_text = activity.largeImageText;
        }
    }
    return { pid: pid ?? process?.pid ?? 0, activity: a };
}
class Client extends node_events_1.EventEmitter {
    constructor(options = {}) {
        super();
        this.clientId = options.clientId;
        this._pathList = options.transport?.pathList;
        this.path = null;
        this._destroyed = false;
        this._readyTimeoutMs = options.readyTimeoutMs ?? CONNECT_TIMEOUT_MS;
        this.socket = null;
        this.user = null;
        this._pending = new Map();
        this._connected = false;
        this._decode = null;
    }
    _tryConnect(p) {
        return new Promise((resolve) => {
            const s = node_net_1.default.createConnection(p);
            let timer = null;
            const cleanup = () => {
                clearTimeout(timer);
                s.removeListener("connect", onOk);
                s.removeListener("error", onErr);
            };
            const onErr = () => { cleanup(); resolve(null); };
            const onOk = () => { cleanup(); resolve(s); };
            timer = setTimeout(() => { cleanup(); s.destroy(); resolve(null); }, SOCKET_CONNECT_TIMEOUT_MS);
            if (typeof timer === "object" && "unref" in timer) {
                timer.unref();
            }
            s.once("connect", onOk);
            s.once("error", onErr);
        });
    }
    async _openSocket() {
        const paths = this._pathList ?? candidatePaths();
        const sockets = await Promise.all(paths.map((p) => this._tryConnect(p)));
        const accepted = paths.map((p, i) => ({ path: p, socket: sockets[i] })).filter((x) => x.socket);
        accepted.slice(1).forEach(({ socket }) => { try { socket.destroy(); } catch { /* already gone */ } });
        return accepted;
    }
    async login() {
        this._destroyed = false;
        const accepted = await this._openSocket();
        if (!accepted.length) {
            const err = new Error("Could not connect to Discord client");
            err.code = "ECONNREFUSED";
            throw err;
        }
        let lastErr;
        for (const [i, cand] of accepted.entries()) {
            const socket = i === 0 ? cand.socket : await this._tryConnect(cand.path);
            if (this._destroyed) {
                socket?.destroy();
                break;
            }
            if (!socket) {
                continue;
            }
            try {
                await this._handshake(socket);
                this.path = cand.path;
                this.emit("ready");
                return;
            }
            catch (e) {
                lastErr = e;
            }
            if (this._destroyed) {
                break;
            }
        }
        throw lastErr ?? Object.assign(new Error("Connection closed before ready"), { code: "ECONNRESET" });
    }
    async _handshake(socket) {
        this.socket = socket;
        this._decode = createFrameDecoder();
        const ready = new Promise((resolve, reject) => {
            const timer = setTimeout(() => {
                const err = new Error("Connection timed out");
                err.code = "ETIMEDOUT";
                reject(err);
            }, this._readyTimeoutMs);
            if (typeof timer === "object" && "unref" in timer) {
                timer.unref();
            }
            this._readyResolve = () => {
                clearTimeout(timer);
                resolve();
            };
            this._readyReject = (e) => {
                clearTimeout(timer);
                reject(e);
            };
        });
        socket.on("data", (chunk) => this._onData(chunk));
        socket.on("close", () => this._onClose("Connection ended"));
        socket.on("error", () => this._onClose("socket error"));
        this._send(OP_HANDSHAKE, { v: 1, client_id: this.clientId });
        try {
            await ready;
        }
        catch (e) {
            this._readyResolve = this._readyReject = null;
            this._teardownSocket();
            this._connected = false;
            throw e;
        }
    }
    _send(op, data) {
        if (!this.socket) {
            return;
        }
        try {
            this.socket.write(encodeFrame(op, data));
        }
        catch {
            // The close handler drives the reconnect.
        }
    }
    request(cmd, args, timeoutMs = 10000) {
        return new Promise((resolve, reject) => {
            if (!this.socket) {
                const err = new Error("Not connected");
                err.code = "ENOTCONN";
                reject(err);
                return;
            }
            const nonce = (0, node_crypto_1.randomUUID)();
            const timer = setTimeout(() => {
                this._pending.delete(nonce);
                const err = new Error(`No reply to ${cmd} within ${timeoutMs}ms`);
                err.code = "ETIMEDOUT";
                reject(err);
            }, timeoutMs);
            if (timer.unref) {
                timer.unref();
            }
            this._pending.set(nonce, { resolve, reject, timer });
            this._send(OP_FRAME, { cmd, args, nonce });
        });
    }
    _onData(chunk) {
        let frames;
        try {
            frames = this._decode(chunk);
        }
        catch {
            return;
        }
        for (const { op, data } of frames) {
            this._onFrame(op, data);
        }
    }
    _onFrame(op, msg) {
        if (op === OP_PING) {
            this._send(OP_PONG, msg);
            return;
        }
        if (op === OP_CLOSE) {
            this._onClose(msg);
            return;
        }
        if (op !== OP_FRAME || !msg) {
            return;
        }
        if (msg.cmd === "DISPATCH" && msg.evt === "READY") {
            this.user = this._buildUser(msg.data?.user || {});
            this._connected = true;
            if (this._readyResolve) {
                this._readyResolve();
            }
            return;
        }
        if (msg.nonce && this._pending.has(msg.nonce)) {
            const { resolve, reject, timer } = this._pending.get(msg.nonce);
            clearTimeout(timer);
            this._pending.delete(msg.nonce);
            if (msg.evt === "ERROR") {
                const err = new Error(msg.data?.message || "Discord RPC error");
                err.code = msg.data?.code;
                reject(err);
            }
            else {
                resolve(msg);
            }
        }
    }
    _buildUser(raw) {
        return {
            ...raw,
            setActivity: (activity, pid) => this.request("SET_ACTIVITY", formatActivity(activity, pid)),
            clearActivity: (pid) => this.request("SET_ACTIVITY", { pid: pid ?? process?.pid ?? 0 }),
        };
    }
    _rejectPending(message, torndown = false) {
        for (const { reject, timer } of this._pending.values()) {
            clearTimeout(timer);
            const err = new Error(message);
            err.code = "ECONNRESET";
            if (torndown) {
                err.torndown = true;
            }
            reject(err);
        }
        this._pending.clear();
    }
    _onClose(reason) {
        const wasConnected = this._connected;
        this._rejectPending(typeof reason === "string" ? reason : "Connection closed");
        if (this._readyReject && !this._connected) {
            const err = new Error("Connection closed before ready");
            err.code = "ECONNRESET";
            this._readyReject(err);
        }
        this._readyResolve = this._readyReject = null;
        this._teardownSocket();
        this._connected = false;
        if (wasConnected) {
            this.emit("disconnected");
        }
    }
    _teardownSocket() {
        if (!this.socket) {
            return;
        }
        try {
            this.socket.removeAllListeners();
            this.socket.destroy();
        }
        catch {
            // already gone
        }
        this.socket = null;
    }
    destroy() {
        this._destroyed = true;
        this._readyResolve = this._readyReject = null;
        this._rejectPending("Client destroyed", true);
        this._teardownSocket();
        this._connected = false;
    }
}
class DiscordPresence {
    constructor(logger, options = {}) {
        this.logger = logger;
        this.options = options;
        this.client = null;
        this.connected = false;
        this.started = false;
        this.stopped = false;
        this.connecting = false;
        this.activity = null;
        this.sentKey = null;
        this.sentAt = 0;
        this.startedAt = Date.now();
        this.retryDelay = RECONNECT_MIN_MS;
        this.retryTimer = null;
        this.flushTimer = null;
        this.keepaliveTimer = null;
    }
    start() {
        if (this.started || this.stopped) {
            return;
        }
        this.started = true;
        this.startedAt = Date.now();
        void this.connect();
        this.keepaliveTimer = setInterval(() => {
            if (this.connected) {
                // Some Discord bridges drop the card; re-send it every so often.
                this.sentKey = null;
                this.flush(true);
            }
        }, KEEPALIVE_MS);
        if (typeof this.keepaliveTimer === "object" && "unref" in this.keepaliveTimer) {
            this.keepaliveTimer.unref();
        }
    }
    async connect() {
        if (this.stopped || this.connecting || this.connected) {
            return;
        }
        this.connecting = true;
        const client = new Client({
            clientId: this.options.clientId ?? CLIENT_ID,
            transport: this.options.pathList ? { pathList: this.options.pathList } : undefined,
        });
        try {
            await client.login();
            if (this.stopped) {
                client.destroy();
                return;
            }
            this.client = client;
            this.connected = true;
            this.retryDelay = RECONNECT_MIN_MS;
            this.sentKey = null;
            client.on("disconnected", () => {
                if (this.client !== client) {
                    return;
                }
                this.client = null;
                this.connected = false;
                this.sentKey = null;
                this.scheduleReconnect();
            });
            this.flush(true);
        }
        catch {
            client.destroy();
            this.scheduleReconnect();
        }
        finally {
            this.connecting = false;
        }
    }
    scheduleReconnect() {
        if (this.stopped || this.retryTimer) {
            return;
        }
        const delay = this.retryDelay;
        this.retryDelay = Math.min(this.retryDelay * 2, RECONNECT_MAX_MS);
        this.retryTimer = setTimeout(() => {
            this.retryTimer = null;
            void this.connect();
        }, delay);
        if (typeof this.retryTimer === "object" && "unref" in this.retryTimer) {
            this.retryTimer.unref();
        }
    }
    setState(activity) {
        if (!activity) {
            return;
        }
        this.activity = activity;
        this.flush(false);
    }
    flush(immediate) {
        if (!this.connected || !this.client || !this.activity) {
            return;
        }
        const activity = this.activity;
        if (activity.key === this.sentKey) {
            return;
        }
        const now = Date.now();
        const wait = MIN_UPDATE_GAP_MS - (now - this.sentAt);
        if (!immediate && wait > 0) {
            if (!this.flushTimer) {
                this.flushTimer = setTimeout(() => {
                    this.flushTimer = null;
                    this.flush(true);
                }, wait);
                if (typeof this.flushTimer === "object" && "unref" in this.flushTimer) {
                    this.flushTimer.unref();
                }
            }
            return;
        }
        if (this.flushTimer) {
            clearTimeout(this.flushTimer);
            this.flushTimer = null;
        }
        this.sentKey = activity.key;
        this.sentAt = now;
        this.client.user
            .setActivity({
            name: APP_NAME,
            type: 0,
            details: clamp(activity.details),
            state: clamp(activity.state),
            largeImageKey: activity.largeImageKey,
            largeImageText: clamp(activity.largeImageText),
            startTimestamp: this.startedAt,
        })
            .catch((error) => {
            this.sentKey = null;
            this.logger?.warn?.(`[discord-rpc] Failed to set activity: ${error?.message ?? error}`);
        });
    }
    stop() {
        this.stopped = true;
        this.started = false;
        if (this.retryTimer) {
            clearTimeout(this.retryTimer);
            this.retryTimer = null;
        }
        if (this.flushTimer) {
            clearTimeout(this.flushTimer);
            this.flushTimer = null;
        }
        if (this.keepaliveTimer) {
            clearInterval(this.keepaliveTimer);
            this.keepaliveTimer = null;
        }
        const client = this.client;
        this.client = null;
        this.connected = false;
        if (client) {
            try {
                void client.user?.clearActivity?.()?.catch?.(() => { });
            }
            catch {
                // ignore
            }
            client.destroy();
        }
    }
}
exports.DiscordPresence = DiscordPresence;
