"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.SkillsManager = void 0;
const node_fs_1 = require("node:fs");
const promises_1 = require("node:fs/promises");
const node_path_1 = __importDefault(require("node:path"));
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const semver_1 = __importDefault(require("semver"));
const unzipper_1 = require("unzipper");
const config_1 = require("./config");
const constants_1 = require("./constants");
const user_skills_1 = require("./user-skills");
const SKILLS_FOLDER = node_path_1.default.join(constants_1.CONFIG_FOLDER, "skills");
const STAGING_FOLDER = node_path_1.default.join(constants_1.CONFIG_FOLDER, ".skills-staging");
const OLD_FOLDER = node_path_1.default.join(constants_1.CONFIG_FOLDER, ".skills-old");
const MANIFEST_FILE = node_path_1.default.join(SKILLS_FOLDER, "latest.json");
const LATEST_URL = `${constants_1.BLOB_STORAGE_URL}/skills/latest.json`;
const PEN_SKILL_FOLDER = node_path_1.default.join(constants_1.APP_FOLDER_PATH, "out", "skills", "pen-dev");
const PEN_GUIDES = [
    {
        name: "pen-dev-pr-review",
        description: "Find GitHub PRs you authored or were asked to review and review them with available previews on the canvas.",
        file: "pr-review.md",
    },
    {
        name: "pen-dev-competitive-research",
        description: "Research and compare products or competitors on the canvas.",
        file: "competitive-research.md",
    },
    {
        name: "pen-dev-recruiting-profiles",
        description: "Research and compare candidates' professional profiles on the canvas.",
        file: "recruiting-profiles.md",
    },
    {
        name: "pen-dev-sitemap",
        description: "Discover and map an existing website's pages on the canvas.",
        file: "sitemap.md",
    },
    {
        name: "pen-dev-travel-plan",
        description: "Research and plan a trip on the canvas.",
        file: "travel-plan.md",
    },
    {
        name: "pen-dev-make-website-responsive",
        description: "Reflow a fixed-width website or HTML export for desktop, tablet, and mobile while preserving its design.",
        file: "guide/make-website-responsive.md",
    },
    {
        name: "pen-dev-add-stacked-animations",
        description: "Add staggered entrances and scroll reveals to a website while preserving its layout, interactions, and reduced-motion behavior.",
        file: "guide/add-stacked-animations.md",
    },
    {
        name: "pen-dev-logo-design",
        description: "Design a logo around what makes a brand recognizable.",
        file: "guide/logo.md",
    },
];
// In DEV, use the skills folder in the repository.
const DEV_VENDOR_FOLDER = node_path_1.default.join(constants_1.APP_FOLDER_PATH, "..", "..", "skills", "vendor");
class SkillsManager {
    constructor(logger) {
        this.logger = logger;
    }
    async refresh() {
        var _a;
        if (constants_1.IS_DEV) {
            return;
        }
        try {
            await (0, promises_1.rm)(STAGING_FOLDER, { recursive: true, force: true });
            await (0, promises_1.rm)(OLD_FOLDER, { recursive: true, force: true });
            const response = await fetch(LATEST_URL);
            if (!response.ok) {
                throw new Error(`Failed to fetch ${LATEST_URL}: HTTP ${response.status}`);
            }
            const latest = (await response.json());
            if (latest.minDesktopAppVersion &&
                !isVersionAtLeast(electron_1.app.getVersion(), latest.minDesktopAppVersion)) {
                this.logger.info(`[skills] bundle v${latest.version} requires app ${latest.minDesktopAppVersion}, skipping`);
                return;
            }
            if (((_a = (await this.readManifest())) === null || _a === void 0 ? void 0 : _a.version) === latest.version &&
                (await this.hasInstalledSkills())) {
                return;
            }
            this.logger.info(`[skills] installing bundle v${latest.version}`);
            await this.install(latest);
            this.logger.info(`[skills] installed bundle v${latest.version}`);
        }
        catch (error) {
            this.logger.warn("[skills] refresh failed:", error instanceof Error ? error.message : String(error));
            // Being offline is expected (fetch rejects with TypeError).
            if (!(error instanceof TypeError)) {
                Sentry.captureException(error);
            }
        }
    }
    async listSkills(context) {
        return (await this.loadSkills(context)).map((s) => ({
            name: s.name,
            path: s.path,
            description: s.description,
            custom: s.custom,
            author: s.author,
            location: s.location,
        }));
    }
    async getSkill(name, context) {
        return (await this.loadSkills(context)).find((skill) => skill.name === name);
    }
    removeSkill(filePath) {
        const customSkills = config_1.desktopConfig.get("customSkills");
        config_1.desktopConfig.set("customSkills", customSkills.filter((skillPath) => skillPath !== filePath));
        this.skillsCache = undefined;
    }
    addSkill(filePath) {
        if (node_path_1.default.basename(filePath) !== "SKILL.md") {
            filePath = node_path_1.default.join(filePath, "SKILL.md");
        }
        if (!(0, node_fs_1.existsSync)(filePath)) {
            throw new Error("the selected path is not a skill");
        }
        const name = node_path_1.default.basename(node_path_1.default.dirname(filePath));
        if (name === "") {
            throw new Error("could not determine skill folder");
        }
        const customSkills = new Set(config_1.desktopConfig.get("customSkills"));
        customSkills.add(filePath);
        config_1.desktopConfig.set("customSkills", Array.from(customSkills));
        this.skillsCache = undefined;
    }
    async loadSkills(context) {
        const installed = await this.loadInstalledSkills();
        // Read on every call, the user edits these folders outside the app.
        const names = new Set(installed.map((skill) => skill.name));
        const userSkills = await (0, user_skills_1.discoverUserSkills)(context, electron_1.app.getPath("home"));
        return [...installed, ...userSkills.filter((s) => !names.has(s.name))];
    }
    loadInstalledSkills() {
        if (constants_1.IS_DEV) {
            return this.readAllSkills();
        }
        if (!this.skillsCache) {
            this.skillsCache = this.readAllSkills().catch((error) => {
                this.skillsCache = undefined;
                throw error;
            });
        }
        return this.skillsCache;
    }
    async readAllSkills() {
        const guides = PEN_GUIDES.map(async ({ name, description, file, }) => {
            const skillPath = node_path_1.default.join(PEN_SKILL_FOLDER, file);
            try {
                return {
                    name,
                    description,
                    author: "OpenCanvas",
                    path: skillPath,
                    content: await (0, promises_1.readFile)(skillPath, "utf8"),
                    custom: false,
                };
            }
            catch (_a) {
                return undefined;
            }
        });
        const root = this.getRoot();
        if (!root) {
            return (await Promise.all(guides)).filter((skill) => skill !== undefined);
        }
        const customSkills = config_1.desktopConfig.get("customSkills").map((skillPath) => {
            if (!(0, node_fs_1.existsSync)(skillPath)) {
                return undefined;
            }
            const skillFolder = node_path_1.default.dirname(skillPath);
            const name = node_path_1.default.basename(skillFolder);
            const root = node_path_1.default.dirname(skillFolder);
            return (0, user_skills_1.readSkill)(root, name, true);
        });
        const entries = await (0, promises_1.readdir)(root, { withFileTypes: true });
        const builtInSkills = entries
            .filter((entry) => entry.isDirectory())
            .map((entry) => (0, user_skills_1.readSkill)(root, entry.name, false));
        const skills = await Promise.all([
            ...guides,
            ...builtInSkills,
            ...customSkills,
        ]);
        return skills.filter((skill) => skill !== undefined);
    }
    async install(latest) {
        const response = await fetch(latest.url);
        if (!response.ok) {
            throw new Error(`Failed to fetch ${latest.url}: HTTP ${response.status}`);
        }
        const zip = Buffer.from(await response.arrayBuffer());
        await (0, promises_1.mkdir)(constants_1.CONFIG_FOLDER, { recursive: true });
        try {
            await (0, promises_1.rm)(STAGING_FOLDER, { recursive: true, force: true });
            await (await unzipper_1.Open.buffer(zip)).extract({ path: STAGING_FOLDER });
            await (0, promises_1.writeFile)(node_path_1.default.join(STAGING_FOLDER, node_path_1.default.basename(MANIFEST_FILE)), JSON.stringify(latest, null, 2));
            await (0, promises_1.rm)(OLD_FOLDER, { recursive: true, force: true });
            if ((0, node_fs_1.existsSync)(SKILLS_FOLDER)) {
                await (0, promises_1.rename)(SKILLS_FOLDER, OLD_FOLDER);
            }
            await (0, promises_1.rename)(STAGING_FOLDER, SKILLS_FOLDER);
        }
        finally {
            this.skillsCache = undefined;
            await (0, promises_1.rm)(STAGING_FOLDER, { recursive: true, force: true });
            await (0, promises_1.rm)(OLD_FOLDER, { recursive: true, force: true });
        }
    }
    async hasInstalledSkills() {
        try {
            const entries = await (0, promises_1.readdir)(SKILLS_FOLDER, { withFileTypes: true });
            return entries.some((entry) => entry.isDirectory() && !entry.name.startsWith("."));
        }
        catch (_a) {
            return false;
        }
    }
    async readManifest() {
        try {
            return JSON.parse(await (0, promises_1.readFile)(MANIFEST_FILE, "utf8"));
        }
        catch (_a) {
            return undefined;
        }
    }
    getRoot() {
        if (constants_1.IS_DEV) {
            return (0, node_fs_1.existsSync)(DEV_VENDOR_FOLDER) ? DEV_VENDOR_FOLDER : undefined;
        }
        return (0, node_fs_1.existsSync)(SKILLS_FOLDER) ? SKILLS_FOLDER : undefined;
    }
}
exports.SkillsManager = SkillsManager;
function isVersionAtLeast(version, minimum) {
    try {
        return semver_1.default.gte(version, minimum);
    }
    catch (_a) {
        // Fail closed: never install a bundle whose constraint we can't read.
        return false;
    }
}
