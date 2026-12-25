import { defineConfig } from "tsdown";

export default defineConfig({
  entry: {
    index: "src/index.ts",
    "agent-cursor": "src/agent-cursor.ts",
    "agent-flash": "src/agent-flash.ts",
    "browser-import/colors": "src/browser-import/colors.ts",
    "browser-import/css-url": "src/browser-import/css-url.ts",
    "browser-import/data-uri": "src/browser-import/data-uri.ts",
    base64: "src/base64.ts",
    "cookie-consent": "src/cookie-consent.ts",
    evangelist: "src/evangelist.ts",
    "hosted-mcp-protocol": "src/hosted-mcp-protocol.ts",
    "multiplayer/api": "src/multiplayer/api.ts",
    "multiplayer/appProtocolMessages": "src/multiplayer/appProtocolMessages.ts",
    "multiplayer/clientProtocolMessages":
      "src/multiplayer/clientProtocolMessages.ts",
    "multiplayer/enhancedEvents": "src/multiplayer/enhancedEvents.ts",
    "multiplayer/errors": "src/multiplayer/errors.ts",
    "multiplayer/protocol": "src/multiplayer/protocol.ts",
    "multiplayer/SignalEndpoint": "src/multiplayer/SignalEndpoint.ts",
    "multiplayer/types": "src/multiplayer/types.ts",
  },
  format: "esm",
  platform: "neutral",
  target: "es2024",
  fixedExtension: true,
  dts: { sourcemap: true },
  exports: true,
});
