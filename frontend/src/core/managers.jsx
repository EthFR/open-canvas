import { beginRun } from "../chat/agent-review.js";
import { vectorInstructions } from "../canvas/vector-agent.js";
import {
  A9,
  Aa,
  Aut,
  C9,
  D9,
  Di,
  E9,
  Ewt,
  F9,
  FE,
  Gt,
  Ht,
  Jt,
  Ki,
  Kt,
  Logger,
  Lt,
  M9,
  Mt,
  N9,
  Nut,
  O9,
  P9,
  PE,
  Qe,
  Qt,
  S9,
  Swt,
  T9,
  Tut,
  Twt,
  Ui,
  Wt,
  Za,
  _i,
  _x,
  b9,
  ci,
  d4,
  di,
  en,
  fi,
  gn,
  hi,
  j4,
  j9,
  ja,
  jr,
  k9,
  li,
  mn,
  nn,
  on,
  pn,
  qt,
  ra,
  ro,
  sn,
  udt,
  ui,
  v2,
  v9,
  vi,
  vn,
  w9,
  yi,
} from "../runtime.js";

var managerLogger = new Logger(`pencil-editor:manager`);
var Owt = `Design creativity: Wild. Picture the conventional version of this brief, then sketch three genuinely different organizing ideas in your head. Borrow a physical mechanism, shift the viewer's point of view, or make the content itself the interface. Choose the most surprising idea that makes this specific subject clearer and build that one. Let it determine the silhouette, the reading path or primary interaction, and how the next section or state unfolds. Make the lettering, imagery or effects do a job inside that idea: type might become the playable surface, or a mask might reveal what an action changes. Read goodies.md before building and use its shaders and scripts as part of the idea: a script that draws the subject's own pattern, a shader that gives the focal object its material, light or a lens. Several can work together when each has a role. Shaders and scripts supply pattern, material and light. Start standalone artwork with image generation, including illustrated subjects. For a subject that sits on the layout, use its transparent result or remove the background once the image resolves. Build annotations, diagrams, charts and controls with editable shapes and paths. Let the visual carry the idea, and keep the content complete and specific with no filler copy. Judge the first pass as a small grayscale wireframe. If it could be the conventional layout with a new skin, recompose it before finishing. Keep the words legible and the action discoverable. Apply this to new design choices within the requested scope. Follow explicit instructions, supplied branding and established interaction requirements, and leave existing designs alone unless asked to change them.`;
function kwt(arg1, arg2) {
  return arg2 ? (arg1 ? `${arg1}\n\n${Owt}` : Owt) : arg1;
}

var Awt = {
  layout: `Use the design you just completed as the starting point for a new variation. Figure out what the inspiration is — like a great product designer would — that adds depth to the design. Draw on your own knowledge to pull out inspiration, do not browse the web. Research it, dissect it, and use those insights to inform the design. It's up to you how. Design a completely new variation. Critical: use the same style guide as for the first design, do not ask Pencil for a new one.`,
  style: `Use the design you just completed as the starting point for a new variation. Figure out what the inspiration is — like a great product designer would — that adds depth to the design. Draw on your own knowledge to pull out inspiration, do not browse the web. Research it, dissect it, and use those insights to inform the design. It's up to you how. Design a completely new variation. Critical: request a new style guide from Pencil for this variation. Do not use the previous style guide.`,
  creative: `Look at the last design and find a rule it obeys that the user never asked for. Break that rule. Imagine three radically different successors. In one, reverse who or what is in control. In another, borrow a real mechanism from a wildly different field. In the third, take one tiny detail to an absurd extreme. Pick the strangest idea that makes the user's goal more interesting or intuitive. Build just that one.

Push the idea far enough that someone using this version would do something they could never do in the previous one. Let it determine the first thing they see, the main interaction, and the visual form. If the surprise would disappear in a grayscale wireframe, push the concept further. On each pass, take a leap you haven't tried yet. Honor the user's explicit constraints and put the new design alongside the previous result on the canvas.`,
};
var jwt = `This is iteration 1 of a multi-variant exploration. Default to designing a single focused screen. Only design multiple screens if the user explicitly asked for a flow, feature, or multi-screen experience — and even then, keep it as tight as possible. For broad domain prompts (e.g. 'a sports team app', 'a fitness tracker'), design the main/home screen — the anchor a user lands on first, the one that sets the visual and conceptual tone for the whole product. Do not fan out to a full app. Iterations 2+ will explore alternative design directions for whatever scope you produce here.`;
var Mwt = `pencil-agent-mode`;
var Nwt = `pencil-chat-conversations`;
var Pwt = `pencil-chat-conversations-disk-migrated`;
var Fwt = `pencil-agent-effort-by-model`;
function LE(arg1, arg2, arg3) {
  let value = arg1.messages[arg2],
    options = {
      ...value,
      estimate: void 0,
      ...arg3,
    };
  arg1.messages[arg2] = options;
  arg1.history.dirty.add(value.seq);
  (value.status !== `streaming` || options.status !== `streaming`) && (arg1.messageTotals = void 0);
  return options;
}

function RE(arg1, arg2) {
  arg2.seq = arg1.history.nextSeq;
  arg1.history.nextSeq++;
  arg1.messages.push(arg2);
  arg1.history.dirty.add(arg2.seq);
  arg1.messageTotals = void 0;
}

function Iwt(arg1, arg2) {
  arg1.history.dirty.add(arg1.messages[arg2].seq);
  arg1.messages.splice(arg2, 1);
  arg1.messageTotals = void 0;
}

function zE(arg1) {
  return arg1.history.storedCount + arg1.messages.length;
}

function Lwt() {
  return {
    state: FE.Loaded,
    storedCount: 0,
    olderCursor: void 0,
    nextSeq: 0,
    storedUsage: li(),
    usageBaseSeq: 0,
    dirty: new Set(),
  };
}

function Rwt(arg1, arg2) {
  let number = 0,
    value = arg1.messages.length - 1;
  for (; number <= value; ) {
    let value2 = (number + value) >> 1,
      seq = arg1.messages[value2].seq;
    if (seq === arg2) return value2;
    seq < arg2 ? (number = value2 + 1) : (value = value2 - 1);
  }
  return -1;
}

function BE(arg1, arg2, value = {}) {
  let value2 = arg1.messages[arg2];
  return LE(arg1, arg2, {
    ...(value2.thinking && value2.thinkingDurationMs === void 0
      ? {
          thinkingDurationMs: Math.max(0, Date.now() - value2.createdAt),
        }
      : {}),
    ...value,
    status: `final`,
  });
}

function zwt(arg1, arg2, arg3) {
  return LE(arg1, arg2, {
    toolUse: {
      ...arg1.messages[arg2].toolUse,
      ...arg3,
    },
  });
}

function Bwt(arg1, arg2) {
  if (typeof arg1 != `object` || !arg1 || typeof arg2 != `object` || !arg2) return arg2;
  let value = arg1,
    value2 = arg2,
    options = {
      ...value,
      ...value2,
    };
  typeof value.input == `string` &&
    typeof value2.input == `string` &&
    (options.input = value.input + value2.input);
  Array.isArray(value.config) &&
    Array.isArray(value2.config) &&
    (options.config = [...value.config, ...value2.config]);
  return options;
}

function Vwt(arg1, arg2, arg3) {
  RE(arg1, {
    id: crypto.randomUUID(),
    role: `system`,
    text: ``,
    createdAt: Date.now(),
    status: `final`,
    usage: arg2,
    feedback: arg3,
  });
}

function VE(arg1) {
  for (let number = 0; number < arg1.messages.length; number++)
    arg1.messages[number].status === `streaming` && BE(arg1, number);
}

function Hwt(arg1) {
  let value = arg1.messages.length - 1,
    value2 = arg1.messages[value];
  value2?.role === `assistant` && value2.thinking && value2.status === `streaming` && BE(arg1, value);
}

var Uwt = `This organization has used its monthly OpenCanvas inference budget.`;
var HE = {
  name: `Agent`,
  color: [128 / 255, 128 / 255, 128 / 255],
};
function Wwt(arg1, arg2) {
  if (arg1.length === 0)
    return {
      ...HE,
    };
  let value = new Map();
  for (let value3 of arg2) value.set(value3, (value.get(value3) ?? 0) + 1);
  let value2 = 1 / 0;
  for (let { name } of arg1) {
    let value3 = value.get(name) ?? 0;
    value3 < value2 && (value2 = value3);
  }
  let result = arg1.filter((item) => (value.get(item.name) ?? 0) === value2);
  return result[Math.floor(Math.random() * result.length)];
}

function Gwt(arg1, arg2) {
  if (arg1.length !== 0) return arg1[arg2 % arg1.length];
}

function Kwt(arg1) {
  if (arg1 !== void 0) return arg1 === `pen.dev` || Qt.includes(arg1) ? arg1 : `custom`;
}

function qwt(arg1) {
  let options = {};
  try {
    let result = JSON.parse(arg1.getItem(Fwt) ?? `{}`);
    if (result && typeof result == `object`)
      for (let [value, value2] of Object.entries(result)) Mt(value2) && (options[value] = value2);
  } catch {}
  return options;
}

function Jwt(arg1, arg2) {
  try {
    arg1.setItem(Fwt, JSON.stringify(arg2));
  } catch {}
}

function Ywt(arg1) {
  try {
    let item = arg1.getItem(Mwt);
    return item ? nn(item) : void 0;
  } catch {
    return;
  }
}

function Xwt(arg1, arg2) {
  try {
    arg1.setItem(Mwt, arg2);
  } catch {}
}

var Zwt = 250;
function UE(arg1) {
  return arg1 ? sn(arg1.length) : 0;
}

function Qwt(arg1) {
  if (arg1 == null) return 0;
  if (typeof arg1 == `string`) return UE(arg1);
  try {
    return UE(JSON.stringify(arg1));
  } catch {
    return 0;
  }
}

function $wt(arg1) {
  if (Array.isArray(arg1)) {
    let number = 0;
    for (let value of arg1) {
      if (value && typeof value == `object`) {
        let value2 = value;
        if (value2.type === `image`) {
          number += Zwt;
          continue;
        }
        if (typeof value2.text == `string`) {
          number += UE(value2.text);
          continue;
        }
      }
      number += Qwt(value);
    }
    return number;
  }
  return Qwt(arg1);
}

function eTt(arg1) {
  if (arg1.estimate) return arg1.estimate;
  let options = {
    userPrompts: 0,
    thinking: 0,
    replies: 0,
    designCode: 0,
  };
  if (arg1.role === `user`) {
    options.userPrompts = UE(arg1.text);
    for (let value of arg1.files ?? []) options.userPrompts += hi(value);
  } else
    arg1.role === `assistant` &&
      (arg1.thinking ? (options.thinking = UE(arg1.text)) : (options.replies = UE(arg1.text)));
  arg1.toolUse &&
    ((options.designCode = Qwt(arg1.toolUse.input)),
    (options.toolResult = [mn(arg1.toolUse.name) ?? arg1.toolUse.name, $wt(arg1.toolUse.output)]));
  arg1.estimate = options;
  return options;
}

function tTt() {
  return {
    userPrompts: 0,
    thinking: 0,
    replies: 0,
    designCode: 0,
    toolResults: {},
  };
}

function nTt(arg1, arg2) {
  if (arg2.usage || arg2.status === `streaming`) return;
  let result = eTt(arg2);
  if (
    ((arg1.userPrompts += result.userPrompts),
    (arg1.thinking += result.thinking),
    (arg1.replies += result.replies),
    (arg1.designCode += result.designCode),
    result.toolResult)
  ) {
    let [value, value2] = result.toolResult;
    arg1.toolResults[value] = (arg1.toolResults[value] ?? 0) + value2;
  }
}

function rTt(arg1, arg2) {
  let options = {
    ...arg1.history.storedUsage,
    estimates: arg2 ? tTt() : void 0,
  };
  for (let value of arg1.messages) {
    let usage = value.usage;
    usage
      ? value.seq >= arg1.history.usageBaseSeq && ui(options, usage)
      : options.estimates && nTt(options.estimates, value);
  }
  return options;
}

function iTt(arg1, arg2) {
  let messageTotals = arg1.messageTotals;
  if (!messageTotals)
    return ((messageTotals = rTt(arg1, arg2)), (arg1.messageTotals = messageTotals), messageTotals);
  if (arg2 && !messageTotals.estimates) {
    let result = tTt();
    for (let value of arg1.messages) nTt(result, value);
    messageTotals.estimates = result;
  }
  return messageTotals;
}

