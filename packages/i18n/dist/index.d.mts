import { IntlConfig, IntlShape, IntlShape as IntlShape$1, MessageDescriptor, defineMessage, defineMessages } from "@formatjs/intl";
//#region src/relative-time.d.ts
export declare function formatTimeAgo(intl: Pick<IntlShape$1, "formatRelativeTime" | "formatDate">, date: Date | string | number, style?: "long" | "narrow"): string;
//#endregion
//#region src/index.d.ts
export declare const LOCALES: readonly ["en", "cs", "fr", "es", "pt-BR", "id", "ja", "zh-CN"];
export type Locale = (typeof LOCALES)[number];
export type LocalePreference = Locale | "system";
export declare const DEFAULT_LOCALE: Locale;
export declare const LOCALE_NAMES: Record<Locale, string>;
export declare function isLocale(value: unknown): value is Locale;
export declare function resolveLocale(preference: LocalePreference, systemLanguages: readonly string[]): Locale;
/** Props for react-intl's `IntlProvider`. The object changes with the locale. */
export declare function getIntlConfig(): IntlConfig;
/**
 * The intl object for the current locale. React code reads it through
 * `useIntl()`; other code calls this at the time it formats, never at module
 * scope, so it follows language changes.
 */
export declare function getIntl(): IntlShape;
export declare function getLocale(): Locale;
export declare function setLocale(locale: Locale): void;
export declare function subscribeLocale(listener: () => void): () => void;
export declare function getLocalePreference(): LocalePreference;
export declare function setLocalePreference(preference: LocalePreference): void;
//#endregion
export { type IntlConfig, type IntlShape, type MessageDescriptor, defineMessage, defineMessages };
//# sourceMappingURL=index.d.mts.map