const BROWSER_PREVIEW_URI_PREFIX = "pencil:browser-";

export function browserPreviewURI(nodePath: string): string {
  return `${BROWSER_PREVIEW_URI_PREFIX}${encodeURIComponent(nodePath)}`;
}

export function browserPreviewNodePath(uriString: string): string | undefined {
  return uriString.startsWith(BROWSER_PREVIEW_URI_PREFIX)
    ? decodeURIComponent(uriString.slice(BROWSER_PREVIEW_URI_PREFIX.length))
    : undefined;
}