var aTt = class extends Qe.default {
  constructor(arg1) {
    super();
    this.conversations = new Map();
    this.feedbackSyncs = new Map();
    this.onAgentSettingsChange = () => this.emitChange();
    this.onAgentConfigChange = () => this.setDefaultModel();
    this.runStats = new Map();
    this.parallelAgentMultiplier = 1;
    this.activeConversationId = ``;
    this.subAgentViews = new Map();
    this.changeQueued = false;
    this.isLoadingConversations = true;
    this.conversationsBeingSaved = new Map();
    this.conversationsNeedSaving = new Set();
    this.conversationsBeingLoaded = new Map();
    this.subscribe = (arg12) => (this.on(`change`, arg12), () => this.off(`change`, arg12));
    this.flushChange = () => {
      this.changeQueued && ((this.changeQueued = false), this.emit(`change`));
    };
    this.storage = arg1.storage;
    this.ipc = arg1.ipc;
    this.agentSettings = arg1.agentSettings;
    this.agentSettings.on(`change`, this.onAgentSettingsChange);
    this.agentSettings.on(`agent-config-changed`, this.onAgentConfigChange);
    this.effortByModel = qwt(arg1.storage);
    this.config = arg1.config;
    this.telemetry = arg1.telemetry;
    this.executeState = arg1.executeState;
    this.signal = arg1.signal;
    this.pencilInferenceBaseUrl = arg1.pencilInferenceBaseUrl;
    this.snapshot = this.buildSnapshot();
    this.registerIPCHandlers(arg1.ipc);
    this.loadConversations();
  }
  get agentConfig() {
    return this.agentSettings.agentConfig;
  }
  get statusManager() {
    return this.agentSettings.statusManager;
  }
  get agentProfileTemplates() {
    return this.agentSettings.agentProfileTemplates;
  }
  get activeNameCategory() {
    return this.agentSettings.activeNameCategory;
  }
  setSceneManager(arg1) {
    this.sceneManager = arg1;
  }
  setPencilInferenceSession(arg1) {
    this.pencilInferenceSession = arg1;
  }
  getSnapshot() {
    return this.snapshot;
  }
  getSessionUsageTotals(arg1, arg2) {
    let value = arg2?.includeEstimates ?? true,
      options = {
        inputTokens: 0,
        outputTokens: 0,
        cacheReadInputTokens: 0,
        cacheCreationInputTokens: 0,
        modelRequests: 0,
        totalCostUsd: 0,
        estimates: {
          userPrompts: 0,
          skillDocs: 0,
          injectedContext: 0,
          toolResults: {},
          thinking: 0,
          replies: 0,
          designCode: 0,
        },
      },
      result = this.conversations.get(arg1);
    if (!result) return options;
    let handleAction = (arg12) => {
        let value2 = arg12;
        for (; value2.parentConversationId; ) {
          let result3 = this.conversations.get(value2.parentConversationId);
          if (!result3) break;
          value2 = result3;
        }
        return value2.id;
      },
      result2 = handleAction(result),
      estimates = options.estimates,
      handleAction2 = (arg12) => {
        options.inputTokens += arg12.inputTokens;
        options.outputTokens += arg12.outputTokens;
        options.cacheReadInputTokens += arg12.cacheReadInputTokens;
        options.cacheCreationInputTokens += arg12.cacheCreationInputTokens;
        options.modelRequests += arg12.numTurns;
        options.totalCostUsd += arg12.totalCostUsd;
        estimates.skillDocs = arg12.skillDocsTokensEstimate ?? estimates.skillDocs;
        estimates.injectedContext += arg12.injectedPromptTokensEstimate ?? 0;
      };
    for (let value2 of this.conversations.values()) {
      if (handleAction(value2) !== result2) continue;
      let value3 = value2.id === result2,
        result3 = iTt(value2, value);
      options.inputTokens += result3.inputTokens;
      options.outputTokens += result3.outputTokens;
      options.cacheReadInputTokens += result3.cacheReadInputTokens;
      options.cacheCreationInputTokens += result3.cacheCreationInputTokens;
      options.modelRequests += result3.modelRequests;
      options.totalCostUsd += result3.totalCostUsd;
      estimates.injectedContext += result3.injectedContext;
      result3.skillDocs !== void 0 && (estimates.skillDocs = result3.skillDocs);
      value3 &&
        result3.contextTokens !== void 0 &&
        ((options.contextTokens = result3.contextTokens),
        (options.contextWindow = result3.contextWindow));
      let estimates2 = result3.estimates;
      if (estimates2) {
        estimates.userPrompts += estimates2.userPrompts;
        estimates.thinking += estimates2.thinking;
        estimates.replies += estimates2.replies;
        estimates.designCode += estimates2.designCode;
        for (let [value4, value5] of Object.entries(estimates2.toolResults))
          estimates.toolResults[value4] = (estimates.toolResults[value4] ?? 0) + value5;
      }
      let runningUsage = value2.runningUsage;
      runningUsage &&
        (handleAction2(runningUsage),
        value3 &&
          runningUsage.contextTokens !== void 0 &&
          ((options.contextTokens = runningUsage.contextTokens),
          runningUsage.contextWindow && (options.contextWindow = runningUsage.contextWindow)));
    }
    return options;
  }
  getProviderStatusNoticeForAgentType(arg1) {
    return Twt(arg1, this.agentConfig, (arg12) => this.statusManager.getSnapshot(arg12));
  }
  setAgentProfileTemplates(arg1) {
    this.agentSettings.setAgentProfileTemplates(arg1);
  }
  setActiveNameCategory(arg1) {
    this.agentSettings.setActiveNameCategory(arg1);
  }
  sendMessage({
    prompt: prompt2,
    conversationId,
    modelID,
    files,
    subagent,
    agentMultiplier,
    agentModels,
    agentProfiles,
    agentProfile,
    designCount,
    iterateMode,
    parentConversationId,
    userMessageExtension,
    displayText,
    parallelMode,
    skillNames,
  }) {
    if (this.isLoadingConversations) return;
    parallelMode === `side-by-side` && (agentMultiplier ?? 0) <= 1 && (parallelMode = void 0);
    let value = conversationId ? this.conversations.get(conversationId) : void 0;
    if (subagent) {
      let result2 = this.createNewConversation();
      agentProfile &&
        (result2.profile = {
          ...agentProfile,
        });
      let value2 = modelID ?? agentProfile?.modelID;
      value2 && ((result2.modelID = value2), (result2.pendingModelID = value2));
      parentConversationId &&
        this.conversations.has(parentConversationId) &&
        (result2.parentConversationId = parentConversationId);
      value = result2;
      this.conversations.set(result2.id, result2);
      conversationId = result2.id;
      this.emitChange();
    }
    if (!conversationId) {
      let result2 = this.conversations.get(this.activeConversationId);
      if (result2 && zE(result2) === 0)
        ((value = result2),
          (conversationId = this.activeConversationId),
          modelID && this.setModelIdForConversation(conversationId, modelID));
      else {
        let result3 = this.createNewConversation();
        modelID && ((result3.modelID = modelID), (result3.pendingModelID = modelID));
        value = result3;
        conversationId = result3.id;
        this.conversations.set(result3.id, result3);
        this.selectConversation(result3.id);
      }
    }
    if (!value) return;
    if (
      (modelID && !subagent && (value.pendingModelID = modelID),
      subagent || ((value.prompt = prompt2), (value.files = files)),
      !subagent && parallelMode === `side-by-side`)
    ) {
      let result2 = Math.max(agentMultiplier ?? 0, agentModels?.length ?? 0),
        value2 = this.getActiveModelIdWithFallback() ?? agentModels?.[0] ?? ``,
        result3 = Array.from(
          {
            length: result2,
          },
          (arg1, arg2) => ({
            ...(Gwt(this.agentProfileTemplates, arg2) ?? HE),
            modelID: agentModels?.[arg2] || value2,
          }),
        ),
        value3 = result3[0];
      value3 &&
        ((value.profile = {
          ...value3,
        }),
        value3.modelID && ((value.pendingModelID = value3.modelID), (value.modelID = value3.modelID)));
      value.parallelAgentProfiles = result3;
      displayText ??= prompt2;
      prompt2 = Ewt(prompt2, result3.length);
      agentMultiplier = result3.length;
      agentProfiles = result3;
      this.selectConversation(conversationId);
    }
    (designCount ?? 1) > 1 && (userMessageExtension ??= jwt);
    let result = Array.from(this.conversations.values()).some(
      (item) => item.parentConversationId === conversationId && item.isRunning,
    );
    if (value.isRunning || result || value.history.state !== FE.Loaded) {
      let result2 = ro();
      value.queuedMessages.push({
        id: result2,
        prompt: prompt2,
        files,
      });
      value.history.state !== FE.Loaded && this.loadMessages(conversationId);
      this.config.data.alwaysSteerMessages && this.steerQueuedMessage(conversationId, result2);
      this.emitChange();
    } else
      this.doSend(
        value,
        conversationId,
        prompt2,
        files,
        subagent,
        agentMultiplier,
        userMessageExtension,
        designCount,
        iterateMode,
        displayText,
        agentProfiles,
        parallelMode,
        skillNames,
      );
    this.flushChange();
  }
  chooseWorkspaceFolder() {
    this.ipc.notify(`change-workspace-folder`, {
      kind: Di.Choose,
    });
  }
  releaseTempFiles(arg1) {
    let tempFilePaths = arg1.tempFilePaths;
    tempFilePaths != null &&
      tempFilePaths.length > 0 &&
      this.ipc.notify(`cleanup-temp-files`, {
        paths: tempFilePaths,
      });
    arg1.tempFilePaths = void 0;
  }
  async stopConversation(arg1, arg2) {
    if (this.isLoadingConversations) return;
    this.sceneManager?.svgGeneratorManager.stopGenerationsForAgent(arg1);
    let result = this.conversations.get(arg1);
    if (!result) {
      await this.ipc.request(`agent-stop`, {
        conversationId: arg1,
      });
      return;
    }
    let isRunning = result.isRunning,
      result2 = this.finishRun(arg1, result, `stopped`, result.runningUsage);
    result.isRunning = false;
    this.releaseTempFiles(result);
    this.sceneManager?.agentCursors.markEnd(arg1);
    result.remainingDesigns = void 0;
    result.iterationAgentMultiplier = void 0;
    result.iterationParallelAgentProfiles = void 0;
    result.iterationMode = void 0;
    for (let [value2, value3] of result.pendingPermissionResolvers)
      (value3(`deny`), result.pendingPermissionResolvers.delete(value2));
    for (let value2 = result.messages.length - 1; value2 >= 0; value2--)
      result.messages[value2].permissionRequest && Iwt(result, value2);
    for (let number = 0; number < result.messages.length; number++) {
      let value2 = result.messages[number];
      value2.status === `streaming` && BE(result, number);
      value2.role === `tool` &&
        value2.toolUse &&
        value2.toolUse.output === void 0 &&
        zwt(result, number, {
          output: `Tool call cancelled`,
          isError: true,
        });
    }
    isRunning &&
      result.runningUsage &&
      Vwt(result, {
        ...result.runningUsage,
        durationMs: result2 ?? result.runningUsage.durationMs,
      });
    result.runningUsage = void 0;
    isRunning &&
      result.queuedMessages.length === 0 &&
      !arg2?.suppressStopMessage &&
      RE(result, {
        id: crypto.randomUUID(),
        role: `system`,
        text: `Agent stopped by user.`,
        createdAt: Date.now(),
        status: `final`,
        stopped: true,
      });
    this.emitChange();
    this.saveConversation(arg1);
    await this.ipc.request(`agent-stop`, {
      conversationId: arg1,
    });
    let value = result.parentConversationId ?? arg1;
    this.tryResetParallelAgentMultiplier(value);
    this.tryFlushQueue(value);
  }
  createConversation(arg1) {
    if (this.isLoadingConversations) return;
    if (arg1 === void 0) {
      let result2 = this.findEmptyConversation();
      if (result2) {
        this.selectConversation(result2.id);
        return;
      }
    }
    let result = this.createNewConversation(arg1);
    this.conversations.set(result.id, result);
    this.selectConversation(result.id);
  }
  getPromptForConversation(arg1) {
    if (this.isLoadingConversations || !arg1) return {};
    let result = this.conversations.get(arg1);
    return {
      prompt: result?.prompt,
      files: result?.files,
    };
  }
  closeAllConversations() {
    if (this.isLoadingConversations) return;
    for (let [value, value2] of this.conversations)
      (value2.isRunning && this.stopConversation(value), this.deleteConversation(value));
    let result = this.createNewConversation();
    this.conversations.set(result.id, result);
    this.selectConversation(result.id);
  }
  closeConversation(arg1) {
    if (!this.isLoadingConversations) {
      if (this.activeConversationId === arg1) {
        let result = Array.from(this.conversations.values()).filter(
            (item) => !item.parentConversationId,
          ),
          result2 = result.findIndex((item) => item.id === arg1),
          value = result2 > 0 ? result[result2 - 1] : result[result2 + 1];
        value && (this.activeConversationId = value.id);
      }
      for (let [value, value2] of this.conversations)
        (value === arg1 || value2.parentConversationId === arg1) &&
          (value2.isRunning && this.stopConversation(value), this.deleteConversation(value));
      if (this.conversations.size === 0) {
        let result = this.createNewConversation();
        this.conversations.set(result.id, result);
      }
      this.ensureActiveConversation();
      this.selectConversation(this.activeConversationId);
    }
  }
  rateRun(arg1, arg2, arg3, arg4) {
    let result = this.conversations.get(arg1);
    if (!result) return;
    let result2 = result.messages.findIndex((item) => item.id === arg2),
      feedback = result.messages[result2]?.feedback;
    if (!feedback) return;
    let value = feedback.rating === arg3 && arg4 === void 0;
    LE(result, result2, {
      feedback: {
        ...feedback,
        rating: value ? void 0 : arg3,
        comment: value ? void 0 : arg4,
      },
    });
    this.emitChange();
    this.saveConversation(arg1);
    let rating = feedback.rating,
      result3 = (this.feedbackSyncs.get(arg2) ?? Promise.resolve()).then(() =>
        this.syncRunFeedback(result, arg2, rating),
      );
    this.feedbackSyncs.set(arg2, result3);
    result3.finally(() => {
      this.feedbackSyncs.get(arg2) === result3 && this.feedbackSyncs.delete(arg2);
    });
  }
  async syncRunFeedback(arg1, arg2, arg3) {
    let pencilInferenceSession = this.pencilInferenceSession,
      text = `${this.pencilInferenceBaseUrl}/v1`,
      handleAction = (arg12) => {
        let result = arg1.messages.findIndex((item) => item.id === arg2),
          value = result === -1 ? void 0 : arg1.messages[result].feedback;
        value &&
          (LE(arg1, result, {
            feedback: {
              ...value,
              ...arg12,
            },
          }),
          this.emitChange(),
          this.saveConversation(arg1.id));
      },
      feedback = arg1.messages.find((item) => item.id === arg2)?.feedback;
    if (feedback)
      try {
        if (!pencilInferenceSession) throw Error(`OpenCanvas inference isn't available.`);
        feedback.annotationIds?.length &&
          (await d4(
            Gt(text, pencilInferenceSession.token, {
              organizationId: pencilInferenceSession.organizationId,
              conversationId: feedback.conversationId,
              annotationIds: feedback.annotationIds,
            }),
            this.signal,
          ),
          handleAction({
            annotationIds: void 0,
          }));
        let feedback2 = arg1.messages.find((item) => item.id === arg2)?.feedback;
        if (feedback2?.rating === void 0) return;
        let { annotationIds } = await d4(
          Wt(text, pencilInferenceSession.token, {
            organizationId: pencilInferenceSession.organizationId,
            conversationId: feedback2.conversationId,
            turnIndexes: feedback2.turnIndexes,
            rating: feedback2.rating,
            comment: feedback2.comment,
          }),
          this.signal,
        );
        handleAction({
          annotationIds,
        });
      } catch (error) {
        managerLogger.error(`[ChatManager] Failed to send run feedback:`, error);
        v2(error);
        let feedback2 = arg1.messages.find((item) => item.id === arg2)?.feedback,
          value = error instanceof Ht ? error.annotationIds : [],
          items = [...(feedback2?.annotationIds ?? []), ...value];
        handleAction({
          rating: feedback2?.annotationIds?.length ? arg3 : void 0,
          comment: void 0,
          annotationIds: items.length > 0 ? items : void 0,
        });
        _x.error(
          j4().formatMessage({
            id: `chat.toast.feedbackFailed`,
            defaultMessage: `Couldn't send your feedback. Try again.`,
            description: `Rating an agent's reply with thumbs up or down failed`,
          }),
        );
      }
  }
  showConversation(arg1) {
    if (this.isLoadingConversations) return;
    let parentConversationId = this.conversations.get(arg1)?.parentConversationId,
      value = parentConversationId ?? arg1;
    this.selectConversation(value);
    this.setSubAgentView(value, parentConversationId === void 0 ? void 0 : arg1);
  }
  setSubAgentView(arg1, arg2) {
    this.subAgentViews.get(arg1) !== arg2 &&
      (arg2 === void 0 ? this.subAgentViews.delete(arg1) : this.subAgentViews.set(arg1, arg2),
      this.emitChange());
  }
  selectConversation(arg1) {
    if (this.isLoadingConversations) return;
    this.activeConversationId = arg1;
    this.emitChange();
    this.ipc.notify(`chat-active-conversation-changed`, arg1);
    let result = this.conversations.get(arg1);
    result != null && result.history.state !== FE.Loaded && this.loadMessages(arg1);
  }
  questionResponse(arg1, arg2, arg3) {
    let result = Object.entries(arg3.answers),
      value;
    value =
      result.length === 1
        ? result[0][1]
        : result.map(([value2, value3]) => `${value2}: ${value3}`).join(`
`);
    value &&
      this.sendMessage({
        prompt: value,
        conversationId: arg1,
      });
  }
  requestPermission(arg1, arg2, arg3) {
    if (this.isLoadingConversations) return Promise.resolve(`deny`);
    let result = this.conversations.get(arg1);
    if (!result) return Promise.resolve(`deny`);
    let result2 = crypto.randomUUID();
    RE(result, {
      id: result2,
      role: `system`,
      text: ``,
      createdAt: Date.now(),
      status: `final`,
      permissionRequest: {
        toolName: arg2,
        input: arg3,
      },
    });
    return new Promise((arg12) => {
      result.pendingPermissionResolvers.set(result2, arg12);
      this.emitChange();
    });
  }
  permissionResponse(arg1, arg2, arg3) {
    let result = this.conversations.get(arg1);
    if (!result) return;
    let permissionRequest = result.messages.find((item) => item.id === arg2)?.permissionRequest;
    permissionRequest &&
      this.telemetry(`permission-requested`, {
        tool: mn(permissionRequest.toolName) ?? permissionRequest.toolName,
        decision: arg3,
      });
    let result2 = result.pendingPermissionResolvers.get(arg2);
    result2 && (result2(arg3), result.pendingPermissionResolvers.delete(arg2));
    let result3 = result.messages.findIndex((item) => item.id === arg2);
    result3 !== -1 && Iwt(result, result3);
    this.emitChange();
  }
  handleSessionEvent(arg1, arg2) {
    this._handleSessionEvent(arg1, arg2);
  }
  cleanup() {
    this.cleanupIPC?.();
    this.agentSettings.off(`change`, this.onAgentSettingsChange);
    this.agentSettings.off(`agent-config-changed`, this.onAgentConfigChange);
    this.changeQueued = false;
    for (let value of this.conversations.values()) {
      for (let value2 of value.pendingPermissionResolvers.values()) value2(`deny`);
      value.pendingPermissionResolvers.clear();
    }
  }
  canSendActiveMessage() {
    return this.isLoadingConversations || this.agentConfig.modelsLoading
      ? false
      : this.getActiveModelIdWithFallback() !== void 0;
  }
  getRunStartedAt(arg1) {
    return this.runStats.get(arg1)?.startedAt;
  }
  getActiveModelIdWithFallback() {
    if (this.isLoadingConversations) return;
    let result = this.conversations.get(this.activeConversationId);
    if (result) return this.modelIdWithFallback(result.pendingModelID ?? result.modelID);
  }
  isSupportedModel(arg1) {
    return this.agentConfig.allSupportedModels.some((item) => item.id === arg1);
  }
  modelIdWithFallback(arg1) {
    if (!arg1) return this.defaultModel;
    if (this.isSupportedModel(arg1)) return arg1;
    let { agentType, provider } = pn(arg1);
    if (agentType === `claude`) return this.agentConfig.claude.defaultModel;
    if (agentType === `codex`) return this.agentConfig.codex.defaultModel;
    if (agentType === `pi`) {
      let result = this.agentConfig.pi.find((item) => item.provider === provider);
      return result && result.supportedModels.length > 0
        ? result.supportedModels[0].id
        : `Unknown Model`;
    }
    if (agentType === `cursor`) {
      let cursor = this.agentConfig.cursor,
        value = cursor?.supportedModels ?? [];
      return (value.find((item) => item.id === cursor?.defaultModel) ?? value[0])?.id ?? `Unknown Model`;
    }
  }
  getModelForConversation(arg1) {
    if (!this.isLoadingConversations) return arg1 ? this.conversations.get(arg1)?.modelID : void 0;
  }
  getParallelAgentProfiles(arg1) {
    if (!this.isLoadingConversations && arg1) return this.conversations.get(arg1)?.parallelAgentProfiles;
  }
  getAgentProfile(arg1) {
    return this.conversations.get(arg1)?.profile;
  }
  setParallelAgentMultiplier(arg1) {
    this.parallelAgentMultiplier = arg1;
    this.emitChange();
  }
  getEffortForModel(arg1) {
    return Lt(
      this.agentConfig.allSupportedModels.find((item) => item.id === arg1),
      this.effortByModel[arg1],
    );
  }
  setEffortForModel(arg1, arg2) {
    this.effortByModel = {
      ...this.effortByModel,
      [arg1]: arg2,
    };
    Jwt(this.storage, this.effortByModel);
    this.emitChange();
  }
  setModelIdForConversation(arg1, arg2) {
    if (this.isLoadingConversations) return;
    let result = this.conversations.get(arg1);
    result &&
      (Xwt(this.storage, arg2),
      (result.pendingModelID = arg2),
      this.setDefaultModel(),
      this.emitChange(),
      this.saveConversation(arg1));
  }
  setDefaultModel() {
    let value = this.agentConfig.defaultModel || this.agentConfig.claude.defaultModel,
      result = Ywt(this.storage);
    result &&
      this.agentConfig.allSupportedModels.map((item) => item.id).includes(result) &&
      (value = result);
    this.defaultModel = value;
    this.emitChange();
  }
  tryNotify(arg1) {
    let result = this.conversations.get(arg1);
    if (!result || result.parentConversationId || result.isRunning) return;
    for (let value2 of this.conversations.values())
      if (value2.parentConversationId === arg1 && value2.isRunning) return;
    let result2 = Array.from(this.conversations.values()).filter(
        (item) => item.parentConversationId === arg1,
      ),
      value =
        result2.length > 0
          ? j4().formatMessage(
              {
                id: `chat.notification.finishedWithDesigners`,
                defaultMessage: `{name} and {count, plural, one {# designer} other {# designers}} finished`,
              },
              {
                name: result.profile.name,
                count: result2.length,
              },
            )
          : j4().formatMessage(
              {
                id: `chat.notification.finished`,
                defaultMessage: `{name} finished designing`,
              },
              {
                name: result.profile.name,
              },
            );
    this.emit(`notification`, {
      body: value,
      conversationId: arg1,
    });
  }
  tryResetParallelAgentMultiplier(arg1) {
    this.parallelAgentMultiplier !== 1 &&
      (this.conversations.get(arg1)?.isRunning || this.setParallelAgentMultiplier(1));
  }
  beginQueuedMessageEdit(arg1, arg2) {
    let result = this.conversations.get(arg1),
      value = result?.queuedMessages.find((arg12) => arg12.id === arg2);
    return !result || !value || value.isEditing || value.isSteering
      ? false
      : ((result.queuedMessages = result.queuedMessages.map((item) =>
          item.id === arg2
            ? {
                ...item,
                isEditing: true,
              }
            : item,
        )),
        this.emitChange(),
        true);
  }
  finishQueuedMessageEdit(arg1, arg2, arg3) {
    let result = this.conversations.get(arg1),
      value = result?.queuedMessages.find((arg12) => arg12.id === arg2);
    return !result || !value?.isEditing || (arg3 !== void 0 && !arg3.trim())
      ? false
      : ((result.queuedMessages = result.queuedMessages.map((item) =>
          item.id === arg2
            ? {
                ...item,
                isEditing: void 0,
                ...(arg3 === void 0
                  ? {}
                  : {
                      prompt: arg3.trim(),
                    }),
              }
            : item,
        )),
        this.tryFlushQueue(arg1),
        this.emitChange(),
        true);
  }
  supportsSteering(arg1) {
    let result = this.conversations.get(arg1);
    return !result?.isRunning || !result.modelID ? false : vn(pn(result.modelID).agentType);
  }
  async steerQueuedMessage(arg1, arg2) {
    let result = this.conversations.get(arg1),
      value = result?.queuedMessages.find((arg12) => arg12.id === arg2);
    if (!result || !value || value.isEditing || value.isSteering || !this.supportsSteering(arg1)) return;
    let handleAction = (arg12) => {
      result.queuedMessages = result.queuedMessages.map((item) =>
        item.id === arg2
          ? {
              ...item,
              isSteering: arg12,
            }
          : item,
      );
      this.emitChange();
    };
    handleAction(true);
    try {
      await this.ipc.request(`agent-steer`, {
        conversationId: arg1,
        prompt: Swt(value.prompt),
        files: value.files,
        userMessageExtension: vectorInstructions(this.sceneManager, kwt(void 0, this.config.data.surpriseMe)),
      });
    } catch (error) {
      managerLogger.error(`[ChatManager] Failed to steer:`, error);
      this.conversations.get(arg1) === result && (handleAction(), this.tryFlushQueue(arg1));
      _x.error(
        j4().formatMessage({
          id: `chat.toast.steerFailed`,
          defaultMessage: `Steer failed, try again.`,
          description: `Sending a follow-up instruction to a running agent failed`,
        }),
      );
      return;
    }
    if (this.conversations.get(arg1) === result) {
      result.queuedMessages = result.queuedMessages.filter((item) => item.id !== arg2);
      RE(result, {
        id: crypto.randomUUID(),
        role: `user`,
        text: value.prompt,
        createdAt: Date.now(),
        status: `final`,
        files: value.files,
      });
      for (let value2 of value.files ?? []) {
        let result2 = gn(value2);
        result2 != null && (result.tempFilePaths ??= []).push(result2);
      }
      result.lastUpdatedAt = Date.now();
      this.emitChange();
      this.saveConversation(arg1);
      this.tryFlushQueue(arg1);
    }
  }
  removeQueuedMessage(arg1, arg2) {
    let result = this.conversations.get(arg1);
    return result?.queuedMessages.some((arg12) => arg12.id === arg2)
      ? ((result.queuedMessages = result.queuedMessages.filter((item) => item.id !== arg2)),
        this.emitChange(),
        true)
      : false;
  }
  tryFlushQueue(arg1) {
    let result = this.conversations.get(arg1),
      value = result?.queuedMessages[0];
    if (result && value && !value.isEditing && !value.isSteering && !result.isRunning) {
      for (let value2 of this.conversations.values())
        if (value2.parentConversationId === arg1 && value2.isRunning) return;
      result.queuedMessages = result.queuedMessages.slice(1);
      this.sendMessage({
        prompt: value.prompt,
        conversationId: arg1,
        files: value.files,
      });
    }
  }
  doSend(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13) {
    if (arg1.sessionId)
      for (let [value7, value8] of this.conversations)
        value8.parentConversationId === arg2 && this.deleteConversation(value7);
    let value = arg1.pendingModelID ?? arg1.modelID,
      result = this.modelIdWithFallback(value),
      value2 = result && this.isSupportedModel(result) ? result : (value ?? this.defaultModel);
    if (
      (arg1.sessionId &&
        arg1.modelID &&
        value2 &&
        pn(arg1.modelID).agentType !== pn(value2).agentType &&
        (arg1.sessionId = void 0),
      (arg1.modelID = value2),
      (arg1.pendingModelID = void 0),
      VE(arg1),
      RE(arg1, {
        id: crypto.randomUUID(),
        role: `user`,
        text: arg3,
        createdAt: Date.now(),
        status: `final`,
        files: arg4,
        displayText: arg10,
      }),
      arg8 !== void 0 &&
        arg8 > 1 &&
        ((arg1.remainingDesigns = arg8),
        (arg1.iterationAgentMultiplier = arg6),
        (arg1.iterationParallelAgentProfiles = arg11),
        (arg1.iterationMode = arg9 ?? `style`)),
      arg11 === void 0
        ? arg5 || (arg1.parallelAgentProfiles = void 0)
        : (arg1.parallelAgentProfiles = arg11),
      arg4)
    )
      for (let value7 of arg4) {
        let result2 = gn(value7);
        result2 != null && ((arg1.tempFilePaths ??= []), arg1.tempFilePaths.push(result2));
      }
    this.sceneManager?.eventEmitter.emit("promptSent");
    beginRun(this.sceneManager, arg2, String(arg3));
    arg1.isRunning = true;
    arg1.lastUpdatedAt = Date.now();
    this.runStats.set(arg2, {
      startedAt: arg1.lastUpdatedAt,
      toolCalls: 0,
    });
    let value3 = value2 ? pn(value2).provider === en : false;
    if (zE(arg1) === 1) {
      let result2 = PE(arg10 ?? arg3);
      arg1.title = result2.slice(0, 100) + (result2.length > 100 ? `...` : ``);
    }
    this.emitChange();
    this.saveConversation(arg2);
    let value4 = value2 ? this.getEffortForModel(value2) : void 0,
      value5 = this.config.data.claudeAutoPermissionMode ? `auto` : `default`,
      value6 = value2 ? pn(value2) : void 0;
    this.telemetry(`prompt-submitted`, {
      modelID: value2,
      agentType: value6?.agentType,
      provider: Kwt(value6?.provider),
      effort: value4,
      agentMultiplier: arg6 ?? 1,
      parallelMode: arg12,
      designCount: arg8 ?? 1,
      iterateMode: arg9,
      skillCount: arg13?.length ?? 0,
      attachmentCount: arg4?.length ?? 0,
      subagent: arg5 === true,
      permissionMode: value5,
    });
    let options = {
      prompt: Swt(arg3),
      modelID: value2,
      conversationId: arg2,
      sessionId: arg1.sessionId,
      files: arg4,
      subagent: arg5,
      agentMultiplier: arg6,
      parallelMode: arg12,
      userMessageExtension: vectorInstructions(this.sceneManager, kwt(arg7, this.config.data.surpriseMe)),
      permissionMode: value5,
      computerUse: this.config.data.computerUse,
      effort: value4,
      fullEffortFromStart: this.config.data.surpriseMe,
      skillNames: arg13,
    };
    if (value3) {
      let pencilInferenceSession = this.pencilInferenceSession;
      if (!pencilInferenceSession) {
        this.failConversation(arg1, arg2, `OpenCanvas inference isn't available in this organization.`);
        return;
      }
      this.ipc.notify(`send-prompt`, {
        ...options,
        penInference: {
          baseUrl: `${this.pencilInferenceBaseUrl}/v1`,
          apiToken: pencilInferenceSession.token,
          organizationId: pencilInferenceSession.organizationId,
          catalog: this.agentSettings.penModelCatalog,
        },
      });
    } else this.ipc.notify(`send-prompt`, options);
  }
  taskStarted(arg1, arg2) {
    let result = this.conversations.get(arg1);
    arg2 &&
      result &&
      !result.hasCustomTitle &&
      ((result.title = arg2), this.emitChange(), this.saveConversation(arg1));
  }
  renameConversation(arg1, arg2) {
    let result = this.conversations.get(arg1),
      result2 = di(arg2);
    result &&
      result2 !== `` &&
      result2 !== result.title &&
      zE(result) !== 0 &&
      ((result.title = result2),
      (result.hasCustomTitle = true),
      this.emitChange(),
      this.saveConversation(arg1));
  }
  finishRun(arg1, arg2, arg3, arg4) {
    let result = this.runStats.get(arg1);
    if (!result) return;
    this.runStats.delete(arg1);
    let result2 = Math.max(0, Date.now() - result.startedAt),
      modelID = arg2.modelID;
    this.telemetry(`agent-run-finished`, {
      outcome: arg3,
      durationMs: result2,
      toolCalls: result.toolCalls,
      turns: arg4?.numTurns,
      modelID,
      agentType: modelID ? pn(modelID).agentType : void 0,
      subagent: arg2.parentConversationId != null,
    });
    return result2;
  }
  failConversation(arg1, arg2, arg3) {
    for (let value2 of arg1.messages)
      value2.status === `streaming` && ((value2.status = `final`), (arg1.messageTotals = void 0));
    RE(arg1, {
      id: crypto.randomUUID(),
      role: `assistant`,
      text: ``,
      createdAt: Date.now(),
      status: `final`,
      agentError: arg3,
    });
    this.finishRun(arg2, arg1, `failed`);
    arg1.isRunning = false;
    this.releaseTempFiles(arg1);
    this.sceneManager?.agentCursors.markEnd(arg2);
    arg1.remainingDesigns = void 0;
    arg1.iterationAgentMultiplier = void 0;
    arg1.iterationParallelAgentProfiles = void 0;
    arg1.iterationMode = void 0;
    this.emitChange();
    this.saveConversation(arg2);
    let value = arg1.parentConversationId ?? arg2;
    this.tryResetParallelAgentMultiplier(value);
    this.tryFlushQueue(value);
  }
  tryIterate(arg1) {
    let result = this.conversations.get(arg1);
    if (result === void 0) return false;
    let value = result.remainingDesigns ?? 1;
    if (value <= 1) return false;
    if (result.isRunning) return true;
    for (let value2 of this.conversations.values())
      if (value2.parentConversationId === arg1 && value2.isRunning) return true;
    result.remainingDesigns = value - 1;
    this.sendMessage({
      prompt: Awt[result.iterationMode ?? `style`],
      conversationId: arg1,
      displayText: j4().formatMessage({
        id: `agent.chat.iterating`,
        defaultMessage: `Iterating more on the design…`,
      }),
      agentMultiplier: result.iterationAgentMultiplier,
      agentProfiles: result.iterationParallelAgentProfiles,
    });
    return true;
  }
  findEmptyConversation() {
    let result = this.conversations.get(this.activeConversationId);
    return (result ? [result, ...this.conversations.values()] : [...this.conversations.values()]).find(
      (item) => !item.parentConversationId && !item.isRunning && zE(item) === 0,
    );
  }
  createNewConversation(arg1) {
    let result = Ywt(this.storage);
    arg1 ??= crypto.randomUUID();
    let result2 = Wwt(
      this.agentProfileTemplates,
      Array.from(this.conversations.values(), (arg12) => arg12.profile.name),
    );
    return {
      id: arg1,
      profile: result2,
      title: ``,
      modelID: result ?? void 0,
      messages: [],
      isRunning: false,
      lastUpdatedAt: Date.now(),
      queuedMessages: [],
      pendingPermissionResolvers: new Map(),
      history: Lwt(),
    };
  }
  ensureActiveConversation() {
    if (!this.conversations.has(this.activeConversationId)) {
      let value = this.conversations.values().next().value;
      value && (this.activeConversationId = value.id);
    }
  }
  getDisplayedConversationId() {
    let result = this.subAgentViews.get(this.activeConversationId);
    return result !== void 0 &&
      this.conversations.get(result)?.parentConversationId === this.activeConversationId
      ? result
      : this.activeConversationId;
  }
  buildSnapshot(value = true) {
    let result = Array.from(this.conversations.values()),
      value2 = this.snapshot?.historyConversations ?? [];
    if (value) {
      value2 = [];
      let value3,
        result2 = result
          .filter((item) => !item.parentConversationId)
          .sort((left, right) => right.lastUpdatedAt - left.lastUpdatedAt);
      for (let value4 of result2)
        zE(value4) > 0
          ? value2.push(value4)
          : (value3 === void 0 ||
              value4.id === this.activeConversationId ||
              (value3.id !== this.activeConversationId && value3.isRunning && !value4.isRunning)) &&
            (value3 = value4);
      value3 && value2.unshift(value3);
    }
    return {
      conversations: result,
      historyConversations: value2,
      activeConversationId: this.activeConversationId,
      displayedConversationId: this.getDisplayedConversationId(),
      defaultModel: this.defaultModel,
      canSendMessage: this.canSendActiveMessage(),
      isLoadingConversations: this.isLoadingConversations,
      agentConfig: this.agentConfig,
      agentProfileTemplates: this.agentProfileTemplates,
      activeNameCategory: this.activeNameCategory,
      effortByModel: this.effortByModel,
      parallelAgentMultiplier: this.parallelAgentMultiplier,
    };
  }
  emitChange({ historyChanged: value = true } = {}) {
    this.snapshot = this.buildSnapshot(value);
    this.notifyAgentActivity();
    this.changeQueued || ((this.changeQueued = true), queueMicrotask(this.flushChange));
  }
  notifyAgentActivity() {
    let running = false,
      waiting = false;
    for (let item of this.conversations.values()) {
      if (!item.isRunning) continue;
      running = true;
      let last = item.messages?.[item.messages.length - 1];
      if (!last) continue;
      if (last.permissionRequest) {
        waiting = true;
        break;
      }
      let tool = last.toolUse;
      if (tool && last.status === `streaming`) {
        let name = mn(tool.name)?.toLowerCase(),
          input = tool.input;
        if (
          (name === `askuserquestion` || name === `ask_user_question`) &&
          input &&
          typeof input == `object` &&
          (`questions` in input || `question` in input || `title` in input)
        ) {
          waiting = true;
          break;
        }
      }
    }
    let key = `${running}:${waiting}`;
    if (key === this.agentActivityKey) return;
    this.agentActivityKey = key;
    this.ipc?.notify(`agent-activity`, {
      running,
      waiting,
    });
  }
  registerIPCHandlers(arg1) {
    let handleAction = ({ conversationId, event }) => {
        this._handleSessionEvent(conversationId, event);
      },
      handleAction2 = (arg12) => {
        this.showStoredConversation(arg12);
      },
      handleAction3 = ({ conversationId, title }) => {
        let result = this.conversations.get(conversationId);
        result && ((result.title = title), (result.hasCustomTitle = true), this.emitChange());
      };
    arg1.on(`agent-session-event`, handleAction);
    arg1.on(`chat-select-conversation`, handleAction2);
    arg1.on(`chat-conversation-renamed`, handleAction3);
    this.cleanupIPC = () => {
      arg1.off(`agent-session-event`, handleAction);
      arg1.off(`chat-select-conversation`, handleAction2);
      arg1.off(`chat-conversation-renamed`, handleAction3);
    };
  }
  _handleSessionEvent(arg1, arg2) {
    let result = this.conversations.get(arg1);
    if (!(!result || (result && !result.isRunning)))
      switch (
        ((arg2.type === `start` ||
          arg2.type === `message-start` ||
          arg2.type === `thinking-start` ||
          arg2.type === `tool-use-start`) &&
          this.sceneManager?.agentCursors.poke(arg1),
        arg2.type)
      ) {
        case `start`:
          ((result.sessionId = arg2.sessionId),
            this.emitChange({
              historyChanged: false,
            }));
          break;
        case `usage-update`:
          ((result.runningUsage = arg2.usage),
            this.emitChange({
              historyChanged: false,
            }));
          break;
        case `end`: {
          let value = result.messages[result.messages.length - 1];
          value?.role !== `assistant` &&
            ((value = {
              id: crypto.randomUUID(),
              role: `assistant`,
              text: ``,
              createdAt: Date.now(),
              status: `streaming`,
            }),
            RE(result, value));
          let value2 = result.messages.length - 1;
          if (arg2.content.reason === `failed`) {
            let result3 = Kt(arg2.content.message);
            BE(result, value2, {
              agentError: result3 ? Uwt : Jt(arg2.content.message) ? qt : arg2.content.message,
            });
            result3 && this.emit(`pencilInferenceBudgetExceeded`);
            let value5 = result.modelID ?? this.defaultModel;
            if (value5) {
              let agentType = pn(value5).agentType,
                value6 =
                  agentType === `claude`
                    ? this.agentConfig.claude.loginType
                    : agentType === `codex`
                      ? this.agentConfig.codex.loginType
                      : void 0;
              value6 &&
                on(value6) &&
                this.statusManager.check(agentType, {
                  force: true,
                });
            }
          } else
            arg2.content.reason === `finished`
              ? value.thinking
                ? (BE(result, value2),
                  arg2.content.response &&
                    RE(result, {
                      id: crypto.randomUUID(),
                      role: `assistant`,
                      text: arg2.content.response,
                      createdAt: Date.now(),
                      status: `final`,
                    }))
                : BE(result, value2, {
                    ...(arg2.content.response && arg2.content.response !== ``
                      ? {
                          text: arg2.content.response,
                        }
                      : {}),
                  })
              : BE(result, value2);
          let value3 = arg2.content.reason === `stopped` ? result.runningUsage : arg2.content.usage,
            result2 = this.finishRun(arg1, result, arg2.content.reason, value3);
          value3 &&
            Vwt(
              result,
              result2 === void 0
                ? value3
                : {
                    ...value3,
                    durationMs: result2,
                  },
              arg2.content.reason === `stopped` ? void 0 : arg2.content.feedback,
            );
          result.runningUsage = void 0;
          result.isRunning = false;
          this.releaseTempFiles(result);
          this.sceneManager?.agentCursors.markEnd(arg1);
          let value4 = result.parentConversationId ?? arg1;
          !result.parentConversationId &&
            arg2.content.reason !== `finished` &&
            ((result.remainingDesigns = void 0),
            (result.iterationAgentMultiplier = void 0),
            (result.iterationParallelAgentProfiles = void 0),
            (result.iterationMode = void 0));
          this.emitChange();
          this.saveConversation(arg1);
          (arg2.content.reason === `finished` && this.tryIterate(value4)) ||
            (this.tryResetParallelAgentMultiplier(value4),
            this.tryFlushQueue(value4),
            this.tryNotify(value4));
          break;
        }
        case `message-start`:
          if (arg2.source !== `assistant`) break;
          (VE(result),
            RE(result, {
              id: crypto.randomUUID(),
              role: `assistant`,
              text: arg2.text,
              createdAt: Date.now(),
              status: `streaming`,
            }),
            this.emitChange());
          break;
        case `message`: {
          if (arg2.source !== `assistant`) break;
          let result2 = result.messages.findLastIndex(
            (arg12) => arg12.role === `assistant` && !arg12.thinking && !arg12.permissionRequest,
          );
          result2 >= 0
            ? LE(result, result2, {
                text: arg2.text,
              })
            : (Hwt(result),
              RE(result, {
                id: crypto.randomUUID(),
                role: `assistant`,
                text: arg2.text,
                createdAt: Date.now(),
                status: `streaming`,
              }));
          this.emitChange({
            historyChanged: result2 < 0,
          });
          break;
        }
        case `thinking-start`:
          (VE(result),
            RE(result, {
              id: crypto.randomUUID(),
              role: `assistant`,
              text: arg2.text,
              thinking: true,
              createdAt: Date.now(),
              status: `streaming`,
            }),
            this.emitChange());
          break;
        case `thinking`: {
          let result2 = result.messages.findLastIndex(
            (arg12) => arg12.role === `assistant` && arg12.thinking,
          );
          result2 >= 0
            ? LE(result, result2, {
                text: arg2.text,
              })
            : RE(result, {
                id: crypto.randomUUID(),
                role: `assistant`,
                text: arg2.text,
                thinking: true,
                createdAt: Date.now(),
                status: `streaming`,
              });
          this.emitChange({
            historyChanged: result2 < 0,
          });
          break;
        }
        case `tool-use-start`: {
          let result2 = this.runStats.get(arg1);
          result2 && result2.toolCalls++;
          VE(result);
          RE(result, {
            id: arg2.id,
            role: `tool`,
            text: ``,
            createdAt: Date.now(),
            status: `streaming`,
            toolUse: {
              name: arg2.name,
              toolUseId: arg2.id,
            },
          });
          this.emitChange();
          break;
        }
        case `tool-use`: {
          let value = mn(arg2.name)?.toLowerCase() ?? ``,
            value2 = value === `askuserquestion` || value === `ask_user_question`;
          if (
            (value2 &&
              this.ipc.request(`agent-stop`, {
                conversationId: arg1,
              }),
            arg2.streaming)
          ) {
            let result2 = result.messages.findLastIndex((arg12) => arg12.id === arg2.id);
            if (result2 >= 0) {
              let value3 = result.messages[result2];
              LE(result, result2, {
                status: `final`,
                toolUse: {
                  ...value3.toolUse,
                  name: arg2.name,
                  input: Bwt(value3.toolUse?.input, arg2.input),
                },
              });
              this.emitChange({
                historyChanged: false,
              });
              break;
            }
          }
          for (let value3 = result.messages.length - 1; value3 >= 0; value3--) {
            let value4 = result.messages[value3];
            value4.id === arg2.id
              ? Iwt(result, value3)
              : value4.status === `streaming` && BE(result, value3);
          }
          RE(result, {
            id: arg2.id || crypto.randomUUID(),
            role: `tool`,
            text: ``,
            createdAt: Date.now(),
            status: `final`,
            toolUse: {
              name: arg2.name,
              input: arg2.input,
              toolUseId: arg2.id,
            },
          });
          value2 && ((result.isRunning = false), this.sceneManager?.agentCursors.markEnd(arg1));
          this.emitChange();
          break;
        }
        case `tool-result`: {
          let result2 = result.messages.findIndex(
            (item) =>
              item.role === `tool` &&
              !!item.toolUse &&
              (item.toolUse.toolUseId === arg2.id || item.id === arg2.id),
          );
          result2 < 0 &&
            (result2 = result.messages.findLastIndex(
              (arg12) => arg12.role === `tool` && !!arg12.toolUse && !arg12.toolUse.output,
            ));
          result2 >= 0 &&
            zwt(result, result2, {
              output: arg2.output,
              isError: !arg2.success,
            });
          this.emitChange({
            historyChanged: false,
          });
          break;
        }
      }
  }
  async loadConversations() {
    await this.migrateConversationsFromLocalStorage();
    let items = [],
      value,
      value2;
    try {
      value = await this.ipc.request(`chat-active-conversation`);
      value2 = await this.loadActiveConversation(value);
      value2 &&
        (this.conversations.set(value2.id, value2),
        (this.isLoadingConversations = false),
        this.selectConversation(value2.id));
      let value3;
      do {
        let value4 = await this.ipc.request(`chat-conversations`, {
          cursor: value3,
        });
        for (let value5 of value4.items) items.push(this.conversationFromRecord(value5));
        value3 = value4.nextCursor;
      } while (value3 != null);
    } catch (error) {
      managerLogger.error(`[ChatManager] Failed to load conversations:`, error);
      v2(error);
      _x.error(
        j4().formatMessage({
          id: `chat.toast.historyLoadFailed`,
          defaultMessage: `Couldn't load your chat history.`,
        }),
      );
    }
    items.sort((left, right) => right.lastUpdatedAt - left.lastUpdatedAt);
    for (let value3 of items)
      this.conversations.has(value3.id) || this.conversations.set(value3.id, value3);
    if (value2) {
      for (let value3 of items)
        value3.history.state === FE.Unloaded &&
          this.isDescendantOf(value3, this.activeConversationId) &&
          this.loadMessages(value3.id);
      this.emitChange();
    } else {
      if (value == null || !this.conversations.has(value)) {
        let result = this.createNewConversation(value);
        this.conversations.set(result.id, result);
        value = result.id;
      }
      this.isLoadingConversations = false;
      this.selectConversation(value);
    }
  }
  async loadActiveConversation(arg1) {
    if (arg1 == null) return this.createNewConversation(void 0);
    try {
      let value = await this.ipc.request(`chat-conversation`, {
        conversationId: arg1,
      });
      return value ? this.conversationFromRecord(value) : this.createNewConversation(arg1);
    } catch (error) {
      managerLogger.warn(`[ChatManager] Failed to read the active conversation:`, error);
      return;
    }
  }
  conversationFromRecord(arg1) {
    let result = this.parseConversation(arg1.data);
    result.id = arg1.id;
    result.title = arg1.title;
    result.parentConversationId = arg1.parentConversationId;
    result.startingFile = arg1.startingFile;
    result.history.state = FE.Unloaded;
    result.history.storedCount = arg1.messageCount;
    result.history.nextSeq = arg1.nextSeq;
    result.modelID &&= nn(result.modelID);
    result.pendingModelID &&= nn(result.pendingModelID);
    result.profile.modelID && (result.profile.modelID = nn(result.profile.modelID));
    return result;
  }
  async showStoredConversation(arg1) {
    if (!this.isLoadingConversations) {
      if (!this.conversations.has(arg1)) {
        let value;
        try {
          value = await this.ipc.request(`chat-conversation`, {
            conversationId: arg1,
          });
        } catch (error) {
          managerLogger.error(`[ChatManager] Failed to read a conversation:`, error);
          v2(error);
          return;
        }
        if (value == null) return;
        this.conversations.has(arg1) || this.conversations.set(arg1, this.conversationFromRecord(value));
      }
      this.selectConversation(arg1);
    }
  }
  async saveConversation(arg1) {
    let result = this.conversationsBeingSaved.get(arg1);
    if (result) return (this.conversationsNeedSaving.add(arg1), result);
    result = this.saveConversationImpl(arg1);
    this.conversationsBeingSaved.set(arg1, result);
    await result;
    this.conversationsBeingSaved.delete(arg1);
  }
  async saveConversationImpl(arg1) {
    do {
      this.conversationsNeedSaving.delete(arg1);
      let result = this.conversations.get(arg1);
      if (result == null) return;
      try {
        await this.writeConversation(result);
      } catch (error) {
        managerLogger.error(`[ChatManager] Failed to persist conversation ${arg1}:`, error);
        v2(error);
      }
    } while (this.conversationsNeedSaving.has(arg1));
  }
  async writeConversation(arg1) {
    if (zE(arg1) === 0) return;
    let options = {
        conversation: {
          id: arg1.id,
          title: arg1.title,
          parentConversationId: arg1.parentConversationId,
          updatedAt: Date.now(),
          data: cTt(arg1),
        },
        upsert: [],
        remove: [],
        bindings: this.executeState.serializeBindings(arg1.id),
      },
      dirty = arg1.history.dirty;
    for (let value of dirty) {
      let result = Rwt(arg1, value);
      if (result === -1) {
        options.remove.push(value);
        dirty.delete(value);
        continue;
      }
      let value2 = arg1.messages[result];
      value2.status !== `streaming` &&
        (value2.unavailable ??
          (value2.permissionRequest || value2.agentError
            ? options.remove.push(value)
            : options.upsert.push({
                seq: value,
                json: sTt(value2),
              })),
        dirty.delete(value));
    }
    try {
      let value = await this.ipc.request(`chat-save`, options);
      arg1.startingFile == null && value != null && ((arg1.startingFile = value), this.emitChange());
    } catch (error) {
      for (let value of options.upsert) dirty.add(value.seq);
      for (let value of options.remove) dirty.add(value);
      throw error;
    }
    for (let { seq } of options.upsert) {
      if (dirty.has(seq)) continue;
      let result = Rwt(arg1, seq);
      if (result === -1) continue;
      let value = arg1.messages[result];
      if (value.files != null) {
        let items = [];
        for (let number = 0; number < value.files.length; number++)
          items.push(
            _i(value.files[number], {
              conversationId: arg1.id,
              seq,
              kind: fi.File,
              index: number,
            }),
          );
        value.files = items;
      }
      let { toolUse } = value,
        result2 = yi(toolUse?.output);
      toolUse != null &&
        result2.some((item) => item.data !== ``) &&
        ((value.toolUse = {
          ...toolUse,
          output: oTt(toolUse.output),
        }),
        (result2 = yi(value.toolUse.output)));
      for (let number = 0; number < result2.length; number++)
        result2[number].data !== `` &&
          ((result2[number].data = ``),
          (result2[number].chatImage = {
            conversationId: arg1.id,
            seq,
            kind: fi.ToolOutputImage,
            index: number,
          }));
    }
  }
  async deleteConversation(arg1) {
    let result = this.conversations.get(arg1);
    if (result != null) {
      this.releaseTempFiles(result);
      let items = [];
      for (let value of result.queuedMessages)
        for (let value2 of value.files ?? []) {
          let result2 = gn(value2);
          result2 != null && items.push(result2);
        }
      items.length > 0 &&
        this.ipc.notify(`cleanup-temp-files`, {
          paths: items,
        });
    }
    this.conversations.delete(arg1);
    this.executeState.forget(arg1);
    this.conversationsNeedSaving.delete(arg1);
    await this.conversationsBeingSaved.get(arg1);
    try {
      await this.ipc.request(`chat-delete`, {
        conversationId: arg1,
      });
    } catch (error) {
      managerLogger.error(`[ChatManager] Failed to delete conversation ${arg1}:`, error);
      v2(error);
    }
  }
  async loadMessages(arg1) {
    let result = this.conversationsBeingLoaded.get(arg1);
    if (result) return result;
    let result2 = this.conversations.get(arg1);
    if (result2 == null) return;
    let items = [result2],
      value;
    switch (result2.history.state) {
      case FE.Unloaded:
      case FE.Failed:
        for (let value2 of this.conversations.values())
          value2 !== result2 &&
            value2.history.state !== FE.Loaded &&
            !this.conversationsBeingLoaded.has(value2.id) &&
            this.isDescendantOf(value2, arg1) &&
            items.push(value2);
        value = this.loadFirstPages(items);
        break;
      case FE.Loaded: {
        let olderCursor = result2.history.olderCursor;
        if (olderCursor == null) return;
        value = this.loadOlderPage(result2, olderCursor);
        break;
      }
      default: {
        let state = result2.history.state;
        throw Error(`Unknown load state ${state}`);
      }
    }
    for (let value2 of items) this.conversationsBeingLoaded.set(value2.id, value);
    try {
      await value;
    } finally {
      for (let value2 of items) this.conversationsBeingLoaded.delete(value2.id);
      this.emitChange();
    }
    if (result2.history.state === FE.Loaded) for (let value2 of items) this.tryFlushQueue(value2.id);
  }
  isDescendantOf(arg1, arg2) {
    let parentConversationId = arg1.parentConversationId;
    for (let number = 0; parentConversationId != null && number < this.conversations.size; number++) {
      if (parentConversationId === arg2) return true;
      parentConversationId = this.conversations.get(parentConversationId)?.parentConversationId;
    }
    return false;
  }
  loadMessageData(arg1) {
    return this.ipc.request(`chat-message-data`, arg1);
  }
  async loadFirstPages(arg1) {
    let items = [];
    for (let { id: id2 } of arg1)
      items.push(
        Promise.all([
          this.ipc.request(`chat-messages`, {
            conversationId: id2,
          }),
          this.ipc.request(`chat-conversation`, {
            conversationId: id2,
          }),
        ]),
      );
    let value;
    try {
      value = await Promise.all(items);
    } catch (error) {
      managerLogger.error(`[ChatManager] Failed to load conversation:`, error);
      v2(error);
      _x.error(
        j4().formatMessage({
          id: `chat.toast.conversationLoadFailed`,
          defaultMessage: `Couldn't load this chat.`,
        }),
      );
      for (let value2 of arg1) value2.history.state = FE.Failed;
      return;
    }
    for (let number = 0; number < arg1.length; number++) {
      let value2 = arg1[number];
      if (this.conversations.get(value2.id) !== value2) continue;
      let [value3, value4] = value[number];
      if (
        (this.prependPage(value2, value3),
        (value2.history.state = FE.Loaded),
        value4 != null &&
          ((value2.history.storedUsage = value4.usage),
          (value2.history.usageBaseSeq = value4.nextSeq),
          value4.bindings !== void 0))
      )
        try {
          this.executeState.restoreBindings({
            [value2.id]: JSON.parse(value4.bindings),
          });
        } catch (error) {
          managerLogger.error(`[ChatManager] Failed to read bindings of ${value2.id}:`, error);
          v2(error);
        }
    }
  }
  async loadOlderPage(arg1, arg2) {
    let value;
    try {
      value = await this.ipc.request(`chat-messages`, {
        conversationId: arg1.id,
        cursor: arg2,
      });
    } catch (error) {
      managerLogger.error(`[ChatManager] Failed to load earlier messages:`, error);
      v2(error);
      _x.error(
        j4().formatMessage({
          id: `chat.toast.earlierMessagesLoadFailed`,
          defaultMessage: `Couldn't load earlier messages.`,
        }),
      );
      return;
    }
    this.conversations.get(arg1.id) === arg1 && this.prependPage(arg1, value);
  }
  prependPage(arg1, arg2) {
    let items = [];
    for (let value of arg2.items) {
      let value2;
      try {
        value2 = JSON.parse(value.json);
      } catch (error) {
        managerLogger.error(`[ChatManager] Failed to read message ${arg1.id}/${value.seq}:`, error);
        value2 = vi(value.seq, ci.Unreadable);
      }
      value2.seq = value.seq;
      value2.status = `final`;
      items.push(value2);
    }
    for (let value of arg1.messages) items.push(value);
    arg1.messages = items;
    arg1.messageTotals = void 0;
    arg1.history.olderCursor = arg2.nextCursor;
    arg1.history.storedCount =
      arg2.nextCursor == null ? 0 : Math.max(0, arg1.history.storedCount - arg2.items.length);
  }
  parseConversation(arg1) {
    let { name, color, messages, ...rest } = arg1,
      value = arg1.profile ?? {
        name: typeof name == `string` ? name : HE.name,
        color: Array.isArray(color) ? color : HE.color,
      },
      options = {
        ...rest,
        profile: value,
        isRunning: false,
        queuedMessages: [],
        pendingPermissionResolvers: new Map(),
        messages: [],
        history: Lwt(),
      };
    for (let value2 of arg1.messages ?? []) ((value2.status = `final`), RE(options, value2));
    return options;
  }
  async migrateConversationsFromLocalStorage() {
    if (this.storage.getItem(Pwt) !== `true`)
      try {
        let item = this.storage.getItem(Nwt);
        if (!item) return;
        let result = JSON.parse(item);
        if (
          typeof result != `object` ||
          !result ||
          !Array.isArray(result.conversations) ||
          result.conversations.length === 0
        )
          return;
        this.executeState.restoreBindings(result.bindings);
        for (let value of result.conversations) {
          let result2 = this.parseConversation(value);
          this.conversations.has(result2.id) ||
            (await this.writeConversation(result2), this.executeState.forget(result2.id));
        }
        this.storage.setItem(Pwt, `true`);
        this.storage.removeItem ? this.storage.removeItem(Nwt) : this.storage.setItem(Nwt, ``);
      } catch (error) {
        managerLogger.error(`[ChatManager] Failed to migrate conversations:`, error);
      }
  }
};
function oTt(arg1) {
  if (typeof arg1 != `object` || !arg1) return arg1;
  if (Array.isArray(arg1)) return arg1.map(oTt);
  let options = {};
  for (let value in arg1) options[value] = oTt(arg1[value]);
  return options;
}

