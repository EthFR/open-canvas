import { Cmn, IntlProvider, React, fh, getLocale, subscribeLocale, uh } from "../runtime.js";

function LocaleProvider({ children }) {
  let syncExternalStore = React.useSyncExternalStore(subscribeLocale, getLocale, Cmn);
  React.useEffect(() => {
    document.documentElement.lang = syncExternalStore.locale;
  }, [syncExternalStore.locale]);
  return (
    <IntlProvider
      locale={syncExternalStore.locale}
      defaultLocale={syncExternalStore.defaultLocale}
      messages={syncExternalStore.messages}
      onError={syncExternalStore.onError}
    >
      {children}
    </IntlProvider>
  );
}

function Tmn(arg1) {
  if (!arg1) return null;
  for (let value of arg1.elements) {
    let tagName = value.tagName;
    if (tagName === `BUTTON` || tagName === `INPUT`) {
      let value2 = value;
      if (value2.type === `submit`) return value2;
    }
  }
  return null;
}

var Emn = `data-valid`;
var Dmn = `data-invalid`;
var Omn = {
  badInput: false,
  customError: false,
  patternMismatch: false,
  rangeOverflow: false,
  rangeUnderflow: false,
  stepMismatch: false,
  tooLong: false,
  tooShort: false,
  typeMismatch: false,
  valid: null,
  valueMissing: false,
};
var kmn = {
  valid: null,
  touched: false,
  dirty: false,
  filled: false,
  focused: false,
};
var Amn = {
  disabled: false,
  ...kmn,
};
var jmn = {
  valid(arg1) {
    return arg1 === null
      ? null
      : arg1
        ? {
            [Emn]: ``,
          }
        : {
            [Dmn]: ``,
          };
  },
};
var Mmn = `data-checked`;
var Nmn = `data-unchecked`;
function Pmn(arg1) {
  return {
    checked(arg12) {
      return arg1.indeterminate
        ? {}
        : arg12
          ? {
              [Mmn]: ``,
            }
          : {
              [Nmn]: ``,
            };
    },
    ...jmn,
  };
}

var Fmn = {
  invalid: void 0,
  name: void 0,
  validityData: {
    state: Omn,
    errors: [],
    error: ``,
    value: ``,
    initialValue: null,
  },
  setValidityData: uh,
  disabled: void 0,
  setTouched: uh,
  setDirty: uh,
  setFilled: uh,
  setFocused: uh,
  validationMode: `onSubmit`,
  shouldValidateOnChange: () => false,
  state: Amn,
  registerFieldControl: uh,
  validation: {
    getValidationProps: (arg1, value = fh) => value,
    inputRef: {
      current: null,
    },
    registeredInputs: new Map(),
    registerInput: uh,
    getInputControl: () => null,
    commit: async () => {},
    change: uh,
  },
};

export { Fmn, LocaleProvider, Pmn, Tmn, jmn, kmn };
