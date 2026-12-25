import { Logger } from "../runtime.js";

var onboardingStateLogger = new Logger(`editor:onboarding-state`);
var DZ = [`welcome`, `agents`, `mcp`, `features`, `import`, `code`, `community`];
var zmr = `pencil-desktop-onboarding`;
var Bmr = `pen.desktop-onboarding.v1`;
var Vmr = `pencil-settings-opened`;
var Hmr = `pencil-agent-settings-opened`;
function Umr(arg1) {
  let result = JSON.parse(arg1);
  if (result?.version === 1 && DZ.includes(result.step) && typeof result.completed == `boolean`)
    return {
      version: 1,
      step: result.step,
      completed: result.completed,
    };
}

function Wmr(arg1) {
  try {
    let item = arg1.getItem(Hmr);
    item !== null &&
      (arg1.getItem(`pencil-settings-opened`) === null && arg1.setItem(Vmr, item), arg1.removeItem(Hmr));
  } catch (error) {
    onboardingStateLogger.error(`Failed to migrate the settings opened flag`, error);
  }
  try {
    let item = arg1.getItem(Bmr);
    if (item !== null) {
      if (arg1.getItem(`pencil-desktop-onboarding`) === null) {
        let result = Umr(item);
        if (!result) return;
        arg1.setItem(zmr, JSON.stringify(result));
      }
      arg1.removeItem(Bmr);
    }
  } catch (error) {
    onboardingStateLogger.error(`Failed to migrate the onboarding progress`, error);
  }
}

function Gmr(arg1) {
  try {
    let value = arg1.getItem(`pencil-desktop-onboarding`) ?? arg1.getItem(`pen.desktop-onboarding.v1`);
    if (value) {
      let result = Umr(value);
      if (result) return result;
    }
  } catch (error) {
    onboardingStateLogger.error(`Failed to load the onboarding progress`, error);
  }
  return {
    version: 1,
    step: `welcome`,
    completed: false,
  };
}

function OZ(arg1, arg2, value = false) {
  try {
    arg1.setItem(
      zmr,
      JSON.stringify({
        version: 1,
        step: arg2,
        completed: value,
      }),
    );
  } catch (error) {
    onboardingStateLogger.error(`Failed to save the onboarding progress`, error);
  }
}

function Kmr(arg1) {
  arg1.removeItem(zmr);
  arg1.removeItem(Bmr);
  arg1.removeItem(Vmr);
  arg1.removeItem(Hmr);
}

function qmr(arg1, arg2) {
  return DZ[DZ.indexOf(arg1) + arg2];
}

export { DZ, Gmr, Kmr, OZ, Vmr, Wmr, qmr };
