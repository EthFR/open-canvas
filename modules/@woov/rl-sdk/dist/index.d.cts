interface ErrorBody {
    error: {
        message: string;
        type: string;
    };
}
/**
 * A tool call on an assistant message, in the OpenAI shape. On a branch's
 * messages `arguments` is the JSON text the model wrote; on a stored
 * conversation and in a sample it is the parsed object. `toolArguments`
 * reads either.
 */
interface ToolCall {
    id: string;
    type?: "function";
    function: {
        name: string;
        arguments: string | Record<string, unknown>;
    };
}
interface Message {
    role: "system" | "user" | "assistant" | "tool";
    content?: string | object[] | null;
    reasoning_content?: string;
    tool_calls?: ToolCall[];
    tool_call_id?: string;
}
type Reasoning = {
    replace: string;
    adjust?: never;
} | {
    adjust: string;
    replace?: never;
};
interface RatingAnnotation {
    /** 0 to 1: above 0.6 a good example, below 0.4 a bad one, and 0.4 to 0.6 discards the turn. */
    rating: number;
    comment?: string;
    reasoning?: never;
}
interface ReasoningAnnotation {
    reasoning: Reasoning;
    comment?: string;
    rating?: never;
}
interface NoteAnnotation {
    comment: string;
    rating?: never;
    reasoning?: never;
}
type AnnotationUnion = RatingAnnotation | ReasoningAnnotation | NoteAnnotation;
type Annotate = AnnotationUnion & {
    turnIndex: number;
};
type AnnotationState = "pending" | "resolved" | "unresolvable" | "retracted";
type Annotation = Annotate & {
    id: string;
    state: AnnotationState;
};
interface AnnotateResult {
    annotationId: string;
    state: AnnotationState;
}
interface AnnotationStatus {
    state: AnnotationState;
    cause?: "dataset_not_live" | "playground_withheld" | "turn_out_of_range" | "step_replaced";
}
interface CompletionMessage extends Message {
    annotations?: AnnotationUnion[];
}
interface Sample {
    prompt: Message[];
    completion: CompletionMessage[];
}
interface Dataset {
    id: string;
    name: string;
    description: string | null;
    prompts: number;
    origin: "capture" | "upload";
    preferences: number;
    pendingSamples: number;
}
interface DatasetSummary {
    id: string;
    name: string;
    description: string | null;
    prompts: number;
    origin: "capture" | "upload";
    preferences: number;
}
interface CreateDatasetOptions {
    description?: string;
}
interface Duplicate {
    sample: number;
    of: number | "stored";
}
type RejectionCause = "no_completion" | "prompt_ends_in_assistant" | "prompt_too_short" | "tool_arguments_invalid" | "annotation_misplaced" | "annotation_kind" | "sample_too_large" | "sample_invalid" | "annotation_invalid";
interface Rejection {
    sample: number;
    cause: RejectionCause;
}
type StatusRejectionCause = RejectionCause | "dataset_not_live" | "images_not_allowed" | "image_unfetchable" | "image_shape_unknown" | "image_store_failed" | "images_deferred" | "untrainable" | "empty" | "open_failed_quarantined" | "redaction_timeout";
interface StatusRejection {
    sample: number;
    cause: StatusRejectionCause;
}
interface UploadResult {
    batchId: string;
    accepted: number;
    duplicates: Duplicate[];
    dataset: Dataset;
}
interface UploadRefusal {
    error: string;
    samples: Rejection[];
}
interface UploadStatus {
    accepted: number;
    stored: number;
    pending: number;
    duplicates: number;
    promptsOwnedElsewhere: number;
    conversations: {
        sample: number;
        conversationId: string;
    }[];
    rejected: StatusRejection[];
}
interface BranchedFrom {
    conversationId: string;
    turnIndex: number | null;
}
interface ConversationSummary {
    conversationId: string;
    updatedAt: string;
    branchedFrom: BranchedFrom | null;
}
interface ConversationList {
    conversations: ConversationSummary[];
    nextCursor: string | null;
}
interface ListConversationsOptions {
    q?: string;
    updatedAfter?: string | Date;
    rated?: "good" | "bad" | "any" | "none";
    source?: "served" | "uploaded";
    cursor?: string;
    limit?: number;
}
interface ConversationMessage extends Message {
    annotations?: Annotation[];
}
interface Conversation {
    conversationId: string;
    datasetId: string | null;
    messages: ConversationMessage[];
    annotations: Annotation[];
    branchedFrom: BranchedFrom | null;
}
/** A chat message as your provider's SDK types it, in the OpenAI shape; Woov checks the rest. */
type ChatMessageLike = {
    role: string;
    content?: unknown;
    tool_calls?: readonly unknown[] | null;
    tool_call_id?: unknown;
    reasoning_content?: unknown;
    name?: unknown;
};
/** What `conversation()` answers: the id a history has, or will have once stored. */
interface NamedConversation {
    conversationId: string;
    /** The turn the history ends on, when Woov stores it already. */
    turnIndex?: number;
    stored: boolean;
}
type GuidancePart = {
    type: "text";
    text: string;
} | {
    type: "image_url";
    image_url: {
        url: string;
    };
};
interface BranchOptions {
    /** What should have happened. Without it Woov reviews the conversation itself. */
    guidance?: string | GuidancePart[];
    /** How many versions to write, 1 to 10. Without it Woov chooses 1 to 5. */
    variations?: number;
    /** Tries per variation, 1 to 5. Defaults to 3. */
    attempts?: number;
    /** The turn the guidance was written after. */
    turnIndex?: number;
    /** One of your trained models' ids, the student: it writes each turn under Woov's correction. */
    student?: string;
}
type BranchState = "running" | "done" | "stopped" | "failed";
type BranchReason = "no_correction" | "unavailable" | "abandoned" | "images_unreadable" | "images_not_allowed";
type FinishReason = "stop" | "length" | "failed" | "abandoned";
type Awaiting = {
    kind: "tool_results";
    pending: string[];
} | {
    kind: "user";
    pending?: never;
};
interface AttemptParent {
    attempt: number;
    position: number;
}
type ApprovalState = "pending" | "stored" | "reverting" | "reverted" | "refused";
type ApprovalRefusal = "duplicate" | "conversation_retired" | StatusRejectionCause;
/** `replacement` replaces the conversation under its id; `sample` lands a new conversation beside it. */
type ApprovalKind = "replacement" | "sample";
/** One rejection of a branch's attempt: it trains as a negative, and the teacher tries the variation again while tries remain. */
interface AttemptRejection {
    /** The verdict's number on the branch, from 1, shared with the approvals. */
    generation: number;
    variation: number;
    attempt: number;
    /** How strongly the model learns to avoid it, below 0.4. */
    rating: number;
    /** Your words, which the teacher read for its next try. */
    comment?: string;
    /** Whether the teacher tries the variation again: false once tries ran out, on a stopped branch, or when a newer branch runs on the conversation. */
    retry: boolean;
    state: ApprovalState;
    reason?: ApprovalRefusal;
}
/** What `reject` takes beside the variant. */
interface RejectOptions {
    /** With a variation number, the attempt to reject; the reached one without it. Ignored with an `Attempt`. */
    attempt?: number;
    /** 0 to below 0.4; 0.2 without it. 0 is the strongest. */
    rating?: number;
    /** Why, in your words; the teacher reads it for the next try. At most 2,000 characters. */
    comment?: string;
}
/** One approval of a branch: the first on a branch is the replacement, every later one a sample. */
interface Approval {
    /** The approval's number on the branch, from 1. */
    generation: number;
    variation: number;
    attempt: number;
    kind: ApprovalKind;
    state: ApprovalState;
    reason?: ApprovalRefusal;
    /** The conversation it lands: the branch's own for a replacement, a new id for a sample. */
    conversation: string;
}
/** An attempt as the branch read serves it, without its messages. */
interface AttemptSummary {
    index: number;
    parent: AttemptParent | null;
    awaiting: Awaiting | null;
    finishReason: FinishReason | null;
    reached: boolean | null;
    unchanged: boolean;
    messageCount: number;
}
interface VariationSummary {
    index: number;
    reached: boolean | null;
    attempts: AttemptSummary[];
}
/** A branch as the list serves it: the read without its messages. */
interface BranchSummary {
    id: string;
    conversation: string;
    state: BranchState;
    reason?: BranchReason;
    fromTurn: number | null;
    attempts: number;
    fromResponseId: string | null;
    fromCapturedAt: string | null;
    variations: VariationSummary[];
    approvals: Approval[];
    rejections: AttemptRejection[];
}
interface BranchList {
    branches: BranchSummary[];
}
interface ListBranchesOptions {
    dataset?: string;
    state?: BranchState;
    limit?: number;
}
/** A tool call's result, for `attempt.send`: the call's `id` and what your tool returned, as text or as content parts. */
interface ToolResult {
    tool_call_id: string;
    content: string | object[];
}
/** What `approve` resolves with: the approval and the approved attempt's history as Woov stored it. */
interface ApprovedAttempt {
    variation: number;
    attempt: number;
    kind: ApprovalKind;
    conversation: string;
    messages: Message[];
}