function sTt(arg1) {
  let { status, estimate, seq, ...rest } = arg1;
  return JSON.stringify(rest);
}

function cTt(arg1) {
  let {
    id: id2,
    title,
    parentConversationId,
    messages,
    history,
    isRunning,
    queuedMessages,
    pendingPermissionResolvers,
    remainingDesigns,
    iterationAgentMultiplier,
    iterationParallelAgentProfiles,
    parallelAgentProfiles,
    prompt: prompt2,
    files,
    iterationMode,
    runningUsage,
    messageTotals,
    startingFile,
    ...rest
  } = arg1;
  return {
    ...rest,
    isRunning: false,
  };
}

var lTt = 10;
function pagesCssGuide() {
  return [
    `- The interactive page preview turns each top-level frame on a document page into an HTML page. The frame name is the page title.`,
    `- \`Pages()\` in execute lists the document pages. Add a page with \`Insert("root", { type: "page", name: "Page 2" })\`.`,
    `- Every node can carry interactive CSS in \`metadata\`: \`Update(id, { metadata: { type: "canvas-css", css: "[data-name=\"Button\"]:hover { transform: scale(1.05); }", class: "oc-hover-lift", goto: "Contact" } })\`.`,
    `- \`metadata.css\` is added to the HTML page as written. Use \`[data-name="Name"]\` selectors, pseudo-classes like \`:hover\`, transitions and \`@keyframes\`.`,
    `- \`metadata.class\` (optional) picks one built-in animation class: oc-hover-lift, oc-hover-glow, oc-press, oc-fade-in, oc-slide-up, oc-pop-in, oc-pulse, oc-float, oc-spin.`,
    `- \`metadata.goto\` (optional) is the name of a top-level frame. Clicking the element in the HTML page preview opens that frame's page.`,
    `- Keep \`metadata.type\` as "canvas-css". The CSS & Animation section in the inspector edits the same fields.`,
  ];
}
function uTt(arg1) {
  return fTt(
    `# Editor State`,
    arg1.isBrowserSupported
      ? [
          `Use your best judgement based on the app state whether the user task relates to the canvas, the browser or both.`,
        ]
      : [],
    [
      {
        title: `Canvas Editor`,
        lines: pTt(arg1),
      },
      {
        title: `Pages & CSS`,
        lines: pagesCssGuide(),
      },
      {
        title: `Browser Sidebar`,
        lines: gTt(arg1),
      },
      {
        title: `Account`,
        lines: vTt(arg1),
      },
      {
        title: `Capabilities`,
        lines: yTt(arg1),
      },
    ],
  );
}

