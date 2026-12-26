import { reviewContext, validContext, recordChanges, suggest } from "../chat/agent-review.js";
import { vectorOperation } from "../canvas/vector-agent.js";
import {
  Aw,
  Bi,
  D5,
  Dkt,
  E6,
  EC,
  Eft,
  Ekt,
  Fa,
  Fi,
  Hi,
  I9,
  Ia,
  J2,
  Logger,
  MBe,
  N9,
  Na,
  O2,
  O9,
  OTt,
  P9,
  RDt,
  Sa,
  SceneGraph,
  Skt,
  T6,
  Tkt,
  U9,
  Ub,
  Vi,
  Xb,
  Y4,
  b5,
  bkt,
  cet,
  co,
  dft,
  fa,
  fb,
  j2,
  j9,
  jBe,
  k9,
  kkt,
  lb,
  mft,
  q4,
  qb,
  v9,
  wkt,
  yn,
  z9,
} from "../runtime.js";

var executeLogger = new Logger(`pencil-editor:execute`);
var fO = [`document`, `root`, `#document`, `#root`];
var Akt = 268435456;
var jkt = 524288;
var Mkt = 2e3;
var pO = `__batchDesignFailed`;
var Nkt = 55e3;
var mO = 1048576;
var Pkt = [`glsl`, `frag`, `js`, `mjs`, `json`, `svg`, `txt`];
var Fkt = [...Na, `icons`, ...Ia];
var Ikt = v9({
  error: "`nodeId` property is required for Generate operation!",
}).min(1, {
  error: "`nodeId` property is required for Generate operation!",
});
var Lkt = v9({
  error: "`prompt` property is required for Generate operation!",
}).min(1, {
  error: "`prompt` property is required for Generate operation!",
});
var Rkt = v9({
  error: "`imageUrl` property is required for Generate operation!",
}).min(1, {
  error: "`imageUrl` property is required for Generate operation!",
});
var zkt = v9({
  error: 'Each icon in Generate("icons") needs a `subject`!',
}).min(1, {
  error: 'Each icon in Generate("icons") needs a `subject`!',
});
var Bkt = '`icons` must list 1 to 9 `{ nodeId, subject }` objects for Generate("icons")!';
var Vkt = v9({
  error: '`style` property is required for Generate("icons")!',
}).min(1, {
  error: '`style` property is required for Generate("icons")!',
});
var Hkt = j9(
  `type`,
  [
    k9({
      type: N9(Na),
      nodeId: Ikt,
      prompt: Lkt,
    }),
    k9({
      type: P9(`icons`),
      icons: O9(
        k9({
          nodeId: Ikt,
          subject: zkt,
        }),
        {
          error: Bkt,
        },
      )
        .min(1, {
          error: Bkt,
        })
        .max(9, {
          error: Bkt,
        })
        .refine((arg1) => new Set(arg1.map((item) => item.subject)).size === arg1.length, {
          error: 'Every icon in Generate("icons") needs a different `subject`!',
        }),
      style: Vkt,
    }),
    k9({
      type: P9(`vectorize-image`),
      nodeId: Ikt,
      imageUrl: Rkt,
    }),
    k9({
      type: P9(`remove-background`),
      imageUrl: Rkt,
    }),
    k9({
      type: N9(Fa),
      imageUrl: Rkt,
      prompt: Lkt,
    }),
  ],
  {
    error: `\`type\` property must be one of ${Fkt.join(`, `)} for Generate operation!`,
  },
);
var hO = class extends Error {
  constructor(arg1, arg2) {
    super(arg2);
    this.kind = arg1;
  }
};
function gO(arg1) {
  return arg1 instanceof hO
    ? arg1.kind
    : arg1 instanceof Error && arg1.name && arg1.name !== `Error`
      ? arg1.name
      : `other`;
}

function Ukt(arg1) {
  if (typeof arg1 == `object` && arg1) {
    let name = arg1.name;
    if (typeof name == `string` && name.length > 0) return name;
  }
  return `script`;
}

var Wkt = {
  notFound: (arg1, arg2) =>
    new hO(
      `missing-node`,
      arg1 > 0
        ? `edits[${arg1}]: \`find\` text ${arg2} was not found in the failed snippet after the preceding edits were applied (edits apply in order, each to the result of the previous one). Fix the edit, or resend the full corrected snippet in \`input\`.`
        : `edits[${arg1}]: \`find\` text ${arg2} was not found in the failed snippet. Fix the edit, or resend the full corrected snippet in \`input\`.`,
    ),
  ambiguous: (arg1, arg2, arg3) =>
    new hO(
      `invalid-edits`,
      `edits[${arg1}]: \`find\` text ${arg2} matches ${arg3} places in the failed snippet. Extend it to make it unique, or set \`all: true\` to replace every occurrence.`,
    ),
};
var Gkt = {
  notFound: (arg1, arg2) =>
    new hO(
      `asset-file`,
      arg1 > 0
        ? `edits[${arg1}]: \`find\` text ${arg2} was not found in the file after the preceding edits were applied (edits apply in order, each to the result of the previous one). Fix the edit; \`ReadAsset\` returns the file's current text.`
        : `edits[${arg1}]: \`find\` text ${arg2} was not found in the file. Fix the edit; \`ReadAsset\` returns the file's current text.`,
    ),
  ambiguous: (arg1, arg2, arg3) =>
    new hO(
      `invalid-edits`,
      `edits[${arg1}]: \`find\` text ${arg2} matches ${arg3} places in the file. Extend it to make it unique, or set \`all: true\` to replace every occurrence.`,
    ),
};
function Kkt(arg1, arg2, arg3) {
  let value = arg1,
    value2 = false,
    items = [
      (arg12) => arg12,
      (arg12) =>
        arg12.replaceAll(
          `
`,
          `\\n`,
        ),
      (arg12) =>
        arg12.replaceAll(
          `\\n`,
          `
`,
        ),
    ];
  for (let [value3, value4] of arg2.entries()) {
    let replace = value4.replace,
      items2 = [value];
    for (let [value6, value7] of items.entries())
      if (((items2 = value.split(value7(value4.find))), items2.length > 1)) {
        replace = value7(value4.replace);
        value6 > 0 && (value2 = true);
        break;
      }
    let value5 = items2.length - 1,
      result = JSON.stringify(value4.find.length > 80 ? `${value4.find.slice(0, 77)}...` : value4.find);
    if (value5 === 0) throw arg3.notFound(value3, result);
    if (value5 > 1 && value4.all !== true) throw arg3.ambiguous(value3, result, value5);
    value = items2.join(replace);
  }
  return {
    text: value,
    usedEscapeVariant: value2,
  };
}

function qkt(arg1) {
  return arg1?.trim() || void 0;
}

function Jkt(arg1) {
  let value = arg1.partial === true,
    value2 = (arg1.input ?? ``).trim().length === 0,
    result = qkt(arg1.editId);
  if (arg1.edits != null && !Array.isArray(arg1.edits))
    throw new hO(
      `invalid-edits`,
      "`edits` must be an array of `{ find, replace }` objects. Send the `edits` that patch the failed snippet, or resend the full corrected snippet in `input`.",
    );
  let value3 = arg1.edits ?? [];
  if (value3.length === 0) {
    if (result !== void 0)
      throw new hO(
        `invalid-edits`,
        arg1.edits === void 0
          ? "`editId` requires `edits`. Send the `edits` that patch the failed snippet, or resend the full corrected snippet in `input` without an `editId`."
          : "`edits` must contain at least one edit. Fix the edits and call `execute` again with the same `editId`, or resend the full corrected snippet in `input` without an `editId`.",
      );
    if (value2 && !value)
      throw new hO(
        `invalid-edits`,
        "Nothing to execute: `input` is empty and no `edits` were given. Send the JavaScript snippet in `input`, or send `edits` together with the `editId` from a failed call.",
      );
    return {
      javascript: arg1.input ?? ``,
      partial: value,
    };
  }
  if (value)
    throw new hO(
      `invalid-edits`,
      "`edits` cannot be sent as a partial call. Send the complete `edits` array in a single non-partial `execute` call.",
    );
  for (let [value4, value5] of value3.entries())
    if (
      typeof value5 != `object` ||
      !value5 ||
      typeof value5.find != `string` ||
      value5.find.length === 0 ||
      typeof value5.replace != `string`
    )
      throw new hO(
        `invalid-edits`,
        `edits[${value4}] must be an object with a non-empty \`find\` string and a \`replace\` string!`,
      );
  if (!value2)
    throw new hO(
      `invalid-edits`,
      "Provide either `input` or `edits`, not both. Use `edits` alone to patch and re-run a failed call.",
    );
  if (result === void 0)
    throw new hO(
      `invalid-edits`,
      "`editId` is required when using `edits`. Pass the editId printed in the failure message.",
    );
  return {
    editId: result,
    edits: value3,
  };
}

var Ykt = class extends Error {
  constructor(arg1) {
    super(`Batch design process timed out after ${arg1}ms`);
    this.timeoutMs = arg1;
    this.name = `ExecuteProcessTimeoutError`;
  }
};
async function Xkt(arg1, arg2) {
  let value;
  try {
    return await Promise.race([
      arg1,
      new Promise((arg12, arg22) => {
        value = setTimeout(() => {
          arg22(new Ykt(arg2));
        }, arg2);
      }),
    ]);
  } finally {
    value && clearTimeout(value);
  }
}

