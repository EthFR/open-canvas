//#region src/hosted-mcp-protocol.d.ts
export declare const EDITOR_SUBPROTOCOL = "pen-editor";
export declare const EDITOR_PROTOCOL_VERSION = 1;
export declare const EDITOR_MAX_MESSAGE_BYTES: number;
export declare const EditorCloseCode: {
  readonly InvalidMessage: 4400;
  readonly Unauthorized: 4401;
  readonly InitializeTimeout: 4408;
  readonly ProtocolOutdated: 4426;
  readonly ServerShutdown: 1001;
  readonly ServerError: 1011;
};
export type EditorCloseCode = (typeof EditorCloseCode)[keyof typeof EditorCloseCode];
export declare const EDITOR_TOOL_NAMES: readonly ["execute", "get_style", "import_website", "read_skill"];
export type EditorToolName = (typeof EDITOR_TOOL_NAMES)[number];
export declare function isEditorToolName(name: unknown): name is EditorToolName;
export interface EditorDocument {
  uri: string;
  name: string;
}
export interface EditorPresence {
  documents: EditorDocument[];
  focusedAt: number;
}
export interface EditorInitializeParams extends EditorPresence {
  protocolVersion: number;
  editorId: string;
}
//#endregion
//# sourceMappingURL=hosted-mcp-protocol.d.mts.map