//#region src/base64.ts
function bytesFromBase64(base64) {
	if (typeof Uint8Array.prototype.setFromBase64 === "function") {
		const buffer = new Uint8Array(Math.ceil(base64.length / 4 * 3));
		const { written } = buffer.setFromBase64(base64);
		return buffer.slice(0, written);
	}
	const NodeBuffer = globalThis.Buffer;
	if (typeof NodeBuffer !== "undefined") return new Uint8Array(NodeBuffer.from(base64, "base64"));
	const binary = atob(base64);
	const bytes = new Uint8Array(binary.length);
	for (let i = 0; i < binary.length; i++) bytes[i] = binary.charCodeAt(i);
	return bytes;
}
function bytesToBase64(bytes) {
	if (typeof Uint8Array.prototype.toBase64 === "function") return bytes.toBase64();
	const NodeBuffer = globalThis.Buffer;
	if (typeof NodeBuffer !== "undefined") return NodeBuffer.from(bytes).toString("base64");
	const chunks = [];
	for (let i = 0; i < bytes.length; i += 32768) chunks.push(String.fromCharCode(...bytes.subarray(i, i + 32768)));
	return btoa(chunks.join(""));
}
//#endregion
export { bytesFromBase64, bytesToBase64 };

//# sourceMappingURL=base64.mjs.map