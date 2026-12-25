"use strict";
var __defProp = Object.defineProperty;
var __getOwnPropDesc = Object.getOwnPropertyDescriptor;
var __getOwnPropNames = Object.getOwnPropertyNames;
var __hasOwnProp = Object.prototype.hasOwnProperty;
var __export = (target, all) => {
  for (var name in all)
    __defProp(target, name, { get: all[name], enumerable: true });
};
var __copyProps = (to, from, except, desc) => {
  if (from && typeof from === "object" || typeof from === "function") {
    for (let key of __getOwnPropNames(from))
      if (!__hasOwnProp.call(to, key) && key !== except)
        __defProp(to, key, { get: () => from[key], enumerable: !(desc = __getOwnPropDesc(from, key)) || desc.enumerable });
  }
  return to;
};
var __toCommonJS = (mod) => __copyProps(__defProp({}, "__esModule", { value: true }), mod);

// src/index.ts
var index_exports = {};
__export(index_exports, {
  Attempt: () => Attempt,
  Branch: () => Branch,
  Variation: () => Variation,
  Woov: () => Woov,
  WoovError: () => WoovError,
  getTurnIndex: () => getTurnIndex,
  toolArguments: () => toolArguments
});
module.exports = __toCommonJS(index_exports);

// src/errors.ts
var WoovError = class extends Error {
  name = "WoovError";
  status;
  code;
  samples;
  /** On `branch_busy`, the branch that is live on the conversation. */
  id;
  constructor(status, message, code, samples, id) {
    super(message);
    this.status = status;
    this.code = code;
    this.samples = samples;
    this.id = id;
  }
};
function errorFromResponse(status, text2) {
  const fallback = `Woov answered ${status}.`;
  let body;
  try {
    body = JSON.parse(text2);
  } catch {
    return new WoovError(status, fallback);
  }
  const record = body;
  const error = record?.error;
  const samples = Array.isArray(record?.samples) ? record.samples : void 0;
  const id = typeof record?.id === "string" ? record.id : void 0;
  if (typeof error === "string") {
    return new WoovError(status, error, void 0, samples, id);
  }
  if (error && typeof error === "object") {
    const { message, type } = error;
    return new WoovError(
      status,
      typeof message === "string" ? message : fallback,
      typeof type === "string" ? type : void 0,
      samples,
      id
    );
  }
  return new WoovError(status, fallback);
}