interface AttemptPage extends AttemptSummary {
    messages?: Message[];
}
interface VariationPage extends VariationSummary {
    attempts: AttemptPage[];
}
interface BranchPage extends BranchSummary {
    prefix?: Message[];
    variations: VariationPage[];
    next?: number;
}
type Page = BranchPage;
interface BranchStarted {
    id: string;
    state: BranchState;
    conversation: string;
}
/**
 * What `attempt.send` takes. After a reply with tool calls, their results:
 * `{ tool_call_id, content }` objects, OpenAI tool messages (`role: "tool"`),
 * or plain strings in the order of `attempt.awaiting.pending`. After a reply
 * without tool calls, one user message of your own.
 */
type Answer = Message | readonly (ToolResult | Message | string)[];
declare class Stream {
    #private;
    readonly send: Send;
    readonly id: string;
    readonly conversation: string;
    state: BranchState;
    reason: BranchReason | undefined;
    fromTurn: number | null;
    maxAttempts: number;
    fromResponseId: string | null;
    fromCapturedAt: string | null;
    prefix: Message[] | undefined;
    approvals: Approval[];
    rejections: AttemptRejection[];
    readonly variations: Variation[];
    /** Every attempt in the order Woov opened it, across variations. */
    readonly attempts: Attempt[];
    readonly rows: Map<Attempt, Message[]>;
    ended: boolean;
    failure: unknown;
    holds: number;
    constructor(send: Send, id: string, conversation: string, state: BranchState);
    start(): void;
    terminal(): boolean;
    check(): void;
    changed(): Promise<void>;
    wake(): void;
    until(condition: () => boolean, what: string): Promise<void>;
    apply(page: Page): number;
    approvalOf(variation: number): Approval | undefined;
    take(approval: Approval): void;
    takeRejection(rejection: AttemptRejection): void;
    verdictOf(variation: number): {
        kind: "approval";
        generation: number;
    } | {
        kind: "rejection";
        generation: number;
    } | undefined;
    history(attempt: Attempt): Message[];
    users(): Promise<Message[]>;
    read(variation: number, attempt: number): Promise<Message[]>;
}
declare class Branch implements AsyncIterable<Attempt> {
    #private;
    /** From the POST that made it, or from a stored id with the first page already read (`woov.branch(id)`). */
    constructor(send: Send, started: BranchStarted, page?: BranchPage);
    get id(): string;
    get conversation(): string;
    get state(): BranchState;
    get reason(): BranchReason | undefined;
    /** The first turn Woov redoes; null until decided. */
    get fromTurn(): number | null;
    /** Tries per variation. */
    get maxAttempts(): number;
    get fromResponseId(): string | null;
    get fromCapturedAt(): string | null;
    /** The kept messages before `fromTurn`, once served. */
    get prefix(): Message[] | undefined;
    /** Every approval of the branch so far, in order. */
    get approvals(): Approval[];
    /** Every rejection of the branch so far, in order. */
    get rejections(): AttemptRejection[];
    /** The attempts grouped by variation, once Woov has decided how many variations to write; empty when it found nothing to correct. */
    get variations(): Promise<Variation[]>;
    /** The attempts in the order Woov opens them, across variations; each one is iterated for its messages. */
    [Symbol.asyncIterator](): AsyncIterator<Attempt>;
    /**
     * Approves one attempt and resolves with its history once stored. The first
     * approval on a branch replaces the conversation, every later one lands a
     * new conversation beside it; the branch runs on either way.
     */
    approve(target: Attempt | number, attempt?: number): Promise<ApprovedAttempt>;
    /**
     * Rejects an attempt, by default the variation's reached one: it trains as
     * a negative, under your rating and comment, and while tries remain the
     * teacher reads the comment and tries the variation again. Awaited inside
     * the loop, the retry arrives in the same loop; a branch that had ended is
     * started again for it, so a review that finishes later re-opens it with
     * `woov.branch(id)`. Resolves once the negatives are stored.
     */
    reject(target: Attempt | number, options?: RejectOptions): Promise<AttemptRejection>;
    /** Undoes a variation's verdict, its approval or else its rejection, and resolves once Woov has put things back; any time, no deadline. */
    revert(target: Attempt | number): Promise<void>;
    /** Stops the branch: nothing more is generated, and every approval stays as it is. */
    stop(): Promise<void>;
}
declare class Variation implements AsyncIterable<Attempt> {
    #private;
    readonly index: number;
    reached: boolean | null;
    /** The attempts so far, in order. */
    readonly attempts: Attempt[];
    constructor(stream: Stream, index: number);
    complete(): boolean;
    [Symbol.asyncIterator](): AsyncIterator<Attempt>;
}
declare class Attempt implements AsyncIterable<Message> {
    #private;
    readonly index: number;
    readonly parent: AttemptParent | null;
    /** The variation this attempt belongs to, by index. */
    readonly variation: number;
    /** What the app owes the attempt, or null. */
    awaiting: Awaiting | null;
    finishReason: FinishReason | null;
    reached: boolean | null;
    unchanged: boolean;
    /** The attempt's messages so far, across every page. */
    messageCount: number;
    constructor(stream: Stream, variation: number, index: number, parent: AttemptParent | null);
    closed(): boolean;
    [Symbol.asyncIterator](): AsyncIterator<Message>;
    /**
     * Answers what the attempt awaits: the pending calls' results, or the next
     * user message. Results Woov already holds for this attempt, as on a
     * re-opened branch replaying its messages, are not sent again.
     */
    send(answer: Answer): Promise<void>;
    /** Ends an attempt that awaits a user message. */
    end(): Promise<void>;
}

