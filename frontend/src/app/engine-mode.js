// Runtime switch between the original engine and the own engine.
export function ownEngineEnabled() {
  if (typeof globalThis.__ownEngineActive === `boolean`) return globalThis.__ownEngineActive;
  let enabled = false;
  try {
    let raw = localStorage.getItem(`pencil-config`),
      data = raw ? JSON.parse(raw) : {};
    enabled = data.canvasEngine === `experimental`;
  } catch {}
  globalThis.__ownEngineActive = enabled;
  return enabled;
}

export function setOwnEngineEnabled(enabled) {
  globalThis.__ownEngineActive = enabled === true;
}