// src/branch.ts
var PAGE_WAIT_SECONDS = 25;
var EMPTY_POLL_FLOOR_MS = 1e3;
var APPROVAL_POLL_MS = 2e3;
var APPROVAL_LIMIT_MS = 5 * 6e4;
var TERMINAL = /* @__PURE__ */ new Set(["done", "stopped", "failed"]);
function sleep(ms) {
  return new Promise((resolve) => setTimeout(resolve, ms));
}
function segment(id) {
  return encodeURIComponent(id);
}
function sameSet(a, b) {
  return a.length === b.length && new Set(a).size === a.length && a.every((id) => b.includes(id));
}
function isMessage(value) {
  return typeof value === "object" && value !== null && typeof value.role === "string";
}
var Stream = class {
  constructor(send, id, conversation, state) {
    this.send = send;
    this.id = id;
    this.conversation = conversation;
    this.state = state;
  }
  send;
  id;
  conversation;
  state;
  reason;
  fromTurn = null;
  maxAttempts = 0;
  fromResponseId = null;
  fromCapturedAt = null;
  prefix;
  approvals = [];
  rejections = [];
  variations = [];
  /** Every attempt in the order Woov opened it, across variations. */
  attempts = [];
  rows = /* @__PURE__ */ new Map();
  ended = false;
  failure;
  holds = 0;
  #after = 0;
  #pump;
  #waiters = [];
  #users;
  start() {
    if (this.#pump && !(this.ended && this.failure === void 0 && this.holds > 0)) return;
    this.ended = false;
    this.#pump = this.#run().catch((error) => {
      this.failure = error;
    }).finally(() => {
      this.ended = true;
      this.wake();
    });
  }
  terminal() {
    return TERMINAL.has(this.state);
  }
  check() {
    if (this.failure !== void 0) throw this.failure;
  }
  changed() {
    if (this.ended) return Promise.resolve();
    return new Promise((resolve) => this.#waiters.push(resolve));
  }
  wake() {
    const waiters = this.#waiters;
    this.#waiters = [];
    for (const resolve of waiters) resolve();
  }
  async until(condition, what) {
    const deadline = Date.now() + APPROVAL_LIMIT_MS;
    while (!condition()) {
      this.check();
      const left = deadline - Date.now();
      if (left <= 0) throw new Error(`${what} is still pending after five minutes.`);
      await Promise.race([this.changed(), sleep(Math.min(APPROVAL_POLL_MS, left))]);
    }
  }
  // A hold (an approval or a revert in flight) polls without waiting on
  // the server: a quiet running branch would otherwise hold the long poll
  // for its whole window while the approval has long been stored.
  async #run() {
    for (; ; ) {
      const started = Date.now();
      const page = await this.#page(this.#after, this.holds > 0 ? 0 : PAGE_WAIT_SECONDS);
      const rows = this.apply(page);
      this.wake();
      if (this.terminal() && rows === 0 && this.holds === 0) return;
      if (rows === 0) {
        const floor = this.terminal() || this.holds > 0 ? APPROVAL_POLL_MS : EMPTY_POLL_FLOOR_MS;
        const elapsed = Date.now() - started;
        if (elapsed < floor) await sleep(floor - elapsed);
      }
    }
  }
  #page(after, wait) {
    return this.send("GET", `/v1/branches/${segment(this.id)}`, { query: { after, wait } });
  }
  apply(page) {
    this.state = page.state;
    this.reason = page.reason;
    this.fromTurn = page.fromTurn;
    this.maxAttempts = page.attempts;
    this.fromResponseId = page.fromResponseId;
    this.fromCapturedAt = page.fromCapturedAt;
    if (page.prefix && !this.prefix) this.prefix = page.prefix;
    if (page.approvals) this.approvals = page.approvals;
    if (page.rejections) this.rejections = page.rejections;
    let rows = 0;
    for (const v of page.variations ?? []) {
      let variation = this.variations[v.index];
      if (!variation) {
        variation = new Variation(this, v.index);
        this.variations[v.index] = variation;
      }
      variation.reached = v.reached;
      for (const a of v.attempts) {
        let attempt = variation.attempts[a.index];
        if (!attempt) {
          attempt = new Attempt(this, v.index, a.index, a.parent);
          variation.attempts[a.index] = attempt;
          this.attempts.push(attempt);
          this.rows.set(attempt, []);
        }
        attempt.awaiting = a.awaiting;
        attempt.finishReason = a.finishReason;
        attempt.reached = a.reached;
        attempt.unchanged = a.unchanged;
        attempt.messageCount = a.messageCount;
        if (a.messages?.length) {
          this.rows.get(attempt).push(...a.messages);
          rows += a.messages.length;
        }
      }
    }
    if (rows > 0 && typeof page.next === "number") this.#after = page.next;
    return rows;
  }
  // The latest approval of a variation, by generation.
  approvalOf(variation) {
    let latest;
    for (const approval of this.approvals) {
      if (approval.variation === variation && (!latest || approval.generation > latest.generation)) latest = approval;
    }
    return latest;
  }
  // Puts an approval the server just answered in place of the one it had.
  take(approval) {
    this.approvals = [...this.approvals.filter((a) => a.generation !== approval.generation), approval].sort(
      (a, b) => a.generation - b.generation
    );
    this.wake();
  }
  takeRejection(rejection) {
    this.rejections = [...this.rejections.filter((r) => r.generation !== rejection.generation), rejection].sort(
      (a, b) => a.generation - b.generation
    );
    this.wake();
  }
  // The latest live verdict on a variation: an approval wins over a rejection.
  verdictOf(variation) {
    const live = (state) => state === "pending" || state === "stored" || state === "reverting";
    const approval = [...this.approvals].reverse().find((a) => a.variation === variation && live(a.state));
    if (approval) return { kind: "approval", generation: approval.generation };
    const rejection = [...this.rejections].reverse().find((r) => r.variation === variation && live(r.state));
    if (rejection) return { kind: "rejection", generation: rejection.generation };
    return void 0;
  }
  history(attempt) {
    const own = this.rows.get(attempt) ?? [];
    if (!attempt.parent) return [...this.prefix ?? [], ...own];
    const parent = this.variations[attempt.variation].attempts[attempt.parent.attempt];
    const base = parent ? this.history(parent).slice(0, attempt.parent.position) : this.prefix ?? [];
    return [...base, ...own];
  }
  // The original's user messages after the kept prefix, which the SDK sends
  // back in order when an attempt awaits the user.
  users() {
    this.#users ??= this.send("GET", `/v1/conversations/${segment(this.conversation)}`).then(
      (conversation) => conversation.messages.slice(this.prefix?.length ?? 0).filter((message) => message.role === "user").map(({ annotations: _annotations, ...message }) => message)
    );
    return this.#users;
  }
  // The approved attempt's history as served, from a fresh read of every page.
  async read(variation, attempt) {
    const own = /* @__PURE__ */ new Map();
    const parents = /* @__PURE__ */ new Map();
    let prefix = [];
    let after = 0;
    for (; ; ) {
      const page = await this.#page(after, 0);
      if (page.prefix) prefix = page.prefix;
      let rows = 0;
      for (const v of page.variations ?? []) {
        for (const a of v.attempts) {
          const key = `${v.index}:${a.index}`;
          parents.set(key, a.parent);
          const list = own.get(key) ?? [];
          list.push(...a.messages ?? []);
          own.set(key, list);
          rows += a.messages?.length ?? 0;
        }
      }
      if (rows === 0 || typeof page.next !== "number" || page.next <= after) break;
      after = page.next;
    }
    const historyOf = (index) => {
      const key = `${variation}:${index}`;
      const parent = parents.get(key);
      const base = parent ? historyOf(parent.attempt).slice(0, parent.position) : prefix;
      return [...base, ...own.get(key) ?? []];
    };
    return historyOf(attempt);
  }
};
var Branch = class {
  #stream;
  /** From the POST that made it, or from a stored id with the first page already read (`woov.branch(id)`). */
  constructor(send, started, page) {
    this.#stream = new Stream(send, started.id, started.conversation, started.state);
    if (page) this.#stream.apply(page);
  }
  get id() {
    return this.#stream.id;
  }
  get conversation() {
    return this.#stream.conversation;
  }
  get state() {
    return this.#stream.state;
  }
  get reason() {
    return this.#stream.reason;
  }
  /** The first turn Woov redoes; null until decided. */
  get fromTurn() {
    return this.#stream.fromTurn;
  }
  /** Tries per variation. */
  get maxAttempts() {
    return this.#stream.maxAttempts;
  }
  get fromResponseId() {
    return this.#stream.fromResponseId;
  }
  get fromCapturedAt() {
    return this.#stream.fromCapturedAt;
  }
  /** The kept messages before `fromTurn`, once served. */
  get prefix() {
    return this.#stream.prefix;
  }
  /** Every approval of the branch so far, in order. */
  get approvals() {
    return [...this.#stream.approvals];
  }
  /** Every rejection of the branch so far, in order. */
  get rejections() {
    return [...this.#stream.rejections];
  }
  /** The attempts grouped by variation, once Woov has decided how many variations to write; empty when it found nothing to correct. */
  get variations() {
    return this.#variations();
  }
  async #variations() {
    const stream = this.#stream;
    stream.start();
    for (; ; ) {
      stream.check();
      if (stream.variations.length > 0 || stream.terminal() || stream.ended) return [...stream.variations];
      await stream.changed();
    }
  }
  /** The attempts in the order Woov opens them, across variations; each one is iterated for its messages. */
  async *[Symbol.asyncIterator]() {
    const stream = this.#stream;
    stream.start();
    let yielded = 0;
    for (; ; ) {
      stream.check();
      const next = stream.attempts[yielded];
      if (next) {
        yielded += 1;
        yield next;
        continue;
      }
      if (stream.ended) return;
      await stream.changed();
    }
  }
  /**
   * Approves one attempt and resolves with its history once stored. The first
   * approval on a branch replaces the conversation, every later one lands a
   * new conversation beside it; the branch runs on either way.
   */
  async approve(target, attempt) {
    const stream = this.#stream;
    const body = target instanceof Attempt ? { variation: target.variation, attempt: target.index } : attempt === void 0 ? { variation: target } : { variation: target, attempt };
    const started = await stream.send("POST", `/v1/branches/${segment(stream.id)}/approve`, { json: body });
    stream.state = started.state;
    stream.take(started.approval);
    const generation = started.approval.generation;
    const current = () => stream.approvals.find((a) => a.generation === generation) ?? started.approval;
    stream.holds += 1;
    try {
      stream.start();
      await stream.until(() => current().state !== "pending", "The approval");
    } finally {
      stream.holds -= 1;
    }
    const approval = current();
    if (approval.state === "refused") {
      throw new WoovError(409, `The correction was refused: ${approval.reason ?? "unknown"}.`, approval.reason);
    }
    const messages = await stream.read(approval.variation, approval.attempt);
    return { variation: approval.variation, attempt: approval.attempt, kind: approval.kind, conversation: approval.conversation, messages };
  }
  /**
   * Rejects an attempt, by default the variation's reached one: it trains as
   * a negative, under your rating and comment, and while tries remain the
   * teacher reads the comment and tries the variation again. Awaited inside
   * the loop, the retry arrives in the same loop; a branch that had ended is
   * started again for it, so a review that finishes later re-opens it with
   * `woov.branch(id)`. Resolves once the negatives are stored.
   */
  async reject(target, options = {}) {
    const stream = this.#stream;
    const body = target instanceof Attempt ? { variation: target.variation, attempt: target.index } : options.attempt === void 0 ? { variation: target } : { variation: target, attempt: options.attempt };
    if (options.rating !== void 0) body.rating = options.rating;
    if (options.comment !== void 0) body.comment = options.comment;
    const answered = await stream.send("POST", `/v1/branches/${segment(stream.id)}/reject`, { json: body });
    stream.state = answered.state;
    stream.takeRejection(answered.rejection);
    const generation = answered.rejection.generation;
    const current = () => stream.rejections.find((r) => r.generation === generation) ?? answered.rejection;
    stream.holds += 1;
    try {
      stream.start();
      await stream.until(() => current().state !== "pending", "The rejection");
    } finally {
      stream.holds -= 1;
    }
    const rejection = current();
    if (rejection.state === "refused") {
      throw new WoovError(409, `The rejection was refused: ${rejection.reason ?? "unknown"}.`, rejection.reason);
    }
    return rejection;
  }
  /** Undoes a variation's verdict, its approval or else its rejection, and resolves once Woov has put things back; any time, no deadline. */
  async revert(target) {
    const stream = this.#stream;
    const variation = target instanceof Attempt ? target.variation : target;
    const verdict = stream.verdictOf(variation);
    if (verdict?.kind === "rejection") {
      const answered2 = await stream.send(
        "DELETE",
        `/v1/branches/${segment(stream.id)}/rejections/${variation}`
      );
      stream.state = answered2.state;
      stream.takeRejection(answered2.rejection);
      if (answered2.rejection.state === "reverted" || answered2.rejection.state === "refused") return;
      await this.#hold(() => stream.rejections.find((r) => r.generation === answered2.rejection.generation)?.state === "reverted");
      return;
    }
    const answered = await stream.send(
      "DELETE",
      `/v1/branches/${segment(stream.id)}/approvals/${variation}`
    );
    stream.state = answered.state;
    stream.take(answered.approval);
    if (answered.approval.state === "reverted" || answered.approval.state === "refused") return;
    await this.#hold(() => stream.approvals.find((a) => a.generation === answered.approval.generation)?.state === "reverted");
  }
  async #hold(reverted) {
    const stream = this.#stream;
    stream.holds += 1;
    try {
      stream.start();
      await stream.until(reverted, "The revert");
    } finally {
      stream.holds -= 1;
    }
  }
  /** Stops the branch: nothing more is generated, and every approval stays as it is. */
  async stop() {
    const stream = this.#stream;
    const stopped = await stream.send("DELETE", `/v1/branches/${segment(stream.id)}`);
    stream.state = stopped.state;
    stream.wake();
  }
};
var Variation = class {
  index;
  reached = null;
  /** The attempts so far, in order. */
  attempts = [];
  #stream;
  constructor(stream, index) {
    this.#stream = stream;
    this.index = index;
  }
  // No more attempts come once one reached the goal, the tries ran out, or
  // the branch ended.
  complete() {
    const attempts = this.attempts;
    const last = attempts[attempts.length - 1];
    if (!last || !attempts.every((attempt) => attempt.closed())) return false;
    return this.reached !== null || last.reached === true || attempts.length >= this.#stream.maxAttempts;
  }
  async *[Symbol.asyncIterator]() {
    const stream = this.#stream;
    stream.start();
    let yielded = 0;
    for (; ; ) {
      stream.check();
      const next = this.attempts[yielded];
      if (next) {
        yielded += 1;
        yield next;
        continue;
      }
      if (stream.ended || this.complete()) return;
      await stream.changed();
    }
  }
};
var Attempt = class {
  index;
  parent;
  /** The variation this attempt belongs to, by index. */
  variation;
  /** What the app owes the attempt, or null. */
  awaiting = null;
  finishReason = null;
  reached = null;
  unchanged = false;
  /** The attempt's messages so far, across every page. */
  messageCount = 0;
  #stream;
  #served = 0;
  #sdkAnsweredAt = null;
  #appAnsweredAt = null;
  constructor(stream, variation, index, parent) {
    this.#stream = stream;
    this.variation = variation;
    this.index = index;
    this.parent = parent;
  }
  closed() {
    return this.finishReason !== null && (this.#stream.rows.get(this)?.length ?? 0) >= this.messageCount;
  }
  #drained() {
    return (this.#stream.rows.get(this)?.length ?? 0) >= this.messageCount;
  }
  async *[Symbol.asyncIterator]() {
    const stream = this.#stream;
    stream.start();
    for (; ; ) {
      stream.check();
      const rows = stream.rows.get(this) ?? [];
      const next = rows[this.#served];
      if (next) {
        this.#served += 1;
        yield next;
        continue;
      }
      if (stream.ended || this.closed()) return;
      if (this.awaiting?.kind === "user" && this.#drained() && this.#sdkAnsweredAt !== this.messageCount && this.#appAnsweredAt !== this.messageCount) {
        this.#sdkAnsweredAt = this.messageCount;
        await this.#replayUser();
        continue;
      }
      await stream.changed();
    }
  }
  async #replayUser() {
    const users = await this.#stream.users();
    const prefix = this.#stream.prefix?.length ?? 0;
    const sent = this.#stream.history(this).slice(prefix).filter((message) => message.role === "user").length;
    const next = users[sent];
    try {
      await this.#post(next ? { messages: [next] } : { done: true });
    } catch (error) {
      if (error instanceof WoovError && error.code === "not_awaiting") return;
      throw error;
    }
  }
  /**
   * Answers what the attempt awaits: the pending calls' results, or the next
   * user message. Results Woov already holds for this attempt, as on a
   * re-opened branch replaying its messages, are not sent again.
   */
  async send(answer) {
    if (!this.awaiting && this.#holds(answer)) return;
    const messages = this.#shape(answer);
    this.#appAnsweredAt = this.messageCount;
    try {
      await this.#post({ messages });
    } catch (error) {
      this.#appAnsweredAt = null;
      throw error;
    }
  }
  /** Ends an attempt that awaits a user message. */
  async end() {
    if (this.awaiting?.kind !== "user") throw new TypeError("Only an attempt that awaits a user message can be ended.");
    this.#appAnsweredAt = this.messageCount;
    try {
      await this.#post({ done: true });
    } catch (error) {
      this.#appAnsweredAt = null;
      throw error;
    }
  }
  // Only a drained attempt that awaits nothing can hold the answer already:
  // anything in flight is a real re-send and gets the server's refusal.
  #holds(answer) {
    if (!this.#drained() || !Array.isArray(answer) || answer.length === 0) return false;
    const held = new Set(
      (this.#stream.rows.get(this) ?? []).filter((m) => m.role === "tool" && m.tool_call_id).map((m) => m.tool_call_id)
    );
    return answer.every((item) => typeof item === "object" && item !== null && held.has(item.tool_call_id));
  }
  #shape(answer) {
    const awaiting = this.awaiting;
    if (!awaiting) throw new TypeError("The attempt awaits nothing.");
    if (awaiting.kind === "user") {
      const message = Array.isArray(answer) ? answer.length === 1 ? answer[0] : void 0 : answer;
      if (!isMessage(message) || message.role !== "user") {
        throw new TypeError("The attempt awaits one user message.");
      }
      return [message];
    }
    if (!Array.isArray(answer)) throw new TypeError("The attempt awaits the results of its tool calls, as an array.");
    const pending = awaiting.pending;
    const results = answer.map((item, position) => {
      if (typeof item === "string") {
        if (answer.length !== pending.length) {
          throw new TypeError(`${pending.length} tool call(s) are pending, and ${answer.length} string result(s) were given.`);
        }
        return { role: "tool", tool_call_id: pending[position], content: item };
      }
      const id = item.tool_call_id;
      const content = item.content;
      if (typeof id !== "string" || typeof content !== "string" && !Array.isArray(content)) {
        throw new TypeError("A tool result is { tool_call_id, content } or a string.");
      }
      return { role: "tool", tool_call_id: id, content };
    });
    const ids = results.map((result) => result.tool_call_id);
    if (!sameSet(ids, pending)) {
      throw new TypeError(`The attempt awaits results for ${pending.join(", ")}, and got ${ids.join(", ") || "none"}.`);
    }
    return results;
  }
  #post(body) {
    return this.#stream.send("POST", `/v1/branches/${segment(this.#stream.id)}/messages`, {
      json: { variation: this.variation, attempt: this.index, ...body }
    });
  }
};

