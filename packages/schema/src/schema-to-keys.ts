export interface KeyRequirement {
  readonly key: string | undefined;
  readonly in: readonly string[] | undefined;
  readonly inLayout: boolean | undefined;
}

export interface KeyFormat {
  readonly key: string;
  readonly default: unknown;
  readonly variable: boolean;
  readonly overridable: boolean;
  readonly writeDefault: boolean;
  readonly requires: KeyRequirement | undefined;
}

export function isKeyOverlay(schema: object): boolean {
  for (const key in schema) {
    if (key !== "default" && !key.startsWith("_")) {
      return false;
    }
  }
  return true;
}

interface RequirementSchema {
  key?: string;
  in?: string[];
  inLayout?: boolean;
}

interface PropertySchema {
  $ref?: string;
  type?: string;
  oneOf?: PropertySchema[];
  allOf?: PropertySchema[];
  anyOf?: PropertySchema[];
  properties?: Record<string, PropertySchema>;
  _requires?: RequirementSchema;
  _writeDefault?: boolean;
  _overridable?: boolean;
  const?: string;
  default?: unknown;
}

interface ObjectSchema {
  $ref?: string;
  properties?: Record<string, PropertySchema>;
  allOf?: ObjectSchema[];
  oneOf?: ObjectSchema[];
}

interface Schema {
  properties: { children: { items: ObjectSchema } };
  $defs: Record<string, ObjectSchema>;
}

interface NodeTypeKeys {
  type: string;
  keys: KeyFormat[];
  canHaveChildren: boolean;
}

export function collectNodeKeys(schema: Schema): NodeTypeKeys[] {
  const types: NodeTypeKeys[] = [];
  const options: ObjectSchema[] = [schema.properties.children.items];
  for (const option of schema.$defs.child.oneOf ?? []) {
    options.push(option);
  }
  for (const option of options) {
    const name = refName(option.$ref!);
    const definition = schema.$defs[name];
    const type = definition.properties?.type?.const;
    if (type == null || type === "ref") {
      continue;
    }

    const properties = new Map<string, PropertySchema>();
    collectProperties(schema, definition, properties);

    const keys: KeyFormat[] = [];
    let canHaveChildren = false;
    for (const key of ["type", "id"]) {
      keys.push(formatOf(schema, key, properties.get(key)!));
    }
    for (const [key, property] of properties) {
      if (key === "type" || key === "id") {
        continue;
      }
      if (key === "children") {
        canHaveChildren = true;
        continue;
      }
      keys.push(formatOf(schema, key, property));
    }

    for (const format of keys) {
      const required = format.requires?.key;
      if (required != null && !properties.has(required)) {
        throw new Error(
          `pen.schema.json: '${format.key}' of '${type}' requires '${required}', the type doesn't have it`,
        );
      }
    }

    types.push({ type, keys, canHaveChildren });
  }
  return types;
}

function formatOf(
  schema: Schema,
  key: string,
  property: PropertySchema,
): KeyFormat {
  let requires: KeyRequirement | undefined;
  if (property._requires != null) {
    requires = {
      key: property._requires.key,
      in: property._requires.in,
      inLayout: property._requires.inLayout,
    };
  }

  let overridable = property._overridable ?? true;
  if (property.const !== undefined) {
    overridable = false;
  }

  return {
    key,
    default: property.default,
    variable: takesVariable(schema, property, new Set()),
    overridable,
    writeDefault: property._writeDefault ?? false,
    requires,
  };
}

// NOTE(sedivy): Whether the key's own value can be a `"$name"`. Variables
// inside its objects or arrays are bound by the converter of that value.
function takesVariable(
  schema: Schema,
  property: PropertySchema,
  visited: Set<string>,
): boolean {
  const ref = property.$ref;
  if (ref != null) {
    if (ref === "#/$defs/variable") {
      return true;
    }
    if (visited.has(ref)) {
      return false;
    }
    visited.add(ref);
    if (
      takesVariable(
        schema,
        schema.$defs[refName(ref)] as PropertySchema,
        visited,
      )
    ) {
      return true;
    }
  }
  for (const list of [property.oneOf, property.allOf, property.anyOf]) {
    for (const option of list ?? []) {
      if (takesVariable(schema, option, visited)) {
        return true;
      }
    }
  }
  return false;
}

function collectProperties(
  schema: Schema,
  definition: ObjectSchema,
  into: Map<string, PropertySchema>,
) {
  if (definition.$ref != null) {
    collectProperties(schema, schema.$defs[refName(definition.$ref)], into);
    return;
  }
  for (const base of definition.allOf ?? []) {
    collectProperties(schema, base, into);
  }
  for (const [key, property] of Object.entries(definition.properties ?? {})) {
    if (isKeyOverlay(property)) {
      const base = into.get(key);
      if (base == null) {
        throw new Error(
          `pen.schema.json: "${key}" only changes a key, nothing it builds on has it`,
        );
      }
      into.set(key, { ...base, ...property });
      continue;
    }
    into.delete(key);
    into.set(key, property);
  }
}

function refName(ref: string): string {
  return ref.substring(ref.lastIndexOf("/") + 1);
}

function formatToTypeScript(format: KeyFormat): string {
  let requires = "undefined";
  if (format.requires != null) {
    requires = `{ key: ${optionalJSON(format.requires.key)}, in: ${optionalJSON(format.requires.in)}, inLayout: ${optionalJSON(format.requires.inLayout)} }`;
  }
  return `{ key: ${JSON.stringify(format.key)}, default: ${optionalJSON(format.default)}, variable: ${format.variable}, overridable: ${format.overridable}, writeDefault: ${format.writeDefault}, requires: ${requires} }`;
}

function optionalJSON(value: unknown): string {
  if (value === undefined) {
    return "undefined";
  }
  return JSON.stringify(value);
}

export function keysToTypeScript(types: NodeTypeKeys[]): string {
  const lines: string[] = [];
  lines.push('// Content of this file is generated from "pen.schema.json"');
  lines.push("");
  lines.push(
    'import type { KeyFormat, KeyRequirement } from "./schema-to-keys";',
  );
  lines.push("");
  lines.push("export type { KeyFormat, KeyRequirement };");
  lines.push("");
  lines.push("export const NODE_KEYS = {");
  for (const type of types) {
    lines.push(`  ${JSON.stringify(type.type)}: [`);
    for (const format of type.keys) {
      lines.push(`    ${formatToTypeScript(format)},`);
    }
    lines.push("  ],");
  }
  lines.push("} as const satisfies Record<string, readonly KeyFormat[]>;");
  lines.push("");
  lines.push("export type KeyNodeType = keyof typeof NODE_KEYS;");
  lines.push("");
  lines.push(
    'export type NodeKey = (typeof NODE_KEYS)[KeyNodeType][number]["key"];',
  );
  lines.push("");
  lines.push(
    "export const CAN_HAVE_CHILDREN: Readonly<Record<KeyNodeType, boolean>> = {",
  );
  for (const type of types) {
    lines.push(`  ${JSON.stringify(type.type)}: ${type.canHaveChildren},`);
  }
  lines.push("};");
  lines.push("");
  return lines.join("\n");
}
