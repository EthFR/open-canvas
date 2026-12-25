import { build, context } from "esbuild";
import { cp, copyFile, readFile } from "node:fs/promises";
import { resolve } from "node:path";
import { fileURLToPath } from "node:url";

process.chdir(fileURLToPath(new URL(".", import.meta.url)));
const local = process.argv.includes("--local");
const serve = process.argv.includes("--preview");
const preview = serve || process.argv.includes("--build-preview");
const output = local ? "dist-local" : "dist";
await cp("public", output, { recursive: true });
if (process.argv.includes("--engine")) {
  const modules = JSON.parse(await readFile("../engine/modules.json", "utf8"));
  for (const { filename } of modules) {
    await copyFile(resolve("../engine/dist", filename), resolve(output, "assets", filename));
  }
}
await copyFile("src/styles/editor.css", `${output}/assets/index-B5enIEsM.css`);

const options = {
  absWorkingDir: process.cwd(),
  define: {
    __PEN_PREVIEW__: JSON.stringify(preview || local),
    __PEN_LOCAL__: JSON.stringify(local),
  },
  loader: { ".worker.js": "text", ".txt": "text", ".css": "text" },
  entryPoints: ["src/main.js"],
  outfile: `${output}/assets/index.js`,
  format: "esm",
  bundle: true,
  minify: true,
  legalComments: "none",
  treeShaking: false,
  target: "esnext",
  jsx: "automatic",
  alias: { "react/jsx-runtime": resolve("src/jsx-runtime.js") },
  plugins: [
    {
      name: "preserve-lazy-assets",
      setup(build) {
        build.onResolve({ filter: /.*/ }, (args) => {
          if (args.kind === "dynamic-import") {
            return { path: args.path, external: true };
          }
        });
      },
    },
  ],
  logLevel: "info",
  logLimit: 12,
};

if (preview) {
  await copyFile("preview/demo.pen", "dist/demo.pen");
}

if (serve) {
  const ctx = await context(options);
  await ctx.rebuild();
  await ctx.serve({ servedir: "dist", host: "0.0.0.0", port: 5173 });
} else {
  await build(options);
}