// src/client.ts
var BASE_URL = "https://woov.net";
var PENDING_RETRY_MS = 1e4;
var PENDING_RETRY_LIMIT_MS = 5 * 6e4;
var Woov = class {
  datasets;
  conversations;
  branches;
  #send;
  constructor({ adminKey, fetch }) {
    if (!adminKey) {
      throw new Error("An adminKey is required. The SDK runs on your server; a browser or desktop app calls your own API.");
    }
    const send = createSend(adminKey, fetch ?? ((url, init) => globalThis.fetch(url, init)));
    this.#send = send;
    this.datasets = {
      create: (name, options = {}) => send("POST", "/v1/datasets", { json: { name, ...options } }),
      list: () => send("GET", "/v1/datasets"),
      get: (datasetId) => send("GET", `/v1/datasets/${segment2(datasetId)}`),
      upload: (datasetId, samples) => send("POST", `/v1/datasets/${segment2(datasetId)}/samples`, { ndjson: samples }),
      uploadStatus: (datasetId, batchId) => send("GET", `/v1/datasets/${segment2(datasetId)}/uploads/${segment2(batchId)}`)
    };
    this.conversations = {
      get: (conversationId) => send("GET", `/v1/conversations/${segment2(conversationId)}`),
      list: (datasetId, options = {}) => send("GET", `/v1/datasets/${segment2(datasetId)}/conversations`, { query: { ...options } })
    };
    this.branches = {
      list: (options = {}) => send("GET", "/v1/branches", { query: { ...options } })
    };
  }
  annotate(conversationId, annotation) {
    return this.#send("POST", `/v1/conversations/${segment2(conversationId)}/annotations`, {
      json: annotation
    });
  }
  annotationStatus(conversationId, annotationId) {
    return this.#send(
      "GET",
      `/v1/conversations/${segment2(conversationId)}/annotations/${segment2(annotationId)}`
    );
  }
  retract(conversationId, annotationId) {
    return this.#send(
      "DELETE",
      `/v1/conversations/${segment2(conversationId)}/annotations/${segment2(annotationId)}`
    );
  }
  /** Names a history your app holds: the id of the conversation it is, or will be once stored. */
  async conversation(datasetId, messages) {
    const named = await this.#send("POST", `/v1/datasets/${segment2(datasetId)}/conversations`, {
      json: { messages }
    });
    return named.conversationId;
  }
  /** Has Woov correct the conversation on a branch, retrying while its latest call is still being stored. */
  /** Re-opens a branch from its id, as `optimize` returned it; the loops read it from the start. */
  async branch(id) {
    const page = await this.#send("GET", `/v1/branches/${segment2(id)}`, { query: { after: 0, wait: 0 } });
    return new Branch(this.#send, { id: page.id, state: page.state, conversation: page.conversation }, page);
  }
  async optimize(conversationId, options = {}) {
    const deadline = Date.now() + PENDING_RETRY_LIMIT_MS;
    for (; ; ) {
      try {
        const started = await this.#send(
          "POST",
          `/v1/conversations/${segment2(conversationId)}/branches`,
          { json: options }
        );
        return new Branch(this.#send, started);
      } catch (error) {
        const pending = error instanceof WoovError && error.code === "conversation_pending";
        if (!pending || Date.now() + PENDING_RETRY_MS > deadline) throw error;
        await sleep(PENDING_RETRY_MS);
      }
    }
  }
};
function createSend(adminKey, fetch) {
  return async (method, path, { query, json: json2, ndjson } = {}) => {
    const headers = { "X-Woov-Secret": adminKey };
    let body;
    if (json2 !== void 0) {
      headers["Content-Type"] = "application/json";
      body = JSON.stringify(json2);
    } else if (ndjson !== void 0) {
      headers["Content-Type"] = "application/x-ndjson";
      body = ndjson.map((line) => JSON.stringify(line) + "\n").join("");
    }
    const response = await fetch(BASE_URL + path + search(query), { method, headers, body });
    const text2 = await response.text();
    if (!response.ok) throw errorFromResponse(response.status, text2);
    return text2 ? JSON.parse(text2) : void 0;
  };
}
function segment2(id) {
  return encodeURIComponent(id);
}
function search(query = {}) {
  const params = new URLSearchParams();
  for (const [key, value] of Object.entries(query)) {
    if (value === void 0) continue;
    params.set(key, value instanceof Date ? value.toISOString() : String(value));
  }
  const string = params.toString();
  return string ? `?${string}` : "";
}

