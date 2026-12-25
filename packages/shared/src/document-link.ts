export function linkToNode(link: string, nodePath: string): string {
  const url = new URL(link);
  url.searchParams.set("node", nodePath);
  return url.href;
}

export function linkedNodePath(link: string): string | undefined {
  return new URL(link).searchParams.get("node") ?? undefined;
}