function dTt(arg1) {
  return fTt(
    `# Editor State Update`,
    [],
    [
      {
        title: `Canvas Editor`,
        lines: mTt(arg1),
      },
      {
        title: `Pages & CSS`,
        lines: pagesCssGuide(),
      },
      {
        title: `Browser Sidebar`,
        lines: _Tt(arg1),
      },
    ],
  );
}

function fTt(arg1, arg2, arg3) {
  return [
    arg1,
    ...arg2,
    ...arg3
      .filter((item) => item.lines.length > 0)
      .map((item) =>
        [`## ${item.title}`, ...item.lines].join(`
`),
      ),
  ].join(`

`);
}

function pTt({ fileURI, isCanvasOpen, sceneManager, isBrowserSupported }) {
  return fileURI == null
    ? hTt(isBrowserSupported)
    : !isCanvasOpen || sceneManager == null
      ? [`- The canvas editor currently is closed in the app.`]
      : [
          `- Currently active canvas editor URI: \`${fileURI.toString()}\``,
          `- Pages: ${bTt(sceneManager)}`,
          `- Selected nodes on the active page: ${STt(sceneManager)}`,
          `- Top-level nodes of the active page: ${CTt(sceneManager)}`,
          `- Reusable components: ${TTt(sceneManager)}`,
        ];
}

