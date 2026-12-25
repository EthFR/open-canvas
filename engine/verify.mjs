import assert from "node:assert/strict";
import { createHash } from "node:crypto";
import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";

process.chdir(fileURLToPath(new URL(".", import.meta.url)));

function testRenderer(engine) {
  const surface = engine.Surface.MakeSurface(4, 4);
  assert.ok(surface);
  const paint = new engine.Paint();
  try {
    const canvas = surface.getCanvas();
    canvas.clear([0, 0, 0, 1]);
    paint.setColor([1, 0, 0, 1]);
    canvas.drawRect([1, 1, 3, 3], paint);
    const pixels = canvas.readPixels(0, 0, {
      width: 4,
      height: 4,
      colorType: engine.ColorType.RGBA_8888,
      alphaType: engine.AlphaType.Premul,
    });
    assert.equal(pixels.length, 64);
    for (let y = 0; y < 4; y++) {
      for (let x = 0; x < 4; x++) {
        const offset = (y * 4 + x) * 4;
        const inside = x >= 1 && x < 3 && y >= 1 && y < 3;
        assert.deepEqual([...pixels.subarray(offset, offset + 4)], [inside ? 255 : 0, 0, 0, 255]);
      }
    }
  } finally {
    paint.delete();
    surface.delete();
  }
}

function testQuickJS(engine, asyncify) {
  assert.equal(Boolean(engine._QTS_BuildIsAsyncify()), asyncify);
  const runtime = engine._QTS_NewRuntime();
  assert.ok(runtime);
  try {
    const context = engine._QTS_NewContext(runtime, 0);
    assert.ok(context);
    try {
      const code = Buffer.from("6 * 7");
      const filename = Buffer.from("smoke.js");
      const source = engine._malloc(code.length + filename.length + 2);
      assert.ok(source);
      try {
        const path = source + code.length + 1;
        engine.HEAPU8.set(code, source);
        engine.HEAPU8[source + code.length] = 0;
        engine.HEAPU8.set(filename, path);
        engine.HEAPU8[path + filename.length] = 0;
        const result = engine._QTS_Eval(context, source, code.length, path, 0, 0);
        assert.ok(result);
        try {
          assert.equal(engine._QTS_GetFloat64(context, result), 42);
        } finally {
          engine._QTS_FreeValuePointer(context, result);
        }
      } finally {
        engine._free(source);
      }
    } finally {
      engine._QTS_FreeContext(context);
    }
  } finally {
    engine._QTS_FreeRuntime(runtime);
  }
}

const modules = JSON.parse(readFileSync("modules.json", "utf8"));
for (const { folder, filename, bindings, sha256 } of modules) {
  const wasmBinary = readFileSync("dist/" + filename);
  if (!process.argv.includes("--smoke")) {
    assert.equal(createHash("sha256").update(wasmBinary).digest("hex"), sha256, filename);
    console.log(folder, "matches shipped SHA-256");
  }
  const { default: initialize } = await import("./bindings/" + bindings);
  const engine = await initialize({ wasmBinary });
  if (folder === "pencil") testRenderer(engine);
  else testQuickJS(engine, folder === "quickjs-async");
  console.log(folder, "passed smoke test");
}
