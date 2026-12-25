//#region src/browser-import/colors.ts
const COLORS = {
	LIGHT_BLUE: "#3D99FF",
	PURPLE: "#9580FF"
};
function hexToRgba(hex, alpha) {
	return `rgba(${Number.parseInt(hex.slice(1, 3), 16)},${Number.parseInt(hex.slice(3, 5), 16)},${Number.parseInt(hex.slice(5, 7), 16)},${alpha})`;
}
//#endregion
export { COLORS, hexToRgba };

//# sourceMappingURL=colors.mjs.map