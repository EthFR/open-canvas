import { connectLocalDocument } from "./local-document.js";

// Browser host for the packaged demo. The editor listens for content after setup.
export function startPreview(host) {
  const fileURI = "file:///demo.pen";
  window.PENCIL_INIT_PARAMS = {
    documentState: { fileURI, kind: __PEN_LOCAL__ ? 0 : 2, source: 0, isDirty: false },
    theme: "light",
    connectedAgents: [],
    agentWorkspace: { key: fileURI, chosen: false },
    hostVersion: "2.0.6",
    readonly: false,
  };
  const openedAt = Date.now();
  host.handle("dashboard:load", () => [
    {
      uri: fileURI,
      name: "demo.pen",
      kind: 0,
      preview: { kind: 0 },
      timestamps: { createdAt: openedAt, lastEditedAt: openedAt, lastOpenedAt: openedAt },
    },
  ]);
  host.handle("dashboard:chats", () => []);
  host.on("dashboard:open", ({ kind }) => {
    window.location.hash = kind === 3 ? "/chat" : "/editor";
  });
  host.on("tabs:activate", ({ id }) => {
    window.location.hash = "/" + (id ?? "home");
  });
  host.handle("get-session", () => null);
  host.handle("get-current-workspace", () => null);
  host.handle("get-host-settings", () => ({}));
  host.handle("get-active-integrations", () => []);
  host.handle("get-mcp-config", () => ({}));

  host.handle("chat-active-conversation", () => null);
  host.handle("chat-conversations", () => ({ items: [] }));
  host.handle("web:take-initial-prompt", () => null);

  if (__PEN_LOCAL__) {
    connectLocalDocument(host, fileURI);
    return;
  }

  host.on("initialized", () => {
    host.notify("load-document-content", {
      content: { kind: 1, url: "./demo.pen" },
      source: 0,
    });
  });
}
