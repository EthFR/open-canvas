"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.discoverUserSkills = discoverUserSkills;
exports.readSkill = readSkill;
const promises_1 = require("node:fs/promises");
const node_path_1 = __importDefault(require("node:path"));
const shared_1 = require("@ha/shared");
const yaml_1 = require("yaml");
// Every agent's folders, since a picked skill is sent with the prompt and
// works with any of them. The selected agent's own folder comes first, so its
// version of a skill wins.
function skillFolders(agentType, level) {
    const own = shared_1.AGENT_SKILL_FOLDERS[agentType][level];
    const others = Object.values(shared_1.AGENT_SKILL_FOLDERS)
        .map((folders) => folders[level])
        .filter((folder) => folder !== own);
    return [own, shared_1.SHARED_SKILL_FOLDER, ...others];
}
async function readSkillsIn(root, location) {
    let names;
    try {
        names = await (0, promises_1.readdir)(root);
    }
    catch (_a) {
        return [];
    }
    const skills = await Promise.all(names
        .filter((name) => !name.startsWith("."))
        .sort()
        .map((name) => readSkill(root, name, true, location)));
    return skills.filter((skill) => skill !== undefined);
}
/**
 * The skills the user already has: the ones in the workspace folder, then the
 * ones in their home folder. A name that appears twice keeps its first skill.
 */
async function discoverUserSkills({ agentType, folder }, home) {
    const roots = [];
    if (folder && node_path_1.default.resolve(folder) !== home) {
        for (const skillFolder of skillFolders(agentType, "project")) {
            roots.push({
                root: node_path_1.default.join(folder, skillFolder),
                location: skillFolder,
            });
        }
    }
    for (const skillFolder of skillFolders(agentType, "home")) {
        roots.push({
            root: node_path_1.default.join(home, skillFolder),
            location: `~/${skillFolder}`,
        });
    }
    const found = await Promise.all(roots.map(({ root, location }) => readSkillsIn(root, location)));
    const skills = new Map();
    for (const skill of found.flat()) {
        if (!skills.has(skill.name)) {
            skills.set(skill.name, skill);
        }
    }
    return Array.from(skills.values());
}
async function readSkill(root, name, custom, location) {
    const skillFile = node_path_1.default.join(root, name, "SKILL.md");
    let content;
    try {
        content = await (0, promises_1.readFile)(skillFile, "utf8");
    }
    catch (_a) {
        return undefined;
    }
    return Object.assign(Object.assign(Object.assign({ name }, parseFrontmatter(content)), { path: skillFile, content,
        custom }), (location !== undefined ? { location } : undefined));
}
function parseFrontmatter(content) {
    var _a;
    const frontmatter = (_a = content.match(/^---\r?\n([\s\S]*?)\r?\n---/)) === null || _a === void 0 ? void 0 : _a[1];
    if (frontmatter === undefined) {
        return { description: "" };
    }
    try {
        const parsed = (0, yaml_1.parse)(frontmatter);
        return {
            description: typeof (parsed === null || parsed === void 0 ? void 0 : parsed.description) === "string"
                ? parsed.description.trim()
                : "",
            author: typeof (parsed === null || parsed === void 0 ? void 0 : parsed.author) === "string" ? parsed.author.trim() : undefined,
        };
    }
    catch (_b) {
        return { description: "" };
    }
}
