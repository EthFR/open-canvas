import { describe, expect, it } from "vitest";
import { getIntl, getLocale, resolveLocale, setLocale } from "./index";

describe("resolveLocale", () => {
  it("uses an explicit preference", () => {
    expect(resolveLocale("zh-CN", ["en-US"])).toBe("zh-CN");
    expect(resolveLocale("cs", ["en-US"])).toBe("cs");
  });

  it("picks the first supported system language", () => {
    expect(resolveLocale("system", ["de-DE", "zh-Hans-CN", "en"])).toBe(
      "zh-CN",
    );
    expect(resolveLocale("system", ["zh-TW", "en-GB"])).toBe("en");
    expect(resolveLocale("system", ["ja-JP", "en"])).toBe("ja");
    expect(resolveLocale("system", ["fr"])).toBe("fr");
    expect(resolveLocale("system", ["de-DE", "cs-CZ", "en"])).toBe("cs");
    expect(resolveLocale("system", ["CS", "en"])).toBe("cs");
    expect(resolveLocale("system", ["en-GB", "cs-CZ"])).toBe("en");
    expect(resolveLocale("system", ["csb", "en"])).toBe("en");
  });

  it.each([
    ["fr-CA", "fr"],
    ["es-MX", "es"],
    ["pt-BR", "pt-BR"],
    ["pt", "pt-BR"],
    ["id-ID", "id"],
    ["ID", "id"],
  ] as const)("resolves %s to %s", (language, locale) => {
    expect(resolveLocale("system", [language, "en"])).toBe(locale);
    expect(resolveLocale(locale, ["en"])).toBe(locale);
  });

  it("does not match unrelated language prefixes", () => {
    expect(resolveLocale("system", ["frp", "ast", "ptx", "ido"])).toBe("en");
  });
});

it.each([
  ["fr", "Enregistrer"],
  ["es", "Guardar"],
  ["pt-BR", "Salvar"],
  ["id", "Simpan"],
] as const)("formats %s after switching languages", (locale, saveLabel) => {
  const previous = getLocale();
  try {
    setLocale(locale);
    expect(getIntl().formatMessage({ id: "actions.saveFile" })).toBe(saveLabel);
  } finally {
    setLocale(previous);
  }
});

it("formats Czech translations and plurals after switching languages", () => {
  const previous = getLocale();
  try {
    setLocale("cs");
    expect(getIntl().formatMessage({ id: "actions.saveFile" })).toBe("Uložit");
    for (const [count, expected] of [
      [1, "Exportuje se 1 vrstva…"],
      [3, "Exportují se 3 vrstvy…"],
      [5, "Exportuje se 5 vrstev…"],
    ] as const) {
      expect(
        getIntl().formatMessage({ id: "actions.toast.exporting" }, { count }),
      ).toBe(expected);
    }
  } finally {
    setLocale(previous);
  }
});
