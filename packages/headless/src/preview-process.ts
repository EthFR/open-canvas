import * as fs from "node:fs";
import * as path from "node:path";
import { IPCDeviceManager } from "@ha/ipc";
import { HeadlessEditor } from "@ha/pencil-editor";
import {
  ExportResolutionMode,
  ExportType,
} from "@ha/pencil-editor/src/export-type";
import { Logger } from "@ha/shared";
import { HeadlessResourceDevice } from "./headless-resource-device";
import { createLoopbackIPC } from "./loopback-ipc";
import {
  EMPTY_PREVIEW_PNG,
  type PreviewRenderRequest,
  toPreviewStamp,
} from "./preview-request";

const logger = new Logger("headless:preview-process");

renderPreview(JSON.parse(process.argv[2]) as PreviewRenderRequest).then(
  () => {
    process.exit(0);
  },
  (e) => {
    logger.error("Failed to render the preview", e);
    process.exit(1);
  },
);

async function renderPreview(request: PreviewRenderRequest): Promise<void> {
  const documentStats = await fs.promises.stat(request.documentPath);

  const ipc = createLoopbackIPC();

  const device = new HeadlessResourceDevice({
    inputPath: request.documentPath,
    ipc,
    hostVersion: request.hostVersion,
    appFolderPath: request.appFolderPath,
    browserPreviewsFolder: request.browserPreviewsFolder,
  });

  new IPCDeviceManager().addResource(ipc, device);

  const editor = await HeadlessEditor.open({
    ipc,
    device,
    sendAPIRequest: () => {
      throw new Error("The preview renderer has no API access");
    },
    sendAPIStreamRequest: () => {
      throw new Error("The preview renderer has no API access");
    },
    isSignedIn: () => false,
  });

  let png = EMPTY_PREVIEW_PNG;

  if (
    editor != null &&
    editor.sceneManager.documentManager.document.coverPage.children.length > 0
  ) {
    png = await editor.renderToImage({
      type: ExportType.PNG,
      scale: 1,
      resolution: 512,
      resolutionMode: ExportResolutionMode.Fit,
    });
  }

  // NOTE(sedivy): The preview gets its document's modification time. That
  // is how the host tells whether a preview is current.
  const tempPath = `${request.previewPath}.tmp`;
  const stamp = toPreviewStamp(documentStats.mtimeMs);

  await fs.promises.mkdir(path.dirname(request.previewPath), {
    recursive: true,
  });
  await fs.promises.writeFile(tempPath, png);
  await fs.promises.utimes(tempPath, stamp, stamp);
  await fs.promises.rename(tempPath, request.previewPath);
}
