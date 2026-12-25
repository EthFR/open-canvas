import * as fsSync from "node:fs";
import * as fs from "node:fs/promises";
import { createRequire } from "node:module";
import * as os from "node:os";
import * as path from "node:path";
import type {
  LoadedMcpConfig,
  McpServerConfig,
} from "@earendil-works/pi-coding-agent";

export const PEN_MCP_JSON_PATH = path.join(os.homedir(), ".pencil", "mcp.json");

const EMPTY_MCP_CONFIG = `{\n  "mcpServers": {}\n}\n`;

const SERVER_NAME_PATTERN = /^[A-Za-z0-9_-]+$/;

// The built-in pen.dev server is registered as "pencil" in every agent.
const RESERVED_SERVER_NAMES = new Set(["pencil"]);

type McpJson = { mcpServers: Record<string, McpServerConfig> };

export type PenMcpServer =
  | {
      name: string;
      type: "stdio";
      command: string;
      args: string[];
      env?: Record<string, string>;
      cwd?: string;
    }
  | {
      name: string;
      type: "http";
      url: string;
      headers?: Record<string, string>;
    };

function parseMcpJson(text: string): McpJson {
  let parsed: unknown;
  try {
    parsed = JSON.parse(text);
  } catch (error) {
    throw new Error(
      `Invalid JSON: ${error instanceof Error ? error.message : String(error)}`,
    );
  }

  if (!isRecord(parsed) || !isRecord(parsed.mcpServers)) {
    throw new Error('Expected an object with an "mcpServers" object');
  }

  for (const [name, server] of Object.entries(parsed.mcpServers)) {
    if (!SERVER_NAME_PATTERN.test(name)) {
      throw new Error(
        `Server name "${name}" may contain only letters, digits, "_" and "-"`,
      );
    }
    if (RESERVED_SERVER_NAMES.has(name)) {
      throw new Error(`Server name "${name}" is reserved for pen.dev`);
    }
    if (!isRecord(server)) {
      throw new Error(`Server "${name}" must be an object`);
    }
    if (typeof server.command !== "string" && typeof server.url !== "string") {
      throw new Error(`Server "${name}" needs a "command" or a "url"`);
    }
  }

  return parsed as McpJson;
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

export async function readMcpConfigText(): Promise<string> {
  try {
    return await fs.readFile(PEN_MCP_JSON_PATH, "utf8");
  } catch {
    return EMPTY_MCP_CONFIG;
  }
}

export async function writeMcpConfigText(text: string): Promise<void> {
  const config = parseMcpJson(text);
  await fs.mkdir(path.dirname(PEN_MCP_JSON_PATH), { recursive: true });
  await fs.writeFile(
    PEN_MCP_JSON_PATH,
    `${JSON.stringify(config, null, 2)}\n`,
    "utf8",
  );
}

function readMcpServersSync(computerUsePath?: string): McpJson["mcpServers"] {
  const bundled: McpJson["mcpServers"] = computerUsePath
    ? { "open-computer-use": { command: computerUsePath, args: ["mcp"] } }
    : {};
  let text: string;
  try {
    text = fsSync.readFileSync(PEN_MCP_JSON_PATH, "utf8");
  } catch {
    return bundled;
  }
  return { ...bundled, ...parseMcpJson(text).mcpServers };
}

function expandEnvVars(
  values: Record<string, string> | undefined,
): Record<string, string> | undefined {
  if (!values) return undefined;
  return Object.fromEntries(
    Object.entries(values).map(([key, value]) => [
      key,
      value.replace(/\$\{([A-Za-z_][A-Za-z0-9_]*)\}/g, (_, name: string) => {
        return process.env[name] ?? "";
      }),
    ]),
  );
}

function hasAuthorizationHeader(
  headers: Record<string, string> | undefined,
): boolean {
  return Object.keys(headers ?? {}).some(
    (name) => name.toLowerCase() === "authorization",
  );
}

// HTTP servers without an Authorization header go through the bundled
// mcp-remote, which runs the OAuth sign-in in the browser. The host executable
// runs it so no system Node is needed: Electron acts as Node with
// ELECTRON_RUN_AS_NODE, and plain Node ignores it.
function oauthBridge(
  url: string,
  headers: Record<string, string> | undefined,
): { command: string; args: string[]; env: Record<string, string> } {
  const proxyPath = createRequire(import.meta.url).resolve(
    "mcp-remote/dist/proxy.js",
  );
  return {
    command: process.execPath,
    args: [
      proxyPath,
      url,
      ...Object.entries(headers ?? {}).flatMap(([name, value]) => [
        "--header",
        `${name}:${value}`,
      ]),
    ],
    env: { ELECTRON_RUN_AS_NODE: "1" },
  };
}

/**
 * The enabled servers from `mcp.json` for agents other than Pi, with `${VAR}`
 * references resolved. Pi reads the file itself through `loadPenMcpConfig`.
 */
export function loadPenMcpServers(
  logger?: { warn(...args: unknown[]): void },
  computerUsePath?: string,
): PenMcpServer[] {
  let mcpServers: McpJson["mcpServers"];
  try {
    mcpServers = readMcpServersSync(computerUsePath);
  } catch (error) {
    logger?.warn(`Ignoring ${PEN_MCP_JSON_PATH}:`, error);
    return [];
  }

  const servers: PenMcpServer[] = [];
  for (const [name, server] of Object.entries(mcpServers)) {
    if (server.enabled === false || server.exposure === "hidden") continue;

    if ("command" in server) {
      servers.push({
        name,
        type: "stdio",
        command: server.command,
        args: server.args ?? [],
        env: expandEnvVars(server.env),
        cwd: server.cwd,
      });
    } else {
      const headers = expandEnvVars(server.headers);
      servers.push(
        hasAuthorizationHeader(headers)
          ? { name, type: "http", url: server.url, headers }
          : { name, type: "stdio", ...oauthBridge(server.url, headers) },
      );
    }
  }
  return servers;
}

function toPiServerConfig(server: McpServerConfig): McpServerConfig {
  const exposure = server.exposure ?? "direct";
  if ("command" in server || hasAuthorizationHeader(server.headers)) {
    return { ...server, exposure };
  }

  const { url, headers, oauth: _oauth, type: _type, ...rest } = server;
  return {
    ...rest,
    exposure,
    ...oauthBridge(url, expandEnvVars(headers)),
  };
}

// Servers default to direct exposure because pen.dev sessions don't load codemode.
export function loadPenMcpConfig(computerUsePath?: string): LoadedMcpConfig {
  try {
    return {
      servers: Object.entries(readMcpServersSync(computerUsePath)).map(
        ([name, server]) => ({
          name,
          config: toPiServerConfig(server),
          source: PEN_MCP_JSON_PATH,
          scope: "global",
        }),
      ),
      autoEnableCodemode: false,
      errors: [],
    };
  } catch (error) {
    return {
      servers: [],
      autoEnableCodemode: false,
      errors: [
        `${PEN_MCP_JSON_PATH}: ${error instanceof Error ? error.message : String(error)}`,
      ],
    };
  }
}
