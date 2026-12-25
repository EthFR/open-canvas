import { mkdir, readFile, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { IPCDeviceManager } from "@ha/ipc";
import { HeadlessEditor } from "@ha/pencil-editor";
import {
  CLOUD_DOCUMENT_ROOT_PATH,
  isValidCloudDocumentPath,
  Logger,
  type URI,
} from "@ha/shared";
import type {
  CloudExportRequest,
  PreparedCloudCopy,
} from "./cloud-export-request";
import { HeadlessResourceDevice } from "./headless-resource-device";
import { createLoopbackIPC } from "./loopback-ipc";

const logger = new Logger("headless:cloud-export");

async function exportCloudCopy(request: CloudExportRequest): Promise<void> {
  const { jobFolder, documentPath } = request;
  const ipc = createLoopbackIPC();
  const device = new HeadlessResourceDevice({
    inputPath: documentPath,
    inputContent: await readFile(path.join(jobFolder, "source.pen"), "utf8"),
    ipc,
    hostVersion: request.hostVersion,
    appFolderPath: request.appFolderPath,
    browserPreviewsFolder: request.browserPreviewsFolder,
  });

  new IPCDeviceManager().addResource(ipc, device);

  const noAPI = () => {
    throw new Error("Cloud export has no API access");
  };
  const editor = await HeadlessEditor.open({
    ipc,
    device,
    exportOnly: true,
    sendAPIRequest: noAPI,
    sendAPIStreamRequest: noAPI,
    isSignedIn: () => false,
  });
  if (!editor) {
    throw new Error("Could not open the captured document");
  }

  try {
    // NOTE: The snapshot is addressed into the job folder. The document and
    // its libraries are written there; every other file stays where it is on
    // disk and gets the path it will have in the cloud document.
    const draft = editor.sceneManager.fileManager.draftSnapshot({
      root: pathToFileURL(jobFolder + path.sep).href,
      fileName: CLOUD_DOCUMENT_ROOT_PATH,
      newFileToken: true,
    });
    const copy: PreparedCloudCopy = { files: [], skippedFiles: [] };
    const placeOf = (uri: URI) => {
      const target = fileURLToPath(uri.toString());
      const relative = path.relative(jobFolder, target);

      return { target, path: relative.split(path.sep).join("/") };
    };

    for (const { uri, content } of [
      draft.document,
      ...draft.libraries.values(),
    ]) {
      const place = placeOf(uri);

      if (!isValidCloudDocumentPath(place.path)) {
        copy.skippedFiles.push(place.path);
        continue;
      }

      await mkdir(path.dirname(place.target), { recursive: true });
      await writeFile(place.target, content);
      copy.files.push({ path: place.path, source: place.target });
    }

    // NOTE: Browser stills aren't taken: a cloud document keeps them in each
    // machine's cache, not in its folder.
    for (const [from, to] of [
      ...draft.images,
      ...draft.fonts,
      ...draft.scripts,
      ...draft.shaders,
    ]) {
      const place = placeOf(to);

      if (from.startsWith("file:") && isValidCloudDocumentPath(place.path)) {
        copy.files.push({ path: place.path, source: fileURLToPath(from) });
      } else {
        copy.skippedFiles.push(from);
      }
    }

    await writeFile(
      path.join(jobFolder, "manifest.json"),
      JSON.stringify(copy),
    );
  } finally {
    editor.dispose();
  }
}

exportCloudCopy(JSON.parse(process.argv[2]) as CloudExportRequest).then(
  () => process.exit(0),
  (error) => {
    logger.error("Failed to prepare cloud copy", error);
    process.exit(1);
  },
);