function mTt({ fileURI, isCanvasOpen, sceneManager }) {
  return fileURI == null
    ? [`- No document is open.`]
    : !isCanvasOpen || sceneManager == null
      ? [`- The canvas editor currently is closed in the app.`]
      : [
          `- Active page: ${xTt(sceneManager.activePage)}`,
          `- Selected nodes on the active page: ${STt(sceneManager)}`,
        ];
}

function hTt(arg1) {
  let value = arg1 ? ", and the `browser` tool opens the browser sidebar" : ``,
    value2 = arg1
      ? [
          `  - "browser": the task only works with websites, like browsing, researching or testing a page, and puts nothing on the canvas.`,
        ]
      : [];
  return [
    `- No document is open. This is a chat without a canvas, and there is nothing to read or select yet.`,
    `- On the first message \`start_task\` decides what happens next through \`type\`. Later, \`open_canvas\` opens a canvas with "new" or "existing" once the task needs one${value}.`,
    "- The `type` of `start_task`:",
    '  - "new": the task designs something. A new document opens on the canvas next to this chat. Name it with `canvasName`.',
    '  - "existing": the user named a .pen document to work on. Pass its URI as `canvasUri`.',
    ...value2,
    `  - "chat": the task needs no canvas${arg1 ? ` or browser` : ``}. Don't call the canvas tools then.`,
  ];
}

function gTt(arg1) {
  return arg1.isBrowserSupported
    ? [
        ..._Tt(arg1),
        `- To drive a canvas browser directly, pass its node id as "nodeId" on every browser tool call.`,
      ]
    : [];
}

function _Tt({ isBrowserSupported, isBrowserOpen, browserManager }) {
  if (!isBrowserSupported) return [];
  if (!isBrowserOpen) return [`- The browser sidebar is closed.`];
  let value = browserManager?.sidebarState();
  return [
    `- Currently loaded URL: \`${value != null && value.url !== `` ? value.url : `no URL loaded in the browser`}\``,
    `- Selected element path in the browser: ${DTt(value?.pick)}`,
  ];
}

function vTt({ isSignedIn }) {
  return [`- Signed in to OpenCanvas: ${isSignedIn ? `yes` : `no`}`];
}

function yTt({ isSignedIn, shouldAgentMakeImages }) {
  return shouldAgentMakeImages
    ? [`- Generate: unavailable. Create images with your own tools instead.`]
    : isSignedIn
      ? []
      : [
          `- Generate: unavailable until the user signs in to OpenCanvas. Create images with your own tools instead.`,
        ];
}

function bTt(arg1) {
  return arg1.documentManager.document.pages
    .map((item) => {
      let value = item === arg1.activePage ? ` [active]` : ``;
      return `${xTt(item)}${value}`;
    })
    .join(`, `);
}

function xTt(arg1) {
  let name = arg1.properties.resolved.name,
    value = name != null && name !== `` ? `: ${name}` : ``;
  return `\`${arg1.id}\`${value}`;
}

function STt(arg1) {
  let items = [...arg1.selectionManager.selectedNodes];
  return items.length === 0
    ? `No nodes are selected`
    : items
        .map((item) => {
          let name = item.properties.name,
            value = name != null && name !== `` ? `: ${name}` : ``;
          return `\`${item.id}\` (${item.type})${value}`;
        })
        .join(`, `);
}

function CTt(arg1) {
  let children = arg1.activePage.children;
  if (children.length === 0) return `The page is empty (no top-level nodes)`;
  arg1.scenegraph.updateLayout();
  let items = [],
    items2 = [];
  for (let value of children)
    arg1.camera.bounds.intersects(value.getWorldBounds()) ? items.push(value) : items2.push(value);
  let result = [
    ...items.map((item) => wTt(item, true)),
    ...items2.map((item) => wTt(item, false)),
  ].slice(0, lTt);
  children.length > lTt && result.push(`... +${children.length - lTt} others`);
  return result.join(`, `);
}

