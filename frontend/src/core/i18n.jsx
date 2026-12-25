import {
  Logger,
  TRe,
  _Be,
  _Re,
  aze,
  chineseMessages,
  czechMessages,
  frenchMessages,
  gBe,
  hBe,
  indonesianMessages,
  japaneseMessages,
  portugueseMessages,
  spanishMessages,
  vBe,
} from "../runtime.js";

var pze = 6e4;
var mze = 60 * pze;
var hze = 24 * mze;
function gze(arg1, arg2, value = `long`) {
  let time = new Date(arg2).getTime();
  if (Number.isNaN(time)) return `—`;
  let value2 = Date.now() - time;
  return value2 < pze
    ? arg1.formatRelativeTime(0, `second`, {
        numeric: `auto`,
        style: value,
      })
    : value2 < mze
      ? arg1.formatRelativeTime(-Math.floor(value2 / pze), `minute`, {
          style: value,
        })
      : value2 < hze
        ? arg1.formatRelativeTime(-Math.floor(value2 / mze), `hour`, {
            style: value,
          })
        : value2 < 7 * hze
          ? arg1.formatRelativeTime(-Math.floor(value2 / hze), `day`, {
              numeric: `auto`,
              style: value,
            })
          : arg1.formatDate(time, {
              dateStyle: `medium`,
            });
}

var _ze = new Logger(`i18n`);
var vze = [`en`, `cs`, `fr`, `es`, `pt-BR`, `id`, `ja`, `zh-CN`];
var yze = {
  en: `English`,
  cs: `Čeština`,
  fr: `Français`,
  es: `Español`,
  "pt-BR": `Português (Brasil)`,
  id: `Bahasa Indonesia`,
  ja: `日本語`,
  "zh-CN": `简体中文`,
};
var bze = {
  en: {},
  cs: czechMessages,
  fr: frenchMessages,
  es: spanishMessages,
  "pt-BR": portugueseMessages,
  id: indonesianMessages,
  ja: japaneseMessages,
  "zh-CN": chineseMessages,
};
var O4 = `pen-locale`;
function xze(arg1) {
  return vze.includes(arg1);
}

function Sze(arg1, arg2) {
  if (arg1 !== `system`) return arg1;
  for (let value of arg2) {
    let result = value.toLowerCase();
    if (result === `en` || result.startsWith(`en-`)) return `en`;
    if (result === `cs` || result.startsWith(`cs-`)) return `cs`;
    if (result === `fr` || result.startsWith(`fr-`)) return `fr`;
    if (result === `es` || result.startsWith(`es-`)) return `es`;
    if (result === `pt` || result.startsWith(`pt-`)) return `pt-BR`;
    if (result === `id` || result.startsWith(`id-`)) return `id`;
    if (result === `ja` || result.startsWith(`ja-`)) return `ja`;
    if (
      result === `zh` ||
      result.startsWith(`zh-cn`) ||
      result.startsWith(`zh-sg`) ||
      result.startsWith(`zh-hans`)
    )
      return `zh-CN`;
  }
  return `en`;
}

var Cze = TRe();
function wze(arg1) {
  arg1.code !== _Re.MISSING_TRANSLATION && _ze.error(arg1.message);
}

function Tze(arg1) {
  return {
    locale: arg1,
    defaultLocale: `en`,
    messages: bze[arg1],
    onError: wze,
  };
}

var Eze = typeof window < `u`;
var k4 = Tze(Eze ? Sze(jze(), navigator.languages) : `en`);
var A4 = aze(k4, Cze);
var Dze = new Set();
function getLocale() {
  return k4;
}

function j4() {
  return A4;
}

function kze() {
  return A4.locale;
}

function Aze(arg1) {
  if (arg1 !== A4.locale) {
    k4 = Tze(arg1);
    A4 = aze(k4, Cze);
    for (let value of Dze) value();
  }
}

function subscribeLocale(arg1) {
  Dze.add(arg1);
  return () => Dze.delete(arg1);
}

function jze() {
  try {
    let value = globalThis.localStorage?.getItem(O4);
    if (xze(value)) return value;
  } catch {}
  return `system`;
}

function Mze(arg1) {
  try {
    arg1 === `system` ? localStorage.removeItem(O4) : localStorage.setItem(O4, arg1);
  } catch (error) {
    _ze.error(`setLocalePreference() failed to store the language preference`, error);
  }
  Nze();
}

function Nze() {
  Aze(Sze(jze(), navigator.languages));
}

Eze &&
  (window.addEventListener(`storage`, (arg1) => {
    arg1.key === O4 && Nze();
  }),
  window.addEventListener(`languagechange`, Nze));
function N4(arg1, arg2, arg3) {
  (typeof arg1 == `string` && hBe.test(arg1)) ||
    arg2.errors.push({
      path: arg3,
      message: `expected "$variable", got ` + JSON.stringify(arg1),
    });
}

function P4(arg1, arg2, arg3) {
  if (typeof arg1 == `string`) {
    let options = {
        errors: [],
        partial: arg2.partial,
      },
      value = false;
    if (!value) {
      let options2 = {
        errors: [],
        partial: options.partial,
      };
      N4(arg1, options2, arg3);
      options2.errors.length === 0 && (value = true);
    }
    value ||
      options.errors.push({
        path: arg3,
        message: `expected one of: "$variable", got ` + JSON.stringify(arg1),
      });
    options.errors.length > 0 &&
      arg2.errors.push({
        path: arg3,
        message: `expected either boolean or "$variable", got ` + JSON.stringify(arg1),
      });
  } else
    typeof arg1 != `boolean` &&
      arg2.errors.push({
        path: arg3,
        message: `expected either boolean or "$variable", got ` + JSON.stringify(arg1),
      });
}

function F4(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      typeof value[value2] != `string` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `expected string, got ` + JSON.stringify(value[value2]),
        });
  }
}

function Pze(arg1, arg2, arg3) {
  (typeof arg1 == `string` && gBe.test(arg1)) ||
    arg2.errors.push({
      path: arg3,
      message: `expected color hex string (#RRGGBBAA, #RRGGBB or #RGB), got ` + JSON.stringify(arg1),
    });
}

