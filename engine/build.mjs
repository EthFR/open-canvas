import { spawnSync } from "node:child_process";
import { appendFileSync, mkdirSync, mkdtempSync, readFileSync, renameSync, rmSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { fileURLToPath } from "node:url";

process.chdir(fileURLToPath(new URL(".", import.meta.url)));
const modules = JSON.parse(readFileSync("modules.json", "utf8"));
const assembler = process.env.WAT2WASM || "wat2wasm";

function readUnsigned(bytes, offset) {
  let value = 0;
  for (let shift = 0; shift <= 28 && offset < bytes.length; shift += 7) {
    const byte = bytes[offset++];
    value += (byte & 127) * 2 ** shift;
    if (byte < 128) return { value, offset };
  }
  throw new Error("Invalid unsigned LEB128 in assembled module");
}

// Emscripten includes a DataCount section that WABT can omit when no code
// references passive segments. Copy the count from the new data section.
function withDataCount(bytes) {
  let codeStart;
  let offset = 8;
  while (offset < bytes.length) {
    const id = bytes[offset];
    if (id === 12) return bytes;
    if (id === 10) codeStart = offset;
    const size = readUnsigned(bytes, offset + 1);
    if (id === 11 && codeStart !== undefined) {
      const count = readUnsigned(bytes, size.offset);
      const encoded = bytes.subarray(size.offset, count.offset);
      return Buffer.concat([
        bytes.subarray(0, codeStart),
        Buffer.from([12, encoded.length]),
        encoded,
        bytes.subarray(codeStart),
      ]);
    }
    offset = size.offset + size.value;
  }
  return bytes;
}

function assemble(module, stage) {
  const source = join(stage, module.folder + ".wat");
  const output = join(stage, module.filename);
  const order = readFileSync(join(module.folder, "order.txt"), "utf8").trim().split(/\r?\n/);
  for (const fragment of order) {
    appendFileSync(source, readFileSync(join(module.folder, "wat", fragment)));
  }
  const result = spawnSync(assembler, ["--enable-threads", source, "-o", output], {
    stdio: "inherit",
  });
  if (result.error?.code === "ENOENT") {
    throw new Error("Install native WABT 1.0.39 or set WAT2WASM to its executable path.");
  }
  if (result.error) throw result.error;
  if (result.status !== 0) throw new Error("Assembly failed for " + module.folder);
  const raw = readFileSync(output);
  const binary = module.dataCount ? withDataCount(raw) : raw;
  if (!WebAssembly.validate(binary)) throw new Error("Invalid WebAssembly in " + module.folder);
  writeFileSync(output, binary);
  console.log(module.folder, binary.length, "bytes");
}

mkdirSync("dist", { recursive: true });
const stage = mkdtempSync(join("dist", ".build-"));
try {
  for (const module of modules) assemble(module, stage);
  for (const { filename } of modules) renameSync(join(stage, filename), join("dist", filename));
} finally {
  rmSync(stage, { recursive: true, force: true });
}