var Zkt = class {
  constructor(arg1, value = new OTt()) {
    this.schemaValidationCallback = (arg12) => {
      throw (
        executeLogger.error(arg12),
        this.sceneManager.telemetry(`schema-node-validation`, {
          message: dft(arg12),
        }),
        new hO(`schema-validation`, arg12)
      );
    };
    this.throwInvalidRef = (arg12) => {
      throw this.sceneManager.scenegraph.getNodeByPath(arg12)?.isPage
        ? new hO(`invalid-argument`, `'${arg12}' is a page. A ref can only point at a component.`)
        : new hO(`missing-node`, `Tried to reference non-existent node '${arg12}'`);
    };
    this.sceneManager = arg1;
    this.toolCalls = new Map();
    this.persistedBindings = value.bindings;
    this.failedSources = value.failedSources;
  }
  async getToolCall(arg1, arg2, arg3) {
    let result = this.toolCalls.get(arg1);
    if (result) return result;
    let result2 = (async () => {
      let options = {
        id: arg1,
        review: reviewContext(this.sceneManager, arg2, arg1),
        block: this.sceneManager.scenegraph.beginUpdate(),
        document: this.sceneManager.documentManager.document,
        validator: new cet(this.sceneManager),
        failed: false,
        didGenerateImages: false,
        didGenerateSvgs: false,
        queue: new RDt({
          concurrency: 1,
        }),
        errors: [],
        replacedIDs: new Map(),
        nodeNamesToIds: [],
        printed: [],
        screenshots: [],
        sourceSeen: ``,
        agentId: arg2,
        shouldAgentMakeImages: arg3,
        usedEscapeVariant: false,
        deferredNodeIds: [],
        startedAt: Date.now(),
        opCount: 0,
        errorKinds: [],
      };
      try {
        let value = await this.sceneManager.scriptManager.getAsyncModule();
        this.setupQuickJS(value, options);
      } catch (error) {
        executeLogger.error(`[batch-design][${options.id}] failed to initialize QuickJS:`, error);
        let value = error instanceof Error ? error.message : String(error);
        options.errors.push(`Failed to execute: ${value}`);
        options.errorKinds.push(gO(error));
        options.failed = true;
      }
      this.toolCalls.set(arg1, options);
      return options;
    })();
    this.toolCalls.set(arg1, result2);
    return result2;
  }
  async process(arg1, arg2, arg3) {
    return Xkt(this.processInternal(arg1, arg2, arg3), Nkt);
  }
  async processInternal(arg1, arg2, arg3) {
    let value = await this.getToolCall(
        arg3,
        arg2,
        arg1.shouldAgentMakeImages || !this.sceneManager.isSignedIn(),
      ),
      value2 = arg1.partial === true,
      result = qkt(arg1.editId),
      result2 = this.resolveSourceToExecute(arg1, value, arg2);
    if (
      (!value.failed &&
        result2 !== void 0 &&
        value.queue.add(async () => {
          value.failed || (await this.executeJavaScript(value, result2, !value2));
        }),
      !value2)
    ) {
      if (
        (await value.queue.onIdle(),
        this.toolCalls.delete(arg3),
        value.document !== this.sceneManager.documentManager.document &&
          (value.errors.push(
            `The document was reopened while this call ran, so none of its changes were kept. Read the document again before redoing them.`,
          ),
          (value.failed = true)),
        !value.failed)
      )
        for (let value3 of this.sceneManager.scenegraph.components.emptyVariantsContainers())
          (value.errors.push(
            `The variants node '${value3.path}' has no variants. Insert at least one variant into it in the same call, or delete it.`,
          ),
            (value.failed = true));
      if (!validContext(this.sceneManager, value.review) || this.sceneManager.scenegraph.isReadonly) {
        value.failed = true;
        value.errors.push("The editor session changed or is now read-only.");
      }
      const batch = value.vectorBatch;
      const changed = batch && batch.shapes !== batch.source.shapes;
      if ((changed || batch?.selected) && (this.sceneManager.vectorDraft !== batch.source || !batch.source.ready() || !batch.shapes.length)) {
        value.failed = true;
        value.errors.push("The vector is busy, empty or has changed. Read the drawing again before editing.");
      }
      try {
        if (value.failed) {
          executeLogger.error(
            `[batch-design][${value.id}] tool call failed (${value.errors.join(`
`)})`,
          );
          this.sceneManager.scenegraph.rollbackBlock(value.block);
          let value3;
          result2 === void 0
            ? (value3 =
                result && this.getFailedSource(result, arg2)
                  ? `- The failed snippet "${result}" was NOT modified. Fix the \`edits\` so each \`find\` matches its content exactly and call \`execute\` again with the same \`editId\`, or resend the full corrected snippet in \`input\`.`
                  : "- Resend the full corrected snippet in `input`.")
            : result
              ? (this.failedSources.set(result, {
                  agentId: arg2,
                  source: value.sourceSeen,
                }),
                (value3 = `- The edits were applied, but the patched snippet failed with the error above. Fix it with another \`edits\` call using the same \`editId\` - \`find\` texts must match the snippet as already patched.
- \`editId\`: "${result}"`))
              : (value3 = `- IMPORTANT: Fix this by calling \`execute\` again with the \`edits\` parameter instead of regenerating the whole snippet
- \`editId\`: "${this.storeFailedSource(value.sourceSeen, arg2)}"`);
          return {
            message: this.createFailureResponse(value.errors, value3),
            success: false,
            stats: this.collectStats(value),
          };
        }
        {
          result && this.failedSources.delete(result);
          value.usedEscapeVariant && this.sceneManager.telemetry(`execute-edit-escape-fallback`);
          let value3 = new Map(Object.entries(iAt(value.quickJS)));
          value.agentId && this.persistedBindings.set(value.agentId, value3);
          this.sceneManager.scenegraph.commitBlock(value.block, {
            undo: true,
          });
          try { recordChanges(this.sceneManager, value); }
          catch (error) { executeLogger.error("Unable to capture agent changes", error); }
          if (changed) batch.source.apply(batch.shapes, batch.index);
          else if (batch?.selected) batch.source.select(batch.index);
          let result3 = this.collectStats(value);
          this.sceneManager.trackCreatedNodes(value.block.topLevelAddedNodes(), `agent`);
          return {
            message: this.createResponse(value, value3),
            success: true,
            images: value.screenshots.length === 0 ? void 0 : value.screenshots,
            stats: result3,
          };
        }
      } finally {
        value.quickJS?.context.dispose();
        value.quickJS = void 0;
      }
    }
  }
  resolveSourceToExecute(arg1, arg2, arg3) {
    try {
      let result = Jkt(arg1);
      if (`javascript` in result) {
        let value = result.partial || arg2.sourceSeen.length === 0 ? result.javascript : ``;
        arg2.sourceSeen += value;
        return value;
      }
      if (arg2.failed) return;
      if (arg2.sourceSeen.length > 0)
        throw new hO(
          `invalid-edits`,
          "`edits` cannot be mixed with a streamed `input`. Send `edits` alone in a new `execute` call, or resend the full corrected snippet in `input`.",
        );
      let result2 = this.resolveEditTarget(arg2, result.edits, result.editId, arg3);
      arg2.sourceSeen = result2;
      return result2;
    } catch (error) {
      arg2.errors.push(error instanceof Error ? error.message : String(error));
      arg2.errorKinds.push(gO(error));
      arg2.failed = true;
      return;
    }
  }
  getFailedSource(arg1, arg2) {
    let result = this.failedSources.get(arg1);
    if (result && result.agentId === arg2) return result;
  }
  storeFailedSource(arg1, arg2) {
    let result = SceneGraph.createUniqueID();
    this.failedSources.set(result, {
      source: arg1,
      agentId: arg2,
    });
    return result;
  }
  resolveEditTarget(arg1, arg2, arg3, arg4) {
    let failedSource = this.getFailedSource(arg3, arg4);
    if (!failedSource)
      throw new hO(
        `invalid-edits`,
        `Unknown editId '${arg3}'. Resend the full corrected snippet in \`input\`.`,
      );
    let result = Kkt(failedSource.source, arg2, Wkt);
    result.usedEscapeVariant && (arg1.usedEscapeVariant = true);
    return result.text;
  }
  setupQuickJS(arg1, arg2) {
    let result = arg1.newContext(),
      runtime = result.runtime;
    runtime.setMemoryLimit(Akt);
    runtime.setMaxStackSize(jkt);
    arg2.quickJS = {
      runtime,
      context: result,
      rechunker: new bkt(),
      deadline: 0,
      source: ``,
    };
    try {
      this.setupQuickJSFFI(arg2);
      let value = new Map(fO.map((item) => [item, item]));
      if (arg2.agentId)
        for (let [value2, value3] of this.persistedBindings.get(arg2.agentId)?.entries() ?? [])
          value.set(value2, value3);
      let result2 = result.evalCode(aAt(value), `batch_design_runtime.js`);
      if (result2.error) {
        let result3 = result.dump(result2.error);
        throw (result2.error.dispose(), new hO(`script`, oAt(result3, arg2.quickJS.source)));
      }
      result2.value.dispose();
    } catch (error) {
      throw (arg2.quickJS.context.dispose(), (arg2.quickJS = void 0), error);
    } finally {
      runtime.removeInterruptHandler();
    }
  }
  async executeJavaScript(arg1, arg2, arg3) {
    let quickJS = arg1.quickJS;
    if (quickJS) {
      quickJS.rechunker.write(arg2);
      quickJS.source = quickJS.rechunker.read(arg3);
      quickJS.deadline = Date.now() + Mkt;
      quickJS.runtime.setInterruptHandler(() => Date.now() > quickJS.deadline);
      try {
        let value = await quickJS.context.evalCodeAsync(quickJS.source, `batch_design.js`);
        if (value.error) {
          let result = quickJS.context.dump(value.error);
          value.error.dispose();
          let result2 = oAt(result, quickJS.source);
          executeLogger.error(`[batch-design][${arg1.id}] failed to execute JavaScript:`, result2);
          arg1.errors.push(`Failed to execute: ${result2}`);
          arg1.errorKinds.push(Ukt(result));
          arg1.failed = true;
          return;
        }
        value.value.dispose();
      } catch (error) {
        executeLogger.error(`[batch-design][${arg1.id}] failed to execute JavaScript:`, error);
        let value = error instanceof Error ? error.message : String(error);
        arg1.errors.push(`Failed to execute: ${value}`);
        arg1.errorKinds.push(gO(error));
        arg1.failed = true;
      } finally {
        quickJS.runtime.removeInterruptHandler();
      }
    }
  }
  collectStats(arg1) {
    let value = arg1.failed ? [] : arg1.block.topLevelAddedNodes();
    return {
      durationMs: Date.now() - arg1.startedAt,
      opCount: arg1.opCount,
      nodesCreated: value.length,
      nodeTypes: [...new Set(value.map((item) => item.type))].sort(),
      errorCount: arg1.errors.length,
      errorKind: arg1.errorKinds[0],
    };
  }
  createFailureResponse(arg1, arg2) {
    return `### Failure during operation execution

#### Errors in the input code:
\`\`\`
${arg1.join(`
`)}
\`\`\`

- All operations in this block have been rolled back.
${arg2}`;
  }
  setupQuickJSFFI(arg1) {
    let quickJS = arg1.quickJS,
      { context } = quickJS,
      handleAction = (arg12, arg2, arg3) => {
        let value = $kt(quickJS.source, arg2) ?? `<unknown>`;
        executeLogger.error(`[batch-design][${arg12.id}] failed to execute operation:`, value, arg3);
        mAt(arg12.errors, `- \`${value}\`: ${String(arg3)}`) && arg12.errorKinds.push(gO(arg3));
        arg12.failed = true;
      },
      options = {
        Adjust: {
          handler: (call,...args)=>suggest(this.sceneManager,call,...args),
        },
        I: {
          handler: this.handleInsert.bind(this),
          returnsId: true,
        },
        C: {
          handler: this.handleCopy.bind(this),
          returnsId: true,
        },
        R: {
          handler: this.handleReplace.bind(this),
          returnsId: true,
        },
        M: {
          handler: this.handleMove.bind(this),
        },
        D: {
          handler: this.handleDelete.bind(this),
        },
        U: {
          handler: this.handleUpdate.bind(this),
        },
        V: {
          handler: this.handleSetVariables.bind(this),
        },
        P: {
          handler: this.handlePrint.bind(this),
        },
      };
    const checkWrite = () => {
      if (arg1.review.run.critique || !validContext(this.sceneManager, arg1.review) || this.sceneManager.scenegraph.isReadonly)
        throw Error("This run cannot edit the current canvas.");
    };
    for (let [value, { handler: value2, returnsId: value3 }] of Object.entries(options))
      context
        .newFunction(`__batchDesign${value}`, (arg12, ...value4) => {
          arg1.opCount++;
          let result = Date.now();
          try {
            if (value !== "P") checkWrite();
            let result2 = value2(arg1, ...value4.map((item) => context.dump(item)));
            this.sceneManager.scenegraph.components.resolveVariantInstances(arg1.block);
            return value3 ? context.newString(result2) : context.undefined;
          } catch (error) {
            handleAction(arg1, context.getString(arg12), error);
            return value3 ? context.newString(pO) : context.undefined;
          } finally {
            quickJS.deadline += Date.now() - result;
          }
        })
        .consume((arg12) => context.setProp(context.global, `__batchDesign${value}`, arg12));
    context
      .newAsyncifiedFunction(`__batchDesignG`, async (arg12, arg2, arg3, arg4) => {
        arg1.opCount++;
        let result = Date.now();
        try {
          checkWrite();
          let value = await this.handleGenerateImage(
            arg1,
            context.dump(arg2),
            context.dump(arg3),
            context.dump(arg4),
          );
          return value == null ? void 0 : context.newString(value);
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
        } finally {
          quickJS.deadline += Date.now() - result;
        }
        return context.undefined;
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignG`, arg12));
    context
      .newAsyncifiedFunction(`__batchDesignT`, async (arg12, arg2, arg3) => {
        arg1.opCount++;
        let result = Date.now();
        try {
          await this.handleTakeScreenshot(arg1, context.dump(arg2), context.dump(arg3));
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
        } finally {
          quickJS.deadline += Date.now() - result;
        }
        return context.undefined;
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignT`, arg12));
    context
      .newAsyncifiedFunction(`__batchDesignX`, async (arg12, arg2, arg3, arg4, arg5) => {
        arg1.opCount++;
        let result = Date.now();
        try {
          checkWrite();
          await this.handleExport(
            arg1,
            context.dump(arg2),
            context.dump(arg3),
            context.dump(arg4),
            context.dump(arg5),
          );
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
        } finally {
          quickJS.deadline += Date.now() - result;
        }
        return context.undefined;
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignX`, arg12));
    context
      .newAsyncifiedFunction(`__batchDesignReadAsset`, async (arg12, arg2) => {
        arg1.opCount++;
        let result = Date.now();
        try {
          return context.newString(await this.handleReadAsset(context.dump(arg2)));
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
        } finally {
          quickJS.deadline += Date.now() - result;
        }
        return context.undefined;
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignReadAsset`, arg12));
    context
      .newAsyncifiedFunction(`__batchDesignWriteAsset`, async (arg12, arg2, arg3) => {
        arg1.opCount++;
        let result = Date.now();
        try {
          checkWrite();
          await this.handleWriteAsset(arg1, context.dump(arg2), context.dump(arg3));
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
        } finally {
          quickJS.deadline += Date.now() - result;
        }
        return context.undefined;
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignWriteAsset`, arg12));
    context
      .newAsyncifiedFunction(`__batchDesignEditAsset`, async (arg12, arg2, arg3) => {
        arg1.opCount++;
        let result = Date.now();
        try {
          checkWrite();
          await this.handleEditAsset(arg1, context.dump(arg2), context.dump(arg3));
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
        } finally {
          quickJS.deadline += Date.now() - result;
        }
        return context.undefined;
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignEditAsset`, arg12));
    context
      .newFunction(`__batchDesignFindEmptySpace`, (arg12, arg2, arg3) => {
        let result = Date.now();
        try {
          let result2 = this.handleFindEmptySpace(arg1, context.dump(arg2), context.dump(arg3));
          return context.newString(JSON.stringify(result2));
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
          return context.newString(
            JSON.stringify({
              x: 0,
              y: 0,
            }),
          );
        } finally {
          quickJS.deadline += Date.now() - result;
        }
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignFindEmptySpace`, arg12));
    context
      .newFunction(`__batchDesignGetVariables`, (arg12) => {
        let result = Date.now();
        try {
          let result2 = Tkt(this.sceneManager);
          return context.newString(JSON.stringify(result2));
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
          return context.newString(
            JSON.stringify({
              variables: {},
            }),
          );
        } finally {
          quickJS.deadline += Date.now() - result;
        }
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignGetVariables`, arg12));
    context
      .newFunction(`__batchDesignPages`, () => {
        let id2 = this.sceneManager.activePage.id,
          items = [];
        for (let value of arg1.document.pages)
          items.push({
            id: value.id,
            name: value.name,
            isActive: value.id === id2,
          });
        return context.newString(JSON.stringify(items));
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignPages`, arg12));
    context
      .newFunction("__batchDesignVector", (stack, ...args) => {
        try {
          arg1.opCount++;
          if (context.dump(args[0]) !== "read") checkWrite();
          const result = vectorOperation(this.sceneManager, arg1, ...args.map(arg => context.dump(arg)));
          return context.newString(JSON.stringify(result));
        } catch (error) {
          handleAction(arg1, context.getString(stack), error);
          return context.newString("null");
        }
      })
      .consume(fn => context.setProp(context.global, "__batchDesignVector", fn));
    context
      .newFunction(`__batchDesignSelection`, () => {
        let items = [];
        for (let value of this.sceneManager.selectionManager.selectedNodes) {
          let { name } = value.properties;
          items.push({
            id: value.id,
            type: value.type,
            ...(name != null && {
              name,
            }),
          });
        }
        return context.newString(JSON.stringify(items));
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignSelection`, arg12));
    context
      .newFunction(`__batchDesignGet`, (arg12, arg2, arg3) => {
        let result = Date.now();
        try {
          let result2 = this.handleGet(arg1, context.dump(arg2), context.dump(arg3));
          return context.newString(JSON.stringify(result2));
        } catch (error) {
          handleAction(arg1, context.getString(arg12), error);
          return context.newString(
            JSON.stringify({
              nodes: [],
              layout: [],
              pages: [],
            }),
          );
        } finally {
          quickJS.deadline += Date.now() - result;
        }
      })
      .consume((arg12) => context.setProp(context.global, `__batchDesignGet`, arg12));
  }
  createResponse(arg1, arg2) {
    let text = `OK
`;
    if (
      (arg1.didGenerateImages &&
        (text += `
Images are pending, they will appear later. Do NOT worry if they don't yet show on screenshots!
`),
      arg1.usageLimit)
    ) {
      this.sceneManager.telemetry(`billing-upgrade-notice-returned`, {
        featureKey: co,
        organizationId: arg1.usageLimit.organizationId,
        limit: arg1.usageLimit.limit,
        source: `mcp-response`,
      });
      let { limit, upgradeUrl } = arg1.usageLimit,
        value =
          limit === void 0
            ? `the user's OpenCanvas plan has no image generations left for this billing period`
            : `the ${limit} image generations included in the user's OpenCanvas plan for this billing period have all been used`,
        value2 = upgradeUrl ?? `the OpenCanvas billing settings`,
        deferredNodeIds = arg1.deferredNodeIds,
        value3 = deferredNodeIds.length
          ? ` The nodes waiting for their generation are ${deferredNodeIds.map((item) => `"${item}"`).join(`, `)}.`
          : ``;
      text += `\nImage generation was DEFERRED: ${value}. Those Generate("ai") / Generate("svg") / Generate("icons") / Generate("remove-background") / Generate("replace-background") / Generate("vectorize-image") operations did not run. Each one left a \`pencil://deferred-generation/...\` image url in its place: Generate("ai") wrote it as the node's fill, Generate("svg") and Generate("vectorize-image") added it as a fill on the frame, Generate("icons") on each icon's frame, and Generate("remove-background") / Generate("replace-background") returned it instead of a new image url. The url keeps the request; nothing runs on its own, the user starts it from the canvas or the fill panel once their plan allows.${value3} Every other operation in this call was applied normally and is still on the canvas.\n\nLeave the document exactly as it is. Apply a returned \`pencil://deferred-generation/...\` url like any other image url, and never write, edit or remove one yourself. Do NOT delete, remove, hide, or undo the waiting nodes, do NOT retry the generation, do NOT switch to another generation type or a stock image, and do NOT draw the artwork by hand. Continue with the rest of the work, then tell the user which images are waiting and that they can generate them with the Generate button on each one after upgrading their plan at ${value2} or once the limit resets.\n`;
    }
    if (
      (arg1.didGenerateSvgs &&
        (text += `
SVG generation is still running and can take multiple minutes. The paths are streamed into the frame after this call finishes, so the frame is empty for now and screenshots taken right away will not show it. Do NOT re-generate it, do NOT draw the artwork by hand, and do NOT insert children into that frame. The frame keeps \`placeholder: true\` until the drawing is done - continue with other work and check that flag occasionally with Get. Once it clears, inspect the artwork in its containing frame.
`),
      arg1.agentId &&
        arg2?.size &&
        (text += `\nGlobal variables (e.g. ${Array.from(arg2.keys())[arg2.size - 1]}) carry over to subsequent calls!\n`),
      arg1.replacedIDs.size !== 0 &&
        (text += `\nInvalid \`id\` properties were replaced with new generated IDs. Use these new ids from now on:\n${Array.from(
          arg1.replacedIDs.entries().map(([value, value2]) => `- "${value}": "${value2}"`),
        ).join(`
`)}\n`),
      arg1.nodeNamesToIds.length !== 0)
    ) {
      let value = new Map();
      for (let [value3, value4] of arg2) typeof value4 == `string` && value.set(value4, value3);
      let value2 = new Map();
      for (let [value3] of arg1.nodeNamesToIds) value2.set(value3, (value2.get(value3) ?? 0) + 1);
      let text2 = ``,
        text3 = ``;
      for (let [value3, value4] of arg1.nodeNamesToIds) {
        let value5 = value2.get(value3) ?? 0;
        if (value5 === 1) {
          let result2 = value.get(value4);
          text2 += `"${value3}": "${value4}"${result2 ? ` (= ${result2})` : ``}\n`;
        } else
          value5 > 1 &&
            (text3.length !== 0 && (text3 += `, `),
            (text3 += `"${value3}" (${value5})`),
            value2.set(value3, 0));
      }
      text += `
## Created nodes by name
`;
      text2.length !== 0 &&
        (text += `Ids are strings - quote them when used in code. Entries marked \`(= variable)\` are also held by that global variable, usable directly in later calls:\n\`\`\`\n${text2}\`\`\`\n`);
      text3.length !== 0 &&
        (text += `Names used by more than one node, not listed: ${text3}. Find them with a \`Get\` visitor.\n`);
    }
    if (
      (arg1.printed.length !== 0 &&
        (text += `\n## Print output\n${arg1.printed.join(`  
`)}\n`),
      arg1.screenshots.length !== 0)
    ) {
      text += `\nScreenshots taken of nodes: ${arg1.screenshots.map((item) => item.nodeId).join(`, `)}\n`;
      for (let value of arg1.screenshots)
        value.problems && (text += `\nIssues with ${value.nodeId}:\n${value.problems}\n`);
    }
    let result = arg1.validator.result(arg2);
    result && (text += `\n${result}\n`);
    return text;
  }
  handleInsert(arg1, arg2, arg3) {
    if (typeof arg2 != `string`)
      throw new hO(`invalid-argument`, `First argument of Insert operation must be a string!`);
    if (typeof arg3 != `object` || !arg3)
      throw new hO(
        `invalid-argument`,
        `Second argument of Insert operation must be an object with node properties!`,
      );
    let type = arg3.type;
    if (typeof type != `string`)
      throw new hO(
        `invalid-argument`,
        "Second argument of Insert operation must have a string `type` property!",
      );
    let handleAction = (arg12) => {
      arg1.validator.reportInvalidProperty(arg12);
      this.sceneManager.telemetry(`invalid-node-property`, {
        name: arg12,
      });
    };
    _O(arg3, arg1.replacedIDs);
    let result = z9(type, arg3, false, this.schemaValidationCallback, handleAction);
    if (arg1.failed) return pO;
    let result2 = this.resolveParent(arg1, arg2, `insert into`);
    if (result.type === `ref` && result.variant !== void 0) {
      let nodeByPath = this.sceneManager.scenegraph.getNodeByPath(result.ref);
      if (!nodeByPath || !O2(nodeByPath))
        throw new hO(
          `invalid-argument`,
          `'${result.ref}' is not a variants node, so a ref to it can't have a variant!`,
        );
      if (!J2(nodeByPath, U9(nodeByPath, result.variant)))
        throw new hO(`invalid-argument`, `'${result.ref}' has no components to show!`);
    }
    let result3 = this.sceneManager.fileManager.insertNodes(
        arg1.block,
        result2,
        void 0,
        [result],
        this.schemaValidationCallback,
        handleAction,
        this.throwInvalidRef,
        yO,
      ),
      value = result3[0];
    if ((Eft(value), !value.isPage)) {
      let value2 = new Set();
      this.sceneManager.collectAnimatedParents(value, value2);
      this.sceneManager.animateLayoutChange(value2, new Set([value]), () => {
        this.sceneManager.skiaRenderer.addFlash({
          nodes: [value],
          cursorAction: EC.Create,
          agentId: arg1.agentId,
          strokeWidth: 1,
        });
      });
      this.sceneManager.config.data.animationsAndEffectsEnabled &&
        !value.parent.isPage &&
        this.sceneManager.animateVisualOffset(value, 0, 50, 0);
    }
    arg1.validator.validateInputProperties(result3[0], result, true);
    let name = value.properties.resolved.name;
    name && arg1.nodeNamesToIds.push([name, value.id]);
    return value.id;
  }
  handleCopy(arg1, arg2, arg3, arg4) {
    if (typeof arg2 != `string`)
      throw new hO(`invalid-argument`, `First argument of Copy operation must be a string!`);
    if (typeof arg3 != `string`)
      throw new hO(`invalid-argument`, `Second argument of Copy operation must be a string!`);
    if (arg4 != null && typeof arg4 != `object`)
      throw new hO(
        `invalid-argument`,
        `Third argument of Copy operation must be an object with node properties to update!`,
      );
    let value = arg4;
    if ((value && cAt(value, arg1.replacedIDs), arg1.failed)) return pO;
    let result = this.resolveParent(arg1, arg3, `copy into`),
      result2 = vO(arg2, arg1.document);
    if (!result2) throw new hO(`missing-node`, `Can't find node '${arg2}'!`);
    let result3 = this.sceneManager.fileManager.copyNode(
      arg1.block,
      result2,
      result,
      void 0,
      value ?? {},
      this.schemaValidationCallback,
      (arg12) => {
        arg1.validator.reportInvalidProperty(arg12);
        this.sceneManager.telemetry(`invalid-node-property`, {
          name: arg12,
        });
      },
      this.throwInvalidRef,
      yO,
    );
    this.sceneManager.skiaRenderer.addFlash({
      nodes: [result3],
      cursorAction: EC.Create,
      agentId: arg1.agentId,
    });
    value && arg1.validator.validateInputProperties(result3, value, true);
    let name = result3.properties.resolved.name;
    name && arg1.nodeNamesToIds.push([name, result3.id]);
    return result3.id;
  }
  handleReplace(arg1, arg2, arg3) {
    if (typeof arg2 != `string`)
      throw new hO(`invalid-argument`, `First argument of Replace operation must be a string!`);
    if (typeof arg3 != `object` || !arg3)
      throw new hO(
        `invalid-argument`,
        `Second argument of Replace operation must be an object with node properties!`,
      );
    let handleAction = (arg12) => {
        arg1.validator.reportInvalidProperty(arg12);
        this.sceneManager.telemetry(`invalid-node-property`, {
          name: arg12,
        });
      },
      result = vO(arg2, arg1.document),
      value = new Set();
    if (result) {
      let handleAction2 = (arg12) => {
        arg12.isUnique && value.add(arg12.id);
        arg12.children.forEach(handleAction2);
      };
      handleAction2(result);
      let value2 = arg3,
        value3 = false;
      qb(value2, (arg12) => {
        ((arg12 !== value2 && arg12.id === result.id) ||
          (arg12.type === `ref` && arg12.ref === result.id)) &&
          (value3 = true);
      });
      result.isUnique &&
        !value3 &&
        (value2.id && value2.id !== result.id && arg1.replacedIDs.set(value2.id, result.id),
        (value2.id = result.id));
    }
    _O(arg3, arg1.replacedIDs, value);
    let result2 = mft(arg3, this.schemaValidationCallback, handleAction);
    if (arg1.failed) return pO;
    if (result) {
      let document2 = result.page?.document;
      if (document2?.id)
        throw new hO(
          `imported-node`,
          `Cannot replace ${arg2}, because it's an imported node from ${Bi(document2.uri, arg1.document.uri)}`,
        );
    } else throw new hO(`missing-node`, `No such node to replace with path '${arg2}'!`);
    if (result2.type === `ref`) {
      let nodeByPath = this.sceneManager.scenegraph.getNodeByPath(result2.ref),
        value2 = nodeByPath && (j2(nodeByPath) ?? nodeByPath);
      if (value2 && (value2 === result || value2.isDescendandOf(result)))
        throw new hO(
          `invalid-argument`,
          `Can't replace '${arg2}' with an instance of '${value2.path}', because the replace removes '${value2.path}'!`,
        );
    }
    let result3 = this.sceneManager.fileManager.replaceNode(
      arg1.block,
      result,
      result2,
      handleAction,
      this.throwInvalidRef,
      yO,
      this.schemaValidationCallback,
    );
    this.sceneManager.skiaRenderer.addFlash({
      nodes: [result3],
      cursorAction: EC.Update,
      agentId: arg1.agentId,
    });
    Eft(result3);
    arg1.validator.validateInputProperties(result, result2, true);
    let name = result3.properties.resolved.name;
    name && arg1.nodeNamesToIds.push([name, result3.id]);
    return result3.id;
  }
  handleMove(arg1, arg2, arg3, arg4) {
    if (typeof arg2 != `string`)
      throw new hO(`invalid-argument`, `First argument of Move operation must be a string!`);
    if (arg3 != null && typeof arg3 != `string`)
      throw new hO(
        `invalid-argument`,
        `Second argument of Move operation must be a string if provided!`,
      );
    if (arg4 != null && typeof arg4 != `number`)
      throw new hO(`invalid-argument`, `Third argument of Move operation must be a number if provided!`);
    if (arg1.failed) return;
    let value = typeof arg3 == `string` ? this.resolveParent(arg1, arg3, `move into`) : void 0,
      result = pAt(arg4),
      result2 = vO(arg2, arg1.document);
    if (result2) {
      let document2 = result2.page?.document;
      if (document2?.id)
        throw new hO(
          `imported-node`,
          `Cannot move ${arg2}, because it's an imported node from ${Bi(document2.uri, arg1.document.uri)}`,
        );
    } else throw new hO(`missing-node`, `No such node to move with id '${arg2}'!`);
    let parent = result2.parent;
    this.sceneManager.fileManager.moveNodes(arg1.block, [
      {
        node: result2,
        parent: value,
        index: result,
      },
    ]);
    parent && arg1.validator.queueLayoutValidation(parent);
    arg1.validator.queueLayoutValidation(result2);
  }
  handleDelete(arg1, arg2) {
    if (typeof arg2 != `string`)
      throw new hO(`invalid-argument`, `First argument of Delete operation must be a string!`);
    if (arg1.failed) return;
    let result = vO(arg2, arg1.document);
    if (result) {
      let document2 = result.page?.document;
      if (document2?.id)
        throw new hO(
          `imported-node`,
          `Cannot delete ${arg2}, because it's an imported node from ${Bi(document2.uri, arg1.document.uri)}`,
        );
      if (!result.isUnique) {
        let uniqueAncestor = result.uniqueAncestor;
        throw new hO(
          `instance-descendant`,
          `Cannot delete descendants of instances! ('${arg2}' is under '${uniqueAncestor?.path}', an instance of '${uniqueAncestor?.prototype?.node?.path}')`,
        );
      }
      result.parent && arg1.validator.queueLayoutValidation(result.parent);
      let result2 = lAt(result);
      result2.count > 0 &&
        arg1.validator.reportWarning(
          `Deleting '${arg2}' turned ${result2.count} instances of ${result2.components.join(`, `)} elsewhere into plain copies. That's expected when the user asked to delete the components. Otherwise move them before deleting their page or frame, so the instances stay linked.`,
        );
      result.isPage &&
        result.parent != null &&
        result.parent.children.length === 1 &&
        this.sceneManager.scenegraph.createAndInsertNode(
          arg1.block,
          void 0,
          `page`,
          lb(`page`, {
            name: I9(1),
          }),
          result.parent,
        );
      this.sceneManager.scenegraph.components.deleteRestoringClone(arg1.block, result);
    } else arg1.validator.reportWarning(`Delete skipped: node '${arg2}' does not exist.`);
  }
  handleUpdate(arg1, arg2, arg3) {
    if (typeof arg2 != `string`)
      throw new hO(`invalid-argument`, `First argument of Update operation must be a string!`);
    if (typeof arg3 != `object` || !arg3)
      throw new hO(
        `invalid-argument`,
        `Second argument of Update operation must be an object with node properties to update!`,
      );
    let value = arg3;
    if (`type` in value || `ref` in value)
      throw new hO(
        `invalid-argument`,
        `Update can't change a node's 'type' or 'ref'. Use Replace to swap the node.`,
      );
    if ((cAt(value, arg1.replacedIDs), arg1.failed)) return;
    let result = vO(arg2, arg1.document);
    if (result) {
      let document2 = result.page?.document;
      if (document2?.id)
        throw new hO(
          `imported-node`,
          `Cannot make changes to ${arg2}, because it's an imported node from ${Bi(document2.uri, arg1.document.uri)}`,
        );
    } else throw new hO(`missing-node`, `Node '${arg2}' not found!`);
    let result2 = this.sceneManager.fileManager.updateNodeProperties(
      arg1.block,
      result,
      value,
      this.schemaValidationCallback,
      (arg12) => {
        arg1.validator.reportInvalidProperty(arg12);
        this.sceneManager.telemetry(`invalid-node-property`, {
          name: arg12,
        });
      },
      this.throwInvalidRef,
      yO,
    );
    this.sceneManager.skiaRenderer.addFlash({
      nodes: [result2],
      cursorAction: EC.Update,
      agentId: arg1.agentId,
    });
    arg1.validator.validateInputProperties(result2, value, false);
  }
  resolveParent(arg1, arg2, arg3) {
    let document2 = arg1.document;
    if (fO.includes(arg2)) return document2.rootNode;
    let result = vO(arg2, document2);
    if (result == null) throw new hO(`missing-node`, `Can't find parent node '${arg2}'!`);
    let document3 = result.page?.document;
    if (document3?.id)
      throw new hO(
        `imported-node`,
        `Cannot ${arg3} ${arg2}, because it's an imported node from ${Bi(document3.uri, document2.uri)}`,
      );
    return result;
  }
  handlePrint(arg1, arg2) {
    arg1.failed || arg1.printed.push(String(arg2));
  }
  handleSetVariables(arg1, arg2, arg3) {
    if (typeof arg2 != `object` || !arg2)
      throw new hO(
        `invalid-argument`,
        `First argument of SetVariables operation must be an object mapping variable names to their definitions!`,
      );
    if (arg3 != null && typeof arg3 != `boolean`)
      throw new hO(
        `invalid-argument`,
        `Second argument of SetVariables operation must be a boolean if provided!`,
      );
    arg1.failed || Dkt(this.sceneManager, arg1.block, arg2, arg3 === true);
  }
  async handleGenerateImage(arg1, arg2, arg3, arg4) {
    if (arg1.shouldAgentMakeImages)
      throw new hO(
        `unsupported-operation`,
        `Generate isn't available here. Don't call Generate again. Create or edit the image files next to the .pen file with your own tools and apply them as image fills with a relative url, or use placeholders.`,
      );
    let value;
    switch (arg2) {
      case `remove-background`:
      case `replace-background`:
        value = {
          type: arg2,
          imageUrl: arg3,
          prompt: arg4,
        };
        break;
      case `vectorize-image`:
        value = {
          type: arg2,
          nodeId: arg3,
          imageUrl: arg4,
        };
        break;
      case `icons`:
        value = {
          type: arg2,
          icons: arg3,
          style: arg4,
        };
        break;
      default:
        value = {
          type: arg2,
          nodeId: arg3,
          prompt: arg4,
        };
    }
    let result = Hkt.safeParse(value);
    if (!result.success)
      throw new hO(`invalid-argument`, result.error.issues.map((item) => item.message).join(` `));
    let data = result.data;
    if (arg1.failed) return;
    if (data.type === `icons`) {
      await this.generateIconSet(arg1, data.icons, data.style);
      return;
    }
    let generations = this.sceneManager.generations;
    if (!(`nodeId` in data)) {
      let value3;
      switch (data.type) {
        case `remove-background`:
          value3 = {
            operation: q4.RemoveBackground,
            source: data.imageUrl,
          };
          break;
        case `replace-background`:
          value3 = {
            operation: q4.ReplaceBackground,
            prompt: data.prompt,
            source: data.imageUrl,
          };
          break;
        default:
          throw new hO(`unsupported-operation`, `Operation ${data} is not supported`);
      }
      return (await this.canGenerateImage(arg1))
        ? ((arg1.didGenerateImages = true), generations.startImage(value3))
        : Y4(value3);
    }
    let result2 = this.resolveGenerateTarget(arg1, data.nodeId),
      value2;
    switch (data.type) {
      case `stock`:
        this.applyStockImage(arg1, result2, data.prompt);
        return;
      case `ai`:
        value2 = {
          operation: q4.GenerateImage,
          prompt: data.prompt,
          source: this.currentImageSource(result2),
        };
        break;
      case `svg`:
        value2 = {
          operation: q4.GenerateSvg,
          prompt: data.prompt,
        };
        break;
      case `vectorize-image`:
        value2 = {
          operation: q4.VectorizeImage,
          source: data.imageUrl,
        };
        break;
      default:
        throw new hO(`unsupported-operation`, `Operation ${data} is not supported`);
    }
    if (MBe(value2.operation) === jBe.Children && result2.type !== `frame`)
      throw new hO(
        `invalid-argument`,
        `Cannot generate svg image in parent that's not a frame. Parent node: '${b5(result2.id)}'.`,
      );
    if (!(await this.canGenerateImage(arg1)))
      (arg1.deferredNodeIds.push(result2.id),
        Ub(arg1.block, [result2], value2),
        result2.properties.placeholder &&
          arg1.block.update(result2, {
            placeholder: false,
          }));
    else
      switch (value2.operation) {
        case q4.GenerateImage:
          (arg1.block.update(result2, {
            fills: [
              {
                enabled: true,
                type: T6.Image,
                url: generations.startImage(value2),
                mode: E6.Cover,
                opacityPercent: 100,
              },
            ],
          }),
            (arg1.didGenerateImages = true));
          break;
        case q4.GenerateSvg:
          (generations.startChildren(value2, [result2], D5.KeepFrames, arg1.agentId),
            (arg1.didGenerateSvgs = true));
          break;
        case q4.VectorizeImage:
          (generations.startChildren(value2, [result2], D5.DeleteFrames), (arg1.didGenerateSvgs = true));
          break;
        default:
          throw new hO(`unsupported-operation`, `Operation ${value2} is not supported`);
      }
  }
  async generateIconSet(arg1, arg2, arg3) {
    let value = new Set(),
      result = arg2.map((item) => {
        let result2 = this.resolveGenerateTarget(arg1, item.nodeId);
        if (result2.type !== `frame`)
          throw new hO(
            `invalid-argument`,
            `Cannot generate an icon in a node that's not a frame. Node: '${b5(result2.id)}'.`,
          );
        if (value.has(result2))
          throw new hO(
            `invalid-argument`,
            `Every icon in Generate("icons") needs its own frame, but '${b5(result2.id)}' is listed twice.`,
          );
        value.add(result2);
        return {
          subject: item.subject,
          frames: [result2],
        };
      });
    if (await this.canGenerateImage(arg1))
      (this.sceneManager.svgGeneratorManager.generateIcons(result, arg3, arg1.agentId),
        (arg1.didGenerateSvgs = true));
    else
      for (let value2 of result) {
        let [value3] = value2.frames;
        arg1.deferredNodeIds.push(value3.id);
        Ub(arg1.block, value2.frames, {
          operation: q4.GenerateIcon,
          prompt: value2.subject,
          style: arg3,
        });
        value3.properties.placeholder &&
          arg1.block.update(value3, {
            placeholder: false,
          });
      }
  }
  currentImageSource(arg1) {
    let value = arg1.properties.resolved.fills?.findLast((arg12) => arg12.type === T6.Image);
    if (value?.type === T6.Image) return value.url === `` ? void 0 : value.url;
  }
  resolveGenerateTarget(arg1, arg2) {
    let result = vO(arg2, arg1.document);
    if (result == null) throw new hO(`missing-node`, `Node '${arg2}' not found for Generate operation!`);
    if (!result.supportsImageFill())
      throw new hO(`unsupported-operation`, `Node '${arg2}' does not support image fills!`);
    let document2 = result.page?.document;
    if (document2?.id)
      throw new hO(
        `imported-node`,
        `Cannot add an image to ${arg2}, because it's an imported node from ${Bi(document2.uri, arg1.document.uri)}`,
      );
    return result;
  }
  async canGenerateImage(arg1) {
    if (arg1.usageLimit) return false;
    arg1.imageQuota ??= await this.sceneManager.checkImageGenerationQuota();
    let imageQuota = arg1.imageQuota;
    if (imageQuota && !imageQuota.allowed) return ((arg1.usageLimit = imageQuota), false);
    if (imageQuota?.remaining !== void 0) {
      if (imageQuota.remaining <= 0)
        return (
          (arg1.usageLimit = {
            ...imageQuota,
            allowed: false,
          }),
          this.sceneManager.telemetry(`billing-limit-reached`, {
            featureKey: co,
            organizationId: imageQuota.organizationId,
            limit: imageQuota.limit,
            source: `image-generation-preflight`,
          }),
          this.sceneManager.eventEmitter.emit(`imageGenerationLimitReached`, arg1.usageLimit),
          false
        );
      imageQuota.remaining--;
    }
    return true;
  }
  async applyStockImage(arg1, arg2, arg3) {
    try {
      let stockImage = this.sceneManager.imageGeneratorManager.getStockImage(arg2, arg3);
      arg1.block.update(arg2, {
        fills: [
          {
            enabled: true,
            type: T6.Image,
            url: stockImage,
            mode: E6.Cover,
            opacityPercent: 100,
          },
        ],
      });
    } catch (error) {
      executeLogger.error(`[batch-design][${arg1.id}] failed to fetch stock image:`, error);
    }
    arg1.didGenerateImages = true;
  }
  resolveAssetURI(arg1, arg2) {
    if (typeof arg1 != `string` || arg1.length === 0)
      throw new hO(`invalid-argument`, `First argument of ${arg2} must be a non-empty path string!`);
    let result = arg1.split(`/`),
      value = result[result.length - 1],
      value2 = value.includes(`.`) ? value.slice(value.lastIndexOf(`.`) + 1).toLowerCase() : ``;
    if (
      arg1.startsWith(`/`) ||
      arg1.includes(`\\`) ||
      Fi.from(arg1)?.scheme !== void 0 ||
      result.some((item) => item === `` || item.startsWith(`.`))
    )
      throw new hO(
        `invalid-argument`,
        `${arg2} takes a path relative to the document, like "shaders/glow.glsl", without "..", hidden files or folders, a leading "/" or a scheme.`,
      );
    if (!Pkt.includes(value2))
      throw new hO(
        `invalid-argument`,
        `${arg2} only works on ${Pkt.map((item) => `.${item}`).join(`, `)} files.`,
      );
    let uri = this.sceneManager.documentManager.document.uri;
    if (uri == null || uri.isRelative)
      throw new hO(`unsupported-operation`, `${arg2} needs a document that is saved somewhere.`);
    return Hi(arg1).withBase(uri);
  }
  async handleReadAsset(arg1) {
    let value =
        typeof arg1 == `string` && Sa(arg1) !== void 0
          ? arg1
          : this.resolveAssetURI(arg1, `ReadAsset`).toString(),
      value2;
    try {
      value2 = await this.sceneManager.resourceLoader.readFile(value, fb.Script);
    } catch (error) {
      throw new hO(
        `asset-file`,
        `Cannot read "${arg1}": ${error instanceof Error ? error.message : String(error)}`,
      );
    }
    if (value2.byteLength > mO) throw new hO(`asset-file`, `"${arg1}" is larger than ${mO} bytes.`);
    return new TextDecoder().decode(value2);
  }
  async handleWriteAsset(arg1, arg2, arg3, value = `WriteAsset`) {
    let result = this.resolveAssetURI(arg2, value);
    if (typeof arg3 != `string`)
      throw new hO(`invalid-argument`, `Second argument of WriteAsset must be the file's text!`);
    if (this.sceneManager.scenegraph.isReadonly)
      throw new hO(`unsupported-operation`, `${value} cannot change a read-only document.`);
    let result2 = new TextEncoder().encode(arg3);
    if (result2.byteLength > mO)
      throw new hO(`invalid-argument`, `${value} content is larger than ${mO} bytes.`);
    await this.sceneManager.ipc.request(`write-file`, {
      uri: result.toString(),
      data: result2.buffer.slice(result2.byteOffset, result2.byteOffset + result2.byteLength),
    });
    this.sceneManager.resourceLoader.handleFileChanged(result.toString());
    arg1.printed.push(`Wrote ${arg2}`);
  }
  async handleEditAsset(arg1, arg2, arg3) {
    if ((this.resolveAssetURI(arg2, `EditAsset`), !Array.isArray(arg3) || arg3.length === 0))
      throw new hO(
        `invalid-argument`,
        "Second argument of EditAsset must be a non-empty array of `{ find, replace }` edits!",
      );
    for (let [value, value2] of arg3.entries())
      if (
        typeof value2 != `object` ||
        !value2 ||
        typeof value2.find != `string` ||
        value2.find.length === 0 ||
        typeof value2.replace != `string`
      )
        throw new hO(
          `invalid-argument`,
          `edits[${value}] must be an object with a non-empty \`find\` string and a \`replace\` string!`,
        );
    let { text } = Kkt(await this.handleReadAsset(arg2), arg3, Gkt);
    await this.handleWriteAsset(arg1, arg2, text, `EditAsset`);
  }
  async handleTakeScreenshot(arg1, arg2, arg3) {
    let value = typeof arg2 == `string` ? [arg2] : arg2;
    if (!Array.isArray(value) || value.length === 0 || value.some((item) => typeof item != `string`))
      throw new hO(
        `invalid-argument`,
        `First argument of TakeScreenshot operation must be a non-empty array of node id strings!`,
      );
    if (arg1.failed) return;
    if (arg3 !== void 0 && arg3 !== `detail`)
      throw new hO(
        `invalid-argument`,
        `The optional second argument of TakeScreenshot must be "detail".`,
      );
    let result = value.map((item) => {
      let result2 = vO(item, arg1.document);
      if (!result2) throw new hO(`missing-node`, `Failed to find a node with id ${item}`);
      return result2;
    });
    this.sceneManager.telemetry(`take-screenshot`);
    for (let value2 of result) {
      if (Aw(value2).length === 0) {
        arg1.validator.reportWarning(`Page '${value2.id}' is empty, so it has no screenshot.`);
        continue;
      }
      let value3 = await kkt(this.sceneManager, value2, arg1.agentId, arg3 === `detail` ? 1440 : 400);
      arg1.screenshots.push({
        nodeId: value2.id,
        ...value3,
      });
    }
  }
  async handleExport(arg1, arg2, arg3, arg4, arg5) {
    if (!Array.isArray(arg2) || arg2.length === 0 || arg2.some((item) => typeof item != `string`))
      throw new hO(
        `invalid-argument`,
        `First argument of Export operation must be a non-empty array of node id strings!`,
      );
    if (typeof arg3 != `string` || !Skt.includes(arg3))
      throw new hO(
        `invalid-argument`,
        `Second argument of Export operation must be one of ${Skt.join(`, `)}!`,
      );
    let value = arg3;
    if (typeof arg4 != `string` || arg4.length === 0)
      throw new hO(
        `invalid-argument`,
        `Third argument of Export operation must be a non-empty output path string!`,
      );
    if (arg5 != null && typeof arg5 != `object`)
      throw new hO(
        `invalid-argument`,
        `Fourth argument of Export operation must be an options object if provided!`,
      );
    let value2 = arg5 ?? {},
      scale = value2.scale;
    if (scale != null && (typeof scale != `number` || scale <= 0))
      throw new hO(
        `invalid-argument`,
        "`scale` option of Export must be a positive number if provided!",
      );
    let quality = value2.quality;
    if (quality != null && typeof quality != `number`)
      throw new hO(`invalid-argument`, "`quality` option of Export must be a number if provided!");
    for (let value3 of [`includeHtmlScaffold`, `includeLayerNames`, `includeLayerIds`])
      if (value2[value3] != null && typeof value2[value3] != `boolean`)
        throw new hO(
          `invalid-argument`,
          `\`${value3}\` option of Export must be a boolean if provided!`,
        );
    if (arg1.failed) return;
    this.sceneManager.scenegraph.updateLayout();
    let items = [];
    for (let value3 of arg2) {
      let result = vO(value3, arg1.document);
      if (!result) throw new hO(`missing-node`, `Failed to find a node with id ${value3}`);
      Aw(result).length === 0
        ? arg1.validator.reportWarning(`Page '${result.id}' is empty, so it was not exported.`)
        : items.push(result.id);
    }
    if (items.length === 0) return;
    this.sceneManager.telemetry(`export`, {
      format: value,
    });
    let { files, warnings } = await wkt({
      sceneManager: this.sceneManager,
      nodeIds: items,
      format: value,
      outputPath: arg4,
      scale,
      quality,
      includeHtmlScaffold: value2.includeHtmlScaffold,
      includeLayerNames: value2.includeLayerNames,
      includeLayerIds: value2.includeLayerIds,
    });
    for (let value3 of warnings)
      arg1.validator.reportWarning(value3.url ? `${value3.message} (${value3.url})` : value3.message);
    for (let value3 of files) await this.saveExportedFile(arg1, value3.path, value3.data);
  }
  async saveExportedFile(arg1, arg2, arg3) {
    let value =
        arg3.byteLength === arg3.buffer.byteLength
          ? arg3.buffer
          : arg3.buffer.slice(arg3.byteOffset, arg3.byteOffset + arg3.byteLength),
      value2 = await this.sceneManager.ipc.request(`get-file-uri-for-path`, arg2);
    await this.sceneManager.ipc.request(`write-file`, {
      uri: value2,
      data: value,
    });
    arg1.printed.push(`Exported ${Vi(value2)}`);
  }
  handleFindEmptySpace(arg1, arg2, arg3) {
    if (typeof arg2 != `string`)
      throw new hO(
        `invalid-argument`,
        `First argument of FindEmptySpace must be the id of a page to search, or of a node to place next to: FindEmptySpace(pageId, {width, height})!`,
      );
    if (typeof arg3 != `object` || !arg3)
      throw new hO(
        `invalid-argument`,
        `Second argument of FindEmptySpace must be an object with width and height properties!`,
      );
    let value = arg3,
      width = value.width;
    if (typeof width != `number`)
      throw new hO(`invalid-argument`, "`width` property of FindEmptySpace must be a number!");
    let height = value.height;
    if (typeof height != `number`)
      throw new hO(`invalid-argument`, "`height` property of FindEmptySpace must be a number!");
    let padding = value.padding;
    if (padding != null && typeof padding != `number`)
      throw new hO(
        `invalid-argument`,
        "`padding` property of FindEmptySpace must be a number if provided!",
      );
    let direction = value.direction;
    if (
      direction != null &&
      direction !== `top` &&
      direction !== `right` &&
      direction !== `bottom` &&
      direction !== `left`
    )
      throw new hO(
        `invalid-argument`,
        "`direction` property of FindEmptySpace must be one of 'top', 'right', 'bottom', or 'left' if provided!",
      );
    let result = vO(arg2, arg1.document);
    if (result == null) throw new hO(`missing-node`, `Failed to find a node with id ${arg2}`);
    let result2 = this.sceneManager.scenegraph.findEmptySpaceOnCanvas(
      result,
      width,
      height,
      padding ?? 0,
      direction ?? `right`,
    );
    return {
      x: result2.x,
      y: result2.y,
      parentId: result2.parent.id,
    };
  }
  handleGet(arg1, arg2, arg3) {
    if (arg2 != null && typeof arg2 != `string`)
      throw new hO(`invalid-argument`, `First argument of Get must be a node id string if provided!`);
    if (arg3 != null && typeof arg3 != `object`)
      throw new hO(`invalid-argument`, `Second argument of Get must be an options object if provided!`);
    let value = arg3 ?? {},
      depth = value.depth;
    if (depth != null && (typeof depth != `number` || depth < 0))
      throw new hO(
        `invalid-argument`,
        "`depth` option of Get must be a non-negative number if provided!",
      );
    for (let value3 of [`resolveVariables`, `resolveInstances`, `includePathGeometry`])
      if (value[value3] != null && typeof value[value3] != `boolean`)
        throw new hO(`invalid-argument`, `\`${value3}\` option of Get must be a boolean if provided!`);
    this.sceneManager.scenegraph.updateLayout();
    let value2;
    if (arg2 == null || fO.includes(arg2)) {
      value2 = [];
      for (let value3 of this.sceneManager.documentManager.documents.values())
        for (let value4 of value3.pages) value2.push(value4);
    } else {
      let value3 = vO(arg2, arg1.document) ?? this.sceneManager.scenegraph.getNodeByPath(arg2);
      if (!value3) throw new hO(`missing-node`, `Can't find node '${arg2}'!`);
      value2 = [value3];
    }
    let items = [],
      items2 = [],
      items3 = [],
      result = value2.map((item) => {
        items2.push(item.page?.id ?? ``);
        item.page?.document?.id ?? items3.push(item);
        let result2 = Xb(item, {
          baseURI: arg1.document.uri,
          maxDepth: depth,
          includePathGeometry: value.includePathGeometry === true,
          resolveVariables: value.resolveVariables === true,
          resolveInstances: value.resolveInstances === true,
        });
        items.push(Qkt(item, result2));
        return result2;
      });
    this.sceneManager.skiaRenderer.addFlash({
      nodes: items3,
      cursorAction: EC.Read,
      agentId: arg1.agentId,
      longHold: true,
    });
    return {
      nodes: result,
      layout: items,
      pages: items2,
    };
  }
};
function Qkt(arg1, arg2) {
  let children = arg2.children;
  return {
    layout: Ekt(arg1),
    children: Array.isArray(children)
      ? arg1.children.map((item, index) => Qkt(item, children[index]))
      : void 0,
  };
}

