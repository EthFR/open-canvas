import { CT, E2, JFe, Logger, T2, Y8t } from "../runtime.js";

var variableManagerLogger = new Logger(`pencil-editor:variable-manager`);
function Z8t(arg1, arg2) {
  return (
    arg1 === arg2 ||
    (arg1.size === arg2.size &&
      Array.from(arg1.entries()).every(([value, value2]) => arg2.get(value) === value2))
  );
}

var bT = class {
  get qualifiedName() {
    return ST(this.name, this.document);
  }
};
var Q8t = class value extends bT {
  get values() {
    return this._values;
  }
  constructor(arg1, arg2, arg3, arg4) {
    super();
    this.dependentVariables = [];
    this._values = [];
    this._listeners = [];
    this._bindings = new Set();
    this.name = arg1;
    this.document = arg2;
    this.type = arg3;
    this.sceneManager = arg4;
  }
  get defaultValue() {
    switch (this.type) {
      case `boolean`:
        return false;
      case `number`:
        return 0;
      case `color`:
        return `#000000`;
      case `string`:
        return ``;
      default:
        throw Error(`Missing default value for variable type: '${this.type}'`);
    }
  }
  getValue(arg1) {
    for (let value2 = this._values.length - 1; value2 >= 0; value2--) {
      let value3 = this._values[value2];
      if (
        !value3.theme ||
        Array.from(value3.theme.entries()).every(([value4, value5]) => arg1.get(value4) === value5)
      )
        return value3.value;
    }
    return this.defaultValue;
  }
  resolveValue(arg1) {
    let value2 = this.getValue(arg1);
    return value2 instanceof bT ? value2.resolveValue(arg1) : value2;
  }
  unsafeSetValues(arg1, arg2) {
    arg2?.push(new JFe(this, this._values));
    for (let { value: value2 } of this._values)
      value2 instanceof value &&
        ((value2.dependentVariables[value2.dependentVariables.indexOf(this)] =
          value2.dependentVariables[value2.dependentVariables.length - 1]),
        value2.dependentVariables.length--);
    this._values = arg1;
    for (let { value: value2 } of this._values)
      value2 instanceof value && value2.dependentVariables.push(this);
    this.notifyListeners();
    this.sceneManager.scenegraph.documentModified();
  }
  notifyListeners() {
    for (let value2 of [...this._listeners]) value2();
    for (let value2 of [...this._bindings]) value2.storage.variableChanged(value2);
    for (let value2 of [...this.dependentVariables]) value2.notifyListeners();
  }
  addListener(arg1) {
    this._listeners.push(arg1);
  }
  addBinding(arg1) {
    this._bindings.add(arg1);
  }
  removeBinding(arg1) {
    if (!this._bindings.delete(arg1))
      throw Error(`No such binding on variable '${this.qualifiedName}'!`);
  }
  removeListener(arg1) {
    let result = this._listeners.indexOf(arg1);
    if (result === -1) throw Error(`No such listener on variable '${this.qualifiedName}'!`);
    this._listeners.splice(result, 1);
  }
  hasDependency(arg1) {
    if (arg1 === this) return true;
    for (let { value: value2 } of this._values)
      if (value2 instanceof bT && value2.hasDependency(arg1)) return true;
    return false;
  }
  get dependencies() {
    let items = [];
    for (let value2 of this._values) value2.value instanceof bT && items.push(value2.value);
    return items;
  }
};
var xT = T2({
  createCustomConfig(arg1) {
    let areObjectsEqual = arg1.areObjectsEqual;
    return {
      areObjectsEqual(arg12, arg2, arg3) {
        return arg12 instanceof bT ? false : areObjectsEqual(arg12, arg2, arg3);
      },
    };
  },
});
var $8t = class {
  get themes() {
    return this._themes;
  }
  get defaultTheme() {
    return this._defaultTheme;
  }
  get variables() {
    return this._variables;
  }
  constructor(arg1) {
    this._listeners = [];
    this._themes = new Map();
    this._defaultTheme = new Map();
    this._variables = new Map();
    this.sceneManager = arg1;
  }
  addListener(arg1) {
    this._listeners.push(arg1);
  }
  removeListener(arg1) {
    let result = this._listeners.indexOf(arg1);
    if (result === -1) throw Error(`No such listener!`);
    this._listeners.splice(result, 1);
  }
  unsafeSetThemes(arg1, arg2) {
    let items = [...this._themes.values()];
    arg2?.push(new E2((arg12, arg22) => this.unsafeSetThemes(items, arg22)));
    this._themes = new Map(arg1.map((item) => [ST(item.name, item.document), item]));
    this._defaultTheme = new Map(
      Array.from(this._themes.entries())
        .filter(([value, value2]) => value2.values.length !== 0)
        .map(([value, value2]) => [value, value2.values[0]]),
    );
    for (let value of this.sceneManager.documentManager.documents.values())
      value.rootNode &&
        this.sceneManager.scenegraph.components.unsafeApplyChanges(
          value.rootNode,
          {
            theme: this.defaultTheme,
          },
          arg2,
        );
    this._listeners.forEach((item) => {
      item();
    });
    this.sceneManager.scenegraph.documentModified();
  }
  unsafeAddVariable(arg1, arg2, arg3, arg4) {
    let value = new Q8t(arg1, arg2, arg3, this.sceneManager);
    this.unsafeAddVariableInstance(value, arg4);
    return value;
  }
  unsafeDeleteVariable(arg1, arg2) {
    let result = this._variables.get(arg1);
    if (!result) throw Error(`No such variable: '${arg1}'`);
    this.unsafeDeleteVariableInstance(result, arg2);
  }
  unsafeAddVariableInstance(arg1, arg2) {
    this._variables.set(arg1.qualifiedName, arg1);
    arg2?.push(new E2((arg12, arg22) => this.unsafeDeleteVariableInstance(arg1, arg22)));
    this._listeners.forEach((item) => {
      item();
    });
    this.sceneManager.scenegraph.documentModified();
  }
  unsafeDeleteVariableInstance(arg1, arg2) {
    for (let value of [...arg1.dependentVariables])
      value.unsafeSetValues(
        value.values.map(({ value: value2, theme }) => ({
          value: value2 === arg1 ? arg1.defaultValue : value2,
          theme,
        })),
        arg2,
      );
    let handleAction = (arg12) => {
      for (let value of CT) {
        let value2 = arg12.properties[value],
          result = arg12.properties.resolveVariable(value2, arg1);
        Object.is(value2, result) ||
          ((arg12.properties[value] = result),
          arg2?.push(
            new E2((arg13, arg22) => {
              arg12.properties[value] = value2;
            }),
          ));
      }
      arg12.children.forEach(handleAction);
    };
    handleAction(this.sceneManager.documentManager.document.rootNode);
    this._variables.delete(arg1.qualifiedName);
    arg2?.push(new E2((arg12, arg22) => this.unsafeAddVariableInstance(arg1, arg22)));
    this._listeners.forEach((item) => {
      item();
    });
    this.sceneManager.scenegraph.documentModified();
  }
  unsafeRenameVariable(arg1, arg2, arg3) {
    let name = arg1.name;
    arg3?.push(new E2((arg12, arg22) => this.unsafeRenameVariable(arg1, name, arg22)));
    let value = arg1;
    this._variables.delete(value.qualifiedName);
    value.name = arg2;
    this._variables.set(value.qualifiedName, value);
    this._listeners.forEach((item) => {
      item();
    });
    this.sceneManager.scenegraph.documentModified();
  }
  getVariable(arg1, arg2) {
    let result = this._variables.get(arg1);
    if (result) {
      if (arg2 !== void 0 && result.type !== arg2) {
        variableManagerLogger.warn(`Variable '${arg1}' has type '${result.type}' (expected '${arg2}')`);
        return;
      }
      return result;
    }
    if (arg2 === void 0) return;
    let result2 = this.sceneManager.documentManager.documents.get(Y8t(arg1));
    if (!result2?.isBroken()) return;
    let value = new Q8t(ext(arg1), result2, arg2, this.sceneManager);
    this._variables.set(arg1, value);
    return value;
  }
  clear() {
    this._themes = new Map();
    this._defaultTheme = new Map();
    this._variables.clear();
    this._listeners.forEach((item) => {
      item();
    });
  }
};
function ST(arg1, arg2) {
  return arg2.id === void 0 ? arg1 : `${arg2.id}:${arg1}`;
}

function ext(arg1) {
  let result = arg1.indexOf(`:`);
  return result < 0 ? arg1 : arg1.substring(result + 1);
}

export { $8t, ST, Z8t, bT, ext, xT };