function wTt(arg1, arg2) {
  let name = arg1.properties.name,
    value = name != null && name !== `` ? name : arg1.id,
    value2 = arg2 ? `user visible` : `outside viewport`;
  return `\`${arg1.id}\` (${arg1.type}): ${value} [${value2}]`;
}

function TTt(arg1) {
  let number = 0;
  for (let value of arg1.documentManager.documents.values())
    value.isValid() && (number += ETt(value.rootNode));
  return number;
}

function ETt(arg1) {
  let value = +!!arg1.reusable;
  for (let value2 of arg1.children) value += ETt(value2);
  return value;
}

function DTt(arg1) {
  if (arg1 == null) return `no element selected in the browser`;
  let { element } = arg1;
  return `\`${arg1.path.length > 0 ? arg1.path.map((item) => (item.componentName == null ? item.label : `${item.componentName} · ${item.label}`)).join(` > `) : (element.label ?? element.tag)}\`${element.componentName == null ? `` : ` (component name: \`${element.componentName}\`)`}`;
}

var OTt = class {
  constructor() {
    this.bindings = new Map();
    this.failedSources = new Map();
  }
  forget(arg1) {
    this.bindings.delete(arg1);
    for (let [value, value2] of this.failedSources)
      value2.agentId === arg1 && this.failedSources.delete(value);
  }
  serializeBindings(arg1) {
    let result = this.bindings.get(arg1);
    if (result != null) return JSON.stringify(Object.fromEntries(result));
  }
  restoreBindings(arg1) {
    if (typeof arg1 == `object` && arg1)
      for (let [value, value2] of Object.entries(arg1))
        typeof value2 == `object` &&
          value2 &&
          (this.bindings.has(value) || this.bindings.set(value, new Map(Object.entries(value2))));
  }
};
var kTt = [`👍`, `❤️`, `👀`, `✅`];
var ATt = [`image/png`, `image/jpeg`, `image/webp`, `image/gif`];
var jTt = 0xa00000;
var MTt = 8192;
var WE = j9(`type`, [
  k9({
    type: P9(`document`),
    position: k9({
      x: w9(),
      y: w9(),
    }),
  }),
  k9({
    type: P9(`node`),
    objectId: v9().trim().min(1).max(128),
    anchor: k9({
      x: w9(),
      y: w9(),
    }),
  }),
]);
var NTt = k9({
  displayName: v9().min(1).max(64),
  userId: S9().optional(),
  email: b9().optional(),
  provider: v9().min(1).optional(),
});
var PTt = k9({
  id: S9(),
  emoji: N9(kTt),
  author: NTt,
  createdAt: v9(),
});
var FTt = j9(`type`, [
  k9({
    id: S9(),
    type: P9(`image`),
    status: N9([`uploading`, `ready`, `failed`]),
    mimeType: v9(),
    size: w9().int().nonnegative().optional(),
    width: w9().int().positive().optional(),
    height: w9().int().positive().optional(),
    createdAt: v9(),
  }),
]);
var GE = k9({
  id: S9(),
  body: v9(),
  author: NTt,
  createdAt: v9(),
  deletedAt: v9().optional(),
  reactions: O9(PTt),
  references: O9(FTt).default([]),
});
var KE = k9({
  id: S9(),
  shareVersion: w9().int().nonnegative(),
  target: WE,
  status: N9([`open`, `resolved`, `archived`]),
  kind: N9([`comment`]),
  createdAt: v9(),
  updatedAt: v9(),
  comments: O9(GE),
});
var ITt = k9({
  threads: O9(KE),
});
var qE = v9().trim().min(16).max(128);
var JE = v9().trim().min(1).max(64);
var YE = v9().trim().min(1).max(5e3);
var XE = v9().trim().min(16).max(128);
var ZE = O9(S9()).max(8);
var LTt = {
  draftToken: XE,
  contentType: N9(ATt),
  size: w9().int().positive().max(jTt),
  width: w9().int().positive().max(MTt).optional(),
  height: w9().int().positive().max(MTt).optional(),
  fileName: v9().trim().min(1).max(255).optional(),
};
var QE = k9({
  reference: FTt,
  upload: k9({
    kind: P9(`signed-put`),
    url: v9(),
    headers: M9(v9().min(1), v9().min(1)),
  }),
});
var $E = k9({
  reference: FTt,
});
var RTt = k9({
  url: v9(),
});
var zTt = {
  method: `GET`,
  path: `/s/:token/comments`,
  pathParams: k9({
    token: v9().min(1),
  }),
  responseSchema: ITt,
  bodySchema: E9().optional(),
};
var BTt = {
  method: `POST`,
  path: `/s/:token/comments`,
  pathParams: k9({
    token: v9().min(1),
  }),
  bodySchema: k9({
    target: WE,
    body: YE,
    displayName: JE,
    authorToken: qE,
    shareVersion: w9().int().positive().optional(),
    referenceIds: ZE.optional(),
    draftToken: XE.optional(),
  }),
  responseSchema: KE,
};
var VTt = {
  method: `POST`,
  path: `/s/:token/comments/:threadId`,
  pathParams: k9({
    token: v9().min(1),
    threadId: S9(),
  }),
  bodySchema: k9({
    body: YE,
    displayName: JE,
    authorToken: qE,
    referenceIds: ZE.optional(),
    draftToken: XE.optional(),
  }),
  responseSchema: GE,
};
(k9({
  token: v9().min(1),
  threadId: S9(),
}),
  k9({
    commentId: S9(),
    emoji: N9(kTt),
    displayName: JE,
    authorToken: qE,
  }),
  k9({
    reaction: PTt.optional(),
    removed: T9(),
  }));
var HTt = {
  method: `GET`,
  path: `/api/share/comments`,
  queryParams: k9({
    shareId: S9().optional(),
    fileToken: S9().optional(),
  }).refine((arg1) => (arg1.shareId !== void 0) != (arg1.fileToken !== void 0), {
    message: `Exactly one of shareId or fileToken is required`,
  }),
  responseSchema: ITt,
  bodySchema: E9().optional(),
};
var UTt = {
  method: `POST`,
  path: `/api/share/comments`,
  bodySchema: k9({
    target: WE,
    body: YE,
    displayName: JE.optional(),
    shareId: S9().optional(),
    fileToken: S9().optional(),
    shareVersion: w9().int().nonnegative().optional(),
    referenceIds: ZE.optional(),
    draftToken: XE.optional(),
  }).refine((arg1) => (arg1.shareId !== void 0) != (arg1.fileToken !== void 0), {
    message: `Exactly one of shareId or fileToken is required`,
  }),
  responseSchema: KE,
};
var WTt = {
  method: `POST`,
  path: `/api/share/comments/:threadId`,
  pathParams: k9({
    threadId: S9(),
  }),
  bodySchema: k9({
    body: YE,
    displayName: JE.optional(),
    referenceIds: ZE.optional(),
    draftToken: XE.optional(),
  }),
  responseSchema: GE,
};
var GTt = {
  method: `POST`,
  path: `/s/:token/references`,
  pathParams: k9({
    token: v9().min(1),
  }),
  bodySchema: k9({
    ...LTt,
    authorToken: qE,
  }),
  responseSchema: QE,
};
var KTt = {
  method: `POST`,
  path: `/s/:token/references/:referenceId/complete`,
  pathParams: k9({
    token: v9().min(1),
    referenceId: S9(),
  }),
  bodySchema: k9({
    draftToken: XE,
  }),
  responseSchema: $E,
};
var qTt = {
  method: `DELETE`,
  path: `/s/:token/references/:referenceId`,
  pathParams: k9({
    token: v9().min(1),
    referenceId: S9(),
  }),
  bodySchema: k9({
    draftToken: XE,
  }),
  responseSchema: k9({
    deleted: P9(true),
  }),
};
var JTt = {
  method: `POST`,
  path: `/api/share/comments/references`,
  bodySchema: k9({
    ...LTt,
    shareId: S9().optional(),
    fileToken: S9().optional(),
  }).refine((arg1) => (arg1.shareId !== void 0) != (arg1.fileToken !== void 0), {
    message: `Exactly one of shareId or fileToken is required`,
  }),
  responseSchema: QE,
};
var YTt = {
  method: `POST`,
  path: `/api/share/comments/references/:referenceId/complete`,
  pathParams: k9({
    referenceId: S9(),
  }),
  bodySchema: k9({
    draftToken: XE,
  }),
  responseSchema: $E,
};
var XTt = {
  method: `DELETE`,
  path: `/api/share/comments/references/:referenceId`,
  pathParams: k9({
    referenceId: S9(),
  }),
  bodySchema: k9({
    draftToken: XE,
  }),
  responseSchema: k9({
    deleted: P9(true),
  }),
};
var ZTt = {
  method: `GET`,
  path: `/api/share/comments/references/:referenceId`,
  pathParams: k9({
    referenceId: S9(),
  }),
  queryParams: k9({
    format: P9(`url`).optional(),
    size: w9().int().positive().optional(),
  }),
  responseSchema: RTt,
  bodySchema: E9().optional(),
};
var QTt = {
  method: `PATCH`,
  path: `/api/share/comments/:threadId`,
  pathParams: k9({
    threadId: S9(),
  }),
  bodySchema: k9({
    status: N9([`open`, `resolved`, `archived`]),
  }),
  responseSchema: KE,
};
var $Tt = {
  method: `PATCH`,
  path: `/api/share/comments/:threadId/target`,
  pathParams: k9({
    threadId: S9(),
  }),
  bodySchema: k9({
    target: WE,
  }),
  responseSchema: KE,
};
var eEt = {
  method: `PATCH`,
  path: `/s/:token/comments/:threadId/target`,
  pathParams: k9({
    token: v9().min(1),
    threadId: S9(),
  }),
  bodySchema: k9({
    target: WE,
    displayName: JE,
    authorToken: qE,
  }),
  responseSchema: KE,
};
(k9({
  threadId: S9(),
}),
  k9({
    commentId: S9(),
    emoji: N9(kTt),
    displayName: JE.optional(),
  }),
  k9({
    reaction: PTt.optional(),
    removed: T9(),
  }),
  k9({
    commentId: S9(),
  }),
  k9({
    deleted: P9(true),
  }),
  E9().optional());
var eD = k9({
  id: S9(),
});
var tEt = {
  displayName: JE.optional(),
  authorToken: qE.optional(),
};
var nEt = {
  method: `GET`,
  path: `/api/cloud-docs/:id/comments`,
  pathParams: eD,
  responseSchema: ITt,
  bodySchema: E9().optional(),
};
var rEt = {
  method: `POST`,
  path: `/api/cloud-docs/:id/comments`,
  pathParams: eD,
  bodySchema: k9({
    target: WE,
    body: YE,
    ...tEt,
    referenceIds: ZE.optional(),
    draftToken: XE.optional(),
  }),
  responseSchema: KE,
};
var iEt = {
  method: `POST`,
  path: `/api/cloud-docs/:id/comments/:threadId`,
  pathParams: eD.extend({
    threadId: S9(),
  }),
  bodySchema: k9({
    body: YE,
    ...tEt,
    referenceIds: ZE.optional(),
    draftToken: XE.optional(),
  }),
  responseSchema: GE,
};
var aEt = {
  method: `PATCH`,
  path: `/api/cloud-docs/:id/comments/:threadId`,
  pathParams: eD.extend({
    threadId: S9(),
  }),
  bodySchema: k9({
    status: N9([`open`, `resolved`, `archived`]),
  }),
  responseSchema: KE,
};
var oEt = {
  method: `PATCH`,
  path: `/api/cloud-docs/:id/comments/:threadId/target`,
  pathParams: eD.extend({
    threadId: S9(),
  }),
  bodySchema: k9({
    target: WE,
    authorToken: qE.optional(),
  }),
  responseSchema: KE,
};
var sEt = {
  method: `POST`,
  path: `/api/cloud-docs/:id/comments/references`,
  pathParams: eD,
  bodySchema: k9({
    ...LTt,
    authorToken: qE.optional(),
  }),
  responseSchema: QE,
};
var cEt = {
  method: `POST`,
  path: `/api/cloud-docs/:id/comments/references/:referenceId/complete`,
  pathParams: eD.extend({
    referenceId: S9(),
  }),
  bodySchema: k9({
    draftToken: XE,
  }),
  responseSchema: $E,
};
var lEt = {
  method: `DELETE`,
  path: `/api/cloud-docs/:id/comments/references/:referenceId`,
  pathParams: eD.extend({
    referenceId: S9(),
  }),
  bodySchema: k9({
    draftToken: XE,
  }),
  responseSchema: k9({
    deleted: P9(true),
  }),
};
var uEt = {
  method: `GET`,
  path: `/api/cloud-docs/:id/comments/references/:referenceId`,
  pathParams: eD.extend({
    referenceId: S9(),
  }),
  queryParams: k9({
    format: P9(`url`).optional(),
    size: w9().int().positive().optional(),
  }),
  responseSchema: RTt,
  bodySchema: E9().optional(),
};
async function tD(arg1) {
  let { api, body, config } = arg1,
    credentials = config?.credentials,
    value = `pathParams` in arg1 ? arg1.pathParams : void 0,
    value2 = `queryParams` in arg1 ? arg1.queryParams : void 0,
    value3 = `headers` in arg1 ? arg1.headers : void 0,
    result = api.bodySchema.safeParse(body);
  if (!result.success)
    throw Error(
      `Invalid request body: ${result.error.issues.map((item) => `${item.path.join(`.`)}: ${item.message}`).join(`, `)}`,
    );
  let path = api.path;
  if (`pathParams` in api && api.pathParams) {
    let pathParams = api.pathParams;
    if (!value) throw Error(`Path parameters are required but not provided`);
    let result2 = pathParams.safeParse(value);
    if (!result2.success)
      throw Error(
        `Invalid path parameters: ${result2.error.issues.map((item) => `${item.path.map(String).join(`.`)}: ${item.message}`).join(`, `)}`,
      );
    let data = result2.data;
    for (let [value8, value9] of Object.entries(data)) path = path.replace(`:${value8}`, String(value9));
    let result3 = path.match(/:[a-zA-Z0-9_]+/g);
    if (result3 && result3.length > 0) throw Error(`Missing path parameters: ${result3.join(`, `)}`);
  }
  let value4 = config?.baseUrl ?? ``,
    value5 = config?.authToken ?? ``,
    redirect = config?.redirect,
    signal = config?.signal,
    extraHeaders = config?.extraHeaders,
    value6 =
      (() => {
        if (!value4.startsWith(`http://`) && !value4.startsWith(`https://`)) return false;
        try {
          let value8 = new URL(value4);
          return value8.hostname.startsWith(`api.`) || value8.pathname.endsWith(`/api`);
        } catch {
          return false;
        }
      })() && path.startsWith(`/api`)
        ? path === `/api`
          ? `/`
          : path.replace(/^\/api(\/|$)/, `/`)
        : path,
    text = ``;
  if (`queryParams` in api && api.queryParams) {
    let queryParams = api.queryParams;
    if (!value2) throw Error(`Query parameters are required but not provided`);
    let result2 = queryParams.safeParse(value2);
    if (!result2.success)
      throw Error(
        `Invalid query parameters: ${result2.error.issues.map((item) => `${item.path.map(String).join(`.`)}: ${item.message}`).join(`, `)}`,
      );
    let data = result2.data,
      value8 = new URLSearchParams();
    for (let [value9, value10] of Object.entries(data))
      value10 !== void 0 && value8.set(value9, String(value10));
    let result3 = value8.toString();
    text = result3.length > 0 ? `?${result3}` : ``;
  }
  let text2 = `${value4}${value6}${text}`,
    value7 = `headers` in api && value3 ? value3 : {},
    options = {
      Accept: `application/json`,
      ...(!(`headers` in api) && {
        "Content-Type": `application/json`,
      }),
      ...value7,
      ...(extraHeaders ?? {}),
      ...(value5 && {
        Authorization: `Bearer ${value5}`,
      }),
    };
  return await fetch(text2, {
    method: api.method,
    headers: options,
    body: JSON.stringify(result.data),
    ...(redirect !== void 0 && {
      redirect,
    }),
    ...(signal !== void 0 && {
      signal,
    }),
    ...(credentials !== void 0 && {
      credentials,
    }),
  });
}