function I4(arg1, arg2, arg3) {
  let value = false;
  if (!value) {
    let options = {
      errors: [],
      partial: arg2.partial,
    };
    Pze(arg1, options, arg3);
    options.errors.length === 0 && (value = true);
  }
  if (!value) {
    let options = {
      errors: [],
      partial: arg2.partial,
    };
    N4(arg1, options, arg3);
    options.errors.length === 0 && (value = true);
  }
  value ||
    arg2.errors.push({
      path: arg3,
      message:
        `expected either color hex string (#RRGGBBAA, #RRGGBB or #RGB) or "$variable", got ` +
        JSON.stringify(arg1),
    });
}

function L4(arg1, arg2, arg3) {
  if (typeof arg1 == `string`) {
    let options = {
        errors: [],
        partial: arg2.partial,
      },
      value = false;
    if (!value) {
      let options2 = {
        errors: [],
        partial: options.partial,
      };
      N4(arg1, options2, arg3);
      options2.errors.length === 0 && (value = true);
    }
    value ||
      options.errors.push({
        path: arg3,
        message: `expected one of: "$variable", got ` + JSON.stringify(arg1),
      });
    options.errors.length > 0 &&
      arg2.errors.push({
        path: arg3,
        message: `expected either number or "$variable", got ` + JSON.stringify(arg1),
      });
  } else
    typeof arg1 != `number` &&
      arg2.errors.push({
        path: arg3,
        message: `expected either number or "$variable", got ` + JSON.stringify(arg1),
      });
}

function R4(arg1, arg2, arg3) {
  let value = false;
  if (!value) {
    let options = {
      errors: [],
      partial: arg2.partial,
    };
    typeof arg1 != `string` &&
      options.errors.push({
        path: arg3,
        message: `expected string, got ` + JSON.stringify(arg1),
      });
    options.errors.length === 0 && (value = true);
  }
  if (!value) {
    let options = {
      errors: [],
      partial: arg2.partial,
    };
    N4(arg1, options, arg3);
    options.errors.length === 0 && (value = true);
  }
  value ||
    arg2.errors.push({
      path: arg3,
      message: `expected either string or "$variable", got ` + JSON.stringify(arg1),
    });
}

function Fze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    value.x !== void 0 &&
      typeof value.x != `number` &&
      arg2.errors.push({
        path: arg3 + `/x`,
        message: `expected number, got ` + JSON.stringify(value.x),
      });
    value.y !== void 0 &&
      typeof value.y != `number` &&
      arg2.errors.push({
        path: arg3 + `/y`,
        message: `expected number, got ` + JSON.stringify(value.y),
      });
  }
}

