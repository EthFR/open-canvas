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
exports.logger = void 0;
exports.startLogOutput = startLogOutput;
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const pino_1 = __importDefault(require("pino"));
const pino_pretty_1 = __importDefault(require("pino-pretty"));
const MAX_LOG_FILE_SIZE = "5m";
const ROTATED_LOG_FILE_COUNT = 6;
let target = (0, pino_1.default)({ level: "silent" });
exports.logger = new shared_1.Logger("desktop");
/**
 * Sends the logs of every Logger to a rotated log file (and also to the
 * terminal if `printToTerminal` is set).
 */
function startLogOutput(options) {
    try {
        // NOTE(sedivy): pino-roll runs in a worker thread, numbers the files and removes the oldest ones.
        const file = pino_1.default.transport({
            target: "pino-roll",
            options: {
                file: options.logFilePath,
                size: MAX_LOG_FILE_SIZE,
                limit: { count: ROTATED_LOG_FILE_COUNT, removeOtherLogFiles: true },
                mkdir: true,
            },
        });
        // NOTE(sedivy): Without a listener a failure in the worker would crash the main process.
        file.on("error", onLogFileError);
        let destination = file;
        if (options.printToTerminal) {
            destination = pino_1.default.multistream([
                { level: options.level, stream: file },
                { level: options.level, stream: (0, pino_pretty_1.default)({ colorize: true }) },
            ]);
        }
        target = (0, pino_1.default)({
            level: options.level,
            base: undefined,
            timestamp: pino_1.default.stdTimeFunctions.isoTime,
            formatters: {
                level(label) {
                    return { level: label };
                },
            },
        }, destination);
        shared_1.Logger.setOutput(output);
    }
    catch (error) {
        Sentry.captureException(error);
    }
    shared_1.Logger.setLevel(options.level);
}
// NOTE(sedivy): The worker cannot be restarted, and every write to it afterwards would raise another error.
function onLogFileError(error) {
    target = (0, pino_1.default)({ level: "silent" });
    Sentry.captureException(error);
}
function output(level, prefix, args) {
    if (!target.isLevelEnabled(level)) {
        return;
    }
    if (level === "error" && args[0] instanceof Error) {
        args[0] = args[0].stack;
    }
    target[level](`[${prefix}] ${format(args)}`);
}
function format(args) {
    let result = "";
    for (let i = 0; i < args.length; i++) {
        let a = args[i];
        if (a instanceof Error) {
            a = a.message;
        }
        if (typeof a === "object") {
            try {
                a = JSON.stringify(a);
            }
            catch (_a) {
                // NOTE(sedivy): Objects with cycles cannot be serialized and print as [object Object].
            }
        }
        result += (i > 0 ? " " : "") + String(a);
    }
    return result;
}
