"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.readGitHead = readGitHead;
exports.parseRefList = parseRefList;
exports.searchRefList = searchRefList;
exports.searchGitRefs = searchGitRefs;
exports.switchGitRef = switchGitRef;
exports.createGitBranch = createGitBranch;
const node_child_process_1 = require("node:child_process");
const node_util_1 = require("node:util");
const shared_1 = require("@ha/shared");
const execFileAsync = (0, node_util_1.promisify)(node_child_process_1.execFile);
const QUERY_TIMEOUT_MS = 10000;
const MAX_OUTPUT_BYTES = 64 * 1024 * 1024;
const MAX_ERROR_LINES = 6;
const BRANCH_PREFIX = "refs/heads/";
const REMOTE_PREFIX = "refs/remotes/";
const TAG_PREFIX = "refs/tags/";
const REMOTE_HEAD_SUFFIX = "/HEAD";
let hasDeveloperTools = false;
// NOTE: /usr/bin/git on a Mac without the developer tools doesn't run git. It
// opens a system dialog that offers to install them.
async function canRunGit() {
    if (process.platform !== "darwin" || hasDeveloperTools) {
        return true;
    }
    try {
        await execFileAsync("xcode-select", ["-p"]);
        hasDeveloperTools = true;
    }
    catch (_a) {
        // Not cached, so git starts working once the tools are installed.
    }
    return hasDeveloperTools;
}
async function git(folder, args, timeout) {
    const { stdout } = await execFileAsync("git", ["-C", folder, ...args], {
        env: Object.assign(Object.assign({}, process.env), { GIT_OPTIONAL_LOCKS: "0", GIT_TERMINAL_PROMPT: "0" }),
        maxBuffer: MAX_OUTPUT_BYTES,
        timeout,
        windowsHide: true,
    });
    return stdout;
}
function exitCode(error) {
    return error instanceof Error && "code" in error ? error.code : undefined;
}
// Undefined when the folder is not in a git repository or git is missing.
async function readGitHead(folder) {
    if (!(await canRunGit())) {
        return undefined;
    }
    try {
        const branch = await git(folder, ["symbolic-ref", "--quiet", "--short", "HEAD"], QUERY_TIMEOUT_MS);
        return { name: branch.trim(), detached: false };
    }
    catch (error) {
        // 1 means HEAD is not on a branch. Anything else is not a repository.
        if (exitCode(error) !== 1) {
            return undefined;
        }
    }
    try {
        const commit = await git(folder, ["rev-parse", "--short", "HEAD"], QUERY_TIMEOUT_MS);
        return { name: commit.trim(), detached: true };
    }
    catch (_a) {
        return undefined;
    }
}
// Tab-separated: ref name, the ref a symbolic ref points at, and the upstream
// of a branch.
const REF_LIST_FORMAT = "%(refname)%09%(symref)%09%(upstream)";
// `lines` are in `REF_LIST_FORMAT`, in the order to show the refs of one kind.
// Returns branches, then the remote branches no local branch stands for, then
// tags.
function parseRefList(lines) {
    const branchNames = new Set();
    const upstreams = new Set();
    const defaultRemoteRefs = new Set();
    const defaultBranchNames = new Set();
    for (const line of lines) {
        const [refName, symbolicTarget, upstream] = line.split("\t");
        if (refName.startsWith(BRANCH_PREFIX)) {
            branchNames.add(refName.slice(BRANCH_PREFIX.length));
            if (upstream) {
                upstreams.add(upstream);
            }
        }
        else if (symbolicTarget && refName.endsWith(REMOTE_HEAD_SUFFIX)) {
            // "refs/remotes/origin/HEAD" points at the remote's default branch.
            const remotePrefix = refName.slice(0, -REMOTE_HEAD_SUFFIX.length + 1);
            defaultRemoteRefs.add(symbolicTarget);
            if (symbolicTarget.startsWith(remotePrefix)) {
                defaultBranchNames.add(symbolicTarget.slice(remotePrefix.length));
            }
        }
    }
    const branches = [];
    const remoteBranches = [];
    const tags = [];
    for (const line of lines) {
        const [refName, symbolicTarget] = line.split("\t");
        if (symbolicTarget) {
            continue;
        }
        if (refName.startsWith(BRANCH_PREFIX)) {
            const name = refName.slice(BRANCH_PREFIX.length);
            branches.push({
                kind: shared_1.GitRefKind.Branch,
                name,
                isDefault: defaultBranchNames.has(name) || undefined,
            });
        }
        else if (refName.startsWith(REMOTE_PREFIX)) {
            const name = refName.slice(REMOTE_PREFIX.length);
            // Switching to "origin/main" when a branch tracks it or is named "main"
            // would leave that branch, so only the local one is offered.
            const branchName = name.slice(name.indexOf("/") + 1);
            if (!branchNames.has(branchName) && !upstreams.has(refName)) {
                remoteBranches.push({
                    kind: shared_1.GitRefKind.RemoteBranch,
                    name,
                    isDefault: defaultRemoteRefs.has(refName) || undefined,
                });
            }
        }
        else if (refName.startsWith(TAG_PREFIX)) {
            tags.push({
                kind: shared_1.GitRefKind.Tag,
                name: refName.slice(TAG_PREFIX.length),
            });
        }
    }
    return [...branches, ...remoteBranches, ...tags];
}
// Spaces can't be in a branch name, so they become dashes like git clients do.
function branchNameFromQuery(query) {
    return query.trim().replace(/\s+/g, "-");
}
// The checked out branch comes first, then the default branch, then `refs` in
// their order.
function searchRefList(refs, head, request, limit) {
    const branchName = branchNameFromQuery(request.query);
    const needle = branchName.toLowerCase();
    const currentBranch = (head === null || head === void 0 ? void 0 : head.detached) === false ? head.name : undefined;
    const current = [];
    const defaults = [];
    const others = [];
    let hasBranch = false;
    for (const ref of refs) {
        const isBranch = ref.kind === shared_1.GitRefKind.Branch;
        hasBranch || (hasBranch = isBranch && ref.name === branchName);
        if (!ref.name.toLowerCase().includes(needle)) {
            continue;
        }
        if (isBranch && ref.name === currentBranch) {
            current.push(Object.assign(Object.assign({}, ref), { current: true }));
        }
        else if (ref.isDefault) {
            defaults.push(ref);
        }
        else {
            others.push(ref);
        }
    }
    const matches = [...current, ...defaults, ...others];
    // A name that starts with "-" would be read as an option by git.
    const canCreate = branchName !== "" && !branchName.startsWith("-") && !hasBranch;
    return {
        refs: matches.slice(request.cursor, request.cursor + limit),
        totalCount: matches.length,
        newBranchName: canCreate ? branchName : undefined,
    };
}
async function readRefList(folder) {
    const stdout = await git(folder, [
        "for-each-ref",
        `--format=${REF_LIST_FORMAT}`,
        "--sort=-creatordate",
        BRANCH_PREFIX,
        REMOTE_PREFIX,
        TAG_PREFIX,
    ], QUERY_TIMEOUT_MS);
    return parseRefList(stdout.split("\n"));
}
let listedRefs;
// Most recently changed first within each kind.
async function searchGitRefs(folder, request, limit) {
    if (!(await canRunGit())) {
        return { refs: [], totalCount: 0 };
    }
    // NOTE: Sorting by date makes git read every ref's commit, which takes
    // 200 ms with 15,000 refs. Typing and paging search the list read when the
    // menu opened.
    if (request.refresh || (listedRefs === null || listedRefs === void 0 ? void 0 : listedRefs.folder) !== folder) {
        const listed = { folder, refs: readRefList(folder) };
        listedRefs = listed;
        listed.refs.catch(() => {
            if (listedRefs === listed) {
                listedRefs = undefined;
            }
        });
    }
    const [refs, head] = await Promise.all([
        listedRefs.refs,
        readGitHead(folder),
    ]);
    return searchRefList(refs, head, request, limit);
}
function switchArguments(ref) {
    switch (ref.kind) {
        case shared_1.GitRefKind.Branch: {
            return ["switch", "--no-guess", ref.name];
        }
        case shared_1.GitRefKind.RemoteBranch: {
            return ["switch", "--track", ref.name];
        }
        case shared_1.GitRefKind.Tag: {
            return ["switch", "--detach", TAG_PREFIX + ref.name];
        }
        default: {
            const missing = ref.kind;
            throw new Error(`Unhandled git ref kind: ${missing}`);
        }
    }
}
// The checked out commit and branch, or undefined when git can't read them.
async function readHeadState(folder) {
    try {
        const head = await git(folder, ["rev-parse", "HEAD", "--symbolic-full-name", "HEAD"], QUERY_TIMEOUT_MS);
        return head.trim();
    }
    catch (_a) {
        return undefined;
    }
}
// Rejects with what git printed. No timeout, because stopping a checkout
// midway leaves a half-updated working tree.
async function changeBranch(folder, args) {
    // A ref name can't start with "-", so git would read it as an option.
    const name = args.at(-1);
    if (typeof name !== "string" || name === "" || name.startsWith("-")) {
        throw new Error(`Invalid git ref name: ${name}`);
    }
    listedRefs = undefined;
    const before = await readHeadState(folder);
    try {
        await git(folder, args);
    }
    catch (error) {
        if (before !== undefined && (await readHeadState(folder)) !== before) {
            return;
        }
        const stderr = error instanceof Error && "stderr" in error ? String(error.stderr) : "";
        const lines = stderr.trim().split("\n").slice(0, MAX_ERROR_LINES);
        throw new Error(lines.join("\n") || String(error), { cause: error });
    }
}
async function switchGitRef(folder, ref) {
    if (typeof ref.name !== "string" || ref.name.startsWith("-")) {
        throw new Error(`Invalid git ref name: ${ref.name}`);
    }
    await changeBranch(folder, switchArguments(ref));
}
// Creates the branch at the checked out commit and switches to it.
async function createGitBranch(folder, name) {
    await changeBranch(folder, ["switch", "--create", name]);
}
