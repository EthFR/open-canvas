const DETECT_HEAD = 2048;

export function looksLikeSvgText(text: string): boolean {
  let head = text
    .slice(0, DETECT_HEAD)
    .replace(/^\uFEFF/, "")
    .trimStart();
  for (;;) {
    if (head.startsWith("<?")) {
      const end = head.indexOf("?>");
      if (end < 0) {
        return false;
      }
      head = head.slice(end + 2).trimStart();
    } else if (head.startsWith("<!--")) {
      const end = head.indexOf("-->");
      if (end < 0) {
        return false;
      }
      head = head.slice(end + 3).trimStart();
    } else if (/^<!doctype/i.test(head)) {
      const end = head.indexOf(">");
      if (end < 0) {
        return false;
      }
      head = head.slice(end + 1).trimStart();
    } else {
      break;
    }
  }
  return /^<svg[\s/>]/i.test(head);
}

export function looksLikeSvgBytes(bytes: Uint8Array): boolean {
  return looksLikeSvgText(
    new TextDecoder().decode(
      bytes.subarray(0, Math.min(bytes.length, DETECT_HEAD)),
    ),
  );
}