function nD(arg1) {
  let { issues } = arg1.error;
  return issues.length === 1
    ? issues[0].message
    : issues.map((item) => {
        let result = item.path.join(`.`);
        return result.length > 0 ? `[${result}]: ${item.message}` : item.message;
      }).join(`
`);
}

var rD = class extends Error {
  constructor(arg1, arg2) {
    super(arg1);
    this.status = arg2;
  }
};
async function iD(arg1, arg2) {
  let value = await arg1.json().catch(() => void 0);
  if (!arg1.ok)
    throw new rD(
      value && typeof value == `object` && `message` in value
        ? String(value.message)
        : `Request failed (${arg1.status})`,
      arg1.status,
    );
  let result = arg2.safeParse(value);
  if (!result.success) {
    let result2 = result.error.issues.map((item) => item.message).join(`, `);
    throw Error(`Invalid response: ${result2}`);
  }
  return result.data;
}

var dEt = N9([`snapshot`, `cloud`, `document`]);
var fEt = `A share can include at most 500 files`;
var pEt = N9([`view`, `comment`, `download`, `copy`, `edit`]);
var mEt = N9([`anyone`, `email`, `domain`, `organization`, `workspace`]);
var aD = N9([`inherit`, `explicit`]);
var oD = k9({
  id: S9().optional(),
  capability: pEt,
  ruleType: mEt,
  organizationId: S9().optional(),
  organizationName: v9().min(1).optional(),
  workspaceId: S9().optional(),
  workspaceName: v9().min(1).optional(),
  email: v9().email().optional(),
  domain: v9()
    .trim()
    .min(1)
    .regex(/^[a-z0-9.-]+\.[a-z]{2,}$/i, `Invalid domain`)
    .optional(),
});
var hEt = k9({
  mode: N9([`anyone`, `restricted`]),
  viewRules: O9(oD),
  commentRules: O9(oD),
  editRules: O9(oD).optional(),
  downloadRules: O9(oD).optional(),
  commentPolicyMode: aD,
  editPolicyMode: aD.optional(),
  downloadPolicyMode: aD,
});
N9([`google`, `microsoft`]);
var sD = v9()
  .length(64)
  .regex(/^[0-9a-f]+$/, `sha256 must be lowercase hex`);
var gEt = k9({
  path: v9().trim().min(1),
  sha256: sD,
  size: w9().int().positive(),
  contentType: v9().trim().min(1),
});
var _Et = k9({
  sha256: sD,
  size: w9().int().positive(),
  contentType: v9().trim().min(1),
});
var vEt = k9({
  sha256: sD,
  size: w9().int().positive(),
  contentType: P9(`image/png`),
});
var yEt = N9([`snapshot`, `live`]);
var bEt = {
  method: `POST`,
  path: `/api/share/start`,
  bodySchema: k9({
    rootFilePath: v9().trim().min(1),
    files: O9(gEt).min(1).max(500, fEt),
    shareId: S9().optional(),
    fileToken: S9().optional(),
    sourcePathAtShare: v9().trim().min(1).optional(),
    workspaceId: S9().optional(),
    expiresAt: F9().optional(),
    maxDownloads: w9().int().positive().optional(),
    preview: vEt.optional(),
    mode: yEt.optional(),
  }).refine((arg1) => arg1.shareId !== void 0 || arg1.fileToken !== void 0, {
    message: `fileToken is required when creating a new share link`,
  }),
  responseSchema: k9({
    workspaceId: v9(),
    shareId: v9(),
    shareToken: v9().min(1),
    shareUrl: C9(),
    versionId: S9(),
    missing: O9(sD),
    complete: T9().optional(),
    uploads: O9(
      k9({
        sha256: sD,
        signedUploadUrl: C9(),
        headers: M9(v9().min(1), v9().min(1)),
      }),
    ).optional(),
  }),
};
var xEt = {
  method: `POST`,
  path: `/api/share/sign`,
  bodySchema: k9({
    shareId: S9(),
    versionId: S9(),
    uploads: O9(_Et).max(500, fEt),
  }),
  responseSchema: k9({
    uploads: O9(
      k9({
        sha256: sD,
        signedUploadUrl: C9(),
        headers: M9(v9().min(1), v9().min(1)),
      }),
    ),
  }),
};
var SEt = {
  method: `POST`,
  path: `/api/share/finish`,
  bodySchema: k9({
    shareId: S9(),
    versionId: S9(),
    rootFilePath: v9().trim().min(1),
    files: O9(gEt).min(1).max(500, fEt),
    preview: vEt.optional(),
    mode: yEt.optional(),
  }),
  responseSchema: k9({
    workspaceId: v9(),
    shareId: v9(),
    shareToken: v9().min(1),
    versionId: v9(),
    versionNumber: w9().int().positive(),
    shareUrl: C9(),
  }),
};
(k9({
  shareId: S9(`shareId must be a valid UUID`),
}),
  k9({
    versions: O9(
      k9({
        id: S9(),
        versionNumber: w9().int().positive(),
        createdAt: v9(),
      }),
    ),
  }),
  E9().optional(),
  k9({
    version: w9().int().positive(),
    rootPath: v9().min(1),
    previewObjectId: S9().optional(),
    etag: v9().min(1).optional(),
    files: M9(
      v9(),
      k9({
        id: S9(),
        contentType: v9().min(1),
        sha256: v9().optional(),
      }),
    ),
    capabilities: k9({
      view: P9(true),
      comment: T9(),
      download: T9(),
      commentAuthRequired: T9().optional(),
      commentRestriction: N9([`membership`, `recipients`]).optional(),
      downloadAuthRequired: T9().optional(),
      downloadRestriction: N9([`membership`, `recipients`]).optional(),
      edit: T9().optional(),
      editAuthRequired: T9().optional(),
      shareId: S9().optional(),
      viewerEmail: b9().optional(),
    }).optional(),
  }),
  k9({
    url: C9(),
  }));
var CEt = {
  method: `GET`,
  path: `/api/share/status`,
  queryParams: k9({
    shareId: S9().optional(),
    fileToken: S9().optional(),
    targetWorkspaceId: S9().optional(),
    hintPath: v9().optional(),
  }).refine((arg1) => (arg1.shareId !== void 0) != (arg1.fileToken !== void 0), {
    message: `Exactly one of shareId or fileToken is required`,
  }),
  responseSchema: k9({
    shareId: v9(),
    shareToken: v9(),
    shareUrl: C9(),
    hasReadyVersion: T9(),
    kind: dEt,
    isLive: T9().optional(),
    workspaceId: v9(),
    workspaceName: v9().min(1),
    isDisabled: T9(),
    targetWorkspaceId: v9(),
    targetWorkspaceName: v9().min(1),
    workspaceMismatch: T9(),
    sourcePathAtShare: v9().optional(),
    pathMismatch: T9().optional(),
    access: hEt,
    expiresAt: F9().nullable().optional(),
    maxDownloads: w9().int().positive().nullable().optional(),
  }),
  bodySchema: E9().optional(),
};
(k9({
  shareId: S9(`shareId must be a valid UUID`),
  kind: N9([`snapshot`, `cloud`]),
}),
  k9({
    shareId: S9(),
    shareToken: v9().min(1),
    shareUrl: C9(),
    kind: dEt,
  }),
  k9({
    shareId: S9(`shareId must be a valid UUID`),
  }),
  k9({
    shareId: S9(),
    shareToken: v9().min(1),
    shareUrl: C9(),
    kind: dEt,
    capabilities: k9({
      view: P9(true),
      comment: T9(),
      download: T9(),
      edit: T9(),
      editAuthRequired: T9().optional(),
      shareId: S9().optional(),
      commentAuthRequired: T9().optional(),
      commentRestriction: N9([`membership`, `recipients`]).optional(),
      downloadAuthRequired: T9().optional(),
      downloadRestriction: N9([`membership`, `recipients`]).optional(),
      viewerEmail: b9().optional(),
    }),
  }),
  E9().optional());
var wEt = k9({
  shareId: S9(),
  shareToken: v9().min(1),
  shareUrl: C9(),
  kind: P9(`cloud`),
  name: v9().min(1),
  sourcePathAtShare: v9().optional(),
  workspaceId: S9(),
  workspaceName: v9().min(1).optional(),
  updatedAt: F9(),
  createdAt: F9(),
  role: N9([`owner`, `editor`, `viewer`]),
});
(k9({
  workspaceId: S9(`workspaceId must be a valid UUID`),
}),
  k9({
    items: O9(wEt),
  }),
  E9().optional(),
  k9({
    items: O9(wEt),
  }),
  E9().optional());
var cD = oD
  .omit({
    id: true,
    capability: true,
  })
  .extend({
    ruleType: mEt,
  });
var TEt = {
  method: `POST`,
  path: `/api/share/access`,
  bodySchema: k9({
    shareId: S9(),
    viewRules: O9(cD).max(100),
    commentPolicyMode: aD.optional(),
    commentRules: O9(cD).max(100).optional(),
    editPolicyMode: aD.optional(),
    editRules: O9(cD).max(100).optional(),
    downloadPolicyMode: aD.optional(),
    downloadRules: O9(cD).max(100).optional(),
  }).superRefine((arg1, arg2) => {
    arg1.viewRules.some((item) => item.ruleType === `anyone`) &&
      arg1.viewRules.length > 1 &&
      arg2.addIssue({
        code: `custom`,
        message: `Anyone cannot be combined with other view rules`,
        path: [`viewRules`],
      });
    arg1.viewRules.length === 0 &&
      arg1.commentPolicyMode === void 0 &&
      arg1.editPolicyMode === void 0 &&
      arg1.downloadPolicyMode === void 0 &&
      arg2.addIssue({
        code: `custom`,
        message: `Empty viewRules requires at least one capability policy mode to mark restricted access`,
        path: [`viewRules`],
      });
    arg1.commentPolicyMode === `explicit` &&
      arg1.commentRules === void 0 &&
      arg2.addIssue({
        code: `custom`,
        message: `commentRules required when commentPolicyMode is explicit`,
        path: [`commentRules`],
      });
    arg1.editPolicyMode === `explicit` &&
      arg1.editRules === void 0 &&
      arg2.addIssue({
        code: `custom`,
        message: `editRules required when editPolicyMode is explicit`,
        path: [`editRules`],
      });
    arg1.downloadPolicyMode === `explicit` &&
      arg1.downloadRules === void 0 &&
      arg2.addIssue({
        code: `custom`,
        message: `downloadRules required when downloadPolicyMode is explicit`,
        path: [`downloadRules`],
      });
  }),
  responseSchema: k9({
    access: hEt,
  }),
};
var EEt = {
  method: `POST`,
  path: `/api/share/ensure-draft`,
  bodySchema: k9({
    fileToken: S9(),
    workspaceId: S9().optional(),
    sourcePathAtShare: v9().trim().min(1).optional(),
  }),
  responseSchema: k9({
    shareId: S9(),
    status: N9([`new`, `existing`]),
  }),
};
var DEt = {
  method: `DELETE`,
  path: `/api/share`,
  bodySchema: k9({
    shareId: S9(`shareId must be a valid UUID`),
    action: N9([`disable`, `revoke`, `delete`, `delete-version`]),
    versionId: S9(`versionId must be a valid UUID`).optional(),
  }),
  responseSchema: k9({
    shareUrl: C9().optional(),
    shareToken: v9().min(1).optional(),
    disabled: P9(true).optional(),
    deletedWholeShare: T9().optional(),
    remainingVersionCount: w9().int().nonnegative().optional(),
    deletedWorkspaceItemCount: w9().int().nonnegative().optional(),
  }),
};
(E9().optional(),
  k9({
    code: v9().min(1),
    email: v9().optional(),
  }),
  k9({
    code: v9().trim().min(1, `code is required`),
    deviceId: v9().trim().min(1, `deviceId is required`),
  }),
  k9({
    email: b9(),
    sessionToken: v9().min(1),
    slug: v9().optional(),
    profileUrl: v9().optional(),
  }));
var lD = v9()
  .length(64)
  .regex(/^[0-9a-f]+$/, `sha256 must be lowercase hex`);
var OEt = v9().refine(Ki, {
  message: `Invalid document path`,
});
var kEt = v9()
  .trim()
  .min(1)
  .max(200)
  .regex(/^[^/\\\u0000-\u001f\u007f]+$/, `Invalid document name`);
(k9({
  name: kEt.optional(),
  workspaceId: S9().optional(),
  pending: P9(true).optional(),
}),
  k9({
    shareId: S9(),
    fileName: v9().min(1),
    version: P9(0),
  }));
var AEt = k9({
  shareId: S9(),
  fileName: v9().min(1),
  workspaceId: S9(),
  workspaceName: v9().optional(),
  organizationId: S9().optional(),
  organizationName: v9().optional(),
  ownerName: v9().optional(),
  isOwner: T9(),
  canEdit: T9(),
  createdAt: F9(),
  updatedAt: F9(),
  lastOpenedAt: F9().optional(),
  previewUrl: C9().optional(),
});
(k9({
  scope: N9([`workspace`, `shared`, `dashboard`, `recent`]).default(`workspace`),
  workspaceId: S9().optional(),
}),
  k9({
    workspaceId: S9().optional(),
    items: O9(AEt),
  }),
  k9({
    shareId: S9(),
  }),
  A9([
    k9({
      shareIds: O9(S9()).min(1).max(200),
    }),
    Nut({
      all: P9(true),
    }),
  ]),
  k9({
    name: kEt,
  }),
  k9({
    shareId: S9(),
    fileName: v9().min(1),
  }),
  k9({
    shareId: S9(),
    fileName: v9().min(1),
    version: w9().int().nonnegative(),
    isOwner: T9(),
    capabilities: k9({
      view: P9(true),
      comment: T9(),
      download: T9(),
      edit: T9(),
      editAuthRequired: T9(),
    }),
    previewVersion: w9().int().positive().optional(),
  }),
  k9({
    version: w9().int().positive(),
    sha256: lD,
  }),
  k9({
    version: w9().int().positive(),
  }),
  k9({
    files: O9(
      k9({
        sha256: lD,
        size: w9().int().nonnegative().max(ra),
        contentType: v9().trim().min(1).max(100),
      }),
    )
      .min(1)
      .max(500),
  }),
  k9({
    uploads: O9(
      k9({
        sha256: lD,
        signedUploadUrl: C9(),
        headers: M9(v9(), v9()),
      }),
    ),
  }));
var uD = v9().trim().min(16).max(128);
var dD = w9().int().positive();
var jEt = k9({
  held: T9(),
  token: dD.optional(),
  version: w9().int().nonnegative().optional(),
  holder: k9({
    name: v9().min(1),
    sameUser: T9(),
    idle: T9(),
  }).optional(),
  claimable: T9(),
  canTakeOver: T9(),
});
(k9({
  sessionId: uD,
  takeOver: T9().optional(),
}),
  k9({
    since: w9().int().nonnegative(),
    sessionId: uD.optional(),
    token: dD.optional(),
  }),
  k9({
    version: w9().int().nonnegative(),
    paths: O9(v9()),
    lock: jEt.optional(),
  }),
  k9({
    sessionId: uD,
    token: dD,
  }),
  k9({
    released: T9(),
  }),
  k9({
    code: P9(`MISSING_BLOBS`),
    sha256: O9(lD),
  }),
  k9({
    baseVersion: w9().int().nonnegative(),
    changes: O9(
      k9({
        path: OEt,
        sha256: lD.nullable(),
      }),
    )
      .min(1)
      .max(500)
      .refine((arg1) => new Set(arg1.map((item) => item.path)).size === arg1.length, {
        message: `Each path may appear once`,
      }),
    editSessionId: uD.optional(),
    editToken: dD.optional(),
  }),
  k9({
    version: w9().int().positive(),
  }),
  k9({
    code: P9(`EDIT_LOCKED`),
  }),
  k9({
    code: P9(`STALE_BASE`),
    version: w9().int().nonnegative(),
  }),
  k9({
    files: O9(
      k9({
        path: OEt,
        sha256: lD,
      }),
    )
      .min(1)
      .max(500)
      .refine((arg1) => new Set(arg1.map((item) => item.path)).size === arg1.length, {
        message: `Each path may appear once`,
      })
      .refine((arg1) => arg1.some((item) => item.path === Ui), {
        message: `An import needs ${Ui}`,
      }),
  }),
  k9({
    version: w9().int().positive(),
  }),
  k9({
    v: udt().int().positive().optional(),
    format: P9(`url`).optional(),
  }),
  k9({
    url: C9(),
  }));
