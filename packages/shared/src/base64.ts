export function bytesFromBase64(base64: string): Uint8Array<ArrayBuffer> {
  // modern API:
  if (typeof (Uint8Array.prototype as any).setFromBase64 === "function") {
    const buffer = new Uint8Array(Math.ceil((base64.length / 4) * 3));
    const { written } = (buffer as any).setFromBase64(base64) as {
      written: number;
    };
    return buffer.slice(0, written);
  }

  // old node API:
  const NodeBuffer = (globalThis as any).Buffer;
  if (typeof NodeBuffer !== "undefined") {
    return new Uint8Array(NodeBuffer.from(base64, "base64"));
  }

  // old browser API:
  const binary = atob(base64);
  const bytes = new Uint8Array(binary.length);
  for (let i = 0; i < binary.length; i++) {
    bytes[i] = binary.charCodeAt(i);
  }
  return bytes;
}

export function bytesToBase64(bytes: Uint8Array): string {
  // modern API:
  if (typeof (Uint8Array.prototype as any).toBase64 === "function") {
    return (bytes as any).toBase64() as string;
  }

  // old node API:
  const NodeBuffer = (globalThis as any).Buffer;
  if (typeof NodeBuffer !== "undefined") {
    return NodeBuffer.from(bytes).toString("base64");
  }

  // old browser API:
  const chunks: string[] = [];
  for (let i = 0; i < bytes.length; i += 0x8000) {
    chunks.push(String.fromCharCode(...bytes.subarray(i, i + 0x8000)));
  }
  return btoa(chunks.join(""));
}
