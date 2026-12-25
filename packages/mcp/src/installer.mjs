import * as path$1 from "node:path";
import { getMcpConfiguration } from "./util.mjs";
import * as fs from "node:fs";
import * as toml from "smol-toml";
import * as os$1 from "node:os";
const MCP_CONFIG_MAP = {
  claudeCodeCLI: path$1.join(".claude.json"),
  codexCLI: path$1.join(".codex", "config.toml"),
  geminiCLI: path$1.join(".gemini", "settings.json"),
  windsurfIDE: path$1.join(".codeium", "windsurf", "mcp_config.json"),
  cursorCLI: path$1.join(".cursor", "mcp.json"),
  antigravityIDE: path$1.join(".gemini", "antigravity-ide", "mcp_config.json"),
  antigravity: path$1.join(".gemini", "antigravity", "mcp_config.json"),
  openCodeCLI: path$1.join(".config", "opencode", "opencode.json"),
  copilotIDE: path$1.join("mcp.json"),
  kiroCLI: path$1.join(".kiro", "settings", "mcp.json"),
  claudeDesktop: path$1.join("Claude", "claude_desktop_config.json"),
};
const PENCIL_MCP_NAME = "pencil";
/**
 * Setup MCP server only for enabled integrations.
 * This allows opt-in control via user settings.
 */
