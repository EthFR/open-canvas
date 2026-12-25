import { B4, Bze, F4, I4, L4, N4, P4, R4, U4, V4, bde, ro, toESModule, z4 } from "../runtime.js";

function W4(arg1, arg2, arg3) {
  if (Array.isArray(arg1))
    for (let number = 0; number < arg1.length; number++) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (
        (Bze(arg1[number], options, arg3 + `/` + number), options.errors.length > 0 && arg2.transform)
      ) {
        let result = arg2.transform(`color`, arg1[number]);
        result !== void 0 && (arg1[number] = result);
        Bze(arg1[number], arg2, arg3 + `/` + number);
      } else for (let value of options.errors) arg2.errors.push(value);
    }
  else Bze(arg1, arg2, arg3);
}

function Vze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (value.stroke !== void 0) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if ((W4(value.stroke, options, arg3 + `/stroke`), options.errors.length > 0 && arg2.transform)) {
        let result = arg2.transform(`color`, value.stroke);
        result !== void 0 && (value.stroke = result);
        W4(value.stroke, arg2, arg3 + `/stroke`);
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
    if (value.strokeWidth !== void 0) {
      let value2 = false;
      if (!value2) {
        let options = {
          errors: [],
          partial: arg2.partial,
        };
        L4(value.strokeWidth, options, arg3 + `/strokeWidth`);
        options.errors.length === 0 && (value2 = true);
      }
      if (!value2) {
        let options = {
          errors: [],
          partial: arg2.partial,
        };
        if (typeof value.strokeWidth != `object` || value.strokeWidth === null)
          options.errors.push({
            path: arg3 + `/strokeWidth`,
            message: `expected object, got ` + JSON.stringify(value.strokeWidth),
          });
        else {
          let strokeWidth = value.strokeWidth;
          for (let value3 of Object.keys(strokeWidth))
            value3 !== `top` &&
              value3 !== `right` &&
              value3 !== `bottom` &&
              value3 !== `left` &&
              options.errors.push({
                path: arg3 + `/strokeWidth/` + value3,
                message: `unexpected property, got ` + JSON.stringify(value3),
                unexpectedProperty: true,
              });
          strokeWidth.top !== void 0 && L4(strokeWidth.top, options, arg3 + `/strokeWidth/top`);
          strokeWidth.right !== void 0 && L4(strokeWidth.right, options, arg3 + `/strokeWidth/right`);
          strokeWidth.bottom !== void 0 && L4(strokeWidth.bottom, options, arg3 + `/strokeWidth/bottom`);
          strokeWidth.left !== void 0 && L4(strokeWidth.left, options, arg3 + `/strokeWidth/left`);
        }
        options.errors.length === 0 && (value2 = true);
      }
      value2 ||
        arg2.errors.push({
          path: arg3 + `/strokeWidth`,
          message:
            `expected one of: number, "$variable", object, got ` + JSON.stringify(value.strokeWidth),
        });
    }
    if (
      (value.strokeLinecap !== void 0 &&
        value.strokeLinecap !== `butt` &&
        value.strokeLinecap !== `round` &&
        value.strokeLinecap !== `square` &&
        arg2.errors.push({
          path: arg3 + `/strokeLinecap`,
          message:
            `expected one of: "butt", "round", "square", got ` + JSON.stringify(value.strokeLinecap),
        }),
      value.strokeLinejoin !== void 0 &&
        value.strokeLinejoin !== `miter` &&
        value.strokeLinejoin !== `bevel` &&
        value.strokeLinejoin !== `round` &&
        arg2.errors.push({
          path: arg3 + `/strokeLinejoin`,
          message:
            `expected one of: "miter", "bevel", "round", got ` + JSON.stringify(value.strokeLinejoin),
        }),
      value.strokeAlignment !== void 0 &&
        value.strokeAlignment !== `inner` &&
        value.strokeAlignment !== `center` &&
        value.strokeAlignment !== `outer` &&
        arg2.errors.push({
          path: arg3 + `/strokeAlignment`,
          message:
            `expected one of: "inner", "center", "outer", got ` + JSON.stringify(value.strokeAlignment),
        }),
      value.strokeDash !== void 0)
    ) {
      if (!Array.isArray(value.strokeDash))
        arg2.errors.push({
          path: arg3 + `/strokeDash`,
          message: `expected array, got ` + JSON.stringify(value.strokeDash),
        });
      else
        for (let number = 0; number < value.strokeDash.length; number++)
          typeof value.strokeDash[number] != `number` &&
            arg2.errors.push({
              path: arg3 + `/strokeDash/` + number,
              message: `expected number, got ` + JSON.stringify(value.strokeDash[number]),
            });
    }
  }
}

function G4(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (value.fill !== void 0) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if ((W4(value.fill, options, arg3 + `/fill`), options.errors.length > 0 && arg2.transform)) {
        let result = arg2.transform(`color`, value.fill);
        result !== void 0 && (value.fill = result);
        W4(value.fill, arg2, arg3 + `/fill`);
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
  }
  U4(arg1, arg2, arg3);
  Vze(arg1, arg2, arg3);
}

function Hze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (value.cornerRadius !== void 0) {
      if (Array.isArray(value.cornerRadius)) {
        if (value.cornerRadius.length !== 4)
          arg2.errors.push({
            path: arg3 + `/cornerRadius`,
            message:
              `expected one of: number, "$variable", (number | "$variable")[4], got ` +
              JSON.stringify(value.cornerRadius),
          });
        else
          for (let number = 0; number < value.cornerRadius.length; number++)
            L4(value.cornerRadius[number], arg2, arg3 + `/cornerRadius/` + number);
      } else {
        let options = {
            errors: [],
            partial: arg2.partial,
          },
          value2 = false;
        if (!value2) {
          let options2 = {
            errors: [],
            partial: options.partial,
          };
          L4(value.cornerRadius, options2, arg3 + `/cornerRadius`);
          options2.errors.length === 0 && (value2 = true);
        }
        value2 ||
          options.errors.push({
            path: arg3 + `/cornerRadius`,
            message: `expected either number or "$variable", got ` + JSON.stringify(value.cornerRadius),
          });
        options.errors.length > 0 &&
          arg2.errors.push({
            path: arg3 + `/cornerRadius`,
            message:
              `expected one of: number, "$variable", (number | "$variable")[4], got ` +
              JSON.stringify(value.cornerRadius),
          });
      }
    }
  }
  z4(arg1, arg2, arg3);
  V4(arg1, arg2, arg3);
  G4(arg1, arg2, arg3);
}

function Uze(arg1, arg2, arg3) {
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

function K4(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    value.reusable !== void 0 &&
      (typeof value.reusable == `object` && value.reusable !== null
        ? Uze(value.reusable, arg2, arg3 + `/reusable`)
        : typeof value.reusable != `boolean` &&
          arg2.errors.push({
            path: arg3 + `/reusable`,
            message: `expected either boolean or variant, got ` + JSON.stringify(value.reusable),
          }));
  }
}

function Wze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (
      (value.layout !== void 0 &&
        value.layout !== `none` &&
        value.layout !== `vertical` &&
        value.layout !== `horizontal` &&
        arg2.errors.push({
          path: arg3 + `/layout`,
          message:
            `expected one of: "none", "vertical", "horizontal", got ` + JSON.stringify(value.layout),
        }),
      value.gap !== void 0 && L4(value.gap, arg2, arg3 + `/gap`),
      value.layoutIncludeStroke !== void 0 &&
        typeof value.layoutIncludeStroke != `boolean` &&
        arg2.errors.push({
          path: arg3 + `/layoutIncludeStroke`,
          message: `expected boolean, got ` + JSON.stringify(value.layoutIncludeStroke),
        }),
      value.padding !== void 0)
    ) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (Array.isArray(value.padding)) {
        let value2 = false;
        if (!value2) {
          let options2 = {
            errors: [],
            partial: options.partial,
          };
          if (value.padding.length !== 2)
            options2.errors.push({
              path: arg3 + `/padding`,
              message: `expected (number | "$variable")[2], got ` + JSON.stringify(value.padding),
            });
          else
            for (let number = 0; number < value.padding.length; number++)
              L4(value.padding[number], options2, arg3 + `/padding/` + number);
          options2.errors.length === 0 && (value2 = true);
        }
        if (!value2) {
          let options2 = {
            errors: [],
            partial: options.partial,
          };
          if (value.padding.length !== 4)
            options2.errors.push({
              path: arg3 + `/padding`,
              message: `expected (number | "$variable")[4], got ` + JSON.stringify(value.padding),
            });
          else
            for (let number = 0; number < value.padding.length; number++)
              L4(value.padding[number], options2, arg3 + `/padding/` + number);
          options2.errors.length === 0 && (value2 = true);
        }
        value2 ||
          options.errors.push({
            path: arg3 + `/padding`,
            message:
              `expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable, got ` +
              JSON.stringify(value.padding),
          });
      } else {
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
          L4(value.padding, options3, arg3 + `/padding`);
          options3.errors.length === 0 && (value2 = true);
        }
        value2 ||
          options2.errors.push({
            path: arg3 + `/padding`,
            message:
              `expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable, got ` +
              JSON.stringify(value.padding),
          });
        options2.errors.length > 0 &&
          options.errors.push({
            path: arg3 + `/padding`,
            message:
              `expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable, got ` +
              JSON.stringify(value.padding),
          });
      }
      if (options.errors.length > 0 && arg2.transform) {
        let result = arg2.transform(`padding`, value.padding);
        if ((result !== void 0 && (value.padding = result), Array.isArray(value.padding))) {
          let value2 = false;
          if (!value2) {
            let options2 = {
              errors: [],
              partial: arg2.partial,
            };
            if (value.padding.length !== 2)
              options2.errors.push({
                path: arg3 + `/padding`,
                message: `expected (number | "$variable")[2], got ` + JSON.stringify(value.padding),
              });
            else
              for (let number = 0; number < value.padding.length; number++)
                L4(value.padding[number], options2, arg3 + `/padding/` + number);
            options2.errors.length === 0 && (value2 = true);
          }
          if (!value2) {
            let options2 = {
              errors: [],
              partial: arg2.partial,
            };
            if (value.padding.length !== 4)
              options2.errors.push({
                path: arg3 + `/padding`,
                message: `expected (number | "$variable")[4], got ` + JSON.stringify(value.padding),
              });
            else
              for (let number = 0; number < value.padding.length; number++)
                L4(value.padding[number], options2, arg3 + `/padding/` + number);
            options2.errors.length === 0 && (value2 = true);
          }
          value2 ||
            arg2.errors.push({
              path: arg3 + `/padding`,
              message:
                `expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable, got ` +
                JSON.stringify(value.padding),
            });
        } else {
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
            L4(value.padding, options3, arg3 + `/padding`);
            options3.errors.length === 0 && (value2 = true);
          }
          value2 ||
            options2.errors.push({
              path: arg3 + `/padding`,
              message:
                `expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable, got ` +
                JSON.stringify(value.padding),
            });
          options2.errors.length > 0 &&
            arg2.errors.push({
              path: arg3 + `/padding`,
              message:
                `expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable, got ` +
                JSON.stringify(value.padding),
            });
        }
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
    if (value.justifyContent !== void 0) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (
        (value.justifyContent !== `start` &&
          value.justifyContent !== `center` &&
          value.justifyContent !== `end` &&
          value.justifyContent !== `space_between` &&
          value.justifyContent !== `space_around` &&
          options.errors.push({
            path: arg3 + `/justifyContent`,
            message:
              `expected one of: "start", "center", "end", "space_between", "space_around", got ` +
              JSON.stringify(value.justifyContent),
          }),
        options.errors.length > 0 && arg2.transform)
      ) {
        let result = arg2.transform(`justifyContent`, value.justifyContent);
        result !== void 0 && (value.justifyContent = result);
        value.justifyContent !== `start` &&
          value.justifyContent !== `center` &&
          value.justifyContent !== `end` &&
          value.justifyContent !== `space_between` &&
          value.justifyContent !== `space_around` &&
          arg2.errors.push({
            path: arg3 + `/justifyContent`,
            message:
              `expected one of: "start", "center", "end", "space_between", "space_around", got ` +
              JSON.stringify(value.justifyContent),
          });
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
    if (value.alignItems !== void 0) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (
        (value.alignItems !== `start` &&
          value.alignItems !== `center` &&
          value.alignItems !== `end` &&
          options.errors.push({
            path: arg3 + `/alignItems`,
            message:
              `expected one of: "start", "center", "end", got ` + JSON.stringify(value.alignItems),
          }),
        options.errors.length > 0 && arg2.transform)
      ) {
        let result = arg2.transform(`alignItems`, value.alignItems);
        result !== void 0 && (value.alignItems = result);
        value.alignItems !== `start` &&
          value.alignItems !== `center` &&
          value.alignItems !== `end` &&
          arg2.errors.push({
            path: arg3 + `/alignItems`,
            message:
              `expected one of: "start", "center", "end", got ` + JSON.stringify(value.alignItems),
          });
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
  }
}

function Gze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `type` &&
        value2 !== `reusable` &&
        value2 !== `clip` &&
        value2 !== `placeholder` &&
        value2 !== `cornerRadius` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash` &&
        value2 !== `children` &&
        value2 !== `layout` &&
        value2 !== `gap` &&
        value2 !== `layoutIncludeStroke` &&
        value2 !== `padding` &&
        value2 !== `justifyContent` &&
        value2 !== `alignItems`
      ) {
        if (arg2.transform) {
          let result = arg2.transform(`propertyAlias`, value2);
          if (
            typeof result == `string` &&
            (result === `type` ||
              result === `reusable` ||
              result === `clip` ||
              result === `placeholder` ||
              result === `cornerRadius` ||
              result === `x` ||
              result === `y` ||
              result === `id` ||
              result === `name` ||
              result === `context` ||
              result === `theme` ||
              result === `enabled` ||
              result === `opacity` ||
              result === `flipX` ||
              result === `flipY` ||
              result === `layoutPosition` ||
              result === `metadata` ||
              result === `rotation` ||
              result === `width` ||
              result === `height` ||
              result === `fill` ||
              result === `effect` ||
              result === `stroke` ||
              result === `strokeWidth` ||
              result === `strokeLinecap` ||
              result === `strokeLinejoin` ||
              result === `strokeAlignment` ||
              result === `strokeDash` ||
              result === `children` ||
              result === `layout` ||
              result === `gap` ||
              result === `layoutIncludeStroke` ||
              result === `padding` ||
              result === `justifyContent` ||
              result === `alignItems`) &&
            !(result in value)
          ) {
            value[result] = value[value2];
            delete value[value2];
            continue;
          }
        }
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
      }
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `variants` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "variants", got ` + JSON.stringify(value.type),
          }),
      value.reusable !== void 0)
    ) {
      if (typeof value.reusable != `object` || value.reusable === null)
        arg2.errors.push({
          path: arg3 + `/reusable`,
          message: `expected object, got ` + JSON.stringify(value.reusable),
        });
      else {
        let reusable = value.reusable;
        for (let value2 of Object.keys(reusable))
          if (!Array.isArray(reusable[value2]))
            arg2.errors.push({
              path: arg3 + `/reusable/` + value2,
              message: `expected array, got ` + JSON.stringify(reusable[value2]),
            });
          else
            for (let number = 0; number < reusable[value2].length; number++)
              typeof reusable[value2][number] != `string` &&
                arg2.errors.push({
                  path: arg3 + `/reusable/` + value2 + `/` + number,
                  message: `expected string, got ` + JSON.stringify(reusable[value2][number]),
                });
      }
    }
    value.clip !== void 0 && P4(value.clip, arg2, arg3 + `/clip`);
    value.placeholder !== void 0 &&
      typeof value.placeholder != `boolean` &&
      arg2.errors.push({
        path: arg3 + `/placeholder`,
        message: `expected boolean, got ` + JSON.stringify(value.placeholder),
      });
  }
  Hze(arg1, arg2, arg3);
  cBe(arg1, arg2, arg3);
  Wze(arg1, arg2, arg3);
}

function Kze(arg1, arg2, arg3) {
  if (
    (z4(arg1, arg2, arg3),
    K4(arg1, arg2, arg3),
    cBe(arg1, arg2, arg3),
    U4(arg1, arg2, arg3),
    typeof arg1 != `object` || !arg1)
  )
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `type` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `children` &&
        value2 !== `effect` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `group` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "group", got ` + JSON.stringify(value.type),
          }),
      value.width !== void 0)
    ) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if ((B4(value.width, options, arg3 + `/width`), options.errors.length > 0 && arg2.transform)) {
        let result = arg2.transform(`sizingBehavior`, value.width);
        result !== void 0 && (value.width = result);
        B4(value.width, arg2, arg3 + `/width`);
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
    if (value.height !== void 0) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if ((B4(value.height, options, arg3 + `/height`), options.errors.length > 0 && arg2.transform)) {
        let result = arg2.transform(`sizingBehavior`, value.height);
        result !== void 0 && (value.height = result);
        B4(value.height, arg2, arg3 + `/height`);
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
  }
}

function qze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `type` &&
        value2 !== `cornerRadius` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash` &&
        value2 !== `reusable`
      ) {
        if (arg2.transform) {
          let result = arg2.transform(`propertyAlias`, value2);
          if (
            typeof result == `string` &&
            (result === `type` ||
              result === `cornerRadius` ||
              result === `x` ||
              result === `y` ||
              result === `id` ||
              result === `name` ||
              result === `context` ||
              result === `theme` ||
              result === `enabled` ||
              result === `opacity` ||
              result === `flipX` ||
              result === `flipY` ||
              result === `layoutPosition` ||
              result === `metadata` ||
              result === `rotation` ||
              result === `width` ||
              result === `height` ||
              result === `fill` ||
              result === `effect` ||
              result === `stroke` ||
              result === `strokeWidth` ||
              result === `strokeLinecap` ||
              result === `strokeLinejoin` ||
              result === `strokeAlignment` ||
              result === `strokeDash` ||
              result === `reusable`) &&
            !(result in value)
          ) {
            value[result] = value[value2];
            delete value[value2];
            continue;
          }
        }
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
      }
    !arg2.partial && !(`type` in value)
      ? arg2.errors.push({
          path: arg3 + `/type`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.type !== void 0 &&
        value.type !== `rectangle` &&
        arg2.errors.push({
          path: arg3 + `/type`,
          message: `expected "rectangle", got ` + JSON.stringify(value.type),
        });
  }
  Hze(arg1, arg2, arg3);
  K4(arg1, arg2, arg3);
}

function Jze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `type` &&
        value2 !== `innerRadius` &&
        value2 !== `startAngle` &&
        value2 !== `sweepAngle` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash`
      ) {
        if (arg2.transform) {
          let result = arg2.transform(`propertyAlias`, value2);
          if (
            typeof result == `string` &&
            (result === `type` ||
              result === `innerRadius` ||
              result === `startAngle` ||
              result === `sweepAngle` ||
              result === `x` ||
              result === `y` ||
              result === `id` ||
              result === `name` ||
              result === `context` ||
              result === `theme` ||
              result === `enabled` ||
              result === `opacity` ||
              result === `flipX` ||
              result === `flipY` ||
              result === `layoutPosition` ||
              result === `metadata` ||
              result === `rotation` ||
              result === `reusable` ||
              result === `width` ||
              result === `height` ||
              result === `fill` ||
              result === `effect` ||
              result === `stroke` ||
              result === `strokeWidth` ||
              result === `strokeLinecap` ||
              result === `strokeLinejoin` ||
              result === `strokeAlignment` ||
              result === `strokeDash`) &&
            !(result in value)
          ) {
            value[result] = value[value2];
            delete value[value2];
            continue;
          }
        }
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
      }
    !arg2.partial && !(`type` in value)
      ? arg2.errors.push({
          path: arg3 + `/type`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.type !== void 0 &&
        value.type !== `ellipse` &&
        arg2.errors.push({
          path: arg3 + `/type`,
          message: `expected "ellipse", got ` + JSON.stringify(value.type),
        });
    value.innerRadius !== void 0 && L4(value.innerRadius, arg2, arg3 + `/innerRadius`);
    value.startAngle !== void 0 && L4(value.startAngle, arg2, arg3 + `/startAngle`);
    value.sweepAngle !== void 0 && L4(value.sweepAngle, arg2, arg3 + `/sweepAngle`);
  }
  z4(arg1, arg2, arg3);
  K4(arg1, arg2, arg3);
  V4(arg1, arg2, arg3);
  G4(arg1, arg2, arg3);
}

function Yze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `type` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash`
      ) {
        if (arg2.transform) {
          let result = arg2.transform(`propertyAlias`, value2);
          if (
            typeof result == `string` &&
            (result === `type` ||
              result === `x` ||
              result === `y` ||
              result === `id` ||
              result === `name` ||
              result === `context` ||
              result === `theme` ||
              result === `enabled` ||
              result === `opacity` ||
              result === `flipX` ||
              result === `flipY` ||
              result === `layoutPosition` ||
              result === `metadata` ||
              result === `rotation` ||
              result === `reusable` ||
              result === `width` ||
              result === `height` ||
              result === `fill` ||
              result === `effect` ||
              result === `stroke` ||
              result === `strokeWidth` ||
              result === `strokeLinecap` ||
              result === `strokeLinejoin` ||
              result === `strokeAlignment` ||
              result === `strokeDash`) &&
            !(result in value)
          ) {
            value[result] = value[value2];
            delete value[value2];
            continue;
          }
        }
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
      }
    !arg2.partial && !(`type` in value)
      ? arg2.errors.push({
          path: arg3 + `/type`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.type !== void 0 &&
        value.type !== `line` &&
        arg2.errors.push({
          path: arg3 + `/type`,
          message: `expected "line", got ` + JSON.stringify(value.type),
        });
  }
  z4(arg1, arg2, arg3);
  K4(arg1, arg2, arg3);
  V4(arg1, arg2, arg3);
  G4(arg1, arg2, arg3);
}

function Xze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `fillRule` &&
        value2 !== `geometry` &&
        value2 !== `viewBox` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash` &&
        value2 !== `type` &&
        arg2.transform
      ) {
        let result = arg2.transform(`propertyAlias`, value2);
        if (
          typeof result == `string` &&
          (result === `fillRule` ||
            result === `geometry` ||
            result === `viewBox` ||
            result === `x` ||
            result === `y` ||
            result === `id` ||
            result === `name` ||
            result === `context` ||
            result === `theme` ||
            result === `enabled` ||
            result === `opacity` ||
            result === `flipX` ||
            result === `flipY` ||
            result === `layoutPosition` ||
            result === `metadata` ||
            result === `rotation` ||
            result === `reusable` ||
            result === `width` ||
            result === `height` ||
            result === `fill` ||
            result === `effect` ||
            result === `stroke` ||
            result === `strokeWidth` ||
            result === `strokeLinecap` ||
            result === `strokeLinejoin` ||
            result === `strokeAlignment` ||
            result === `strokeDash` ||
            result === `type`) &&
          !(result in value)
        ) {
          value[result] = value[value2];
          delete value[value2];
          continue;
        }
      }
    if (
      (value.fillRule !== void 0 &&
        value.fillRule !== `nonzero` &&
        value.fillRule !== `evenodd` &&
        arg2.errors.push({
          path: arg3 + `/fillRule`,
          message: `expected one of: "nonzero", "evenodd", got ` + JSON.stringify(value.fillRule),
        }),
      value.geometry !== void 0 &&
        typeof value.geometry != `string` &&
        arg2.errors.push({
          path: arg3 + `/geometry`,
          message: `expected string, got ` + JSON.stringify(value.geometry),
        }),
      value.viewBox !== void 0)
    ) {
      if (!Array.isArray(value.viewBox))
        arg2.errors.push({
          path: arg3 + `/viewBox`,
          message: `expected number[4], got ` + JSON.stringify(value.viewBox),
        });
      else if (value.viewBox.length !== 4)
        arg2.errors.push({
          path: arg3 + `/viewBox`,
          message: `expected number[4], got ` + JSON.stringify(value.viewBox),
        });
      else
        for (let number = 0; number < value.viewBox.length; number++)
          typeof value.viewBox[number] != `number` &&
            arg2.errors.push({
              path: arg3 + `/viewBox/` + number,
              message: `expected number, got ` + JSON.stringify(value.viewBox[number]),
            });
    }
  }
  if (
    (z4(arg1, arg2, arg3),
    K4(arg1, arg2, arg3),
    V4(arg1, arg2, arg3),
    G4(arg1, arg2, arg3),
    typeof arg1 != `object` || !arg1)
  )
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `type` &&
        value2 !== `fillRule` &&
        value2 !== `geometry` &&
        value2 !== `viewBox` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    !arg2.partial && !(`type` in value)
      ? arg2.errors.push({
          path: arg3 + `/type`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.type !== void 0 &&
        value.type !== `path` &&
        arg2.errors.push({
          path: arg3 + `/type`,
          message: `expected "path", got ` + JSON.stringify(value.type),
        });
  }
}

function Zze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `type` &&
        value2 !== `polygonCount` &&
        value2 !== `cornerRadius` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash`
      ) {
        if (arg2.transform) {
          let result = arg2.transform(`propertyAlias`, value2);
          if (
            typeof result == `string` &&
            (result === `type` ||
              result === `polygonCount` ||
              result === `cornerRadius` ||
              result === `x` ||
              result === `y` ||
              result === `id` ||
              result === `name` ||
              result === `context` ||
              result === `theme` ||
              result === `enabled` ||
              result === `opacity` ||
              result === `flipX` ||
              result === `flipY` ||
              result === `layoutPosition` ||
              result === `metadata` ||
              result === `rotation` ||
              result === `reusable` ||
              result === `width` ||
              result === `height` ||
              result === `fill` ||
              result === `effect` ||
              result === `stroke` ||
              result === `strokeWidth` ||
              result === `strokeLinecap` ||
              result === `strokeLinejoin` ||
              result === `strokeAlignment` ||
              result === `strokeDash`) &&
            !(result in value)
          ) {
            value[result] = value[value2];
            delete value[value2];
            continue;
          }
        }
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
      }
    !arg2.partial && !(`type` in value)
      ? arg2.errors.push({
          path: arg3 + `/type`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.type !== void 0 &&
        value.type !== `polygon` &&
        arg2.errors.push({
          path: arg3 + `/type`,
          message: `expected "polygon", got ` + JSON.stringify(value.type),
        });
    value.polygonCount !== void 0 && L4(value.polygonCount, arg2, arg3 + `/polygonCount`);
    value.cornerRadius !== void 0 && L4(value.cornerRadius, arg2, arg3 + `/cornerRadius`);
  }
  z4(arg1, arg2, arg3);
  K4(arg1, arg2, arg3);
  V4(arg1, arg2, arg3);
  G4(arg1, arg2, arg3);
}

function Qze(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (
      (value.fontFamily !== void 0 && R4(value.fontFamily, arg2, arg3 + `/fontFamily`),
      value.fontSize !== void 0 && L4(value.fontSize, arg2, arg3 + `/fontSize`),
      value.fontWeight !== void 0)
    ) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (
        (R4(value.fontWeight, options, arg3 + `/fontWeight`),
        options.errors.length > 0 && arg2.transform)
      ) {
        let result = arg2.transform(`fontWeight`, value.fontWeight);
        result !== void 0 && (value.fontWeight = result);
        R4(value.fontWeight, arg2, arg3 + `/fontWeight`);
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
    if (
      (value.letterSpacing !== void 0 && L4(value.letterSpacing, arg2, arg3 + `/letterSpacing`),
      value.fontStyle !== void 0 && R4(value.fontStyle, arg2, arg3 + `/fontStyle`),
      value.underline !== void 0 && P4(value.underline, arg2, arg3 + `/underline`),
      value.lineHeight !== void 0 && L4(value.lineHeight, arg2, arg3 + `/lineHeight`),
      value.textAlign !== void 0)
    ) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (
        (value.textAlign !== `left` &&
          value.textAlign !== `center` &&
          value.textAlign !== `right` &&
          value.textAlign !== `justify` &&
          options.errors.push({
            path: arg3 + `/textAlign`,
            message:
              `expected one of: "left", "center", "right", "justify", got ` +
              JSON.stringify(value.textAlign),
          }),
        options.errors.length > 0 && arg2.transform)
      ) {
        let result = arg2.transform(`textAlign`, value.textAlign);
        result !== void 0 && (value.textAlign = result);
        value.textAlign !== `left` &&
          value.textAlign !== `center` &&
          value.textAlign !== `right` &&
          value.textAlign !== `justify` &&
          arg2.errors.push({
            path: arg3 + `/textAlign`,
            message:
              `expected one of: "left", "center", "right", "justify", got ` +
              JSON.stringify(value.textAlign),
          });
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
    if (value.textAlignVertical !== void 0) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (
        (value.textAlignVertical !== `top` &&
          value.textAlignVertical !== `middle` &&
          value.textAlignVertical !== `bottom` &&
          options.errors.push({
            path: arg3 + `/textAlignVertical`,
            message:
              `expected one of: "top", "middle", "bottom", got ` +
              JSON.stringify(value.textAlignVertical),
          }),
        options.errors.length > 0 && arg2.transform)
      ) {
        let result = arg2.transform(`textAlignVertical`, value.textAlignVertical);
        result !== void 0 && (value.textAlignVertical = result);
        value.textAlignVertical !== `top` &&
          value.textAlignVertical !== `middle` &&
          value.textAlignVertical !== `bottom` &&
          arg2.errors.push({
            path: arg3 + `/textAlignVertical`,
            message:
              `expected one of: "top", "middle", "bottom", got ` +
              JSON.stringify(value.textAlignVertical),
          });
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
    value.strikethrough !== void 0 && P4(value.strikethrough, arg2, arg3 + `/strikethrough`);
    value.href !== void 0 &&
      typeof value.href != `string` &&
      arg2.errors.push({
        path: arg3 + `/href`,
        message: `expected string, got ` + JSON.stringify(value.href),
      });
  }
}

function $ze(arg1, arg2, arg3) {
  if (Array.isArray(arg1)) {
    for (let number = 0; number < arg1.length; number++)
      if (
        (Qze(arg1[number], arg2, arg3 + `/` + number),
        typeof arg1[number] != `object` || arg1[number] === null)
      )
        arg2.errors.push({
          path: arg3 + `/` + number,
          message: `expected object, got ` + JSON.stringify(arg1[number]),
        });
      else {
        let value = arg1[number];
        for (let value2 of Object.keys(value))
          value2 !== `content` &&
            value2 !== `fontFamily` &&
            value2 !== `fontSize` &&
            value2 !== `fontWeight` &&
            value2 !== `letterSpacing` &&
            value2 !== `fontStyle` &&
            value2 !== `underline` &&
            value2 !== `lineHeight` &&
            value2 !== `textAlign` &&
            value2 !== `textAlignVertical` &&
            value2 !== `strikethrough` &&
            value2 !== `href` &&
            arg2.errors.push({
              path: arg3 + `/` + number + `/` + value2,
              message: `unexpected property, got ` + JSON.stringify(value2),
              unexpectedProperty: true,
            });
        value.content !== void 0 &&
          typeof value.content != `string` &&
          arg2.errors.push({
            path: arg3 + `/` + number + `/content`,
            message: `expected string, got ` + JSON.stringify(value.content),
          });
      }
  } else
    typeof arg1 != `string` &&
      arg2.errors.push({
        path: arg3,
        message: `expected either string or textStyle[], got ` + JSON.stringify(arg1),
      });
}

function eBe(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `type` &&
        value2 !== `content` &&
        value2 !== `textGrowth` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash` &&
        value2 !== `fontFamily` &&
        value2 !== `fontSize` &&
        value2 !== `fontWeight` &&
        value2 !== `letterSpacing` &&
        value2 !== `fontStyle` &&
        value2 !== `underline` &&
        value2 !== `lineHeight` &&
        value2 !== `textAlign` &&
        value2 !== `textAlignVertical` &&
        value2 !== `strikethrough` &&
        value2 !== `href`
      ) {
        if (arg2.transform) {
          let result = arg2.transform(`propertyAlias`, value2);
          if (
            typeof result == `string` &&
            (result === `type` ||
              result === `content` ||
              result === `textGrowth` ||
              result === `x` ||
              result === `y` ||
              result === `id` ||
              result === `name` ||
              result === `context` ||
              result === `theme` ||
              result === `enabled` ||
              result === `opacity` ||
              result === `flipX` ||
              result === `flipY` ||
              result === `layoutPosition` ||
              result === `metadata` ||
              result === `rotation` ||
              result === `reusable` ||
              result === `width` ||
              result === `height` ||
              result === `fill` ||
              result === `effect` ||
              result === `stroke` ||
              result === `strokeWidth` ||
              result === `strokeLinecap` ||
              result === `strokeLinejoin` ||
              result === `strokeAlignment` ||
              result === `strokeDash` ||
              result === `fontFamily` ||
              result === `fontSize` ||
              result === `fontWeight` ||
              result === `letterSpacing` ||
              result === `fontStyle` ||
              result === `underline` ||
              result === `lineHeight` ||
              result === `textAlign` ||
              result === `textAlignVertical` ||
              result === `strikethrough` ||
              result === `href`) &&
            !(result in value)
          ) {
            value[result] = value[value2];
            delete value[value2];
            continue;
          }
        }
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
      }
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `text` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "text", got ` + JSON.stringify(value.type),
          }),
      value.content !== void 0 && $ze(value.content, arg2, arg3 + `/content`),
      value.textGrowth !== void 0)
    ) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if (
        (value.textGrowth !== `auto` &&
          value.textGrowth !== `fixed-width` &&
          value.textGrowth !== `fixed-width-height` &&
          options.errors.push({
            path: arg3 + `/textGrowth`,
            message:
              `expected one of: "auto", "fixed-width", "fixed-width-height", got ` +
              JSON.stringify(value.textGrowth),
          }),
        options.errors.length > 0 && arg2.transform)
      ) {
        let result = arg2.transform(`textGrowth`, value.textGrowth);
        result !== void 0 && (value.textGrowth = result);
        value.textGrowth !== `auto` &&
          value.textGrowth !== `fixed-width` &&
          value.textGrowth !== `fixed-width-height` &&
          arg2.errors.push({
            path: arg3 + `/textGrowth`,
            message:
              `expected one of: "auto", "fixed-width", "fixed-width-height", got ` +
              JSON.stringify(value.textGrowth),
          });
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
  }
  z4(arg1, arg2, arg3);
  K4(arg1, arg2, arg3);
  V4(arg1, arg2, arg3);
  G4(arg1, arg2, arg3);
  Qze(arg1, arg2, arg3);
}

function tBe(arg1, arg2, arg3) {
  if ((z4(arg1, arg2, arg3), V4(arg1, arg2, arg3), typeof arg1 != `object` || !arg1))
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `type` &&
        value2 !== `content` &&
        value2 !== `color` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `width` &&
        value2 !== `height` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `note` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "note", got ` + JSON.stringify(value.type),
          }),
      value.content !== void 0 && $ze(value.content, arg2, arg3 + `/content`),
      value.color !== void 0)
    ) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if ((I4(value.color, options, arg3 + `/color`), options.errors.length > 0 && arg2.transform)) {
        let result = arg2.transform(`color`, value.color);
        result !== void 0 && (value.color = result);
        I4(value.color, arg2, arg3 + `/color`);
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
  }
}

function nBe(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `type` &&
        value2 !== `library` &&
        value2 !== `icon` &&
        value2 !== `weight` &&
        value2 !== `fill` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `effect`
      ) {
        if (arg2.transform) {
          let result = arg2.transform(`iconAlias`, value2);
          if (
            typeof result == `string` &&
            (result === `type` ||
              result === `library` ||
              result === `icon` ||
              result === `weight` ||
              result === `fill` ||
              result === `x` ||
              result === `y` ||
              result === `id` ||
              result === `name` ||
              result === `context` ||
              result === `theme` ||
              result === `enabled` ||
              result === `opacity` ||
              result === `flipX` ||
              result === `flipY` ||
              result === `layoutPosition` ||
              result === `metadata` ||
              result === `rotation` ||
              result === `reusable` ||
              result === `width` ||
              result === `height` ||
              result === `effect`) &&
            !(result in value)
          ) {
            value[result] = value[value2];
            delete value[value2];
            continue;
          }
        }
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
      }
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `icon` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "icon", got ` + JSON.stringify(value.type),
          }),
      value.library !== void 0 && R4(value.library, arg2, arg3 + `/library`),
      value.icon !== void 0 && R4(value.icon, arg2, arg3 + `/icon`),
      value.weight !== void 0 && L4(value.weight, arg2, arg3 + `/weight`),
      value.fill !== void 0)
    ) {
      let options = {
        errors: [],
        partial: arg2.partial,
      };
      if ((W4(value.fill, options, arg3 + `/fill`), options.errors.length > 0 && arg2.transform)) {
        let result = arg2.transform(`color`, value.fill);
        result !== void 0 && (value.fill = result);
        W4(value.fill, arg2, arg3 + `/fill`);
      } else for (let value2 of options.errors) arg2.errors.push(value2);
    }
  }
  z4(arg1, arg2, arg3);
  K4(arg1, arg2, arg3);
  V4(arg1, arg2, arg3);
  U4(arg1, arg2, arg3);
}

function rBe(arg1, arg2, arg3) {
  if (
    (z4(arg1, arg2, arg3), K4(arg1, arg2, arg3), V4(arg1, arg2, arg3), typeof arg1 != `object` || !arg1)
  )
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `type` &&
        value2 !== `clip` &&
        value2 !== `scriptUri` &&
        value2 !== `inputs` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `reusable` &&
        value2 !== `width` &&
        value2 !== `height` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `script` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "script", got ` + JSON.stringify(value.type),
          }),
      value.clip !== void 0 && P4(value.clip, arg2, arg3 + `/clip`),
      value.scriptUri !== void 0 &&
        typeof value.scriptUri != `string` &&
        arg2.errors.push({
          path: arg3 + `/scriptUri`,
          message: `expected string, got ` + JSON.stringify(value.scriptUri),
        }),
      value.inputs !== void 0)
    ) {
      if (typeof value.inputs != `object` || value.inputs === null)
        arg2.errors.push({
          path: arg3 + `/inputs`,
          message: `expected object, got ` + JSON.stringify(value.inputs),
        });
      else {
        let inputs = value.inputs;
        for (let value2 of Object.keys(inputs))
          if (typeof inputs[value2] == `string`) {
            let options = {
                errors: [],
                partial: arg2.partial,
              },
              value3 = false;
            if (!value3) {
              let options2 = {
                errors: [],
                partial: options.partial,
              };
              typeof inputs[value2] != `string` &&
                options2.errors.push({
                  path: arg3 + `/inputs/` + value2,
                  message: `expected string, got ` + JSON.stringify(inputs[value2]),
                });
              options2.errors.length === 0 && (value3 = true);
            }
            if (!value3) {
              let options2 = {
                errors: [],
                partial: options.partial,
              };
              N4(inputs[value2], options2, arg3 + `/inputs/` + value2);
              options2.errors.length === 0 && (value3 = true);
            }
            value3 ||
              options.errors.push({
                path: arg3 + `/inputs/` + value2,
                message: `expected either string or "$variable", got ` + JSON.stringify(inputs[value2]),
              });
            options.errors.length > 0 &&
              arg2.errors.push({
                path: arg3 + `/inputs/` + value2,
                message:
                  `expected one of: string, number, boolean, "$variable", got ` +
                  JSON.stringify(inputs[value2]),
              });
          } else
            typeof inputs[value2] != `number` &&
              typeof inputs[value2] != `boolean` &&
              arg2.errors.push({
                path: arg3 + `/inputs/` + value2,
                message:
                  `expected one of: string, number, boolean, "$variable", got ` +
                  JSON.stringify(inputs[value2]),
              });
      }
    }
  }
}

function iBe(arg1, arg2, arg3) {
  if (
    (z4(arg1, arg2, arg3),
    V4(arg1, arg2, arg3),
    U4(arg1, arg2, arg3),
    Vze(arg1, arg2, arg3),
    typeof arg1 != `object` || !arg1)
  )
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `type` &&
        value2 !== `url` &&
        value2 !== `deviceId` &&
        value2 !== `zoom` &&
        value2 !== `scrollX` &&
        value2 !== `scrollY` &&
        value2 !== `cornerRadius` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `browser` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "browser", got ` + JSON.stringify(value.type),
          }),
      value.url !== void 0 &&
        typeof value.url != `string` &&
        arg2.errors.push({
          path: arg3 + `/url`,
          message: `expected string, got ` + JSON.stringify(value.url),
        }),
      value.deviceId !== void 0 &&
        typeof value.deviceId != `string` &&
        arg2.errors.push({
          path: arg3 + `/deviceId`,
          message: `expected string, got ` + JSON.stringify(value.deviceId),
        }),
      value.zoom !== void 0 &&
        typeof value.zoom != `number` &&
        arg2.errors.push({
          path: arg3 + `/zoom`,
          message: `expected number, got ` + JSON.stringify(value.zoom),
        }),
      value.scrollX !== void 0 &&
        typeof value.scrollX != `number` &&
        arg2.errors.push({
          path: arg3 + `/scrollX`,
          message: `expected number, got ` + JSON.stringify(value.scrollX),
        }),
      value.scrollY !== void 0 &&
        typeof value.scrollY != `number` &&
        arg2.errors.push({
          path: arg3 + `/scrollY`,
          message: `expected number, got ` + JSON.stringify(value.scrollY),
        }),
      value.cornerRadius !== void 0)
    ) {
      if (Array.isArray(value.cornerRadius)) {
        if (value.cornerRadius.length !== 4)
          arg2.errors.push({
            path: arg3 + `/cornerRadius`,
            message:
              `expected one of: number, "$variable", (number | "$variable")[4], got ` +
              JSON.stringify(value.cornerRadius),
          });
        else
          for (let number = 0; number < value.cornerRadius.length; number++)
            L4(value.cornerRadius[number], arg2, arg3 + `/cornerRadius/` + number);
      } else {
        let options = {
            errors: [],
            partial: arg2.partial,
          },
          value2 = false;
        if (!value2) {
          let options2 = {
            errors: [],
            partial: options.partial,
          };
          L4(value.cornerRadius, options2, arg3 + `/cornerRadius`);
          options2.errors.length === 0 && (value2 = true);
        }
        value2 ||
          options.errors.push({
            path: arg3 + `/cornerRadius`,
            message: `expected either number or "$variable", got ` + JSON.stringify(value.cornerRadius),
          });
        options.errors.length > 0 &&
          arg2.errors.push({
            path: arg3 + `/cornerRadius`,
            message:
              `expected one of: number, "$variable", (number | "$variable")[4], got ` +
              JSON.stringify(value.cornerRadius),
          });
      }
    }
  }
}

function aBe(arg1, arg2, arg3) {
  (typeof arg1 == `string` && yBe.test(arg1)) ||
    arg2.errors.push({
      path: arg3,
      message: `expected slash-separated path of IDs, got ` + JSON.stringify(arg1),
    });
}

function oBe(arg1, arg2, arg3) {
  if ((z4(arg1, arg2, arg3), K4(arg1, arg2, arg3), typeof arg1 != `object` || !arg1))
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `ref` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "ref", got ` + JSON.stringify(value.type),
          }),
      !arg2.partial && !(`ref` in value)
        ? arg2.errors.push({
            path: arg3 + `/ref`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.ref !== void 0 &&
          ((typeof value.ref == `string` && _Be.test(value.ref)) ||
            arg2.errors.push({
              path: arg3 + `/ref`,
              message: `expected string without slashes, got ` + JSON.stringify(value.ref),
            })),
      value.variant !== void 0 && Uze(value.variant, arg2, arg3 + `/variant`),
      value.descendants !== void 0)
    ) {
      if (typeof value.descendants != `object` || value.descendants === null)
        arg2.errors.push({
          path: arg3 + `/descendants`,
          message: `expected object, got ` + JSON.stringify(value.descendants),
        });
      else {
        let descendants = value.descendants;
        for (let value2 of Object.keys(descendants))
          (aBe(value2, arg2, arg3 + `/descendants/` + value2),
            typeof descendants[value2] != `object` || descendants[value2] === null
              ? arg2.errors.push({
                  path: arg3 + `/descendants/` + value2,
                  message: `expected object, got ` + JSON.stringify(descendants[value2]),
                })
              : descendants[value2]);
      }
    }
  }
}

function sBe(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message:
        `expected {type: "frame" | "variants" | "group" | "rectangle" | "ellipse" | "line" | "path" | "polygon" | "text" | "note" | "icon" | "script" | "browser" | "ref"}, got ` +
        JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    switch (value.type) {
      case `frame`:
        lBe(arg1, arg2, arg3);
        break;
      case `variants`:
        Gze(arg1, arg2, arg3);
        break;
      case `group`:
        Kze(arg1, arg2, arg3);
        break;
      case `rectangle`:
        qze(arg1, arg2, arg3);
        break;
      case `ellipse`:
        Jze(arg1, arg2, arg3);
        break;
      case `line`:
        Yze(arg1, arg2, arg3);
        break;
      case `path`:
        Xze(arg1, arg2, arg3);
        break;
      case `polygon`:
        Zze(arg1, arg2, arg3);
        break;
      case `text`:
        eBe(arg1, arg2, arg3);
        break;
      case `note`:
        tBe(arg1, arg2, arg3);
        break;
      case `icon`:
        nBe(arg1, arg2, arg3);
        break;
      case `script`:
        rBe(arg1, arg2, arg3);
        break;
      case `browser`:
        iBe(arg1, arg2, arg3);
        break;
      case `ref`:
        oBe(arg1, arg2, arg3);
        break;
      default:
        arg2.errors.push({
          path: arg3 + `/type`,
          message:
            `expected one of: "frame", "variants", "group", "rectangle", "ellipse", "line", "path", "polygon", "text", "note", "icon", "script", "browser", "ref", got ` +
            JSON.stringify(value.type),
        });
    }
  }
}

function cBe(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    if (value.children !== void 0) {
      if (!Array.isArray(value.children))
        arg2.errors.push({
          path: arg3 + `/children`,
          message: `expected array, got ` + JSON.stringify(value.children),
        });
      else
        for (let number = 0; number < value.children.length; number++)
          sBe(value.children[number], arg2, arg3 + `/children/` + number);
    }
  }
}

function lBe(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      if (
        value2 !== `type` &&
        value2 !== `clip` &&
        value2 !== `placeholder` &&
        value2 !== `slot` &&
        value2 !== `cornerRadius` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `width` &&
        value2 !== `height` &&
        value2 !== `fill` &&
        value2 !== `effect` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash` &&
        value2 !== `reusable` &&
        value2 !== `children` &&
        value2 !== `layout` &&
        value2 !== `gap` &&
        value2 !== `layoutIncludeStroke` &&
        value2 !== `padding` &&
        value2 !== `justifyContent` &&
        value2 !== `alignItems`
      ) {
        if (arg2.transform) {
          let result = arg2.transform(`propertyAlias`, value2);
          if (
            typeof result == `string` &&
            (result === `type` ||
              result === `clip` ||
              result === `placeholder` ||
              result === `slot` ||
              result === `cornerRadius` ||
              result === `x` ||
              result === `y` ||
              result === `id` ||
              result === `name` ||
              result === `context` ||
              result === `theme` ||
              result === `enabled` ||
              result === `opacity` ||
              result === `flipX` ||
              result === `flipY` ||
              result === `layoutPosition` ||
              result === `metadata` ||
              result === `rotation` ||
              result === `width` ||
              result === `height` ||
              result === `fill` ||
              result === `effect` ||
              result === `stroke` ||
              result === `strokeWidth` ||
              result === `strokeLinecap` ||
              result === `strokeLinejoin` ||
              result === `strokeAlignment` ||
              result === `strokeDash` ||
              result === `reusable` ||
              result === `children` ||
              result === `layout` ||
              result === `gap` ||
              result === `layoutIncludeStroke` ||
              result === `padding` ||
              result === `justifyContent` ||
              result === `alignItems`) &&
            !(result in value)
          ) {
            value[result] = value[value2];
            delete value[value2];
            continue;
          }
        }
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
      }
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `frame` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "frame", got ` + JSON.stringify(value.type),
          }),
      value.clip !== void 0 && P4(value.clip, arg2, arg3 + `/clip`),
      value.placeholder !== void 0 &&
        typeof value.placeholder != `boolean` &&
        arg2.errors.push({
          path: arg3 + `/placeholder`,
          message: `expected boolean, got ` + JSON.stringify(value.placeholder),
        }),
      value.slot !== void 0)
    ) {
      if (typeof value.slot == `boolean`) {
        let options = {
            errors: [],
            partial: arg2.partial,
          },
          value2 = false;
        if (!value2) {
          let options2 = {
            errors: [],
            partial: options.partial,
          };
          value.slot !== false &&
            options2.errors.push({
              path: arg3 + `/slot`,
              message: `expected false, got ` + JSON.stringify(value.slot),
            });
          options2.errors.length === 0 && (value2 = true);
        }
        value2 ||
          options.errors.push({
            path: arg3 + `/slot`,
            message: `expected one of: false, got ` + JSON.stringify(value.slot),
          });
        options.errors.length > 0 &&
          arg2.errors.push({
            path: arg3 + `/slot`,
            message: `expected either false or string[], got ` + JSON.stringify(value.slot),
          });
      } else if (Array.isArray(value.slot))
        for (let number = 0; number < value.slot.length; number++)
          typeof value.slot[number] != `string` &&
            arg2.errors.push({
              path: arg3 + `/slot/` + number,
              message: `expected string, got ` + JSON.stringify(value.slot[number]),
            });
      else
        arg2.errors.push({
          path: arg3 + `/slot`,
          message: `expected either false or string[], got ` + JSON.stringify(value.slot),
        });
    }
  }
  Hze(arg1, arg2, arg3);
  K4(arg1, arg2, arg3);
  cBe(arg1, arg2, arg3);
  Wze(arg1, arg2, arg3);
}

function uBe(arg1, arg2, arg3) {
  arg1 !== `center` &&
    arg1 !== `top` &&
    arg1 !== `left` &&
    arg1 !== `bottom` &&
    arg1 !== `right` &&
    arg2.errors.push({
      path: arg3,
      message:
        `expected one of: "center", "top", "left", "bottom", "right", got ` + JSON.stringify(arg1),
    });
}

function dBe(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `path` &&
        value2 !== `anchor` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    !arg2.partial && !(`path` in value)
      ? arg2.errors.push({
          path: arg3 + `/path`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.path !== void 0 && aBe(value.path, arg2, arg3 + `/path`);
    !arg2.partial && !(`anchor` in value)
      ? arg2.errors.push({
          path: arg3 + `/anchor`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.anchor !== void 0 && uBe(value.anchor, arg2, arg3 + `/anchor`);
  }
}

function fBe(arg1, arg2, arg3) {
  if ((z4(arg1, arg2, arg3), Vze(arg1, arg2, arg3), typeof arg1 != `object` || !arg1))
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `type` &&
        value2 !== `source` &&
        value2 !== `target` &&
        value2 !== `x` &&
        value2 !== `y` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `context` &&
        value2 !== `theme` &&
        value2 !== `enabled` &&
        value2 !== `opacity` &&
        value2 !== `flipX` &&
        value2 !== `flipY` &&
        value2 !== `layoutPosition` &&
        value2 !== `metadata` &&
        value2 !== `rotation` &&
        value2 !== `stroke` &&
        value2 !== `strokeWidth` &&
        value2 !== `strokeLinecap` &&
        value2 !== `strokeLinejoin` &&
        value2 !== `strokeAlignment` &&
        value2 !== `strokeDash` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    !arg2.partial && !(`type` in value)
      ? arg2.errors.push({
          path: arg3 + `/type`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.type !== void 0 &&
        value.type !== `connection` &&
        arg2.errors.push({
          path: arg3 + `/type`,
          message: `expected "connection", got ` + JSON.stringify(value.type),
        });
    !arg2.partial && !(`source` in value)
      ? arg2.errors.push({
          path: arg3 + `/source`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.source !== void 0 && dBe(value.source, arg2, arg3 + `/source`);
    !arg2.partial && !(`target` in value)
      ? arg2.errors.push({
          path: arg3 + `/target`,
          message: `missing required property, got ` + JSON.stringify(arg1),
        })
      : value.target !== void 0 && dBe(value.target, arg2, arg3 + `/target`);
  }
}

function pBe(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `type` &&
        value2 !== `id` &&
        value2 !== `name` &&
        value2 !== `children` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    if (
      (!arg2.partial && !(`type` in value)
        ? arg2.errors.push({
            path: arg3 + `/type`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.type !== void 0 &&
          value.type !== `page` &&
          arg2.errors.push({
            path: arg3 + `/type`,
            message: `expected "page", got ` + JSON.stringify(value.type),
          }),
      !arg2.partial && !(`id` in value)
        ? arg2.errors.push({
            path: arg3 + `/id`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.id !== void 0 &&
          typeof value.id != `string` &&
          arg2.errors.push({
            path: arg3 + `/id`,
            message: `expected string, got ` + JSON.stringify(value.id),
          }),
      value.name !== void 0 &&
        typeof value.name != `string` &&
        arg2.errors.push({
          path: arg3 + `/name`,
          message: `expected string, got ` + JSON.stringify(value.name),
        }),
      value.children !== void 0)
    ) {
      if (!Array.isArray(value.children))
        arg2.errors.push({
          path: arg3 + `/children`,
          message: `expected array, got ` + JSON.stringify(value.children),
        });
      else
        for (let number = 0; number < value.children.length; number++)
          if (typeof value.children[number] != `object` || value.children[number] === null)
            arg2.errors.push({
              path: arg3 + `/children/` + number,
              message:
                `expected {type: "frame" | "variants" | "group" | "rectangle" | "ellipse" | "line" | "polygon" | "path" | "text" | "connection" | "note" | "icon" | "script" | "browser" | "ref"}, got ` +
                JSON.stringify(value.children[number]),
            });
          else {
            let value2 = value.children[number];
            switch (value2.type) {
              case `frame`:
                lBe(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `variants`:
                Gze(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `group`:
                Kze(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `rectangle`:
                qze(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `ellipse`:
                Jze(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `line`:
                Yze(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `polygon`:
                Zze(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `path`:
                Xze(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `text`:
                eBe(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `connection`:
                fBe(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `note`:
                tBe(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `icon`:
                nBe(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `script`:
                rBe(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `browser`:
                iBe(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              case `ref`:
                oBe(value.children[number], arg2, arg3 + `/children/` + number);
                break;
              default:
                arg2.errors.push({
                  path: arg3 + `/children/` + number + `/type`,
                  message:
                    `expected one of: "frame", "variants", "group", "rectangle", "ellipse", "line", "polygon", "path", "text", "connection", "note", "icon", "script", "browser", "ref", got ` +
                    JSON.stringify(value2.type),
                });
            }
          }
    }
  }
}

function mBe(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1)
    arg2.errors.push({
      path: arg3,
      message: `expected object, got ` + JSON.stringify(arg1),
    });
  else {
    let value = arg1;
    for (let value2 of Object.keys(value))
      value2 !== `version` &&
        value2 !== `fileToken` &&
        value2 !== `fonts` &&
        value2 !== `themes` &&
        value2 !== `imports` &&
        value2 !== `variables` &&
        value2 !== `children` &&
        arg2.errors.push({
          path: arg3 + `/` + value2,
          message: `unexpected property, got ` + JSON.stringify(value2),
          unexpectedProperty: true,
        });
    if (
      (!arg2.partial && !(`version` in value)
        ? arg2.errors.push({
            path: arg3 + `/version`,
            message: `missing required property, got ` + JSON.stringify(arg1),
          })
        : value.version !== void 0 &&
          value.version !== `2.28` &&
          arg2.errors.push({
            path: arg3 + `/version`,
            message: `expected "2.28", got ` + JSON.stringify(value.version),
          }),
      value.fileToken !== void 0 &&
        typeof value.fileToken != `string` &&
        arg2.errors.push({
          path: arg3 + `/fileToken`,
          message: `expected string, got ` + JSON.stringify(value.fileToken),
        }),
      value.fonts !== void 0)
    ) {
      if (!Array.isArray(value.fonts))
        arg2.errors.push({
          path: arg3 + `/fonts`,
          message: `expected array, got ` + JSON.stringify(value.fonts),
        });
      else
        for (let number = 0; number < value.fonts.length; number++)
          if (typeof value.fonts[number] != `object` || value.fonts[number] === null)
            arg2.errors.push({
              path: arg3 + `/fonts/` + number,
              message: `expected object, got ` + JSON.stringify(value.fonts[number]),
            });
          else {
            let value2 = value.fonts[number];
            for (let value3 of Object.keys(value2))
              value3 !== `name` &&
                value3 !== `url` &&
                value3 !== `style` &&
                value3 !== `weight` &&
                value3 !== `axes` &&
                arg2.errors.push({
                  path: arg3 + `/fonts/` + number + `/` + value3,
                  message: `unexpected property, got ` + JSON.stringify(value3),
                  unexpectedProperty: true,
                });
            if (
              (value2.name !== void 0 &&
                typeof value2.name != `string` &&
                arg2.errors.push({
                  path: arg3 + `/fonts/` + number + `/name`,
                  message: `expected string, got ` + JSON.stringify(value2.name),
                }),
              value2.url !== void 0 &&
                typeof value2.url != `string` &&
                arg2.errors.push({
                  path: arg3 + `/fonts/` + number + `/url`,
                  message: `expected string, got ` + JSON.stringify(value2.url),
                }),
              value2.style !== void 0 &&
                value2.style !== `normal` &&
                value2.style !== `italic` &&
                arg2.errors.push({
                  path: arg3 + `/fonts/` + number + `/style`,
                  message: `expected one of: "normal", "italic", got ` + JSON.stringify(value2.style),
                }),
              value2.weight !== void 0)
            ) {
              if (Array.isArray(value2.weight)) {
                if (value2.weight.length !== 2)
                  arg2.errors.push({
                    path: arg3 + `/fonts/` + number + `/weight`,
                    message: `expected either number or number[2], got ` + JSON.stringify(value2.weight),
                  });
                else
                  for (let number2 = 0; number2 < value2.weight.length; number2++)
                    typeof value2.weight[number2] != `number` &&
                      arg2.errors.push({
                        path: arg3 + `/fonts/` + number + `/weight/` + number2,
                        message: `expected number, got ` + JSON.stringify(value2.weight[number2]),
                      });
              } else
                typeof value2.weight != `number` &&
                  arg2.errors.push({
                    path: arg3 + `/fonts/` + number + `/weight`,
                    message: `expected either number or number[2], got ` + JSON.stringify(value2.weight),
                  });
            }
            if (value2.axes !== void 0) {
              if (!Array.isArray(value2.axes))
                arg2.errors.push({
                  path: arg3 + `/fonts/` + number + `/axes`,
                  message: `expected array, got ` + JSON.stringify(value2.axes),
                });
              else
                for (let number2 = 0; number2 < value2.axes.length; number2++)
                  if (typeof value2.axes[number2] != `object` || value2.axes[number2] === null)
                    arg2.errors.push({
                      path: arg3 + `/fonts/` + number + `/axes/` + number2,
                      message: `expected object, got ` + JSON.stringify(value2.axes[number2]),
                    });
                  else {
                    let value3 = value2.axes[number2];
                    for (let value4 of Object.keys(value3))
                      value4 !== `tag` &&
                        value4 !== `start` &&
                        value4 !== `end` &&
                        arg2.errors.push({
                          path: arg3 + `/fonts/` + number + `/axes/` + number2 + `/` + value4,
                          message: `unexpected property, got ` + JSON.stringify(value4),
                          unexpectedProperty: true,
                        });
                    value3.tag !== void 0 &&
                      typeof value3.tag != `string` &&
                      arg2.errors.push({
                        path: arg3 + `/fonts/` + number + `/axes/` + number2 + `/tag`,
                        message: `expected string, got ` + JSON.stringify(value3.tag),
                      });
                    value3.start !== void 0 &&
                      typeof value3.start != `number` &&
                      arg2.errors.push({
                        path: arg3 + `/fonts/` + number + `/axes/` + number2 + `/start`,
                        message: `expected number, got ` + JSON.stringify(value3.start),
                      });
                    value3.end !== void 0 &&
                      typeof value3.end != `number` &&
                      arg2.errors.push({
                        path: arg3 + `/fonts/` + number + `/axes/` + number2 + `/end`,
                        message: `expected number, got ` + JSON.stringify(value3.end),
                      });
                  }
            }
          }
    }
    if (value.themes !== void 0) {
      if (typeof value.themes != `object` || value.themes === null)
        arg2.errors.push({
          path: arg3 + `/themes`,
          message: `expected object, got ` + JSON.stringify(value.themes),
        });
      else {
        let themes = value.themes;
        for (let value2 of Object.keys(themes))
          if (bBe.test(value2)) {
            if (!Array.isArray(themes[value2]))
              arg2.errors.push({
                path: arg3 + `/themes/` + value2,
                message: `expected array, got ` + JSON.stringify(themes[value2]),
              });
            else {
              themes[value2].length < 1 &&
                arg2.errors.push({
                  path: arg3 + `/themes/` + value2,
                  message: `expected at least 1 items, got ` + JSON.stringify(themes[value2].length),
                });
              for (let number = 0; number < themes[value2].length; number++)
                typeof themes[value2][number] != `string` &&
                  arg2.errors.push({
                    path: arg3 + `/themes/` + value2 + `/` + number,
                    message: `expected string, got ` + JSON.stringify(themes[value2][number]),
                  });
            }
          }
      }
    }
    if (value.imports !== void 0) {
      if (typeof value.imports != `object` || value.imports === null)
        arg2.errors.push({
          path: arg3 + `/imports`,
          message: `expected object, got ` + JSON.stringify(value.imports),
        });
      else {
        let imports = value.imports;
        for (let value2 of Object.keys(imports))
          typeof imports[value2] != `string` &&
            arg2.errors.push({
              path: arg3 + `/imports/` + value2,
              message: `expected string, got ` + JSON.stringify(imports[value2]),
            });
      }
    }
    if (value.variables !== void 0) {
      if (typeof value.variables != `object` || value.variables === null)
        arg2.errors.push({
          path: arg3 + `/variables`,
          message: `expected object, got ` + JSON.stringify(value.variables),
        });
      else {
        let variables = value.variables;
        for (let value2 of Object.keys(variables))
          if (bBe.test(value2)) {
            if (typeof variables[value2] != `object` || variables[value2] === null)
              arg2.errors.push({
                path: arg3 + `/variables/` + value2,
                message:
                  `expected {type: "boolean" | "color" | "number" | "string"}, got ` +
                  JSON.stringify(variables[value2]),
              });
            else {
              let value3 = variables[value2];
              switch (value3.type) {
                case `boolean`:
                  if (typeof variables[value2] != `object` || variables[value2] === null)
                    arg2.errors.push({
                      path: arg3 + `/variables/` + value2,
                      message: `expected object, got ` + JSON.stringify(variables[value2]),
                    });
                  else {
                    let value4 = variables[value2];
                    for (let value5 of Object.keys(value4))
                      value5 !== `type` &&
                        value5 !== `value` &&
                        arg2.errors.push({
                          path: arg3 + `/variables/` + value2 + `/` + value5,
                          message: `unexpected property, got ` + JSON.stringify(value5),
                          unexpectedProperty: true,
                        });
                    if (
                      (!arg2.partial && !(`type` in value4)
                        ? arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/type`,
                            message:
                              `missing required property, got ` + JSON.stringify(variables[value2]),
                          })
                        : value4.type !== void 0 &&
                          value4.type !== `boolean` &&
                          arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/type`,
                            message: `expected "boolean", got ` + JSON.stringify(value4.type),
                          }),
                      !arg2.partial && !(`value` in value4))
                    )
                      arg2.errors.push({
                        path: arg3 + `/variables/` + value2 + `/value`,
                        message: `missing required property, got ` + JSON.stringify(variables[value2]),
                      });
                    else if (value4.value !== void 0) {
                      if (Array.isArray(value4.value)) {
                        for (let number = 0; number < value4.value.length; number++)
                          if (typeof value4.value[number] != `object` || value4.value[number] === null)
                            arg2.errors.push({
                              path: arg3 + `/variables/` + value2 + `/value/` + number,
                              message: `expected object, got ` + JSON.stringify(value4.value[number]),
                            });
                          else {
                            let value5 = value4.value[number];
                            for (let value6 of Object.keys(value5))
                              value6 !== `value` &&
                                value6 !== `theme` &&
                                arg2.errors.push({
                                  path:
                                    arg3 + `/variables/` + value2 + `/value/` + number + `/` + value6,
                                  message: `unexpected property, got ` + JSON.stringify(value6),
                                  unexpectedProperty: true,
                                });
                            !arg2.partial && !(`value` in value5)
                              ? arg2.errors.push({
                                  path: arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                  message:
                                    `missing required property, got ` +
                                    JSON.stringify(value4.value[number]),
                                })
                              : value5.value !== void 0 &&
                                P4(
                                  value5.value,
                                  arg2,
                                  arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                );
                            value5.theme !== void 0 &&
                              F4(
                                value5.theme,
                                arg2,
                                arg3 + `/variables/` + value2 + `/value/` + number + `/theme`,
                              );
                          }
                      } else {
                        let options = {
                            errors: [],
                            partial: arg2.partial,
                          },
                          value5 = false;
                        if (!value5) {
                          let options2 = {
                            errors: [],
                            partial: options.partial,
                          };
                          P4(value4.value, options2, arg3 + `/variables/` + value2 + `/value`);
                          options2.errors.length === 0 && (value5 = true);
                        }
                        value5 ||
                          options.errors.push({
                            path: arg3 + `/variables/` + value2 + `/value`,
                            message:
                              `expected either boolean or "$variable", got ` +
                              JSON.stringify(value4.value),
                          });
                        options.errors.length > 0 &&
                          arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/value`,
                            message:
                              `expected one of: boolean, "$variable", object[], got ` +
                              JSON.stringify(value4.value),
                          });
                      }
                    }
                  }
                  break;
                case `color`:
                  if (typeof variables[value2] != `object` || variables[value2] === null)
                    arg2.errors.push({
                      path: arg3 + `/variables/` + value2,
                      message: `expected object, got ` + JSON.stringify(variables[value2]),
                    });
                  else {
                    let value4 = variables[value2];
                    for (let value5 of Object.keys(value4))
                      value5 !== `type` &&
                        value5 !== `value` &&
                        arg2.errors.push({
                          path: arg3 + `/variables/` + value2 + `/` + value5,
                          message: `unexpected property, got ` + JSON.stringify(value5),
                          unexpectedProperty: true,
                        });
                    if (
                      (!arg2.partial && !(`type` in value4)
                        ? arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/type`,
                            message:
                              `missing required property, got ` + JSON.stringify(variables[value2]),
                          })
                        : value4.type !== void 0 &&
                          value4.type !== `color` &&
                          arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/type`,
                            message: `expected "color", got ` + JSON.stringify(value4.type),
                          }),
                      !arg2.partial && !(`value` in value4))
                    )
                      arg2.errors.push({
                        path: arg3 + `/variables/` + value2 + `/value`,
                        message: `missing required property, got ` + JSON.stringify(variables[value2]),
                      });
                    else if (value4.value !== void 0) {
                      let options = {
                        errors: [],
                        partial: arg2.partial,
                      };
                      if (Array.isArray(value4.value)) {
                        for (let number = 0; number < value4.value.length; number++)
                          if (typeof value4.value[number] != `object` || value4.value[number] === null)
                            options.errors.push({
                              path: arg3 + `/variables/` + value2 + `/value/` + number,
                              message: `expected object, got ` + JSON.stringify(value4.value[number]),
                            });
                          else {
                            let value5 = value4.value[number];
                            for (let value6 of Object.keys(value5))
                              value6 !== `value` &&
                                value6 !== `theme` &&
                                options.errors.push({
                                  path:
                                    arg3 + `/variables/` + value2 + `/value/` + number + `/` + value6,
                                  message: `unexpected property, got ` + JSON.stringify(value6),
                                  unexpectedProperty: true,
                                });
                            if (!options.partial && !(`value` in value5))
                              options.errors.push({
                                path: arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                message:
                                  `missing required property, got ` +
                                  JSON.stringify(value4.value[number]),
                              });
                            else if (value5.value !== void 0) {
                              let options2 = {
                                errors: [],
                                partial: options.partial,
                              };
                              if (
                                (I4(
                                  value5.value,
                                  options2,
                                  arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                ),
                                options2.errors.length > 0 && options.transform)
                              ) {
                                let result = options.transform(`color`, value5.value);
                                result !== void 0 && (value5.value = result);
                                I4(
                                  value5.value,
                                  options,
                                  arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                );
                              } else for (let value6 of options2.errors) options.errors.push(value6);
                            }
                            value5.theme !== void 0 &&
                              F4(
                                value5.theme,
                                options,
                                arg3 + `/variables/` + value2 + `/value/` + number + `/theme`,
                              );
                          }
                      } else {
                        let options2 = {
                            errors: [],
                            partial: options.partial,
                          },
                          value5 = false;
                        if (!value5) {
                          let options3 = {
                            errors: [],
                            partial: options2.partial,
                          };
                          I4(value4.value, options3, arg3 + `/variables/` + value2 + `/value`);
                          options3.errors.length === 0 && (value5 = true);
                        }
                        value5 ||
                          options2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/value`,
                            message:
                              `expected either color hex string (#RRGGBBAA, #RRGGBB or #RGB) or "$variable", got ` +
                              JSON.stringify(value4.value),
                          });
                        options2.errors.length > 0 &&
                          options.errors.push({
                            path: arg3 + `/variables/` + value2 + `/value`,
                            message:
                              `expected one of: color hex string (#RRGGBBAA, #RRGGBB or #RGB), "$variable", object[], got ` +
                              JSON.stringify(value4.value),
                          });
                      }
                      if (options.errors.length > 0 && arg2.transform) {
                        let result = arg2.transform(`color`, value4.value);
                        if (
                          (result !== void 0 && (value4.value = result), Array.isArray(value4.value))
                        ) {
                          for (let number = 0; number < value4.value.length; number++)
                            if (typeof value4.value[number] != `object` || value4.value[number] === null)
                              arg2.errors.push({
                                path: arg3 + `/variables/` + value2 + `/value/` + number,
                                message: `expected object, got ` + JSON.stringify(value4.value[number]),
                              });
                            else {
                              let value5 = value4.value[number];
                              for (let value6 of Object.keys(value5))
                                value6 !== `value` &&
                                  value6 !== `theme` &&
                                  arg2.errors.push({
                                    path:
                                      arg3 + `/variables/` + value2 + `/value/` + number + `/` + value6,
                                    message: `unexpected property, got ` + JSON.stringify(value6),
                                    unexpectedProperty: true,
                                  });
                              if (!arg2.partial && !(`value` in value5))
                                arg2.errors.push({
                                  path: arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                  message:
                                    `missing required property, got ` +
                                    JSON.stringify(value4.value[number]),
                                });
                              else if (value5.value !== void 0) {
                                let options2 = {
                                  errors: [],
                                  partial: arg2.partial,
                                };
                                if (
                                  (I4(
                                    value5.value,
                                    options2,
                                    arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                  ),
                                  options2.errors.length > 0 && arg2.transform)
                                ) {
                                  let result2 = arg2.transform(`color`, value5.value);
                                  result2 !== void 0 && (value5.value = result2);
                                  I4(
                                    value5.value,
                                    arg2,
                                    arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                  );
                                } else for (let value6 of options2.errors) arg2.errors.push(value6);
                              }
                              value5.theme !== void 0 &&
                                F4(
                                  value5.theme,
                                  arg2,
                                  arg3 + `/variables/` + value2 + `/value/` + number + `/theme`,
                                );
                            }
                        } else {
                          let options2 = {
                              errors: [],
                              partial: arg2.partial,
                            },
                            value5 = false;
                          if (!value5) {
                            let options3 = {
                              errors: [],
                              partial: options2.partial,
                            };
                            I4(value4.value, options3, arg3 + `/variables/` + value2 + `/value`);
                            options3.errors.length === 0 && (value5 = true);
                          }
                          value5 ||
                            options2.errors.push({
                              path: arg3 + `/variables/` + value2 + `/value`,
                              message:
                                `expected either color hex string (#RRGGBBAA, #RRGGBB or #RGB) or "$variable", got ` +
                                JSON.stringify(value4.value),
                            });
                          options2.errors.length > 0 &&
                            arg2.errors.push({
                              path: arg3 + `/variables/` + value2 + `/value`,
                              message:
                                `expected one of: color hex string (#RRGGBBAA, #RRGGBB or #RGB), "$variable", object[], got ` +
                                JSON.stringify(value4.value),
                            });
                        }
                      } else for (let value5 of options.errors) arg2.errors.push(value5);
                    }
                  }
                  break;
                case `number`:
                  if (typeof variables[value2] != `object` || variables[value2] === null)
                    arg2.errors.push({
                      path: arg3 + `/variables/` + value2,
                      message: `expected object, got ` + JSON.stringify(variables[value2]),
                    });
                  else {
                    let value4 = variables[value2];
                    for (let value5 of Object.keys(value4))
                      value5 !== `type` &&
                        value5 !== `value` &&
                        arg2.errors.push({
                          path: arg3 + `/variables/` + value2 + `/` + value5,
                          message: `unexpected property, got ` + JSON.stringify(value5),
                          unexpectedProperty: true,
                        });
                    if (
                      (!arg2.partial && !(`type` in value4)
                        ? arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/type`,
                            message:
                              `missing required property, got ` + JSON.stringify(variables[value2]),
                          })
                        : value4.type !== void 0 &&
                          value4.type !== `number` &&
                          arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/type`,
                            message: `expected "number", got ` + JSON.stringify(value4.type),
                          }),
                      !arg2.partial && !(`value` in value4))
                    )
                      arg2.errors.push({
                        path: arg3 + `/variables/` + value2 + `/value`,
                        message: `missing required property, got ` + JSON.stringify(variables[value2]),
                      });
                    else if (value4.value !== void 0) {
                      if (Array.isArray(value4.value)) {
                        for (let number = 0; number < value4.value.length; number++)
                          if (typeof value4.value[number] != `object` || value4.value[number] === null)
                            arg2.errors.push({
                              path: arg3 + `/variables/` + value2 + `/value/` + number,
                              message: `expected object, got ` + JSON.stringify(value4.value[number]),
                            });
                          else {
                            let value5 = value4.value[number];
                            for (let value6 of Object.keys(value5))
                              value6 !== `value` &&
                                value6 !== `theme` &&
                                arg2.errors.push({
                                  path:
                                    arg3 + `/variables/` + value2 + `/value/` + number + `/` + value6,
                                  message: `unexpected property, got ` + JSON.stringify(value6),
                                  unexpectedProperty: true,
                                });
                            !arg2.partial && !(`value` in value5)
                              ? arg2.errors.push({
                                  path: arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                  message:
                                    `missing required property, got ` +
                                    JSON.stringify(value4.value[number]),
                                })
                              : value5.value !== void 0 &&
                                L4(
                                  value5.value,
                                  arg2,
                                  arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                );
                            value5.theme !== void 0 &&
                              F4(
                                value5.theme,
                                arg2,
                                arg3 + `/variables/` + value2 + `/value/` + number + `/theme`,
                              );
                          }
                      } else {
                        let options = {
                            errors: [],
                            partial: arg2.partial,
                          },
                          value5 = false;
                        if (!value5) {
                          let options2 = {
                            errors: [],
                            partial: options.partial,
                          };
                          L4(value4.value, options2, arg3 + `/variables/` + value2 + `/value`);
                          options2.errors.length === 0 && (value5 = true);
                        }
                        value5 ||
                          options.errors.push({
                            path: arg3 + `/variables/` + value2 + `/value`,
                            message:
                              `expected either number or "$variable", got ` +
                              JSON.stringify(value4.value),
                          });
                        options.errors.length > 0 &&
                          arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/value`,
                            message:
                              `expected one of: number, "$variable", object[], got ` +
                              JSON.stringify(value4.value),
                          });
                      }
                    }
                  }
                  break;
                case `string`:
                  if (typeof variables[value2] != `object` || variables[value2] === null)
                    arg2.errors.push({
                      path: arg3 + `/variables/` + value2,
                      message: `expected object, got ` + JSON.stringify(variables[value2]),
                    });
                  else {
                    let value4 = variables[value2];
                    for (let value5 of Object.keys(value4))
                      value5 !== `type` &&
                        value5 !== `value` &&
                        arg2.errors.push({
                          path: arg3 + `/variables/` + value2 + `/` + value5,
                          message: `unexpected property, got ` + JSON.stringify(value5),
                          unexpectedProperty: true,
                        });
                    if (
                      (!arg2.partial && !(`type` in value4)
                        ? arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/type`,
                            message:
                              `missing required property, got ` + JSON.stringify(variables[value2]),
                          })
                        : value4.type !== void 0 &&
                          value4.type !== `string` &&
                          arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/type`,
                            message: `expected "string", got ` + JSON.stringify(value4.type),
                          }),
                      !arg2.partial && !(`value` in value4))
                    )
                      arg2.errors.push({
                        path: arg3 + `/variables/` + value2 + `/value`,
                        message: `missing required property, got ` + JSON.stringify(variables[value2]),
                      });
                    else if (value4.value !== void 0) {
                      if (Array.isArray(value4.value)) {
                        for (let number = 0; number < value4.value.length; number++)
                          if (typeof value4.value[number] != `object` || value4.value[number] === null)
                            arg2.errors.push({
                              path: arg3 + `/variables/` + value2 + `/value/` + number,
                              message: `expected object, got ` + JSON.stringify(value4.value[number]),
                            });
                          else {
                            let value5 = value4.value[number];
                            for (let value6 of Object.keys(value5))
                              value6 !== `value` &&
                                value6 !== `theme` &&
                                arg2.errors.push({
                                  path:
                                    arg3 + `/variables/` + value2 + `/value/` + number + `/` + value6,
                                  message: `unexpected property, got ` + JSON.stringify(value6),
                                  unexpectedProperty: true,
                                });
                            !arg2.partial && !(`value` in value5)
                              ? arg2.errors.push({
                                  path: arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                  message:
                                    `missing required property, got ` +
                                    JSON.stringify(value4.value[number]),
                                })
                              : value5.value !== void 0 &&
                                R4(
                                  value5.value,
                                  arg2,
                                  arg3 + `/variables/` + value2 + `/value/` + number + `/value`,
                                );
                            value5.theme !== void 0 &&
                              F4(
                                value5.theme,
                                arg2,
                                arg3 + `/variables/` + value2 + `/value/` + number + `/theme`,
                              );
                          }
                      } else {
                        let options = {
                            errors: [],
                            partial: arg2.partial,
                          },
                          value5 = false;
                        if (!value5) {
                          let options2 = {
                            errors: [],
                            partial: options.partial,
                          };
                          R4(value4.value, options2, arg3 + `/variables/` + value2 + `/value`);
                          options2.errors.length === 0 && (value5 = true);
                        }
                        value5 ||
                          options.errors.push({
                            path: arg3 + `/variables/` + value2 + `/value`,
                            message:
                              `expected either string or "$variable", got ` +
                              JSON.stringify(value4.value),
                          });
                        options.errors.length > 0 &&
                          arg2.errors.push({
                            path: arg3 + `/variables/` + value2 + `/value`,
                            message:
                              `expected one of: string, "$variable", object[], got ` +
                              JSON.stringify(value4.value),
                          });
                      }
                    }
                  }
                  break;
                default:
                  arg2.errors.push({
                    path: arg3 + `/variables/` + value2 + `/type`,
                    message:
                      `expected one of: "boolean", "color", "number", "string", got ` +
                      JSON.stringify(value3.type),
                  });
              }
            }
          }
      }
    }
    if (!arg2.partial && !(`children` in value))
      arg2.errors.push({
        path: arg3 + `/children`,
        message: `missing required property, got ` + JSON.stringify(arg1),
      });
    else if (value.children !== void 0) {
      if (!Array.isArray(value.children))
        arg2.errors.push({
          path: arg3 + `/children`,
          message: `expected array, got ` + JSON.stringify(value.children),
        });
      else
        for (let number = 0; number < value.children.length; number++)
          pBe(value.children[number], arg2, arg3 + `/children/` + number);
    }
  }
}

var hBe = RegExp(`^\\$`);
var gBe = RegExp(`^#([0-9a-fA-F]{3}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})$`);
var _Be = RegExp(`^[^/]+$`);
var vBe = RegExp(`^(fit_content|fill_container)(\\(-?[0-9]+(\\.[0-9]+)?\\))?$`);
var yBe = RegExp(`^[^/]+(/[^/]+)*$`);
var bBe = RegExp(`[^:]+`);
var xBe = {
  page: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  frame: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: `fit_content`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: `fit_content`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `cornerRadius`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layout`,
      default: `horizontal`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `gap`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `layoutIncludeStroke`,
      default: false,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `padding`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `justifyContent`,
      default: `start`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `alignItems`,
      default: `start`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `clip`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `placeholder`,
      default: false,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `slot`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
  ],
  variants: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: `fit_content`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: `fit_content`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `cornerRadius`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layout`,
      default: `horizontal`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `gap`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `layoutIncludeStroke`,
      default: false,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `padding`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `justifyContent`,
      default: `start`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `alignItems`,
      default: `start`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `layout`,
        in: [`vertical`, `horizontal`],
        inLayout: void 0,
      },
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `clip`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `placeholder`,
      default: false,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  group: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: `fit_content`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: true,
      },
    },
    {
      key: `height`,
      default: `fit_content`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: true,
      },
    },
  ],
  rectangle: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `cornerRadius`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
  ],
  ellipse: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `innerRadius`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `startAngle`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `sweepAngle`,
      default: 360,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  line: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  path: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `fillRule`,
      default: `nonzero`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `geometry`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `viewBox`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  polygon: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `polygonCount`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `cornerRadius`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  text: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `textGrowth`,
        in: [`fixed-width`, `fixed-width-height`],
        inLayout: void 0,
      },
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `textGrowth`,
        in: [`fixed-width-height`],
        inLayout: void 0,
      },
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `fontFamily`,
      default: `Inter`,
      variable: true,
      overridable: true,
      writeDefault: true,
      requires: void 0,
    },
    {
      key: `fontSize`,
      default: 14,
      variable: true,
      overridable: true,
      writeDefault: true,
      requires: void 0,
    },
    {
      key: `fontWeight`,
      default: `normal`,
      variable: true,
      overridable: true,
      writeDefault: true,
      requires: void 0,
    },
    {
      key: `letterSpacing`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `fontStyle`,
      default: `normal`,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `underline`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `lineHeight`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `textAlign`,
      default: `left`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `textAlignVertical`,
      default: `top`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strikethrough`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `href`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `content`,
      default: ``,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `textGrowth`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  note: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `content`,
      default: ``,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `color`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  icon: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `library`,
      default: `Material Symbols Rounded`,
      variable: true,
      overridable: true,
      writeDefault: true,
      requires: void 0,
    },
    {
      key: `icon`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `weight`,
      default: 200,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `fill`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  script: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `reusable`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `clip`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `scriptUri`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `inputs`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
  browser: [
    {
      key: `type`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `id`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `x`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `y`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: void 0,
        in: void 0,
        inLayout: false,
      },
    },
    {
      key: `name`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `context`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `theme`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `enabled`,
      default: true,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `opacity`,
      default: 1,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipX`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `flipY`,
      default: false,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `layoutPosition`,
      default: `auto`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `metadata`,
      default: void 0,
      variable: false,
      overridable: false,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `rotation`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `width`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `height`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `effect`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `stroke`,
      default: void 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `strokeWidth`,
      default: 0,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinecap`,
      default: `butt`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeLinejoin`,
      default: `miter`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeAlignment`,
      default: `center`,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `strokeDash`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: {
        key: `stroke`,
        in: void 0,
        inLayout: void 0,
      },
    },
    {
      key: `url`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `deviceId`,
      default: void 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `zoom`,
      default: 1,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `scrollX`,
      default: 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `scrollY`,
      default: 0,
      variable: false,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
    {
      key: `cornerRadius`,
      default: 16,
      variable: true,
      overridable: true,
      writeDefault: false,
      requires: void 0,
    },
  ],
};
var SBe = {
  page: true,
  frame: true,
  variants: true,
  group: true,
  rectangle: false,
  ellipse: false,
  line: false,
  path: false,
  polygon: false,
  text: false,
  note: false,
  icon: false,
  script: false,
  browser: false,
};
var CBe = `2.28`;
var wBe = `pencil://deferred-generation/`;
var TBe = `/v1/generate-image`;
var EBe = `/v1/generate-svg`;
var DBe = `/v1/generate-icon`;
var OBe = `/v1/remove-background`;
var kBe = `/v1/replace-background`;
var ABe = `/v1/vectorize-image`;
var q4 = (function (arg1) {
  arg1[(arg1.GenerateImage = 0)] = `GenerateImage`;
  arg1[(arg1.GenerateSvg = 1)] = `GenerateSvg`;
  arg1[(arg1.RemoveBackground = 2)] = `RemoveBackground`;
  arg1[(arg1.ReplaceBackground = 3)] = `ReplaceBackground`;
  arg1[(arg1.VectorizeImage = 4)] = `VectorizeImage`;
  arg1[(arg1.GenerateIcon = 5)] = `GenerateIcon`;
  return arg1;
})({});
var jBe = (function (arg1) {
  arg1[(arg1.Fill = 0)] = `Fill`;
  arg1[(arg1.Children = 1)] = `Children`;
  return arg1;
})({});
function J4(arg1) {
  return arg1.startsWith(wBe);
}

function MBe(arg1) {
  switch (arg1) {
    case 0:
    case 2:
    case 3:
      return 0;
    case 1:
    case 5:
    case 4:
      return 1;
    default:
      throw Error(`Unhandled generation operation ${arg1}`);
  }
}

function Y4(arg1) {
  let value = new URL(zBe(arg1.operation), wBe),
    searchParams = value.searchParams;
  switch (arg1.operation) {
    case 0: {
      searchParams.set(`prompt`, arg1.prompt);
      let value2 = arg1.source == null ? void 0 : Z4(arg1.source);
      value2 != null && searchParams.set(`source`, value2);
      break;
    }
    case 1:
      searchParams.set(`prompt`, arg1.prompt);
      break;
    case 5:
      (searchParams.set(`prompt`, arg1.prompt), searchParams.set(`style`, arg1.style));
      break;
    case 2:
    case 4: {
      let result = Z4(arg1.source);
      if (result == null) return arg1.source;
      searchParams.set(`source`, result);
      break;
    }
    case 3: {
      let result = Z4(arg1.source);
      if (result == null) return arg1.source;
      searchParams.set(`prompt`, arg1.prompt);
      searchParams.set(`source`, result);
      break;
    }
    default:
      throw Error(`Unhandled deferred generation ${arg1}`);
  }
  searchParams.set(`id`, ro());
  return value.href;
}

function X4(arg1) {
  let result = BBe(arg1);
  if (result == null) return;
  let value = result.searchParams.get(`prompt`) ?? void 0,
    value2 = result.searchParams.get(`source`) ?? void 0;
  switch (result.pathname) {
    case TBe:
      return value == null
        ? void 0
        : {
            operation: 0,
            prompt: value,
            source: value2,
          };
    case EBe:
      return value == null
        ? void 0
        : {
            operation: 1,
            prompt: value,
          };
    case DBe: {
      let result2 = result.searchParams.get(`style`);
      return value == null || result2 == null
        ? void 0
        : {
            operation: 5,
            prompt: value,
            style: result2,
          };
    }
    case OBe:
      return value2 == null
        ? void 0
        : {
            operation: 2,
            source: value2,
          };
    case ABe:
      return value2 == null
        ? void 0
        : {
            operation: 4,
            source: value2,
          };
    case kBe:
      return value == null || value2 == null
        ? void 0
        : {
            operation: 3,
            prompt: value,
            source: value2,
          };
    default:
      return;
  }
}

function NBe(arg1, arg2) {
  let result = BBe(arg1),
    value = result?.searchParams.get(`source`);
  return result == null || value == null
    ? arg1
    : (result.searchParams.set(`source`, arg2(value)), result.href);
}

function PBe(arg1, arg2, arg3) {
  if (arg3 !== ``)
    return J4(arg3)
      ? Y4({
          ...arg2,
          source: arg3,
        })
      : NBe(arg1, () => arg3);
  switch (arg2.operation) {
    case 0:
      return Y4({
        operation: arg2.operation,
        prompt: arg2.prompt,
      });
    case 2:
    case 3:
    case 4:
      return ``;
    default:
      throw Error(`Unhandled deferred generation ${arg2}`);
  }
}

function FBe(arg1) {
  switch (arg1.operation) {
    case 0:
    case 2:
    case 4:
    case 3:
      return arg1.source;
    case 1:
    case 5:
      return;
    default:
      throw Error(`Unhandled deferred generation ${arg1}`);
  }
}

function IBe(arg1) {
  let result = MBe(arg1.operation);
  switch (result) {
    case 0:
      return FBe(arg1);
    case 1:
      return;
    default:
      throw Error(`Unhandled generation target ${result}`);
  }
}

function LBe(arg1) {
  switch (arg1.operation) {
    case 0:
    case 1:
    case 5:
    case 3:
      return arg1.prompt;
    case 2:
    case 4:
      return;
    default:
      throw Error(`Unhandled deferred generation ${arg1}`);
  }
}

function RBe(arg1, arg2) {
  switch (arg1.operation) {
    case 0:
    case 1:
    case 5:
    case 3:
      return {
        ...arg1,
        prompt: arg2,
      };
    case 2:
    case 4:
      return arg1;
    default:
      throw Error(`Unhandled deferred generation ${arg1}`);
  }
}

function Z4(arg1) {
  if (!J4(arg1)) return arg1;
  let result = X4(arg1);
  return result == null ? void 0 : FBe(result);
}

function zBe(arg1) {
  switch (arg1) {
    case 0:
      return TBe;
    case 1:
      return EBe;
    case 5:
      return DBe;
    case 2:
      return OBe;
    case 3:
      return kBe;
    case 4:
      return ABe;
    default:
      throw Error(`Unhandled generation operation ${arg1}`);
  }
}

function BBe(arg1) {
  if (J4(arg1))
    try {
      return new URL(arg1);
    } catch {
      return;
    }
}

var Q4 = class value {
  get width() {
    return this.maxX - this.minX;
  }
  get height() {
    return this.maxY - this.minY;
  }
  set width(arg1) {
    this.maxX = this.minX + arg1;
  }
  set height(arg1) {
    this.maxY = this.minY + arg1;
  }
  get centerX() {
    return this.minX + this.width / 2;
  }
  get centerY() {
    return this.minY + this.height / 2;
  }
  set centerX(arg1) {
    let value2 = this.width / 2;
    this.minX = arg1 - value2;
    this.maxX = arg1 + value2;
  }
  set centerY(arg1) {
    let value2 = this.height / 2;
    this.minY = arg1 - value2;
    this.maxY = arg1 + value2;
  }
  get left() {
    return this.minX;
  }
  get top() {
    return this.minY;
  }
  get right() {
    return this.maxX;
  }
  get bottom() {
    return this.maxY;
  }
  get x() {
    return this.minX;
  }
  get y() {
    return this.minY;
  }
  set y(arg1) {
    let height = this.height;
    this.minY = arg1;
    this.maxY = arg1 + height;
  }
  set x(arg1) {
    let width = this.width;
    this.minX = arg1;
    this.maxX = arg1 + width;
  }
  static MakeXYWH(arg1, arg2, arg3, arg4) {
    return new value(arg1, arg2, arg1 + arg3, arg2 + arg4);
  }
  constructor(value2 = 1 / 0, value3 = 1 / 0, value4 = -1 / 0, value5 = -1 / 0) {
    this.minX = value2;
    this.minY = value3;
    this.maxX = value4;
    this.maxY = value5;
  }
  reset() {
    this.minX = 1 / 0;
    this.minY = 1 / 0;
    this.maxX = -1 / 0;
    this.maxY = -1 / 0;
  }
  clone() {
    return new value(this.minX, this.minY, this.maxX, this.maxY);
  }
  copyFrom(arg1) {
    this.set(arg1.minX, arg1.minY, arg1.maxX, arg1.maxY);
  }
  equals(arg1) {
    return (
      this.minX === arg1.minX &&
      this.minY === arg1.minY &&
      this.maxX === arg1.maxX &&
      this.maxY === arg1.maxY
    );
  }
  set(arg1, arg2, arg3, arg4) {
    this.minX = arg1;
    this.minY = arg2;
    this.maxX = arg3;
    this.maxY = arg4;
  }
  setXYWH(arg1, arg2, arg3, arg4) {
    this.minX = arg1;
    this.minY = arg2;
    this.maxX = arg1 + arg3;
    this.maxY = arg2 + arg4;
  }
  translate(arg1, arg2) {
    this.minX += arg1;
    this.minY += arg2;
    this.maxX += arg1;
    this.maxY += arg2;
  }
  move(arg1, arg2) {
    let width = this.width,
      height = this.height;
    this.minX = arg1;
    this.minY = arg2;
    this.maxX = arg1 + width;
    this.maxY = arg2 + height;
  }
  inflate(arg1, value2 = arg1) {
    this.minX -= arg1;
    this.minY -= value2;
    this.maxX += arg1;
    this.maxY += value2;
  }
  unionRectangle(arg1, arg2, arg3, arg4) {
    arg1 < this.minX && (this.minX = arg1);
    arg2 < this.minY && (this.minY = arg2);
    arg3 > this.maxX && (this.maxX = arg3);
    arg4 > this.maxY && (this.maxY = arg4);
  }
  unionBounds(arg1) {
    this.unionRectangle(arg1.minX, arg1.minY, arg1.maxX, arg1.maxY);
  }
  clip(arg1) {
    arg1.minX > this.minX && (this.minX = arg1.minX);
    arg1.minY > this.minY && (this.minY = arg1.minY);
    arg1.maxX < this.maxX && (this.maxX = arg1.maxX);
    arg1.maxY < this.maxY && (this.maxY = arg1.maxY);
  }
  containsPoint(arg1, arg2) {
    return this.minX <= arg1 && this.minY <= arg2 && this.maxX >= arg1 && this.maxY >= arg2;
  }
  isEmpty() {
    return !(this.minX < this.maxX && this.minY < this.maxY);
  }
  intersects(arg1) {
    return (
      this.minX < arg1.maxX && this.maxX > arg1.minX && this.minY < arg1.maxY && this.maxY > arg1.minY
    );
  }
  includes(arg1) {
    return (
      this.minX <= arg1.minX &&
      this.minY <= arg1.minY &&
      this.maxX >= arg1.maxX &&
      this.maxY >= arg1.maxY
    );
  }
  intersectsLineSegment(arg1, arg2) {
    let value2 = (arg2.x - arg1.x) / 2,
      value3 = (arg2.y - arg1.y) / 2,
      value4 = arg1.x + value2 - this.centerX,
      value5 = arg1.y + value3 - this.centerY,
      value6 = this.width / 2,
      value7 = this.height / 2,
      result = Math.abs(value2);
    if (Math.abs(value4) > value6 + result) return false;
    let result2 = Math.abs(value3);
    return Math.abs(value5) > value7 + result2
      ? false
      : Math.abs(value4 * value3 - value5 * value2) <= value6 * result2 + value7 * result;
  }
  intersectsWithTransform(arg1, arg2) {
    if (this.width < 0 || this.height < 0 || arg1.width < 0 || arg1.height < 0) return false;
    let minX = this.minX,
      maxX = this.maxX,
      minY = this.minY,
      maxY = this.maxY,
      minX2 = arg1.minX,
      maxX2 = arg1.maxX,
      minY2 = arg1.minY,
      maxY2 = arg1.maxY,
      a = arg2.a,
      b4 = arg2.b,
      c = arg2.c,
      d = arg2.d,
      tx2 = arg2.tx,
      ty2 = arg2.ty,
      result = Math.sign(b3(arg2));
    if (result === 0) return false;
    let value2 = a * minX2 + c * minY2 + tx2,
      value3 = b4 * minX2 + d * minY2 + ty2,
      value4 = a * minX2 + c * maxY2 + tx2,
      value5 = b4 * minX2 + d * maxY2 + ty2,
      value6 = a * maxX2 + c * maxY2 + tx2,
      value7 = b4 * maxX2 + d * maxY2 + ty2,
      value8 = a * maxX2 + c * minY2 + tx2,
      value9 = b4 * maxX2 + d * minY2 + ty2;
    if (
      Math.max(value2, value4, value8, value6) <= minX ||
      Math.min(value2, value4, value8, value6) >= maxX ||
      Math.max(value3, value5, value9, value7) <= minY ||
      Math.min(value3, value5, value9, value7) >= maxY
    )
      return false;
    {
      let value10 = result * (value5 - value3),
        value11 = result * (value2 - value4),
        result2 = _3(value10, value11, minX, minY),
        result3 = _3(value10, value11, maxX, minY),
        result4 = _3(value10, value11, minX, maxY),
        result5 = _3(value10, value11, maxX, maxY),
        result6 = Math.min(result2, result3, result4, result5);
      if (
        Math.max(result2, result3, result4, result5) < _3(value10, value11, value2, value3) ||
        result6 > _3(value10, value11, value6, value7)
      )
        return false;
    }
    {
      let value10 = result * (value3 - value9),
        value11 = result * (value8 - value2),
        result2 = _3(value10, value11, minX, minY),
        result3 = _3(value10, value11, maxX, minY),
        result4 = _3(value10, value11, minX, maxY),
        result5 = _3(value10, value11, maxX, maxY),
        result6 = Math.min(result2, result3, result4, result5);
      if (
        Math.max(result2, result3, result4, result5) < _3(value10, value11, value2, value3) ||
        result6 > _3(value10, value11, value6, value7)
      )
        return false;
    }
    return true;
  }
  transform(arg1) {
    if (this.minX > this.maxX || this.minY > this.maxY) return;
    let minX = this.minX,
      minY = this.minY,
      maxX = this.maxX,
      maxY = this.maxY,
      a = arg1.a,
      b4 = arg1.b,
      c = arg1.c,
      d = arg1.d,
      tx2 = arg1.tx,
      ty2 = arg1.ty;
    if (b4 === 0 && c === 0) {
      let value4 = a * minX + tx2,
        value5 = a * maxX + tx2,
        value6 = d * minY + ty2,
        value7 = d * maxY + ty2;
      this.minX = Math.min(value4, value5);
      this.maxX = Math.max(value4, value5);
      this.minY = Math.min(value6, value7);
      this.maxY = Math.max(value6, value7);
      return;
    }
    let value2 = a * minX + c * minY + tx2,
      value3 = b4 * minX + d * minY + ty2;
    this.minX = value2;
    this.minY = value3;
    this.maxX = value2;
    this.maxY = value3;
    value2 = a * maxX + c * minY + tx2;
    value3 = b4 * maxX + d * minY + ty2;
    value2 < this.minX && (this.minX = value2);
    value3 < this.minY && (this.minY = value3);
    value2 > this.maxX && (this.maxX = value2);
    value3 > this.maxY && (this.maxY = value3);
    value2 = a * minX + c * maxY + tx2;
    value3 = b4 * minX + d * maxY + ty2;
    value2 < this.minX && (this.minX = value2);
    value3 < this.minY && (this.minY = value3);
    value2 > this.maxX && (this.maxX = value2);
    value3 > this.maxY && (this.maxY = value3);
    value2 = a * maxX + c * maxY + tx2;
    value3 = b4 * maxX + d * maxY + ty2;
    value2 < this.minX && (this.minX = value2);
    value3 < this.minY && (this.minY = value3);
    value2 > this.maxX && (this.maxX = value2);
    value3 > this.maxY && (this.maxY = value3);
  }
};
function $4(arg1, arg2) {
  return Math.sqrt(e3(arg1, arg2));
}

function e3(arg1, arg2) {
  let value = arg2.x - arg1.x,
    value2 = arg2.y - arg1.y;
  return value * value + value2 * value2;
}

function t3(arg1) {
  return Math.sqrt(arg1.x * arg1.x + arg1.y * arg1.y);
}

function n3(arg1, arg2) {
  return {
    x: arg1.x - arg2.x,
    y: arg1.y - arg2.y,
  };
}

function VBe(arg1, arg2) {
  return {
    x: arg1.x * 2 - arg2.x,
    y: arg1.y * 2 - arg2.y,
  };
}

function HBe(arg1) {
  let result = t3(arg1);
  return {
    x: arg1.x / result,
    y: arg1.y / result,
  };
}

function r3(arg1, arg2) {
  return Math.atan2(arg2.y - arg1.y, arg2.x - arg1.x);
}

function UBe(arg1, arg2, arg3) {
  let result = Math.cos(arg3),
    result2 = Math.sin(arg3);
  return {
    x: arg1 * result - arg2 * result2,
    y: arg1 * result2 + arg2 * result,
  };
}

function WBe(arg1) {
  let value = Math.PI * 2;
  return ((arg1 % value) + value) % value;
}

function i3(arg1) {
  return ((arg1 % 360) + 360) % 360;
}

function GBe(arg1, arg2, arg3) {
  let value = arg2.x - arg1.x,
    value2 = arg2.y - arg1.y,
    result = Math.sqrt(value * value + value2 * value2);
  if (result < 1e-9)
    return {
      x: arg2.x,
      y: arg2.y,
    };
  let value3 = Math.round(Math.atan2(value2, value) / arg3) * arg3;
  return {
    x: arg1.x + Math.cos(value3) * result,
    y: arg1.y + Math.sin(value3) * result,
  };
}

function KBe(arg1, arg2) {
  return WBe(arg2 - arg1);
}

function a3(arg1, arg2, arg3, arg4) {
  let result = Math.min(arg1, arg3),
    result2 = Math.min(arg2, arg4),
    result3 = Math.abs(arg1 - arg3),
    result4 = Math.abs(arg2 - arg4);
  return Q4.MakeXYWH(result, result2, result3, result4);
}

function o3(arg1, arg2) {
  return arg2 === 0 ? 0 : arg1 / arg2;
}

function s3(arg1, arg2) {
  return arg2 === 0 ? 1 : arg1 / arg2;
}

function c3(arg1) {
  return (180 / Math.PI) * arg1;
}

function l3(arg1) {
  return (Math.PI / 180) * arg1;
}

function u3(arg1, arg2, arg3, arg4, arg5) {
  return arg4 + ((arg1 - arg2) * (arg5 - arg4)) / (arg3 - arg2);
}

function d3(arg1, arg2, arg3) {
  return Math.min(Math.max(arg2, arg1), arg3);
}

function f3(arg1, arg2, value = 2 ** -52) {
  return Math.abs(arg1 - arg2) < value;
}

function qBe(arg1) {
  if (!arg1) return false;
  let value = Math.PI * 2;
  return !f3(((arg1 % value) + value) % value, 0);
}

function p3(arg1, arg2, value = 2 ** -52) {
  return f3(arg1[0], arg2[0], value) && f3(arg1[1], arg2[1], value);
}

function m3(arg1) {
  return 1 - (1 - arg1) ** 3;
}

function JBe(arg1) {
  return 1 - (1 - arg1) ** 5;
}

function YBe(arg1, arg2) {
  return 1 + (arg2 + 1) * (arg1 - 1) ** 3 + arg2 * (arg1 - 1) ** 2;
}

function h3(arg1, arg2, arg3) {
  return arg1 + arg3 * (arg2 - arg1);
}

function XBe(arg1, arg2, arg3) {
  return arg1 * (arg2 / arg1) ** arg3;
}

function g3(arg1, arg2, arg3) {
  return o3(arg3 - arg1, arg2 - arg1);
}

function _3(arg1, arg2, arg3, arg4) {
  return arg1 * arg3 + arg2 * arg4;
}

function v3(arg1, arg2, arg3, arg4) {
  return arg1 * arg4 - arg2 * arg3;
}

function y3(arg1, arg2) {
  let result = Math.max(arg2.width / arg1.width, arg2.height / arg1.height),
    value = arg1.width * result,
    value2 = arg1.height * result;
  return Q4.MakeXYWH(
    arg2.x + (arg2.width - value) / 2,
    arg2.y + (arg2.height - value2) / 2,
    value,
    value2,
  );
}

function b3(arg1) {
  return arg1.a * arg1.d - arg1.b * arg1.c;
}

function x3(arg1, arg2) {
  let result = b3(arg1);
  return {
    x: (arg1.d * arg2.x - arg1.c * arg2.y) / result,
    y: (arg1.a * arg2.y - arg1.b * arg2.x) / result,
  };
}

function S3(arg1, arg2) {
  return Math.round(arg1 / arg2) * arg2;
}

function C3(arg1, arg2, arg3, arg4) {
  return arg2 + (arg1 - arg2) * Math.exp(-arg3 * arg4);
}

function ZBe(arg1) {
  return arg1 * arg1 * (3 - 2 * arg1);
}

function w3(arg1, arg2, arg3, arg4, arg5) {
  let value = 1 - arg5;
  return (
    +value * value * value * arg1 +
    3 * value * value * arg5 * arg2 +
    3 * value * arg5 * arg5 * arg3 +
    1 * arg5 * arg5 * arg5 * arg4
  );
}

function T3(arg1, arg2, arg3, arg4, arg5) {
  let value = 1 - arg5;
  return (
    3 * value * value * (arg2 - arg1) +
    6 * value * arg5 * (arg3 - arg2) +
    3 * arg5 * arg5 * (arg4 - arg3)
  );
}

function QBe(arg1, arg2, arg3, arg4, arg5) {
  return 6 * (1 - arg5) * (arg3 - 2 * arg2 + arg1) + 6 * arg5 * (arg4 - 2 * arg3 + arg2);
}

function $Be(arg1, arg2, arg3, arg4) {
  let value = 3 * arg2 - 3 * arg3 + arg4 - arg1,
    value2 = 2 * (arg1 - 2 * arg2 + arg3),
    value3 = arg2 - arg1,
    value4 = value2 * value2 - 4 * value * value3;
  if (value4 < 0)
    return {
      t0: NaN,
      t1: NaN,
    };
  let value5 = -(value2 + (value2 >= 0 ? 1 : -1) * Math.sqrt(value4)) / 2;
  return {
    t0: value5 / value,
    t1: value3 / value5,
  };
}

function E3(arg1, arg2, arg3, arg4, arg5) {
  let result = $Be(arg1, arg2, arg3, arg4),
    t02 = result.t0,
    t12 = result.t1;
  if (t02 > 0 && t02 < 1) {
    let result2 = w3(arg1, arg2, arg3, arg4, t02);
    arg5[0] = Math.min(arg5[0], result2);
    arg5[1] = Math.max(arg5[1], result2);
  }
  if (t12 > 0 && t12 < 1) {
    let result2 = w3(arg1, arg2, arg3, arg4, t12);
    arg5[0] = Math.min(arg5[0], result2);
    arg5[1] = Math.max(arg5[1], result2);
  }
}

var eVe = 48;
var tVe = 1e-12;
function nVe(arg1, arg2, arg3, arg4, arg5) {
  let result = $Be(arg1, arg2, arg3, arg4),
    items = [0],
    result2 = Math.min(result.t0, result.t1),
    result3 = Math.max(result.t0, result.t1);
  result2 > 0 && result2 < 1 && items.push(result2);
  result3 > 0 && result3 < 1 && result3 !== result2 && items.push(result3);
  items.push(1);
  let items2 = [],
    value = arg1;
  for (let number = 1; number < items.length; number++) {
    let value2 = number === items.length - 1 ? arg4 : w3(arg1, arg2, arg3, arg4, items[number]),
      value3 = items[number - 1],
      value4 = items[number],
      value5 = value,
      value6 = value2;
    if (((value = value2), (value5 - arg5) * (value6 - arg5) > 0 || value5 === value6)) continue;
    let value7 = (value3 + value4) / 2;
    for (let number2 = 0; number2 < eVe && !(value4 - value3 <= tVe); number2++) {
      let result4 = w3(arg1, arg2, arg3, arg4, value7);
      if (result4 === arg5) break;
      (value5 - arg5) * (result4 - arg5) <= 0
        ? (value4 = value7)
        : ((value3 = value7), (value5 = result4));
      let result5 = T3(arg1, arg2, arg3, arg4, value7),
        value8 = value7 - (result4 - arg5) / result5;
      value7 = value8 > value3 && value8 < value4 ? value8 : (value3 + value4) / 2;
    }
    items2.push(value7);
  }
  return items2;
}

var rVe = 6;
var iVe = 1e-7;
var aVe = 40;
function oVe(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10) {
  if (
    !(arg1 > 0 || arg2 > 0 || arg3 > 0 || arg4 > 0 || arg5 > 0 || arg6 > 0) ||
    !(arg1 < 0 || arg2 < 0 || arg3 < 0 || arg4 < 0 || arg5 < 0 || arg6 < 0)
  )
    return;
  if (arg9 === 0 || arg8 - arg7 <= iVe) {
    arg10.push((arg7 + arg8) / 2);
    return;
  }
  let value = (arg1 + arg2) / 2,
    value2 = (arg2 + arg3) / 2,
    value3 = (arg3 + arg4) / 2,
    value4 = (arg4 + arg5) / 2,
    value5 = (arg5 + arg6) / 2,
    value6 = (value + value2) / 2,
    value7 = (value2 + value3) / 2,
    value8 = (value3 + value4) / 2,
    value9 = (value4 + value5) / 2,
    value10 = (value6 + value7) / 2,
    value11 = (value7 + value8) / 2,
    value12 = (value8 + value9) / 2,
    value13 = (value10 + value11) / 2,
    value14 = (value11 + value12) / 2,
    value15 = (value13 + value14) / 2,
    value16 = (arg7 + arg8) / 2;
  oVe(arg1, value, value6, value10, value13, value15, arg7, value16, arg9 - 1, arg10);
  oVe(value15, value14, value12, value9, value5, arg6, value16, arg8, arg9 - 1, arg10);
}

function sVe(arg1, arg2, arg3, arg4, arg5) {
  let value = arg1.x - arg5.x,
    value2 = arg1.y - arg5.y,
    value3 = arg2.x - arg5.x,
    value4 = arg2.y - arg5.y,
    value5 = arg3.x - arg5.x,
    value6 = arg3.y - arg5.y,
    value7 = arg4.x - arg5.x,
    value8 = arg4.y - arg5.y,
    value9 = 3 * (arg2.x - arg1.x),
    value10 = 3 * (arg2.y - arg1.y),
    value11 = 3 * (arg3.x - arg2.x),
    value12 = 3 * (arg3.y - arg2.y),
    value13 = 3 * (arg4.x - arg3.x),
    value14 = 3 * (arg4.y - arg3.y),
    value15 = value9 * value + value10 * value2,
    value16 = 0.6 * (value9 * value3 + value10 * value4) + 0.4 * (value11 * value + value12 * value2),
    value17 =
      0.3 * (value9 * value5 + value10 * value6) +
      0.6 * (value11 * value3 + value12 * value4) +
      0.1 * (value13 * value + value14 * value2),
    value18 =
      0.1 * (value9 * value7 + value10 * value8) +
      0.6 * (value11 * value5 + value12 * value6) +
      0.3 * (value13 * value3 + value14 * value4),
    value19 = 0.4 * (value11 * value7 + value12 * value8) + 0.6 * (value13 * value5 + value14 * value6),
    value20 = value13 * value7 + value14 * value8,
    items = [];
  oVe(value15, value16, value17, value18, value19, value20, 0, 1, aVe, items);
  let number = 0,
    value21 = value * value + value2 * value2,
    value22 = value7 * value7 + value8 * value8;
  value22 < value21 && ((number = 1), (value21 = value22));
  for (let value24 of items) {
    let value25 = w3(arg1.x, arg2.x, arg3.x, arg4.x, value24) - arg5.x,
      value26 = w3(arg1.y, arg2.y, arg3.y, arg4.y, value24) - arg5.y,
      value27 = value25 * value25 + value26 * value26;
    value27 < value21 && ((value21 = value27), (number = value24));
  }
  let value23 = number;
  for (let number2 = 0; number2 < rVe; number2++) {
    let value24 = w3(arg1.x, arg2.x, arg3.x, arg4.x, value23) - arg5.x,
      value25 = w3(arg1.y, arg2.y, arg3.y, arg4.y, value23) - arg5.y,
      result = T3(arg1.x, arg2.x, arg3.x, arg4.x, value23),
      result2 = T3(arg1.y, arg2.y, arg3.y, arg4.y, value23),
      result3 = QBe(arg1.x, arg2.x, arg3.x, arg4.x, value23),
      result4 = QBe(arg1.y, arg2.y, arg3.y, arg4.y, value23),
      value26 = value24 * result + value25 * result2,
      value27 = result * result + result2 * result2 + value24 * result3 + value25 * result4;
    if (value27 === 0) break;
    let result5 = d3(0, value23 - value26 / value27, 1),
      value28 = w3(arg1.x, arg2.x, arg3.x, arg4.x, result5) - arg5.x,
      value29 = w3(arg1.y, arg2.y, arg3.y, arg4.y, result5) - arg5.y,
      value30 = value28 * value28 + value29 * value29;
    if (value30 >= value21) break;
    value21 = value30;
    number = result5;
    value23 = result5;
  }
  return {
    t: number,
    distanceSq: value21,
  };
}

function cVe(arg1, arg2, arg3) {
  let result = n3(arg2, arg1),
    result2 = n3(arg3, arg1),
    result3 = d3(0, _3(result2.x, result2.y, result.x, result.y) / e3(arg1, arg2), 1);
  return {
    t: result3,
    distanceSq: e3(arg3, {
      x: arg1.x + result.x * result3,
      y: arg1.y + result.y * result3,
    }),
  };
}

function lVe(
  arg1,
  arg2,
  arg3,
  arg4,
  arg5,
  arg6,
  arg7,
  arg8,
  arg9,
  arg10,
  arg11,
  arg12,
  arg13,
  arg14,
  arg15,
  arg16,
  arg17,
  arg18,
) {
  return w3(
    w3(arg1, arg2, arg3, arg4, arg18),
    w3(arg5, arg6, arg7, arg8, arg18),
    w3(arg9, arg10, arg11, arg12, arg18),
    w3(arg13, arg14, arg15, arg16, arg18),
    arg17,
  );
}

function uVe(arg1) {
  arg1 -= (arg1 >>> 1) & 0x55555555;
  arg1 = (arg1 & 858993459) + ((arg1 >>> 2) & 858993459);
  return (((arg1 + (arg1 >>> 4)) & 0xf0f0f0f) * 16843009) >>> 24;
}

function D3(arg1, arg2, arg3, arg4) {
  if (arg1 < arg3.minX || arg2 < arg3.minY || arg1 > arg3.maxX || arg2 > arg3.maxY) return false;
  if (arg4 == null) return true;
  let value = arg4[0],
    value2 = arg4[1],
    value3 = arg4[2],
    value4 = arg4[3],
    number = 0,
    value5 = arg1,
    value6 = arg2;
  arg1 < arg3.minX + value && arg2 < arg3.minY + value
    ? ((number = value), (value5 = arg3.minX + value), (value6 = arg3.minY + value))
    : arg1 > arg3.maxX - value2 && arg2 < arg3.minY + value2
      ? ((number = value2), (value5 = arg3.maxX - value2), (value6 = arg3.minY + value2))
      : arg1 > arg3.maxX - value3 && arg2 > arg3.maxY - value3
        ? ((number = value3), (value5 = arg3.maxX - value3), (value6 = arg3.maxY - value3))
        : arg1 < arg3.minX + value4 &&
          arg2 > arg3.maxY - value4 &&
          ((number = value4), (value5 = arg3.minX + value4), (value6 = arg3.maxY - value4));
  let value7 = arg1 - value5,
    value8 = arg2 - value6;
  return value7 * value7 + value8 * value8 <= number * number;
}

var dVe = `modulepreload`;
var fVe = function (arg1, arg2) {
  return new URL(arg1, arg2).href;
};
var pVe = {};
var mVe = {};
var hVe = function (arg1) {
  return arg1.pathname.endsWith(`.css`);
};
var gVe = function (arg1, arg2, arg3) {
  if (arg2 in arg1) return arg1[arg2];
  let descriptor = arg3();
  if (!descriptor) {
    arg1[arg2] = void 0;
    return;
  }
  let result = descriptor.then(
    () => {
      arg1[arg2] = void 0;
    },
    (result2) => {
      throw (delete arg1[arg2], result2);
    },
  );
  arg1[arg2] = result;
  return result;
};
var O3 = function (arg1, arg2, arg3) {
  let result = Promise.resolve();
  if (arg2 && arg2.length > 0) {
    let value,
      result2 = document.querySelector(`meta[property=csp-nonce]`),
      value2 = result2?.nonce || result2?.getAttribute(`nonce`);
    function handleAction2(arg12) {
      return Promise.all(
        arg12.map((item) =>
          Promise.resolve(item).then(
            (result3) => ({
              status: `fulfilled`,
              value: result3,
            }),
            (result3) => ({
              status: `rejected`,
              reason: result3,
            }),
          ),
        ),
      );
    }
    function handleAction3(arg12) {
      return import.meta.resolve ? new URL(import.meta.resolve(arg12)) : new URL(arg12, import.meta.url);
    }
    result = handleAction2(
      arg2
        .map((item) => {
          item = fVe(item, arg3);
          let result3 = handleAction3(item),
            result4 = hVe(result3);
          return gVe(pVe, result3.href, () => {
            if (value === void 0) {
              value = {
                all: new Set(),
                styles: new Set(),
              };
              let elementsByTagName = document.getElementsByTagName(`link`);
              for (let value5 = elementsByTagName.length - 1; value5 >= 0; value5--) {
                let value6 = elementsByTagName[value5];
                value.all.add(value6.href);
                value6.rel === `stylesheet` && value.styles.add(value6.href);
              }
            }
            let value3 = result4 ? value.styles : value.all,
              value4 = result4 ? mVe[result3.href] : void 0;
            if (!value4 && value3.has(result3.href)) return;
            let result5 = document.createElement(`link`);
            if (
              ((result5.rel = result4 ? `stylesheet` : dVe),
              result4 || (result5.as = `script`),
              (result5.crossOrigin = ``),
              (result5.href = result3.href),
              value2 && result5.setAttribute(`nonce`, value2),
              value4 && delete mVe[result3.href],
              value4?.isConnected ? value4.replaceWith(result5) : document.head.appendChild(result5),
              result4)
            )
              return new Promise((arg12, arg22) => {
                let handleAction4 = (arg13) => {
                  result5.removeEventListener(`load`, handleAction4);
                  result5.removeEventListener(`error`, handleAction4);
                  arg13.type === `error`
                    ? ((mVe[result3.href] = result5),
                      arg22(Error(`Unable to preload CSS for ${result3}`)))
                    : arg12(arg13);
                };
                result5.addEventListener(`load`, handleAction4);
                result5.addEventListener(`error`, handleAction4);
              });
          });
        })
        .filter((item) => item !== void 0),
    );
  }
  function handleAction(arg12) {
    let value = new Event(`vite:preloadError`, {
      cancelable: true,
    });
    if (((value.payload = arg12), window.dispatchEvent(value), !value.defaultPrevented)) throw arg12;
  }
  return result.then((result2) => {
    for (let value of result2 || []) value.status === `rejected` && handleAction(value.reason);
    return arg1().catch(handleAction);
  });
};
async function _Ve(value = {}) {
  var value2,
    value3 = value,
    value4 = !!globalThis.window,
    value5 = !!globalThis.WorkerGlobalScope,
    value6 = globalThis.process?.versions?.node && globalThis.process?.type != `renderer`;
  if (value6) {
    let { createRequire } = await O3(
      async () => {
        let { createRequire: createRequire2 } = await Promise.resolve().then(() => toESModule(bde(), 1));
        return {
          createRequire: createRequire2,
        };
      },
      [],
      import.meta.url,
    );
    var result = createRequire(import.meta.url);
  }
  var text = `./this.program`,
    handleAction = (arg1, arg2) => {
      throw arg2;
    },
    url = import.meta.url,
    text2 = ``;
  function handleAction2(arg1) {
    return value3.locateFile ? value3.locateFile(arg1, text2) : text2 + arg1;
  }
  var value7, value8;
  if (value6) {
    var result2 = result(`node:fs`);
    url.startsWith(`file:`) &&
      (text2 = result(`node:path`).dirname(result(`node:url`).fileURLToPath(url)) + `/`);
    value8 = (arg1) => ((arg1 = handleAction3(arg1) ? new URL(arg1) : arg1), result2.readFileSync(arg1));
    value7 = async (arg1, value57 = true) => (
      (arg1 = handleAction3(arg1) ? new URL(arg1) : arg1),
      result2.readFileSync(arg1, value57 ? void 0 : `utf8`)
    );
    process.argv.length > 1 && (text = process.argv[1].replace(/\\/g, `/`));
    process.argv.slice(2);
    handleAction = (arg1, arg2) => {
      throw ((process.exitCode = arg1), arg2);
    };
  } else if (value4 || value5) {
    try {
      text2 = new URL(`.`, url).href;
    } catch {}
    value7 = async (arg1) => {
      var value57 = await fetch(arg1, {
        credentials: `same-origin`,
      });
      if (value57.ok) return value57.arrayBuffer();
      throw Error(value57.status + ` : ` + value57.url);
    };
  }
  var result3 = console.log.bind(console),
    result4 = console.error.bind(console),
    value9,
    value10 = false,
    value11,
    handleAction3 = (arg1) => arg1.startsWith(`file://`);
  class value12 {}
  class value13 extends value12 {}
  var value14,
    value15,
    value16 = false;
  function handleAction4() {
    var buffer = value54.buffer;
    value3.HEAP8 = value22 = new Int8Array(buffer);
    value3.HEAP16 = value19 = new Int16Array(buffer);
    value3.HEAPU8 = value28 = new Uint8Array(buffer);
    value3.HEAPU16 = value25 = new Uint16Array(buffer);
    value3.HEAP32 = value20 = new Int32Array(buffer);
    value3.HEAPU32 = value26 = new Uint32Array(buffer);
    value3.HEAPF32 = value23 = new Float32Array(buffer);
    value3.HEAPF64 = value24 = new Float64Array(buffer);
    value21 = new BigInt64Array(buffer);
    value27 = new BigUint64Array(buffer);
  }
  function handleAction5() {
    value16 = true;
    value56.Tc();
  }
  function handleAction6(arg1) {
    value3.onAbort?.(arg1);
    arg1 = `Aborted(${arg1})`;
    result4(arg1);
    value10 = true;
    arg1 += `. Build with -sASSERTIONS for more info.`;
    var runtimeError = new WebAssembly.RuntimeError(arg1);
    throw (value15?.(runtimeError), runtimeError);
  }
  var value17;
  function handleAction7() {
    return value3.locateFile
      ? handleAction2(`pencil.wasm`)
      : new URL(new URL(`pencil-Cu0GkL8Q.wasm`, import.meta.url).href, `` + import.meta.url).href;
  }
  function handleAction8(arg1) {
    if (arg1 == value17 && value9) return new Uint8Array(value9);
    if (value8) return value8(arg1);
    throw `both async and sync fetching of the wasm failed`;
  }
  async function handleAction9(arg1) {
    if (!value9)
      try {
        var value57 = await value7(arg1);
        return new Uint8Array(value57);
      } catch {}
    return handleAction8(arg1);
  }
  async function handleAction10(arg1, arg2) {
    try {
      var value57 = await handleAction9(arg1);
      return await WebAssembly.instantiate(value57, arg2);
    } catch (error) {
      result4(`failed to asynchronously prepare wasm: ${error}`);
      handleAction6(error);
    }
  }
  async function handleAction11(arg1, arg2, arg3) {
    if (!arg1 && !value6)
      try {
        var result5 = fetch(arg2, {
          credentials: `same-origin`,
        });
        return await WebAssembly.instantiateStreaming(result5, arg3);
      } catch (error) {
        result4(`wasm streaming compile failed: ${error}`);
        result4(`falling back to ArrayBuffer instantiation`);
      }
    return handleAction10(arg2, arg3);
  }
  function handleAction12() {
    return {
      a: options5,
    };
  }
  async function handleAction13() {
    function handleAction263(arg1, arg2) {
      value56 = arg1.exports;
      value56 = handleAction261(value56);
      handleAction245(value56);
      value3.wasmExports = value56;
      handleAction4();
      return value56;
    }
    function handleAction264(arg1) {
      return handleAction263(arg1.instance);
    }
    var result5 = handleAction12();
    value17 ??= handleAction7();
    return handleAction264(await handleAction11(value9, value17, result5));
  }
  class value18 {
    name = `ExitStatus`;
    constructor(arg1) {
      this.message = `Program terminated with exit(${arg1})`;
      this.status = arg1;
    }
  }
  var value19,
    value20,
    value21,
    value22,
    value23,
    value24,
    value25,
    value26,
    value27,
    value28,
    handleAction14 = (arg1) => value51(arg1),
    handleAction15 = () => value53(),
    value29 = new TextDecoder(),
    handleAction16 = (arg1, arg2, arg3, arg4) => {
      var value57 = arg2 + arg3;
      if (arg4) return value57;
      for (; arg1[arg2] && !(arg2 >= value57); ) ++arg2;
      return arg2;
    },
    handleAction17 = (arg1, arg2, arg3) => {
      if (((arg1 >>>= 0), !arg1)) return ``;
      var result5 = handleAction16(value28, arg1, arg2, arg3);
      return value29.decode(value28.subarray(arg1 >>> 0, result5 >>> 0));
    },
    number = 0x20000000000000,
    value30 = -0x20000000000000,
    handleAction18 = (arg1) => (arg1 < value30 || arg1 > number ? NaN : Number(arg1));
  function handleAction19(arg1, arg2, arg3) {
    arg3 >>>= 0;
    return 0;
  }
  function handleAction20(arg1, arg2) {
    arg2 >>>= 0;
  }
  function handleAction21(arg1, arg2, arg3) {
    arg3 >>>= 0;
    return 0;
  }
  function handleAction22(arg1, arg2) {
    arg1 >>>= 0;
    arg2 >>>= 0;
  }
  function handleAction23(arg1, arg2, arg3, arg4) {
    arg2 >>>= 0;
    arg3 >>>= 0;
  }
  function handleAction24(arg1, arg2, arg3, arg4) {
    arg2 >>>= 0;
    arg4 >>>= 0;
  }
  function handleAction25(arg1, arg2) {
    arg1 >>>= 0;
    arg2 >>>= 0;
  }
  var handleAction26 = () => handleAction6(``),
    handleAction27 = () => {},
    handleAction28 = () => {
      throw new value13();
    };
  function handleAction29(arg1, arg2) {
    arg1 = handleAction18(arg1);
    arg2 >>>= 0;
    var value57 = new Date(arg1 * 1e3);
    value20[(arg2 >>> 2) >>> 0] = value57.getUTCSeconds();
    value20[((arg2 + 4) >>> 2) >>> 0] = value57.getUTCMinutes();
    value20[((arg2 + 8) >>> 2) >>> 0] = value57.getUTCHours();
    value20[((arg2 + 12) >>> 2) >>> 0] = value57.getUTCDate();
    value20[((arg2 + 16) >>> 2) >>> 0] = value57.getUTCMonth();
    value20[((arg2 + 20) >>> 2) >>> 0] = value57.getUTCFullYear() - 1900;
    value20[((arg2 + 24) >>> 2) >>> 0] = value57.getUTCDay();
    var result5 = Date.UTC(value57.getUTCFullYear(), 0, 1, 0, 0, 0, 0),
      value58 = ((value57.getTime() - result5) / 864e5) | 0;
    value20[((arg2 + 28) >>> 2) >>> 0] = value58;
  }
  function handleAction30(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    arg1 >>>= 0;
    arg5 = handleAction18(arg5);
    arg6 >>>= 0;
    arg7 >>>= 0;
    return -52;
  }
  function handleAction31(arg1, arg2, arg3, arg4, arg5, arg6) {
    arg1 >>>= 0;
    arg2 >>>= 0;
    arg6 = handleAction18(arg6);
  }
  var options = {},
    handleAction32 = (arg1) => {
      if (arg1 instanceof value18 || arg1 == `unwind`) return value11;
      handleAction(1, arg1);
    },
    handleAction33 = () => true,
    handleAction34 = (arg1) => {
      value11 = arg1;
      handleAction33() || (value10 = true);
      handleAction(arg1, new value18(arg1));
    },
    handleAction35 = (arg1, arg2) => {
      value11 = arg1;
      handleAction34(arg1);
    },
    handleAction36 = () => {
      if (!handleAction33())
        try {
          handleAction35(value11);
        } catch (error) {
          handleAction32(error);
        }
    },
    handleAction37 = (arg1) => {
      if (!value10)
        try {
          return arg1();
        } catch (error) {
          handleAction32(error);
        } finally {
          handleAction36();
        }
    },
    handleAction38 = () => performance.now(),
    handleAction39 = (arg1, arg2) => (
      options[arg1] && (clearTimeout(options[arg1].id), delete options[arg1]),
      arg2 &&
        (options[arg1] = {
          id: setTimeout(() => {
            delete options[arg1];
            handleAction37(() => value49(arg1, handleAction38()));
          }, arg2),
          timeout_ms: arg2,
        }),
      0
    ),
    handleAction40 = (arg1, arg2, arg3, arg4) => {
      if (((arg3 >>>= 0), !(arg4 > 0))) return 0;
      for (
        var value57 = arg3, value58 = arg3 + arg4 - 1, number4 = 0;
        number4 < arg1.length;
        ++number4
      ) {
        var result5 = arg1.codePointAt(number4);
        if (result5 <= 127) {
          if (arg3 >= value58) break;
          arg2[arg3++ >>> 0] = result5;
        } else if (result5 <= 2047) {
          if (arg3 + 1 >= value58) break;
          arg2[arg3++ >>> 0] = 192 | (result5 >> 6);
          arg2[arg3++ >>> 0] = 128 | (result5 & 63);
        } else if (result5 <= 65535) {
          if (arg3 + 2 >= value58) break;
          arg2[arg3++ >>> 0] = 224 | (result5 >> 12);
          arg2[arg3++ >>> 0] = 128 | ((result5 >> 6) & 63);
          arg2[arg3++ >>> 0] = 128 | (result5 & 63);
        } else {
          if (arg3 + 3 >= value58) break;
          arg2[arg3++ >>> 0] = 240 | (result5 >> 18);
          arg2[arg3++ >>> 0] = 128 | ((result5 >> 12) & 63);
          arg2[arg3++ >>> 0] = 128 | ((result5 >> 6) & 63);
          arg2[arg3++ >>> 0] = 128 | (result5 & 63);
          number4++;
        }
      }
      arg2[arg3 >>> 0] = 0;
      return arg3 - value57;
    },
    handleAction41 = (arg1, arg2, arg3) => handleAction40(arg1, value28, arg2, arg3),
    handleAction42 = function (arg1, arg2, arg3, arg4) {
      arg1 >>>= 0;
      arg2 >>>= 0;
      arg3 >>>= 0;
      arg4 >>>= 0;
      var fullYear = new Date().getFullYear(),
        value57 = new Date(fullYear, 0, 1),
        value58 = new Date(fullYear, 6, 1),
        timezoneOffset = value57.getTimezoneOffset(),
        timezoneOffset2 = value58.getTimezoneOffset(),
        result5 = Math.max(timezoneOffset, timezoneOffset2);
      value26[(arg1 >>> 2) >>> 0] = result5 * 60;
      value20[(arg2 >>> 2) >>> 0] = +(timezoneOffset != timezoneOffset2);
      var handleAction263 = (arg12) => {
          var value59 = arg12 >= 0 ? `-` : `+`,
            result8 = Math.abs(arg12);
          return `UTC${value59}${String(Math.floor(result8 / 60)).padStart(2, `0`)}${String(result8 % 60).padStart(2, `0`)}`;
        },
        result6 = handleAction263(timezoneOffset),
        result7 = handleAction263(timezoneOffset2);
      timezoneOffset2 < timezoneOffset
        ? (handleAction41(result6, arg3, 17), handleAction41(result7, arg4, 17))
        : (handleAction41(result6, arg4, 17), handleAction41(result7, arg3, 17));
    },
    handleAction43 = () => Date.now(),
    number2 = 1,
    handleAction44 = (arg1) => arg1 >= 0 && arg1 <= 3;
  function handleAction45(arg1, arg2, arg3) {
    if (((arg2 = handleAction18(arg2)), (arg3 >>>= 0), !handleAction44(arg1))) return 28;
    var value57;
    if (arg1 === 0) value57 = handleAction43();
    else if (number2) value57 = handleAction38();
    else return 52;
    var result5 = Math.round(value57 * 1e3 * 1e3);
    value21[(arg3 >>> 3) >>> 0] = BigInt(result5);
    return 0;
  }
  var value31,
    handleAction46 = (arg1) =>
      !!(arg1.dibvbi = arg1.getExtension(`WEBGL_draw_instanced_base_vertex_base_instance`)),
    handleAction47 = (arg1) =>
      !!(arg1.mdibvbi = arg1.getExtension(`WEBGL_multi_draw_instanced_base_vertex_base_instance`)),
    handleAction48 = (arg1) =>
      !!(arg1.extPolygonOffsetClamp = arg1.getExtension(`EXT_polygon_offset_clamp`)),
    handleAction49 = (arg1) => !!(arg1.extClipControl = arg1.getExtension(`EXT_clip_control`)),
    handleAction50 = (arg1) => !!(arg1.webglPolygonMode = arg1.getExtension(`WEBGL_polygon_mode`)),
    handleAction51 = (arg1) => !!(arg1.multiDrawWebgl = arg1.getExtension(`WEBGL_multi_draw`)),
    handleAction52 = (arg1) => {
      var result5 =
        `EXT_color_buffer_float.EXT_conservative_depth.EXT_disjoint_timer_query_webgl2.EXT_texture_norm16.NV_shader_noperspective_interpolation.WEBGL_clip_cull_distance.EXT_clip_control.EXT_color_buffer_half_float.EXT_depth_clamp.EXT_float_blend.EXT_polygon_offset_clamp.EXT_texture_compression_bptc.EXT_texture_compression_rgtc.EXT_texture_filter_anisotropic.KHR_parallel_shader_compile.OES_texture_float_linear.WEBGL_blend_func_extended.WEBGL_compressed_texture_astc.WEBGL_compressed_texture_etc.WEBGL_compressed_texture_etc1.WEBGL_compressed_texture_s3tc.WEBGL_compressed_texture_s3tc_srgb.WEBGL_debug_renderer_info.WEBGL_debug_shaders.WEBGL_lose_context.WEBGL_multi_draw.WEBGL_polygon_mode`.split(
          `.`,
        );
      return (arg1.getSupportedExtensions() || []).filter((item) => result5.includes(item));
    },
    options2 = {
      counter: 1,
      buffers: [],
      programs: [],
      framebuffers: [],
      renderbuffers: [],
      textures: [],
      shaders: [],
      vaos: [],
      contexts: [],
      offscreenCanvases: {},
      queries: [],
      samplers: [],
      transformFeedbacks: [],
      syncs: [],
      stringCache: {},
      stringiCache: {},
      unpackAlignment: 4,
      unpackRowLength: 0,
      recordError: (arg1) => {
        options2.lastError ||= arg1;
      },
      getNewId: (arg1) => {
        for (var value57 = options2.counter++, value58 = arg1.length; value58 < value57; value58++)
          arg1[value58] = null;
        return value57;
      },
      genObject: (arg1, arg2, arg3, arg4) => {
        for (var number4 = 0; number4 < arg1; number4++) {
          var result5 = value31[arg3](),
            value57 = result5 && options2.getNewId(arg4);
          result5 ? ((result5.name = value57), (arg4[value57] = result5)) : options2.recordError(1282);
          value20[((arg2 + number4 * 4) >>> 2) >>> 0] = value57;
        }
      },
      getSource: (arg1, arg2, arg3, arg4) => {
        for (var text3 = ``, number4 = 0; number4 < arg2; ++number4) {
          var value57 = arg4 ? value26[((arg4 + number4 * 4) >>> 2) >>> 0] : void 0;
          text3 += handleAction17(value26[((arg3 + number4 * 4) >>> 2) >>> 0], value57);
        }
        return text3;
      },
      createContext: (arg1, arg2) => {
        arg1.getContextSafariWebGL2Fixed ||
          ((arg1.getContextSafariWebGL2Fixed = arg1.getContext),
          (arg1.getContext = function (arg12, arg22) {
            var contextSafariWebGL2Fixed = arg1.getContextSafariWebGL2Fixed(arg12, arg22);
            return (arg12 == `webgl`) == contextSafariWebGL2Fixed instanceof WebGLRenderingContext
              ? contextSafariWebGL2Fixed
              : null;
          }));
        var context = arg1.getContext(`webgl2`, arg2);
        return context ? options2.registerContext(context, arg2) : 0;
      },
      registerContext: (arg1, arg2) => {
        var newId = options2.getNewId(options2.contexts),
          options6 = {
            handle: newId,
            attributes: arg2,
            version: arg2.majorVersion,
            GLctx: arg1,
          };
        arg1.canvas && (arg1.canvas.GLctxObject = options6);
        options2.contexts[newId] = options6;
        (typeof arg2.enableExtensionsByDefault > `u` || arg2.enableExtensionsByDefault) &&
          options2.initExtensions(options6);
        return newId;
      },
      makeContextCurrent: (arg1) => (
        (options2.currentContext = options2.contexts[arg1]),
        (value3.ctx = value31 = options2.currentContext?.GLctx),
        !(arg1 && !value31)
      ),
      getContext: (arg1) => options2.contexts[arg1],
      deleteContext: (arg1) => {
        options2.currentContext === options2.contexts[arg1] && (options2.currentContext = null);
        typeof JSEvents == `object` &&
          JSEvents.removeAllHandlersOnTarget(options2.contexts[arg1].GLctx.canvas);
        options2.contexts[arg1]?.GLctx.canvas &&
          (options2.contexts[arg1].GLctx.canvas.GLctxObject = void 0);
        options2.contexts[arg1] = null;
      },
      initExtensions: (arg1) => {
        if (((arg1 ||= options2.currentContext), !arg1.initExtensionsDone)) {
          arg1.initExtensionsDone = true;
          var GLctx = arg1.GLctx;
          handleAction51(GLctx);
          handleAction48(GLctx);
          handleAction49(GLctx);
          handleAction50(GLctx);
          handleAction46(GLctx);
          handleAction47(GLctx);
          arg1.version >= 2 &&
            (GLctx.disjointTimerQueryExt = GLctx.getExtension(`EXT_disjoint_timer_query_webgl2`));
          (arg1.version < 2 || !GLctx.disjointTimerQueryExt) &&
            (GLctx.disjointTimerQueryExt = GLctx.getExtension(`EXT_disjoint_timer_query`));
          for (var value57 of handleAction52(GLctx))
            !value57.includes(`lose_context`) &&
              !value57.includes(`debug`) &&
              GLctx.getExtension(value57);
        }
      },
    },
    handleAction53 = (arg1) => value31.activeTexture(arg1),
    handleAction54 = (arg1, arg2) => {
      value31.attachShader(options2.programs[arg1], options2.shaders[arg2]);
    },
    handleAction55 = (arg1, arg2) => {
      value31.beginQuery(arg1, options2.queries[arg2]);
    },
    handleAction56 = (arg1, arg2) => {
      value31.disjointTimerQueryExt.beginQueryEXT(arg1, options2.queries[arg2]);
    };
  function handleAction57(arg1, arg2, arg3) {
    arg3 >>>= 0;
    value31.bindAttribLocation(options2.programs[arg1], arg2, handleAction17(arg3));
  }
  var handleAction58 = (arg1, arg2) => {
      arg1 == 35051
        ? (value31.currentPixelPackBufferBinding = arg2)
        : arg1 == 35052 && (value31.currentPixelUnpackBufferBinding = arg2);
      value31.bindBuffer(arg1, options2.buffers[arg2]);
    },
    handleAction59 = (arg1, arg2) => {
      value31.bindFramebuffer(arg1, options2.framebuffers[arg2]);
    },
    handleAction60 = (arg1, arg2) => {
      value31.bindRenderbuffer(arg1, options2.renderbuffers[arg2]);
    },
    handleAction61 = (arg1, arg2) => {
      value31.bindSampler(arg1, options2.samplers[arg2]);
    },
    handleAction62 = (arg1, arg2) => {
      value31.bindTexture(arg1, options2.textures[arg2]);
    },
    handleAction63 = (arg1) => {
      value31.bindVertexArray(options2.vaos[arg1]);
    },
    value32 = handleAction63,
    handleAction64 = (arg1, arg2, arg3, arg4) => value31.blendColor(arg1, arg2, arg3, arg4),
    handleAction65 = (arg1) => value31.blendEquation(arg1),
    handleAction66 = (arg1, arg2) => value31.blendFunc(arg1, arg2),
    handleAction67 = (arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10) =>
      value31.blitFramebuffer(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
  function handleAction68(arg1, arg2, arg3, arg4) {
    arg2 >>>= 0;
    arg3 >>>= 0;
    value31.bufferData(arg1, arg3 ? value28.subarray(arg3 >>> 0, (arg3 + arg2) >>> 0) : arg2, arg4);
  }
  function handleAction69(arg1, arg2, arg3, arg4) {
    arg2 >>>= 0;
    arg3 >>>= 0;
    arg4 >>>= 0;
    value31.bufferSubData(arg1, arg2, value28.subarray(arg4 >>> 0, (arg4 + arg3) >>> 0));
  }
  var handleAction70 = (arg1) => value31.checkFramebufferStatus(arg1),
    handleAction71 = (arg1) => value31.clear(arg1),
    handleAction72 = (arg1, arg2, arg3, arg4) => value31.clearColor(arg1, arg2, arg3, arg4),
    handleAction73 = (arg1) => value31.clearStencil(arg1);
  function handleAction74(arg1, arg2, arg3) {
    arg1 >>>= 0;
    arg3 = Number(arg3);
    return value31.clientWaitSync(options2.syncs[arg1], arg2, arg3);
  }
  var handleAction75 = (arg1, arg2, arg3, arg4) => {
      value31.colorMask(!!arg1, !!arg2, !!arg3, !!arg4);
    },
    handleAction76 = (arg1) => {
      value31.compileShader(options2.shaders[arg1]);
    };
  function handleAction77(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    arg8 >>>= 0;
    value31.currentPixelUnpackBufferBinding || !arg7
      ? value31.compressedTexImage2D(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
      : value31.compressedTexImage2D(
          arg1,
          arg2,
          arg3,
          arg4,
          arg5,
          arg6,
          value28.subarray(arg8 >>> 0, (arg8 + arg7) >>> 0),
        );
  }
  function handleAction78(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    arg9 >>>= 0;
    value31.currentPixelUnpackBufferBinding || !arg8
      ? value31.compressedTexSubImage2D(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
      : value31.compressedTexSubImage2D(
          arg1,
          arg2,
          arg3,
          arg4,
          arg5,
          arg6,
          arg7,
          value28.subarray(arg9 >>> 0, (arg9 + arg8) >>> 0),
        );
  }
  function handleAction79(arg1, arg2, arg3, arg4, arg5) {
    arg3 >>>= 0;
    arg4 >>>= 0;
    arg5 >>>= 0;
    return value31.copyBufferSubData(arg1, arg2, arg3, arg4, arg5);
  }
  var handleAction80 = (arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) =>
      value31.copyTexSubImage2D(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8),
    handleAction81 = () => {
      var newId = options2.getNewId(options2.programs),
        result5 = value31.createProgram();
      result5.name = newId;
      result5.maxUniformLength = result5.maxAttributeLength = result5.maxUniformBlockNameLength = 0;
      result5.uniformIdCounter = 1;
      options2.programs[newId] = result5;
      return newId;
    },
    handleAction82 = (arg1) => {
      var newId = options2.getNewId(options2.shaders);
      options2.shaders[newId] = value31.createShader(arg1);
      return newId;
    },
    handleAction83 = (arg1) => value31.cullFace(arg1);
  function handleAction84(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; number4++) {
      var value57 = value20[((arg2 + number4 * 4) >>> 2) >>> 0],
        value58 = options2.buffers[value57];
      value58 &&
        (value31.deleteBuffer(value58),
        (value58.name = 0),
        (options2.buffers[value57] = null),
        value57 == value31.currentPixelPackBufferBinding && (value31.currentPixelPackBufferBinding = 0),
        value57 == value31.currentPixelUnpackBufferBinding &&
          (value31.currentPixelUnpackBufferBinding = 0));
    }
  }
  function handleAction85(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; ++number4) {
      var value57 = value20[((arg2 + number4 * 4) >>> 2) >>> 0],
        value58 = options2.framebuffers[value57];
      value58 &&
        (value31.deleteFramebuffer(value58),
        (value58.name = 0),
        (options2.framebuffers[value57] = null));
    }
  }
  var handleAction86 = (arg1) => {
    if (arg1) {
      var value57 = options2.programs[arg1];
      if (!value57) {
        options2.recordError(1281);
        return;
      }
      value31.deleteProgram(value57);
      value57.name = 0;
      options2.programs[arg1] = null;
    }
  };
  function handleAction87(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; number4++) {
      var value57 = value20[((arg2 + number4 * 4) >>> 2) >>> 0],
        value58 = options2.queries[value57];
      value58 && (value31.deleteQuery(value58), (options2.queries[value57] = null));
    }
  }
  function handleAction88(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; number4++) {
      var value57 = value20[((arg2 + number4 * 4) >>> 2) >>> 0],
        value58 = options2.queries[value57];
      value58 &&
        (value31.disjointTimerQueryExt.deleteQueryEXT(value58), (options2.queries[value57] = null));
    }
  }
  function handleAction89(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; number4++) {
      var value57 = value20[((arg2 + number4 * 4) >>> 2) >>> 0],
        value58 = options2.renderbuffers[value57];
      value58 &&
        (value31.deleteRenderbuffer(value58),
        (value58.name = 0),
        (options2.renderbuffers[value57] = null));
    }
  }
  function handleAction90(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; number4++) {
      var value57 = value20[((arg2 + number4 * 4) >>> 2) >>> 0],
        value58 = options2.samplers[value57];
      value58 &&
        (value31.deleteSampler(value58), (value58.name = 0), (options2.samplers[value57] = null));
    }
  }
  var handleAction91 = (arg1) => {
    if (arg1) {
      var value57 = options2.shaders[arg1];
      if (!value57) {
        options2.recordError(1281);
        return;
      }
      value31.deleteShader(value57);
      options2.shaders[arg1] = null;
    }
  };
  function handleAction92(arg1) {
    if (((arg1 >>>= 0), arg1)) {
      var value57 = options2.syncs[arg1];
      if (!value57) {
        options2.recordError(1281);
        return;
      }
      value31.deleteSync(value57);
      value57.name = 0;
      options2.syncs[arg1] = null;
    }
  }
  function handleAction93(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; number4++) {
      var value57 = value20[((arg2 + number4 * 4) >>> 2) >>> 0],
        value58 = options2.textures[value57];
      value58 &&
        (value31.deleteTexture(value58), (value58.name = 0), (options2.textures[value57] = null));
    }
  }
  function handleAction94(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; number4++) {
      var value57 = value20[((arg2 + number4 * 4) >>> 2) >>> 0];
      value31.deleteVertexArray(options2.vaos[value57]);
      options2.vaos[value57] = null;
    }
  }
  var value33 = handleAction94,
    handleAction95 = (arg1) => {
      value31.depthMask(!!arg1);
    },
    handleAction96 = (arg1) => value31.disable(arg1),
    handleAction97 = (arg1) => {
      value31.disableVertexAttribArray(arg1);
    },
    handleAction98 = (arg1, arg2, arg3) => {
      value31.drawArrays(arg1, arg2, arg3);
    },
    handleAction99 = (arg1, arg2, arg3, arg4) => {
      value31.drawArraysInstanced(arg1, arg2, arg3, arg4);
    },
    handleAction100 = (arg1, arg2, arg3, arg4, arg5) => {
      value31.dibvbi.drawArraysInstancedBaseInstanceWEBGL(arg1, arg2, arg3, arg4, arg5);
    },
    items = [];
  function handleAction101(arg1, arg2) {
    arg2 >>>= 0;
    for (var value57 = items[arg1], number4 = 0; number4 < arg1; number4++)
      value57[number4] = value20[((arg2 + number4 * 4) >>> 2) >>> 0];
    value31.drawBuffers(value57);
  }
  function handleAction102(arg1, arg2, arg3, arg4) {
    arg4 >>>= 0;
    value31.drawElements(arg1, arg2, arg3, arg4);
  }
  function handleAction103(arg1, arg2, arg3, arg4, arg5) {
    arg4 >>>= 0;
    value31.drawElementsInstanced(arg1, arg2, arg3, arg4, arg5);
  }
  var handleAction104 = (arg1, arg2, arg3, arg4, arg5, arg6, arg7) => {
      value31.dibvbi.drawElementsInstancedBaseVertexBaseInstanceWEBGL(
        arg1,
        arg2,
        arg3,
        arg4,
        arg5,
        arg6,
        arg7,
      );
    },
    value34 = handleAction102;
  function handleAction105(arg1, arg2, arg3, arg4, arg5, arg6) {
    arg6 >>>= 0;
    value34(arg1, arg4, arg5, arg6);
  }
  var handleAction106 = (arg1) => value31.enable(arg1),
    handleAction107 = (arg1) => {
      value31.enableVertexAttribArray(arg1);
    },
    handleAction108 = (arg1) => value31.endQuery(arg1),
    handleAction109 = (arg1) => {
      value31.disjointTimerQueryExt.endQueryEXT(arg1);
    };
  function handleAction110(arg1, arg2) {
    var result5 = value31.fenceSync(arg1, arg2);
    if (result5) {
      var newId = options2.getNewId(options2.syncs);
      result5.name = newId;
      options2.syncs[newId] = result5;
      return newId;
    }
    return 0;
  }
  var handleAction111 = () => value31.finish(),
    handleAction112 = () => value31.flush(),
    handleAction113 = (arg1, arg2, arg3, arg4) => {
      value31.framebufferRenderbuffer(arg1, arg2, arg3, options2.renderbuffers[arg4]);
    },
    handleAction114 = (arg1, arg2, arg3, arg4, arg5) => {
      value31.framebufferTexture2D(arg1, arg2, arg3, options2.textures[arg4], arg5);
    },
    handleAction115 = (arg1) => value31.frontFace(arg1);
  function handleAction116(arg1, arg2) {
    arg2 >>>= 0;
    options2.genObject(arg1, arg2, `createBuffer`, options2.buffers);
  }
  function handleAction117(arg1, arg2) {
    arg2 >>>= 0;
    options2.genObject(arg1, arg2, `createFramebuffer`, options2.framebuffers);
  }
  function handleAction118(arg1, arg2) {
    arg2 >>>= 0;
    options2.genObject(arg1, arg2, `createQuery`, options2.queries);
  }
  function handleAction119(arg1, arg2) {
    arg2 >>>= 0;
    for (var number4 = 0; number4 < arg1; number4++) {
      var result5 = value31.disjointTimerQueryExt.createQueryEXT();
      if (!result5) {
        for (options2.recordError(1282); number4 < arg1; )
          value20[((arg2 + number4++ * 4) >>> 2) >>> 0] = 0;
        return;
      }
      var newId = options2.getNewId(options2.queries);
      result5.name = newId;
      options2.queries[newId] = result5;
      value20[((arg2 + number4 * 4) >>> 2) >>> 0] = newId;
    }
  }
  function handleAction120(arg1, arg2) {
    arg2 >>>= 0;
    options2.genObject(arg1, arg2, `createRenderbuffer`, options2.renderbuffers);
  }
  function handleAction121(arg1, arg2) {
    arg2 >>>= 0;
    options2.genObject(arg1, arg2, `createSampler`, options2.samplers);
  }
  function handleAction122(arg1, arg2) {
    arg2 >>>= 0;
    options2.genObject(arg1, arg2, `createTexture`, options2.textures);
  }
  function handleAction123(arg1, arg2) {
    arg2 >>>= 0;
    options2.genObject(arg1, arg2, `createVertexArray`, options2.vaos);
  }
  var value35 = handleAction123,
    handleAction124 = (arg1) => value31.generateMipmap(arg1);
  function handleAction125(arg1, arg2, arg3) {
    arg3 >>>= 0;
    arg3
      ? (value20[(arg3 >>> 2) >>> 0] = value31.getBufferParameter(arg1, arg2))
      : options2.recordError(1281);
  }
  var handleAction126 = () => {
      var value57 = value31.getError() || options2.lastError;
      options2.lastError = 0;
      return value57;
    },
    handleAction127 = (arg1, arg2) => {
      value26[(arg1 >>> 2) >>> 0] = arg2;
      var value57 = value26[(arg1 >>> 2) >>> 0];
      value26[((arg1 + 4) >>> 2) >>> 0] = (arg2 - value57) / 4294967296;
    },
    handleAction128 = () => {
      var result5 = handleAction52(value31);
      result5 = result5.concat(result5.map((item) => `GL_` + item));
      return result5;
    },
    handleAction129 = (arg1, arg2, arg3) => {
      if (!arg2) options2.recordError(1281);
      else {
        var value57 = void 0;
        switch (arg1) {
          case 36346:
            value57 = 1;
            break;
          case 36344:
            arg3 != 0 && arg3 != 1 && options2.recordError(1280);
            return;
          case 34814:
          case 36345:
            value57 = 0;
            break;
          case 34466:
            var parameter = value31.getParameter(34467);
            value57 = parameter ? parameter.length : 0;
            break;
          case 33309:
            if (options2.currentContext.version < 2) {
              options2.recordError(1282);
              return;
            }
            value57 = handleAction128().length;
            break;
          case 33307:
          case 33308:
            if (options2.currentContext.version < 2) {
              options2.recordError(1280);
              return;
            }
            value57 = arg1 == 33307 ? 3 : 0;
        }
        if (value57 === void 0) {
          var parameter2 = value31.getParameter(arg1);
          switch (typeof parameter2) {
            case `number`:
              value57 = parameter2;
              break;
            case `boolean`:
              value57 = +!!parameter2;
              break;
            case `string`:
              options2.recordError(1280);
              return;
            case `object`:
              if (parameter2 === null)
                switch (arg1) {
                  case 34964:
                  case 35725:
                  case 34965:
                  case 36006:
                  case 36007:
                  case 32873:
                  case 34229:
                  case 36662:
                  case 36663:
                  case 35053:
                  case 35055:
                  case 36010:
                  case 35097:
                  case 35869:
                  case 32874:
                  case 36389:
                  case 35983:
                  case 35368:
                  case 34068:
                    value57 = 0;
                    break;
                  default:
                    options2.recordError(1280);
                    return;
                }
              else if (
                parameter2 instanceof Float32Array ||
                parameter2 instanceof Uint32Array ||
                parameter2 instanceof Int32Array ||
                parameter2 instanceof Array
              ) {
                for (var number4 = 0; number4 < parameter2.length; ++number4)
                  switch (arg3) {
                    case 0:
                      value20[((arg2 + number4 * 4) >>> 2) >>> 0] = parameter2[number4];
                      break;
                    case 2:
                      value23[((arg2 + number4 * 4) >>> 2) >>> 0] = parameter2[number4];
                      break;
                    case 4:
                      value22[(arg2 + number4) >>> 0] = +!!parameter2[number4];
                  }
                return;
              } else
                try {
                  value57 = parameter2.name | 0;
                } catch (error) {
                  options2.recordError(1280);
                  result4(
                    `GL_INVALID_ENUM in glGet${arg3}v: Unknown object returned from WebGL getParameter(${arg1})! (error: ${error})`,
                  );
                  return;
                }
              break;
            default:
              (options2.recordError(1280),
                result4(
                  `GL_INVALID_ENUM in glGet${arg3}v: Native code calling glGet${arg3}v(${arg1}) and it returns ${parameter2} of type ${typeof parameter2}!`,
                ));
              return;
          }
        }
        switch (arg3) {
          case 1:
            handleAction127(arg2, value57);
            break;
          case 0:
            value20[(arg2 >>> 2) >>> 0] = value57;
            break;
          case 2:
            value23[(arg2 >>> 2) >>> 0] = value57;
            break;
          case 4:
            value22[arg2 >>> 0] = +!!value57;
        }
      }
    };
  function handleAction130(arg1, arg2) {
    arg2 >>>= 0;
    return handleAction129(arg1, arg2, 2);
  }
  function handleAction131(arg1, arg2, arg3, arg4) {
    arg4 >>>= 0;
    var framebufferAttachmentParameter = value31.getFramebufferAttachmentParameter(arg1, arg2, arg3);
    (framebufferAttachmentParameter instanceof WebGLRenderbuffer ||
      framebufferAttachmentParameter instanceof WebGLTexture) &&
      (framebufferAttachmentParameter = framebufferAttachmentParameter.name | 0);
    value20[(arg4 >>> 2) >>> 0] = framebufferAttachmentParameter;
  }
  function handleAction132(arg1, arg2) {
    arg2 >>>= 0;
    return handleAction129(arg1, arg2, 0);
  }
  function handleAction133(arg1, arg2, arg3, arg4) {
    arg3 >>>= 0;
    arg4 >>>= 0;
    var programInfoLog = value31.getProgramInfoLog(options2.programs[arg1]);
    programInfoLog === null && (programInfoLog = `(unknown error)`);
    var value57 = arg2 > 0 && arg4 ? handleAction41(programInfoLog, arg4, arg2) : 0;
    arg3 && (value20[(arg3 >>> 2) >>> 0] = value57);
  }
  function handleAction134(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), !arg3)) options2.recordError(1281);
    else if (arg1 >= options2.counter) options2.recordError(1281);
    else if (((arg1 = options2.programs[arg1]), arg2 == 35716)) {
      var programInfoLog = value31.getProgramInfoLog(arg1);
      programInfoLog === null && (programInfoLog = `(unknown error)`);
      value20[(arg3 >>> 2) >>> 0] = programInfoLog.length + 1;
    } else if (arg2 == 35719) {
      if (!arg1.maxUniformLength)
        for (
          var programParameter = value31.getProgramParameter(arg1, 35718), number4 = 0;
          number4 < programParameter;
          ++number4
        )
          arg1.maxUniformLength = Math.max(
            arg1.maxUniformLength,
            value31.getActiveUniform(arg1, number4).name.length + 1,
          );
      value20[(arg3 >>> 2) >>> 0] = arg1.maxUniformLength;
    } else if (arg2 == 35722) {
      if (!arg1.maxAttributeLength)
        for (
          var programParameter2 = value31.getProgramParameter(arg1, 35721), number4 = 0;
          number4 < programParameter2;
          ++number4
        )
          arg1.maxAttributeLength = Math.max(
            arg1.maxAttributeLength,
            value31.getActiveAttrib(arg1, number4).name.length + 1,
          );
      value20[(arg3 >>> 2) >>> 0] = arg1.maxAttributeLength;
    } else if (arg2 == 35381) {
      if (!arg1.maxUniformBlockNameLength)
        for (
          var programParameter3 = value31.getProgramParameter(arg1, 35382), number4 = 0;
          number4 < programParameter3;
          ++number4
        )
          arg1.maxUniformBlockNameLength = Math.max(
            arg1.maxUniformBlockNameLength,
            value31.getActiveUniformBlockName(arg1, number4).length + 1,
          );
      value20[(arg3 >>> 2) >>> 0] = arg1.maxUniformBlockNameLength;
    } else value20[(arg3 >>> 2) >>> 0] = value31.getProgramParameter(arg1, arg2);
  }
  function handleAction135(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), !arg3)) options2.recordError(1281);
    else {
      var value57 = options2.queries[arg1],
        value58 =
          options2.currentContext.version < 2
            ? value31.disjointTimerQueryExt.getQueryObjectEXT(value57, arg2)
            : value31.getQueryParameter(value57, arg2);
      handleAction127(arg3, typeof value58 == `boolean` ? +!!value58 : value58);
    }
  }
  var value36 = handleAction135;
  function handleAction136(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), !arg3)) options2.recordError(1281);
    else {
      var value57 = options2.queries[arg1],
        queryParameter = value31.getQueryParameter(value57, arg2),
        value58 = typeof queryParameter == `boolean` ? +!!queryParameter : queryParameter;
      value20[(arg3 >>> 2) >>> 0] = value58;
    }
  }
  function handleAction137(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), !arg3)) options2.recordError(1281);
    else {
      var value57 = options2.queries[arg1],
        queryObjectEXT = value31.disjointTimerQueryExt.getQueryObjectEXT(value57, arg2),
        value58 = typeof queryObjectEXT == `boolean` ? +!!queryObjectEXT : queryObjectEXT;
      value20[(arg3 >>> 2) >>> 0] = value58;
    }
  }
  var value37 = handleAction137;
  function handleAction138(arg1, arg2, arg3) {
    arg3 >>>= 0;
    arg3 ? (value20[(arg3 >>> 2) >>> 0] = value31.getQuery(arg1, arg2)) : options2.recordError(1281);
  }
  function handleAction139(arg1, arg2, arg3) {
    arg3 >>>= 0;
    arg3
      ? (value20[(arg3 >>> 2) >>> 0] = value31.disjointTimerQueryExt.getQueryEXT(arg1, arg2))
      : options2.recordError(1281);
  }
  function handleAction140(arg1, arg2, arg3) {
    arg3 >>>= 0;
    arg3
      ? (value20[(arg3 >>> 2) >>> 0] = value31.getRenderbufferParameter(arg1, arg2))
      : options2.recordError(1281);
  }
  function handleAction141(arg1, arg2, arg3, arg4) {
    arg3 >>>= 0;
    arg4 >>>= 0;
    var shaderInfoLog = value31.getShaderInfoLog(options2.shaders[arg1]);
    shaderInfoLog === null && (shaderInfoLog = `(unknown error)`);
    var value57 = arg2 > 0 && arg4 ? handleAction41(shaderInfoLog, arg4, arg2) : 0;
    arg3 && (value20[(arg3 >>> 2) >>> 0] = value57);
  }
  function handleAction142(arg1, arg2, arg3, arg4) {
    arg3 >>>= 0;
    arg4 >>>= 0;
    var shaderPrecisionFormat = value31.getShaderPrecisionFormat(arg1, arg2);
    value20[(arg3 >>> 2) >>> 0] = shaderPrecisionFormat.rangeMin;
    value20[((arg3 + 4) >>> 2) >>> 0] = shaderPrecisionFormat.rangeMax;
    value20[(arg4 >>> 2) >>> 0] = shaderPrecisionFormat.precision;
  }
  function handleAction143(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), !arg3)) options2.recordError(1281);
    else if (arg2 == 35716) {
      var shaderInfoLog = value31.getShaderInfoLog(options2.shaders[arg1]);
      shaderInfoLog === null && (shaderInfoLog = `(unknown error)`);
      var value57 = shaderInfoLog ? shaderInfoLog.length + 1 : 0;
      value20[(arg3 >>> 2) >>> 0] = value57;
    } else if (arg2 == 35720) {
      var shaderSource = value31.getShaderSource(options2.shaders[arg1]),
        value58 = shaderSource ? shaderSource.length + 1 : 0;
      value20[(arg3 >>> 2) >>> 0] = value58;
    } else value20[(arg3 >>> 2) >>> 0] = value31.getShaderParameter(options2.shaders[arg1], arg2);
  }
  var handleAction144 = (arg1) => {
      for (var number4 = 0, number5 = 0; number5 < arg1.length; ++number5) {
        var result5 = arg1.charCodeAt(number5);
        result5 <= 127
          ? number4++
          : result5 <= 2047
            ? (number4 += 2)
            : result5 >= 55296 && result5 <= 57343
              ? ((number4 += 4), ++number5)
              : (number4 += 3);
      }
      return number4;
    },
    handleAction145 = (arg1) => {
      var value57 = handleAction144(arg1) + 1,
        result5 = value48(value57);
      result5 && handleAction41(arg1, result5, value57);
      return result5;
    };
  function handleAction146(arg1) {
    var value57 = options2.stringCache[arg1];
    if (!value57) {
      switch (arg1) {
        case 7939:
          value57 = handleAction145(handleAction128().join(` `));
          break;
        case 7936:
        case 7937:
        case 37445:
        case 37446:
          var parameter = value31.getParameter(arg1);
          (parameter || options2.recordError(1280),
            (value57 = parameter ? handleAction145(parameter) : 0));
          break;
        case 7938:
          var parameter2 = value31.getParameter(7938),
            text3 = `OpenGL ES 2.0 (${parameter2})`;
          ((text3 = `OpenGL ES 3.0 (${parameter2})`), (value57 = handleAction145(text3)));
          break;
        case 35724:
          var parameter3 = value31.getParameter(35724),
            result5 = parameter3.match(/^WebGL GLSL ES ([0-9]\.[0-9][0-9]?)(?:$| .*)/);
          (result5 !== null &&
            (result5[1].length == 3 && (result5[1] += `0`),
            (parameter3 = `OpenGL ES GLSL ES ${result5[1]} (${parameter3})`)),
            (value57 = handleAction145(parameter3)));
          break;
        default:
          options2.recordError(1280);
      }
      options2.stringCache[arg1] = value57;
    }
    return value57;
  }
  function handleAction147(arg1, arg2) {
    if (options2.currentContext.version < 2) return (options2.recordError(1282), 0);
    var value57 = options2.stringiCache[arg1];
    if (value57)
      return arg2 < 0 || arg2 >= value57.length ? (options2.recordError(1281), 0) : value57[arg2];
    if (arg1 === 7939) {
      var result5 = handleAction128().map(handleAction145);
      value57 = options2.stringiCache[arg1] = result5;
      return arg2 < 0 || arg2 >= value57.length ? (options2.recordError(1281), 0) : value57[arg2];
    }
    options2.recordError(1280);
    return 0;
  }
  var handleAction148 = (arg1) => parseInt(arg1),
    handleAction149 = (arg1) => arg1.slice(-1) == `]` && arg1.lastIndexOf(`[`),
    handleAction150 = (arg1) => {
      var uniformLocsById = arg1.uniformLocsById,
        uniformSizeAndIdsByName = arg1.uniformSizeAndIdsByName,
        value57,
        value58;
      if (!uniformLocsById) {
        arg1.uniformLocsById = uniformLocsById = {};
        arg1.uniformArrayNamesById = {};
        var programParameter = value31.getProgramParameter(arg1, 35718);
        for (value57 = 0; value57 < programParameter; ++value57) {
          var activeUniform = value31.getActiveUniform(arg1, value57),
            name = activeUniform.name,
            size = activeUniform.size,
            result5 = handleAction149(name),
            value59 = result5 > 0 ? name.slice(0, result5) : name,
            uniformIdCounter = arg1.uniformIdCounter;
          for (
            arg1.uniformIdCounter += size,
              uniformSizeAndIdsByName[value59] = [size, uniformIdCounter],
              value58 = 0;
            value58 < size;
            ++value58
          )
            ((uniformLocsById[uniformIdCounter] = value58),
              (arg1.uniformArrayNamesById[uniformIdCounter++] = value59));
        }
      }
    };
  function handleAction151(arg1, arg2) {
    if (((arg2 >>>= 0), (arg2 = handleAction17(arg2)), (arg1 = options2.programs[arg1]))) {
      handleAction150(arg1);
      var uniformLocsById = arg1.uniformLocsById,
        number4 = 0,
        value57 = arg2,
        result5 = handleAction149(arg2);
      result5 > 0 &&
        ((number4 = handleAction148(arg2.slice(result5 + 1)) >>> 0), (value57 = arg2.slice(0, result5)));
      var value58 = arg1.uniformSizeAndIdsByName[value57];
      if (
        value58 &&
        number4 < value58[0] &&
        ((number4 += value58[1]),
        (uniformLocsById[number4] = uniformLocsById[number4] || value31.getUniformLocation(arg1, arg2)))
      )
        return number4;
    } else options2.recordError(1281);
    return -1;
  }
  function handleAction152(arg1, arg2, arg3) {
    arg3 >>>= 0;
    for (var value57 = items[arg2], number4 = 0; number4 < arg2; number4++)
      value57[number4] = value20[((arg3 + number4 * 4) >>> 2) >>> 0];
    value31.invalidateFramebuffer(arg1, value57);
  }
  function handleAction153(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    arg3 >>>= 0;
    for (var value57 = items[arg2], number4 = 0; number4 < arg2; number4++)
      value57[number4] = value20[((arg3 + number4 * 4) >>> 2) >>> 0];
    value31.invalidateSubFramebuffer(arg1, value57, arg4, arg5, arg6, arg7);
  }
  function handleAction154(arg1) {
    arg1 >>>= 0;
    return value31.isSync(options2.syncs[arg1]);
  }
  var handleAction155 = (arg1) => {
      var value57 = options2.textures[arg1];
      return value57 ? value31.isTexture(value57) : 0;
    },
    handleAction156 = (arg1) => value31.lineWidth(arg1),
    handleAction157 = (arg1) => {
      arg1 = options2.programs[arg1];
      value31.linkProgram(arg1);
      arg1.uniformLocsById = 0;
      arg1.uniformSizeAndIdsByName = {};
    },
    handleAction158 = (arg1, arg2, arg3, arg4, arg5, arg6) => {
      value31.mdibvbi.multiDrawArraysInstancedBaseInstanceWEBGL(
        arg1,
        value20,
        arg2 >>> 2,
        value20,
        arg3 >>> 2,
        value20,
        arg4 >>> 2,
        value26,
        arg5 >>> 2,
        arg6,
      );
    },
    handleAction159 = (arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) => {
      value31.mdibvbi.multiDrawElementsInstancedBaseVertexBaseInstanceWEBGL(
        arg1,
        value20,
        arg2 >>> 2,
        arg3,
        value20,
        arg4 >>> 2,
        value20,
        arg5 >>> 2,
        value20,
        arg6 >>> 2,
        value26,
        arg7 >>> 2,
        arg8,
      );
    },
    handleAction160 = (arg1, arg2) => {
      arg1 == 3317
        ? (options2.unpackAlignment = arg2)
        : arg1 == 3314 && (options2.unpackRowLength = arg2);
      value31.pixelStorei(arg1, arg2);
    },
    handleAction161 = (arg1, arg2) => {
      value31.disjointTimerQueryExt.queryCounterEXT(options2.queries[arg1], arg2);
    },
    handleAction162 = (arg1) => value31.readBuffer(arg1),
    handleAction163 = (arg1, arg2, arg3) => {
      function handleAction263(arg12, arg22) {
        return (arg12 + arg22 - 1) & -arg22;
      }
      return arg2 * handleAction263((options2.unpackRowLength || arg1) * arg3, options2.unpackAlignment);
    },
    handleAction164 = (arg1) =>
      ({
        5: 3,
        6: 4,
        8: 2,
        29502: 3,
        29504: 4,
        26917: 2,
        26918: 2,
        29846: 3,
        29847: 4,
      })[arg1 - 6402] || 1,
    handleAction165 = (arg1) => (
      (arg1 -= 5120),
      arg1 == 0
        ? value22
        : arg1 == 1
          ? value28
          : arg1 == 2
            ? value19
            : arg1 == 4
              ? value20
              : arg1 == 6
                ? value23
                : arg1 == 5 || arg1 == 28922 || arg1 == 28520 || arg1 == 30779 || arg1 == 30782
                  ? value26
                  : value25
    ),
    handleAction166 = (arg1, arg2) => arg1 >>> (31 - Math.clz32(arg2.BYTES_PER_ELEMENT)),
    handleAction167 = (arg1, arg2, arg3, arg4, arg5, arg6) => {
      var result5 = handleAction165(arg1),
        result6 = handleAction163(arg3, arg4, handleAction164(arg2) * result5.BYTES_PER_ELEMENT);
      return result5.subarray(
        handleAction166(arg5, result5) >>> 0,
        handleAction166(arg5 + result6, result5) >>> 0,
      );
    };
  function handleAction168(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    if (((arg7 >>>= 0), value31.currentPixelPackBufferBinding))
      value31.readPixels(arg1, arg2, arg3, arg4, arg5, arg6, arg7);
    else {
      var result5 = handleAction167(arg6, arg5, arg3, arg4, arg7, arg5);
      result5
        ? value31.readPixels(arg1, arg2, arg3, arg4, arg5, arg6, result5)
        : options2.recordError(1280);
    }
  }
  var handleAction169 = (arg1, arg2, arg3, arg4) => value31.renderbufferStorage(arg1, arg2, arg3, arg4),
    handleAction170 = (arg1, arg2, arg3, arg4, arg5) =>
      value31.renderbufferStorageMultisample(arg1, arg2, arg3, arg4, arg5),
    handleAction171 = (arg1, arg2, arg3) => {
      value31.samplerParameterf(options2.samplers[arg1], arg2, arg3);
    },
    handleAction172 = (arg1, arg2, arg3) => {
      value31.samplerParameteri(options2.samplers[arg1], arg2, arg3);
    };
  function handleAction173(arg1, arg2, arg3) {
    arg3 >>>= 0;
    var value57 = value20[(arg3 >>> 2) >>> 0];
    value31.samplerParameteri(options2.samplers[arg1], arg2, value57);
  }
  var handleAction174 = (arg1, arg2, arg3, arg4) => value31.scissor(arg1, arg2, arg3, arg4);
  function handleAction175(arg1, arg2, arg3, arg4) {
    arg3 >>>= 0;
    arg4 >>>= 0;
    var source = options2.getSource(arg1, arg2, arg3, arg4);
    value31.shaderSource(options2.shaders[arg1], source);
  }
  var handleAction176 = (arg1, arg2, arg3) => value31.stencilFunc(arg1, arg2, arg3),
    handleAction177 = (arg1, arg2, arg3, arg4) => value31.stencilFuncSeparate(arg1, arg2, arg3, arg4),
    handleAction178 = (arg1) => value31.stencilMask(arg1),
    handleAction179 = (arg1, arg2) => value31.stencilMaskSeparate(arg1, arg2),
    handleAction180 = (arg1, arg2, arg3) => value31.stencilOp(arg1, arg2, arg3),
    handleAction181 = (arg1, arg2, arg3, arg4) => value31.stencilOpSeparate(arg1, arg2, arg3, arg4);
  function handleAction182(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    if (((arg9 >>>= 0), value31.currentPixelUnpackBufferBinding))
      value31.texImage2D(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    else {
      var value57 = arg9 ? handleAction167(arg8, arg7, arg4, arg5, arg9, arg3) : null;
      value31.texImage2D(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, value57);
    }
  }
  var handleAction183 = (arg1, arg2, arg3) => value31.texParameterf(arg1, arg2, arg3);
  function handleAction184(arg1, arg2, arg3) {
    arg3 >>>= 0;
    var value57 = value23[(arg3 >>> 2) >>> 0];
    value31.texParameterf(arg1, arg2, value57);
  }
  var handleAction185 = (arg1, arg2, arg3) => value31.texParameteri(arg1, arg2, arg3);
  function handleAction186(arg1, arg2, arg3) {
    arg3 >>>= 0;
    var value57 = value20[(arg3 >>> 2) >>> 0];
    value31.texParameteri(arg1, arg2, value57);
  }
  var handleAction187 = (arg1, arg2, arg3, arg4, arg5) =>
    value31.texStorage2D(arg1, arg2, arg3, arg4, arg5);
  function handleAction188(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    if (((arg9 >>>= 0), value31.currentPixelUnpackBufferBinding))
      value31.texSubImage2D(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    else {
      var value57 = arg9 ? handleAction167(arg8, arg7, arg5, arg6, arg9, 0) : null;
      value31.texSubImage2D(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, value57);
    }
  }
  var handleAction189 = (arg1) => {
      var currentProgram = value31.currentProgram;
      if (currentProgram) {
        var value57 = currentProgram.uniformLocsById[arg1];
        typeof value57 == `number` &&
          (currentProgram.uniformLocsById[arg1] = value57 =
            value31.getUniformLocation(
              currentProgram,
              currentProgram.uniformArrayNamesById[arg1] + (value57 > 0 ? `[${value57}]` : ``),
            ));
        return value57;
      }
      options2.recordError(1282);
    },
    handleAction190 = (arg1, arg2) => {
      value31.uniform1f(handleAction189(arg1), arg2);
    },
    items2 = [];
  function handleAction191(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), arg2 <= 288))
      for (var value57 = items2[arg2], number4 = 0; number4 < arg2; ++number4)
        value57[number4] = value23[((arg3 + 4 * number4) >>> 2) >>> 0];
    else var value57 = value23.subarray((arg3 >>> 2) >>> 0, ((arg3 + arg2 * 4) >>> 2) >>> 0);
    value31.uniform1fv(handleAction189(arg1), value57);
  }
  var handleAction192 = (arg1, arg2) => {
      value31.uniform1i(handleAction189(arg1), arg2);
    },
    items3 = [];
  function handleAction193(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), arg2 <= 288))
      for (var value57 = items3[arg2], number4 = 0; number4 < arg2; ++number4)
        value57[number4] = value20[((arg3 + 4 * number4) >>> 2) >>> 0];
    else var value57 = value20.subarray((arg3 >>> 2) >>> 0, ((arg3 + arg2 * 4) >>> 2) >>> 0);
    value31.uniform1iv(handleAction189(arg1), value57);
  }
  var handleAction194 = (arg1, arg2, arg3) => {
    value31.uniform2f(handleAction189(arg1), arg2, arg3);
  };
  function handleAction195(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), arg2 <= 144)) {
      arg2 *= 2;
      for (var value57 = items2[arg2], number4 = 0; number4 < arg2; number4 += 2)
        ((value57[number4] = value23[((arg3 + 4 * number4) >>> 2) >>> 0]),
          (value57[number4 + 1] = value23[((arg3 + (4 * number4 + 4)) >>> 2) >>> 0]));
    } else var value57 = value23.subarray((arg3 >>> 2) >>> 0, ((arg3 + arg2 * 8) >>> 2) >>> 0);
    value31.uniform2fv(handleAction189(arg1), value57);
  }
  var handleAction196 = (arg1, arg2, arg3) => {
    value31.uniform2i(handleAction189(arg1), arg2, arg3);
  };
  function handleAction197(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), arg2 <= 144)) {
      arg2 *= 2;
      for (var value57 = items3[arg2], number4 = 0; number4 < arg2; number4 += 2)
        ((value57[number4] = value20[((arg3 + 4 * number4) >>> 2) >>> 0]),
          (value57[number4 + 1] = value20[((arg3 + (4 * number4 + 4)) >>> 2) >>> 0]));
    } else var value57 = value20.subarray((arg3 >>> 2) >>> 0, ((arg3 + arg2 * 8) >>> 2) >>> 0);
    value31.uniform2iv(handleAction189(arg1), value57);
  }
  var handleAction198 = (arg1, arg2, arg3, arg4) => {
    value31.uniform3f(handleAction189(arg1), arg2, arg3, arg4);
  };
  function handleAction199(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), arg2 <= 96)) {
      arg2 *= 3;
      for (var value57 = items2[arg2], number4 = 0; number4 < arg2; number4 += 3)
        ((value57[number4] = value23[((arg3 + 4 * number4) >>> 2) >>> 0]),
          (value57[number4 + 1] = value23[((arg3 + (4 * number4 + 4)) >>> 2) >>> 0]),
          (value57[number4 + 2] = value23[((arg3 + (4 * number4 + 8)) >>> 2) >>> 0]));
    } else var value57 = value23.subarray((arg3 >>> 2) >>> 0, ((arg3 + arg2 * 12) >>> 2) >>> 0);
    value31.uniform3fv(handleAction189(arg1), value57);
  }
  var handleAction200 = (arg1, arg2, arg3, arg4) => {
    value31.uniform3i(handleAction189(arg1), arg2, arg3, arg4);
  };
  function handleAction201(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), arg2 <= 96)) {
      arg2 *= 3;
      for (var value57 = items3[arg2], number4 = 0; number4 < arg2; number4 += 3)
        ((value57[number4] = value20[((arg3 + 4 * number4) >>> 2) >>> 0]),
          (value57[number4 + 1] = value20[((arg3 + (4 * number4 + 4)) >>> 2) >>> 0]),
          (value57[number4 + 2] = value20[((arg3 + (4 * number4 + 8)) >>> 2) >>> 0]));
    } else var value57 = value20.subarray((arg3 >>> 2) >>> 0, ((arg3 + arg2 * 12) >>> 2) >>> 0);
    value31.uniform3iv(handleAction189(arg1), value57);
  }
  var handleAction202 = (arg1, arg2, arg3, arg4, arg5) => {
    value31.uniform4f(handleAction189(arg1), arg2, arg3, arg4, arg5);
  };
  function handleAction203(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), arg2 <= 72)) {
      var value57 = items2[4 * arg2],
        value58 = value23;
      arg3 >>>= 2;
      arg2 *= 4;
      for (var number4 = 0; number4 < arg2; number4 += 4) {
        var value59 = arg3 + number4;
        value57[number4] = value58[value59 >>> 0];
        value57[number4 + 1] = value58[(value59 + 1) >>> 0];
        value57[number4 + 2] = value58[(value59 + 2) >>> 0];
        value57[number4 + 3] = value58[(value59 + 3) >>> 0];
      }
    } else var value57 = value23.subarray((arg3 >>> 2) >>> 0, ((arg3 + arg2 * 16) >>> 2) >>> 0);
    value31.uniform4fv(handleAction189(arg1), value57);
  }
  var handleAction204 = (arg1, arg2, arg3, arg4, arg5) => {
    value31.uniform4i(handleAction189(arg1), arg2, arg3, arg4, arg5);
  };
  function handleAction205(arg1, arg2, arg3) {
    if (((arg3 >>>= 0), arg2 <= 72)) {
      arg2 *= 4;
      for (var value57 = items3[arg2], number4 = 0; number4 < arg2; number4 += 4)
        ((value57[number4] = value20[((arg3 + 4 * number4) >>> 2) >>> 0]),
          (value57[number4 + 1] = value20[((arg3 + (4 * number4 + 4)) >>> 2) >>> 0]),
          (value57[number4 + 2] = value20[((arg3 + (4 * number4 + 8)) >>> 2) >>> 0]),
          (value57[number4 + 3] = value20[((arg3 + (4 * number4 + 12)) >>> 2) >>> 0]));
    } else var value57 = value20.subarray((arg3 >>> 2) >>> 0, ((arg3 + arg2 * 16) >>> 2) >>> 0);
    value31.uniform4iv(handleAction189(arg1), value57);
  }
  function handleAction206(arg1, arg2, arg3, arg4) {
    if (((arg4 >>>= 0), arg2 <= 72)) {
      arg2 *= 4;
      for (var value57 = items2[arg2], number4 = 0; number4 < arg2; number4 += 4)
        ((value57[number4] = value23[((arg4 + 4 * number4) >>> 2) >>> 0]),
          (value57[number4 + 1] = value23[((arg4 + (4 * number4 + 4)) >>> 2) >>> 0]),
          (value57[number4 + 2] = value23[((arg4 + (4 * number4 + 8)) >>> 2) >>> 0]),
          (value57[number4 + 3] = value23[((arg4 + (4 * number4 + 12)) >>> 2) >>> 0]));
    } else var value57 = value23.subarray((arg4 >>> 2) >>> 0, ((arg4 + arg2 * 16) >>> 2) >>> 0);
    value31.uniformMatrix2fv(handleAction189(arg1), !!arg3, value57);
  }
  function handleAction207(arg1, arg2, arg3, arg4) {
    if (((arg4 >>>= 0), arg2 <= 32)) {
      arg2 *= 9;
      for (var value57 = items2[arg2], number4 = 0; number4 < arg2; number4 += 9)
        ((value57[number4] = value23[((arg4 + 4 * number4) >>> 2) >>> 0]),
          (value57[number4 + 1] = value23[((arg4 + (4 * number4 + 4)) >>> 2) >>> 0]),
          (value57[number4 + 2] = value23[((arg4 + (4 * number4 + 8)) >>> 2) >>> 0]),
          (value57[number4 + 3] = value23[((arg4 + (4 * number4 + 12)) >>> 2) >>> 0]),
          (value57[number4 + 4] = value23[((arg4 + (4 * number4 + 16)) >>> 2) >>> 0]),
          (value57[number4 + 5] = value23[((arg4 + (4 * number4 + 20)) >>> 2) >>> 0]),
          (value57[number4 + 6] = value23[((arg4 + (4 * number4 + 24)) >>> 2) >>> 0]),
          (value57[number4 + 7] = value23[((arg4 + (4 * number4 + 28)) >>> 2) >>> 0]),
          (value57[number4 + 8] = value23[((arg4 + (4 * number4 + 32)) >>> 2) >>> 0]));
    } else var value57 = value23.subarray((arg4 >>> 2) >>> 0, ((arg4 + arg2 * 36) >>> 2) >>> 0);
    value31.uniformMatrix3fv(handleAction189(arg1), !!arg3, value57);
  }
  function handleAction208(arg1, arg2, arg3, arg4) {
    if (((arg4 >>>= 0), arg2 <= 18)) {
      var value57 = items2[16 * arg2],
        value58 = value23;
      arg4 >>>= 2;
      arg2 *= 16;
      for (var number4 = 0; number4 < arg2; number4 += 16) {
        var value59 = arg4 + number4;
        value57[number4] = value58[value59 >>> 0];
        value57[number4 + 1] = value58[(value59 + 1) >>> 0];
        value57[number4 + 2] = value58[(value59 + 2) >>> 0];
        value57[number4 + 3] = value58[(value59 + 3) >>> 0];
        value57[number4 + 4] = value58[(value59 + 4) >>> 0];
        value57[number4 + 5] = value58[(value59 + 5) >>> 0];
        value57[number4 + 6] = value58[(value59 + 6) >>> 0];
        value57[number4 + 7] = value58[(value59 + 7) >>> 0];
        value57[number4 + 8] = value58[(value59 + 8) >>> 0];
        value57[number4 + 9] = value58[(value59 + 9) >>> 0];
        value57[number4 + 10] = value58[(value59 + 10) >>> 0];
        value57[number4 + 11] = value58[(value59 + 11) >>> 0];
        value57[number4 + 12] = value58[(value59 + 12) >>> 0];
        value57[number4 + 13] = value58[(value59 + 13) >>> 0];
        value57[number4 + 14] = value58[(value59 + 14) >>> 0];
        value57[number4 + 15] = value58[(value59 + 15) >>> 0];
      }
    } else var value57 = value23.subarray((arg4 >>> 2) >>> 0, ((arg4 + arg2 * 64) >>> 2) >>> 0);
    value31.uniformMatrix4fv(handleAction189(arg1), !!arg3, value57);
  }
  var handleAction209 = (arg1) => {
      arg1 = options2.programs[arg1];
      value31.useProgram(arg1);
      value31.currentProgram = arg1;
    },
    handleAction210 = (arg1, arg2) => value31.vertexAttrib1f(arg1, arg2);
  function handleAction211(arg1, arg2) {
    arg2 >>>= 0;
    value31.vertexAttrib2f(arg1, value23[arg2 >>> 2], value23[(arg2 + 4) >>> 2]);
  }
  function handleAction212(arg1, arg2) {
    arg2 >>>= 0;
    value31.vertexAttrib3f(
      arg1,
      value23[arg2 >>> 2],
      value23[(arg2 + 4) >>> 2],
      value23[(arg2 + 8) >>> 2],
    );
  }
  function handleAction213(arg1, arg2) {
    arg2 >>>= 0;
    value31.vertexAttrib4f(
      arg1,
      value23[arg2 >>> 2],
      value23[(arg2 + 4) >>> 2],
      value23[(arg2 + 8) >>> 2],
      value23[(arg2 + 12) >>> 2],
    );
  }
  var handleAction214 = (arg1, arg2) => {
    value31.vertexAttribDivisor(arg1, arg2);
  };
  function handleAction215(arg1, arg2, arg3, arg4, arg5) {
    arg5 >>>= 0;
    value31.vertexAttribIPointer(arg1, arg2, arg3, arg4, arg5);
  }
  function handleAction216(arg1, arg2, arg3, arg4, arg5, arg6) {
    arg6 >>>= 0;
    value31.vertexAttribPointer(arg1, arg2, arg3, !!arg4, arg5, arg6);
  }
  var handleAction217 = (arg1, arg2, arg3, arg4) => value31.viewport(arg1, arg2, arg3, arg4);
  function handleAction218(arg1, arg2, arg3) {
    arg1 >>>= 0;
    arg3 = Number(arg3);
    value31.waitSync(options2.syncs[arg1], arg2, arg3);
  }
  var handleAction219 = () => 0xffff0000,
    handleAction220 = (arg1, arg2) => Math.ceil(arg1 / arg2) * arg2,
    handleAction221 = (arg1) => {
      var value57 = ((arg1 - value54.buffer.byteLength + 65535) / 65536) | 0;
      try {
        value54.grow(value57);
        handleAction4();
        return 1;
      } catch {}
    };
  function handleAction222(arg1) {
    arg1 >>>= 0;
    var value57 = value28.length,
      result5 = handleAction219();
    if (arg1 > result5) return false;
    for (var number4 = 1; number4 <= 4; number4 *= 2) {
      var value58 = value57 * (1 + 0.2 / number4);
      if (
        ((value58 = Math.min(value58, arg1 + 0x6000000)),
        handleAction221(Math.min(result5, handleAction220(Math.max(arg1, value58), 65536))))
      )
        return true;
    }
    return false;
  }
  var options3 = {},
    handleAction223 = () => text || `./this.program`,
    handleAction224 = () => {
      if (!handleAction224.strings) {
        var options6 = {
          USER: `web_user`,
          LOGNAME: `web_user`,
          PATH: `/`,
          PWD: `/`,
          HOME: `/home/web_user`,
          LANG: (globalThis.navigator?.language ?? `C`).replace(`-`, `_`) + `.UTF-8`,
          _: handleAction223(),
        };
        for (var value57 in options3)
          options3[value57] === void 0
            ? delete options6[value57]
            : (options6[value57] = options3[value57]);
        var items7 = [];
        for (var value57 in options6) items7.push(`${value57}=${options6[value57]}`);
        handleAction224.strings = items7;
      }
      return handleAction224.strings;
    };
  function handleAction225(arg1, arg2) {
    arg1 >>>= 0;
    arg2 >>>= 0;
    var number4 = 0,
      number5 = 0;
    for (var value57 of handleAction224()) {
      var value58 = arg2 + number4;
      value26[((arg1 + number5) >>> 2) >>> 0] = value58;
      number4 += handleAction41(value57, value58, 1 / 0) + 1;
      number5 += 4;
    }
    return 0;
  }
  function handleAction226(arg1, arg2) {
    arg1 >>>= 0;
    arg2 >>>= 0;
    var result5 = handleAction224();
    value26[(arg1 >>> 2) >>> 0] = result5.length;
    var number4 = 0;
    for (var value57 of result5) number4 += handleAction144(value57) + 1;
    value26[(arg2 >>> 2) >>> 0] = number4;
    return 0;
  }
  var handleAction227 = (arg1) => 52;
  function handleAction228(arg1, arg2, arg3, arg4, arg5) {
    arg2 >>>= 0;
    arg3 >>>= 0;
    arg4 = handleAction18(arg4);
    arg5 >>>= 0;
    return 52;
  }
  function handleAction229(arg1, arg2, arg3, arg4) {
    arg2 >>>= 0;
    arg3 >>>= 0;
    arg4 >>>= 0;
    return 52;
  }
  function handleAction230(arg1, arg2, arg3, arg4) {
    arg2 = handleAction18(arg2);
    arg4 >>>= 0;
    return 70;
  }
  var items4 = [null, [], []],
    handleAction231 = (arg1, value57 = 0, arg3, arg4) => {
      value57 >>>= 0;
      var result5 = handleAction16(arg1, value57, arg3, arg4);
      return value29.decode(
        arg1.buffer ? arg1.subarray(value57, result5) : new Uint8Array(arg1.slice(value57, result5)),
      );
    },
    handleAction232 = (arg1, arg2) => {
      var value57 = items4[arg1];
      arg2 === 0 || arg2 === 10
        ? ((arg1 === 1 ? result3 : result4)(handleAction231(value57)), (value57.length = 0))
        : value57.push(arg2);
    };
  function handleAction233(arg1, arg2, arg3, arg4) {
    arg2 >>>= 0;
    arg3 >>>= 0;
    arg4 >>>= 0;
    for (var number4 = 0, number5 = 0; number5 < arg3; number5++) {
      var value57 = value26[(arg2 >>> 2) >>> 0],
        value58 = value26[((arg2 + 4) >>> 2) >>> 0];
      arg2 += 8;
      for (var number6 = 0; number6 < value58; number6++)
        handleAction232(arg1, value28[(value57 + number6) >>> 0]);
      number4 += value58;
    }
    value26[(arg4 >>> 2) >>> 0] = number4;
    return 0;
  }
  var value38 = handleAction59,
    value39 = handleAction71,
    value40 = handleAction72,
    value41 = handleAction73,
    value42 = handleAction132,
    value43 = handleAction146,
    value44 = handleAction147,
    items5 = [],
    handleAction234 = (arg1) => {
      var value57 = items5[arg1];
      value57 || (items5[arg1] = value57 = value55.get(arg1));
      return value57;
    },
    handleAction235 = (arg1) => value52(arg1),
    handleAction236 = (arg1, arg2) => {
      if (value45)
        for (var value57 = arg1; value57 < arg1 + arg2; value57++) {
          var result5 = handleAction234(value57);
          result5 && value45.set(result5, value57);
        }
    },
    value45,
    handleAction237 = (arg1) => (
      value45 || ((value45 = new WeakMap()), handleAction236(0, value55.length)),
      value45.get(arg1) || 0
    ),
    items6 = [],
    handleAction238 = () => (items6.length ? items6.pop() : value55.grow(1)),
    handleAction239 = (arg1, arg2) => {
      value55.set(arg1, arg2);
      items5[arg1] = value55.get(arg1);
    },
    handleAction240 = (arg1) => {
      let value57 = arg1.length;
      return [value57 % 128 | 128, value57 >> 7, ...arg1];
    },
    options4 = {
      i: 127,
      p: 127,
      j: 126,
      f: 125,
      d: 124,
      e: 111,
    },
    handleAction241 = (arg1) => handleAction240(Array.from(arg1, (arg12) => options4[arg12])),
    handleAction242 = (arg1, arg2) => {
      var result5 = Uint8Array.of(
          0,
          97,
          115,
          109,
          1,
          0,
          0,
          0,
          1,
          ...handleAction240([
            1,
            96,
            ...handleAction241(arg2.slice(1)),
            ...handleAction241(arg2[0] === `v` ? `` : arg2[0]),
          ]),
          2,
          7,
          1,
          1,
          101,
          1,
          102,
          0,
          0,
          7,
          5,
          1,
          1,
          102,
          0,
          0,
        ),
        module2 = new WebAssembly.Module(result5);
      return new WebAssembly.Instance(module2, {
        e: {
          f: arg1,
        },
      }).exports.f;
    },
    handleAction243 = (arg1, arg2) => {
      var result5 = handleAction237(arg1);
      if (result5) return result5;
      var result6 = handleAction238();
      try {
        handleAction239(result6, arg1);
      } catch (error) {
        if (!(error instanceof TypeError)) throw error;
        handleAction239(result6, handleAction242(arg1, arg2));
      }
      value45.set(arg1, result6);
      return result6;
    };
  for (let number4 = 0; number4 < 32; ++number4) items.push(Array(number4));
  for (var value46 = new Float32Array(288), number3 = 0; number3 <= 288; ++number3)
    items2[number3] = value46.subarray(0, number3);
  for (var value47 = new Int32Array(288), number3 = 0; number3 <= 288; ++number3)
    items3[number3] = value47.subarray(0, number3);
  value3.wasmBinary && (value9 = value3.wasmBinary);
  value3.wasmExports = value56;
  value3.stackSave = handleAction15;
  value3.stackRestore = handleAction14;
  value3.stackAlloc = handleAction235;
  value3.addFunction = handleAction243;
  value3.GL = options2;
  function handleAction244(arg1, arg2, arg3) {
    value3.pencilWriteStream(arg1, arg2, arg3);
  }
  var value48, value49, value50, value51, value52, value53, value54, value55;
  function handleAction245(arg1) {
    value3._pencil_blender_make_mode = arg1.Uc;
    value3._free = arg1.Wc;
    value48 = value3._malloc = arg1.Xc;
    value3._pencil_blender_dispose = arg1.Yc;
    value3._pencil_paint_set_blender = arg1.Zc;
    value3._pencil_runtime_effect_make_blender = arg1._c;
    value3._pencil_canvas_clear = arg1.$c;
    value3._pencil_canvas_draw_rect = arg1.ad;
    value3._pencil_canvas_draw_rect_array = arg1.bd;
    value3._pencil_canvas_draw_circle = arg1.cd;
    value3._pencil_canvas_draw_oval = arg1.dd;
    value3._pencil_canvas_draw_path = arg1.ed;
    value3._pencil_canvas_draw_rrect = arg1.fd;
    value3._pencil_canvas_draw_line = arg1.gd;
    value3._pencil_canvas_draw_paint = arg1.hd;
    value3._pencil_canvas_draw_color4f = arg1.id;
    value3._pencil_canvas_draw_color_int = arg1.jd;
    value3._pencil_canvas_save = arg1.kd;
    value3._pencil_canvas_save_layer = arg1.ld;
    value3._pencil_canvas_save_layer_paint_only = arg1.md;
    value3._pencil_canvas_restore = arg1.nd;
    value3._pencil_canvas_get_save_count = arg1.od;
    value3._pencil_canvas_restore_to_count = arg1.pd;
    value3._pencil_canvas_translate = arg1.qd;
    value3._pencil_canvas_scale = arg1.rd;
    value3._pencil_canvas_rotate = arg1.sd;
    value3._pencil_canvas_skew = arg1.td;
    value3._pencil_canvas_concat_3x3 = arg1.ud;
    value3._pencil_canvas_concat_4x4 = arg1.vd;
    value3._pencil_canvas_reset_matrix = arg1.wd;
    value3._pencil_canvas_clip_rect = arg1.xd;
    value3._pencil_canvas_clip_rrect = arg1.yd;
    value3._pencil_canvas_clip_path = arg1.zd;
    value3._pencil_canvas_read_pixels = arg1.Ad;
    value3._pencil_canvas_save_layer_rec = arg1.Bd;
    value3._pencil_canvas_draw_arc = arg1.Cd;
    value3._pencil_canvas_draw_drrect = arg1.Dd;
    value3._pencil_canvas_draw_points = arg1.Ed;
    value3._pencil_canvas_get_total_matrix = arg1.Fd;
    value3._pencil_canvas_get_local_to_device = arg1.Gd;
    value3._pencil_canvas_get_surface = arg1.Hd;
    value3._pencil_canvas_write_pixels = arg1.Id;
    value3._pencil_canvas_get_device_clip_bounds = arg1.Jd;
    value3._pencil_canvas_quick_reject = arg1.Kd;
    value3._pencil_canvas_draw_simple_text = arg1.Ld;
    value3._pencil_canvas_draw_glyphs = arg1.Md;
    value3._pencil_canvas_draw_text_blob = arg1.Nd;
    value3._pencil_canvas_draw_patch = arg1.Od;
    value3._pencil_canvas_draw_atlas = arg1.Pd;
    value3._pencil_canvas_draw_shadow = arg1.Qd;
    value3._pencil_canvas_draw_paragraph = arg1.Rd;
    value3._pencil_color_filter_make_matrix = arg1.Sd;
    value3._pencil_color_filter_make_blend = arg1.Td;
    value3._pencil_color_filter_make_compose = arg1.Ud;
    value3._pencil_color_filter_make_lerp = arg1.Vd;
    value3._pencil_color_filter_make_linear_to_srgb = arg1.Wd;
    value3._pencil_color_filter_make_srgb_to_linear = arg1.Xd;
    value3._pencil_color_filter_make_luma = arg1.Yd;
    value3._pencil_color_filter_dispose = arg1.Zd;
    value3._pencil_font_make = arg1._d;
    value3._pencil_font_make_default = arg1.$d;
    value3._pencil_font_copy = arg1.ae;
    value3._pencil_font_dispose = arg1.be;
    value3._pencil_font_set_typeface = arg1.ce;
    value3._pencil_font_set_size = arg1.de;
    value3._pencil_font_set_scale_x = arg1.ee;
    value3._pencil_font_set_skew_x = arg1.fe;
    value3._pencil_font_set_edging = arg1.ge;
    value3._pencil_font_set_hinting = arg1.he;
    value3._pencil_font_set_subpixel = arg1.ie;
    value3._pencil_font_set_embedded_bitmaps = arg1.je;
    value3._pencil_font_set_force_auto_hinting = arg1.ke;
    value3._pencil_font_set_linear_metrics = arg1.le;
    value3._pencil_font_get_size = arg1.me;
    value3._pencil_font_get_scale_x = arg1.ne;
    value3._pencil_font_get_skew_x = arg1.oe;
    value3._pencil_font_get_edging = arg1.pe;
    value3._pencil_font_get_hinting = arg1.qe;
    value3._pencil_font_count_text = arg1.re;
    value3._pencil_font_get_glyphs = arg1.se;
    value3._pencil_font_measure_text = arg1.te;
    value3._pencil_font_get_widths = arg1.ue;
    value3._pencil_contour_measure_iter_make = arg1.ve;
    value3._pencil_contour_measure_iter_next = arg1.we;
    value3._pencil_contour_measure_iter_dispose = arg1.xe;
    value3._pencil_contour_measure_length = arg1.ye;
    value3._pencil_contour_measure_is_closed = arg1.ze;
    value3._pencil_contour_measure_get_pos_tan = arg1.Ae;
    value3._pencil_contour_measure_get_segment = arg1.Be;
    value3._pencil_contour_measure_dispose = arg1.Ce;
    value3._pencil_image_filter_make_blur = arg1.De;
    value3._pencil_image_filter_make_drop_shadow = arg1.Ee;
    value3._pencil_image_filter_make_drop_shadow_only = arg1.Fe;
    value3._pencil_image_filter_make_color_filter = arg1.Ge;
    value3._pencil_image_filter_make_compose = arg1.He;
    value3._pencil_image_filter_make_offset = arg1.Ie;
    value3._pencil_image_filter_make_matrix = arg1.Je;
    value3._pencil_image_filter_make_blend = arg1.Ke;
    value3._pencil_image_filter_make_erode = arg1.Le;
    value3._pencil_image_filter_make_dilate = arg1.Me;
    value3._pencil_image_filter_make_shader = arg1.Ne;
    value3._pencil_image_filter_make_image = arg1.Oe;
    value3._pencil_image_filter_make_displacement_map = arg1.Pe;
    value3._pencil_image_filter_dispose = arg1.Qe;
    value3._pencil_image_filter_get_output_bounds = arg1.Re;
    value3._pencil_font_collection_make = arg1.Se;
    value3._pencil_font_collection_set_default_font_manager = arg1.Te;
    value3._pencil_font_collection_set_dynamic_font_manager = arg1.Ue;
    value3._pencil_font_collection_enable_font_fallback = arg1.Ve;
    value3._pencil_font_collection_clear_caches = arg1.We;
    value3._pencil_font_collection_dispose = arg1.Xe;
    value3._pencil_font_mgr_make_empty = arg1.Ye;
    value3._pencil_font_mgr_dispose = arg1.Ze;
    value3._pencil_unicode_make_icu = arg1._e;
    value3._pencil_unicode_dispose = arg1.$e;
    value3._pencil_image_width = arg1.af;
    value3._pencil_image_height = arg1.bf;
    value3._pencil_image_get_image_info = arg1.cf;
    value3._pencil_image_get_unique_id = arg1.df;
    value3._pencil_image_make_shader = arg1.ef;
    value3._pencil_image_make_shader_cubic = arg1.ff;
    value3._pencil_image_encode_to_bytes = arg1.gf;
    value3._pencil_image_read_pixels = arg1.hf;
    value3._pencil_image_dispose = arg1.jf;
    value3._pencil_canvas_draw_image = arg1.kf;
    value3._pencil_canvas_draw_image_rect = arg1.lf;
    value3._pencil_canvas_draw_image_cubic = arg1.mf;
    value3._pencil_canvas_draw_image_rect_cubic = arg1.nf;
    value3._pencil_image_make_copy_with_default_mipmaps = arg1.of;
    value3._pencil_canvas_draw_image_nine = arg1.pf;
    value3._pencil_images_deferred_from_encoded_data = arg1.qf;
    value3._pencil_images_deferred_from_picture = arg1.rf;
    value3._pencil_image_reinterpret_color_space = arg1.sf;
    value3._pencil_mask_filter_make_blur = arg1.tf;
    value3._pencil_mask_filter_dispose = arg1.uf;
    value3._pencil_paint_set_mask_filter = arg1.vf;
    value3._pencil_paint_make = arg1.wf;
    value3._pencil_paint_set_color4f = arg1.xf;
    value3._pencil_paint_set_anti_alias = arg1.yf;
    value3._pencil_paint_set_style = arg1.zf;
    value3._pencil_paint_set_stroke_width = arg1.Af;
    value3._pencil_paint_set_shader = arg1.Bf;
    value3._pencil_paint_set_image_filter = arg1.Cf;
    value3._pencil_paint_set_color_filter = arg1.Df;
    value3._pencil_paint_set_path_effect = arg1.Ef;
    value3._pencil_paint_set_color_int = arg1.Ff;
    value3._pencil_paint_set_blend_mode = arg1.Gf;
    value3._pencil_paint_set_stroke_cap = arg1.Hf;
    value3._pencil_paint_set_stroke_join = arg1.If;
    value3._pencil_paint_set_stroke_miter = arg1.Jf;
    value3._pencil_paint_set_dither = arg1.Kf;
    value3._pencil_paint_set_alphaf = arg1.Lf;
    value3._pencil_paint_get_color4f = arg1.Mf;
    value3._pencil_paint_get_alphaf = arg1.Nf;
    value3._pencil_paint_get_style = arg1.Of;
    value3._pencil_paint_get_blend_mode = arg1.Pf;
    value3._pencil_paint_get_stroke_width = arg1.Qf;
    value3._pencil_paint_get_stroke_cap = arg1.Rf;
    value3._pencil_paint_get_stroke_join = arg1.Sf;
    value3._pencil_paint_get_stroke_miter = arg1.Tf;
    value3._pencil_paint_get_anti_alias = arg1.Uf;
    value3._pencil_paint_copy = arg1.Vf;
    value3._pencil_paint_dispose = arg1.Wf;
    value3._pencil_paragraph_dispose = arg1.Xf;
    value3._pencil_paragraph_layout = arg1.Yf;
    value3._pencil_paragraph_paint = arg1.Zf;
    value3._pencil_paragraph_get_max_width = arg1._f;
    value3._pencil_paragraph_get_height = arg1.$f;
    value3._pencil_paragraph_get_min_intrinsic_width = arg1.ag;
    value3._pencil_paragraph_get_max_intrinsic_width = arg1.bg;
    value3._pencil_paragraph_get_alphabetic_baseline = arg1.cg;
    value3._pencil_paragraph_get_ideographic_baseline = arg1.dg;
    value3._pencil_paragraph_did_exceed_max_lines = arg1.eg;
    value3._pencil_paragraph_get_glyph_position_at_coord = arg1.fg;
    value3._pencil_paragraph_get_line_count = arg1.gg;
    value3._pencil_paragraph_get_line_number_at = arg1.hg;
    value3._pencil_paragraph_get_rects_for_placeholders = arg1.ig;
    value3._pencil_paragraph_get_glyph_info_at = arg1.jg;
    value3._pencil_paragraph_get_closest_glyph_info_at_coord = arg1.kg;
    value3._pencil_paragraph_get_line_metric_at = arg1.lg;
    value3._pencil_paragraph_get_longest_line = arg1.mg;
    value3._pencil_paragraph_get_rects_for_range = arg1.ng;
    value3._pencil_paragraph_get_word_boundary = arg1.og;
    value3._pencil_paragraph_get_path = arg1.pg;
    value3._pencil_paragraph_get_unresolved_codepoints = arg1.qg;
    value3._pencil_paragraph_builder_make = arg1.rg;
    value3._pencil_paragraph_builder_push_style = arg1.sg;
    value3._pencil_paragraph_builder_pop = arg1.tg;
    value3._pencil_paragraph_builder_add_text = arg1.ug;
    value3._pencil_paragraph_builder_build = arg1.vg;
    value3._pencil_paragraph_builder_add_placeholder = arg1.wg;
    value3._pencil_paragraph_builder_reset = arg1.xg;
    value3._pencil_paragraph_builder_dispose = arg1.yg;
    value3._pencil_paragraph_builder_get_text = arg1.zg;
    value3._pencil_paragraph_builder_push_paint_style = arg1.Ag;
    value3._pencil_paragraph_style_make = arg1.Bg;
    value3._pencil_paragraph_style_dispose = arg1.Cg;
    value3._pencil_paragraph_style_set_text_style = arg1.Dg;
    value3._pencil_paragraph_style_set_text_align = arg1.Eg;
    value3._pencil_paragraph_style_set_text_direction = arg1.Fg;
    value3._pencil_paragraph_style_set_max_lines = arg1.Gg;
    value3._pencil_paragraph_style_set_ellipsis = arg1.Hg;
    value3._pencil_paragraph_style_set_height = arg1.Ig;
    value3._pencil_paragraph_style_set_text_height_behavior = arg1.Jg;
    value3._pencil_paragraph_style_turn_hinting_off = arg1.Kg;
    value3._pencil_paragraph_style_set_replace_tab_characters = arg1.Lg;
    value3._pencil_paragraph_style_set_apply_rounding_hack = arg1.Mg;
    value3._pencil_paragraph_style_set_strut_style = arg1.Ng;
    value3._pencil_path_builder_make = arg1.Og;
    value3._pencil_path_builder_move_to = arg1.Pg;
    value3._pencil_path_builder_line_to = arg1.Qg;
    value3._pencil_path_builder_quad_to = arg1.Rg;
    value3._pencil_path_builder_cubic_to = arg1.Sg;
    value3._pencil_path_builder_close = arg1.Tg;
    value3._pencil_path_builder_add_rect = arg1.Ug;
    value3._pencil_path_builder_add_oval = arg1.Vg;
    value3._pencil_path_builder_add_rrect = arg1.Wg;
    value3._pencil_path_builder_detach = arg1.Xg;
    value3._pencil_path_builder_count_points = arg1.Yg;
    value3._pencil_path_builder_is_empty = arg1.Zg;
    value3._pencil_path_builder_compute_bounds = arg1._g;
    value3._pencil_path_builder_r_arc_to = arg1.$g;
    value3._pencil_path_builder_dispose = arg1.ah;
    value3._pencil_path_builder_add_arc = arg1.bh;
    value3._pencil_path_builder_arc_to_oval = arg1.ch;
    value3._pencil_path_builder_conic_to = arg1.dh;
    value3._pencil_path_builder_offset = arg1.eh;
    value3._pencil_path_builder_set_fill_type = arg1.fh;
    value3._pencil_path_builder_add_path = arg1.gh;
    value3._pencil_path_builder_reset = arg1.hh;
    value3._pencil_path_dispose = arg1.ih;
    value3._pencil_path_make_stroked = arg1.jh;
    value3._pencil_path_set_fill_type = arg1.kh;
    value3._pencil_path_get_fill_type = arg1.lh;
    value3._pencil_path_contains = arg1.mh;
    value3._pencil_path_compute_tight_bounds = arg1.nh;
    value3._pencil_path_get_bounds = arg1.oh;
    value3._pencil_path_is_rect = arg1.ph;
    value3._pencil_path_is_oval = arg1.qh;
    value3._pencil_path_is_rrect = arg1.rh;
    value3._pencil_path_make_from_svg = arg1.sh;
    value3._pencil_path_make_from_op = arg1.th;
    value3._pencil_path_copy = arg1.uh;
    value3._pencil_path_make_empty = arg1.vh;
    value3._pencil_path_make_rect = arg1.wh;
    value3._pencil_path_make_oval = arg1.xh;
    value3._pencil_path_make_circle = arg1.yh;
    value3._pencil_path_make_rrect = arg1.zh;
    value3._pencil_path_make_line = arg1.Ah;
    value3._pencil_path_make_polygon = arg1.Bh;
    value3._pencil_path_make_transformed = arg1.Ch;
    value3._pencil_path_to_svg = arg1.Dh;
    value3._pencil_path_get_segments = arg1.Eh;
    value3._pencil_path_is_empty = arg1.Fh;
    value3._pencil_path_count_points = arg1.Gh;
    value3._pencil_path_get_point = arg1.Hh;
    value3._pencil_path_get_generation_id = arg1.Ih;
    value3._pencil_path_simplify = arg1.Jh;
    value3._pencil_path_equals = arg1.Kh;
    value3._pencil_path_trim = arg1.Lh;
    value3._pencil_path_make_as_winding = arg1.Mh;
    value3._pencil_path_make_dashed = arg1.Nh;
    value3._pencil_path_set_is_volatile = arg1.Oh;
    value3._pencil_path_is_volatile = arg1.Ph;
    value3._pencil_path_write_to_memory = arg1.Qh;
    value3._pencil_path_builder_r_move_to = arg1.Rh;
    value3._pencil_path_builder_r_line_to = arg1.Sh;
    value3._pencil_path_builder_r_quad_to = arg1.Th;
    value3._pencil_path_builder_r_cubic_to = arg1.Uh;
    value3._pencil_path_builder_r_conic_to = arg1.Vh;
    value3._pencil_path_builder_add_circle = arg1.Wh;
    value3._pencil_path_builder_add_polygon = arg1.Xh;
    value3._pencil_path_builder_arc_to_rotated = arg1.Yh;
    value3._pencil_path_builder_arc_to_tangent = arg1.Zh;
    value3._pencil_path_builder_snapshot = arg1._h;
    value3._pencil_path_effect_make_dash = arg1.$h;
    value3._pencil_path_effect_make_corner = arg1.ai;
    value3._pencil_path_effect_make_discrete = arg1.bi;
    value3._pencil_path_effect_make_compose = arg1.ci;
    value3._pencil_path_effect_make_sum = arg1.di;
    value3._pencil_path_effect_make_path1d = arg1.ei;
    value3._pencil_path_effect_make_line2d = arg1.fi;
    value3._pencil_path_effect_make_path2d = arg1.gi;
    value3._pencil_path_effect_dispose = arg1.hi;
    value3._pencil_pdf_make_document = arg1.ii;
    value3._pencil_pdf_begin_page = arg1.ji;
    value3._pencil_pdf_end_page = arg1.ki;
    value3._pencil_pdf_close = arg1.li;
    value3._pencil_pdf_dispose = arg1.mi;
    value3._pencil_picture_recorder_make = arg1.ni;
    value3._pencil_picture_recorder_begin_recording = arg1.oi;
    value3._pencil_picture_recorder_finish = arg1.pi;
    value3._pencil_picture_recorder_dispose = arg1.qi;
    value3._pencil_picture_dispose = arg1.ri;
    value3._pencil_picture_cull_rect = arg1.si;
    value3._pencil_picture_unique_id = arg1.ti;
    value3._pencil_picture_approximate_op_count = arg1.ui;
    value3._pencil_picture_make_shader = arg1.vi;
    value3._pencil_picture_serialize = arg1.wi;
    value3._pencil_canvas_draw_picture = arg1.xi;
    value3._pencil_runtime_effect_make_for_shader = arg1.yi;
    value3._pencil_runtime_effect_make_for_color_filter = arg1.zi;
    value3._pencil_runtime_effect_make_for_blender = arg1.Ai;
    value3._pencil_runtime_effect_uniform_count = arg1.Bi;
    value3._pencil_runtime_effect_uniform_size = arg1.Ci;
    value3._pencil_runtime_effect_uniform_at = arg1.Di;
    value3._pencil_runtime_effect_make_shader = arg1.Ei;
    value3._pencil_runtime_effect_make_color_filter = arg1.Fi;
    value3._pencil_runtime_effect_dispose = arg1.Gi;
    value3._pencil_shader_make_linear_gradient = arg1.Hi;
    value3._pencil_shader_make_radial_gradient = arg1.Ii;
    value3._pencil_shader_make_sweep_gradient = arg1.Ji;
    value3._pencil_shader_make_color = arg1.Ki;
    value3._pencil_shader_make_two_point_conical_gradient = arg1.Li;
    value3._pencil_shader_make_fractal_noise = arg1.Mi;
    value3._pencil_shader_make_turbulence = arg1.Ni;
    value3._pencil_shader_make_blend = arg1.Oi;
    value3._pencil_shader_make_with_local_matrix = arg1.Pi;
    value3._pencil_shader_dispose = arg1.Qi;
    value3._pencil_make_webgl_gr_context = arg1.Ri;
    value3._pencil_gr_context_set_resource_cache_limit = arg1.Si;
    value3._pencil_gr_context_get_resource_cache_limit = arg1.Ti;
    value3._pencil_gr_context_get_resource_cache_usage = arg1.Ui;
    value3._pencil_gr_context_get_resource_cache_purgeable_bytes = arg1.Vi;
    value3._pencil_gr_context_free_gpu_resources = arg1.Wi;
    value3._pencil_gr_context_purge_unlocked_resources = arg1.Xi;
    value3._pencil_gr_context_perform_deferred_cleanup = arg1.Yi;
    value3._pencil_gr_context_flush = arg1.Zi;
    value3._pencil_gr_context_submit = arg1._i;
    value3._pencil_gr_context_flush_and_submit = arg1.$i;
    value3._pencil_gr_context_abandon = arg1.aj;
    value3._pencil_gr_context_is_abandoned = arg1.bj;
    value3._pencil_gr_context_max_texture_size = arg1.cj;
    value3._pencil_gr_context_max_render_target_size = arg1.dj;
    value3._pencil_gr_context_release_resources_and_abandon = arg1.ej;
    value3._pencil_gr_context_dispose = arg1.fj;
    value3._pencil_make_onscreen_gl_surface = arg1.gj;
    value3._pencil_surface_get_canvas = arg1.hj;
    value3._pencil_surface_width = arg1.ij;
    value3._pencil_surface_height = arg1.jj;
    value3._pencil_surface_sample_cnt = arg1.kj;
    value3._pencil_surface_make_image_from_texture = arg1.lj;
    value3._pencil_gr_context_adopt_texture = arg1.mj;
    value3._pencil_gr_context_reset_context = arg1.nj;
    value3._pencil_surface_image_info = arg1.oj;
    value3._pencil_surface_flush = arg1.pj;
    value3._pencil_surface_dispose = arg1.qj;
    value3._pencil_surface_make_raster = arg1.rj;
    value3._pencil_surface_make_render_target = arg1.sj;
    value3._pencil_surface_make_compatible_surface = arg1.tj;
    value3._pencil_surface_draw_to_canvas = arg1.uj;
    value3._pencil_surface_make_image_snapshot = arg1.vj;
    value3._pencil_text_blob_make_from_text = arg1.wj;
    value3._pencil_text_blob_make_from_glyphs = arg1.xj;
    value3._pencil_text_blob_make_from_rsxform = arg1.yj;
    value3._pencil_text_blob_dispose = arg1.zj;
    value3._pencil_text_style_make = arg1.Aj;
    value3._pencil_text_style_copy = arg1.Bj;
    value3._pencil_text_style_dispose = arg1.Cj;
    value3._pencil_text_style_set_color4f = arg1.Dj;
    value3._pencil_text_style_set_foreground_color4f = arg1.Ej;
    value3._pencil_text_style_set_background_color4f = arg1.Fj;
    value3._pencil_text_style_set_font_size = arg1.Gj;
    value3._pencil_text_style_set_letter_spacing = arg1.Hj;
    value3._pencil_text_style_set_word_spacing = arg1.Ij;
    value3._pencil_text_style_set_height = arg1.Jj;
    value3._pencil_text_style_set_font_style = arg1.Kj;
    value3._pencil_text_style_set_font_family = arg1.Lj;
    value3._pencil_text_style_set_font_families = arg1.Mj;
    value3._pencil_text_style_set_half_leading = arg1.Nj;
    value3._pencil_text_style_set_decoration = arg1.Oj;
    value3._pencil_text_style_set_decoration_style = arg1.Pj;
    value3._pencil_text_style_set_decoration_thickness = arg1.Qj;
    value3._pencil_text_style_set_decoration_color = arg1.Rj;
    value3._pencil_text_style_set_text_baseline = arg1.Sj;
    value3._pencil_text_style_set_locale = arg1.Tj;
    value3._pencil_text_style_add_shadow = arg1.Uj;
    value3._pencil_text_style_reset_shadows = arg1.Vj;
    value3._pencil_text_style_add_font_feature = arg1.Wj;
    value3._pencil_text_style_reset_font_features = arg1.Xj;
    value3._pencil_text_style_set_font_variations = arg1.Yj;
    value3._pencil_typeface_make_from_data = arg1.Zj;
    value3._pencil_typeface_dispose = arg1._j;
    value3._pencil_typeface_get_family_name = arg1.$j;
    value3._pencil_typeface_get_font_style = arg1.ak;
    value3._pencil_typeface_get_variation_design_parameters_count = arg1.bk;
    value3._pencil_typeface_get_variation_design_parameters = arg1.ck;
    value3._pencil_font_mgr_make_from_data = arg1.dk;
    value3._pencil_font_mgr_count_families = arg1.ek;
    value3._pencil_font_mgr_get_family_name = arg1.fk;
    value3._pencil_font_mgr_match_family_style = arg1.gk;
    value3._pencil_typeface_provider_make = arg1.hk;
    value3._pencil_typeface_provider_register_font = arg1.ik;
    value3._pencil_typeface_provider_dispose = arg1.jk;
    value3._pencil_vertices_make = arg1.kk;
    value3._pencil_vertices_dispose = arg1.lk;
    value3._pencil_vertices_bounds = arg1.mk;
    value3._pencil_vertices_unique_id = arg1.nk;
    value3._pencil_canvas_draw_vertices = arg1.ok;
    value49 = arg1.pk;
    value50 = arg1.qk;
    value51 = arg1.rk;
    value52 = arg1.sk;
    value53 = arg1.tk;
    value54 = value3.wasmMemory = arg1.Sc;
    value55 = arg1.Vc;
  }
  var options5 = {
    m: handleAction19,
    gb: handleAction20,
    jb: handleAction21,
    db: handleAction22,
    cb: handleAction23,
    n: handleAction24,
    eb: handleAction25,
    lb: handleAction26,
    Va: handleAction27,
    Sa: handleAction28,
    _a: handleAction29,
    Ya: handleAction30,
    Za: handleAction31,
    Qa: handleAction39,
    mb: handleAction42,
    Ra: handleAction45,
    kb: handleAction43,
    D: handleAction53,
    E: handleAction54,
    Eb: handleAction55,
    yb: handleAction56,
    F: handleAction57,
    G: handleAction58,
    bc: handleAction59,
    cc: handleAction60,
    Kb: handleAction61,
    H: handleAction62,
    zc: handleAction63,
    Cc: value32,
    I: handleAction64,
    J: handleAction65,
    K: handleAction66,
    Wb: handleAction67,
    L: handleAction68,
    M: handleAction69,
    dc: handleAction70,
    N: handleAction71,
    O: handleAction72,
    P: handleAction73,
    Tb: handleAction74,
    Q: handleAction75,
    R: handleAction76,
    S: handleAction77,
    T: handleAction78,
    Vb: handleAction79,
    U: handleAction80,
    V: handleAction81,
    W: handleAction82,
    X: handleAction83,
    Y: handleAction84,
    ec: handleAction85,
    Z: handleAction86,
    Fb: handleAction87,
    zb: handleAction88,
    fc: handleAction89,
    Lb: handleAction90,
    _: handleAction91,
    Ub: handleAction92,
    $: handleAction93,
    Ac: handleAction94,
    Dc: value33,
    aa: handleAction95,
    ba: handleAction96,
    ca: handleAction97,
    da: handleAction98,
    xc: handleAction99,
    tc: handleAction100,
    rc: handleAction101,
    ea: handleAction102,
    yc: handleAction103,
    uc: handleAction104,
    kc: handleAction105,
    fa: handleAction106,
    ga: handleAction107,
    Gb: handleAction108,
    Ab: handleAction109,
    Qb: handleAction110,
    ha: handleAction111,
    ia: handleAction112,
    gc: handleAction113,
    hc: handleAction114,
    ja: handleAction115,
    ka: handleAction116,
    ic: handleAction117,
    Hb: handleAction118,
    Bb: handleAction119,
    jc: handleAction120,
    Mb: handleAction121,
    la: handleAction122,
    vc: handleAction123,
    Ec: value35,
    Yb: handleAction124,
    ma: handleAction125,
    na: handleAction126,
    oa: handleAction130,
    Zb: handleAction131,
    pa: handleAction132,
    qa: handleAction133,
    ra: handleAction134,
    vb: handleAction135,
    wb: value36,
    Ib: handleAction136,
    Cb: value37,
    Jb: handleAction138,
    Db: handleAction139,
    _b: handleAction140,
    sa: handleAction141,
    sb: handleAction142,
    ta: handleAction143,
    ua: handleAction146,
    Bc: handleAction147,
    va: handleAction151,
    tb: handleAction152,
    ub: handleAction153,
    Rb: handleAction154,
    wa: handleAction155,
    xa: handleAction156,
    ya: handleAction157,
    pc: handleAction158,
    qc: handleAction159,
    za: handleAction160,
    xb: handleAction161,
    sc: handleAction162,
    Aa: handleAction168,
    $b: handleAction169,
    Xb: handleAction170,
    Nb: handleAction171,
    Ob: handleAction172,
    Pb: handleAction173,
    Ba: handleAction174,
    Ca: handleAction175,
    Da: handleAction176,
    Ea: handleAction177,
    Fa: handleAction178,
    Ga: handleAction179,
    Ha: handleAction180,
    Ia: handleAction181,
    Ja: handleAction182,
    Ka: handleAction183,
    La: handleAction184,
    Ma: handleAction185,
    Na: handleAction186,
    mc: handleAction187,
    Oa: handleAction188,
    Pa: handleAction190,
    Wa: handleAction191,
    z: handleAction192,
    A: handleAction193,
    B: handleAction194,
    C: handleAction195,
    y: handleAction196,
    x: handleAction197,
    w: handleAction198,
    v: handleAction199,
    u: handleAction200,
    t: handleAction201,
    s: handleAction202,
    r: handleAction203,
    Fc: handleAction204,
    Gc: handleAction205,
    Hc: handleAction206,
    Ic: handleAction207,
    Jc: handleAction208,
    Kc: handleAction209,
    Lc: handleAction210,
    Mc: handleAction211,
    Nc: handleAction212,
    Oc: handleAction213,
    nc: handleAction214,
    oc: handleAction215,
    Pc: handleAction216,
    Qc: handleAction217,
    Sb: handleAction218,
    Ta: handleAction222,
    ab: handleAction225,
    bb: handleAction226,
    lc: handleAction35,
    j: handleAction227,
    Xa: handleAction228,
    ib: handleAction229,
    $a: handleAction230,
    hb: handleAction233,
    rb: value38,
    ob: value39,
    qb: value40,
    pb: value41,
    fb: value42,
    o: value43,
    nb: value44,
    a: handleAction254,
    f: handleAction247,
    b: handleAction248,
    h: handleAction252,
    i: handleAction251,
    q: handleAction260,
    l: handleAction255,
    k: handleAction257,
    c: handleAction249,
    d: handleAction250,
    g: handleAction253,
    e: handleAction246,
    ac: handleAction259,
    wc: handleAction258,
    Rc: handleAction256,
    p: handleAction244,
    Ua: handleAction34,
  };
  function handleAction246(arg1, arg2, arg3, arg4, arg5) {
    var result5 = handleAction15();
    try {
      handleAction234(arg1)(arg2, arg3, arg4, arg5);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction247(arg1, arg2, arg3) {
    var result5 = handleAction15();
    try {
      return handleAction234(arg1)(arg2, arg3);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction248(arg1, arg2, arg3, arg4) {
    var result5 = handleAction15();
    try {
      return handleAction234(arg1)(arg2, arg3, arg4);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction249(arg1, arg2) {
    var result5 = handleAction15();
    try {
      handleAction234(arg1)(arg2);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction250(arg1, arg2, arg3) {
    var result5 = handleAction15();
    try {
      handleAction234(arg1)(arg2, arg3);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction251(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    var result5 = handleAction15();
    try {
      return handleAction234(arg1)(arg2, arg3, arg4, arg5, arg6, arg7);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction252(arg1, arg2, arg3, arg4, arg5) {
    var result5 = handleAction15();
    try {
      return handleAction234(arg1)(arg2, arg3, arg4, arg5);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction253(arg1, arg2, arg3, arg4) {
    var result5 = handleAction15();
    try {
      handleAction234(arg1)(arg2, arg3, arg4);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction254(arg1, arg2) {
    var result5 = handleAction15();
    try {
      return handleAction234(arg1)(arg2);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction255(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10) {
    var result5 = handleAction15();
    try {
      return handleAction234(arg1)(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction256(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10) {
    var result5 = handleAction15();
    try {
      handleAction234(arg1)(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction257(arg1) {
    var result5 = handleAction15();
    try {
      handleAction234(arg1)();
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction258(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    var result5 = handleAction15();
    try {
      handleAction234(arg1)(arg2, arg3, arg4, arg5, arg6, arg7);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction259(arg1, arg2, arg3, arg4, arg5, arg6) {
    var result5 = handleAction15();
    try {
      handleAction234(arg1)(arg2, arg3, arg4, arg5, arg6);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction260(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    var result5 = handleAction15();
    try {
      return handleAction234(arg1)(arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    } catch (error) {
      if ((handleAction14(result5), !(error instanceof value12))) throw error;
      value50(1, 0);
    }
  }
  function handleAction261(arg1) {
    arg1 = Object.assign({}, arg1);
    var handleAction263 = (arg12) => (arg13) => arg12(arg13) >>> 0;
    arg1.Xc = handleAction263(arg1.Xc);
    arg1.sk = handleAction263(arg1.sk);
    arg1.tk = (
      (arg12) => () =>
        arg12() >>> 0
    )(arg1.tk);
    return arg1;
  }
  function handleAction262() {
    function handleAction263() {
      value3.calledRun = true;
      !value10 && (handleAction5(), value14?.(value3), value3.onRuntimeInitialized?.());
    }
    handleAction263();
  }
  var value56 = await handleAction13();
  handleAction262();
  value2 = value16
    ? value3
    : new Promise((arg1, arg2) => {
        value14 = arg1;
        value15 = arg2;
      });
  return value2;
}

var vVe = _Ve;
var yVe = Object.freeze({
  Fill: 0,
  Stroke: 1,
  StrokeAndFill: 2,
});
var bVe = Object.freeze({
  Butt: 0,
  Round: 1,
  Square: 2,
});
var xVe = Object.freeze({
  Miter: 0,
  Round: 1,
  Bevel: 2,
});
var SVe = Object.freeze({
  Clamp: 0,
  Repeat: 1,
  Mirror: 2,
  Decal: 3,
});
var CVe = Object.freeze({
  TopLeft: 0,
  BottomLeft: 1,
});
var wVe = Object.freeze({
  RenderTarget: 1,
  TextureBinding: 2,
  View: 4,
  Blend: 8,
  MSAAEnable: 16,
  Vertex: 32,
  Stencil: 64,
  PixelStore: 128,
  Program: 256,
  FixedFunction: 512,
  Misc: 1024,
  All: 65535,
});
var TVe = Object.freeze({
  RGBA8: 32856,
  RGB8: 32849,
  RGBX8: 38586,
  BGRA8: 37793,
  RGB565: 36194,
  RGBA4: 32854,
  RGB10A2: 32857,
  SRGB8Alpha8: 35907,
  RGBA16: 32859,
  RGBA16F: 34842,
  R8: 33321,
  R16: 33322,
  R16F: 33325,
  RG8: 33323,
  RG16: 33324,
  RG16F: 33327,
  Alpha8: 32828,
  Luminance8: 32832,
  Luminance8Alpha8: 32837,
  Luminance16F: 34846,
});
var EVe = Object.freeze({
  Normal: 0,
  Solid: 1,
  Outer: 2,
  Inner: 3,
});
var DVe = Object.freeze({
  Red: 0,
  Green: 1,
  Blue: 2,
  Alpha: 3,
});
var OVe = Object.freeze({
  Translate: 0,
  Rotate: 1,
  Morph: 2,
});
var k3 = Object.freeze({
  UTF8: 0,
  UTF16: 1,
  UTF32: 2,
  GlyphID: 3,
});
var kVe = Object.freeze({
  Alias: 0,
  AntiAlias: 1,
  SubpixelAntiAlias: 2,
});
var AVe = Object.freeze({
  None: 0,
  Slight: 1,
  Normal: 2,
  Full: 3,
});
var A3 = Object.freeze({
  Difference: 0,
  Intersect: 1,
});
var jVe = Object.freeze({
  Triangles: 0,
  TrianglesStrip: 1,
  TriangleFan: 2,
});
var MVe = Object.freeze({
  Points: 0,
  Lines: 1,
  Polygon: 2,
});
var NVe = Object.freeze({
  Difference: 0,
  Intersect: 1,
  Union: 2,
  XOR: 3,
  ReverseDifference: 4,
});
var PVe = Object.freeze({
  Winding: 0,
  EvenOdd: 1,
});
var FVe = Object.freeze({
  Append: 0,
  Extend: 1,
});
var j3 = Object.freeze({
  CW: 0,
  CCW: 1,
});
var M3 = Object.freeze({
  SRGB: 0,
  SRGBLinear: 1,
  DisplayP3: 2,
  AdobeRGB: 3,
  None: 4,
});
var N3 = Object.freeze({
  Clear: 0,
  Src: 1,
  Dst: 2,
  SrcOver: 3,
  DstOver: 4,
  SrcIn: 5,
  DstIn: 6,
  SrcOut: 7,
  DstOut: 8,
  SrcATop: 9,
  DstATop: 10,
  Xor: 11,
  Plus: 12,
  Modulate: 13,
  Screen: 14,
  Overlay: 15,
  Darken: 16,
  Lighten: 17,
  ColorDodge: 18,
  ColorBurn: 19,
  HardLight: 20,
  SoftLight: 21,
  Difference: 22,
  Exclusion: 23,
  Multiply: 24,
  Hue: 25,
  Saturation: 26,
  Color: 27,
  Luminosity: 28,
});
var P3 = Object.freeze({
  Nearest: 0,
  Linear: 1,
});
var F3 = Object.freeze({
  None: 0,
  Nearest: 1,
  Linear: 2,
});
var IVe = Object.freeze({
  Left: 0,
  Right: 1,
  Center: 2,
  Justify: 3,
  Start: 4,
  End: 5,
});
var LVe = Object.freeze({
  RTL: 0,
  LTR: 1,
});
var I3 = Object.freeze({
  Upright: 0,
  Italic: 1,
  Oblique: 2,
});
var L3 = Object.freeze({
  Invisible: 0,
  Thin: 100,
  ExtraLight: 200,
  Light: 300,
  Normal: 400,
  Medium: 500,
  SemiBold: 600,
  Bold: 700,
  ExtraBold: 800,
  Black: 900,
  ExtraBlack: 1e3,
});
var R3 = Object.freeze({
  UltraCondensed: 1,
  ExtraCondensed: 2,
  Condensed: 3,
  SemiCondensed: 4,
  Normal: 5,
  SemiExpanded: 6,
  Expanded: 7,
  ExtraExpanded: 8,
  UltraExpanded: 9,
});
var z3 = Object.freeze({
  Unknown: 0,
  Alpha_8: 1,
  RGB_565: 2,
  ARGB_4444: 3,
  RGBA_8888: 4,
  RGB_888x: 5,
  BGRA_8888: 6,
  RGBA_1010102: 7,
  BGRA_1010102: 8,
  RGB_101010x: 9,
  BGR_101010x: 10,
  Gray_8: 14,
  RGBA_F16Norm: 15,
  RGBA_F16: 16,
  RGBA_F32: 18,
  R16_float: 21,
});
var B3 = Object.freeze({
  Unknown: 0,
  Opaque: 1,
  Premul: 2,
  Unpremul: 3,
});
var RVe = Object.freeze({
  PNG: 0,
  JPEG: 1,
  WEBP: 2,
});
var zVe = Object.freeze({
  Move: 0,
  Line: 1,
  Quad: 2,
  Conic: 3,
  Cubic: 4,
  Close: 5,
});
var BVe = Object.freeze({
  InitWithPrevious: 4,
  F16ColorType: 16,
});
var VVe = Object.freeze({
  U8: 0,
  F16: 1,
});
var HVe = Object.freeze({
  V100: 0,
  V300: 1,
});
var K;
var V3 = new Float32Array(9);
function H3(arg1) {
  if (arg1 != null)
    return arg1.length === 16
      ? ((V3[0] = arg1[0]),
        (V3[1] = arg1[1]),
        (V3[2] = arg1[3]),
        (V3[3] = arg1[4]),
        (V3[4] = arg1[5]),
        (V3[5] = arg1[7]),
        (V3[6] = arg1[12]),
        (V3[7] = arg1[13]),
        (V3[8] = arg1[15]),
        V3)
      : arg1;
}

var U3 = 0;
var W3 = new TextEncoder();
var G3 = new TextDecoder();
function K3(arg1) {
  if (arg1 == null || arg1.length === 0) return 0;
  let result = K.stackAlloc(arg1.length);
  K.HEAPU8.set(arg1, result);
  return result;
}

function UVe(arg1) {
  if (arg1 == null || arg1.length === 0) return 0;
  let result = K.stackAlloc(arg1.length * 4);
  K.HEAPU32.set(arg1, result >>> 2);
  return result;
}

function q3(arg1) {
  if (arg1 == null || arg1.length === 0) return 0;
  let result = K.stackAlloc(arg1.length * 4);
  K.HEAPF32.set(arg1, result >>> 2);
  return result;
}

function WVe(arg1) {
  let result = arg1.map((item) => W3.encode(item)),
    number = 0;
  for (let value3 of result) number += value3.length;
  let value = new Uint8Array(number),
    value2 = new Uint32Array(result.length),
    number2 = 0;
  for (let number3 = 0; number3 < result.length; number3++)
    (value.set(result[number3], number2),
      (value2[number3] = result[number3].length),
      (number2 += result[number3].length));
  return {
    buf: value,
    lengths: value2,
  };
}

function GVe(arg1, arg2) {
  return G3.decode(K.HEAPU8.subarray(arg1, arg1 + arg2));
}

function KVe(arg1, arg2, arg3, arg4) {
  let value = new Float32Array(4);
  value[0] = arg1;
  value[1] = arg2;
  value[2] = arg1 + arg3;
  value[3] = arg2 + arg4;
  return value;
}

function qVe(arg1, arg2, arg3, arg4) {
  let value = new Float32Array(4);
  value[0] = arg1;
  value[1] = arg2;
  value[2] = arg3;
  value[3] = arg4;
  return value;
}

function JVe(arg1, arg2, arg3) {
  let value = new Float32Array(12);
  value[0] = arg1[0];
  value[1] = arg1[1];
  value[2] = arg1[2];
  value[3] = arg1[3];
  value[4] = arg2;
  value[5] = arg3;
  value[6] = arg2;
  value[7] = arg3;
  value[8] = arg2;
  value[9] = arg3;
  value[10] = arg2;
  value[11] = arg3;
  return value;
}

var YVe = class value {
  constructor(arg1) {
    this.ptr = arg1 ?? K._pencil_paint_make();
  }
  setColor4f(arg1, arg2, arg3, arg4) {
    K._pencil_paint_set_color4f(this.ptr, arg1, arg2, arg3, arg4);
  }
  setColorComponents(arg1, arg2, arg3, arg4) {
    K._pencil_paint_set_color4f(this.ptr, arg1, arg2, arg3, arg4);
  }
  setColor(arg1) {
    K._pencil_paint_set_color4f(this.ptr, arg1[0], arg1[1], arg1[2], arg1.length > 3 ? arg1[3] : 1);
  }
  setColorInt(arg1) {
    K._pencil_paint_set_color_int(this.ptr, arg1);
  }
  setAlphaf(arg1) {
    K._pencil_paint_set_alphaf(this.ptr, arg1);
  }
  setAntiAlias(arg1) {
    K._pencil_paint_set_anti_alias(this.ptr, +!!arg1);
  }
  setDither(arg1) {
    K._pencil_paint_set_dither(this.ptr, +!!arg1);
  }
  setStyle(arg1) {
    K._pencil_paint_set_style(this.ptr, arg1);
  }
  setBlendMode(arg1) {
    K._pencil_paint_set_blend_mode(this.ptr, arg1);
  }
  setStrokeWidth(arg1) {
    K._pencil_paint_set_stroke_width(this.ptr, arg1);
  }
  setStrokeCap(arg1) {
    K._pencil_paint_set_stroke_cap(this.ptr, arg1);
  }
  setStrokeJoin(arg1) {
    K._pencil_paint_set_stroke_join(this.ptr, arg1);
  }
  setStrokeMiter(arg1) {
    K._pencil_paint_set_stroke_miter(this.ptr, arg1);
  }
  setShader(arg1) {
    K._pencil_paint_set_shader(this.ptr, arg1 ? arg1.ptr : 0);
  }
  setImageFilter(arg1) {
    K._pencil_paint_set_image_filter(this.ptr, arg1 ? arg1.ptr : 0);
  }
  setColorFilter(arg1) {
    K._pencil_paint_set_color_filter(this.ptr, arg1 ? arg1.ptr : 0);
  }
  setPathEffect(arg1) {
    K._pencil_paint_set_path_effect(this.ptr, arg1 ? arg1.ptr : 0);
  }
  setMaskFilter(arg1) {
    K._pencil_paint_set_mask_filter(this.ptr, arg1 ? arg1.ptr : 0);
  }
  setBlender(arg1) {
    K._pencil_paint_set_blender(this.ptr, arg1 ? arg1.ptr : 0);
  }
  getColor() {
    let value2 = U3;
    K._pencil_paint_get_color4f(this.ptr, value2);
    let value3 = value2 >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value3, value3 + 4));
  }
  getAlphaf() {
    return K._pencil_paint_get_alphaf(this.ptr);
  }
  getStyle() {
    return K._pencil_paint_get_style(this.ptr);
  }
  getBlendMode() {
    return K._pencil_paint_get_blend_mode(this.ptr);
  }
  getStrokeWidth() {
    return K._pencil_paint_get_stroke_width(this.ptr);
  }
  getStrokeCap() {
    return K._pencil_paint_get_stroke_cap(this.ptr);
  }
  getStrokeJoin() {
    return K._pencil_paint_get_stroke_join(this.ptr);
  }
  getStrokeMiter() {
    return K._pencil_paint_get_stroke_miter(this.ptr);
  }
  isAntiAlias() {
    return K._pencil_paint_get_anti_alias(this.ptr) !== 0;
  }
  copy() {
    return new value(K._pencil_paint_copy(this.ptr));
  }
  delete() {
    this.ptr &&= (K._pencil_paint_dispose(this.ptr), 0);
  }
};
var J3 = class value {
  constructor(arg1) {
    this.ptr = arg1 ?? K._pencil_path_make_empty();
  }
  static MakeFromSVGString(arg1) {
    let result = W3.encode(arg1),
      value2 = result.length,
      result2 = K._malloc(value2);
    K.HEAPU8.set(result, result2);
    let result3 = K._pencil_path_make_from_svg(result2, value2);
    K._free(result2);
    return result3 ? new value(result3) : void 0;
  }
  static MakeFromOp(arg1, arg2, arg3) {
    let result = K._pencil_path_make_from_op(arg1.ptr, arg2.ptr, arg3);
    return result ? new value(result) : void 0;
  }
  static MakeRect(arg1, value2 = j3.CW) {
    let value3 = U3;
    K.HEAPF32.set(arg1, value3 >>> 2);
    return new value(K._pencil_path_make_rect(value3, value2, 0));
  }
  static MakeOval(arg1, value2 = j3.CW, value3 = 1) {
    let value4 = U3;
    K.HEAPF32.set(arg1, value4 >>> 2);
    return new value(K._pencil_path_make_oval(value4, value2, value3));
  }
  static MakeCircle(arg1, arg2, arg3, value2 = j3.CW) {
    return new value(K._pencil_path_make_circle(arg1, arg2, arg3, value2));
  }
  static MakeRRect(arg1, value2 = j3.CW) {
    let value3 = U3;
    K.HEAPF32.set(arg1, value3 >>> 2);
    let value4 = value2 === j3.CCW ? 7 : 6;
    return new value(K._pencil_path_make_rrect(value3, value2, value4));
  }
  static MakeLine(arg1, arg2, arg3, arg4) {
    return new value(K._pencil_path_make_line(arg1, arg2, arg3, arg4));
  }
  static MakePolygon(arg1, arg2) {
    let result = K.stackSave(),
      result2 = q3(arg1),
      result3 = K._pencil_path_make_polygon(result2, arg1.length / 2, +!!arg2);
    K.stackRestore(result);
    return new value(result3);
  }
  copy() {
    return new value(K._pencil_path_copy(this.ptr));
  }
  makeTransformed(arg1) {
    let value2 = U3;
    K.HEAPF32.set(arg1, value2 >>> 2);
    return new value(K._pencil_path_make_transformed(this.ptr, value2));
  }
  makeStroked(arg1) {
    let value2 = arg1 ?? {},
      result = K._pencil_path_make_stroked(
        this.ptr,
        value2.width ?? 0,
        value2.miter_limit ?? 4,
        value2.join ?? xVe.Miter,
        value2.cap ?? bVe.Butt,
        value2.precision ?? 1,
      );
    return result ? new value(result) : void 0;
  }
  toSVGString() {
    let value2 = U3,
      value3 = K._pencil_path_to_svg(this.ptr, value2) >>> 0,
      value4 = K.HEAP32[value2 >>> 2],
      result = G3.decode(K.HEAPU8.subarray(value3, value3 + value4));
    K._free(value3);
    return result;
  }
  readSegments() {
    let value2 = U3,
      value3 = K._pencil_path_get_segments(this.ptr, value2) >>> 0,
      value4 = K.HEAP32[value2 >>> 2],
      value5 = value3 >>> 2,
      value6 = new Float32Array(K.HEAPF32.subarray(value5, value5 + value4));
    K._free(value3);
    return value6;
  }
  setFillType(arg1) {
    K._pencil_path_set_fill_type(this.ptr, arg1);
  }
  getFillType() {
    return K._pencil_path_get_fill_type(this.ptr);
  }
  contains(arg1, arg2) {
    return K._pencil_path_contains(this.ptr, arg1, arg2) !== 0;
  }
  computeTightBounds() {
    let value2 = U3;
    K._pencil_path_compute_tight_bounds(this.ptr, value2);
    let value3 = value2 >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value3, value3 + 4));
  }
  getBounds() {
    let value2 = U3;
    K._pencil_path_get_bounds(this.ptr, value2);
    let value3 = value2 >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value3, value3 + 4));
  }
  isRect() {
    let value2 = U3;
    if (K._pencil_path_is_rect(this.ptr, value2) === 0) return;
    let value3 = value2 >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value3, value3 + 4));
  }
  isOval() {
    let value2 = U3;
    if (K._pencil_path_is_oval(this.ptr, value2) === 0) return;
    let value3 = value2 >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value3, value3 + 4));
  }
  isRRect() {
    let value2 = U3;
    if (K._pencil_path_is_rrect(this.ptr, value2) === 0) return;
    let value3 = value2 >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value3, value3 + 12));
  }
  isEmpty() {
    return K._pencil_path_is_empty(this.ptr) !== 0;
  }
  countPoints() {
    return K._pencil_path_count_points(this.ptr);
  }
  getPoint(arg1) {
    let value2 = U3;
    K._pencil_path_get_point(this.ptr, arg1, value2);
    let value3 = value2 >>> 2;
    return [K.HEAPF32[value3], K.HEAPF32[value3 + 1]];
  }
  getGenerationID() {
    return K._pencil_path_get_generation_id(this.ptr);
  }
  simplify() {
    let result = K._pencil_path_simplify(this.ptr);
    return result ? new value(result) : void 0;
  }
  trim(arg1, arg2, value2 = false) {
    let result = K._pencil_path_trim(this.ptr, arg1, arg2, +!!value2);
    return result ? new value(result) : void 0;
  }
  makeAsWinding() {
    let result = K._pencil_path_make_as_winding(this.ptr);
    return result ? new value(result) : void 0;
  }
  makeDashed(arg1, arg2, arg3) {
    let result = K._pencil_path_make_dashed(this.ptr, arg1, arg2, arg3);
    return result ? new value(result) : void 0;
  }
  setIsVolatile(arg1) {
    K._pencil_path_set_is_volatile(this.ptr, +!!arg1);
  }
  isVolatile() {
    return K._pencil_path_is_volatile(this.ptr) !== 0;
  }
  equals(arg1) {
    return K._pencil_path_equals(this.ptr, arg1.ptr) !== 0;
  }
  delete() {
    this.ptr &&= (K._pencil_path_dispose(this.ptr), 0);
  }
  writeToMemory() {
    let value2 = U3,
      value3 = K._pencil_path_write_to_memory(this.ptr, value2) >>> 0,
      value4 = K.HEAP32[value2 >>> 2],
      value5 = new Uint8Array(K.HEAPU8.subarray(value3, value3 + value4));
    K._free(value3);
    return value5;
  }
};
J3.AddMode = FVe;
var XVe = class {
  constructor() {
    this.ptr = K._pencil_path_builder_make();
  }
  moveTo(arg1, arg2) {
    K._pencil_path_builder_move_to(this.ptr, arg1, arg2);
    return this;
  }
  lineTo(arg1, arg2) {
    K._pencil_path_builder_line_to(this.ptr, arg1, arg2);
    return this;
  }
  quadTo(arg1, arg2, arg3, arg4) {
    K._pencil_path_builder_quad_to(this.ptr, arg1, arg2, arg3, arg4);
    return this;
  }
  cubicTo(arg1, arg2, arg3, arg4, arg5, arg6) {
    K._pencil_path_builder_cubic_to(this.ptr, arg1, arg2, arg3, arg4, arg5, arg6);
    return this;
  }
  close() {
    K._pencil_path_builder_close(this.ptr);
    return this;
  }
  addRect(arg1, value = false) {
    let value2 = U3,
      value3 = value2 >>> 2;
    K.HEAPF32.set(arg1, value3);
    K._pencil_path_builder_add_rect(this.ptr, value2, +!!value, 0);
    return this;
  }
  addOval(arg1, value = false, value2 = 1) {
    let value3 = U3,
      value4 = value3 >>> 2;
    K.HEAPF32.set(arg1, value4);
    K._pencil_path_builder_add_oval(this.ptr, value3, +!!value, value2);
    return this;
  }
  addRRect(arg1, value = false) {
    let value2 = U3;
    K.HEAPF32.set(arg1, value2 >>> 2);
    K._pencil_path_builder_add_rrect(this.ptr, value2, +!!value, value ? 7 : 6);
    return this;
  }
  addArc(arg1, arg2, arg3) {
    let value = U3,
      value2 = value >>> 2;
    K.HEAPF32.set(arg1, value2);
    K._pencil_path_builder_add_arc(this.ptr, value, arg2, arg3);
    return this;
  }
  arcToOval(arg1, arg2, arg3, arg4) {
    let value = U3,
      value2 = value >>> 2;
    K.HEAPF32.set(arg1, value2);
    K._pencil_path_builder_arc_to_oval(this.ptr, value, arg2, arg3, +!!arg4);
    return this;
  }
  conicTo(arg1, arg2, arg3, arg4, arg5) {
    K._pencil_path_builder_conic_to(this.ptr, arg1, arg2, arg3, arg4, arg5);
    return this;
  }
  offset(arg1, arg2) {
    K._pencil_path_builder_offset(this.ptr, arg1, arg2);
    return this;
  }
  setFillType(arg1) {
    K._pencil_path_builder_set_fill_type(this.ptr, arg1);
    return this;
  }
  addPath(arg1, value = FVe.Append) {
    K._pencil_path_builder_add_path(this.ptr, arg1.ptr, value);
    return this;
  }
  rMoveTo(arg1, arg2) {
    K._pencil_path_builder_r_move_to(this.ptr, arg1, arg2);
    return this;
  }
  rLineTo(arg1, arg2) {
    K._pencil_path_builder_r_line_to(this.ptr, arg1, arg2);
    return this;
  }
  rQuadTo(arg1, arg2, arg3, arg4) {
    K._pencil_path_builder_r_quad_to(this.ptr, arg1, arg2, arg3, arg4);
    return this;
  }
  rCubicTo(arg1, arg2, arg3, arg4, arg5, arg6) {
    K._pencil_path_builder_r_cubic_to(this.ptr, arg1, arg2, arg3, arg4, arg5, arg6);
    return this;
  }
  rConicTo(arg1, arg2, arg3, arg4, arg5) {
    K._pencil_path_builder_r_conic_to(this.ptr, arg1, arg2, arg3, arg4, arg5);
    return this;
  }
  addCircle(arg1, arg2, arg3, value = false) {
    K._pencil_path_builder_add_circle(this.ptr, arg1, arg2, arg3, +!!value);
    return this;
  }
  addPolygon(arg1, arg2) {
    let result = K.stackSave(),
      result2 = q3(arg1);
    K._pencil_path_builder_add_polygon(this.ptr, result2, arg1.length / 2, +!!arg2);
    K.stackRestore(result);
    return this;
  }
  arcToRotated(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    K._pencil_path_builder_arc_to_rotated(this.ptr, arg1, arg2, arg3, +!!arg4, +!!arg5, arg6, arg7);
    return this;
  }
  arcToTangent(arg1, arg2, arg3, arg4, arg5) {
    K._pencil_path_builder_arc_to_tangent(this.ptr, arg1, arg2, arg3, arg4, arg5);
    return this;
  }
  rArcTo(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    K._pencil_path_builder_r_arc_to(this.ptr, arg1, arg2, arg3, +!!arg4, +!!arg5, arg6, arg7);
    return this;
  }
  snapshot() {
    return new J3(K._pencil_path_builder_snapshot(this.ptr));
  }
  reset() {
    K._pencil_path_builder_reset(this.ptr);
    return this;
  }
  detach() {
    return new J3(K._pencil_path_builder_detach(this.ptr));
  }
  detachAndDelete() {
    let result = this.detach();
    this.delete();
    return result;
  }
  countPoints() {
    return K._pencil_path_builder_count_points(this.ptr);
  }
  isEmpty() {
    return K._pencil_path_builder_is_empty(this.ptr) !== 0;
  }
  getBounds() {
    let value = U3;
    K._pencil_path_builder_compute_bounds(this.ptr, value);
    let value2 = value >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value2, value2 + 4));
  }
  contains(arg1, arg2) {
    let result = this.snapshot(),
      result2 = result.contains(arg1, arg2);
    result.delete();
    return result2;
  }
  delete() {
    this.ptr &&= (K._pencil_path_builder_dispose(this.ptr), 0);
  }
};
function Y3(arg1, arg2, arg3) {
  let result = q3(arg1),
    value = arg1.length / 4,
    value2 = arg2 != null && arg2.length > 0 ? q3(arg2) : 0,
    result2 = H3(arg3);
  return {
    colorsPtr: result,
    colorCount: value,
    posPtr: value2,
    lmPtr: result2 != null && result2.length > 0 ? q3(result2) : 0,
  };
}

var X3 = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeColor(arg1, value2 = M3.SRGB) {
    let value3 = U3;
    K.HEAPF32.set(arg1, value3 >>> 2);
    let result = K._pencil_shader_make_color(value3, value2);
    return new value(result);
  }
  static MakeLinearGradient(arg1, arg2, arg3, arg4, arg5, value2 = void 0, value3 = 0) {
    let result = K.stackSave(),
      result2 = Y3(arg3, arg4, value2),
      result3 = K._pencil_shader_make_linear_gradient(
        arg1[0],
        arg1[1],
        arg2[0],
        arg2[1],
        result2.colorsPtr,
        result2.colorCount,
        result2.posPtr,
        arg5,
        result2.lmPtr,
        value3,
      );
    K.stackRestore(result);
    return new value(result3);
  }
  static MakeRadialGradient(arg1, arg2, arg3, arg4, arg5, value2 = void 0, value3 = 0) {
    let result = K.stackSave(),
      result2 = Y3(arg3, arg4, value2),
      result3 = K._pencil_shader_make_radial_gradient(
        arg1[0],
        arg1[1],
        arg2,
        result2.colorsPtr,
        result2.colorCount,
        result2.posPtr,
        arg5,
        result2.lmPtr,
        value3,
      );
    K.stackRestore(result);
    return new value(result3);
  }
  static MakeSweepGradient(
    arg1,
    arg2,
    arg3,
    arg4,
    arg5,
    value2 = void 0,
    value3 = 0,
    value4 = 0,
    value5 = 360,
  ) {
    let result = K.stackSave(),
      result2 = Y3(arg3, arg4, value2),
      result3 = K._pencil_shader_make_sweep_gradient(
        arg1,
        arg2,
        result2.colorsPtr,
        result2.colorCount,
        result2.posPtr,
        arg5,
        result2.lmPtr,
        value4,
        value5,
        value3,
      );
    K.stackRestore(result);
    return new value(result3);
  }
  static MakeTwoPointConicalGradient(
    arg1,
    arg2,
    arg3,
    arg4,
    arg5,
    arg6,
    arg7,
    value2 = void 0,
    value3 = 0,
  ) {
    let result = K.stackSave(),
      result2 = Y3(arg5, arg6, value2),
      result3 = K._pencil_shader_make_two_point_conical_gradient(
        arg1[0],
        arg1[1],
        arg2,
        arg3[0],
        arg3[1],
        arg4,
        result2.colorsPtr,
        result2.colorCount,
        result2.posPtr,
        arg7,
        result2.lmPtr,
        value3,
      );
    K.stackRestore(result);
    return new value(result3);
  }
  static MakeBlend(arg1, arg2, arg3) {
    let result = K._pencil_shader_make_blend(arg1, arg2.ptr, arg3.ptr);
    return new value(result);
  }
  static MakeFractalNoise(arg1, arg2, arg3, arg4, value2 = 0, value3 = 0) {
    let result = K._pencil_shader_make_fractal_noise(arg1, arg2, arg3, arg4, value2, value3);
    return new value(result);
  }
  static MakeTurbulence(arg1, arg2, arg3, arg4, value2 = 0, value3 = 0) {
    let result = K._pencil_shader_make_turbulence(arg1, arg2, arg3, arg4, value2, value3);
    return new value(result);
  }
  delete() {
    this.ptr &&= (K._pencil_shader_dispose(this.ptr), 0);
  }
  makeWithLocalMatrix(arg1) {
    let result = K.stackSave(),
      result2 = K._pencil_shader_make_with_local_matrix(this.ptr, q3(H3(arg1)));
    K.stackRestore(result);
    return new value(result2);
  }
};
var ZVe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeBlur(arg1, arg2, arg3, arg4) {
    let result = K._pencil_image_filter_make_blur(arg1, arg2, arg3, arg4 ? arg4.ptr : 0);
    return new value(result);
  }
  static MakeDropShadow(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = K._pencil_image_filter_make_drop_shadow(
      arg1,
      arg2,
      arg3,
      arg4,
      arg5[0],
      arg5[1],
      arg5[2],
      arg5[3],
      arg6 ? arg6.ptr : 0,
    );
    return new value(result);
  }
  static MakeDropShadowOnly(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = K._pencil_image_filter_make_drop_shadow_only(
      arg1,
      arg2,
      arg3,
      arg4,
      arg5[0],
      arg5[1],
      arg5[2],
      arg5[3],
      arg6 ? arg6.ptr : 0,
    );
    return new value(result);
  }
  static MakeColorFilter(arg1, arg2) {
    let result = K._pencil_image_filter_make_color_filter(arg1.ptr, arg2 ? arg2.ptr : 0);
    return new value(result);
  }
  static MakeCompose(arg1, arg2) {
    let result = K._pencil_image_filter_make_compose(arg1.ptr, arg2.ptr);
    return new value(result);
  }
  static MakeOffset(arg1, arg2, arg3) {
    let result = K._pencil_image_filter_make_offset(arg1, arg2, arg3 ? arg3.ptr : 0);
    return new value(result);
  }
  static MakeMatrix(arg1, value2 = P3.Nearest, value3 = F3.None, arg4) {
    let value4 = U3;
    K.HEAPF32.set(arg1, value4 >>> 2);
    let result = K._pencil_image_filter_make_matrix(value4, value2, value3, arg4 ? arg4.ptr : 0);
    return new value(result);
  }
  static MakeBlend(arg1, arg2, arg3) {
    let result = K._pencil_image_filter_make_blend(arg1, arg2 ? arg2.ptr : 0, arg3 ? arg3.ptr : 0);
    return new value(result);
  }
  static MakeErode(arg1, arg2, arg3) {
    let result = K._pencil_image_filter_make_erode(arg1, arg2, arg3 ? arg3.ptr : 0);
    return new value(result);
  }
  static MakeDilate(arg1, arg2, arg3) {
    let result = K._pencil_image_filter_make_dilate(arg1, arg2, arg3 ? arg3.ptr : 0);
    return new value(result);
  }
  static MakeShader(arg1) {
    let result = K._pencil_image_filter_make_shader(arg1.ptr);
    return new value(result);
  }
  static MakeImage(arg1, arg2, arg3, arg4) {
    let value2 = arg2?.filter ?? P3.Nearest,
      value3 = arg2?.mipmap ?? F3.None,
      result = K.stackSave(),
      number = 0,
      number2 = 0;
    if (arg3 != null) {
      number = K.stackAlloc(16);
      let value4 = number >>> 2;
      K.HEAPF32.set(arg3, value4);
    }
    if (arg4 != null) {
      number2 = K.stackAlloc(16);
      let value4 = number2 >>> 2;
      K.HEAPF32.set(arg4, value4);
    }
    let result2 = K._pencil_image_filter_make_image(arg1.ptr, value2, value3, number, number2);
    K.stackRestore(result);
    return new value(result2);
  }
  static MakeDisplacementMap(arg1, arg2, arg3, arg4, arg5) {
    let result = K._pencil_image_filter_make_displacement_map(
      arg1,
      arg2,
      arg3,
      arg4 ? arg4.ptr : 0,
      arg5 ? arg5.ptr : 0,
    );
    return new value(result);
  }
  getOutputBounds(arg1, arg2) {
    let result = K.stackSave(),
      result2 = K.stackAlloc(16),
      value2 = result2 >>> 2;
    K.HEAPF32.set(arg1, value2);
    let number = 0;
    if (arg2) {
      let result4 = H3(arg2);
      result4 &&
        result4.length >= 9 &&
        ((number = K.stackAlloc(36)), K.HEAPF32.set(result4, number >>> 2));
    }
    let result3 = K.stackAlloc(16);
    K._pencil_image_filter_get_output_bounds(this.ptr, result2, number, result3);
    let value3 = result3 >>> 2,
      value4 = new Int32Array(K.HEAP32.subarray(value3, value3 + 4));
    K.stackRestore(result);
    return value4;
  }
  delete() {
    this.ptr &&= (K._pencil_image_filter_dispose(this.ptr), 0);
  }
};
var QVe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeBlur(arg1, arg2, value2 = true) {
    let result = K._pencil_mask_filter_make_blur(arg1, arg2, +!!value2);
    return new value(result);
  }
  delete() {
    this.ptr &&= (K._pencil_mask_filter_dispose(this.ptr), 0);
  }
};
var $Ve = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static Mode(arg1) {
    let result = K._pencil_blender_make_mode(arg1);
    return new value(result);
  }
  delete() {
    this.ptr &&= (K._pencil_blender_dispose(this.ptr), 0);
  }
};
var eHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeDash(arg1, value2 = 0) {
    let result = K.stackSave(),
      result2 = q3(arg1),
      result3 = K._pencil_path_effect_make_dash(result2, arg1.length, value2);
    K.stackRestore(result);
    return new value(result3);
  }
  static MakeCorner(arg1) {
    let result = K._pencil_path_effect_make_corner(arg1);
    return new value(result);
  }
  static MakeDiscrete(arg1, arg2, arg3) {
    let result = K._pencil_path_effect_make_discrete(arg1, arg2, arg3 >>> 0);
    return new value(result);
  }
  static MakeCompose(arg1, arg2) {
    let result = K._pencil_path_effect_make_compose(arg1.ptr, arg2.ptr);
    return new value(result);
  }
  static MakeSum(arg1, arg2) {
    let result = K._pencil_path_effect_make_sum(arg1.ptr, arg2.ptr);
    return new value(result);
  }
  static MakePath1D(arg1, arg2, arg3, arg4) {
    let result = K._pencil_path_effect_make_path1d(arg1.ptr, arg2, arg3, arg4);
    return new value(result);
  }
  static MakeLine2D(arg1, arg2) {
    let result = H3(arg2);
    if (result == null || result.length < 9)
      throw Error(`MakeLine2D: matrix must be a 3x3 or 4x4 matrix`);
    let value2 = U3;
    K.HEAPF32.set(result, value2 >>> 2);
    let result2 = K._pencil_path_effect_make_line2d(arg1, value2);
    return new value(result2);
  }
  static MakePath2D(arg1, arg2) {
    let result = H3(arg1);
    if (result == null || result.length < 9)
      throw Error(`MakePath2D: matrix must be a 3x3 or 4x4 matrix`);
    let value2 = U3;
    K.HEAPF32.set(result, value2 >>> 2);
    let result2 = K._pencil_path_effect_make_path2d(value2, arg2.ptr);
    return new value(result2);
  }
  delete() {
    this.ptr &&= (K._pencil_path_effect_dispose(this.ptr), 0);
  }
};
var tHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeMatrix(arg1) {
    let value2 = U3;
    K.HEAPF32.set(arg1, value2 >>> 2);
    let result = K._pencil_color_filter_make_matrix(value2);
    return new value(result);
  }
  static MakeBlend(arg1, arg2) {
    let result = K._pencil_color_filter_make_blend(arg1[0], arg1[1], arg1[2], arg1[3], arg2);
    return new value(result);
  }
  static MakeCompose(arg1, arg2) {
    let result = K._pencil_color_filter_make_compose(arg1.ptr, arg2.ptr);
    return new value(result);
  }
  static MakeLerp(arg1, arg2, arg3) {
    let result = K._pencil_color_filter_make_lerp(arg1, arg2.ptr, arg3.ptr);
    return new value(result);
  }
  static MakeLinearToSRGB() {
    return new value(K._pencil_color_filter_make_linear_to_srgb());
  }
  static MakeSRGBToLinear() {
    return new value(K._pencil_color_filter_make_srgb_to_linear());
  }
  static MakeLuma() {
    return new value(K._pencil_color_filter_make_luma());
  }
  delete() {
    this.ptr &&= (K._pencil_color_filter_dispose(this.ptr), 0);
  }
};
var nHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeVertices(arg1, arg2, arg3, arg4, arg5) {
    let value2 = arg2.length / 2,
      value3 = arg3 ? arg3.length : 0,
      value4 = arg4 ? arg4.length : 0,
      value5 = arg5 ? arg5.length : 0,
      value6 = (arg2.length + value3) * 4,
      value7 = value4 * 4,
      value8 = value5 * 2,
      value9 = value6 + value7 + value8,
      result = K._malloc(value9),
      value10 = result,
      value11 = value10;
    K.HEAPF32.set(arg2, value10 >>> 2);
    value10 += arg2.length * 4;
    let number = 0;
    arg3 && ((number = value10), K.HEAPF32.set(arg3, value10 >>> 2), (value10 += value3 * 4));
    let number2 = 0;
    arg4 && ((number2 = value10), K.HEAPU32.set(arg4, value10 >>> 2), (value10 += value4 * 4));
    let number3 = 0;
    arg5 && ((number3 = value10), K.HEAPU16.set(arg5, value10 >>> 1));
    let result2 = K._pencil_vertices_make(arg1, value2, value11, number, number2, value5, number3);
    K._free(result);
    return new value(result2);
  }
  bounds() {
    let value2 = U3;
    K._pencil_vertices_bounds(this.ptr, value2);
    let value3 = value2 >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value3, value3 + 4));
  }
  uniqueID() {
    return K._pencil_vertices_unique_id(this.ptr) >>> 0;
  }
  delete() {
    this.ptr &&= (K._pencil_vertices_dispose(this.ptr), 0);
  }
};
var rHe = class {
  constructor(arg1) {
    this.ptr = arg1;
  }
  length() {
    return K._pencil_contour_measure_length(this.ptr);
  }
  isClosed() {
    return K._pencil_contour_measure_is_closed(this.ptr) !== 0;
  }
  getPosTan(arg1) {
    let value = U3;
    if (!K._pencil_contour_measure_get_pos_tan(this.ptr, arg1, value)) return;
    let value2 = value >>> 2;
    return [K.HEAPF32[value2], K.HEAPF32[value2 + 1], K.HEAPF32[value2 + 2], K.HEAPF32[value2 + 3]];
  }
  getSegment(arg1, arg2, arg3) {
    let result = K._pencil_contour_measure_get_segment(this.ptr, arg1, arg2, +!!arg3);
    return result ? new J3(result) : void 0;
  }
  delete() {
    this.ptr &&= (K._pencil_contour_measure_dispose(this.ptr), 0);
  }
};
var iHe = class {
  constructor(arg1, arg2, value = 1) {
    this.ptr = K._pencil_contour_measure_iter_make(arg1.ptr, +!!arg2, value);
  }
  next() {
    let result = K._pencil_contour_measure_iter_next(this.ptr);
    return result ? new rHe(result) : void 0;
  }
  delete() {
    this.ptr &&= (K._pencil_contour_measure_iter_dispose(this.ptr), 0);
  }
};
var Z3 = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  width() {
    return K._pencil_image_width(this.ptr);
  }
  height() {
    return K._pencil_image_height(this.ptr);
  }
  getImageInfo() {
    let value2 = U3;
    K._pencil_image_get_image_info(this.ptr, value2);
    let value3 = value2 >>> 2;
    return {
      width: K.HEAP32[value3],
      height: K.HEAP32[value3 + 1],
      colorType: K.HEAP32[value3 + 2],
      alphaType: K.HEAP32[value3 + 3],
    };
  }
  getUniqueID() {
    return K._pencil_image_get_unique_id(this.ptr);
  }
  makeCopyWithDefaultMipmaps() {
    let result = K._pencil_image_make_copy_with_default_mipmaps(this.ptr);
    return new value(result);
  }
  getColorSpace() {
    return M3.SRGB;
  }
  makeShader(arg1, arg2, value2 = P3.Nearest, value3 = F3.None, value4 = void 0) {
    let result = H3(value4),
      number = 0;
    if (result != null && result.length > 0) {
      let value5 = U3;
      K.HEAPF32.set(result, value5 >>> 2);
      number = value5;
    }
    return new X3(K._pencil_image_make_shader(this.ptr, arg1, arg2, value2, value3, number));
  }
  makeShaderOptions(arg1, arg2, value2 = P3.Nearest, value3 = F3.None, value4 = void 0) {
    return this.makeShader(arg1, arg2, value2, value3, value4);
  }
  makeShaderCubic(arg1, arg2, arg3, arg4, value2 = void 0) {
    let result = H3(value2),
      number = 0;
    if (result != null && result.length > 0) {
      let value3 = U3;
      K.HEAPF32.set(result, value3 >>> 2);
      number = value3;
    }
    return new X3(K._pencil_image_make_shader_cubic(this.ptr, arg1, arg2, arg3, arg4, number));
  }
  encodeToBytes(arg1, value2 = RVe.PNG, value3 = 95) {
    let value4 = U3,
      value5 =
        K._pencil_image_encode_to_bytes(
          arg1 == null ? 0 : arg1.ptr,
          this.ptr,
          value2,
          value3,
          value4,
        ) >>> 0;
    if (!value5) return;
    let value6 = K.HEAP32[value4 >>> 2],
      value7 = new Uint8Array(K.HEAPU8.subarray(value5, value5 + value6));
    K._free(value5);
    return value7;
  }
  readPixels(arg1, arg2, arg3) {
    let value2 = U3,
      value3 =
        K._pencil_image_read_pixels(
          this.ptr,
          arg1,
          arg2,
          arg3.width,
          arg3.height,
          arg3.colorType,
          arg3.alphaType,
          arg3.colorSpace ?? M3.SRGB,
          value2,
        ) >>> 0;
    if (!value3) return;
    let value4 = K.HEAP32[value2 >>> 2],
      value5 = new Uint8Array(K.HEAPU8.subarray(value3, value3 + value4));
    K._free(value3);
    return value5;
  }
  reinterpretColorSpace(arg1) {
    let result = K._pencil_image_reinterpret_color_space(this.ptr, arg1);
    return new value(result);
  }
  delete() {
    this.ptr &&= (K._pencil_image_dispose(this.ptr), 0);
  }
};
var aHe = class {
  static deferredFromEncodedData(arg1, value = B3.Unknown) {
    let value2 = arg1 instanceof ArrayBuffer ? new Uint8Array(arg1) : arg1,
      value3 = value2.length,
      result = K._malloc(value3);
    if (result === 0) throw Error(`Out of memory allocating ${value3} bytes for an image`);
    K.HEAPU8.set(value2, result);
    let result2 = K._pencil_images_deferred_from_encoded_data(result, value3, value);
    return result2 ? new Z3(result2) : void 0;
  }
  static deferredFromPicture(
    arg1,
    arg2,
    arg3,
    value = void 0,
    value2 = void 0,
    value3 = VVe.U8,
    value4 = M3.SRGB,
  ) {
    let result = K.stackSave(),
      result2 = H3(value),
      number = 0;
    result2 != null &&
      result2.length === 9 &&
      ((number = K.stackAlloc(36)), K.HEAPF32.set(result2, number >>> 2));
    let result3 = K._pencil_images_deferred_from_picture(
      arg1.ptr,
      arg2,
      arg3,
      number,
      value2,
      value3,
      value4,
    );
    K.stackRestore(result);
    return new Z3(result3);
  }
};
var oHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static Make(arg1, arg2) {
    return value.MakeForShader(arg1, arg2);
  }
  static MakeForShader(arg1, arg2) {
    return value._make(`_pencil_runtime_effect_make_for_shader`, arg1, arg2);
  }
  static MakeForColorFilter(arg1, arg2) {
    return value._make(`_pencil_runtime_effect_make_for_color_filter`, arg1, arg2);
  }
  static MakeForBlender(arg1, arg2) {
    return value._make(`_pencil_runtime_effect_make_for_blender`, arg1, arg2);
  }
  static _make(arg1, arg2, arg3) {
    let result = W3.encode(arg2),
      value2 = result.length,
      result2 = K._malloc(value2);
    K.HEAPU8.set(result, result2);
    let value3 = U3,
      result3 = K[arg1](
        result2,
        value2,
        arg3?.allowPrivateAccess === true,
        arg3?.maxVersionAllowed ?? HVe.V100,
        value3,
        value3 + 4,
      );
    if ((K._free(result2), result3))
      return {
        effect: new value(result3),
      };
    let value4 = K.HEAPU32[value3 >>> 2],
      value5 = K.HEAP32[(value3 + 4) >>> 2];
    if (!value4) return {};
    let result4 = GVe(value4, value5);
    K._free(value4);
    return {
      error: result4,
    };
  }
  getUniformCount() {
    return K._pencil_runtime_effect_uniform_count(this.ptr);
  }
  getUniformSize() {
    return K._pencil_runtime_effect_uniform_size(this.ptr);
  }
  getUniform(arg1) {
    let value2 = U3,
      value3 = K._pencil_runtime_effect_uniform_at(this.ptr, arg1, value2) >>> 0;
    if (!value3) return;
    let value4 = value2 >>> 2,
      value5 = K.HEAP32[value4 + 2];
    return {
      type: K.HEAP32[value4],
      count: K.HEAP32[value4 + 1],
      offset: value5,
      flags: K.HEAP32[value4 + 3],
      name: GVe(value3, K.HEAP32[value4 + 4]),
      isArray: K.HEAP32[value4 + 5] !== 0,
      isColor: K.HEAP32[value4 + 6] !== 0,
      columns: K.HEAP32[value4 + 7],
      rows: K.HEAP32[value4 + 8],
      slot: value5 >>> 2,
      isInteger: K.HEAP32[value4 + 9] !== 0,
    };
  }
  makeShader(arg1, value2 = void 0) {
    return this._makeShader(arg1, [], value2);
  }
  makeShaderWithChildren(arg1, value2 = [], value3 = void 0) {
    return this._makeShader(arg1, value2, value3);
  }
  _makeShader(arg1, arg2, arg3) {
    let result = K.stackSave(),
      value2 = arg1 instanceof Uint8Array ? K3(arg1) : q3(arg1),
      value3 = arg1 == null ? 0 : arg1 instanceof Uint8Array ? arg1.length : arg1.length * 4,
      number = 0;
    if (arg2.length > 0) {
      number = K.stackAlloc(arg2.length * 4);
      let value4 = number >>> 2;
      for (let number3 = 0; number3 < arg2.length; number3++)
        K.HEAPU32[value4 + number3] = arg2[number3] ? arg2[number3].ptr : 0;
    }
    let result2 = H3(arg3),
      number2 = 0;
    result2 != null &&
      result2.length === 9 &&
      ((number2 = K.stackAlloc(36)), K.HEAPF32.set(result2, number2 >>> 2));
    let result3 = K._pencil_runtime_effect_make_shader(
      this.ptr,
      value2,
      value3,
      number,
      arg2.length,
      number2,
    );
    K.stackRestore(result);
    return new X3(result3);
  }
  makeColorFilter(arg1) {
    let result = K.stackSave(),
      value2 = arg1 instanceof Uint8Array ? K3(arg1) : q3(arg1),
      value3 = arg1 == null ? 0 : arg1 instanceof Uint8Array ? arg1.length : arg1.length * 4,
      result2 = K._pencil_runtime_effect_make_color_filter(this.ptr, value2, value3);
    K.stackRestore(result);
    return new tHe(result2);
  }
  makeBlender(arg1) {
    let result = K.stackSave(),
      value2 = arg1 instanceof Uint8Array ? K3(arg1) : q3(arg1),
      value3 = arg1 == null ? 0 : arg1 instanceof Uint8Array ? arg1.length : arg1.length * 4,
      result2 = K._pencil_runtime_effect_make_blender(this.ptr, value2, value3);
    K.stackRestore(result);
    return new $Ve(result2);
  }
  delete() {
    this.ptr &&= (K._pencil_runtime_effect_dispose(this.ptr), 0);
  }
};
var sHe = new Map();
function cHe(arg1, arg2, arg3) {
  let result = sHe.get(arg1);
  if (result == null) throw Error(`Unknown write stream ${arg1}`);
  let value = arg2 >>> 0;
  result(K.HEAPU8.slice(value, value + arg3));
}

var lHe = class {
  constructor(arg1) {
    if (((this.ptr = K._pencil_pdf_make_document()), this.ptr === 0))
      throw Error(`Failed to create a PDF document`);
    sHe.set(this.ptr, arg1);
  }
  beginPage(arg1, arg2) {
    return new $3(K._pencil_pdf_begin_page(this.ptr, arg1, arg2));
  }
  endPage() {
    K._pencil_pdf_end_page(this.ptr);
  }
  close() {
    K._pencil_pdf_close(this.ptr);
  }
  delete() {
    this.ptr &&= (K._pencil_pdf_dispose(this.ptr), sHe.delete(this.ptr), 0);
  }
};
var uHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeFromData(arg1) {
    let value2 = arg1 instanceof ArrayBuffer ? new Uint8Array(arg1) : arg1,
      value3 = value2.length,
      result = K._malloc(value3);
    K.HEAPU8.set(value2, result);
    let result2 = K._pencil_typeface_make_from_data(result, value3);
    K._free(result);
    return result2 ? new value(result2) : void 0;
  }
  getFamilyName() {
    let value2 = U3,
      value3 = K._pencil_typeface_get_family_name(this.ptr, value2) >>> 0,
      value4 = K.HEAP32[value2 >>> 2],
      result = G3.decode(K.HEAPU8.subarray(value3, value3 + value4));
    K._free(value3);
    return result;
  }
  fontStyle() {
    let value2 = U3;
    K._pencil_typeface_get_font_style(this.ptr, value2);
    let value3 = value2 >>> 2;
    return {
      weight: K.HEAP32[value3],
      width: K.HEAP32[value3 + 1],
      slant: K.HEAP32[value3 + 2],
    };
  }
  getVariationDesignParameters() {
    let result = K._pencil_typeface_get_variation_design_parameters_count(this.ptr);
    if (result <= 0) return [];
    let result2 = K._malloc(result * 5 * 4),
      result3 = K._pencil_typeface_get_variation_design_parameters(this.ptr, result, result2),
      items = [];
    for (let number = 0; number < result3; number++) {
      let value2 = (result2 >>> 2) + number * 5;
      items.push({
        tag: K.HEAPU32[value2],
        min: K.HEAPF32[value2 + 1],
        def: K.HEAPF32[value2 + 2],
        max: K.HEAPF32[value2 + 3],
        isHidden: K.HEAPF32[value2 + 4] !== 0,
      });
    }
    K._free(result2);
    return items;
  }
  delete() {
    this.ptr &&= (K._pencil_typeface_dispose(this.ptr), 0);
  }
};
var dHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeEmpty() {
    return new value(K._pencil_font_mgr_make_empty());
  }
  static FromData(...value2) {
    if (value2.length === 0) return;
    let items = [],
      items2 = [];
    for (let value5 of value2) {
      let value6 = value5 instanceof ArrayBuffer ? new Uint8Array(value5) : value5,
        result5 = K._malloc(value6.length);
      K.HEAPU8.set(value6, result5);
      items.push(result5);
      items2.push(value6.length);
    }
    let result = K.stackSave(),
      result2 = K.stackAlloc(value2.length * 4),
      result3 = K.stackAlloc(value2.length * 4),
      value3 = result2 >>> 2,
      value4 = result3 >>> 2;
    for (let number = 0; number < value2.length; number++)
      ((K.HEAPU32[value3 + number] = items[number]), (K.HEAP32[value4 + number] = items2[number]));
    let result4 = K._pencil_font_mgr_make_from_data(result2, result3, value2.length);
    K.stackRestore(result);
    for (let value5 of items) K._free(value5);
    return result4 ? new value(result4) : void 0;
  }
  countFamilies() {
    return K._pencil_font_mgr_count_families(this.ptr);
  }
  getFamilyName(arg1) {
    let value2 = U3,
      value3 = K._pencil_font_mgr_get_family_name(this.ptr, arg1, value2) >>> 0,
      value4 = K.HEAP32[value2 >>> 2],
      result = G3.decode(K.HEAPU8.subarray(value3, value3 + value4));
    K._free(value3);
    return result;
  }
  matchFamilyStyle(arg1, arg2) {
    let result = W3.encode(arg1),
      result2 = K.stackSave(),
      result3 = K3(result),
      result4 = K._pencil_font_mgr_match_family_style(
        this.ptr,
        result3,
        result.length,
        arg2.weight ?? L3.Normal,
        arg2.width ?? R3.Normal,
        arg2.slant ?? I3.Upright,
      );
    K.stackRestore(result2);
    return result4 ? new uHe(result4) : void 0;
  }
  delete() {
    this.ptr &&= (K._pencil_font_mgr_dispose(this.ptr), 0);
  }
};
var fHe = class value {
  constructor(arg1, arg2) {
    this.ptr =
      arg1 == null && arg2 == null
        ? K._pencil_font_make_default()
        : K._pencil_font_make(arg1 ? arg1.ptr : 0, arg2 ?? 12);
  }
  copy() {
    let result = Object.create(value.prototype);
    result.ptr = K._pencil_font_copy(this.ptr);
    return result;
  }
  setTypeface(arg1) {
    K._pencil_font_set_typeface(this.ptr, arg1 ? arg1.ptr : 0);
  }
  setSize(arg1) {
    K._pencil_font_set_size(this.ptr, arg1);
  }
  setScaleX(arg1) {
    K._pencil_font_set_scale_x(this.ptr, arg1);
  }
  setSkewX(arg1) {
    K._pencil_font_set_skew_x(this.ptr, arg1);
  }
  setEdging(arg1) {
    K._pencil_font_set_edging(this.ptr, arg1);
  }
  setHinting(arg1) {
    K._pencil_font_set_hinting(this.ptr, arg1);
  }
  setSubpixel(arg1) {
    K._pencil_font_set_subpixel(this.ptr, +!!arg1);
  }
  setEmbeddedBitmaps(arg1) {
    K._pencil_font_set_embedded_bitmaps(this.ptr, +!!arg1);
  }
  setForceAutoHinting(arg1) {
    K._pencil_font_set_force_auto_hinting(this.ptr, +!!arg1);
  }
  setLinearMetrics(arg1) {
    K._pencil_font_set_linear_metrics(this.ptr, +!!arg1);
  }
  getSize() {
    return K._pencil_font_get_size(this.ptr);
  }
  getScaleX() {
    return K._pencil_font_get_scale_x(this.ptr);
  }
  getSkewX() {
    return K._pencil_font_get_skew_x(this.ptr);
  }
  getEdging() {
    return K._pencil_font_get_edging(this.ptr);
  }
  getHinting() {
    return K._pencil_font_get_hinting(this.ptr);
  }
  countText(arg1, value2 = k3.UTF8) {
    let result = W3.encode(arg1),
      result2 = K.stackSave(),
      result3 = K3(result),
      result4 = K._pencil_font_count_text(this.ptr, result3, result.length, value2);
    K.stackRestore(result2);
    return result4;
  }
  getGlyphIDs(arg1) {
    let result = W3.encode(arg1),
      result2 = K.stackSave(),
      result3 = K3(result),
      result4 = K._pencil_font_count_text(this.ptr, result3, result.length, k3.UTF8),
      result5 = K.stackAlloc(result4 * 2);
    K._pencil_font_get_glyphs(this.ptr, result3, result.length, k3.UTF8, result5, result4);
    let value2 = result5 >>> 1,
      value3 = new Uint16Array(K.HEAPU16.subarray(value2, value2 + result4));
    K.stackRestore(result2);
    return value3;
  }
  measureText(arg1) {
    let result = W3.encode(arg1),
      result2 = K.stackSave(),
      result3 = K3(result),
      result4 = K._pencil_font_measure_text(this.ptr, result3, result.length, k3.UTF8, 0);
    K.stackRestore(result2);
    return result4;
  }
  getGlyphWidths(arg1) {
    let value2 = arg1.length,
      result = K.stackSave(),
      result2 = K.stackAlloc(value2 * 2);
    K.HEAPU16.set(arg1, result2 >>> 1);
    let result3 = K.stackAlloc(value2 * 4);
    K._pencil_font_get_widths(this.ptr, result2, value2, result3);
    let value3 = result3 >>> 2,
      value4 = new Float32Array(K.HEAPF32.subarray(value3, value3 + value2));
    K.stackRestore(result);
    return value4;
  }
  delete() {
    this.ptr &&= (K._pencil_font_dispose(this.ptr), 0);
  }
};
var pHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeFromText(arg1, arg2, value2 = k3.UTF8) {
    let result = W3.encode(arg1),
      result2 = K.stackSave(),
      result3 = K3(result),
      result4 = K._pencil_text_blob_make_from_text(result3, result.length, arg2.ptr, value2);
    K.stackRestore(result2);
    return result4 ? new value(result4) : void 0;
  }
  static MakeFromGlyphs(arg1, arg2) {
    let result = K.stackSave(),
      result2 = K.stackAlloc(arg1.length * 2);
    K.HEAPU16.set(arg1, result2 >>> 1);
    let result3 = K._pencil_text_blob_make_from_glyphs(result2, arg1.length, arg2.ptr);
    K.stackRestore(result);
    return result3 ? new value(result3) : void 0;
  }
  static MakeFromRSXform(arg1, arg2, arg3, value2 = k3.UTF8) {
    let result = W3.encode(arg1),
      result2 = K.stackSave(),
      result3 = K3(result),
      result4 = q3(arg2),
      result5 = K._pencil_text_blob_make_from_rsxform(
        result3,
        result.length,
        result4,
        (arg2.length / 4) | 0,
        arg3.ptr,
        value2,
      );
    K.stackRestore(result2);
    return result5 ? new value(result5) : void 0;
  }
  delete() {
    this.ptr &&= (K._pencil_text_blob_dispose(this.ptr), 0);
  }
};
var mHe = class {
  constructor(arg1) {
    this.ptr = arg1;
  }
  cullRect() {
    let value = U3;
    K._pencil_picture_cull_rect(this.ptr, value);
    let value2 = value >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value2, value2 + 4));
  }
  uniqueID() {
    return K._pencil_picture_unique_id(this.ptr) >>> 0;
  }
  approximateOpCount() {
    return K._pencil_picture_approximate_op_count(this.ptr);
  }
  makeShader(arg1, arg2, value = P3.Nearest, value2 = void 0, value3 = void 0) {
    let result = K.stackSave(),
      number = 0;
    if (value2) {
      let result3 = H3(value2);
      result3 &&
        result3.length >= 9 &&
        ((number = K.stackAlloc(36)), K.HEAPF32.set(result3, number >>> 2));
    }
    let number2 = 0;
    if (value3) {
      number2 = K.stackAlloc(16);
      let value4 = number2 >>> 2;
      K.HEAPF32.set(value3, value4);
    }
    let result2 = K._pencil_picture_make_shader(this.ptr, arg1, arg2, value, number, number2);
    K.stackRestore(result);
    return new X3(result2);
  }
  serialize() {
    let value = U3,
      value2 = K._pencil_picture_serialize(this.ptr, value) >>> 0,
      value3 = K.HEAP32[value >>> 2];
    if (!value2 || value3 === 0) return;
    let value4 = new Uint8Array(K.HEAPU8.subarray(value2, value2 + value3));
    K._free(value2);
    return value4;
  }
  delete() {
    this.ptr &&= (K._pencil_picture_dispose(this.ptr), 0);
  }
};
var Q3 = class {
  constructor() {
    this.ptr = K._pencil_picture_recorder_make();
  }
  beginRecording(arg1) {
    let value = U3,
      value2 = value >>> 2;
    K.HEAPF32.set(arg1, value2);
    return new $3(K._pencil_picture_recorder_begin_recording(this.ptr, value));
  }
  finishRecordingAsPicture() {
    let result = K._pencil_picture_recorder_finish(this.ptr);
    return result ? new mHe(result) : void 0;
  }
  delete() {
    this.ptr &&= (K._pencil_picture_recorder_dispose(this.ptr), 0);
  }
};
var hHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeICU() {
    let result = K._pencil_unicode_make_icu();
    return result ? new value(result) : void 0;
  }
  delete() {
    this.ptr &&= (K._pencil_unicode_dispose(this.ptr), 0);
  }
};
var gHe = class value {
  constructor() {
    this.ptr = K._pencil_typeface_provider_make();
  }
  static Make() {
    return new value();
  }
  registerFont(arg1, value2 = ``) {
    let value3 = arg1 instanceof Uint8Array ? arg1 : new Uint8Array(arg1),
      result = W3.encode(value2),
      value4 = value3.length,
      result2 = K._malloc(value4);
    K.HEAPU8.set(value3, result2);
    let result3 = K.stackSave(),
      result4 = K3(result),
      result5 = K._pencil_typeface_provider_register_font(
        this.ptr,
        result2,
        value4,
        result4,
        result.length,
      );
    K.stackRestore(result3);
    K._free(result2);
    return result5 !== 0;
  }
  delete() {
    this.ptr &&= (K._pencil_typeface_provider_dispose(this.ptr), 0);
  }
};
var _He = class value {
  constructor() {
    this.ptr = K._pencil_font_collection_make();
  }
  static Make() {
    return new value();
  }
  setDefaultFontManager(arg1) {
    K._pencil_font_collection_set_default_font_manager(this.ptr, arg1 ? arg1.ptr : 0);
  }
  setDynamicFontManager(arg1) {
    K._pencil_font_collection_set_dynamic_font_manager(this.ptr, arg1 ? arg1.ptr : 0);
  }
  enableFontFallback() {
    K._pencil_font_collection_enable_font_fallback(this.ptr);
  }
  clearCaches() {
    K._pencil_font_collection_clear_caches(this.ptr);
  }
  delete() {
    this.ptr &&= (K._pencil_font_collection_dispose(this.ptr), 0);
  }
};
function vHe(arg1) {
  let result = K._pencil_text_style_make();
  if (
    (arg1.color &&
      K._pencil_text_style_set_color4f(
        result,
        arg1.color[0],
        arg1.color[1],
        arg1.color[2],
        arg1.color[3],
      ),
    arg1.foregroundColor &&
      K._pencil_text_style_set_foreground_color4f(
        result,
        arg1.foregroundColor[0],
        arg1.foregroundColor[1],
        arg1.foregroundColor[2],
        arg1.foregroundColor[3],
      ),
    arg1.backgroundColor &&
      K._pencil_text_style_set_background_color4f(
        result,
        arg1.backgroundColor[0],
        arg1.backgroundColor[1],
        arg1.backgroundColor[2],
        arg1.backgroundColor[3],
      ),
    arg1.fontFamilies && arg1.fontFamilies.length > 0)
  ) {
    let { buf, lengths } = WVe(arg1.fontFamilies),
      result2 = K.stackSave(),
      result3 = K3(buf),
      result4 = UVe(lengths);
    K._pencil_text_style_set_font_families(
      result,
      result3,
      buf.length,
      result4,
      arg1.fontFamilies.length,
    );
    K.stackRestore(result2);
  }
  if (
    (arg1.fontSize != null && K._pencil_text_style_set_font_size(result, arg1.fontSize),
    arg1.fontStyle &&
      K._pencil_text_style_set_font_style(
        result,
        arg1.fontStyle.weight ?? L3.Normal,
        arg1.fontStyle.width ?? R3.Normal,
        arg1.fontStyle.slant ?? I3.Upright,
      ),
    arg1.letterSpacing != null && K._pencil_text_style_set_letter_spacing(result, arg1.letterSpacing),
    arg1.wordSpacing != null && K._pencil_text_style_set_word_spacing(result, arg1.wordSpacing),
    arg1.heightMultiplier != null && K._pencil_text_style_set_height(result, arg1.heightMultiplier),
    arg1.halfLeading != null && K._pencil_text_style_set_half_leading(result, +!!arg1.halfLeading),
    arg1.decoration != null && K._pencil_text_style_set_decoration(result, arg1.decoration),
    arg1.decorationStyle != null &&
      K._pencil_text_style_set_decoration_style(result, arg1.decorationStyle),
    arg1.decorationThickness != null &&
      K._pencil_text_style_set_decoration_thickness(result, arg1.decorationThickness),
    arg1.decorationColor &&
      K._pencil_text_style_set_decoration_color(
        result,
        arg1.decorationColor[0],
        arg1.decorationColor[1],
        arg1.decorationColor[2],
        arg1.decorationColor[3],
      ),
    arg1.textBaseline != null && K._pencil_text_style_set_text_baseline(result, arg1.textBaseline),
    arg1.locale != null)
  ) {
    let result2 = W3.encode(arg1.locale),
      result3 = K.stackSave(),
      result4 = K3(result2);
    K._pencil_text_style_set_locale(result, result4, result2.length);
    K.stackRestore(result3);
  }
  if (arg1.shadows)
    for (let value of arg1.shadows) {
      let value2 = value.color ?? [0, 0, 0, 1],
        value3 = value.offset ?? [0, 0];
      K._pencil_text_style_add_shadow(
        result,
        value2[0],
        value2[1],
        value2[2],
        value2[3],
        value3[0],
        value3[1],
        value.blurRadius ?? 0,
      );
    }
  if (arg1.fontFeatures)
    for (let value of arg1.fontFeatures) {
      let result2 = W3.encode(value.name),
        result3 = K.stackSave(),
        result4 = K3(result2);
      K._pencil_text_style_add_font_feature(result, result4, result2.length, value.value);
      K.stackRestore(result3);
    }
  if (arg1.fontVariations && arg1.fontVariations.length > 0) {
    let value = arg1.fontVariations.length,
      value2 = new Uint8Array(value * 4),
      value3 = new Float32Array(value);
    for (let number = 0; number < value; number++) {
      let result5 = W3.encode(arg1.fontVariations[number].axis);
      value2[number * 4] = result5[0] ?? 0;
      value2[number * 4 + 1] = result5[1] ?? 0;
      value2[number * 4 + 2] = result5[2] ?? 0;
      value2[number * 4 + 3] = result5[3] ?? 0;
      value3[number] = arg1.fontVariations[number].value;
    }
    let result2 = K.stackSave(),
      result3 = K3(value2),
      result4 = q3(value3);
    K._pencil_text_style_set_font_variations(result, result3, result4, value);
    K.stackRestore(result2);
  }
  return result;
}

function yHe(arg1, arg2) {
  let value = arg2.fontStyle ?? {},
    value2 = value.weight ?? L3.Normal,
    value3 = value.width ?? R3.Normal,
    value4 = value.slant ?? I3.Upright,
    value5 = arg2.fontFamilies ?? [],
    value6 = value5.length > 0 ? WVe(value5) : void 0,
    result = K.stackSave(),
    value7 = value6 ? K3(value6.buf) : 0,
    value8 = value6 ? UVe(value6.lengths) : 0;
  K._pencil_paragraph_style_set_strut_style(
    arg1,
    (arg2.strutEnabled ?? false) ? 1 : 0,
    (arg2.forceStrutHeight ?? false) ? 1 : 0,
    value7,
    value6 ? value6.buf.length : 0,
    value8,
    value5.length,
    value2,
    value3,
    value4,
    arg2.fontSize ?? -1,
    arg2.heightMultiplier ?? -1,
    (arg2.halfLeading ?? false) ? 1 : 0,
    arg2.leading ?? 0,
  );
  K.stackRestore(result);
}

function bHe(arg1) {
  let result = K._pencil_paragraph_style_make();
  if (arg1.textStyle) {
    let result2 = vHe(arg1.textStyle);
    K._pencil_paragraph_style_set_text_style(result, result2);
    K._pencil_text_style_dispose(result2);
  }
  if (
    (arg1.textAlign != null && K._pencil_paragraph_style_set_text_align(result, arg1.textAlign),
    arg1.textDirection != null &&
      K._pencil_paragraph_style_set_text_direction(result, arg1.textDirection),
    arg1.maxLines != null && K._pencil_paragraph_style_set_max_lines(result, arg1.maxLines),
    arg1.ellipsis != null)
  ) {
    let result2 = W3.encode(arg1.ellipsis),
      result3 = K.stackSave(),
      result4 = K3(result2);
    K._pencil_paragraph_style_set_ellipsis(result, result4, result2.length);
    K.stackRestore(result3);
  }
  arg1.heightMultiplier != null && K._pencil_paragraph_style_set_height(result, arg1.heightMultiplier);
  arg1.textHeightBehavior != null &&
    K._pencil_paragraph_style_set_text_height_behavior(result, arg1.textHeightBehavior);
  arg1.disableHinting && K._pencil_paragraph_style_turn_hinting_off(result);
  arg1.replaceTabCharacters != null &&
    K._pencil_paragraph_style_set_replace_tab_characters(result, +!!arg1.replaceTabCharacters);
  arg1.applyRoundingHack != null &&
    K._pencil_paragraph_style_set_apply_rounding_hack(result, +!!arg1.applyRoundingHack);
  arg1.strutStyle && yHe(result, arg1.strutStyle);
  return result;
}

var xHe = class {
  constructor(arg1) {
    this.ptr = arg1;
  }
  layout(arg1) {
    K._pencil_paragraph_layout(this.ptr, arg1);
  }
  paint(arg1, arg2, arg3) {
    K._pencil_paragraph_paint(this.ptr, arg1.ptr, arg2, arg3);
  }
  getMaxWidth() {
    return K._pencil_paragraph_get_max_width(this.ptr);
  }
  getHeight() {
    return K._pencil_paragraph_get_height(this.ptr);
  }
  getMinIntrinsicWidth() {
    return K._pencil_paragraph_get_min_intrinsic_width(this.ptr);
  }
  getMaxIntrinsicWidth() {
    return K._pencil_paragraph_get_max_intrinsic_width(this.ptr);
  }
  getAlphabeticBaseline() {
    return K._pencil_paragraph_get_alphabetic_baseline(this.ptr);
  }
  getIdeographicBaseline() {
    return K._pencil_paragraph_get_ideographic_baseline(this.ptr);
  }
  getNumberOfLines() {
    return K._pencil_paragraph_get_line_count(this.ptr);
  }
  didExceedMaxLines() {
    return K._pencil_paragraph_did_exceed_max_lines(this.ptr) !== 0;
  }
  getGlyphPositionAtCoordinate(arg1, arg2) {
    let value = U3;
    K._pencil_paragraph_get_glyph_position_at_coord(this.ptr, arg1, arg2, value);
    let value2 = value >>> 2;
    return {
      position: K.HEAP32[value2],
      affinity: K.HEAP32[value2 + 1],
    };
  }
  getLineMetricsAt(arg1) {
    let value = U3;
    if (!K._pencil_paragraph_get_line_metric_at(this.ptr, arg1, value)) return;
    let value2 = value >>> 2;
    return {
      startIndex: K.HEAP32[value2],
      endIndex: K.HEAP32[value2 + 1],
      endExcludingWhitespaces: K.HEAP32[value2 + 2],
      endIncludingNewline: K.HEAP32[value2 + 3],
      hardBreak: K.HEAP32[value2 + 4] !== 0,
      ascent: K.HEAPF32[value2 + 5],
      descent: K.HEAPF32[value2 + 6],
      height: K.HEAPF32[value2 + 7],
      width: K.HEAPF32[value2 + 8],
      left: K.HEAPF32[value2 + 9],
      baseline: K.HEAPF32[value2 + 10],
      lineNumber: K.HEAP32[value2 + 11],
    };
  }
  getLineMetrics() {
    let result = K._pencil_paragraph_get_line_count(this.ptr);
    if (result === 0) return [];
    let items = [];
    for (let number = 0; number < result; number++) {
      let lineMetricsAt = this.getLineMetricsAt(number);
      lineMetricsAt && items.push(lineMetricsAt);
    }
    return items;
  }
  getLongestLine() {
    return K._pencil_paragraph_get_longest_line(this.ptr);
  }
  getRectsForRange(arg1, arg2, arg3, arg4) {
    let value = U3,
      value2 = K._pencil_paragraph_get_rects_for_range(this.ptr, arg1, arg2, arg3, arg4, value) >>> 0,
      value3 = K.HEAP32[value >>> 2];
    if (!value2 || value3 === 0) return new Float32Array();
    let value4 = value3 * 5,
      value5 = new Float32Array(K.HEAPF32.subarray(value2 >>> 2, (value2 >>> 2) + value4));
    K._free(value2);
    return value5;
  }
  getWordBoundary(arg1) {
    let value = U3;
    K._pencil_paragraph_get_word_boundary(this.ptr, arg1, value);
    let value2 = value >>> 2;
    return {
      start: K.HEAP32[value2],
      end: K.HEAP32[value2 + 1],
    };
  }
  getLineNumberAt(arg1) {
    return K._pencil_paragraph_get_line_number_at(this.ptr, arg1);
  }
  getRectsForPlaceholders() {
    let value = U3,
      value2 = K._pencil_paragraph_get_rects_for_placeholders(this.ptr, value) >>> 0,
      value3 = K.HEAP32[value >>> 2];
    if (!value2 || value3 === 0) return new Float32Array();
    let value4 = value3 * 5,
      value5 = new Float32Array(K.HEAPF32.subarray(value2 >>> 2, (value2 >>> 2) + value4));
    K._free(value2);
    return value5;
  }
  getGlyphInfoAt(arg1) {
    let value = U3;
    if (!K._pencil_paragraph_get_glyph_info_at(this.ptr, arg1, value)) return;
    let value2 = value >>> 2;
    return {
      graphemeLayoutBounds: new Float32Array(K.HEAPF32.subarray(value2, value2 + 4)),
      graphemeClusterTextRange: {
        start: K.HEAP32[value2 + 4],
        end: K.HEAP32[value2 + 5],
      },
      direction: K.HEAP32[value2 + 6],
      isEllipsis: K.HEAP32[value2 + 7] !== 0,
    };
  }
  getClosestGlyphInfoAtCoordinate(arg1, arg2) {
    let value = U3;
    if (!K._pencil_paragraph_get_closest_glyph_info_at_coord(this.ptr, arg1, arg2, value)) return;
    let value2 = value >>> 2;
    return {
      graphemeLayoutBounds: new Float32Array(K.HEAPF32.subarray(value2, value2 + 4)),
      graphemeClusterTextRange: {
        start: K.HEAP32[value2 + 4],
        end: K.HEAP32[value2 + 5],
      },
      direction: K.HEAP32[value2 + 6],
      isEllipsis: K.HEAP32[value2 + 7] !== 0,
    };
  }
  getPath() {
    return new J3(K._pencil_paragraph_get_path(this.ptr));
  }
  unresolvedCodepoints() {
    let value = U3,
      result = K._pencil_paragraph_get_unresolved_codepoints(this.ptr, value);
    if (result === 0) return [];
    let value2 = K.HEAPU32[value >>> 2],
      value3 = value2 >>> 2,
      result2 = Array.from(K.HEAPU32.subarray(value3, value3 + result));
    K._free(value2);
    return result2;
  }
  delete() {
    this.ptr &&= (K._pencil_paragraph_dispose(this.ptr), 0);
  }
};
var SHe = class value {
  constructor(arg1) {
    this.ptr = arg1;
  }
  static MakeFromFontCollection(arg1, arg2, arg3) {
    let result = bHe(arg1),
      result2 = K._pencil_paragraph_builder_make(result, arg2.ptr, arg3 ? arg3.ptr : 0);
    K._pencil_paragraph_style_dispose(result);
    return new value(result2);
  }
  pushStyle(arg1) {
    let result = vHe(arg1);
    K._pencil_paragraph_builder_push_style(this.ptr, result);
    K._pencil_text_style_dispose(result);
  }
  pushPaintStyle(arg1, arg2, arg3) {
    let result = vHe(arg1);
    K._pencil_paragraph_builder_push_paint_style(this.ptr, result, arg2.ptr, arg3.ptr);
    K._pencil_text_style_dispose(result);
  }
  pop() {
    K._pencil_paragraph_builder_pop(this.ptr);
  }
  addText(arg1) {
    let result = W3.encode(arg1),
      value2 = result.length,
      result2 = K._malloc(value2);
    K.HEAPU8.set(result, result2);
    K._pencil_paragraph_builder_add_text(this.ptr, result2, value2);
    K._free(result2);
  }
  addPlaceholder(arg1, arg2, arg3, arg4, arg5) {
    K._pencil_paragraph_builder_add_placeholder(this.ptr, arg1, arg2, arg3, arg4, arg5);
  }
  build() {
    return new xHe(K._pencil_paragraph_builder_build(this.ptr));
  }
  reset() {
    K._pencil_paragraph_builder_reset(this.ptr);
  }
  getText() {
    let value2 = U3,
      value3 = K._pencil_paragraph_builder_get_text(this.ptr, value2) >>> 0,
      value4 = K.HEAP32[value2 >>> 2],
      result = G3.decode(K.HEAPU8.subarray(value3, value3 + value4));
    K._free(value3);
    return result;
  }
  delete() {
    this.ptr &&= (K._pencil_paragraph_builder_dispose(this.ptr), 0);
  }
};
var $3 = class {
  constructor(arg1) {
    this._glHandle = 0;
    this.ptr = arg1;
  }
  clear(arg1, arg2, arg3, arg4) {
    typeof arg1 == `number`
      ? K._pencil_canvas_clear(this.ptr, arg1, arg2 ?? 0, arg3 ?? 0, arg4 ?? 1)
      : K._pencil_canvas_clear(this.ptr, arg1[0], arg1[1], arg1[2], arg1[3]);
  }
  drawColor(arg1, value = N3.SrcOver) {
    K._pencil_canvas_draw_color4f(
      this.ptr,
      arg1[0],
      arg1[1],
      arg1[2],
      arg1.length > 3 ? arg1[3] : 1,
      value,
    );
  }
  drawColorInt(arg1, value = N3.SrcOver) {
    K._pencil_canvas_draw_color_int(this.ptr, arg1, value);
  }
  drawPaint(arg1) {
    K._pencil_canvas_draw_paint(this.ptr, arg1.ptr);
  }
  drawRect(arg1, arg2) {
    let value = U3,
      value2 = value >>> 2;
    K.HEAPF32.set(arg1, value2);
    K._pencil_canvas_draw_rect_array(this.ptr, value, arg2.ptr);
  }
  drawRect4f(arg1, arg2, arg3, arg4, arg5) {
    K._pencil_canvas_draw_rect(this.ptr, arg1, arg2, arg3, arg4, arg5.ptr);
  }
  drawRRect(arg1, arg2) {
    let value = U3;
    K.HEAPF32.set(arg1, value >>> 2);
    K._pencil_canvas_draw_rrect(this.ptr, value, arg2.ptr);
  }
  drawCircle(arg1, arg2, arg3, arg4) {
    K._pencil_canvas_draw_circle(this.ptr, arg1, arg2, arg3, arg4.ptr);
  }
  drawOval(arg1, arg2) {
    let value = U3,
      value2 = value >>> 2;
    K.HEAPF32.set(arg1, value2);
    K._pencil_canvas_draw_oval(this.ptr, value, arg2.ptr);
  }
  drawLine(arg1, arg2, arg3, arg4, arg5) {
    K._pencil_canvas_draw_line(this.ptr, arg1, arg2, arg3, arg4, arg5.ptr);
  }
  drawPath(arg1, arg2) {
    K._pencil_canvas_draw_path(this.ptr, arg1.ptr, arg2.ptr);
  }
  drawVertices(arg1, arg2, arg3) {
    K._pencil_canvas_draw_vertices(this.ptr, arg1.ptr, arg2, arg3.ptr);
  }
  drawImage(arg1, arg2, arg3, value = void 0, value2 = P3.Nearest, value3 = F3.None) {
    K._pencil_canvas_draw_image(this.ptr, arg1.ptr, arg2, arg3, value2, value3, value ? value.ptr : 0);
  }
  drawImageRect(arg1, arg2, arg3, value = void 0, value2 = false, value3 = P3.Linear, value4 = F3.None) {
    K._pencil_canvas_draw_image_rect(
      this.ptr,
      arg1.ptr,
      arg2[0],
      arg2[1],
      arg2[2],
      arg2[3],
      arg3[0],
      arg3[1],
      arg3[2],
      arg3[3],
      value3,
      value4,
      +!!value2,
      value ? value.ptr : 0,
    );
  }
  drawImageNine(arg1, arg2, arg3, arg4, value = void 0) {
    K._pencil_canvas_draw_image_nine(
      this.ptr,
      arg1.ptr,
      arg2[0] | 0,
      arg2[1] | 0,
      arg2[2] | 0,
      arg2[3] | 0,
      arg3[0],
      arg3[1],
      arg3[2],
      arg3[3],
      arg4,
      value ? value.ptr : 0,
    );
  }
  drawImageCubic(arg1, arg2, arg3, arg4, arg5, value = void 0) {
    K._pencil_canvas_draw_image_cubic(this.ptr, arg1.ptr, arg2, arg3, arg4, arg5, value ? value.ptr : 0);
  }
  drawImageRectCubic(arg1, arg2, arg3, arg4, arg5, value = void 0) {
    K._pencil_canvas_draw_image_rect_cubic(
      this.ptr,
      arg1.ptr,
      arg2[0],
      arg2[1],
      arg2[2],
      arg2[3],
      arg3[0],
      arg3[1],
      arg3[2],
      arg3[3],
      arg4,
      arg5,
      value ? value.ptr : 0,
    );
  }
  writePixels(
    arg1,
    arg2,
    arg3,
    arg4,
    arg5,
    value = B3.Unpremul,
    value2 = z3.RGBA_8888,
    value3 = M3.SRGB,
  ) {
    let value4 = arg1.length,
      result = K._malloc(value4);
    K.HEAPU8.set(arg1, result);
    let value5 = (value4 / arg3) | 0,
      result2 = K._pencil_canvas_write_pixels(
        this.ptr,
        result,
        value5,
        arg2,
        arg3,
        value2,
        value,
        value3,
        arg4,
        arg5,
      );
    K._free(result);
    return result2 !== 0;
  }
  makeSurface(arg1) {
    return e6.MakeSurfaceWithInfo(arg1);
  }
  drawParagraph(arg1, arg2, arg3) {
    K._pencil_canvas_draw_paragraph(this.ptr, arg1.ptr, arg2, arg3);
  }
  drawArc(arg1, arg2, arg3, arg4, arg5) {
    let value = U3,
      value2 = value >>> 2;
    K.HEAPF32.set(arg1, value2);
    K._pencil_canvas_draw_arc(this.ptr, value, arg2, arg3, +!!arg4, arg5.ptr);
  }
  drawDRRect(arg1, arg2, arg3) {
    let value = U3,
      value2 = value >>> 2;
    K.HEAPF32.set(arg1, value2);
    K.HEAPF32.set(arg2, value2 + 12);
    K._pencil_canvas_draw_drrect(this.ptr, value, value + 48, arg3.ptr);
  }
  drawPoints(arg1, arg2, arg3) {
    let result = K.stackSave(),
      result2 = q3(arg2);
    K._pencil_canvas_draw_points(this.ptr, arg1, result2, arg2.length / 2, arg3.ptr);
    K.stackRestore(result);
  }
  quickReject(arg1) {
    let value = U3,
      value2 = value >>> 2;
    K.HEAPF32.set(arg1, value2);
    return K._pencil_canvas_quick_reject(this.ptr, value) !== 0;
  }
  drawText(arg1, arg2, arg3, arg4, arg5) {
    let result = W3.encode(arg1),
      result2 = K.stackSave(),
      result3 = K3(result);
    K._pencil_canvas_draw_simple_text(
      this.ptr,
      result3,
      result.length,
      k3.UTF8,
      arg2,
      arg3,
      arg5.ptr,
      arg4.ptr,
    );
    K.stackRestore(result2);
  }
  drawGlyphs(arg1, arg2, arg3, arg4, arg5, arg6) {
    let value = arg1.length,
      result = K.stackSave(),
      result2 = K.stackAlloc(value * 2);
    K.HEAPU16.set(arg1, result2 >>> 1);
    let result3 = q3(arg2);
    K._pencil_canvas_draw_glyphs(this.ptr, result2, value, result3, arg3, arg4, arg5.ptr, arg6.ptr);
    K.stackRestore(result);
  }
  drawTextBlob(arg1, arg2, arg3, arg4) {
    K._pencil_canvas_draw_text_blob(this.ptr, arg1.ptr, arg2, arg3, arg4.ptr);
  }
  drawPicture(arg1) {
    K._pencil_canvas_draw_picture(this.ptr, arg1.ptr);
  }
  drawPatch(arg1, value = void 0, value2 = void 0, value3 = N3.Modulate, arg5) {
    let result = K.stackSave(),
      result2 = q3(arg1),
      number = 0;
    value && ((number = K.stackAlloc(value.length * 4)), K.HEAPU32.set(value, number >>> 2));
    let number2 = 0;
    value2 && (number2 = q3(value2));
    K._pencil_canvas_draw_patch(this.ptr, result2, number, number2, value3, arg5 ? arg5.ptr : 0);
    K.stackRestore(result);
  }
  drawAtlas(arg1, arg2, arg3, arg4, value = N3.SrcOver, value2 = void 0, arg7) {
    let value3 = (arg3.length / 4) | 0,
      result = K.stackSave(),
      result2 = q3(arg3),
      result3 = q3(arg2),
      number = 0;
    value2 && ((number = K.stackAlloc(value2.length * 4)), K.HEAPU32.set(value2, number >>> 2));
    let value4 = arg7?.filter ?? P3.Linear,
      value5 = arg7?.mipmap ?? F3.None;
    K._pencil_canvas_draw_atlas(
      this.ptr,
      arg1.ptr,
      result2,
      result3,
      number,
      value3,
      value,
      value4,
      value5,
      arg4.ptr,
    );
    K.stackRestore(result);
  }
  drawShadow(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    K._pencil_canvas_draw_shadow(
      this.ptr,
      arg1.ptr,
      arg2[0],
      arg2[1],
      arg2[2],
      arg3[0],
      arg3[1],
      arg3[2],
      arg4,
      arg5[0],
      arg5[1],
      arg5[2],
      arg5[3],
      arg6[0],
      arg6[1],
      arg6[2],
      arg6[3],
      arg7,
    );
  }
  save() {
    return K._pencil_canvas_save(this.ptr);
  }
  saveLayer(value = void 0, value2 = void 0, value3 = void 0, value4 = 0, value5 = SVe.Clamp) {
    if (value3 != null || value4 !== 0 || value5 !== SVe.Clamp) {
      let number = 0;
      if (value2 != null && value2.length > 0) {
        let value6 = U3,
          value7 = value6 >>> 2;
        K.HEAPF32.set(value2, value7);
        number = value6;
      }
      return K._pencil_canvas_save_layer_rec(
        this.ptr,
        number,
        value ? value.ptr : 0,
        value3 ? value3.ptr : 0,
        value4,
        value5,
      );
    }
    return value2 == null
      ? K._pencil_canvas_save_layer_paint_only(this.ptr, value ? value.ptr : 0)
      : K._pencil_canvas_save_layer(
          this.ptr,
          value2[0],
          value2[1],
          value2[2],
          value2[3],
          value ? value.ptr : 0,
        );
  }
  restore() {
    K._pencil_canvas_restore(this.ptr);
  }
  getSaveCount() {
    return K._pencil_canvas_get_save_count(this.ptr);
  }
  restoreToCount(arg1) {
    K._pencil_canvas_restore_to_count(this.ptr, arg1);
  }
  translate(arg1, arg2) {
    K._pencil_canvas_translate(this.ptr, arg1, arg2);
  }
  scale(arg1, arg2) {
    K._pencil_canvas_scale(this.ptr, arg1, arg2);
  }
  rotate(arg1, value = 0, value2 = 0) {
    K._pencil_canvas_rotate(this.ptr, arg1, value, value2);
  }
  skew(arg1, arg2) {
    K._pencil_canvas_skew(this.ptr, arg1, arg2);
  }
  concat(arg1) {
    let value = arg1.length;
    if (value !== 9 && value !== 16) throw Error(`concat: expected 9 or 16 floats, got ${value}`);
    let value2 = U3;
    K.HEAPF32.set(arg1, value2 >>> 2);
    value === 9
      ? K._pencil_canvas_concat_3x3(this.ptr, value2)
      : K._pencil_canvas_concat_4x4(this.ptr, value2);
  }
  resetMatrix() {
    K._pencil_canvas_reset_matrix(this.ptr);
  }
  clipRect(arg1, value = A3.Intersect, value2 = false) {
    let value3 = U3,
      value4 = value3 >>> 2;
    K.HEAPF32.set(arg1, value4);
    K._pencil_canvas_clip_rect(this.ptr, value3, value, +!!value2);
  }
  clipRRect(arg1, value = A3.Intersect, value2 = false) {
    let value3 = U3;
    K.HEAPF32.set(arg1, value3 >>> 2);
    K._pencil_canvas_clip_rrect(this.ptr, value3, value, +!!value2);
  }
  clipPath(arg1, value = A3.Intersect, value2 = false) {
    K._pencil_canvas_clip_path(this.ptr, arg1.ptr, value, +!!value2);
  }
  readPixels(arg1, arg2, arg3, arg4) {
    let value = arg3.colorSpace ?? M3.SRGB,
      value2 = U3,
      value3 =
        K._pencil_canvas_read_pixels(
          this.ptr,
          arg1,
          arg2,
          arg3.width,
          arg3.height,
          arg3.colorType,
          arg3.alphaType,
          value,
          value2,
        ) >>> 0;
    if (!value3) return;
    let value4 = K.HEAP32[value2 >>> 2],
      result = K.HEAPU8.subarray(value3, value3 + value4);
    arg4 ? arg4.set(result) : (arg4 = new Uint8Array(result));
    K._free(value3);
    return arg4;
  }
  getTotalMatrix() {
    let value = U3;
    K._pencil_canvas_get_total_matrix(this.ptr, value);
    let value2 = value >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value2, value2 + 9));
  }
  getLocalToDevice() {
    let value = U3;
    K._pencil_canvas_get_local_to_device(this.ptr, value);
    let value2 = value >>> 2;
    return new Float32Array(K.HEAPF32.subarray(value2, value2 + 16));
  }
  getDeviceClipBounds() {
    let value = U3;
    K._pencil_canvas_get_device_clip_bounds(this.ptr, value);
    let value2 = value >>> 2,
      value3 = new Int32Array(4);
    value3[0] = K.HEAP32[value2];
    value3[1] = K.HEAP32[value2 + 1];
    value3[2] = K.HEAP32[value2 + 2];
    value3[3] = K.HEAP32[value2 + 3];
    return value3;
  }
  getSurface() {
    let result = K._pencil_canvas_get_surface(this.ptr);
    if (!result) return;
    let value = new e6(result);
    value._glHandle = this._glHandle;
    return value;
  }
};
var CHe = class {
  constructor(arg1, value = 0) {
    this.ptr = arg1;
    this._glHandle = value;
  }
  _bind() {
    this._glHandle && K.GL.makeContextCurrent(this._glHandle);
  }
  get gl() {
    if (this._glHandle) return K.GL.contexts[this._glHandle]?.GLctx;
  }
  setResourceCacheLimitBytes(arg1) {
    this._bind();
    K._pencil_gr_context_set_resource_cache_limit(this.ptr, arg1);
  }
  getResourceCacheLimitBytes() {
    this._bind();
    return K._pencil_gr_context_get_resource_cache_limit(this.ptr) >>> 0;
  }
  getResourceCacheUsage() {
    this._bind();
    let value = U3;
    K._pencil_gr_context_get_resource_cache_usage(this.ptr, value);
    let value2 = value >>> 2;
    return {
      count: K.HEAP32[value2],
      bytes: K.HEAP32[value2 + 1] >>> 0,
    };
  }
  getResourceCacheUsageBytes() {
    return this.getResourceCacheUsage().bytes;
  }
  getResourceCachePurgeableBytes() {
    this._bind();
    return K._pencil_gr_context_get_resource_cache_purgeable_bytes(this.ptr) >>> 0;
  }
  freeGpuResources() {
    this._bind();
    K._pencil_gr_context_free_gpu_resources(this.ptr);
  }
  purgeUnlockedResources(value = false) {
    this._bind();
    K._pencil_gr_context_purge_unlocked_resources(this.ptr, +!!value);
  }
  performDeferredCleanup(arg1, value = false) {
    this._bind();
    K._pencil_gr_context_perform_deferred_cleanup(this.ptr, arg1, +!!value);
  }
  flush() {
    this._bind();
    K._pencil_gr_context_flush(this.ptr);
  }
  submit(value = false) {
    this._bind();
    K._pencil_gr_context_submit(this.ptr, +!!value);
  }
  flushAndSubmit(value = false) {
    this._bind();
    K._pencil_gr_context_flush_and_submit(this.ptr, +!!value);
  }
  abandonContext() {
    this._bind();
    K._pencil_gr_context_abandon(this.ptr);
  }
  isAbandoned() {
    return K._pencil_gr_context_is_abandoned(this.ptr) !== 0;
  }
  maxTextureSize() {
    return K._pencil_gr_context_max_texture_size(this.ptr);
  }
  maxRenderTargetSize() {
    return K._pencil_gr_context_max_render_target_size(this.ptr);
  }
  resetContext(value = wVe.All) {
    this._bind();
    K._pencil_gr_context_reset_context(this.ptr, value);
  }
  adoptTexture(arg1, arg2) {
    this._bind();
    let newId = K.GL.getNewId(K.GL.textures);
    K.GL.textures[newId] = arg1;
    arg1.name = newId;
    let result = K._pencil_gr_context_adopt_texture(
      this.ptr,
      newId,
      arg2.glFormat ?? TVe.RGBA8,
      arg2.width,
      arg2.height,
      +!!arg2.mipmapped,
      arg2.colorType ?? z3.RGBA_8888,
      arg2.alphaType ?? B3.Unpremul,
      arg2.colorSpace ?? M3.None,
      arg2.origin ?? CVe.TopLeft,
    );
    if (!result) K.GL.textures[newId] = null;
    else return new Z3(result);
  }
  releaseResourcesAndAbandonContext() {
    this._bind();
    K._pencil_gr_context_release_resources_and_abandon(this.ptr);
  }
  delete() {
    this.ptr &&= (this._bind(), K._pencil_gr_context_dispose(this.ptr), 0);
  }
};
var e6 = class value {
  constructor(arg1) {
    this._glHandle = 0;
    this.ptr = arg1;
  }
  _bind() {
    this._glHandle && K.GL.makeContextCurrent(this._glHandle);
  }
  static MakeSurface(arg1, arg2) {
    let result = K._pencil_surface_make_raster(arg1, arg2, z3.RGBA_8888, B3.Premul, M3.SRGB);
    return result ? new value(result) : void 0;
  }
  static MakeSurfaceWithInfo(arg1) {
    let result = K._pencil_surface_make_raster(
      arg1.width,
      arg1.height,
      arg1.colorType ?? z3.RGBA_8888,
      arg1.alphaType ?? B3.Premul,
      arg1.colorSpace ?? M3.SRGB,
    );
    return result ? new value(result) : void 0;
  }
  makeImageSnapshot(arg1) {
    this._bind();
    let number = 0;
    if (arg1 != null && arg1.length >= 4) {
      let value2 = U3,
        value3 = value2 >>> 2;
      K.HEAP32[value3] = arg1[0] | 0;
      K.HEAP32[value3 + 1] = arg1[1] | 0;
      K.HEAP32[value3 + 2] = arg1[2] | 0;
      K.HEAP32[value3 + 3] = arg1[3] | 0;
      number = value2;
    }
    return new Z3(K._pencil_surface_make_image_snapshot(this.ptr, number));
  }
  draw(arg1, arg2, arg3, value2 = P3.Nearest, value3 = F3.None, value4 = void 0) {
    this._bind();
    K._pencil_surface_draw_to_canvas(
      this.ptr,
      arg1.ptr,
      arg2,
      arg3,
      value2,
      value3,
      value4 ? value4.ptr : 0,
    );
  }
  makeSurface(arg1, value2 = 0) {
    this._bind();
    let result = K._pencil_surface_make_compatible_surface(
      this.ptr,
      arg1.width,
      arg1.height,
      arg1.colorType ?? z3.RGBA_8888,
      arg1.alphaType ?? B3.Premul,
      arg1.colorSpace ?? M3.SRGB,
      value2,
    );
    if (!result) return;
    let createObject2 = new value(result);
    createObject2._glHandle = this._glHandle;
    return createObject2;
  }
  width() {
    return K._pencil_surface_width(this.ptr);
  }
  height() {
    return K._pencil_surface_height(this.ptr);
  }
  sampleCnt() {
    return K._pencil_surface_sample_cnt(this.ptr);
  }
  makeImageFromTexture(arg1, arg2) {
    this._bind();
    let result = K._pencil_surface_make_image_from_texture(
      this.ptr,
      arg1,
      arg2.width,
      arg2.height,
      arg2.colorType ?? z3.RGBA_8888,
      arg2.alphaType ?? B3.Unpremul,
    );
    return result ? new Z3(result) : void 0;
  }
  imageInfo() {
    let value2 = U3;
    K._pencil_surface_image_info(this.ptr, value2);
    let value3 = value2 >>> 2;
    return {
      width: K.HEAP32[value3],
      height: K.HEAP32[value3 + 1],
      colorType: K.HEAP32[value3 + 2],
      alphaType: K.HEAP32[value3 + 3],
      colorSpace: K.HEAP32[value3 + 4],
    };
  }
  flush() {
    this._bind();
    K._pencil_surface_flush(this.ptr);
  }
  getCanvas() {
    this._bind();
    let value2 = new $3(K._pencil_surface_get_canvas(this.ptr));
    value2._glHandle = this._glHandle;
    return value2;
  }
  delete() {
    this.ptr &&= (this._bind(), K._pencil_surface_dispose(this.ptr), 0);
  }
};
function wHe(arg1) {
  K.GL.makeContextCurrent(arg1);
  let result = K._pencil_make_webgl_gr_context();
  return result ? new CHe(result, arg1) : void 0;
}

function THe(arg1, arg2, arg3, value = M3.SRGB, value2 = 0, value3 = 8) {
  let value4 = arg1._glHandle || (K.GL.currentContext ? K.GL.currentContext.handle : 0);
  value4 && K.GL.makeContextCurrent(value4);
  let result = K._pencil_make_onscreen_gl_surface(arg1.ptr, arg2, arg3, value, value2, value3);
  if (!result) return;
  let value5 = new e6(result);
  value5._glHandle = value4;
  return value5;
}

function EHe(arg1, arg2) {
  return e6.MakeSurface(arg1, arg2);
}

function DHe(arg1, arg2, value = 0) {
  arg1._glHandle && K.GL.makeContextCurrent(arg1._glHandle);
  let result = K._pencil_surface_make_render_target(
    arg1.ptr,
    arg2.width,
    arg2.height,
    arg2.colorType ?? z3.RGBA_8888,
    arg2.alphaType ?? B3.Premul,
    arg2.colorSpace ?? M3.SRGB,
    value,
  );
  if (!result) return;
  let value2 = new e6(result);
  value2._glHandle = arg1._glHandle;
  return value2;
}

function OHe(arg1, arg2) {
  let options = {
    majorVersion: 2,
    alpha: true,
    depth: true,
    stencil: true,
    antialias: false,
    premultipliedAlpha: true,
    preserveDrawingBuffer: false,
    enableExtensionsByDefault: true,
    failIfMajorPerformanceCaveat: false,
  };
  if (arg2)
    for (let value in arg2)
      Object.prototype.hasOwnProperty.call(arg2, value) && (options[value] = arg2[value]);
  let result = K.GL.createContext(arg1, options);
  return result
    ? (K.GL.makeContextCurrent(result),
      K.GL.currentContext.GLctx.getExtension(`WEBGL_debug_renderer_info`),
      result)
    : 0;
}

function kHe(arg1) {
  return !!K.GL.makeContextCurrent(arg1);
}

function AHe(arg1) {
  K.GL.deleteContext(arg1);
}

async function jHe(arg1) {
  let value = new AbortController();
  K = await vVe({
    wasmBinary: arg1?.wasmBinary,
    locateFile: arg1?.locateFile,
    onAbort: (event) => {
      let text = `pencil-wasm aborted`;
      event != null && event !== `` && (text = `pencil-wasm aborted: ${String(event)}`);
      value.abort(Error(text));
    },
  });
  U3 = K._malloc(256);
  K.pencilWriteStream = cHe;
  return {
    abortSignal: value.signal,
    Surface: e6,
    Canvas: $3,
    Paint: YVe,
    Path: J3,
    PathBuilder: XVe,
    Shader: X3,
    ImageFilter: ZVe,
    ColorFilter: tHe,
    Vertices: nHe,
    ContourMeasure: rHe,
    ContourMeasureIter: iHe,
    Image: Z3,
    Images: aHe,
    RuntimeEffect: oHe,
    PDFDocument: lHe,
    FontMgr: dHe,
    Typeface: uHe,
    Font: fHe,
    TextBlob: pHe,
    Picture: mHe,
    PictureRecorder: Q3,
    MaskFilter: QVe,
    Blender: $Ve,
    SkUnicodeImpl: hHe,
    TypefaceFontProvider: gHe,
    FontCollection: _He,
    ParagraphBuilder: SHe,
    Paragraph: xHe,
    PathEffect: eHe,
    GrDirectContext: CHe,
    XYWHRect: KVe,
    LTRBRect: qVe,
    RRectXY: JVe,
    PaintStyle: yVe,
    StrokeCap: bVe,
    StrokeJoin: xVe,
    TileMode: SVe,
    SurfaceOrigin: CVe,
    GLBackendState: wVe,
    GLTextureFormat: TVe,
    ClipOp: A3,
    VertexMode: jVe,
    PointMode: MVe,
    PathOp: NVe,
    FillType: PVe,
    BlendMode: N3,
    BlurStyle: EVe,
    FilterMode: P3,
    MipmapMode: F3,
    ImageFormat: RVe,
    TextAlign: IVe,
    TextDirection: LVe,
    TextEncoding: k3,
    FontSlant: I3,
    FontWeight: L3,
    FontWidth: R3,
    FontEdging: kVe,
    FontHinting: AVe,
    ColorType: z3,
    AlphaType: B3,
    ColorSpace: M3,
    ColorChannel: DVe,
    Path1DEffectStyle: OVe,
    PathVerb: zVe,
    SaveLayerFlag: BVe,
    SkSLVersion: HVe,
    createWebGLContext: OHe,
    setCurrentContext: kHe,
    deleteContext: AHe,
    GetWebGLContext: OHe,
    MakeWebGLContext: wHe,
    MakeOnScreenGLSurface: THe,
    MakeSurface: EHe,
    MakeRenderTarget: DHe,
  };
}

export {
  $4,
  B3,
  C3,
  CBe,
  D3,
  E3,
  FBe,
  GBe,
  Gze,
  HBe,
  IBe,
  J4,
  JBe,
  Jze,
  KBe,
  Kze,
  LBe,
  M3,
  MBe,
  NBe,
  O3,
  PBe,
  Q3,
  Q4,
  RBe,
  S3,
  SBe,
  T3,
  UBe,
  VBe,
  W4,
  WBe,
  X3,
  X4,
  XBe,
  Xze,
  Y4,
  YBe,
  Yze,
  Z4,
  ZBe,
  Zze,
  _3,
  _Be,
  a3,
  b3,
  c3,
  cVe,
  d3,
  e3,
  eBe,
  f3,
  g3,
  gBe,
  h3,
  hBe,
  i3,
  iBe,
  jBe,
  jHe,
  l3,
  lBe,
  lVe,
  m3,
  mBe,
  n3,
  nBe,
  nVe,
  o3,
  oBe,
  p3,
  pBe,
  q4,
  qBe,
  qze,
  r3,
  rBe,
  s3,
  sVe,
  t3,
  tBe,
  u3,
  uVe,
  v3,
  vBe,
  w3,
  x3,
  xBe,
  y3,
  z3,
};