function $kt(arg1, arg2) {
  let result = eAt(arg2);
  if (!result || result.column === void 0) return;
  let { line, column } = result,
    result2 = tAt(arg1, line);
  if (result2 === void 0) return;
  let value = result2 + column;
  return arg1.substring(nAt(arg1, value), rAt(arg1, value)).trim();
}

function eAt(arg1) {
  for (let value of arg1.split(`
`)) {
    let result = value.match(/batch_design\.js:(\d+)(?::(\d+))?/);
    if (result)
      return {
        line: parseInt(result[1], 10) - 1,
        column: result[2] ? parseInt(result[2], 10) - 1 : void 0,
      };
  }
}

function tAt(arg1, arg2) {
  let number = 0,
    number2 = 0;
  for (; number2 < arg2; ) {
    let result = arg1.indexOf(
      `
`,
      number,
    );
    if (result === -1) return;
    number = result + 1;
    number2++;
  }
  return number;
}

function nAt(arg1, arg2) {
  let value = arg2 - 1;
  for (; value >= 0; ) {
    let value2 = arg1[value];
    if (
      value2 === `;` ||
      value2 ===
        `
` ||
      value2 === `{` ||
      value2 === `}`
    )
      break;
    value--;
  }
  return value + 1;
}

function rAt(arg1, arg2) {
  let number = 0,
    value,
    value2 = false,
    value3 = arg2;
  for (; value3 < arg1.length; value3++) {
    let value4 = arg1[value3];
    if (value)
      value2
        ? (value2 = false)
        : value4 === `\\`
          ? (value2 = true)
          : value4 === value && (value = void 0);
    else if (value4 === `"` || value4 === `'` || value4 === "`") value = value4;
    else if (value4 === `(`) number++;
    else if (value4 === `)` && (number--, number === 0)) break;
  }
  return value3 + 1;
}

