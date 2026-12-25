import { Ci as DocumentSaveResult, Qj as toast } from "../src/runtime.js";

const endpoint = "./api/document";

export function connectLocalDocument(host, fileURI) {
  let revision;
  let saving = false;

  host.on("initialized", async () => {
    try {
      const response = await fetch(endpoint);
      if (!response.ok) throw new Error("Unable to load the document.");
      const text = await response.text();
      const document = JSON.parse(text);
      revision = response.headers.get("ETag");
      if (!revision || !Array.isArray(document?.children)) {
        throw new Error("Invalid local document.");
      }
      host.notify("load-document-content", {
        content: { kind: 0, text },
        source: 0,
      });
    } catch (error) {
      revision = undefined;
      toast.error("Could not open demo.pen. Check the local server and reload.");
      console.error(error);
    }
  });

  // Use the editor's normal save path so pending images finish before serialization.
  host.on("desktop-save-file", async ({ saveAs }) => {
    if (saveAs) {
      toast.info("The local server supports one document. Use Save to update demo.pen.");
      return;
    }
    try {
      const result = await host.request("save-document", undefined, 300000);
      if (!result.success) throw new Error(result.error);
      toast.success("Saved demo.pen locally");
    } catch (error) {
      toast.error(error.message || "Could not save demo.pen.");
    }
  });

  host.handle("save-resource", async () => {
    if (!revision) throw new Error("The local document has not loaded.");
    if (saving) throw new Error("Save in progress. Try again in a moment.");
    saving = true;
    try {
      const snapshot = await host.request("serialize", {
        fileURI,
        userInitiated: true,
        newFileToken: false,
      });
      if (snapshot.libraries.length || snapshot.movedDependencies.length) {
        throw new Error("Local save supports a single self-contained document.");
      }
      const response = await fetch(endpoint, {
        method: "PUT",
        headers: { "Content-Type": "application/json", "If-Match": revision },
        body: snapshot.content,
      });
      if (response.status === 412) {
        throw new Error("Another tab changed demo.pen. Your edits are still in this tab.");
      }
      if (response.status === 413) throw new Error("The document exceeds the 32 MB limit.");
      if (!response.ok) throw new Error("Save failed. Check the local server and try again.");
      revision = response.headers.get("ETag");
      return DocumentSaveResult.Saved;
    } finally {
      saving = false;
    }
  });
}
