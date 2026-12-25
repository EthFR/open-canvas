// The protocol between a web editor tab and the hosted MCP server
// (servers/mcp-http) on its /editor WebSocket: JSON-RPC 2.0 with MCP's method
// names. The tab is lib/editor's HostedMCPManager.

// The WebSocket subprotocol both sides use. The tab sends its connect token as
// a second subprotocol, which keeps it out of the URL and so out of logs.
export const EDITOR_SUBPROTOCOL = "pen-editor";

// Raised only when the socket messages change incompatibly. mcp-http closes a
// tab below its minimum with EditorCloseCode.ProtocolOutdated.
export const EDITOR_PROTOCOL_VERSION = 1;

// The largest message a tab may send; mcp-http closes the socket on a bigger
// one. ws allows 100 MiB by default; tool results need room for execute's base64
// PNG screenshots of the canvas.
export const EDITOR_MAX_MESSAGE_BYTES = 32 * 1024 * 1024;

// Why mcp-http closed a tab's socket, so the tab can show the right message.
// A const object, since Node's type stripping can't run enums.
export const EditorCloseCode = {
  InvalidMessage: 4400,
  Unauthorized: 4401,
  InitializeTimeout: 4408,
  ProtocolOutdated: 4426,
  // The WebSocket standard's codes for a server going away (the tab should
  // reconnect) and for an unexpected server error.
  ServerShutdown: 1001,
  ServerError: 1011,
} as const;
export type EditorCloseCode =
  (typeof EditorCloseCode)[keyof typeof EditorCloseCode];

// The tools mcp-http routes to a tab. It answers get_app_state itself, since
// that lists the documents of all the user's tabs.
export const EDITOR_TOOL_NAMES = [
  "execute",
  "get_style",
  "import_website",
  "read_skill",
] as const;
export type EditorToolName = (typeof EDITOR_TOOL_NAMES)[number];

export function isEditorToolName(name: unknown): name is EditorToolName {
  return (EDITOR_TOOL_NAMES as readonly unknown[]).includes(name);
}

export interface EditorDocument {
  uri: string;
  name: string;
}

// What a tab reports about itself, in initialize and in
// notifications/editor/presence.
export interface EditorPresence {
  documents: EditorDocument[];
  // Epoch milliseconds.
  focusedAt: number;
}

export interface EditorInitializeParams extends EditorPresence {
  protocolVersion: number;
  // A random id per tab, kept across reconnects.
  editorId: string;
}
