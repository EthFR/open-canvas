import * as fs from "node:fs";
import * as path from "node:path";
import { collectNodeKeys, keysToTypeScript } from "./schema-to-keys";
import { convertJSONSchemaToTypeScript } from "./schema-to-ts";
import { convertJSONSchemaToValidator } from "./schema-to-validator";

for (const file of fs.readdirSync(__dirname)) {
  if (file.endsWith(".generated.ts")) {
    fs.rmSync(path.join(__dirname, file));
  }
}

const schemaPath = path.join(__dirname, "..", "pen.schema.json");
const schema = JSON.parse(fs.readFileSync(schemaPath, "utf8"));
const version = schema.properties.version.const;

const typesPath = path.join(__dirname, "types.generated.ts");
fs.writeFileSync(
  typesPath,
  convertJSONSchemaToTypeScript(schema, "Document", "private"),
);
console.log(`Types output: ${typesPath}`);

const validator = convertJSONSchemaToValidator(schema);
const validatorPath = path.join(__dirname, `validator.generated.ts`);
fs.writeFileSync(validatorPath, validator);
console.log(`Validator output: ${validatorPath}`);

const keysPath = path.join(__dirname, "node-keys.generated.ts");
fs.writeFileSync(keysPath, keysToTypeScript(collectNodeKeys(schema)));
console.log(`Keys output: ${keysPath}`);

const indexContent = `// Content of this file is generated from "npm run generate"

export * from "./node-keys.generated";
export * from "./types.generated";
export * from "./validator.generated";

export const CURRENT_SCHEMA_VERSION = "${version}";
`;
const indexPath = path.join(__dirname, `index.ts`);
fs.writeFileSync(indexPath, indexContent);
console.log(`Generated index.ts`);

// Generate minified TypeScript for embedding in tool handlers (smaller token footprint).
const publicTypes = convertJSONSchemaToTypeScript(
  schema,
  "Document",
  "public",
  true,
);
const penSchemaMd = `# .pen File Schema\n\n\`\`\`typescript\n${publicTypes}\n\`\`\``;
const penSkillSchemaPath = path.join(
  __dirname,
  "..",
  "..",
  "..",
  "skills",
  "pen-dev",
  "pen-schema.md",
);
fs.writeFileSync(penSkillSchemaPath, penSchemaMd);
console.log(`Pen skill schema markdown: ${penSkillSchemaPath}`);