function iAt(arg1) {
  let { context } = arg1,
    result = context.evalCode(`__batchDesignExportGlobals()`, `batch_design_export.js`);
  try {
    return result.error
      ? (executeLogger.error(`Failed to export globals: ${context.dump(result.error)}`), {})
      : context.dump(result.value);
  } finally {
    result.dispose();
  }
}

function aAt(arg1) {
  let result = Object.fromEntries(arg1.entries().filter(([value, value2]) => sAt(value)));
  return `
(function() {
  const ROOT_ALIASES = ${JSON.stringify(fO)};

  function visitNodes(value, layoutTree, fn, parentCtx, index, out, page) {
    if (Array.isArray(value)) {
      for (let i = 0; i < value.length; i++) {
        visitNodes(value[i], layoutTree[i], fn, parentCtx, i, out, page);
      }
      return;
    }
    let descend = Array.isArray(value.children);
    const ctx = {
      node: value,
      page,
      parentCtx,
      depth: parentCtx === undefined ? 0 : parentCtx.depth + 1,
      index,
      bounds: layoutTree.layout.bounds,
      problems: layoutTree.layout.problems,
      skipChildren() { descend = false; },
    };
    const collected = fn(value, ctx);
    if (collected !== undefined) {
      out.push(collected);
    }
    if (descend) {
      visitNodes(value.children, layoutTree.children, fn, ctx, 0, out, page);
    }
  }

  globalThis.Insert = function (parent, data) { return __batchDesignI(new Error().stack, parent, data); };
  globalThis.Copy = function (source, parent, updates) { return __batchDesignC(new Error().stack, source, parent, updates); };
  globalThis.Replace = function (target, data) { return __batchDesignR(new Error().stack, target, data); };
  globalThis.Move = function (path, parent, index) { return __batchDesignM(new Error().stack, path, parent, index); };
  globalThis.Delete = function (path) { return __batchDesignD(new Error().stack, path); };
  globalThis.Update = function (path, updates) { return __batchDesignU(new Error().stack, path, updates); };
  globalThis.SetVariables = function (variables, replace) { return __batchDesignV(new Error().stack, variables, replace); };
  globalThis.Pages = function () { return JSON.parse(__batchDesignPages()); };
  globalThis.Selection = function () { return JSON.parse(__batchDesignSelection()); };
  globalThis.SuggestControl = (id,field,label,min,max) => __batchDesignAdjust(new Error().stack,id,field,label,min,max);
  globalThis.VectorExport = id => JSON.parse(__batchDesignVector(new Error().stack, "export", id));
  globalThis.VectorRestore = (id, version) => JSON.parse(__batchDesignVector(new Error().stack,"restore",id,version));
  globalThis.VectorRead = () => JSON.parse(__batchDesignVector(new Error().stack, "read"));
  globalThis.VectorAdd = (id, type, attrs) => JSON.parse(__batchDesignVector(new Error().stack, "add", id, type, attrs));
  globalThis.VectorUpdate = (id, index, attrs) => JSON.parse(__batchDesignVector(new Error().stack, "update", id, index, attrs));
  globalThis.VectorDelete = (id, index) => JSON.parse(__batchDesignVector(new Error().stack, "delete", id, index));
  globalThis.VectorSelect = (id, indices) => JSON.parse(__batchDesignVector(new Error().stack, "select", id, indices));
  globalThis.VectorAction = (id, action, params) => JSON.parse(__batchDesignVector(new Error().stack, "action", id, action, params));
  globalThis.GetVariables = function () { return JSON.parse(__batchDesignGetVariables(new Error().stack)); };
  globalThis.Get = function (...args) {
    let target, options, fn;
    for (const arg of args) {
      if (typeof arg === "function") {
        fn = arg;
      } else if (typeof arg === "string") {
        target = arg;
      } else if (typeof arg === "object" && arg !== null) {
        options = arg;
      }
    }
    if (fn === undefined && (target === undefined || ROOT_ALIASES.includes(target))) {
      throw new Error("Reading the whole document without a visitor would return everything! Pass a visitor to collect only what you need (e.g. Get(n => n.name)), or target a specific node.");
    }
    const result = JSON.parse(__batchDesignGet(new Error().stack, target, options));
    if (fn === undefined) {
      return result.nodes[0];
    }
    const out = [];
    for (let i = 0; i < result.nodes.length; i++) {
      visitNodes(result.nodes[i], result.layout[i], fn, undefined, i, out, result.pages[i]);
    }
    return out;
  };
  globalThis.Print = function (...values) {
    const text = values.map((v) => typeof v === "string" ? v : (JSON.stringify(v) ?? String(v))).join(" ");
    return __batchDesignP(new Error().stack, text);
  };
  globalThis.Generate = function (...args) { return __batchDesignG(new Error().stack, args[0], args[1], args[2]); };
  globalThis.TakeScreenshot = function (nodeIds, detail) { return __batchDesignT(new Error().stack, nodeIds, detail); };
  globalThis.Export = function (nodeIds, format, outputPath, options) { return __batchDesignX(new Error().stack, nodeIds, format, outputPath, options); };
  globalThis.FindEmptySpace = function (nodeId, input) { return JSON.parse(__batchDesignFindEmptySpace(new Error().stack, nodeId, input)); };
  globalThis.ReadAsset = function (path) { return __batchDesignReadAsset(new Error().stack, path); };
  globalThis.WriteAsset = function (path, content) { return __batchDesignWriteAsset(new Error().stack, path, content); };
  globalThis.EditAsset = function (path, edits) { return __batchDesignEditAsset(new Error().stack, path, edits); };

  const globalsBefore = new Set(Object.getOwnPropertyNames(globalThis));

  globalThis.__batchDesignExportGlobals = () => {
    const result = {};
    for (const name of Object.getOwnPropertyNames(globalThis)) {
      if (globalsBefore.has(name)) {
        continue;
      }
      const value = globalThis[name];
      try {
        JSON.stringify(value); // NOTE(zaza): drop anything that can't survive JSON round-trip.
      } catch {
        continue;
      }
      result[name] = value;
    }
    return result;
  };

  for (const [key, value] of Object.entries(${JSON.stringify(result)})) {
    globalThis[key] = value;
  }
})()
`;
}