type Fetch = (url: string, init: {
    method: string;
    headers: Record<string, string>;
    body?: string;
}) => Promise<{
    ok: boolean;
    status: number;
    text(): Promise<string>;
}>;
interface WoovOptions {
    /** Your Admin key. Required: the SDK runs on your server, never in the app you ship. */
    adminKey: string | undefined;
    fetch?: Fetch;
}
interface Datasets {
    create(name: string, options?: CreateDatasetOptions): Promise<Dataset>;
    list(): Promise<DatasetSummary[]>;
    get(datasetId: string): Promise<Dataset>;
    upload(datasetId: string, samples: Sample[]): Promise<UploadResult>;
    uploadStatus(datasetId: string, batchId: string): Promise<UploadStatus>;
}
interface Conversations {
    get(conversationId: string): Promise<Conversation>;
    list(datasetId: string, options?: ListConversationsOptions): Promise<ConversationList>;
}
interface Branches {
    list(options?: ListBranchesOptions): Promise<BranchList>;
}
type Query = Record<string, string | number | boolean | Date | undefined>;
type Send = <T>(method: string, path: string, options?: {
    query?: Query;
    json?: unknown;
    ndjson?: unknown[];
}) => Promise<T>;
declare class Woov {
    #private;
    readonly datasets: Datasets;
    readonly conversations: Conversations;
    readonly branches: Branches;
    constructor({ adminKey, fetch }: WoovOptions);
    annotate(conversationId: string, annotation: Annotate): Promise<AnnotateResult>;
    annotationStatus(conversationId: string, annotationId: string): Promise<AnnotationStatus>;
    retract(conversationId: string, annotationId: string): Promise<void>;
    /** Names a history your app holds: the id of the conversation it is, or will be once stored. */
    conversation(datasetId: string, messages: readonly ChatMessageLike[]): Promise<string>;
    /** Has Woov correct the conversation on a branch, retrying while its latest call is still being stored. */
    /** Re-opens a branch from its id, as `optimize` returned it; the loops read it from the start. */
    branch(id: string): Promise<Branch>;
    optimize(conversationId: string, options?: BranchOptions): Promise<Branch>;
}