async function activateIntegrations(adapter, enabledIntegrations) {
  const activeIntegrations = [];
  for (const integration of enabledIntegrations)
    try {
      await installMCP({
        adapter,
        integration,
      });
      adapter.log.info(`Successfully set up MCP server for ${integration}`);
      activeIntegrations.push(integration);
    } catch (err) {
      adapter.log.error("Failed to install MCP for global Codex CLI", err);
    }
  return activeIntegrations;
}
async function removeIntegrations(adapter, integrationsToRemove) {
  for (const integration of integrationsToRemove)
    try {
      await removeMCP({
        integration,
        adapter,
      });
      adapter.log.info(`Uninstalled MCP server for ${integration}`);
    } catch (err) {
      adapter.log.error("Failed to uninstall MCP for global Codex CLI", err);
    }
}
async function installMCP(config) {
  const { integration, adapter } = config;
  const installationPath = adapter.getInstallationPath();
  const configFilePath = getConfigPathForIntegration(adapter, integration);
  const mcpConfiguration = getMcpConfiguration({
    folderPath: installationPath,
    appName: adapter.getAppName(),
    agentName: integration,
  });
  const configExists = fs.existsSync(configFilePath);
  if (!configExists) fs.mkdirSync(path$1.dirname(configFilePath), { recursive: true });
  let content = "{}";
  if (configExists) content = fs.readFileSync(configFilePath, "utf-8");
  else if (integration === "codexCLI") content = "";
  let toWrite;
  let mcpServersKey = "mcpServers";
  if (integration === "codexCLI") {
    toWrite = toml.parse(content);
    mcpServersKey = "mcp_servers";
  } else {
    if (content.trim() === "") content = "{}";
    toWrite = JSON.parse(content);
  }
  if (integration === "openCodeCLI") mcpServersKey = "mcp";
  else if (integration === "copilotIDE") mcpServersKey = "servers";
  if (!toWrite[mcpServersKey]) toWrite[mcpServersKey] = {};
  const existing = toWrite[mcpServersKey][PENCIL_MCP_NAME] || {};
  toWrite[mcpServersKey][PENCIL_MCP_NAME] = {
    ...existing,
    ...mcpConfiguration,
  };
  if (integration === "codexCLI" || integration === "openCodeCLI")
    delete toWrite[mcpServersKey][PENCIL_MCP_NAME].env;
  if (integration === "claudeCodeCLI" || integration === "copilotIDE" || integration === "claudeDesktop")
    toWrite[mcpServersKey][PENCIL_MCP_NAME].type = "stdio";
  if (integration === "openCodeCLI") {
    toWrite[mcpServersKey][PENCIL_MCP_NAME].enabled = true;
    toWrite[mcpServersKey][PENCIL_MCP_NAME].type = "local";
    toWrite[mcpServersKey][PENCIL_MCP_NAME].command = [
      toWrite[mcpServersKey][PENCIL_MCP_NAME].command,
      ...toWrite[mcpServersKey][PENCIL_MCP_NAME].args,
    ];
    delete toWrite[mcpServersKey][PENCIL_MCP_NAME].args;
  }
  if (
    [
      "codexCLI",
      "claudeCodeCLI",
      "geminiCLI",
      "antigravityIDE",
      "antigravity",
      "openCodeCLI",
      "copilotIDE",
      "kiroCLI",
      "claudeDesktop",
    ].includes(integration)
  ) {
    delete toWrite[mcpServersKey][PENCIL_MCP_NAME].name;
    delete toWrite[mcpServersKey][PENCIL_MCP_NAME].transport;
  }
  if (integration === "codexCLI") toWrite = toml.stringify(toWrite);
  else toWrite = JSON.stringify(toWrite, null, 2);
  fs.writeFileSync(configFilePath, toWrite);
  if (integration === "claudeCodeCLI") await allowMCPToolInClaudeCode(adapter);
}
async function allowMCPToolInClaudeCode(adapter) {
  const allowRule = `mcp__${PENCIL_MCP_NAME}`;
  const claudeCodeSettingsPath = path$1.join(os$1.homedir(), ".claude", "settings.json");
  try {
    let obj = {};
    if (fs.existsSync(claudeCodeSettingsPath)) {
      let objStr = fs.readFileSync(claudeCodeSettingsPath, "utf-8");
      if (objStr.trim() === "") objStr = "{}";
      obj = JSON.parse(objStr);
    } else fs.mkdirSync(path$1.dirname(claudeCodeSettingsPath), { recursive: true });
    if (!obj.permissions) obj.permissions = {};
    if (!obj.permissions.allow) obj.permissions.allow = [];
    if (!obj.permissions.allow.includes(allowRule)) {
      obj.permissions.allow.push(allowRule);
      fs.writeFileSync(claudeCodeSettingsPath, JSON.stringify(obj, null, 2));
    }
    return true;
  } catch (err) {
    adapter.log.warn("Failed to setup allow rules for claudeCodeCLI", err);
  }
  return false;
}
async function removeMCP(config) {
  const { adapter, integration } = config;
  const configFilePath = getConfigPathForIntegration(adapter, integration);
  try {
    if (!fs.existsSync(configFilePath)) return false;
    let content = fs.readFileSync(configFilePath, "utf-8");
    let toWrite;
    let mcpServersKey = "mcpServers";
    let removed = false;
    if (config.integration === "codexCLI") {
      toWrite = toml.parse(content);
      mcpServersKey = "mcp_servers";
    } else {
      if (content.trim() === "") content = "{}";
      toWrite = JSON.parse(content);
    }
    if (config.integration === "openCodeCLI") mcpServersKey = "mcp";
    else if (config.integration === "copilotIDE") mcpServersKey = "servers";
    const entry = toWrite[mcpServersKey]?.[PENCIL_MCP_NAME];
    if (entry && isEntryOfApp(entry, adapter.getAppName())) {
      delete toWrite[mcpServersKey][PENCIL_MCP_NAME];
      if (config.integration === "codexCLI") toWrite = toml.stringify(toWrite);
      else toWrite = JSON.stringify(toWrite, null, 2);
      removed = true;
    }
    if (removed) {
      fs.writeFileSync(configFilePath, toWrite);
      if (integration === "claudeCodeCLI") await removeAllowRulesFromClaudeCode(adapter);
      return true;
    }
    return false;
  } catch (err) {
    config.adapter.log.warn(`Failed to remove MCP server from ${configFilePath}`, err);
    return false;
  }
}
function isEntryOfApp(entry, appName) {
  const { args, command } = entry;
  const parts = Array.isArray(args) ? args : command;
  if (!Array.isArray(parts)) return false;
  const index = parts.indexOf("--app");
  return index !== -1 && parts[index + 1] === appName;
}
async function removeAllowRulesFromClaudeCode(adapter) {
  const allowRule = `mcp__${PENCIL_MCP_NAME}`;
  const claudeCodeSettingsPath = path$1.join(os$1.homedir(), ".claude", "settings.json");
  try {
    if (!fs.existsSync(claudeCodeSettingsPath)) return false;
    let objStr = fs.readFileSync(claudeCodeSettingsPath, "utf-8");
    if (objStr.trim() === "") objStr = "{}";
    const obj = JSON.parse(objStr);
    if (obj.permissions?.allow) {
      const index = obj.permissions.allow.indexOf(allowRule);
      if (index > -1) {
        obj.permissions.allow.splice(index, 1);
        fs.writeFileSync(claudeCodeSettingsPath, JSON.stringify(obj, null, 2));
        adapter.log.info("Removed MCP allow rules from claudeCodeCLI");
        return true;
      }
    }
    return false;
  } catch (err) {
    adapter.log.warn("Failed to remove allow rules from claudeCodeCLI", err);
    return false;
  }
}
function getConfigPathForIntegration(adapter, integration) {
  if (integration === "claudeDesktop") {
    if (os$1.platform() === "win32")
      return path$1.join(adapter.getAppPath(), MCP_CONFIG_MAP[integration]);
    else
      return path$1.join(os$1.homedir(), "Library", "Application Support", MCP_CONFIG_MAP[integration]);
  }
  return path$1.join(
    integration === "copilotIDE" ? adapter.getAppPath() : os$1.homedir(),
    MCP_CONFIG_MAP[integration],
  );
}

export { activateIntegrations, removeIntegrations };