function oAt(arg1, arg2) {
  if (typeof arg1 != `object` || !arg1) return String(arg1);
  let value = arg1,
    value2;
  if (
    ((value2 =
      typeof value.name == `string` && typeof value.message == `string`
        ? `${value.name}: ${value.message}`
        : typeof value.message == `string`
          ? value.message
          : String(arg1)),
    typeof value.stack != `string`)
  )
    return value2;
  let result = eAt(value.stack);
  if (!result) return value2;
  let result2 = tAt(arg2, result.line);
  if (result2 === void 0) return value2;
  let result3 = arg2.indexOf(
      `
`,
      result2,
    ),
    result4 = arg2.substring(result2, result3 === -1 ? arg2.length : result3).trim();
  return result4.length > 0 ? `${value2}\n  at: \`${result4}\`` : value2;
}

function sAt(arg1) {
  return /^[$A-Z_a-z][$\w]*$/.test(arg1);
}

function cAt(arg1, arg2) {
  if (arg1.type) _O(arg1, arg2);
  else {
    if (`descendants` in arg1)
      for (let [value, value2] of Object.entries(arg1.descendants ?? {})) cAt(value2, arg2);
    if (`children` in arg1) for (let value of arg1.children) _O(value, arg2);
  }
}

function _O(arg1, arg2, value = new Set()) {
  qb(arg1, (arg12) => {
    if (arg12.id && value.delete(arg12.id)) return;
    let result = SceneGraph.createUniqueID();
    arg12.id && arg2.set(arg12.id, result);
    arg12.id = result;
  });
}

