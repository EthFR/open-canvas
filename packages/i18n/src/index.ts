import {
  createIntl,
  createIntlCache,
  type IntlConfig,
  IntlErrorCode,
  type IntlShape,
  type MessageDescriptor,
} from "@formatjs/intl";
import { Logger } from "@ha/shared";
import cs from "./compiled/cs.json";
import es from "./compiled/es.json";
import fr from "./compiled/fr.json";
import id from "./compiled/id.json";
import ja from "./compiled/ja.json";
import ptBR from "./compiled/pt-BR.json";
import zhCN from "./compiled/zh-CN.json";

export { defineMessage, defineMessages } from "@formatjs/intl";
export { formatTimeAgo } from "./relative-time";
export type { IntlConfig, IntlShape, MessageDescriptor };

const logger = new Logger("i18n");

export const LOCALES = [
  "en",
  "cs",
  "fr",
  "es",
  "pt-BR",
  "id",
  "ja",
  "zh-CN",
] as const;

export type Locale = (typeof LOCALES)[number];

export type LocalePreference = Locale | "system";

export const DEFAULT_LOCALE: Locale = "en";

export const LOCALE_NAMES: Record<Locale, string> = {
  en: "English",
  cs: "Čeština",
  fr: "Français",
  es: "Español",
  "pt-BR": "Português (Brasil)",
  id: "Bahasa Indonesia",
  ja: "日本語",
  "zh-CN": "简体中文",
};

const MESSAGES: Record<Locale, IntlConfig["messages"]> = {
  en: {},
  cs: cs as IntlConfig["messages"],
  fr: fr as IntlConfig["messages"],
  es: es as IntlConfig["messages"],
  "pt-BR": ptBR as IntlConfig["messages"],
  id: id as IntlConfig["messages"],
  ja: ja as IntlConfig["messages"],
  "zh-CN": zhCN as IntlConfig["messages"],
};

const PREFERENCE_STORAGE_KEY = "pen-locale";

export function isLocale(value: unknown): value is Locale {
  return LOCALES.includes(value as Locale);
}

export function resolveLocale(
  preference: LocalePreference,
  systemLanguages: readonly string[],
): Locale {
  if (preference !== "system") {
    return preference;
  }

  for (const language of systemLanguages) {
    const tag = language.toLowerCase();
    if (tag === "en" || tag.startsWith("en-")) {
      return "en";
    }
    if (tag === "cs" || tag.startsWith("cs-")) {
      return "cs";
    }
    if (tag === "fr" || tag.startsWith("fr-")) {
      return "fr";
    }
    if (tag === "es" || tag.startsWith("es-")) {
      return "es";
    }
    if (tag === "pt" || tag.startsWith("pt-")) {
      return "pt-BR";
    }
    if (tag === "id" || tag.startsWith("id-")) {
      return "id";
    }
    if (tag === "ja" || tag.startsWith("ja-")) {
      return "ja";
    }
    if (
      tag === "zh" ||
      tag.startsWith("zh-cn") ||
      tag.startsWith("zh-sg") ||
      tag.startsWith("zh-hans")
    ) {
      return "zh-CN";
    }
  }

  return DEFAULT_LOCALE;
}

const cache = createIntlCache();

function onError(error: { code: string; message: string }): void {
  if (error.code !== IntlErrorCode.MISSING_TRANSLATION) {
    logger.error(error.message);
  }
}

function createConfig(locale: Locale): IntlConfig {
  return {
    locale,
    defaultLocale: DEFAULT_LOCALE,
    messages: MESSAGES[locale],
    onError,
  };
}

const isBrowser = typeof window !== "undefined";

let config = createConfig(
  isBrowser
    ? resolveLocale(getLocalePreference(), navigator.languages)
    : DEFAULT_LOCALE,
);
let intl = createIntl(config, cache);
const listeners = new Set<() => void>();

/** Props for react-intl's `IntlProvider`. The object changes with the locale. */
export function getIntlConfig(): IntlConfig {
  return config;
}

/**
 * The intl object for the current locale. React code reads it through
 * `useIntl()`; other code calls this at the time it formats, never at module
 * scope, so it follows language changes.
 */
export function getIntl(): IntlShape {
  return intl;
}

export function getLocale(): Locale {
  return intl.locale as Locale;
}

export function setLocale(locale: Locale): void {
  if (locale === intl.locale) {
    return;
  }

  config = createConfig(locale);
  intl = createIntl(config, cache);
  for (const listener of listeners) {
    listener();
  }
}

export function subscribeLocale(listener: () => void): () => void {
  listeners.add(listener);
  return () => listeners.delete(listener);
}

export function getLocalePreference(): LocalePreference {
  try {
    const stored = globalThis.localStorage?.getItem(PREFERENCE_STORAGE_KEY);
    if (isLocale(stored)) {
      return stored;
    }
  } catch {}

  return "system";
}

export function setLocalePreference(preference: LocalePreference): void {
  try {
    if (preference === "system") {
      localStorage.removeItem(PREFERENCE_STORAGE_KEY);
    } else {
      localStorage.setItem(PREFERENCE_STORAGE_KEY, preference);
    }
  } catch (error) {
    logger.error(
      "setLocalePreference() failed to store the language preference",
      error,
    );
  }

  applyStoredPreference();
}

function applyStoredPreference(): void {
  setLocale(resolveLocale(getLocalePreference(), navigator.languages));
}

if (isBrowser) {
  window.addEventListener("storage", (event) => {
    if (event.key === PREFERENCE_STORAGE_KEY) {
      applyStoredPreference();
    }
  });
  window.addEventListener("languagechange", applyStoredPreference);
}
