// Lists the messages each translation is missing and the ids it no longer
// needs.
import path from "node:path";
import {
  extractMessages,
  readTranslations,
  TRANSLATION_FILES,
} from "./messages.mts";

const source = await extractMessages();

for (const file of Object.values(TRANSLATION_FILES)) {
  const name = `lang/${path.basename(file)}`;
  const translations = readTranslations(file);
  const missing = Object.keys(source).filter((id) => !(id in translations));
  const unused = Object.keys(translations).filter((id) => !(id in source));

  if (unused.length > 0) {
    console.log(`Unused in ${name}: ${unused.join(", ")}\n`);
  }
  if (missing.length > 0) {
    console.log(`Missing in ${name}:`);
    for (const id of missing) {
      const { defaultMessage, description } = source[id];
      if (description) {
        console.log(`  // ${description}`);
      }
      console.log(
        `  ${JSON.stringify(id)}: ${JSON.stringify(defaultMessage)},`,
      );
    }
  } else {
    console.log(`${name} has all ${Object.keys(source).length} messages.`);
  }
}