function vO(arg1, arg2) {
  if (fO.includes(arg1))
    throw new hO(
      `invalid-argument`,
      `'${arg1}' is the root of the document. It only works as the parent in Insert, Move, and Copy, and in Get with a visitor. Pages are nodes, so pass a page id. Pages() lists them.`,
    );
  return uAt(arg1, arg2.rootNode);
}

function lAt(arg1) {
  let number = 0,
    items = [],
    items2 = [arg1];
  for (; items2.length > 0; ) {
    let result = items2.pop(),
      number2 = 0;
    for (let value of result.instances) value.isUnique && !value.isDescendandOf(arg1) && number2++;
    number2 > 0 &&
      ((number += number2), items.push(`'${result.properties.resolved.name ?? result.id}'`));
    for (let value of result.children) items2.push(value);
  }
  return {
    count: number,
    components: items,
  };
}

function uAt(arg1, arg2) {
  let value = arg2;
  for (let value2 of arg1.split(`/`)) {
    let value3 = value?.getNodeByPath(value2);
    if (!value3) {
      let result = value.findDescendantsByName(value2);
      if (result.length > 1)
        throw value.type === `root`
          ? new hO(
              `ambiguous-reference`,
              `'${value2}' matches ${result.length} nodes in the document: ${dAt(result)}. Pass one of them by id.`,
            )
          : new hO(`ambiguous-reference`, `Found multiple descendants named '${value2}'`);
      value3 = result[0];
    }
    if (!value3) {
      if (value.type === `root`) {
        let items = [];
        for (let value4 of value.children)
          value4.properties.resolved.name === value2 && items.push(value4.id);
        if (items.length !== 0)
          throw new hO(
            `missing-node`,
            `'${value2}' is the name of a page. Pages are nodes, so pass it by id: ${items.join(`, `)}.`,
          );
      }
      return;
    }
    value = value3;
  }
  return value;
}

