import { parse, TYPE } from "@formatjs/icu-messageformat-parser";
import { describe, expect, it } from "vitest";
import {
  extractMessages,
  readTranslations,
  TRANSLATION_FILES,
} from "../scripts/messages.mts";

const source = await extractMessages();

function argumentNames(message: string) {
  const all = new Set<string>();
  const shown = new Set<string>();
  const visit = (elements: any[], plural?: string) => {
    for (const element of elements) {
      switch (element.type) {
        case TYPE.literal:
          break;
        case TYPE.pound:
          if (plural) {
            shown.add(plural);
          }
          break;
        case TYPE.select:
        case TYPE.plural:
          all.add(element.value);
          break;
        default:
          all.add(element.value);
          shown.add(element.value);
      }
      for (const option of Object.values<any>(element.options ?? {})) {
        visit(
          option.value,
          element.type === TYPE.plural ? element.value : plural,
        );
      }
      if (Array.isArray(element.children)) {
        visit(element.children, plural);
      }
    }
  };
  visit(parse(message));
  return { all, shown };
}

// A translation may only use arguments the English text has, and must keep
// every argument the English text shows. It may drop an argument that only
// selects a plural or select branch: languages with a single plural form, like
// Japanese, have no use for `{count, plural, one {is} other {are}}`.
function argumentMismatch(source: string, translation: string) {
  const expected = argumentNames(source);
  const actual = argumentNames(translation);
  return (
    [...actual.all].some((name) => !expected.all.has(name)) ||
    [...expected.shown].some((name) => !actual.shown.has(name))
  );
}

describe("messages", () => {
  it.each(["fr", "es", "pt-BR", "id"] as const)(
    "%s has all source messages",
    (locale) => {
      const translations = readTranslations(TRANSLATION_FILES[locale]);
      expect(Object.keys(source).filter((id) => !(id in translations))).toEqual(
        [],
      );
    },
  );

  it("ids are dotted camelCase", () => {
    const invalid = Object.keys(source).filter(
      (id) => !/^[a-z][a-zA-Z0-9]*(\.[a-z][a-zA-Z0-9]*)+$/.test(id),
    );
    expect(invalid).toEqual([]);
  });

  for (const [locale, file] of Object.entries(TRANSLATION_FILES)) {
    const translations = readTranslations(file);

    it(`${locale} has no unused ids`, () => {
      expect(Object.keys(translations).filter((id) => !(id in source))).toEqual(
        [],
      );
    });

    it(`${locale} keeps the arguments of the English text`, () => {
      const mismatches = Object.entries(translations).filter(
        ([id, translation]) =>
          id in source &&
          argumentMismatch(source[id].defaultMessage ?? "", translation),
      );
      expect(mismatches).toEqual([]);
    });
  }
});
