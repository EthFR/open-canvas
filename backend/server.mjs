import { createHash, randomUUID } from "node:crypto";
import { mkdir, readFile, rename, rm, writeFile } from "node:fs/promises";
import { createServer } from "node:http";
import { fileURLToPath } from "node:url";
import sirv from "sirv";

const assets = sirv(
  fileURLToPath(new URL("../frontend/dist-local/", import.meta.url)),
);
const seed = new URL("../frontend/preview/demo.pen", import.meta.url);
const data = new URL("./data/", import.meta.url);
const documentPath = new URL("demo.pen", data);
const maxBytes = 32 * 1024 * 1024;
let saving = false;

function revision(content) {
  return '"' + createHash("sha256").update(content).digest("hex") + '"';
}

async function readDocument() {
  try {
    return await readFile(documentPath);
  } catch (error) {
    if (error.code !== "ENOENT") throw error;
    return readFile(seed);
  }
}

function isDocument(content) {
  try {
    const document = JSON.parse(content.toString("utf8"));
    return (
      typeof document?.version === "string" && Array.isArray(document.children)
    );
  } catch {
    return false;
  }
}

async function saveDocument(request, response) {
  if (request.headers["content-type"]?.split(";")[0] !== "application/json") {
    return response.writeHead(415).end();
  }
  const chunks = [];
  let size = 0;
  for await (const chunk of request) {
    size += chunk.length;
    if (size > maxBytes) return response.writeHead(413).end();
    chunks.push(chunk);
  }
  const content = Buffer.concat(chunks);
  if (!isDocument(content)) return response.writeHead(400).end();

  // Keep the revision check and rename together across tabs in this server.
  if (saving) return response.writeHead(409).end();
  saving = true;
  const temporary = new URL(randomUUID() + ".tmp", data);
  try {
    const current = await readDocument();
    if (request.headers["if-match"] !== revision(current)) {
      return response.writeHead(412).end();
    }
    await mkdir(data, { recursive: true });
    await writeFile(temporary, content, { flag: "wx", flush: true });
    await rename(temporary, documentPath);
    response.writeHead(204, { ETag: revision(content) }).end();
  } finally {
    saving = false;
    await rm(temporary, { force: true });
  }
}

const server = createServer(async (request, response) => {
  try {
    response.setHeader("Cache-Control", "no-store");
    if (request.url !== "/api/document") return assets(request, response);
    if (request.method === "GET") {
      const content = await readDocument();
      response
        .writeHead(200, {
          "Content-Type": "application/json; charset=utf-8",
          ETag: revision(content),
        })
        .end(content);
    } else if (request.method === "PUT") {
      await saveDocument(request, response);
    } else {
      response.writeHead(405, { Allow: "GET, PUT" }).end();
    }
  } catch (error) {
    console.error("Document request failed", error.message);
    if (!response.headersSent) response.writeHead(500).end();
  }
});

server.listen(Number(process.env.PORT || 5173), "127.0.0.1", () => {
  console.log(
    `OpenCanvas running at http://127.0.0.1:${server.address().port}/`,
  );
});
