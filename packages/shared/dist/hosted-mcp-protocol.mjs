//#region src/hosted-mcp-protocol.ts
const EDITOR_SUBPROTOCOL = "pen-editor";
const EDITOR_PROTOCOL_VERSION = 1;
const EDITOR_MAX_MESSAGE_BYTES = 33554432;
const EditorCloseCode = {
	InvalidMessage: 4400,
	Unauthorized: 4401,
	InitializeTimeout: 4408,
	ProtocolOutdated: 4426,
	ServerShutdown: 1001,
	ServerError: 1011
};
const EDITOR_TOOL_NAMES = [
	"execute",
	"get_style",
	"import_website",
	"read_skill"
];
function isEditorToolName(name) {
	return EDITOR_TOOL_NAMES.includes(name);
}
//#endregion
export { EDITOR_MAX_MESSAGE_BYTES, EDITOR_PROTOCOL_VERSION, EDITOR_SUBPROTOCOL, EDITOR_TOOL_NAMES, EditorCloseCode, isEditorToolName };

//# sourceMappingURL=hosted-mcp-protocol.mjs.map