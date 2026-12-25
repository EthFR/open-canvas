export interface CloudExportRequest {
  documentPath: string;
  jobFolder: string;
  appFolderPath: string;
  browserPreviewsFolder: string;
  hostVersion: string;
}

/** A file of the copy: its path in the cloud document, and its bytes on disk. */
export interface CloudCopyFile {
  path: string;
  source: string;
}

export interface PreparedCloudCopy {
  files: CloudCopyFile[];
  skippedFiles: string[];
}