declare class WoovError extends Error {
    readonly name = "WoovError";
    readonly status: number;
    readonly code: string | undefined;
    readonly samples: Rejection[] | undefined;
    /** On `branch_busy`, the branch that is live on the conversation. */
    readonly id: string | undefined;
    constructor(status: number, message: string, code?: string, samples?: Rejection[], id?: string);
}

type ChatMessage = {
    role: string;
    content?: unknown;
    tool_calls?: readonly unknown[] | null;
};
type ResponsesItem = {
    type: string;
    role?: string;
    content?: unknown;
} | {
    id: string;
    type?: string | null;
};
type GeminiContent = {
    role?: string;
    parts?: readonly unknown[];
};
type HistoryItem = ChatMessage | ResponsesItem | GeminiContent;
declare function getTurnIndex(history: readonly HistoryItem[], message: HistoryItem | number): number;

/** The call's arguments as an object, whether the message carried them as JSON text or parsed. */
declare function toolArguments(call: ToolCall): Record<string, unknown>;

export { type Annotate, type AnnotateResult, type Annotation, type AnnotationState, type AnnotationStatus, type AnnotationUnion, type Answer, type Approval, type ApprovalKind, type ApprovalRefusal, type ApprovalState, type ApprovedAttempt, Attempt, type AttemptParent, type AttemptRejection, type AttemptSummary, type Awaiting, Branch, type BranchList, type BranchOptions, type BranchReason, type BranchState, type BranchSummary, type BranchedFrom, type Branches, type ChatMessageLike, type CompletionMessage, type Conversation, type ConversationList, type ConversationMessage, type ConversationSummary, type Conversations, type CreateDatasetOptions, type Dataset, type DatasetSummary, type Datasets, type Duplicate, type ErrorBody, type Fetch, type FinishReason, type GuidancePart, type HistoryItem, type ListBranchesOptions, type ListConversationsOptions, type Message, type NamedConversation, type NoteAnnotation, type RatingAnnotation, type Reasoning, type ReasoningAnnotation, type RejectOptions, type Rejection, type RejectionCause, type Sample, type StatusRejection, type StatusRejectionCause, type ToolCall, type ToolResult, type UploadRefusal, type UploadResult, type UploadStatus, Variation, type VariationSummary, Woov, WoovError, type WoovOptions, getTurnIndex, toolArguments };
