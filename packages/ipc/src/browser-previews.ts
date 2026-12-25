import { createHash } from "node:crypto";
import * as path from "node:path";

const key = (input: string) => createHash("sha256").update(input).digest("hex");

export function browserPreviewsDocumentDir(
  root: string,
  documentURI: string,
): string {
  return path.join(root, key(documentURI));
}

export function browserPreviewFileName(nodePath: string): string {
  return `${key(nodePath)}.jpg`;
}

export function browserPreviewFilePath(
  root: string,
  documentURI: string,
  nodePath: string,
): string {
  return path.join(
    browserPreviewsDocumentDir(root, documentURI),
    browserPreviewFileName(nodePath),
  );
}
