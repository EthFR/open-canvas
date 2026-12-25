// Precompiles the translations to ASTs so they are not parsed at runtime.
// English comes from the default messages in the source.
import fs from "node:fs";
import path from "node:path";
import { compile } from "@formatjs/cli-lib";
import { TRANSLATION_FILES } from "./messages.mts";

const outDir = path.join(import.meta.dirname, "../src/compiled");
fs.mkdirSync(outDir, { recursive: true });

for (const [locale, file] of Object.entries(TRANSLATION_FILES)) {
  fs.writeFileSync(
    path.join(outDir, `${locale}.json`),
    await compile([file], { ast: true, format: "simple" }),
  );
}
