export interface PreviewRenderRequest {
  documentPath: string;
  previewPath: string;
  appFolderPath: string;
  browserPreviewsFolder: string;
  hostVersion: string;
}

export function toPreviewStamp(modifiedMs: number): number {
  return Math.floor(modifiedMs / 1000);
}

// NOTE(sedivy): A 1x1 transparent PNG. It is the preview of a document with
// nothing to show.
export const EMPTY_PREVIEW_PNG: Uint8Array = Buffer.from(
  "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAC0lEQVR42mNgAAIAAAUAAen63NgAAAAASUVORK5CYII=",
  "base64",
);