function z4(arg1, arg2, arg3) {
  if ((Fze(arg1, arg2, arg3), typeof arg1 != `object` || !arg1))
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (
      (!arg2.partial && !(`id` in value)
        ? arg2.errors.push({
            path: arg3 + `/id`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.id !== void 0 &&
          ((typeof value.id == `string` && _Be.test(value.id)) ||
            arg2.errors.push({
              path: arg3 + `/id`,
              message: `expected string without slashes, got ` + JSON.stringify(value.id),
            })),
      value.name !== void 0 &&
        typeof value.name != `string` &&
        arg2.errors.push({
          path: arg3 + `/name`,
          message: `expected string, got ` + JSON.stringify(value.name),
        }),
      value.context !== void 0 &&
        typeof value.context != `string` &&
        arg2.errors.push({
          path: arg3 + `/context`,
          message: `expected string, got ` + JSON.stringify(value.context),
        }),
      value.theme !== void 0 && F4(value.theme, arg2, arg3 + `/theme`),
      value.enabled !== void 0 && P4(value.enabled, arg2, arg3 + `/enabled`),
      value.opacity !== void 0 && L4(value.opacity, arg2, arg3 + `/opacity`),
      value.flipX !== void 0 && P4(value.flipX, arg2, arg3 + `/flipX`),
      value.flipY !== void 0 && P4(value.flipY, arg2, arg3 + `/flipY`),
      value.layoutPosition !== void 0 &&
        value.layoutPosition !== `auto` &&
        value.layoutPosition !== `absolute` &&
        arg2.errors.push({
          path: arg3 + `/layoutPosition`,
          message: `expected one of: "auto", "absolute", got ` + JSON.stringify(value.layoutPosition),
        }),
      value.metadata !== void 0)
    ) {
      if (typeof value.metadata != `object` || value.metadata === null)
        arg2.errors.push({
          path: arg3 + `/metadata`,
          message: `expected object, got ` + JSON.stringify(value.metadata),
        });
      else {
        let metadata = value.metadata;
        !arg2.partial && !(`type` in metadata)
          ? arg2.errors.push({
              path: arg3 + `/metadata/type`,
              message: `missing required property, got ` + JSON.stringify(value.metadata),
            })
          : metadata.type !== void 0 &&
            typeof metadata.type != `string` &&
            arg2.errors.push({
              path: arg3 + `/metadata/type`,
              message: `expected string, got ` + JSON.stringify(metadata.type),
            });
      }
    }
    value.rotation !== void 0 && L4(value.rotation, arg2, arg3 + `/rotation`);
  }
}

function B4(arg1, arg2, arg3) {
  (typeof arg1 == `string` && vBe.test(arg1)) ||
    arg2.errors.push({
      path: arg3,
      message:
        `expected sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
        JSON.stringify(arg1),
    });
}

function V4(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (value.width !== void 0) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (typeof value.width == `string`) {
        let options2 = {
            errors: [],
            partial: options.partial,
          },
          value2 = false;
        if (!value2) {
          let options3 = {
            errors: [],
            partial: options2.partial,
          };
          B4(value.width, options3, arg3 + `/width`);
          options3.errors.length === 0 && (value2 = true);
        }
        value2 ||
          options2.errors.push({
            path: arg3 + `/width`,
            message:
              `expected one of: sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
              JSON.stringify(value.width),
          });
        options2.errors.length > 0 &&
          options.errors.push({
            path: arg3 + `/width`,
            message:
              `expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
              JSON.stringify(value.width),
          });
      } else
        typeof value.width != `number` &&
          options.errors.push({
            path: arg3 + `/width`,
            message:
              `expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
              JSON.stringify(value.width),
          });
      if (options.errors.length > 0 && arg2.transform) {
        let result = arg2.transform(`sizingBehavior`, value.width);
        if ((result !== void 0 && (value.width = result), typeof value.width == `string`)) {
          let options2 = {
              errors: [],
              partial: arg2.partial,
            },
            value2 = false;
          if (!value2) {
            let options3 = {
              errors: [],
              partial: options2.partial,
            };
            B4(value.width, options3, arg3 + `/width`);
            options3.errors.length === 0 && (value2 = true);
          }
          value2 ||
            options2.errors.push({
              path: arg3 + `/width`,
              message:
                `expected one of: sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
                JSON.stringify(value.width),
            });
          options2.errors.length > 0 &&
            arg2.errors.push({
              path: arg3 + `/width`,
              message:
                `expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
                JSON.stringify(value.width),
            });
        } else
          typeof value.width != `number` &&
            arg2.errors.push({
              path: arg3 + `/width`,
              message:
                `expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
                JSON.stringify(value.width),
            });
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
    if (value.height !== void 0) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (typeof value.height == `string`) {
        let options2 = {
            errors: [],
            partial: options.partial,
          },
          value2 = false;
        if (!value2) {
          let options3 = {
            errors: [],
            partial: options2.partial,
          };
          B4(value.height, options3, arg3 + `/height`);
          options3.errors.length === 0 && (value2 = true);
        }
        value2 ||
          options2.errors.push({
            path: arg3 + `/height`,
            message:
              `expected one of: sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
              JSON.stringify(value.height),
          });
        options2.errors.length > 0 &&
          options.errors.push({
            path: arg3 + `/height`,
            message:
              `expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
              JSON.stringify(value.height),
          });
      } else
        typeof value.height != `number` &&
          options.errors.push({
            path: arg3 + `/height`,
            message:
              `expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
              JSON.stringify(value.height),
          });
      if (options.errors.length > 0 && arg2.transform) {
        let result = arg2.transform(`sizingBehavior`, value.height);
        if ((result !== void 0 && (value.height = result), typeof value.height == `string`)) {
          let options2 = {
              errors: [],
              partial: arg2.partial,
            },
            value2 = false;
          if (!value2) {
            let options3 = {
              errors: [],
              partial: options2.partial,
            };
            B4(value.height, options3, arg3 + `/height`);
            options3.errors.length === 0 && (value2 = true);
          }
          value2 ||
            options2.errors.push({
              path: arg3 + `/height`,
              message:
                `expected one of: sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
                JSON.stringify(value.height),
            });
          options2.errors.length > 0 &&
            arg2.errors.push({
              path: arg3 + `/height`,
              message:
                `expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
                JSON.stringify(value.height),
            });
        } else
          typeof value.height != `number` &&
            arg2.errors.push({
              path: arg3 + `/height`,
              message:
                `expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100)), got ` +
                JSON.stringify(value.height),
            });
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
  }
}

function H4(arg1, arg2, arg3) {
  arg1 !== `normal` &&
    arg1 !== `darken` &&
    arg1 !== `multiply` &&
    arg1 !== `linearBurn` &&
    arg1 !== `colorBurn` &&
    arg1 !== `light` &&
    arg1 !== `screen` &&
    arg1 !== `linearDodge` &&
    arg1 !== `colorDodge` &&
    arg1 !== `overlay` &&
    arg1 !== `softLight` &&
    arg1 !== `hardLight` &&
    arg1 !== `difference` &&
    arg1 !== `exclusion` &&
    arg1 !== `hue` &&
    arg1 !== `saturation` &&
    arg1 !== `color` &&
    arg1 !== `luminosity` &&
    arg2.errors.push({
      path: arg3,
      message:
        `expected one of: "normal", "darken", "multiply", "linearBurn", "colorBurn", "light", "screen", "linearDodge", "colorDodge", "overlay", "softLight", "hardLight", "difference", "exclusion", "hue", "saturation", "color", "luminosity", got ` +
        JSON.stringify(arg1),
    });
}

function Ize(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (Array.isArray(value[value2])) {
        value[value2].length < 2 &&
          arg2.errors.push({
            path: arg3 + `/` + value2,
            message: `expected at least 2 items, got ` + JSON.stringify(value[value2].length),
          });
        value[value2].length > 4 &&
          arg2.errors.push({
            path: arg3 + `/` + value2,
            message: `expected at most 4 items, got ` + JSON.stringify(value[value2].length),
          });
        for (let number = 0; number < value[value2].length; number++)
          typeof value[value2][number] != `number` &&
            arg2.errors.push({
              path: arg3 + `/` + value2 + `/` + number,
              message: `expected number, got ` + JSON.stringify(value[value2][number]),
            });
      } else
        typeof value[value2] != `number` &&
          typeof value[value2] != `boolean` &&
          typeof value[value2] != `string` &&
          arg2.errors.push({
            path: arg3 + `/` + value2,
            message:
              `expected one of: number, boolean, string, number[], got ` + JSON.stringify(value[value2]),
          });
  }
}

function Lze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message:
        `expected {type: "blur" | "background_blur" | "glass" | "shadow" | "shader"}, got ` +
        JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    switch (value.type) {
      case `blur`:
        if (typeof arg1 != `object` || !arg1)
          arg2.errors.push({
            path: arg3,
            message: `expected object, got ` + JSON.stringify(arg1),
          });
        else {
          let value2 = arg1;
          for (let value3 of Object.keys(value2))
            value3 !== `enabled` &&
              value3 !== `type` &&
              value3 !== `radius` &&
              arg2.errors.push({
                path: arg3 + `/` + value3,
                message: `unexpected property, got ` + JSON.stringify(value3),
                unexpectedProperty: true,
              });
          value2.enabled !== void 0 && P4(value2.enabled, arg2, arg3 + `/enabled`);
          !arg2.partial && !(`type` in value2)
            ? arg2.errors.push({
                path: arg3 + `/type`,
                message: `missing required property, got ` + JSON.stringify(arg1),
              })
            : value2.type !== void 0 &&
              value2.type !== `blur` &&
              arg2.errors.push({
                path: arg3 + `/type`,
                message: `expected "blur", got ` + JSON.stringify(value2.type),
              });
          value2.radius !== void 0 && L4(value2.radius, arg2, arg3 + `/radius`);
        }
        break;
      case `background_blur`:
        if (typeof arg1 != `object` || !arg1)
          arg2.errors.push({
            path: arg3,
            message: `expected object, got ` + JSON.stringify(arg1),
          });
        else {
          let value2 = arg1;
          for (let value3 of Object.keys(value2))
            value3 !== `enabled` &&
              value3 !== `type` &&
              value3 !== `radius` &&
              arg2.errors.push({
                path: arg3 + `/` + value3,
                message: `unexpected property, got ` + JSON.stringify(value3),
                unexpectedProperty: true,
              });
          value2.enabled !== void 0 && P4(value2.enabled, arg2, arg3 + `/enabled`);
          !arg2.partial && !(`type` in value2)
            ? arg2.errors.push({
                path: arg3 + `/type`,
                message: `missing required property, got ` + JSON.stringify(arg1),
              })
            : value2.type !== void 0 &&
              value2.type !== `background_blur` &&
              arg2.errors.push({
                path: arg3 + `/type`,
                message: `expected "background_blur", got ` + JSON.stringify(value2.type),
              });
          value2.radius !== void 0 && L4(value2.radius, arg2, arg3 + `/radius`);
        }
        break;
      case `glass`:
        if (typeof arg1 != `object` || !arg1)
          arg2.errors.push({
            path: arg3,
            message: `expected object, got ` + JSON.stringify(arg1),
          });
        else {
          let value2 = arg1;
          for (let value3 of Object.keys(value2))
            value3 !== `enabled` &&
              value3 !== `type` &&
              value3 !== `tint` &&
              value3 !== `refraction` &&
              value3 !== `depth` &&
              value3 !== `blur` &&
              arg2.errors.push({
                path: arg3 + `/` + value3,
                message: `unexpected property, got ` + JSON.stringify(value3),
                unexpectedProperty: true,
              });
          if (
            (value2.enabled !== void 0 && P4(value2.enabled, arg2, arg3 + `/enabled`),
            !arg2.partial && !(`type` in value2)
              ? arg2.errors.push({
                  path: arg3 + `/type`,
                  message: `missing required property, got ` + JSON.stringify(arg1),
                })
              : value2.type !== void 0 &&
                value2.type !== `glass` &&
                arg2.errors.push({
                  path: arg3 + `/type`,
                  message: `expected "glass", got ` + JSON.stringify(value2.type),
                }),
            value2.tint !== void 0)
          ) {
            let options = {
              errors: [],
              partial: arg2.partial,
            };
            if (
              (I4(value2.tint, options, arg3 + `/tint`), options.errors.length > 0 && arg2.transform)
            ) {
              let result = arg2.transform(`color`, value2.tint);
              result !== void 0 && (value2.tint = result);
              I4(value2.tint, arg2, arg3 + `/tint`);
            } else for (let value3 of options.errors) arg2.errors.push(value3);
          }
          value2.refraction !== void 0 && L4(value2.refraction, arg2, arg3 + `/refraction`);
          value2.depth !== void 0 && L4(value2.depth, arg2, arg3 + `/depth`);
          value2.blur !== void 0 && L4(value2.blur, arg2, arg3 + `/blur`);
        }
        break;
      case `shadow`:
        if (typeof arg1 != `object` || !arg1)
          arg2.errors.push({
            path: arg3,
            message: `expected object, got ` + JSON.stringify(arg1),
          });
        else {
          let value2 = arg1;
          for (let value3 of Object.keys(value2))
            value3 !== `type` &&
              value3 !== `enabled` &&
              value3 !== `shadowType` &&
              value3 !== `offset` &&
              value3 !== `blur` &&
              value3 !== `color` &&
              value3 !== `blendMode` &&
              arg2.errors.push({
                path: arg3 + `/` + value3,
                message: `unexpected property, got ` + JSON.stringify(value3),
                unexpectedProperty: true,
              });
          if (
            (!arg2.partial && !(`type` in value2)
              ? arg2.errors.push({
                  path: arg3 + `/type`,
                  message: `missing required property, got ` + JSON.stringify(arg1),
                })
              : value2.type !== void 0 &&
                value2.type !== `shadow` &&
                arg2.errors.push({
                  path: arg3 + `/type`,
                  message: `expected "shadow", got ` + JSON.stringify(value2.type),
                }),
            value2.enabled !== void 0 && P4(value2.enabled, arg2, arg3 + `/enabled`),
            value2.shadowType !== void 0 &&
              value2.shadowType !== `inner` &&
              value2.shadowType !== `outer` &&
              arg2.errors.push({
                path: arg3 + `/shadowType`,
                message: `expected one of: "inner", "outer", got ` + JSON.stringify(value2.shadowType),
              }),
            value2.offset !== void 0)
          ) {
            if (typeof value2.offset != `object` || value2.offset === null)
              arg2.errors.push({
                path: arg3 + `/offset`,
                message: `expected object, got ` + JSON.stringify(value2.offset),
              });
            else {
              let offset = value2.offset;
              for (let value3 of Object.keys(offset))
                value3 !== `x` &&
                  value3 !== `y` &&
                  arg2.errors.push({
                    path: arg3 + `/offset/` + value3,
                    message: `unexpected property, got ` + JSON.stringify(value3),
                    unexpectedProperty: true,
                  });
              !arg2.partial && !(`x` in offset)
                ? arg2.errors.push({
                    path: arg3 + `/offset/x`,
                    message: `missing required property, got ` + JSON.stringify(value2.offset),
                  })
                : offset.x !== void 0 && L4(offset.x, arg2, arg3 + `/offset/x`);
              !arg2.partial && !(`y` in offset)
                ? arg2.errors.push({
                    path: arg3 + `/offset/y`,
                    message: `missing required property, got ` + JSON.stringify(value2.offset),
                  })
                : offset.y !== void 0 && L4(offset.y, arg2, arg3 + `/offset/y`);
            }
          }
          if (
            (value2.blur !== void 0 && L4(value2.blur, arg2, arg3 + `/blur`), value2.color !== void 0)
          ) {
            let options = {
              errors: [],
              partial: arg2.partial,
            };
            if (
              (I4(value2.color, options, arg3 + `/color`), options.errors.length > 0 && arg2.transform)
            ) {
              let result = arg2.transform(`color`, value2.color);
              result !== void 0 && (value2.color = result);
              I4(value2.color, arg2, arg3 + `/color`);
            } else for (let value3 of options.errors) arg2.errors.push(value3);
          }
          value2.blendMode !== void 0 && H4(value2.blendMode, arg2, arg3 + `/blendMode`);
        }
        break;
      case `shader`:
        if (typeof arg1 != `object` || !arg1)
          arg2.errors.push({
            path: arg3,
            message: `expected object, got ` + JSON.stringify(arg1),
          });
        else {
          let value2 = arg1;
          for (let value3 of Object.keys(value2))
            value3 !== `type` &&
              value3 !== `enabled` &&
              value3 !== `url` &&
              value3 !== `uniforms` &&
              arg2.errors.push({
                path: arg3 + `/` + value3,
                message: `unexpected property, got ` + JSON.stringify(value3),
                unexpectedProperty: true,
              });
          !arg2.partial && !(`type` in value2)
            ? arg2.errors.push({
                path: arg3 + `/type`,
                message: `missing required property, got ` + JSON.stringify(arg1),
              })
            : value2.type !== void 0 &&
              value2.type !== `shader` &&
              arg2.errors.push({
                path: arg3 + `/type`,
                message: `expected "shader", got ` + JSON.stringify(value2.type),
              });
          value2.enabled !== void 0 && P4(value2.enabled, arg2, arg3 + `/enabled`);
          !arg2.partial && !(`url` in value2)
            ? arg2.errors.push({
                path: arg3 + `/url`,
                message: `missing required property, got ` + JSON.stringify(arg1),
              })
            : value2.url !== void 0 &&
              typeof value2.url != `string` &&
              arg2.errors.push({
                path: arg3 + `/url`,
                message: `expected string, got ` + JSON.stringify(value2.url),
              });
          value2.uniforms !== void 0 && Ize(value2.uniforms, arg2, arg3 + `/uniforms`);
        }
        break;
      default:
        arg2.errors.push({
          path: arg3 + `/type`,
          message:
            `expected one of: "blur", "background_blur", "glass", "shadow", "shader", got ` +
            JSON.stringify(value.type),
        });
    }
  }
}