var fD = N9([`desktop`, `extension`, `cli`, `web`]);
var MEt = A9([C9(`Invalid redirectUri`), P9(jr)]);
var NEt = N9([`user_with_password`, `user_no_password`, `migrated_new`]);
var PEt = v9().regex(
  /^[A-Za-z0-9\-._~]{43,128}$/,
  `Must be a base64url string between 43 and 128 characters`,
);
(k9({
  sessionToken: v9().min(1),
  email: b9(),
  hasSetPassword: T9(),
  needsCompletion: T9(),
  slug: v9().optional(),
  profileUrl: v9().optional(),
  status: NEt,
}),
  k9({
    codeChallenge: PEt,
    redirectUri: MEt,
    deviceId: v9().min(1, `deviceId is required`),
    clientType: fD,
    clientHost: v9().optional(),
    extensionHost: v9().optional(),
  }),
  k9({
    requestId: v9().min(1),
    loginUrl: v9().min(1),
  }),
  k9({
    code: v9().min(1, `code is required`),
    codeVerifier: PEt,
    deviceId: v9().min(1, `deviceId is required`),
    clientType: fD,
  }),
  k9({
    deviceId: v9().min(1, `deviceId is required`),
    clientType: fD,
    clientHost: v9().optional(),
    extensionHost: v9().optional(),
  }),
  k9({
    deviceCode: v9().min(1),
    userCode: v9().min(1),
    verificationUri: v9().min(1),
    verificationUriComplete: v9().min(1),
    expiresIn: w9().int().positive(),
    interval: w9().int().positive(),
  }),
  k9({
    deviceCode: v9().min(1, `deviceCode is required`),
    deviceId: v9().min(1, `deviceId is required`),
    clientType: fD,
  }),
  k9({
    error: N9([`authorization_pending`, `slow_down`, `expired_token`]),
    interval: w9().int().positive().optional(),
    message: v9().optional(),
  }),
  k9({
    bucket: v9().min(1, `Bucket is required`),
    file: v9().min(1, `File name is required`),
    downloadFileName: v9().min(1).optional(),
    signedUrlTtl: w9().positive().optional(),
  }),
  k9({
    success: T9(),
    image: v9().optional(),
    error: v9().optional(),
    content_violation: T9().optional(),
    request_id: v9().optional(),
    version: v9().optional(),
    credits_used: w9().optional(),
    credits_remaining: w9().optional(),
  }),
  k9({
    prompt: v9().min(1),
    imageGeneratorProvider: N9(Aa).transform(ja).optional(),
  }),
  j9(`type`, [
    k9({
      type: P9(`single-image`).default(`single-image`),
      prompt: v9().min(1),
      svgGeneratorProvider: N9(Za).optional(),
    }),
    k9({
      type: P9(`icon-set`),
      style: v9().min(1),
      subjects: O9(v9().min(1)).min(1).max(9),
    }),
  ]));
var FEt = k9({
  name: v9(),
  username: v9(),
  link: v9(),
  service: v9(),
});
var IEt = k9({
  id: v9(),
  url: v9(),
  thumb_url: v9(),
  width: w9(),
  height: w9(),
  description: v9().nullable(),
  attribution: FEt,
});
(k9({
  prompt: v9().min(1),
}),
  k9({
    success: T9(),
    image: IEt.optional(),
    error: v9().optional(),
  }));
var LEt = v9()
  .min(1)
  .refine(
    (arg1) => {
      let result = arg1.replace(/\\/g, `/`).replace(/^\/+/, ``);
      return result.length > 0 && !result.includes(`..`) && !result.startsWith(`/`);
    },
    {
      message: `Invalid export path`,
    },
  );
var REt = k9({
  path: LEt,
  objectKey: v9().min(1),
  contentType: v9().min(1),
});
(k9({
  versionId: v9().min(1),
  archiveName: v9().min(1),
  rootPath: LEt,
  bucket: v9().min(1),
  files: O9(REt).min(1),
})
  .refine((arg1) => arg1.files.some((item) => item.path === arg1.rootPath), {
    message: `rootPath must match a file entry path`,
  })
  .refine(
    (arg1) => {
      let value = new Set();
      for (let value2 of arg1.files) {
        if (value.has(value2.path)) return false;
        value.add(value2.path);
      }
      return true;
    },
    {
      message: `Duplicate export paths`,
    },
  ),
  k9({
    bucket: v9().min(1),
    objectKey: v9().min(1),
  }));
function zEt(arg1) {
  try {
    let value = new URL(arg1);
    return value.protocol === `http:` || value.protocol === `https:`;
  } catch {
    return false;
  }
}

(k9({
  url: v9()
    .min(1, `A website URL is required`)
    .max(2048, `The website URL is too long`)
    .refine(zEt, `Only http(s) URLs are supported`),
  viewportWidth: w9().int().min(320).max(2560).optional(),
}),
  k9({
    success: P9(false),
    error: v9(),
  }));
var BEt = {
  method: `POST`,
  path: `/api/mcp/connect-token`,
  bodySchema: E9().optional(),
  responseSchema: k9({
    token: v9().min(1),
    expiresAt: v9(),
  }),
};
var VEt = N9([`google`]);
(k9({
  id: S9(),
  name: v9(),
  description: v9().nullish(),
  is_personal: T9(),
  is_disabled: T9(),
  storage_provider_id: S9().nullish(),
  verified_domain: v9().nullish(),
  domain_verified_via: VEt.nullish(),
  domain_verified_at: A9([v9(), Aut()]).nullish(),
  domain_verified_by: S9().nullish(),
  domain_verification_meta: M9(v9(), D9()).nullish(),
  created_by: S9(),
  created_at: A9([v9(), Aut()]),
  slug: v9().nullable(),
}),
  k9({
    id: S9(),
  }),
  k9({
    provider: VEt.optional(),
  }).default({}),
  k9({
    authUrl: C9(),
  }),
  k9({
    id: S9(),
  }),
  E9().optional());
async function HEt(arg1, arg2) {
  let value = await tD({
    api: HTt,
    queryParams: {
      fileToken: arg2,
    },
    body: void 0,
    config: arg1,
  });
  try {
    let { threads } = await iD(value, HTt.responseSchema);
    return {
      status: `shared`,
      threads,
    };
  } catch (error) {
    if (error instanceof rD && error.status === 404)
      return {
        status: `not-shared`,
      };
    if (error instanceof rD && error.status === 401)
      return {
        status: `signed-out`,
      };
    throw error;
  }
}

async function UEt(arg1, arg2) {
  let { shareId } = await iD(
    await tD({
      api: EEt,
      body: {
        fileToken: arg2,
      },
      config: arg1,
    }),
    EEt.responseSchema,
  );
  return {
    shareId,
  };
}

async function WEt(arg1, arg2) {
  return iD(
    await tD({
      api: UTt,
      body: arg2,
      config: arg1,
    }),
    UTt.responseSchema,
  );
}

async function GEt(arg1, arg2) {
  let { threadId, ...rest } = arg2;
  return iD(
    await tD({
      api: WTt,
      pathParams: {
        threadId,
      },
      body: rest,
      config: arg1,
    }),
    WTt.responseSchema,
  );
}

async function KEt(arg1, arg2) {
  return iD(
    await tD({
      api: QTt,
      pathParams: {
        threadId: arg2.threadId,
      },
      body: {
        status: arg2.status,
      },
      config: arg1,
    }),
    QTt.responseSchema,
  );
}

async function qEt(arg1, arg2) {
  return iD(
    await tD({
      api: $Tt,
      pathParams: {
        threadId: arg2.threadId,
      },
      body: {
        target: arg2.target,
      },
      config: arg1,
    }),
    $Tt.responseSchema,
  );
}

async function JEt(arg1, arg2) {
  let { url } = await iD(
    await tD({
      api: ZTt,
      pathParams: {
        referenceId: arg2.referenceId,
      },
      queryParams: {
        format: `url`,
        size: arg2.size,
      },
      body: void 0,
      config: arg1,
    }),
    ZTt.responseSchema,
  );
  return url;
}

var YEt = [`gcs`];
var XEt = N9(YEt, {
  message: `Invalid provider. Must be one of: ${YEt.join(`, `)}`,
});
(k9({
  provider: XEt,
  region: v9().trim().min(1, `Region is required`),
  container: v9().trim().min(1, `Container is required`),
  artifactsContainer: v9().trim().min(1).optional(),
  config: D9().optional(),
  isDefault: T9().optional(),
}),
  k9({
    id: v9().min(1, `Missing id field`),
    provider: XEt.optional(),
    region: v9().trim().min(1, `Region is required`).optional(),
    container: v9().trim().min(1, `Container is required`).optional(),
    artifactsContainer: A9([v9().trim().min(1), Tut()]).optional(),
    config: D9().optional(),
    isDefault: T9().optional(),
    isDisabled: T9().optional(),
  }),
  k9({
    id: v9().min(1, `Missing id field`),
  }));
var pD = (function (arg1) {
  arg1[(arg1.All = 0)] = `All`;
  arg1[(arg1.GettingStarted = 1)] = `GettingStarted`;
  arg1[(arg1.EditorBasics = 2)] = `EditorBasics`;
  arg1[(arg1.DesignSystems = 3)] = `DesignSystems`;
  arg1[(arg1.DesignAndCode = 4)] = `DesignAndCode`;
  return arg1;
})({});
var ZEt = O9(
  k9({
    category: N9(pD),
    videos: O9(
      k9({
        id: v9().regex(/^[\w-]{11}$/),
        title: v9().min(1),
      }),
    ),
  }),
).max(4);
var mD = (function (arg1) {
  arg1[(arg1.Unknown = 0)] = `Unknown`;
  arg1[(arg1.NotScheduled = 1)] = `NotScheduled`;
  arg1[(arg1.Scheduled = 2)] = `Scheduled`;
  return arg1;
})({});
var QEt = k9({
  priceId: v9(),
  unitAmount: w9().nullable(),
  currency: v9(),
  interval: N9([`month`, `year`]),
});
var $Et = k9({
  id: v9(),
  name: v9(),
  description: v9().nullable(),
  monthly: QEt.nullable(),
  annual: QEt.nullable(),
});
var eDt = k9({
  percentOff: w9(),
  durationInMonths: w9(),
  endsAt: F9().optional(),
});
var tDt = k9({
  percentOff: w9(),
  durationInMonths: w9(),
});
var nDt = {
  method: `POST`,
  path: `/api/public/upgrade-options`,
  bodySchema: k9({
    organizationId: v9().min(1).optional(),
  }),
  responseSchema: k9({
    billingEnabled: T9(),
    planName: v9(),
    canManageBilling: T9(),
    hasSubscription: T9(),
    cancellation: N9(mD).optional(),
    renewsAt: F9().optional(),
    cancelsAt: F9().optional(),
    paymentIssue: T9().optional(),
    upgradeOptions: O9($Et),
    upgradeUrl: C9(),
    earlyBird: eDt.nullable(),
    partnerOffer: tDt.optional(),
  }),
};
var rDt = k9({
  key: v9(),
  name: v9(),
  description: v9().nullable(),
  unit: v9(),
  scope: N9([`per_organization`, `per_seat`]),
  pooled: T9().optional(),
  used: w9(),
  limit: A9([w9(), P9(`unlimited`)]),
  remaining: A9([w9(), P9(`unlimited`)]),
  binary: T9(),
  percentage: T9().optional(),
});
var iDt = {
  method: `GET`,
  path: `/api/usage/summary`,
  queryParams: k9({
    organizationId: v9().min(1).optional(),
  }),
  bodySchema: E9().optional(),
  responseSchema: k9({
    billingEnabled: T9(),
    periodStart: v9().nullable(),
    periodEnd: v9().nullable(),
    resetsAt: v9().nullable(),
    features: O9(rDt),
  }),
};
(k9({
  organizations: O9(
    k9({
      organizationId: S9(),
      name: v9(),
      slug: v9().nullable(),
      isOwnPersonalOrganization: T9(),
      canManageOrganization: T9(),
      emailEnabled: T9(),
    }),
  ),
}),
  k9({
    preferences: O9(
      k9({
        organizationId: S9(),
        channel: P9(`email`),
        enabled: T9(),
      }),
    ).min(1),
  }),
  k9({
    preferences: O9(
      k9({
        organizationId: S9(),
        emailEnabled: T9(),
      }),
    ),
  }),
  E9().optional(),
  k9({
    type: P9(`directory`),
    name: v9().min(1, `Name is required`),
    parentId: v9().nullable(),
  }),
  k9({
    workspaceId: v9(),
  }),
  k9({
    fileName: v9().min(1, `File name is required`),
    fileSize: w9().int().positive(`File size must be a positive integer`),
    fileType: v9().min(1, `File type is required`),
    displayName: v9().optional(),
    parentId: v9().nullable(),
  }),
  k9({
    workspaceId: v9(),
  }));
var aDt = k9({
  id: v9(),
  workspace_id: v9(),
  parent_id: v9().nullable(),
  type: N9([`file`, `directory`, `share_object`]),
  name: v9(),
  mime_type: v9().nullable(),
  size: udt().nullable(),
  file_name: v9().nullable(),
  is_uploading: T9().nullish(),
  is_disabled: T9().nullish(),
});
var oDt = {
  method: `GET`,
  path: `/api/workspace/:workspaceId/items`,
  pathParams: k9({
    workspaceId: v9(),
  }),
  queryParams: k9({
    parentId: v9().nullable().optional(),
    recursive: T9().optional(),
    includeShares: T9().optional(),
  }),
  bodySchema: E9().optional(),
  responseSchema: O9(aDt),
};
var sDt = {
  method: `GET`,
  path: `/api/workspace/:workspaceId/items/:itemId/download`,
  pathParams: k9({
    workspaceId: v9(),
    itemId: v9(),
  }),
  bodySchema: E9().optional(),
  responseSchema: k9({
    url: C9(),
  }),
};
var cDt = {
  method: `GET`,
  path: `/api/workspace/:workspaceId/items/:itemId/thumbnail`,
  pathParams: k9({
    workspaceId: v9(),
    itemId: v9(),
  }),
  queryParams: k9({
    size: udt().int().positive().optional(),
  }),
  bodySchema: E9().optional(),
  responseSchema: k9({
    url: C9(),
  }),
};

export {
  $E,
  ATt,
  BEt,
  BTt,
  CEt,
  DEt,
  GEt,
  GTt,
  Gwt,
  HEt,
  JEt,
  JTt,
  KEt,
  KTt,
  MTt,
  OTt,
  QE,
  SEt,
  TEt,
  UEt,
  VTt,
  WEt,
  XTt,
  YTt,
  ZEt,
  aEt,
  aTt,
  bEt,
  cDt,
  cEt,
  dTt,
  eEt,
  iD,
  iDt,
  iEt,
  jTt,
  lEt,
  mD,
  nD,
  nDt,
  nEt,
  oD,
  oDt,
  oEt,
  pD,
  qEt,
  qTt,
  rD,
  rEt,
  sDt,
  sEt,
  tD,
  uEt,
  uTt,
  xEt,
  zE,
  zTt,
};
