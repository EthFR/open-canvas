import fs from "node:fs";
import path from "node:path";
import { extract, type MessageDescriptor } from "@formatjs/cli-lib";

const ROOT = path.resolve(import.meta.dirname, "../../..");

export const TRANSLATION_FILES = {
  cs: path.join(import.meta.dirname, "../lang/cs.json"),
  es: path.join(import.meta.dirname, "../lang/es.json"),
  fr: path.join(import.meta.dirname, "../lang/fr.json"),
  id: path.join(import.meta.dirname, "../lang/id.json"),
  "pt-BR": path.join(import.meta.dirname, "../lang/pt-BR.json"),
  ja: path.join(import.meta.dirname, "../lang/ja.json"),
  "zh-CN": path.join(import.meta.dirname, "../lang/zh-CN.json"),
};

const SOURCE_GLOBS = [
  "apps/desktop/src/**/*.{ts,tsx}",
  "apps/vscode-extension/src/**/*.{ts,tsx}",
  "apps/web-editor/src/**/*.{ts,tsx}",
  "apps/web-pencil/src/**/*.{ts,tsx}",
  "lib/editor/src/**/*.{ts,tsx}",
  "lib/pencil-editor/src/**/*.{ts,tsx}",
];

/** The messages defined in the source, by id. */
export async function extractMessages(): Promise<
  Record<string, MessageDescriptor>
> {
  const files = SOURCE_GLOBS.flatMap((pattern) =>
    fs.globSync(pattern, {
      cwd: ROOT,
      exclude: (file) => /node_modules|\.test\.tsx?$/.test(file),
    }),
  ).map((file) => path.join(ROOT, file));

  return JSON.parse(await extract(files, { throws: true }));
}

export function readTranslations(file: string): Record<string, string> {
  return JSON.parse(fs.readFileSync(file, "utf8"));
}