function Rze(arg1, arg2, arg3) {
  if (Array.isArray(arg1))
    for (let number = 0; number < arg1.length; number++) Lze(arg1[number], arg2, arg3 + `/` + number);
  else Lze(arg1, arg2, arg3);
}

function U4(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    value.effect !== void 0 && Rze(value.effect, arg2, arg3 + `/effect`);
  }
}

function zze(arg1, arg2, arg3) {
  if (!Array.isArray(arg1))
    arg2.errors.push({
      path: arg3,
      message: `expected number[6], got ` + JSON.stringify(arg1),
    });
  else if (arg1.length !== 6)
    arg2.errors.push({
      path: arg3,
      message: `expected number[6], got ` + JSON.stringify(arg1),
    });
  else
    for (let number = 0; number < arg1.length; number++)
      typeof arg1[number] != `number` &&
        arg2.errors.push({
          path: arg3 + `/` + number,
          message: `expected number, got ` + JSON.stringify(arg1[number]),
        });
}

function Bze(arg1, arg2, arg3) {
  let value = false;
  if (!value) {
    let options = {
      errors: [],
      partial: arg2.partial,
    };
    I4(arg1, options, arg3);
    options.errors.length === 0 && (value = true);
  }
  if (!value) {
    if (typeof arg1 != `object` || !arg1)
      arg2.errors.push({
        path: arg3,
        message:
          `expected one of: color hex string (#RRGGBBAA, #RRGGBB or #RGB), "$variable", {type: "color"}, {type: "gradient"}, {type: "image"}, {type: "shader"}, {type: "mesh_gradient"}, got ` +
          JSON.stringify(arg1),
      });
    else {
      let value2 = arg1;
      switch (value2.type) {
        case `color`:
          if (typeof arg1 != `object` || !arg1)
            arg2.errors.push({
              path: arg3,
              message: `expected object, got ` + JSON.stringify(arg1),
            });
          else {
            let value3 = arg1;
            for (let value4 of Object.keys(value3))
              value4 !== `type` &&
                value4 !== `enabled` &&
                value4 !== `blendMode` &&
                value4 !== `color` &&
                arg2.errors.push({
                  path: arg3 + `/` + value4,
                  message: `unexpected property, got ` + JSON.stringify(value4),
                  unexpectedProperty: true,
                });
            if (
              (!arg2.partial && !(`type` in value3)
                ? arg2.errors.push({
                    path: arg3 + `/type`,
                    message: `missing required property, got ` + JSON.stringify(arg1),
                  })
                : value3.type !== void 0 &&
                  value3.type !== `color` &&
                  arg2.errors.push({
                    path: arg3 + `/type`,
                    message: `expected "color", got ` + JSON.stringify(value3.type),
                  }),
              value3.enabled !== void 0 && P4(value3.enabled, arg2, arg3 + `/enabled`),
              value3.blendMode !== void 0 && H4(value3.blendMode, arg2, arg3 + `/blendMode`),
              !arg2.partial && !(`color` in value3))
            )
              arg2.errors.push({
                path: arg3 + `/color`,
                message: `missing required property, got ` + JSON.stringify(arg1),
              });
            else if (value3.color !== void 0) {
              let options = {
                errors: [],
                partial: arg2.partial,
              };
              if (
                (I4(value3.color, options, arg3 + `/color`), options.errors.length > 0 && arg2.transform)
              ) {
                let result = arg2.transform(`color`, value3.color);
                result !== void 0 && (value3.color = result);
                I4(value3.color, arg2, arg3 + `/color`);
              } else for (let value4 of options.errors) arg2.errors.push(value4);
            }
          }
          break;
        case `gradient`:
          if (typeof arg1 != `object` || !arg1)
            arg2.errors.push({
              path: arg3,
              message: `expected object, got ` + JSON.stringify(arg1),
            });
          else {
            let value3 = arg1;
            for (let value4 of Object.keys(value3))
              value4 !== `type` &&
                value4 !== `enabled` &&
                value4 !== `blendMode` &&
                value4 !== `gradientType` &&
                value4 !== `opacity` &&
                value4 !== `center` &&
                value4 !== `size` &&
                value4 !== `rotation` &&
                value4 !== `colors` &&
                arg2.errors.push({
                  path: arg3 + `/` + value4,
                  message: `unexpected property, got ` + JSON.stringify(value4),
                  unexpectedProperty: true,
                });
            if (
              (!arg2.partial && !(`type` in value3)
                ? arg2.errors.push({
                    path: arg3 + `/type`,
                    message: `missing required property, got ` + JSON.stringify(arg1),
                  })
                : value3.type !== void 0 &&
                  value3.type !== `gradient` &&
                  arg2.errors.push({
                    path: arg3 + `/type`,
                    message: `expected "gradient", got ` + JSON.stringify(value3.type),
                  }),
              value3.enabled !== void 0 && P4(value3.enabled, arg2, arg3 + `/enabled`),
              value3.blendMode !== void 0 && H4(value3.blendMode, arg2, arg3 + `/blendMode`),
              value3.gradientType !== void 0 &&
                value3.gradientType !== `linear` &&
                value3.gradientType !== `radial` &&
                value3.gradientType !== `angular` &&
                arg2.errors.push({
                  path: arg3 + `/gradientType`,
                  message:
                    `expected one of: "linear", "radial", "angular", got ` +
                    JSON.stringify(value3.gradientType),
                }),
              value3.opacity !== void 0 && L4(value3.opacity, arg2, arg3 + `/opacity`),
              value3.center !== void 0 && Fze(value3.center, arg2, arg3 + `/center`),
              value3.size !== void 0)
            ) {
              if (typeof value3.size != `object` || value3.size === null)
                arg2.errors.push({
                  path: arg3 + `/size`,
                  message: `expected object, got ` + JSON.stringify(value3.size),
                });
              else {
                let size = value3.size;
                for (let value4 of Object.keys(size))
                  value4 !== `width` &&
                    value4 !== `height` &&
                    arg2.errors.push({
                      path: arg3 + `/size/` + value4,
                      message: `unexpected property, got ` + JSON.stringify(value4),
                      unexpectedProperty: true,
                    });
                size.width !== void 0 && L4(size.width, arg2, arg3 + `/size/width`);
                size.height !== void 0 && L4(size.height, arg2, arg3 + `/size/height`);
              }
            }
            if (
              (value3.rotation !== void 0 && L4(value3.rotation, arg2, arg3 + `/rotation`),
              value3.colors !== void 0)
            ) {
              if (!Array.isArray(value3.colors))
                arg2.errors.push({
                  path: arg3 + `/colors`,
                  message: `expected array, got ` + JSON.stringify(value3.colors),
                });
              else {
                value3.colors.length < 1 &&
                  arg2.errors.push({
                    path: arg3 + `/colors`,
                    message: `expected at least 1 items, got ` + JSON.stringify(value3.colors.length),
                  });
                for (let number = 0; number < value3.colors.length; number++)
                  if (typeof value3.colors[number] != `object` || value3.colors[number] === null)
                    arg2.errors.push({
                      path: arg3 + `/colors/` + number,
                      message: `expected object, got ` + JSON.stringify(value3.colors[number]),
                    });
                  else {
                    let value4 = value3.colors[number];
                    for (let value5 of Object.keys(value4))
                      value5 !== `color` &&
                        value5 !== `position` &&
                        arg2.errors.push({
                          path: arg3 + `/colors/` + number + `/` + value5,
                          message: `unexpected property, got ` + JSON.stringify(value5),
                          unexpectedProperty: true,
                        });
                    if (!arg2.partial && !(`color` in value4))
                      arg2.errors.push({
                        path: arg3 + `/colors/` + number + `/color`,
                        message:
                          `missing required property, got ` + JSON.stringify(value3.colors[number]),
                      });
                    else if (value4.color !== void 0) {
                      let options = {
                        errors: [],
                        partial: arg2.partial,
                      };
                      if (
                        (I4(value4.color, options, arg3 + `/colors/` + number + `/color`),
                        options.errors.length > 0 && arg2.transform)
                      ) {
                        let result = arg2.transform(`color`, value4.color);
                        result !== void 0 && (value4.color = result);
                        I4(value4.color, arg2, arg3 + `/colors/` + number + `/color`);
                      } else for (let value5 of options.errors) arg2.errors.push(value5);
                    }
                    !arg2.partial && !(`position` in value4)
                      ? arg2.errors.push({
                          path: arg3 + `/colors/` + number + `/position`,
                          message:
                            `missing required property, got ` + JSON.stringify(value3.colors[number]),
                        })
                      : value4.position !== void 0 &&
                        L4(value4.position, arg2, arg3 + `/colors/` + number + `/position`);
                  }
              }
            }
          }
          break;
        case `image`:
          if (typeof arg1 != `object` || !arg1)
            arg2.errors.push({
              path: arg3,
              message: `expected object, got ` + JSON.stringify(arg1),
            });
          else {
            let value3 = arg1;
            for (let value4 of Object.keys(value3))
              value4 !== `type` &&
                value4 !== `enabled` &&
                value4 !== `blendMode` &&
                value4 !== `opacity` &&
                value4 !== `url` &&
                value4 !== `mode` &&
                value4 !== `transform` &&
                arg2.errors.push({
                  path: arg3 + `/` + value4,
                  message: `unexpected property, got ` + JSON.stringify(value4),
                  unexpectedProperty: true,
                });
            !arg2.partial && !(`type` in value3)
              ? arg2.errors.push({
                  path: arg3 + `/type`,
                  message: `missing required property, got ` + JSON.stringify(arg1),
                })
              : value3.type !== void 0 &&
                value3.type !== `image` &&
                arg2.errors.push({
                  path: arg3 + `/type`,
                  message: `expected "image", got ` + JSON.stringify(value3.type),
                });
            value3.enabled !== void 0 && P4(value3.enabled, arg2, arg3 + `/enabled`);
            value3.blendMode !== void 0 && H4(value3.blendMode, arg2, arg3 + `/blendMode`);
            value3.opacity !== void 0 && L4(value3.opacity, arg2, arg3 + `/opacity`);
            value3.url !== void 0 &&
              typeof value3.url != `string` &&
              arg2.errors.push({
                path: arg3 + `/url`,
                message: `expected string, got ` + JSON.stringify(value3.url),
              });
            value3.mode !== void 0 &&
              value3.mode !== `cover` &&
              value3.mode !== `contain` &&
              value3.mode !== `stretch` &&
              arg2.errors.push({
                path: arg3 + `/mode`,
                message:
                  `expected one of: "cover", "contain", "stretch", got ` + JSON.stringify(value3.mode),
              });
            value3.transform !== void 0 && zze(value3.transform, arg2, arg3 + `/transform`);
          }
          break;
        case `shader`:
          if (typeof arg1 != `object` || !arg1)
            arg2.errors.push({
              path: arg3,
              message: `expected object, got ` + JSON.stringify(arg1),
            });
          else {
            let value3 = arg1;
            for (let value4 of Object.keys(value3))
              value4 !== `type` &&
                value4 !== `enabled` &&
                value4 !== `blendMode` &&
                value4 !== `opacity` &&
                value4 !== `url` &&
                value4 !== `uniforms` &&
                arg2.errors.push({
                  path: arg3 + `/` + value4,
                  message: `unexpected property, got ` + JSON.stringify(value4),
                  unexpectedProperty: true,
                });
            !arg2.partial && !(`type` in value3)
              ? arg2.errors.push({
                  path: arg3 + `/type`,
                  message: `missing required property, got ` + JSON.stringify(arg1),
                })
              : value3.type !== void 0 &&
                value3.type !== `shader` &&
                arg2.errors.push({
                  path: arg3 + `/type`,
                  message: `expected "shader", got ` + JSON.stringify(value3.type),
                });
            value3.enabled !== void 0 && P4(value3.enabled, arg2, arg3 + `/enabled`);
            value3.blendMode !== void 0 && H4(value3.blendMode, arg2, arg3 + `/blendMode`);
            value3.opacity !== void 0 && L4(value3.opacity, arg2, arg3 + `/opacity`);
            !arg2.partial && !(`url` in value3)
              ? arg2.errors.push({
                  path: arg3 + `/url`,
                  message: `missing required property, got ` + JSON.stringify(arg1),
                })
              : value3.url !== void 0 &&
                typeof value3.url != `string` &&
                arg2.errors.push({
                  path: arg3 + `/url`,
                  message: `expected string, got ` + JSON.stringify(value3.url),
                });
            value3.uniforms !== void 0 && Ize(value3.uniforms, arg2, arg3 + `/uniforms`);
          }
          break;
        case `mesh_gradient`:
          if (typeof arg1 != `object` || !arg1)
            arg2.errors.push({
              path: arg3,
              message: `expected object, got ` + JSON.stringify(arg1),
            });
          else {
            let value3 = arg1;
            for (let value4 of Object.keys(value3))
              value4 !== `type` &&
                value4 !== `enabled` &&
                value4 !== `blendMode` &&
                value4 !== `opacity` &&
                value4 !== `columns` &&
                value4 !== `rows` &&
                value4 !== `colors` &&
                value4 !== `points` &&
                arg2.errors.push({
                  path: arg3 + `/` + value4,
                  message: `unexpected property, got ` + JSON.stringify(value4),
                  unexpectedProperty: true,
                });
            if (
              (!arg2.partial && !(`type` in value3)
                ? arg2.errors.push({
                    path: arg3 + `/type`,
                    message: `missing required property, got ` + JSON.stringify(arg1),
                  })
                : value3.type !== void 0 &&
                  value3.type !== `mesh_gradient` &&
                  arg2.errors.push({
                    path: arg3 + `/type`,
                    message: `expected "mesh_gradient", got ` + JSON.stringify(value3.type),
                  }),
              value3.enabled !== void 0 && P4(value3.enabled, arg2, arg3 + `/enabled`),
              value3.blendMode !== void 0 && H4(value3.blendMode, arg2, arg3 + `/blendMode`),
              value3.opacity !== void 0 && L4(value3.opacity, arg2, arg3 + `/opacity`),
              value3.columns !== void 0 &&
                typeof value3.columns != `number` &&
                arg2.errors.push({
                  path: arg3 + `/columns`,
                  message: `expected number, got ` + JSON.stringify(value3.columns),
                }),
              value3.rows !== void 0 &&
                typeof value3.rows != `number` &&
                arg2.errors.push({
                  path: arg3 + `/rows`,
                  message: `expected number, got ` + JSON.stringify(value3.rows),
                }),
              value3.colors !== void 0)
            ) {
              if (!Array.isArray(value3.colors))
                arg2.errors.push({
                  path: arg3 + `/colors`,
                  message: `expected array, got ` + JSON.stringify(value3.colors),
                });
              else
                for (let number = 0; number < value3.colors.length; number++) {
                  let options = {
                    errors: [],
                    partial: arg2.partial,
                  };
                  if (
                    (I4(value3.colors[number], options, arg3 + `/colors/` + number),
                    options.errors.length > 0 && arg2.transform)
                  ) {
                    let result = arg2.transform(`color`, value3.colors[number]);
                    result !== void 0 && (value3.colors[number] = result);
                    I4(value3.colors[number], arg2, arg3 + `/colors/` + number);
                  } else for (let value4 of options.errors) arg2.errors.push(value4);
                }
            }
            if (value3.points !== void 0) {
              if (!Array.isArray(value3.points))
                arg2.errors.push({
                  path: arg3 + `/points`,
                  message: `expected array, got ` + JSON.stringify(value3.points),
                });
              else
                for (let number = 0; number < value3.points.length; number++)
                  if (Array.isArray(value3.points[number])) {
                    if (value3.points[number].length !== 2)
                      arg2.errors.push({
                        path: arg3 + `/points/` + number,
                        message:
                          `expected either number[2] or object, got ` +
                          JSON.stringify(value3.points[number]),
                      });
                    else
                      for (let number2 = 0; number2 < value3.points[number].length; number2++)
                        typeof value3.points[number][number2] != `number` &&
                          arg2.errors.push({
                            path: arg3 + `/points/` + number + `/` + number2,
                            message:
                              `expected number, got ` + JSON.stringify(value3.points[number][number2]),
                          });
                  } else if (
                    typeof value3.points[number] == `object` &&
                    value3.points[number] !== null
                  ) {
                    let value4 = value3.points[number];
                    for (let value5 of Object.keys(value4))
                      value5 !== `position` &&
                        value5 !== `leftHandle` &&
                        value5 !== `rightHandle` &&
                        value5 !== `topHandle` &&
                        value5 !== `bottomHandle` &&
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/` + value5,
                          message: `unexpected property, got ` + JSON.stringify(value5),
                          unexpectedProperty: true,
                        });
                    if (!arg2.partial && !(`position` in value4))
                      arg2.errors.push({
                        path: arg3 + `/points/` + number + `/position`,
                        message:
                          `missing required property, got ` + JSON.stringify(value3.points[number]),
                      });
                    else if (value4.position !== void 0) {
                      if (!Array.isArray(value4.position))
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/position`,
                          message: `expected number[2], got ` + JSON.stringify(value4.position),
                        });
                      else if (value4.position.length !== 2)
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/position`,
                          message: `expected number[2], got ` + JSON.stringify(value4.position),
                        });
                      else
                        for (let number2 = 0; number2 < value4.position.length; number2++)
                          typeof value4.position[number2] != `number` &&
                            arg2.errors.push({
                              path: arg3 + `/points/` + number + `/position/` + number2,
                              message:
                                `expected number, got ` + JSON.stringify(value4.position[number2]),
                            });
                    }
                    if (value4.leftHandle !== void 0) {
                      if (!Array.isArray(value4.leftHandle))
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/leftHandle`,
                          message: `expected number[2], got ` + JSON.stringify(value4.leftHandle),
                        });
                      else if (value4.leftHandle.length !== 2)
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/leftHandle`,
                          message: `expected number[2], got ` + JSON.stringify(value4.leftHandle),
                        });
                      else
                        for (let number2 = 0; number2 < value4.leftHandle.length; number2++)
                          typeof value4.leftHandle[number2] != `number` &&
                            arg2.errors.push({
                              path: arg3 + `/points/` + number + `/leftHandle/` + number2,
                              message:
                                `expected number, got ` + JSON.stringify(value4.leftHandle[number2]),
                            });
                    }
                    if (value4.rightHandle !== void 0) {
                      if (!Array.isArray(value4.rightHandle))
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/rightHandle`,
                          message: `expected number[2], got ` + JSON.stringify(value4.rightHandle),
                        });
                      else if (value4.rightHandle.length !== 2)
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/rightHandle`,
                          message: `expected number[2], got ` + JSON.stringify(value4.rightHandle),
                        });
                      else
                        for (let number2 = 0; number2 < value4.rightHandle.length; number2++)
                          typeof value4.rightHandle[number2] != `number` &&
                            arg2.errors.push({
                              path: arg3 + `/points/` + number + `/rightHandle/` + number2,
                              message:
                                `expected number, got ` + JSON.stringify(value4.rightHandle[number2]),
                            });
                    }
                    if (value4.topHandle !== void 0) {
                      if (!Array.isArray(value4.topHandle))
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/topHandle`,
                          message: `expected number[2], got ` + JSON.stringify(value4.topHandle),
                        });
                      else if (value4.topHandle.length !== 2)
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/topHandle`,
                          message: `expected number[2], got ` + JSON.stringify(value4.topHandle),
                        });
                      else
                        for (let number2 = 0; number2 < value4.topHandle.length; number2++)
                          typeof value4.topHandle[number2] != `number` &&
                            arg2.errors.push({
                              path: arg3 + `/points/` + number + `/topHandle/` + number2,
                              message:
                                `expected number, got ` + JSON.stringify(value4.topHandle[number2]),
                            });
                    }
                    if (value4.bottomHandle !== void 0) {
                      if (!Array.isArray(value4.bottomHandle))
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/bottomHandle`,
                          message: `expected number[2], got ` + JSON.stringify(value4.bottomHandle),
                        });
                      else if (value4.bottomHandle.length !== 2)
                        arg2.errors.push({
                          path: arg3 + `/points/` + number + `/bottomHandle`,
                          message: `expected number[2], got ` + JSON.stringify(value4.bottomHandle),
                        });
                      else
                        for (let number2 = 0; number2 < value4.bottomHandle.length; number2++)
                          typeof value4.bottomHandle[number2] != `number` &&
                            arg2.errors.push({
                              path: arg3 + `/points/` + number + `/bottomHandle/` + number2,
                              message:
                                `expected number, got ` + JSON.stringify(value4.bottomHandle[number2]),
                            });
                    }
                  } else
                    arg2.errors.push({
                      path: arg3 + `/points/` + number,
                      message:
                        `expected either number[2] or object, got ` +
                        JSON.stringify(value3.points[number]),
                    });
            }
          }
          break;
        default:
          arg2.errors.push({
            path: arg3 + `/type`,
            message:
              `expected one of: "color", "gradient", "image", "shader", "mesh_gradient", got ` +
              JSON.stringify(value2.type),
          });
      }
    }
  }
}

export {
  B4,
  Bze,
  F4,
  I4,
  L4,
  Mze,
  N4,
  P4,
  R4,
  Rze,
  U4,
  V4,
  getLocale,
  gze,
  j4,
  jze,
  kze,
  subscribeLocale,
  vze,
  yze,
  z4,
};
