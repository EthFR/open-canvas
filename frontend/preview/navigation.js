// Keep the canvas and chat draft mounted while switching desktop pages.
export function getPreviewPage() {
  if (!__PEN_PREVIEW__) return undefined;
  switch (window.location.hash.split("?")[0]) {
    case "#/home":
      return "home";
    case "#/chat":
      return "chat";
    default:
      return "editor";
  }
}

export function subscribePreviewPage(notify) {
  if (!__PEN_PREVIEW__) return () => {};
  window.addEventListener("hashchange", notify);
  return () => window.removeEventListener("hashchange", notify);
}

export function navigateChat(open) {
  window.location.hash = open ? "/chat" : "/editor";
}
