import os from "node:os";
import path from "node:path";
function getMcpBinaryName() {
  const platform = os.platform();
  const arch = os.arch();
  let platformSuffix;
  switch (platform) {
    case "win32":
      platformSuffix = "-windows-x64.exe";
      break;
    case "darwin":
      if (arch === "arm64") platformSuffix = "-darwin-arm64";
      else platformSuffix = "-darwin-x64";
      break;
    case "linux":
      if (arch === "arm64") platformSuffix = "-linux-arm64";
      else platformSuffix = "-linux-x64";
      break;
    default:
      platformSuffix = "";
  }
  return `mcp-server${platformSuffix}`;
}
function getMcpBinaryPath(folderPath) {
  return path.join(folderPath, "out", getMcpBinaryName());
}
function getMcpConfiguration({
  folderPath,
  appName,
  conversationId,
  enableSpawnAgents,
  enableStartTask,
  enableOpenCanvas,
  inApp,
  agentName,
}) {
  return {
    name: "pencil",
    transport: "stdio",
    command: getMcpBinaryPath(folderPath),
    args: [
      "--app",
      appName,
      ...(conversationId ? ["--conversation_id", conversationId] : []),
      ...(enableSpawnAgents ? ["--enable_spawn_agents"] : []),
      ...(enableStartTask ? ["--enable_start_task"] : []),
      ...(enableOpenCanvas ? ["--enable_open_canvas"] : []),
      ...(inApp ? ["--in_app"] : []),
      ...(agentName ? ["--agent", agentName] : []),
    ],
    env: {},
  };
}

export { getMcpBinaryName, getMcpConfiguration };