function dAt(arg1) {
  let items = [],
    result = Math.min(arg1.length, 10);
  for (let number = 0; number < result; number++) {
    let value = arg1[number],
      page = value.page;
    page == null ? items.push(value.id) : items.push(`${value.id} on page "${page.name}" (${page.id})`);
  }
  arg1.length > result && items.push(`and ${arg1.length - result} more`);
  return items.join(`, `);
}

function yO(arg1, arg2, arg3) {
  let result = fAt(arg3, arg2);
  if (result) return result;
  throw new hO(`invalid-override-path`, `There is no '${arg3}' under '${arg1}'!`);
}

function fAt(arg1, arg2) {
  return uAt(arg1, arg2)?.getPath(arg2);
}

function pAt(arg1) {
  if (!(typeof arg1 != `number` || arg1 < 0)) return arg1;
}

function mAt(arg1, arg2) {
  return arg1.length === 0 || arg1[arg1.length - 1] !== arg2 ? (arg1.push(arg2), true) : false;
}

function hAt({ isSignedIn, shouldAgentMakeImages, fileURI }) {
  return yn({
    documents:
      fileURI == null
        ? []
        : [
            {
              uri: fileURI.toString(),
              name: fa(fileURI.toString()),
            },
          ],
    isSignedIn,
    shouldAgentMakeImages,
  });
}

export { Ykt, Zkt, hAt };