// src/turns.ts
var RESPONSES_TEXT_PARTS = /* @__PURE__ */ new Set(["input_text", "output_text", "refusal", "summary_text"]);
var ANTHROPIC_BLOCKS = /* @__PURE__ */ new Set(["tool_use", "tool_result", "thinking", "redacted_thinking"]);
function getTurnIndex(history, message) {
  const position = positionOf(history, message);
  const turn = turnIndexes(history)[position];
  if (turn == null) throw new RangeError(`The message at position ${position} is not part of a reply.`);
  return turn;
}
function positionOf(history, message) {
  if (typeof message === "number") {
    if (!Number.isInteger(message) || message < 0 || message >= history.length) {
      throw new RangeError(`Position ${message} is not in the history.`);
    }
    return message;
  }
  let found = positions(history, (item) => item === message);
  if (found.length === 0) {
    const key = json(message);
    found = positions(history, (item) => json(item) === key);
  }
  if (found.length > 1) {
    throw new RangeError(
      `The message is ambiguous: it is at positions ${found.join(", ")} of the history. Pass its position instead.`
    );
  }
  const [position] = found;
  if (position === void 0) throw new RangeError("The message is not in the history.");
  return position;
}
function positions(history, matches) {
  return history.flatMap((item, position) => matches(item) ? [position] : []);
}
function json(value) {
  return JSON.stringify(
    value,
    (_, part) => part !== null && typeof part === "object" && !Array.isArray(part) ? Object.fromEntries(Object.entries(part).sort(([a], [b]) => a < b ? -1 : 1)) : part
  );
}
function turnIndexes(history) {
  const kindOf = format(history);
  const turns = [];
  let turn = -1;
  let afterAssistant = false;
  for (const item of history) {
    const kind = kindOf(fields(item));
    if (kind === "reply" || kind === "calls") {
      if (!(kind === "calls" && afterAssistant)) turn++;
      afterAssistant = true;
      turns.push(turn);
    } else {
      if (kind === "other") afterAssistant = false;
      turns.push(null);
    }
  }
  return turns;
}
function format(history) {
  if (history.some((item) => Array.isArray(fields(item).parts))) return geminiKind;
  if (history.some((item) => typeof fields(item).type === "string")) return responsesKind;
  const anthropic = history.some((item) => {
    const { content } = fields(item);
    return Array.isArray(content) && content.some((block) => {
      const { type } = fields(block);
      return typeof type === "string" && ANTHROPIC_BLOCKS.has(type);
    });
  });
  return anthropic ? anthropicKind : chatKind;
}
function chatKind(message) {
  if (message.role !== "assistant") return "other";
  const calls = message.tool_calls;
  return Array.isArray(calls) && calls.length > 0 && text(message.content).trim() === "" ? "calls" : "reply";
}
function responsesKind(item) {
  switch (item.type) {
    case "function_call":
    case "custom_tool_call":
      return "calls";
    case "function_call_output":
    case "custom_tool_call_output":
      return "other";
    case "reasoning":
      return "none";
  }
  if (typeof item.role !== "string" || item.role === "" || !hasContent(item.content)) return "none";
  return item.role === "assistant" ? "reply" : "other";
}
function geminiKind(content) {
  let text2 = "";
  let carries = false;
  let calls = false;
  for (const raw of Array.isArray(content.parts) ? content.parts : []) {
    const part = fields(raw);
    if (part.thought) continue;
    if (typeof part.text === "string" && part.text !== "") text2 += part.text;
    else if (part.functionCall != null) calls = true;
    else if (part.inlineData == null && part.functionResponse == null) continue;
    carries = true;
  }
  if (!carries) return "none";
  if (content.role !== "model") return "other";
  return calls && text2.trim() === "" ? "calls" : "reply";
}
function anthropicKind(message) {
  if (message.role !== "user" && message.role !== "assistant") return "none";
  let text2 = "";
  let carries = false;
  let calls = false;
  const blocks = typeof message.content === "string" ? [{ type: "text", text: message.content }] : message.content;
  for (const raw of Array.isArray(blocks) ? blocks : []) {
    const block = fields(raw);
    if (block.type === "thinking" || block.type === "redacted_thinking") continue;
    if (block.type === "text") {
      if (typeof block.text !== "string" || block.text === "") continue;
      text2 += block.text;
    } else if (block.type === "tool_use") {
      calls = true;
    }
    carries = true;
  }
  if (!carries) return "none";
  if (message.role !== "assistant") return "other";
  return calls && text2.trim() === "" ? "calls" : "reply";
}
function text(content) {
  if (typeof content === "string") return content;
  if (!Array.isArray(content)) return "";
  return content.map((part) => fields(part).text).filter((part) => typeof part === "string").join("");
}
function hasContent(content) {
  if (typeof content === "string") return content !== "";
  if (!Array.isArray(content)) return false;
  return content.some((raw) => {
    const part = fields(raw);
    if (typeof part.type === "string" && RESPONSES_TEXT_PARTS.has(part.type)) {
      return typeof part.text === "string" && part.text !== "";
    }
    return true;
  });
}
function fields(item) {
  return typeof item === "object" && item !== null ? item : {};
}

// src/tools.ts
function toolArguments(call) {
  const raw = call.function.arguments;
  if (typeof raw !== "string") return raw;
  const parsed = raw.trim() === "" ? {} : JSON.parse(raw);
  if (typeof parsed !== "object" || parsed === null || Array.isArray(parsed)) {
    throw new TypeError(`The arguments of ${call.function.name} are not a JSON object.`);
  }
  return parsed;
}
// Annotate the CommonJS export names for ESM import in node:
0 && (module.exports = {
  Attempt,
  Branch,
  Variation,
  Woov,
  WoovError,
  getTurnIndex,
  toolArguments
});
