//#region src/types.d.ts
export type FontRecordStyle = {
  url: string;
  weight?: number;
  italic?: boolean;
  axes?: FontRecordAxis[];
};
export type FontRecordAxis = {
  tag: string;
  start?: number;
  end?: number;
};
export type FontRecord = {
  name: string;
  styles: FontRecordStyle[];
};
export type FallbackFontFamily = {
  name: string;
  data: string;
};
//#endregion
//#region src/gen/font-fallback-index.d.ts
export declare const FALLBACK_FONT_FAMILIES: FallbackFontFamily[];
//#endregion
//#region src/gen/font-families.d.ts
export declare function isKnownFontFamily(family: string): boolean;
//#endregion
//#region src/gen/font-index.d.ts
export declare const FONT_INDEX: FontRecord[];
//#endregion
//# sourceMappingURL=index.d.mts.map