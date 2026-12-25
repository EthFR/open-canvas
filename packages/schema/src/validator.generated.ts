export type ValidationError = { path: string; message: string; unexpectedProperty?: boolean };

export type ValidationContext = { errors: ValidationError[]; partial: boolean; transform?: (tag: string, value: unknown) => unknown };

export function validate_variable(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "string") {
    ctx.errors.push({ path: path, message: "expected \"$variable\"" + ", got " + JSON.stringify(v) });
  } else if (!_re0.test(v)) {
    ctx.errors.push({ path: path, message: "expected \"$variable\"" + ", got " + JSON.stringify(v) });
  }
}

export function validate_booleanOrVariable(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v === "string") {
    const _v0: ValidationContext = { errors: [], partial: ctx.partial };
    let _v1 = false;
    if (!_v1) {
      const _v2: ValidationContext = { errors: [], partial: _v0.partial };
      validate_variable(v, _v2, path);
      if (_v2.errors.length === 0) _v1 = true;
    }
    if (!_v1) {
      _v0.errors.push({ path: path, message: "expected one of: \"$variable\"" + ", got " + JSON.stringify(v) });
    }
    if (_v0.errors.length > 0) {
      ctx.errors.push({ path: path, message: "expected either boolean or \"$variable\"" + ", got " + JSON.stringify(v) });
    }
  } else if (!(typeof v === "boolean")) {
    ctx.errors.push({ path: path, message: "expected either boolean or \"$variable\"" + ", got " + JSON.stringify(v) });
  }
}

export function validate_theme(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v3 = v as Record<string, unknown>;
    for (const _v4 of Object.keys(_v3)) {
      if (typeof _v3[_v4] !== "string") {
        ctx.errors.push({ path: path + "/" + _v4, message: "expected string" + ", got " + JSON.stringify(_v3[_v4]) });
      }
    }
  }
}

export function validate_color(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "string") {
    ctx.errors.push({ path: path, message: "expected color hex string (#RRGGBBAA, #RRGGBB or #RGB)" + ", got " + JSON.stringify(v) });
  } else if (!_re1.test(v)) {
    ctx.errors.push({ path: path, message: "expected color hex string (#RRGGBBAA, #RRGGBB or #RGB)" + ", got " + JSON.stringify(v) });
  }
}

export function validate_colorOrVariable(v: unknown, ctx: ValidationContext, path: string): void {
  let _v5 = false;
  if (!_v5) {
    const _v6: ValidationContext = { errors: [], partial: ctx.partial };
    validate_color(v, _v6, path);
    if (_v6.errors.length === 0) _v5 = true;
  }
  if (!_v5) {
    const _v7: ValidationContext = { errors: [], partial: ctx.partial };
    validate_variable(v, _v7, path);
    if (_v7.errors.length === 0) _v5 = true;
  }
  if (!_v5) {
    ctx.errors.push({ path: path, message: "expected either color hex string (#RRGGBBAA, #RRGGBB or #RGB) or \"$variable\"" + ", got " + JSON.stringify(v) });
  }
}

export function validate_numberOrVariable(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v === "string") {
    const _v8: ValidationContext = { errors: [], partial: ctx.partial };
    let _v9 = false;
    if (!_v9) {
      const _v10: ValidationContext = { errors: [], partial: _v8.partial };
      validate_variable(v, _v10, path);
      if (_v10.errors.length === 0) _v9 = true;
    }
    if (!_v9) {
      _v8.errors.push({ path: path, message: "expected one of: \"$variable\"" + ", got " + JSON.stringify(v) });
    }
    if (_v8.errors.length > 0) {
      ctx.errors.push({ path: path, message: "expected either number or \"$variable\"" + ", got " + JSON.stringify(v) });
    }
  } else if (!(typeof v === "number")) {
    ctx.errors.push({ path: path, message: "expected either number or \"$variable\"" + ", got " + JSON.stringify(v) });
  }
}

export function validate_stringOrVariable(v: unknown, ctx: ValidationContext, path: string): void {
  let _v11 = false;
  if (!_v11) {
    const _v12: ValidationContext = { errors: [], partial: ctx.partial };
    if (typeof v !== "string") {
      _v12.errors.push({ path: path, message: "expected string" + ", got " + JSON.stringify(v) });
    }
    if (_v12.errors.length === 0) _v11 = true;
  }
  if (!_v11) {
    const _v13: ValidationContext = { errors: [], partial: ctx.partial };
    validate_variable(v, _v13, path);
    if (_v13.errors.length === 0) _v11 = true;
  }
  if (!_v11) {
    ctx.errors.push({ path: path, message: "expected either string or \"$variable\"" + ", got " + JSON.stringify(v) });
  }
}

export function validate_position(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v14 = v as Record<string, unknown>;
    if (_v14["x"] !== undefined) {
      if (typeof _v14["x"] !== "number") {
        ctx.errors.push({ path: path + "/x", message: "expected number" + ", got " + JSON.stringify(_v14["x"]) });
      }
    }
    if (_v14["y"] !== undefined) {
      if (typeof _v14["y"] !== "number") {
        ctx.errors.push({ path: path + "/y", message: "expected number" + ", got " + JSON.stringify(_v14["y"]) });
      }
    }
  }
}

export function validate_entity(v: unknown, ctx: ValidationContext, path: string): void {
  validate_position(v, ctx, path);
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v15 = v as Record<string, unknown>;
    if (!ctx.partial && !("id" in _v15)) {
      ctx.errors.push({ path: path + "/id", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v15["id"] !== undefined) {
      if (typeof _v15["id"] !== "string") {
        ctx.errors.push({ path: path + "/id", message: "expected string without slashes" + ", got " + JSON.stringify(_v15["id"]) });
      } else if (!_re2.test(_v15["id"])) {
        ctx.errors.push({ path: path + "/id", message: "expected string without slashes" + ", got " + JSON.stringify(_v15["id"]) });
      }
    }
    if (_v15["name"] !== undefined) {
      if (typeof _v15["name"] !== "string") {
        ctx.errors.push({ path: path + "/name", message: "expected string" + ", got " + JSON.stringify(_v15["name"]) });
      }
    }
    if (_v15["context"] !== undefined) {
      if (typeof _v15["context"] !== "string") {
        ctx.errors.push({ path: path + "/context", message: "expected string" + ", got " + JSON.stringify(_v15["context"]) });
      }
    }
    if (_v15["theme"] !== undefined) {
      validate_theme(_v15["theme"], ctx, path + "/theme");
    }
    if (_v15["enabled"] !== undefined) {
      validate_booleanOrVariable(_v15["enabled"], ctx, path + "/enabled");
    }
    if (_v15["opacity"] !== undefined) {
      validate_numberOrVariable(_v15["opacity"], ctx, path + "/opacity");
    }
    if (_v15["flipX"] !== undefined) {
      validate_booleanOrVariable(_v15["flipX"], ctx, path + "/flipX");
    }
    if (_v15["flipY"] !== undefined) {
      validate_booleanOrVariable(_v15["flipY"], ctx, path + "/flipY");
    }
    if (_v15["layoutPosition"] !== undefined) {
      if (_v15["layoutPosition"] !== "auto" && _v15["layoutPosition"] !== "absolute") {
        ctx.errors.push({ path: path + "/layoutPosition", message: "expected one of: \"auto\", \"absolute\"" + ", got " + JSON.stringify(_v15["layoutPosition"]) });
      }
    }
    if (_v15["metadata"] !== undefined) {
      if (typeof _v15["metadata"] !== "object" || _v15["metadata"] === null) {
        ctx.errors.push({ path: path + "/metadata", message: "expected object" + ", got " + JSON.stringify(_v15["metadata"]) });
      } else {
        const _v16 = _v15["metadata"] as Record<string, unknown>;
        if (!ctx.partial && !("type" in _v16)) {
          ctx.errors.push({ path: path + "/metadata" + "/type", message: "missing required property" + ", got " + JSON.stringify(_v15["metadata"]) });
        } else if (_v16["type"] !== undefined) {
          if (typeof _v16["type"] !== "string") {
            ctx.errors.push({ path: path + "/metadata" + "/type", message: "expected string" + ", got " + JSON.stringify(_v16["type"]) });
          }
        }
      }
    }
    if (_v15["rotation"] !== undefined) {
      validate_numberOrVariable(_v15["rotation"], ctx, path + "/rotation");
    }
  }
}

export function validate_sizingBehavior(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "string") {
    ctx.errors.push({ path: path, message: "expected sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(v) });
  } else if (!_re3.test(v)) {
    ctx.errors.push({ path: path, message: "expected sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(v) });
  }
}

export function validate_size(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v17 = v as Record<string, unknown>;
    if (_v17["width"] !== undefined) {
      const _v18: ValidationContext = { errors: [], partial: ctx.partial };
      if (typeof _v17["width"] === "string") {
        const _v19: ValidationContext = { errors: [], partial: _v18.partial };
        let _v20 = false;
        if (!_v20) {
          const _v21: ValidationContext = { errors: [], partial: _v19.partial };
          validate_sizingBehavior(_v17["width"], _v21, path + "/width");
          if (_v21.errors.length === 0) _v20 = true;
        }
        if (!_v20) {
          _v19.errors.push({ path: path + "/width", message: "expected one of: sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["width"]) });
        }
        if (_v19.errors.length > 0) {
          _v18.errors.push({ path: path + "/width", message: "expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["width"]) });
        }
      } else if (!(typeof _v17["width"] === "number")) {
        _v18.errors.push({ path: path + "/width", message: "expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["width"]) });
      }
      if (_v18.errors.length > 0 && ctx.transform) {
        const _v22 = ctx.transform("sizingBehavior", _v17["width"]);
        if (_v22 !== undefined) _v17["width"] = _v22;
        if (typeof _v17["width"] === "string") {
          const _v23: ValidationContext = { errors: [], partial: ctx.partial };
          let _v24 = false;
          if (!_v24) {
            const _v25: ValidationContext = { errors: [], partial: _v23.partial };
            validate_sizingBehavior(_v17["width"], _v25, path + "/width");
            if (_v25.errors.length === 0) _v24 = true;
          }
          if (!_v24) {
            _v23.errors.push({ path: path + "/width", message: "expected one of: sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["width"]) });
          }
          if (_v23.errors.length > 0) {
            ctx.errors.push({ path: path + "/width", message: "expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["width"]) });
          }
        } else if (!(typeof _v17["width"] === "number")) {
          ctx.errors.push({ path: path + "/width", message: "expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["width"]) });
        }
      } else {
        for (const _e of _v18.errors) ctx.errors.push(_e);
      }
    }
    if (_v17["height"] !== undefined) {
      const _v26: ValidationContext = { errors: [], partial: ctx.partial };
      if (typeof _v17["height"] === "string") {
        const _v27: ValidationContext = { errors: [], partial: _v26.partial };
        let _v28 = false;
        if (!_v28) {
          const _v29: ValidationContext = { errors: [], partial: _v27.partial };
          validate_sizingBehavior(_v17["height"], _v29, path + "/height");
          if (_v29.errors.length === 0) _v28 = true;
        }
        if (!_v28) {
          _v27.errors.push({ path: path + "/height", message: "expected one of: sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["height"]) });
        }
        if (_v27.errors.length > 0) {
          _v26.errors.push({ path: path + "/height", message: "expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["height"]) });
        }
      } else if (!(typeof _v17["height"] === "number")) {
        _v26.errors.push({ path: path + "/height", message: "expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["height"]) });
      }
      if (_v26.errors.length > 0 && ctx.transform) {
        const _v30 = ctx.transform("sizingBehavior", _v17["height"]);
        if (_v30 !== undefined) _v17["height"] = _v30;
        if (typeof _v17["height"] === "string") {
          const _v31: ValidationContext = { errors: [], partial: ctx.partial };
          let _v32 = false;
          if (!_v32) {
            const _v33: ValidationContext = { errors: [], partial: _v31.partial };
            validate_sizingBehavior(_v17["height"], _v33, path + "/height");
            if (_v33.errors.length === 0) _v32 = true;
          }
          if (!_v32) {
            _v31.errors.push({ path: path + "/height", message: "expected one of: sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["height"]) });
          }
          if (_v31.errors.length > 0) {
            ctx.errors.push({ path: path + "/height", message: "expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["height"]) });
          }
        } else if (!(typeof _v17["height"] === "number")) {
          ctx.errors.push({ path: path + "/height", message: "expected either number or sizing behavior (fit_content or fill_container, with optional fallback size like fit_content(100))" + ", got " + JSON.stringify(_v17["height"]) });
        }
      } else {
        for (const _e of _v26.errors) ctx.errors.push(_e);
      }
    }
  }
}

export function validate_blendMode(v: unknown, ctx: ValidationContext, path: string): void {
  if (v !== "normal" && v !== "darken" && v !== "multiply" && v !== "linearBurn" && v !== "colorBurn" && v !== "light" && v !== "screen" && v !== "linearDodge" && v !== "colorDodge" && v !== "overlay" && v !== "softLight" && v !== "hardLight" && v !== "difference" && v !== "exclusion" && v !== "hue" && v !== "saturation" && v !== "color" && v !== "luminosity") {
    ctx.errors.push({ path: path, message: "expected one of: \"normal\", \"darken\", \"multiply\", \"linearBurn\", \"colorBurn\", \"light\", \"screen\", \"linearDodge\", \"colorDodge\", \"overlay\", \"softLight\", \"hardLight\", \"difference\", \"exclusion\", \"hue\", \"saturation\", \"color\", \"luminosity\"" + ", got " + JSON.stringify(v) });
  }
}

export function validate_shaderUniforms(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v34 = v as Record<string, unknown>;
    for (const _v35 of Object.keys(_v34)) {
      if (Array.isArray(_v34[_v35])) {
        if (_v34[_v35].length < 2) {
          ctx.errors.push({ path: path + "/" + _v35, message: "expected at least 2 items" + ", got " + JSON.stringify(_v34[_v35].length) });
        }
        if (_v34[_v35].length > 4) {
          ctx.errors.push({ path: path + "/" + _v35, message: "expected at most 4 items" + ", got " + JSON.stringify(_v34[_v35].length) });
        }
        for (let _v36 = 0; _v36 < _v34[_v35].length; _v36++) {
          if (typeof _v34[_v35][_v36] !== "number") {
            ctx.errors.push({ path: path + "/" + _v35 + "/" + _v36, message: "expected number" + ", got " + JSON.stringify(_v34[_v35][_v36]) });
          }
        }
      } else if (!(typeof _v34[_v35] === "number") && !(typeof _v34[_v35] === "boolean") && !(typeof _v34[_v35] === "string")) {
        ctx.errors.push({ path: path + "/" + _v35, message: "expected one of: number, boolean, string, number[]" + ", got " + JSON.stringify(_v34[_v35]) });
      }
    }
  }
}

export function validate_effect(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected {type: \"blur\" | \"background_blur\" | \"glass\" | \"shadow\" | \"shader\"}" + ", got " + JSON.stringify(v) });
  } else {
    const _v37 = v as Record<string, unknown>;
    switch (_v37["type"]) {
      case "blur":
        if (typeof v !== "object" || v === null) {
          ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
        } else {
          const _v38 = v as Record<string, unknown>;
          for (const _v39 of Object.keys(_v38)) {
            if (_v39 !== "enabled" && _v39 !== "type" && _v39 !== "radius") {
              ctx.errors.push({ path: path + "/" + _v39, message: "unexpected property, got " + JSON.stringify(_v39), unexpectedProperty: true });
            }
          }
          if (_v38["enabled"] !== undefined) {
            validate_booleanOrVariable(_v38["enabled"], ctx, path + "/enabled");
          }
          if (!ctx.partial && !("type" in _v38)) {
            ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
          } else if (_v38["type"] !== undefined) {
            if (_v38["type"] !== "blur") {
              ctx.errors.push({ path: path + "/type", message: "expected " + "\"blur\"" + ", got " + JSON.stringify(_v38["type"]) });
            }
          }
          if (_v38["radius"] !== undefined) {
            validate_numberOrVariable(_v38["radius"], ctx, path + "/radius");
          }
        }
        break;
      case "background_blur":
        if (typeof v !== "object" || v === null) {
          ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
        } else {
          const _v40 = v as Record<string, unknown>;
          for (const _v41 of Object.keys(_v40)) {
            if (_v41 !== "enabled" && _v41 !== "type" && _v41 !== "radius") {
              ctx.errors.push({ path: path + "/" + _v41, message: "unexpected property, got " + JSON.stringify(_v41), unexpectedProperty: true });
            }
          }
          if (_v40["enabled"] !== undefined) {
            validate_booleanOrVariable(_v40["enabled"], ctx, path + "/enabled");
          }
          if (!ctx.partial && !("type" in _v40)) {
            ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
          } else if (_v40["type"] !== undefined) {
            if (_v40["type"] !== "background_blur") {
              ctx.errors.push({ path: path + "/type", message: "expected " + "\"background_blur\"" + ", got " + JSON.stringify(_v40["type"]) });
            }
          }
          if (_v40["radius"] !== undefined) {
            validate_numberOrVariable(_v40["radius"], ctx, path + "/radius");
          }
        }
        break;
      case "glass":
        if (typeof v !== "object" || v === null) {
          ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
        } else {
          const _v42 = v as Record<string, unknown>;
          for (const _v43 of Object.keys(_v42)) {
            if (_v43 !== "enabled" && _v43 !== "type" && _v43 !== "tint" && _v43 !== "refraction" && _v43 !== "depth" && _v43 !== "blur") {
              ctx.errors.push({ path: path + "/" + _v43, message: "unexpected property, got " + JSON.stringify(_v43), unexpectedProperty: true });
            }
          }
          if (_v42["enabled"] !== undefined) {
            validate_booleanOrVariable(_v42["enabled"], ctx, path + "/enabled");
          }
          if (!ctx.partial && !("type" in _v42)) {
            ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
          } else if (_v42["type"] !== undefined) {
            if (_v42["type"] !== "glass") {
              ctx.errors.push({ path: path + "/type", message: "expected " + "\"glass\"" + ", got " + JSON.stringify(_v42["type"]) });
            }
          }
          if (_v42["tint"] !== undefined) {
            const _v44: ValidationContext = { errors: [], partial: ctx.partial };
            validate_colorOrVariable(_v42["tint"], _v44, path + "/tint");
            if (_v44.errors.length > 0 && ctx.transform) {
              const _v45 = ctx.transform("color", _v42["tint"]);
              if (_v45 !== undefined) _v42["tint"] = _v45;
              validate_colorOrVariable(_v42["tint"], ctx, path + "/tint");
            } else {
              for (const _e of _v44.errors) ctx.errors.push(_e);
            }
          }
          if (_v42["refraction"] !== undefined) {
            validate_numberOrVariable(_v42["refraction"], ctx, path + "/refraction");
          }
          if (_v42["depth"] !== undefined) {
            validate_numberOrVariable(_v42["depth"], ctx, path + "/depth");
          }
          if (_v42["blur"] !== undefined) {
            validate_numberOrVariable(_v42["blur"], ctx, path + "/blur");
          }
        }
        break;
      case "shadow":
        if (typeof v !== "object" || v === null) {
          ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
        } else {
          const _v46 = v as Record<string, unknown>;
          for (const _v47 of Object.keys(_v46)) {
            if (_v47 !== "type" && _v47 !== "enabled" && _v47 !== "shadowType" && _v47 !== "offset" && _v47 !== "blur" && _v47 !== "color" && _v47 !== "blendMode") {
              ctx.errors.push({ path: path + "/" + _v47, message: "unexpected property, got " + JSON.stringify(_v47), unexpectedProperty: true });
            }
          }
          if (!ctx.partial && !("type" in _v46)) {
            ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
          } else if (_v46["type"] !== undefined) {
            if (_v46["type"] !== "shadow") {
              ctx.errors.push({ path: path + "/type", message: "expected " + "\"shadow\"" + ", got " + JSON.stringify(_v46["type"]) });
            }
          }
          if (_v46["enabled"] !== undefined) {
            validate_booleanOrVariable(_v46["enabled"], ctx, path + "/enabled");
          }
          if (_v46["shadowType"] !== undefined) {
            if (_v46["shadowType"] !== "inner" && _v46["shadowType"] !== "outer") {
              ctx.errors.push({ path: path + "/shadowType", message: "expected one of: \"inner\", \"outer\"" + ", got " + JSON.stringify(_v46["shadowType"]) });
            }
          }
          if (_v46["offset"] !== undefined) {
            if (typeof _v46["offset"] !== "object" || _v46["offset"] === null) {
              ctx.errors.push({ path: path + "/offset", message: "expected object" + ", got " + JSON.stringify(_v46["offset"]) });
            } else {
              const _v48 = _v46["offset"] as Record<string, unknown>;
              for (const _v49 of Object.keys(_v48)) {
                if (_v49 !== "x" && _v49 !== "y") {
                  ctx.errors.push({ path: path + "/offset" + "/" + _v49, message: "unexpected property, got " + JSON.stringify(_v49), unexpectedProperty: true });
                }
              }
              if (!ctx.partial && !("x" in _v48)) {
                ctx.errors.push({ path: path + "/offset" + "/x", message: "missing required property" + ", got " + JSON.stringify(_v46["offset"]) });
              } else if (_v48["x"] !== undefined) {
                validate_numberOrVariable(_v48["x"], ctx, path + "/offset" + "/x");
              }
              if (!ctx.partial && !("y" in _v48)) {
                ctx.errors.push({ path: path + "/offset" + "/y", message: "missing required property" + ", got " + JSON.stringify(_v46["offset"]) });
              } else if (_v48["y"] !== undefined) {
                validate_numberOrVariable(_v48["y"], ctx, path + "/offset" + "/y");
              }
            }
          }
          if (_v46["blur"] !== undefined) {
            validate_numberOrVariable(_v46["blur"], ctx, path + "/blur");
          }
          if (_v46["color"] !== undefined) {
            const _v50: ValidationContext = { errors: [], partial: ctx.partial };
            validate_colorOrVariable(_v46["color"], _v50, path + "/color");
            if (_v50.errors.length > 0 && ctx.transform) {
              const _v51 = ctx.transform("color", _v46["color"]);
              if (_v51 !== undefined) _v46["color"] = _v51;
              validate_colorOrVariable(_v46["color"], ctx, path + "/color");
            } else {
              for (const _e of _v50.errors) ctx.errors.push(_e);
            }
          }
          if (_v46["blendMode"] !== undefined) {
            validate_blendMode(_v46["blendMode"], ctx, path + "/blendMode");
          }
        }
        break;
      case "shader":
        if (typeof v !== "object" || v === null) {
          ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
        } else {
          const _v52 = v as Record<string, unknown>;
          for (const _v53 of Object.keys(_v52)) {
            if (_v53 !== "type" && _v53 !== "enabled" && _v53 !== "url" && _v53 !== "uniforms") {
              ctx.errors.push({ path: path + "/" + _v53, message: "unexpected property, got " + JSON.stringify(_v53), unexpectedProperty: true });
            }
          }
          if (!ctx.partial && !("type" in _v52)) {
            ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
          } else if (_v52["type"] !== undefined) {
            if (_v52["type"] !== "shader") {
              ctx.errors.push({ path: path + "/type", message: "expected " + "\"shader\"" + ", got " + JSON.stringify(_v52["type"]) });
            }
          }
          if (_v52["enabled"] !== undefined) {
            validate_booleanOrVariable(_v52["enabled"], ctx, path + "/enabled");
          }
          if (!ctx.partial && !("url" in _v52)) {
            ctx.errors.push({ path: path + "/url", message: "missing required property" + ", got " + JSON.stringify(v) });
          } else if (_v52["url"] !== undefined) {
            if (typeof _v52["url"] !== "string") {
              ctx.errors.push({ path: path + "/url", message: "expected string" + ", got " + JSON.stringify(_v52["url"]) });
            }
          }
          if (_v52["uniforms"] !== undefined) {
            validate_shaderUniforms(_v52["uniforms"], ctx, path + "/uniforms");
          }
        }
        break;
      default:
        ctx.errors.push({ path: path + "/type", message: "expected one of: \"blur\", \"background_blur\", \"glass\", \"shadow\", \"shader\"" + ", got " + JSON.stringify(_v37["type"]) });
    }
  }
}

export function validate_effects(v: unknown, ctx: ValidationContext, path: string): void {
  if (Array.isArray(v)) {
    for (let _v54 = 0; _v54 < v.length; _v54++) {
      validate_effect(v[_v54], ctx, path + "/" + _v54);
    }
  } else {
    validate_effect(v, ctx, path);
  }
}

export function validate_canHaveEffects(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v55 = v as Record<string, unknown>;
    if (_v55["effect"] !== undefined) {
      validate_effects(_v55["effect"], ctx, path + "/effect");
    }
  }
}

export function validate_affineTransform(v: unknown, ctx: ValidationContext, path: string): void {
  if (!Array.isArray(v)) {
    ctx.errors.push({ path: path, message: "expected number[6]" + ", got " + JSON.stringify(v) });
  } else {
    if (v.length !== 6) {
      ctx.errors.push({ path: path, message: "expected number[6]" + ", got " + JSON.stringify(v) });
    } else {
      for (let _v56 = 0; _v56 < v.length; _v56++) {
        if (typeof v[_v56] !== "number") {
          ctx.errors.push({ path: path + "/" + _v56, message: "expected number" + ", got " + JSON.stringify(v[_v56]) });
        }
      }
    }
  }
}

export function validate_fill(v: unknown, ctx: ValidationContext, path: string): void {
  let _v57 = false;
  if (!_v57) {
    const _v58: ValidationContext = { errors: [], partial: ctx.partial };
    validate_colorOrVariable(v, _v58, path);
    if (_v58.errors.length === 0) _v57 = true;
  }
  if (!_v57) {
    if (typeof v !== "object" || v === null) {
      ctx.errors.push({ path: path, message: "expected one of: color hex string (#RRGGBBAA, #RRGGBB or #RGB), \"$variable\", {type: \"color\"}, {type: \"gradient\"}, {type: \"image\"}, {type: \"shader\"}, {type: \"mesh_gradient\"}" + ", got " + JSON.stringify(v) });
    } else {
      const _v59 = v as Record<string, unknown>;
      switch (_v59["type"]) {
        case "color":
          if (typeof v !== "object" || v === null) {
            ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
          } else {
            const _v60 = v as Record<string, unknown>;
            for (const _v61 of Object.keys(_v60)) {
              if (_v61 !== "type" && _v61 !== "enabled" && _v61 !== "blendMode" && _v61 !== "color") {
                ctx.errors.push({ path: path + "/" + _v61, message: "unexpected property, got " + JSON.stringify(_v61), unexpectedProperty: true });
              }
            }
            if (!ctx.partial && !("type" in _v60)) {
              ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
            } else if (_v60["type"] !== undefined) {
              if (_v60["type"] !== "color") {
                ctx.errors.push({ path: path + "/type", message: "expected " + "\"color\"" + ", got " + JSON.stringify(_v60["type"]) });
              }
            }
            if (_v60["enabled"] !== undefined) {
              validate_booleanOrVariable(_v60["enabled"], ctx, path + "/enabled");
            }
            if (_v60["blendMode"] !== undefined) {
              validate_blendMode(_v60["blendMode"], ctx, path + "/blendMode");
            }
            if (!ctx.partial && !("color" in _v60)) {
              ctx.errors.push({ path: path + "/color", message: "missing required property" + ", got " + JSON.stringify(v) });
            } else if (_v60["color"] !== undefined) {
              const _v62: ValidationContext = { errors: [], partial: ctx.partial };
              validate_colorOrVariable(_v60["color"], _v62, path + "/color");
              if (_v62.errors.length > 0 && ctx.transform) {
                const _v63 = ctx.transform("color", _v60["color"]);
                if (_v63 !== undefined) _v60["color"] = _v63;
                validate_colorOrVariable(_v60["color"], ctx, path + "/color");
              } else {
                for (const _e of _v62.errors) ctx.errors.push(_e);
              }
            }
          }
          break;
        case "gradient":
          if (typeof v !== "object" || v === null) {
            ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
          } else {
            const _v64 = v as Record<string, unknown>;
            for (const _v65 of Object.keys(_v64)) {
              if (_v65 !== "type" && _v65 !== "enabled" && _v65 !== "blendMode" && _v65 !== "gradientType" && _v65 !== "opacity" && _v65 !== "center" && _v65 !== "size" && _v65 !== "rotation" && _v65 !== "colors") {
                ctx.errors.push({ path: path + "/" + _v65, message: "unexpected property, got " + JSON.stringify(_v65), unexpectedProperty: true });
              }
            }
            if (!ctx.partial && !("type" in _v64)) {
              ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
            } else if (_v64["type"] !== undefined) {
              if (_v64["type"] !== "gradient") {
                ctx.errors.push({ path: path + "/type", message: "expected " + "\"gradient\"" + ", got " + JSON.stringify(_v64["type"]) });
              }
            }
            if (_v64["enabled"] !== undefined) {
              validate_booleanOrVariable(_v64["enabled"], ctx, path + "/enabled");
            }
            if (_v64["blendMode"] !== undefined) {
              validate_blendMode(_v64["blendMode"], ctx, path + "/blendMode");
            }
            if (_v64["gradientType"] !== undefined) {
              if (_v64["gradientType"] !== "linear" && _v64["gradientType"] !== "radial" && _v64["gradientType"] !== "angular") {
                ctx.errors.push({ path: path + "/gradientType", message: "expected one of: \"linear\", \"radial\", \"angular\"" + ", got " + JSON.stringify(_v64["gradientType"]) });
              }
            }
            if (_v64["opacity"] !== undefined) {
              validate_numberOrVariable(_v64["opacity"], ctx, path + "/opacity");
            }
            if (_v64["center"] !== undefined) {
              validate_position(_v64["center"], ctx, path + "/center");
            }
            if (_v64["size"] !== undefined) {
              if (typeof _v64["size"] !== "object" || _v64["size"] === null) {
                ctx.errors.push({ path: path + "/size", message: "expected object" + ", got " + JSON.stringify(_v64["size"]) });
              } else {
                const _v66 = _v64["size"] as Record<string, unknown>;
                for (const _v67 of Object.keys(_v66)) {
                  if (_v67 !== "width" && _v67 !== "height") {
                    ctx.errors.push({ path: path + "/size" + "/" + _v67, message: "unexpected property, got " + JSON.stringify(_v67), unexpectedProperty: true });
                  }
                }
                if (_v66["width"] !== undefined) {
                  validate_numberOrVariable(_v66["width"], ctx, path + "/size" + "/width");
                }
                if (_v66["height"] !== undefined) {
                  validate_numberOrVariable(_v66["height"], ctx, path + "/size" + "/height");
                }
              }
            }
            if (_v64["rotation"] !== undefined) {
              validate_numberOrVariable(_v64["rotation"], ctx, path + "/rotation");
            }
            if (_v64["colors"] !== undefined) {
              if (!Array.isArray(_v64["colors"])) {
                ctx.errors.push({ path: path + "/colors", message: "expected array" + ", got " + JSON.stringify(_v64["colors"]) });
              } else {
                if (_v64["colors"].length < 1) {
                  ctx.errors.push({ path: path + "/colors", message: "expected at least 1 items" + ", got " + JSON.stringify(_v64["colors"].length) });
                }
                for (let _v68 = 0; _v68 < _v64["colors"].length; _v68++) {
                  if (typeof _v64["colors"][_v68] !== "object" || _v64["colors"][_v68] === null) {
                    ctx.errors.push({ path: path + "/colors" + "/" + _v68, message: "expected object" + ", got " + JSON.stringify(_v64["colors"][_v68]) });
                  } else {
                    const _v69 = _v64["colors"][_v68] as Record<string, unknown>;
                    for (const _v70 of Object.keys(_v69)) {
                      if (_v70 !== "color" && _v70 !== "position") {
                        ctx.errors.push({ path: path + "/colors" + "/" + _v68 + "/" + _v70, message: "unexpected property, got " + JSON.stringify(_v70), unexpectedProperty: true });
                      }
                    }
                    if (!ctx.partial && !("color" in _v69)) {
                      ctx.errors.push({ path: path + "/colors" + "/" + _v68 + "/color", message: "missing required property" + ", got " + JSON.stringify(_v64["colors"][_v68]) });
                    } else if (_v69["color"] !== undefined) {
                      const _v71: ValidationContext = { errors: [], partial: ctx.partial };
                      validate_colorOrVariable(_v69["color"], _v71, path + "/colors" + "/" + _v68 + "/color");
                      if (_v71.errors.length > 0 && ctx.transform) {
                        const _v72 = ctx.transform("color", _v69["color"]);
                        if (_v72 !== undefined) _v69["color"] = _v72;
                        validate_colorOrVariable(_v69["color"], ctx, path + "/colors" + "/" + _v68 + "/color");
                      } else {
                        for (const _e of _v71.errors) ctx.errors.push(_e);
                      }
                    }
                    if (!ctx.partial && !("position" in _v69)) {
                      ctx.errors.push({ path: path + "/colors" + "/" + _v68 + "/position", message: "missing required property" + ", got " + JSON.stringify(_v64["colors"][_v68]) });
                    } else if (_v69["position"] !== undefined) {
                      validate_numberOrVariable(_v69["position"], ctx, path + "/colors" + "/" + _v68 + "/position");
                    }
                  }
                }
              }
            }
          }
          break;
        case "image":
          if (typeof v !== "object" || v === null) {
            ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
          } else {
            const _v73 = v as Record<string, unknown>;
            for (const _v74 of Object.keys(_v73)) {
              if (_v74 !== "type" && _v74 !== "enabled" && _v74 !== "blendMode" && _v74 !== "opacity" && _v74 !== "url" && _v74 !== "mode" && _v74 !== "transform") {
                ctx.errors.push({ path: path + "/" + _v74, message: "unexpected property, got " + JSON.stringify(_v74), unexpectedProperty: true });
              }
            }
            if (!ctx.partial && !("type" in _v73)) {
              ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
            } else if (_v73["type"] !== undefined) {
              if (_v73["type"] !== "image") {
                ctx.errors.push({ path: path + "/type", message: "expected " + "\"image\"" + ", got " + JSON.stringify(_v73["type"]) });
              }
            }
            if (_v73["enabled"] !== undefined) {
              validate_booleanOrVariable(_v73["enabled"], ctx, path + "/enabled");
            }
            if (_v73["blendMode"] !== undefined) {
              validate_blendMode(_v73["blendMode"], ctx, path + "/blendMode");
            }
            if (_v73["opacity"] !== undefined) {
              validate_numberOrVariable(_v73["opacity"], ctx, path + "/opacity");
            }
            if (_v73["url"] !== undefined) {
              if (typeof _v73["url"] !== "string") {
                ctx.errors.push({ path: path + "/url", message: "expected string" + ", got " + JSON.stringify(_v73["url"]) });
              }
            }
            if (_v73["mode"] !== undefined) {
              if (_v73["mode"] !== "cover" && _v73["mode"] !== "contain" && _v73["mode"] !== "stretch") {
                ctx.errors.push({ path: path + "/mode", message: "expected one of: \"cover\", \"contain\", \"stretch\"" + ", got " + JSON.stringify(_v73["mode"]) });
              }
            }
            if (_v73["transform"] !== undefined) {
              validate_affineTransform(_v73["transform"], ctx, path + "/transform");
            }
          }
          break;
        case "shader":
          if (typeof v !== "object" || v === null) {
            ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
          } else {
            const _v75 = v as Record<string, unknown>;
            for (const _v76 of Object.keys(_v75)) {
              if (_v76 !== "type" && _v76 !== "enabled" && _v76 !== "blendMode" && _v76 !== "opacity" && _v76 !== "url" && _v76 !== "uniforms") {
                ctx.errors.push({ path: path + "/" + _v76, message: "unexpected property, got " + JSON.stringify(_v76), unexpectedProperty: true });
              }
            }
            if (!ctx.partial && !("type" in _v75)) {
              ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
            } else if (_v75["type"] !== undefined) {
              if (_v75["type"] !== "shader") {
                ctx.errors.push({ path: path + "/type", message: "expected " + "\"shader\"" + ", got " + JSON.stringify(_v75["type"]) });
              }
            }
            if (_v75["enabled"] !== undefined) {
              validate_booleanOrVariable(_v75["enabled"], ctx, path + "/enabled");
            }
            if (_v75["blendMode"] !== undefined) {
              validate_blendMode(_v75["blendMode"], ctx, path + "/blendMode");
            }
            if (_v75["opacity"] !== undefined) {
              validate_numberOrVariable(_v75["opacity"], ctx, path + "/opacity");
            }
            if (!ctx.partial && !("url" in _v75)) {
              ctx.errors.push({ path: path + "/url", message: "missing required property" + ", got " + JSON.stringify(v) });
            } else if (_v75["url"] !== undefined) {
              if (typeof _v75["url"] !== "string") {
                ctx.errors.push({ path: path + "/url", message: "expected string" + ", got " + JSON.stringify(_v75["url"]) });
              }
            }
            if (_v75["uniforms"] !== undefined) {
              validate_shaderUniforms(_v75["uniforms"], ctx, path + "/uniforms");
            }
          }
          break;
        case "mesh_gradient":
          if (typeof v !== "object" || v === null) {
            ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
          } else {
            const _v77 = v as Record<string, unknown>;
            for (const _v78 of Object.keys(_v77)) {
              if (_v78 !== "type" && _v78 !== "enabled" && _v78 !== "blendMode" && _v78 !== "opacity" && _v78 !== "columns" && _v78 !== "rows" && _v78 !== "colors" && _v78 !== "points") {
                ctx.errors.push({ path: path + "/" + _v78, message: "unexpected property, got " + JSON.stringify(_v78), unexpectedProperty: true });
              }
            }
            if (!ctx.partial && !("type" in _v77)) {
              ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
            } else if (_v77["type"] !== undefined) {
              if (_v77["type"] !== "mesh_gradient") {
                ctx.errors.push({ path: path + "/type", message: "expected " + "\"mesh_gradient\"" + ", got " + JSON.stringify(_v77["type"]) });
              }
            }
            if (_v77["enabled"] !== undefined) {
              validate_booleanOrVariable(_v77["enabled"], ctx, path + "/enabled");
            }
            if (_v77["blendMode"] !== undefined) {
              validate_blendMode(_v77["blendMode"], ctx, path + "/blendMode");
            }
            if (_v77["opacity"] !== undefined) {
              validate_numberOrVariable(_v77["opacity"], ctx, path + "/opacity");
            }
            if (_v77["columns"] !== undefined) {
              if (typeof _v77["columns"] !== "number") {
                ctx.errors.push({ path: path + "/columns", message: "expected number" + ", got " + JSON.stringify(_v77["columns"]) });
              }
            }
            if (_v77["rows"] !== undefined) {
              if (typeof _v77["rows"] !== "number") {
                ctx.errors.push({ path: path + "/rows", message: "expected number" + ", got " + JSON.stringify(_v77["rows"]) });
              }
            }
            if (_v77["colors"] !== undefined) {
              if (!Array.isArray(_v77["colors"])) {
                ctx.errors.push({ path: path + "/colors", message: "expected array" + ", got " + JSON.stringify(_v77["colors"]) });
              } else {
                for (let _v79 = 0; _v79 < _v77["colors"].length; _v79++) {
                  const _v80: ValidationContext = { errors: [], partial: ctx.partial };
                  validate_colorOrVariable(_v77["colors"][_v79], _v80, path + "/colors" + "/" + _v79);
                  if (_v80.errors.length > 0 && ctx.transform) {
                    const _v81 = ctx.transform("color", _v77["colors"][_v79]);
                    if (_v81 !== undefined) _v77["colors"][_v79] = _v81;
                    validate_colorOrVariable(_v77["colors"][_v79], ctx, path + "/colors" + "/" + _v79);
                  } else {
                    for (const _e of _v80.errors) ctx.errors.push(_e);
                  }
                }
              }
            }
            if (_v77["points"] !== undefined) {
              if (!Array.isArray(_v77["points"])) {
                ctx.errors.push({ path: path + "/points", message: "expected array" + ", got " + JSON.stringify(_v77["points"]) });
              } else {
                for (let _v82 = 0; _v82 < _v77["points"].length; _v82++) {
                  if (Array.isArray(_v77["points"][_v82])) {
                    if (_v77["points"][_v82].length !== 2) {
                      ctx.errors.push({ path: path + "/points" + "/" + _v82, message: "expected either number[2] or object" + ", got " + JSON.stringify(_v77["points"][_v82]) });
                    } else {
                      for (let _v83 = 0; _v83 < _v77["points"][_v82].length; _v83++) {
                        if (typeof _v77["points"][_v82][_v83] !== "number") {
                          ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/" + _v83, message: "expected number" + ", got " + JSON.stringify(_v77["points"][_v82][_v83]) });
                        }
                      }
                    }
                  } else if (typeof _v77["points"][_v82] === "object" && _v77["points"][_v82] !== null) {
                    const _v84 = _v77["points"][_v82] as Record<string, unknown>;
                    for (const _v85 of Object.keys(_v84)) {
                      if (_v85 !== "position" && _v85 !== "leftHandle" && _v85 !== "rightHandle" && _v85 !== "topHandle" && _v85 !== "bottomHandle") {
                        ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/" + _v85, message: "unexpected property, got " + JSON.stringify(_v85), unexpectedProperty: true });
                      }
                    }
                    if (!ctx.partial && !("position" in _v84)) {
                      ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/position", message: "missing required property" + ", got " + JSON.stringify(_v77["points"][_v82]) });
                    } else if (_v84["position"] !== undefined) {
                      if (!Array.isArray(_v84["position"])) {
                        ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/position", message: "expected number[2]" + ", got " + JSON.stringify(_v84["position"]) });
                      } else {
                        if (_v84["position"].length !== 2) {
                          ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/position", message: "expected number[2]" + ", got " + JSON.stringify(_v84["position"]) });
                        } else {
                          for (let _v86 = 0; _v86 < _v84["position"].length; _v86++) {
                            if (typeof _v84["position"][_v86] !== "number") {
                              ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/position" + "/" + _v86, message: "expected number" + ", got " + JSON.stringify(_v84["position"][_v86]) });
                            }
                          }
                        }
                      }
                    }
                    if (_v84["leftHandle"] !== undefined) {
                      if (!Array.isArray(_v84["leftHandle"])) {
                        ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/leftHandle", message: "expected number[2]" + ", got " + JSON.stringify(_v84["leftHandle"]) });
                      } else {
                        if (_v84["leftHandle"].length !== 2) {
                          ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/leftHandle", message: "expected number[2]" + ", got " + JSON.stringify(_v84["leftHandle"]) });
                        } else {
                          for (let _v87 = 0; _v87 < _v84["leftHandle"].length; _v87++) {
                            if (typeof _v84["leftHandle"][_v87] !== "number") {
                              ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/leftHandle" + "/" + _v87, message: "expected number" + ", got " + JSON.stringify(_v84["leftHandle"][_v87]) });
                            }
                          }
                        }
                      }
                    }
                    if (_v84["rightHandle"] !== undefined) {
                      if (!Array.isArray(_v84["rightHandle"])) {
                        ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/rightHandle", message: "expected number[2]" + ", got " + JSON.stringify(_v84["rightHandle"]) });
                      } else {
                        if (_v84["rightHandle"].length !== 2) {
                          ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/rightHandle", message: "expected number[2]" + ", got " + JSON.stringify(_v84["rightHandle"]) });
                        } else {
                          for (let _v88 = 0; _v88 < _v84["rightHandle"].length; _v88++) {
                            if (typeof _v84["rightHandle"][_v88] !== "number") {
                              ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/rightHandle" + "/" + _v88, message: "expected number" + ", got " + JSON.stringify(_v84["rightHandle"][_v88]) });
                            }
                          }
                        }
                      }
                    }
                    if (_v84["topHandle"] !== undefined) {
                      if (!Array.isArray(_v84["topHandle"])) {
                        ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/topHandle", message: "expected number[2]" + ", got " + JSON.stringify(_v84["topHandle"]) });
                      } else {
                        if (_v84["topHandle"].length !== 2) {
                          ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/topHandle", message: "expected number[2]" + ", got " + JSON.stringify(_v84["topHandle"]) });
                        } else {
                          for (let _v89 = 0; _v89 < _v84["topHandle"].length; _v89++) {
                            if (typeof _v84["topHandle"][_v89] !== "number") {
                              ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/topHandle" + "/" + _v89, message: "expected number" + ", got " + JSON.stringify(_v84["topHandle"][_v89]) });
                            }
                          }
                        }
                      }
                    }
                    if (_v84["bottomHandle"] !== undefined) {
                      if (!Array.isArray(_v84["bottomHandle"])) {
                        ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/bottomHandle", message: "expected number[2]" + ", got " + JSON.stringify(_v84["bottomHandle"]) });
                      } else {
                        if (_v84["bottomHandle"].length !== 2) {
                          ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/bottomHandle", message: "expected number[2]" + ", got " + JSON.stringify(_v84["bottomHandle"]) });
                        } else {
                          for (let _v90 = 0; _v90 < _v84["bottomHandle"].length; _v90++) {
                            if (typeof _v84["bottomHandle"][_v90] !== "number") {
                              ctx.errors.push({ path: path + "/points" + "/" + _v82 + "/bottomHandle" + "/" + _v90, message: "expected number" + ", got " + JSON.stringify(_v84["bottomHandle"][_v90]) });
                            }
                          }
                        }
                      }
                    }
                  } else {
                    ctx.errors.push({ path: path + "/points" + "/" + _v82, message: "expected either number[2] or object" + ", got " + JSON.stringify(_v77["points"][_v82]) });
                  }
                }
              }
            }
          }
          break;
        default:
          ctx.errors.push({ path: path + "/type", message: "expected one of: \"color\", \"gradient\", \"image\", \"shader\", \"mesh_gradient\"" + ", got " + JSON.stringify(_v59["type"]) });
      }
    }
  }
}

export function validate_fills(v: unknown, ctx: ValidationContext, path: string): void {
  if (Array.isArray(v)) {
    for (let _v91 = 0; _v91 < v.length; _v91++) {
      const _v92: ValidationContext = { errors: [], partial: ctx.partial };
      validate_fill(v[_v91], _v92, path + "/" + _v91);
      if (_v92.errors.length > 0 && ctx.transform) {
        const _v93 = ctx.transform("color", v[_v91]);
        if (_v93 !== undefined) v[_v91] = _v93;
        validate_fill(v[_v91], ctx, path + "/" + _v91);
      } else {
        for (const _e of _v92.errors) ctx.errors.push(_e);
      }
    }
  } else {
    validate_fill(v, ctx, path);
  }
}

export function validate_canHaveStroke(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v94 = v as Record<string, unknown>;
    if (_v94["stroke"] !== undefined) {
      const _v95: ValidationContext = { errors: [], partial: ctx.partial };
      validate_fills(_v94["stroke"], _v95, path + "/stroke");
      if (_v95.errors.length > 0 && ctx.transform) {
        const _v96 = ctx.transform("color", _v94["stroke"]);
        if (_v96 !== undefined) _v94["stroke"] = _v96;
        validate_fills(_v94["stroke"], ctx, path + "/stroke");
      } else {
        for (const _e of _v95.errors) ctx.errors.push(_e);
      }
    }
    if (_v94["strokeWidth"] !== undefined) {
      let _v97 = false;
      if (!_v97) {
        const _v98: ValidationContext = { errors: [], partial: ctx.partial };
        validate_numberOrVariable(_v94["strokeWidth"], _v98, path + "/strokeWidth");
        if (_v98.errors.length === 0) _v97 = true;
      }
      if (!_v97) {
        const _v99: ValidationContext = { errors: [], partial: ctx.partial };
        if (typeof _v94["strokeWidth"] !== "object" || _v94["strokeWidth"] === null) {
          _v99.errors.push({ path: path + "/strokeWidth", message: "expected object" + ", got " + JSON.stringify(_v94["strokeWidth"]) });
        } else {
          const _v100 = _v94["strokeWidth"] as Record<string, unknown>;
          for (const _v101 of Object.keys(_v100)) {
            if (_v101 !== "top" && _v101 !== "right" && _v101 !== "bottom" && _v101 !== "left") {
              _v99.errors.push({ path: path + "/strokeWidth" + "/" + _v101, message: "unexpected property, got " + JSON.stringify(_v101), unexpectedProperty: true });
            }
          }
          if (_v100["top"] !== undefined) {
            validate_numberOrVariable(_v100["top"], _v99, path + "/strokeWidth" + "/top");
          }
          if (_v100["right"] !== undefined) {
            validate_numberOrVariable(_v100["right"], _v99, path + "/strokeWidth" + "/right");
          }
          if (_v100["bottom"] !== undefined) {
            validate_numberOrVariable(_v100["bottom"], _v99, path + "/strokeWidth" + "/bottom");
          }
          if (_v100["left"] !== undefined) {
            validate_numberOrVariable(_v100["left"], _v99, path + "/strokeWidth" + "/left");
          }
        }
        if (_v99.errors.length === 0) _v97 = true;
      }
      if (!_v97) {
        ctx.errors.push({ path: path + "/strokeWidth", message: "expected one of: number, \"$variable\", object" + ", got " + JSON.stringify(_v94["strokeWidth"]) });
      }
    }
    if (_v94["strokeLinecap"] !== undefined) {
      if (_v94["strokeLinecap"] !== "butt" && _v94["strokeLinecap"] !== "round" && _v94["strokeLinecap"] !== "square") {
        ctx.errors.push({ path: path + "/strokeLinecap", message: "expected one of: \"butt\", \"round\", \"square\"" + ", got " + JSON.stringify(_v94["strokeLinecap"]) });
      }
    }
    if (_v94["strokeLinejoin"] !== undefined) {
      if (_v94["strokeLinejoin"] !== "miter" && _v94["strokeLinejoin"] !== "bevel" && _v94["strokeLinejoin"] !== "round") {
        ctx.errors.push({ path: path + "/strokeLinejoin", message: "expected one of: \"miter\", \"bevel\", \"round\"" + ", got " + JSON.stringify(_v94["strokeLinejoin"]) });
      }
    }
    if (_v94["strokeAlignment"] !== undefined) {
      if (_v94["strokeAlignment"] !== "inner" && _v94["strokeAlignment"] !== "center" && _v94["strokeAlignment"] !== "outer") {
        ctx.errors.push({ path: path + "/strokeAlignment", message: "expected one of: \"inner\", \"center\", \"outer\"" + ", got " + JSON.stringify(_v94["strokeAlignment"]) });
      }
    }
    if (_v94["strokeDash"] !== undefined) {
      if (!Array.isArray(_v94["strokeDash"])) {
        ctx.errors.push({ path: path + "/strokeDash", message: "expected array" + ", got " + JSON.stringify(_v94["strokeDash"]) });
      } else {
        for (let _v102 = 0; _v102 < _v94["strokeDash"].length; _v102++) {
          if (typeof _v94["strokeDash"][_v102] !== "number") {
            ctx.errors.push({ path: path + "/strokeDash" + "/" + _v102, message: "expected number" + ", got " + JSON.stringify(_v94["strokeDash"][_v102]) });
          }
        }
      }
    }
  }
}

export function validate_canHaveGraphics(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v103 = v as Record<string, unknown>;
    if (_v103["fill"] !== undefined) {
      const _v104: ValidationContext = { errors: [], partial: ctx.partial };
      validate_fills(_v103["fill"], _v104, path + "/fill");
      if (_v104.errors.length > 0 && ctx.transform) {
        const _v105 = ctx.transform("color", _v103["fill"]);
        if (_v105 !== undefined) _v103["fill"] = _v105;
        validate_fills(_v103["fill"], ctx, path + "/fill");
      } else {
        for (const _e of _v104.errors) ctx.errors.push(_e);
      }
    }
  }
  validate_canHaveEffects(v, ctx, path);
  validate_canHaveStroke(v, ctx, path);
}

export function validate_rectangleish(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v106 = v as Record<string, unknown>;
    if (_v106["cornerRadius"] !== undefined) {
      if (Array.isArray(_v106["cornerRadius"])) {
        if (_v106["cornerRadius"].length !== 4) {
          ctx.errors.push({ path: path + "/cornerRadius", message: "expected one of: number, \"$variable\", (number | \"$variable\")[4]" + ", got " + JSON.stringify(_v106["cornerRadius"]) });
        } else {
          for (let _v107 = 0; _v107 < _v106["cornerRadius"].length; _v107++) {
            validate_numberOrVariable(_v106["cornerRadius"][_v107], ctx, path + "/cornerRadius" + "/" + _v107);
          }
        }
      } else {
        const _v108: ValidationContext = { errors: [], partial: ctx.partial };
        let _v109 = false;
        if (!_v109) {
          const _v110: ValidationContext = { errors: [], partial: _v108.partial };
          validate_numberOrVariable(_v106["cornerRadius"], _v110, path + "/cornerRadius");
          if (_v110.errors.length === 0) _v109 = true;
        }
        if (!_v109) {
          _v108.errors.push({ path: path + "/cornerRadius", message: "expected either number or \"$variable\"" + ", got " + JSON.stringify(_v106["cornerRadius"]) });
        }
        if (_v108.errors.length > 0) {
          ctx.errors.push({ path: path + "/cornerRadius", message: "expected one of: number, \"$variable\", (number | \"$variable\")[4]" + ", got " + JSON.stringify(_v106["cornerRadius"]) });
        }
      }
    }
  }
  validate_entity(v, ctx, path);
  validate_size(v, ctx, path);
  validate_canHaveGraphics(v, ctx, path);
}

export function validate_variant(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v111 = v as Record<string, unknown>;
    for (const _v112 of Object.keys(_v111)) {
      if (typeof _v111[_v112] !== "string") {
        ctx.errors.push({ path: path + "/" + _v112, message: "expected string" + ", got " + JSON.stringify(_v111[_v112]) });
      }
    }
  }
}

export function validate_reusable(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v113 = v as Record<string, unknown>;
    if (_v113["reusable"] !== undefined) {
      if (typeof _v113["reusable"] === "object" && _v113["reusable"] !== null) {
        validate_variant(_v113["reusable"], ctx, path + "/reusable");
      } else if (!(typeof _v113["reusable"] === "boolean")) {
        ctx.errors.push({ path: path + "/reusable", message: "expected either boolean or variant" + ", got " + JSON.stringify(_v113["reusable"]) });
      }
    }
  }
}

export function validate_layout(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v114 = v as Record<string, unknown>;
    if (_v114["layout"] !== undefined) {
      if (_v114["layout"] !== "none" && _v114["layout"] !== "vertical" && _v114["layout"] !== "horizontal") {
        ctx.errors.push({ path: path + "/layout", message: "expected one of: \"none\", \"vertical\", \"horizontal\"" + ", got " + JSON.stringify(_v114["layout"]) });
      }
    }
    if (_v114["gap"] !== undefined) {
      validate_numberOrVariable(_v114["gap"], ctx, path + "/gap");
    }
    if (_v114["layoutIncludeStroke"] !== undefined) {
      if (typeof _v114["layoutIncludeStroke"] !== "boolean") {
        ctx.errors.push({ path: path + "/layoutIncludeStroke", message: "expected boolean" + ", got " + JSON.stringify(_v114["layoutIncludeStroke"]) });
      }
    }
    if (_v114["padding"] !== undefined) {
      const _v115: ValidationContext = { errors: [], partial: ctx.partial };
      if (Array.isArray(_v114["padding"])) {
        let _v116 = false;
        if (!_v116) {
          const _v117: ValidationContext = { errors: [], partial: _v115.partial };
          if (_v114["padding"].length !== 2) {
            _v117.errors.push({ path: path + "/padding", message: "expected (number | \"$variable\")[2]" + ", got " + JSON.stringify(_v114["padding"]) });
          } else {
            for (let _v118 = 0; _v118 < _v114["padding"].length; _v118++) {
              validate_numberOrVariable(_v114["padding"][_v118], _v117, path + "/padding" + "/" + _v118);
            }
          }
          if (_v117.errors.length === 0) _v116 = true;
        }
        if (!_v116) {
          const _v119: ValidationContext = { errors: [], partial: _v115.partial };
          if (_v114["padding"].length !== 4) {
            _v119.errors.push({ path: path + "/padding", message: "expected (number | \"$variable\")[4]" + ", got " + JSON.stringify(_v114["padding"]) });
          } else {
            for (let _v120 = 0; _v120 < _v114["padding"].length; _v120++) {
              validate_numberOrVariable(_v114["padding"][_v120], _v119, path + "/padding" + "/" + _v120);
            }
          }
          if (_v119.errors.length === 0) _v116 = true;
        }
        if (!_v116) {
          _v115.errors.push({ path: path + "/padding", message: "expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable" + ", got " + JSON.stringify(_v114["padding"]) });
        }
      } else {
        const _v121: ValidationContext = { errors: [], partial: _v115.partial };
        let _v122 = false;
        if (!_v122) {
          const _v123: ValidationContext = { errors: [], partial: _v121.partial };
          validate_numberOrVariable(_v114["padding"], _v123, path + "/padding");
          if (_v123.errors.length === 0) _v122 = true;
        }
        if (!_v122) {
          _v121.errors.push({ path: path + "/padding", message: "expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable" + ", got " + JSON.stringify(_v114["padding"]) });
        }
        if (_v121.errors.length > 0) {
          _v115.errors.push({ path: path + "/padding", message: "expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable" + ", got " + JSON.stringify(_v114["padding"]) });
        }
      }
      if (_v115.errors.length > 0 && ctx.transform) {
        const _v124 = ctx.transform("padding", _v114["padding"]);
        if (_v124 !== undefined) _v114["padding"] = _v124;
        if (Array.isArray(_v114["padding"])) {
          let _v125 = false;
          if (!_v125) {
            const _v126: ValidationContext = { errors: [], partial: ctx.partial };
            if (_v114["padding"].length !== 2) {
              _v126.errors.push({ path: path + "/padding", message: "expected (number | \"$variable\")[2]" + ", got " + JSON.stringify(_v114["padding"]) });
            } else {
              for (let _v127 = 0; _v127 < _v114["padding"].length; _v127++) {
                validate_numberOrVariable(_v114["padding"][_v127], _v126, path + "/padding" + "/" + _v127);
              }
            }
            if (_v126.errors.length === 0) _v125 = true;
          }
          if (!_v125) {
            const _v128: ValidationContext = { errors: [], partial: ctx.partial };
            if (_v114["padding"].length !== 4) {
              _v128.errors.push({ path: path + "/padding", message: "expected (number | \"$variable\")[4]" + ", got " + JSON.stringify(_v114["padding"]) });
            } else {
              for (let _v129 = 0; _v129 < _v114["padding"].length; _v129++) {
                validate_numberOrVariable(_v114["padding"][_v129], _v128, path + "/padding" + "/" + _v129);
              }
            }
            if (_v128.errors.length === 0) _v125 = true;
          }
          if (!_v125) {
            ctx.errors.push({ path: path + "/padding", message: "expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable" + ", got " + JSON.stringify(_v114["padding"]) });
          }
        } else {
          const _v130: ValidationContext = { errors: [], partial: ctx.partial };
          let _v131 = false;
          if (!_v131) {
            const _v132: ValidationContext = { errors: [], partial: _v130.partial };
            validate_numberOrVariable(_v114["padding"], _v132, path + "/padding");
            if (_v132.errors.length === 0) _v131 = true;
          }
          if (!_v131) {
            _v130.errors.push({ path: path + "/padding", message: "expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable" + ", got " + JSON.stringify(_v114["padding"]) });
          }
          if (_v130.errors.length > 0) {
            ctx.errors.push({ path: path + "/padding", message: "expected number, [vertical, horizontal], or [top, right, bottom, left], each value can be a number or variable" + ", got " + JSON.stringify(_v114["padding"]) });
          }
        }
      } else {
        for (const _e of _v115.errors) ctx.errors.push(_e);
      }
    }
    if (_v114["justifyContent"] !== undefined) {
      const _v133: ValidationContext = { errors: [], partial: ctx.partial };
      if (_v114["justifyContent"] !== "start" && _v114["justifyContent"] !== "center" && _v114["justifyContent"] !== "end" && _v114["justifyContent"] !== "space_between" && _v114["justifyContent"] !== "space_around") {
        _v133.errors.push({ path: path + "/justifyContent", message: "expected one of: \"start\", \"center\", \"end\", \"space_between\", \"space_around\"" + ", got " + JSON.stringify(_v114["justifyContent"]) });
      }
      if (_v133.errors.length > 0 && ctx.transform) {
        const _v134 = ctx.transform("justifyContent", _v114["justifyContent"]);
        if (_v134 !== undefined) _v114["justifyContent"] = _v134;
        if (_v114["justifyContent"] !== "start" && _v114["justifyContent"] !== "center" && _v114["justifyContent"] !== "end" && _v114["justifyContent"] !== "space_between" && _v114["justifyContent"] !== "space_around") {
          ctx.errors.push({ path: path + "/justifyContent", message: "expected one of: \"start\", \"center\", \"end\", \"space_between\", \"space_around\"" + ", got " + JSON.stringify(_v114["justifyContent"]) });
        }
      } else {
        for (const _e of _v133.errors) ctx.errors.push(_e);
      }
    }
    if (_v114["alignItems"] !== undefined) {
      const _v135: ValidationContext = { errors: [], partial: ctx.partial };
      if (_v114["alignItems"] !== "start" && _v114["alignItems"] !== "center" && _v114["alignItems"] !== "end") {
        _v135.errors.push({ path: path + "/alignItems", message: "expected one of: \"start\", \"center\", \"end\"" + ", got " + JSON.stringify(_v114["alignItems"]) });
      }
      if (_v135.errors.length > 0 && ctx.transform) {
        const _v136 = ctx.transform("alignItems", _v114["alignItems"]);
        if (_v136 !== undefined) _v114["alignItems"] = _v136;
        if (_v114["alignItems"] !== "start" && _v114["alignItems"] !== "center" && _v114["alignItems"] !== "end") {
          ctx.errors.push({ path: path + "/alignItems", message: "expected one of: \"start\", \"center\", \"end\"" + ", got " + JSON.stringify(_v114["alignItems"]) });
        }
      } else {
        for (const _e of _v135.errors) ctx.errors.push(_e);
      }
    }
  }
}

export function validate_variants(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v137 = v as Record<string, unknown>;
    for (const _v138 of Object.keys(_v137)) {
      if (_v138 !== "type" && _v138 !== "reusable" && _v138 !== "clip" && _v138 !== "placeholder" && _v138 !== "cornerRadius" && _v138 !== "x" && _v138 !== "y" && _v138 !== "id" && _v138 !== "name" && _v138 !== "context" && _v138 !== "theme" && _v138 !== "enabled" && _v138 !== "opacity" && _v138 !== "flipX" && _v138 !== "flipY" && _v138 !== "layoutPosition" && _v138 !== "metadata" && _v138 !== "rotation" && _v138 !== "width" && _v138 !== "height" && _v138 !== "fill" && _v138 !== "effect" && _v138 !== "stroke" && _v138 !== "strokeWidth" && _v138 !== "strokeLinecap" && _v138 !== "strokeLinejoin" && _v138 !== "strokeAlignment" && _v138 !== "strokeDash" && _v138 !== "children" && _v138 !== "layout" && _v138 !== "gap" && _v138 !== "layoutIncludeStroke" && _v138 !== "padding" && _v138 !== "justifyContent" && _v138 !== "alignItems") {
        if (ctx.transform) {
          const _v139 = ctx.transform("propertyAlias", _v138);
          if (typeof _v139 === "string" && (_v139 === "type" || _v139 === "reusable" || _v139 === "clip" || _v139 === "placeholder" || _v139 === "cornerRadius" || _v139 === "x" || _v139 === "y" || _v139 === "id" || _v139 === "name" || _v139 === "context" || _v139 === "theme" || _v139 === "enabled" || _v139 === "opacity" || _v139 === "flipX" || _v139 === "flipY" || _v139 === "layoutPosition" || _v139 === "metadata" || _v139 === "rotation" || _v139 === "width" || _v139 === "height" || _v139 === "fill" || _v139 === "effect" || _v139 === "stroke" || _v139 === "strokeWidth" || _v139 === "strokeLinecap" || _v139 === "strokeLinejoin" || _v139 === "strokeAlignment" || _v139 === "strokeDash" || _v139 === "children" || _v139 === "layout" || _v139 === "gap" || _v139 === "layoutIncludeStroke" || _v139 === "padding" || _v139 === "justifyContent" || _v139 === "alignItems") && !(_v139 in _v137)) {
            _v137[_v139] = _v137[_v138];
            delete _v137[_v138];
            continue;
          }
        }
        ctx.errors.push({ path: path + "/" + _v138, message: "unexpected property, got " + JSON.stringify(_v138), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v137)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v137["type"] !== undefined) {
      if (_v137["type"] !== "variants") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"variants\"" + ", got " + JSON.stringify(_v137["type"]) });
      }
    }
    if (_v137["reusable"] !== undefined) {
      if (typeof _v137["reusable"] !== "object" || _v137["reusable"] === null) {
        ctx.errors.push({ path: path + "/reusable", message: "expected object" + ", got " + JSON.stringify(_v137["reusable"]) });
      } else {
        const _v140 = _v137["reusable"] as Record<string, unknown>;
        for (const _v141 of Object.keys(_v140)) {
          if (!Array.isArray(_v140[_v141])) {
            ctx.errors.push({ path: path + "/reusable" + "/" + _v141, message: "expected array" + ", got " + JSON.stringify(_v140[_v141]) });
          } else {
            for (let _v142 = 0; _v142 < _v140[_v141].length; _v142++) {
              if (typeof _v140[_v141][_v142] !== "string") {
                ctx.errors.push({ path: path + "/reusable" + "/" + _v141 + "/" + _v142, message: "expected string" + ", got " + JSON.stringify(_v140[_v141][_v142]) });
              }
            }
          }
        }
      }
    }
    if (_v137["clip"] !== undefined) {
      validate_booleanOrVariable(_v137["clip"], ctx, path + "/clip");
    }
    if (_v137["placeholder"] !== undefined) {
      if (typeof _v137["placeholder"] !== "boolean") {
        ctx.errors.push({ path: path + "/placeholder", message: "expected boolean" + ", got " + JSON.stringify(_v137["placeholder"]) });
      }
    }
  }
  validate_rectangleish(v, ctx, path);
  validate_canHaveChildren(v, ctx, path);
  validate_layout(v, ctx, path);
}

export function validate_group(v: unknown, ctx: ValidationContext, path: string): void {
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_canHaveChildren(v, ctx, path);
  validate_canHaveEffects(v, ctx, path);
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v143 = v as Record<string, unknown>;
    for (const _v144 of Object.keys(_v143)) {
      if (_v144 !== "type" && _v144 !== "width" && _v144 !== "height" && _v144 !== "x" && _v144 !== "y" && _v144 !== "id" && _v144 !== "name" && _v144 !== "context" && _v144 !== "theme" && _v144 !== "enabled" && _v144 !== "opacity" && _v144 !== "flipX" && _v144 !== "flipY" && _v144 !== "layoutPosition" && _v144 !== "metadata" && _v144 !== "rotation" && _v144 !== "reusable" && _v144 !== "children" && _v144 !== "effect") {
        ctx.errors.push({ path: path + "/" + _v144, message: "unexpected property, got " + JSON.stringify(_v144), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v143)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v143["type"] !== undefined) {
      if (_v143["type"] !== "group") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"group\"" + ", got " + JSON.stringify(_v143["type"]) });
      }
    }
    if (_v143["width"] !== undefined) {
      const _v145: ValidationContext = { errors: [], partial: ctx.partial };
      validate_sizingBehavior(_v143["width"], _v145, path + "/width");
      if (_v145.errors.length > 0 && ctx.transform) {
        const _v146 = ctx.transform("sizingBehavior", _v143["width"]);
        if (_v146 !== undefined) _v143["width"] = _v146;
        validate_sizingBehavior(_v143["width"], ctx, path + "/width");
      } else {
        for (const _e of _v145.errors) ctx.errors.push(_e);
      }
    }
    if (_v143["height"] !== undefined) {
      const _v147: ValidationContext = { errors: [], partial: ctx.partial };
      validate_sizingBehavior(_v143["height"], _v147, path + "/height");
      if (_v147.errors.length > 0 && ctx.transform) {
        const _v148 = ctx.transform("sizingBehavior", _v143["height"]);
        if (_v148 !== undefined) _v143["height"] = _v148;
        validate_sizingBehavior(_v143["height"], ctx, path + "/height");
      } else {
        for (const _e of _v147.errors) ctx.errors.push(_e);
      }
    }
  }
}

export function validate_rectangle(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v149 = v as Record<string, unknown>;
    for (const _v150 of Object.keys(_v149)) {
      if (_v150 !== "type" && _v150 !== "cornerRadius" && _v150 !== "x" && _v150 !== "y" && _v150 !== "id" && _v150 !== "name" && _v150 !== "context" && _v150 !== "theme" && _v150 !== "enabled" && _v150 !== "opacity" && _v150 !== "flipX" && _v150 !== "flipY" && _v150 !== "layoutPosition" && _v150 !== "metadata" && _v150 !== "rotation" && _v150 !== "width" && _v150 !== "height" && _v150 !== "fill" && _v150 !== "effect" && _v150 !== "stroke" && _v150 !== "strokeWidth" && _v150 !== "strokeLinecap" && _v150 !== "strokeLinejoin" && _v150 !== "strokeAlignment" && _v150 !== "strokeDash" && _v150 !== "reusable") {
        if (ctx.transform) {
          const _v151 = ctx.transform("propertyAlias", _v150);
          if (typeof _v151 === "string" && (_v151 === "type" || _v151 === "cornerRadius" || _v151 === "x" || _v151 === "y" || _v151 === "id" || _v151 === "name" || _v151 === "context" || _v151 === "theme" || _v151 === "enabled" || _v151 === "opacity" || _v151 === "flipX" || _v151 === "flipY" || _v151 === "layoutPosition" || _v151 === "metadata" || _v151 === "rotation" || _v151 === "width" || _v151 === "height" || _v151 === "fill" || _v151 === "effect" || _v151 === "stroke" || _v151 === "strokeWidth" || _v151 === "strokeLinecap" || _v151 === "strokeLinejoin" || _v151 === "strokeAlignment" || _v151 === "strokeDash" || _v151 === "reusable") && !(_v151 in _v149)) {
            _v149[_v151] = _v149[_v150];
            delete _v149[_v150];
            continue;
          }
        }
        ctx.errors.push({ path: path + "/" + _v150, message: "unexpected property, got " + JSON.stringify(_v150), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v149)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v149["type"] !== undefined) {
      if (_v149["type"] !== "rectangle") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"rectangle\"" + ", got " + JSON.stringify(_v149["type"]) });
      }
    }
  }
  validate_rectangleish(v, ctx, path);
  validate_reusable(v, ctx, path);
}

export function validate_ellipse(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v152 = v as Record<string, unknown>;
    for (const _v153 of Object.keys(_v152)) {
      if (_v153 !== "type" && _v153 !== "innerRadius" && _v153 !== "startAngle" && _v153 !== "sweepAngle" && _v153 !== "x" && _v153 !== "y" && _v153 !== "id" && _v153 !== "name" && _v153 !== "context" && _v153 !== "theme" && _v153 !== "enabled" && _v153 !== "opacity" && _v153 !== "flipX" && _v153 !== "flipY" && _v153 !== "layoutPosition" && _v153 !== "metadata" && _v153 !== "rotation" && _v153 !== "reusable" && _v153 !== "width" && _v153 !== "height" && _v153 !== "fill" && _v153 !== "effect" && _v153 !== "stroke" && _v153 !== "strokeWidth" && _v153 !== "strokeLinecap" && _v153 !== "strokeLinejoin" && _v153 !== "strokeAlignment" && _v153 !== "strokeDash") {
        if (ctx.transform) {
          const _v154 = ctx.transform("propertyAlias", _v153);
          if (typeof _v154 === "string" && (_v154 === "type" || _v154 === "innerRadius" || _v154 === "startAngle" || _v154 === "sweepAngle" || _v154 === "x" || _v154 === "y" || _v154 === "id" || _v154 === "name" || _v154 === "context" || _v154 === "theme" || _v154 === "enabled" || _v154 === "opacity" || _v154 === "flipX" || _v154 === "flipY" || _v154 === "layoutPosition" || _v154 === "metadata" || _v154 === "rotation" || _v154 === "reusable" || _v154 === "width" || _v154 === "height" || _v154 === "fill" || _v154 === "effect" || _v154 === "stroke" || _v154 === "strokeWidth" || _v154 === "strokeLinecap" || _v154 === "strokeLinejoin" || _v154 === "strokeAlignment" || _v154 === "strokeDash") && !(_v154 in _v152)) {
            _v152[_v154] = _v152[_v153];
            delete _v152[_v153];
            continue;
          }
        }
        ctx.errors.push({ path: path + "/" + _v153, message: "unexpected property, got " + JSON.stringify(_v153), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v152)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v152["type"] !== undefined) {
      if (_v152["type"] !== "ellipse") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"ellipse\"" + ", got " + JSON.stringify(_v152["type"]) });
      }
    }
    if (_v152["innerRadius"] !== undefined) {
      validate_numberOrVariable(_v152["innerRadius"], ctx, path + "/innerRadius");
    }
    if (_v152["startAngle"] !== undefined) {
      validate_numberOrVariable(_v152["startAngle"], ctx, path + "/startAngle");
    }
    if (_v152["sweepAngle"] !== undefined) {
      validate_numberOrVariable(_v152["sweepAngle"], ctx, path + "/sweepAngle");
    }
  }
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_size(v, ctx, path);
  validate_canHaveGraphics(v, ctx, path);
}

export function validate_line(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v155 = v as Record<string, unknown>;
    for (const _v156 of Object.keys(_v155)) {
      if (_v156 !== "type" && _v156 !== "x" && _v156 !== "y" && _v156 !== "id" && _v156 !== "name" && _v156 !== "context" && _v156 !== "theme" && _v156 !== "enabled" && _v156 !== "opacity" && _v156 !== "flipX" && _v156 !== "flipY" && _v156 !== "layoutPosition" && _v156 !== "metadata" && _v156 !== "rotation" && _v156 !== "reusable" && _v156 !== "width" && _v156 !== "height" && _v156 !== "fill" && _v156 !== "effect" && _v156 !== "stroke" && _v156 !== "strokeWidth" && _v156 !== "strokeLinecap" && _v156 !== "strokeLinejoin" && _v156 !== "strokeAlignment" && _v156 !== "strokeDash") {
        if (ctx.transform) {
          const _v157 = ctx.transform("propertyAlias", _v156);
          if (typeof _v157 === "string" && (_v157 === "type" || _v157 === "x" || _v157 === "y" || _v157 === "id" || _v157 === "name" || _v157 === "context" || _v157 === "theme" || _v157 === "enabled" || _v157 === "opacity" || _v157 === "flipX" || _v157 === "flipY" || _v157 === "layoutPosition" || _v157 === "metadata" || _v157 === "rotation" || _v157 === "reusable" || _v157 === "width" || _v157 === "height" || _v157 === "fill" || _v157 === "effect" || _v157 === "stroke" || _v157 === "strokeWidth" || _v157 === "strokeLinecap" || _v157 === "strokeLinejoin" || _v157 === "strokeAlignment" || _v157 === "strokeDash") && !(_v157 in _v155)) {
            _v155[_v157] = _v155[_v156];
            delete _v155[_v156];
            continue;
          }
        }
        ctx.errors.push({ path: path + "/" + _v156, message: "unexpected property, got " + JSON.stringify(_v156), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v155)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v155["type"] !== undefined) {
      if (_v155["type"] !== "line") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"line\"" + ", got " + JSON.stringify(_v155["type"]) });
      }
    }
  }
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_size(v, ctx, path);
  validate_canHaveGraphics(v, ctx, path);
}

export function validate_path(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v158 = v as Record<string, unknown>;
    for (const _v159 of Object.keys(_v158)) {
      if (_v159 !== "fillRule" && _v159 !== "geometry" && _v159 !== "viewBox" && _v159 !== "x" && _v159 !== "y" && _v159 !== "id" && _v159 !== "name" && _v159 !== "context" && _v159 !== "theme" && _v159 !== "enabled" && _v159 !== "opacity" && _v159 !== "flipX" && _v159 !== "flipY" && _v159 !== "layoutPosition" && _v159 !== "metadata" && _v159 !== "rotation" && _v159 !== "reusable" && _v159 !== "width" && _v159 !== "height" && _v159 !== "fill" && _v159 !== "effect" && _v159 !== "stroke" && _v159 !== "strokeWidth" && _v159 !== "strokeLinecap" && _v159 !== "strokeLinejoin" && _v159 !== "strokeAlignment" && _v159 !== "strokeDash" && _v159 !== "type") {
        if (ctx.transform) {
          const _v160 = ctx.transform("propertyAlias", _v159);
          if (typeof _v160 === "string" && (_v160 === "fillRule" || _v160 === "geometry" || _v160 === "viewBox" || _v160 === "x" || _v160 === "y" || _v160 === "id" || _v160 === "name" || _v160 === "context" || _v160 === "theme" || _v160 === "enabled" || _v160 === "opacity" || _v160 === "flipX" || _v160 === "flipY" || _v160 === "layoutPosition" || _v160 === "metadata" || _v160 === "rotation" || _v160 === "reusable" || _v160 === "width" || _v160 === "height" || _v160 === "fill" || _v160 === "effect" || _v160 === "stroke" || _v160 === "strokeWidth" || _v160 === "strokeLinecap" || _v160 === "strokeLinejoin" || _v160 === "strokeAlignment" || _v160 === "strokeDash" || _v160 === "type") && !(_v160 in _v158)) {
            _v158[_v160] = _v158[_v159];
            delete _v158[_v159];
            continue;
          }
        }
      }
    }
    if (_v158["fillRule"] !== undefined) {
      if (_v158["fillRule"] !== "nonzero" && _v158["fillRule"] !== "evenodd") {
        ctx.errors.push({ path: path + "/fillRule", message: "expected one of: \"nonzero\", \"evenodd\"" + ", got " + JSON.stringify(_v158["fillRule"]) });
      }
    }
    if (_v158["geometry"] !== undefined) {
      if (typeof _v158["geometry"] !== "string") {
        ctx.errors.push({ path: path + "/geometry", message: "expected string" + ", got " + JSON.stringify(_v158["geometry"]) });
      }
    }
    if (_v158["viewBox"] !== undefined) {
      if (!Array.isArray(_v158["viewBox"])) {
        ctx.errors.push({ path: path + "/viewBox", message: "expected number[4]" + ", got " + JSON.stringify(_v158["viewBox"]) });
      } else {
        if (_v158["viewBox"].length !== 4) {
          ctx.errors.push({ path: path + "/viewBox", message: "expected number[4]" + ", got " + JSON.stringify(_v158["viewBox"]) });
        } else {
          for (let _v161 = 0; _v161 < _v158["viewBox"].length; _v161++) {
            if (typeof _v158["viewBox"][_v161] !== "number") {
              ctx.errors.push({ path: path + "/viewBox" + "/" + _v161, message: "expected number" + ", got " + JSON.stringify(_v158["viewBox"][_v161]) });
            }
          }
        }
      }
    }
  }
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_size(v, ctx, path);
  validate_canHaveGraphics(v, ctx, path);
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v162 = v as Record<string, unknown>;
    for (const _v163 of Object.keys(_v162)) {
      if (_v163 !== "type" && _v163 !== "fillRule" && _v163 !== "geometry" && _v163 !== "viewBox" && _v163 !== "x" && _v163 !== "y" && _v163 !== "id" && _v163 !== "name" && _v163 !== "context" && _v163 !== "theme" && _v163 !== "enabled" && _v163 !== "opacity" && _v163 !== "flipX" && _v163 !== "flipY" && _v163 !== "layoutPosition" && _v163 !== "metadata" && _v163 !== "rotation" && _v163 !== "reusable" && _v163 !== "width" && _v163 !== "height" && _v163 !== "fill" && _v163 !== "effect" && _v163 !== "stroke" && _v163 !== "strokeWidth" && _v163 !== "strokeLinecap" && _v163 !== "strokeLinejoin" && _v163 !== "strokeAlignment" && _v163 !== "strokeDash") {
        ctx.errors.push({ path: path + "/" + _v163, message: "unexpected property, got " + JSON.stringify(_v163), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v162)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v162["type"] !== undefined) {
      if (_v162["type"] !== "path") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"path\"" + ", got " + JSON.stringify(_v162["type"]) });
      }
    }
  }
}

export function validate_polygon(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v164 = v as Record<string, unknown>;
    for (const _v165 of Object.keys(_v164)) {
      if (_v165 !== "type" && _v165 !== "polygonCount" && _v165 !== "cornerRadius" && _v165 !== "x" && _v165 !== "y" && _v165 !== "id" && _v165 !== "name" && _v165 !== "context" && _v165 !== "theme" && _v165 !== "enabled" && _v165 !== "opacity" && _v165 !== "flipX" && _v165 !== "flipY" && _v165 !== "layoutPosition" && _v165 !== "metadata" && _v165 !== "rotation" && _v165 !== "reusable" && _v165 !== "width" && _v165 !== "height" && _v165 !== "fill" && _v165 !== "effect" && _v165 !== "stroke" && _v165 !== "strokeWidth" && _v165 !== "strokeLinecap" && _v165 !== "strokeLinejoin" && _v165 !== "strokeAlignment" && _v165 !== "strokeDash") {
        if (ctx.transform) {
          const _v166 = ctx.transform("propertyAlias", _v165);
          if (typeof _v166 === "string" && (_v166 === "type" || _v166 === "polygonCount" || _v166 === "cornerRadius" || _v166 === "x" || _v166 === "y" || _v166 === "id" || _v166 === "name" || _v166 === "context" || _v166 === "theme" || _v166 === "enabled" || _v166 === "opacity" || _v166 === "flipX" || _v166 === "flipY" || _v166 === "layoutPosition" || _v166 === "metadata" || _v166 === "rotation" || _v166 === "reusable" || _v166 === "width" || _v166 === "height" || _v166 === "fill" || _v166 === "effect" || _v166 === "stroke" || _v166 === "strokeWidth" || _v166 === "strokeLinecap" || _v166 === "strokeLinejoin" || _v166 === "strokeAlignment" || _v166 === "strokeDash") && !(_v166 in _v164)) {
            _v164[_v166] = _v164[_v165];
            delete _v164[_v165];
            continue;
          }
        }
        ctx.errors.push({ path: path + "/" + _v165, message: "unexpected property, got " + JSON.stringify(_v165), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v164)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v164["type"] !== undefined) {
      if (_v164["type"] !== "polygon") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"polygon\"" + ", got " + JSON.stringify(_v164["type"]) });
      }
    }
    if (_v164["polygonCount"] !== undefined) {
      validate_numberOrVariable(_v164["polygonCount"], ctx, path + "/polygonCount");
    }
    if (_v164["cornerRadius"] !== undefined) {
      validate_numberOrVariable(_v164["cornerRadius"], ctx, path + "/cornerRadius");
    }
  }
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_size(v, ctx, path);
  validate_canHaveGraphics(v, ctx, path);
}

export function validate_textStyle(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v167 = v as Record<string, unknown>;
    if (_v167["fontFamily"] !== undefined) {
      validate_stringOrVariable(_v167["fontFamily"], ctx, path + "/fontFamily");
    }
    if (_v167["fontSize"] !== undefined) {
      validate_numberOrVariable(_v167["fontSize"], ctx, path + "/fontSize");
    }
    if (_v167["fontWeight"] !== undefined) {
      const _v168: ValidationContext = { errors: [], partial: ctx.partial };
      validate_stringOrVariable(_v167["fontWeight"], _v168, path + "/fontWeight");
      if (_v168.errors.length > 0 && ctx.transform) {
        const _v169 = ctx.transform("fontWeight", _v167["fontWeight"]);
        if (_v169 !== undefined) _v167["fontWeight"] = _v169;
        validate_stringOrVariable(_v167["fontWeight"], ctx, path + "/fontWeight");
      } else {
        for (const _e of _v168.errors) ctx.errors.push(_e);
      }
    }
    if (_v167["letterSpacing"] !== undefined) {
      validate_numberOrVariable(_v167["letterSpacing"], ctx, path + "/letterSpacing");
    }
    if (_v167["fontStyle"] !== undefined) {
      validate_stringOrVariable(_v167["fontStyle"], ctx, path + "/fontStyle");
    }
    if (_v167["underline"] !== undefined) {
      validate_booleanOrVariable(_v167["underline"], ctx, path + "/underline");
    }
    if (_v167["lineHeight"] !== undefined) {
      validate_numberOrVariable(_v167["lineHeight"], ctx, path + "/lineHeight");
    }
    if (_v167["textAlign"] !== undefined) {
      const _v170: ValidationContext = { errors: [], partial: ctx.partial };
      if (_v167["textAlign"] !== "left" && _v167["textAlign"] !== "center" && _v167["textAlign"] !== "right" && _v167["textAlign"] !== "justify") {
        _v170.errors.push({ path: path + "/textAlign", message: "expected one of: \"left\", \"center\", \"right\", \"justify\"" + ", got " + JSON.stringify(_v167["textAlign"]) });
      }
      if (_v170.errors.length > 0 && ctx.transform) {
        const _v171 = ctx.transform("textAlign", _v167["textAlign"]);
        if (_v171 !== undefined) _v167["textAlign"] = _v171;
        if (_v167["textAlign"] !== "left" && _v167["textAlign"] !== "center" && _v167["textAlign"] !== "right" && _v167["textAlign"] !== "justify") {
          ctx.errors.push({ path: path + "/textAlign", message: "expected one of: \"left\", \"center\", \"right\", \"justify\"" + ", got " + JSON.stringify(_v167["textAlign"]) });
        }
      } else {
        for (const _e of _v170.errors) ctx.errors.push(_e);
      }
    }
    if (_v167["textAlignVertical"] !== undefined) {
      const _v172: ValidationContext = { errors: [], partial: ctx.partial };
      if (_v167["textAlignVertical"] !== "top" && _v167["textAlignVertical"] !== "middle" && _v167["textAlignVertical"] !== "bottom") {
        _v172.errors.push({ path: path + "/textAlignVertical", message: "expected one of: \"top\", \"middle\", \"bottom\"" + ", got " + JSON.stringify(_v167["textAlignVertical"]) });
      }
      if (_v172.errors.length > 0 && ctx.transform) {
        const _v173 = ctx.transform("textAlignVertical", _v167["textAlignVertical"]);
        if (_v173 !== undefined) _v167["textAlignVertical"] = _v173;
        if (_v167["textAlignVertical"] !== "top" && _v167["textAlignVertical"] !== "middle" && _v167["textAlignVertical"] !== "bottom") {
          ctx.errors.push({ path: path + "/textAlignVertical", message: "expected one of: \"top\", \"middle\", \"bottom\"" + ", got " + JSON.stringify(_v167["textAlignVertical"]) });
        }
      } else {
        for (const _e of _v172.errors) ctx.errors.push(_e);
      }
    }
    if (_v167["strikethrough"] !== undefined) {
      validate_booleanOrVariable(_v167["strikethrough"], ctx, path + "/strikethrough");
    }
    if (_v167["href"] !== undefined) {
      if (typeof _v167["href"] !== "string") {
        ctx.errors.push({ path: path + "/href", message: "expected string" + ", got " + JSON.stringify(_v167["href"]) });
      }
    }
  }
}

export function validate_textContent(v: unknown, ctx: ValidationContext, path: string): void {
  if (Array.isArray(v)) {
    for (let _v174 = 0; _v174 < v.length; _v174++) {
      validate_textStyle(v[_v174], ctx, path + "/" + _v174);
      if (typeof v[_v174] !== "object" || v[_v174] === null) {
        ctx.errors.push({ path: path + "/" + _v174, message: "expected object" + ", got " + JSON.stringify(v[_v174]) });
      } else {
        const _v175 = v[_v174] as Record<string, unknown>;
        for (const _v176 of Object.keys(_v175)) {
          if (_v176 !== "content" && _v176 !== "fontFamily" && _v176 !== "fontSize" && _v176 !== "fontWeight" && _v176 !== "letterSpacing" && _v176 !== "fontStyle" && _v176 !== "underline" && _v176 !== "lineHeight" && _v176 !== "textAlign" && _v176 !== "textAlignVertical" && _v176 !== "strikethrough" && _v176 !== "href") {
            ctx.errors.push({ path: path + "/" + _v174 + "/" + _v176, message: "unexpected property, got " + JSON.stringify(_v176), unexpectedProperty: true });
          }
        }
        if (_v175["content"] !== undefined) {
          if (typeof _v175["content"] !== "string") {
            ctx.errors.push({ path: path + "/" + _v174 + "/content", message: "expected string" + ", got " + JSON.stringify(_v175["content"]) });
          }
        }
      }
    }
  } else if (!(typeof v === "string")) {
    ctx.errors.push({ path: path, message: "expected either string or textStyle[]" + ", got " + JSON.stringify(v) });
  }
}

export function validate_text(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v177 = v as Record<string, unknown>;
    for (const _v178 of Object.keys(_v177)) {
      if (_v178 !== "type" && _v178 !== "content" && _v178 !== "textGrowth" && _v178 !== "x" && _v178 !== "y" && _v178 !== "id" && _v178 !== "name" && _v178 !== "context" && _v178 !== "theme" && _v178 !== "enabled" && _v178 !== "opacity" && _v178 !== "flipX" && _v178 !== "flipY" && _v178 !== "layoutPosition" && _v178 !== "metadata" && _v178 !== "rotation" && _v178 !== "reusable" && _v178 !== "width" && _v178 !== "height" && _v178 !== "fill" && _v178 !== "effect" && _v178 !== "stroke" && _v178 !== "strokeWidth" && _v178 !== "strokeLinecap" && _v178 !== "strokeLinejoin" && _v178 !== "strokeAlignment" && _v178 !== "strokeDash" && _v178 !== "fontFamily" && _v178 !== "fontSize" && _v178 !== "fontWeight" && _v178 !== "letterSpacing" && _v178 !== "fontStyle" && _v178 !== "underline" && _v178 !== "lineHeight" && _v178 !== "textAlign" && _v178 !== "textAlignVertical" && _v178 !== "strikethrough" && _v178 !== "href") {
        if (ctx.transform) {
          const _v179 = ctx.transform("propertyAlias", _v178);
          if (typeof _v179 === "string" && (_v179 === "type" || _v179 === "content" || _v179 === "textGrowth" || _v179 === "x" || _v179 === "y" || _v179 === "id" || _v179 === "name" || _v179 === "context" || _v179 === "theme" || _v179 === "enabled" || _v179 === "opacity" || _v179 === "flipX" || _v179 === "flipY" || _v179 === "layoutPosition" || _v179 === "metadata" || _v179 === "rotation" || _v179 === "reusable" || _v179 === "width" || _v179 === "height" || _v179 === "fill" || _v179 === "effect" || _v179 === "stroke" || _v179 === "strokeWidth" || _v179 === "strokeLinecap" || _v179 === "strokeLinejoin" || _v179 === "strokeAlignment" || _v179 === "strokeDash" || _v179 === "fontFamily" || _v179 === "fontSize" || _v179 === "fontWeight" || _v179 === "letterSpacing" || _v179 === "fontStyle" || _v179 === "underline" || _v179 === "lineHeight" || _v179 === "textAlign" || _v179 === "textAlignVertical" || _v179 === "strikethrough" || _v179 === "href") && !(_v179 in _v177)) {
            _v177[_v179] = _v177[_v178];
            delete _v177[_v178];
            continue;
          }
        }
        ctx.errors.push({ path: path + "/" + _v178, message: "unexpected property, got " + JSON.stringify(_v178), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v177)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v177["type"] !== undefined) {
      if (_v177["type"] !== "text") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"text\"" + ", got " + JSON.stringify(_v177["type"]) });
      }
    }
    if (_v177["content"] !== undefined) {
      validate_textContent(_v177["content"], ctx, path + "/content");
    }
    if (_v177["textGrowth"] !== undefined) {
      const _v180: ValidationContext = { errors: [], partial: ctx.partial };
      if (_v177["textGrowth"] !== "auto" && _v177["textGrowth"] !== "fixed-width" && _v177["textGrowth"] !== "fixed-width-height") {
        _v180.errors.push({ path: path + "/textGrowth", message: "expected one of: \"auto\", \"fixed-width\", \"fixed-width-height\"" + ", got " + JSON.stringify(_v177["textGrowth"]) });
      }
      if (_v180.errors.length > 0 && ctx.transform) {
        const _v181 = ctx.transform("textGrowth", _v177["textGrowth"]);
        if (_v181 !== undefined) _v177["textGrowth"] = _v181;
        if (_v177["textGrowth"] !== "auto" && _v177["textGrowth"] !== "fixed-width" && _v177["textGrowth"] !== "fixed-width-height") {
          ctx.errors.push({ path: path + "/textGrowth", message: "expected one of: \"auto\", \"fixed-width\", \"fixed-width-height\"" + ", got " + JSON.stringify(_v177["textGrowth"]) });
        }
      } else {
        for (const _e of _v180.errors) ctx.errors.push(_e);
      }
    }
  }
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_size(v, ctx, path);
  validate_canHaveGraphics(v, ctx, path);
  validate_textStyle(v, ctx, path);
}

export function validate_note(v: unknown, ctx: ValidationContext, path: string): void {
  validate_entity(v, ctx, path);
  validate_size(v, ctx, path);
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v182 = v as Record<string, unknown>;
    for (const _v183 of Object.keys(_v182)) {
      if (_v183 !== "type" && _v183 !== "content" && _v183 !== "color" && _v183 !== "x" && _v183 !== "y" && _v183 !== "id" && _v183 !== "name" && _v183 !== "context" && _v183 !== "theme" && _v183 !== "enabled" && _v183 !== "opacity" && _v183 !== "flipX" && _v183 !== "flipY" && _v183 !== "layoutPosition" && _v183 !== "metadata" && _v183 !== "rotation" && _v183 !== "width" && _v183 !== "height") {
        ctx.errors.push({ path: path + "/" + _v183, message: "unexpected property, got " + JSON.stringify(_v183), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v182)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v182["type"] !== undefined) {
      if (_v182["type"] !== "note") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"note\"" + ", got " + JSON.stringify(_v182["type"]) });
      }
    }
    if (_v182["content"] !== undefined) {
      validate_textContent(_v182["content"], ctx, path + "/content");
    }
    if (_v182["color"] !== undefined) {
      const _v184: ValidationContext = { errors: [], partial: ctx.partial };
      validate_colorOrVariable(_v182["color"], _v184, path + "/color");
      if (_v184.errors.length > 0 && ctx.transform) {
        const _v185 = ctx.transform("color", _v182["color"]);
        if (_v185 !== undefined) _v182["color"] = _v185;
        validate_colorOrVariable(_v182["color"], ctx, path + "/color");
      } else {
        for (const _e of _v184.errors) ctx.errors.push(_e);
      }
    }
  }
}

export function validate_icon(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v186 = v as Record<string, unknown>;
    for (const _v187 of Object.keys(_v186)) {
      if (_v187 !== "type" && _v187 !== "library" && _v187 !== "icon" && _v187 !== "weight" && _v187 !== "fill" && _v187 !== "x" && _v187 !== "y" && _v187 !== "id" && _v187 !== "name" && _v187 !== "context" && _v187 !== "theme" && _v187 !== "enabled" && _v187 !== "opacity" && _v187 !== "flipX" && _v187 !== "flipY" && _v187 !== "layoutPosition" && _v187 !== "metadata" && _v187 !== "rotation" && _v187 !== "reusable" && _v187 !== "width" && _v187 !== "height" && _v187 !== "effect") {
        if (ctx.transform) {
          const _v188 = ctx.transform("iconAlias", _v187);
          if (typeof _v188 === "string" && (_v188 === "type" || _v188 === "library" || _v188 === "icon" || _v188 === "weight" || _v188 === "fill" || _v188 === "x" || _v188 === "y" || _v188 === "id" || _v188 === "name" || _v188 === "context" || _v188 === "theme" || _v188 === "enabled" || _v188 === "opacity" || _v188 === "flipX" || _v188 === "flipY" || _v188 === "layoutPosition" || _v188 === "metadata" || _v188 === "rotation" || _v188 === "reusable" || _v188 === "width" || _v188 === "height" || _v188 === "effect") && !(_v188 in _v186)) {
            _v186[_v188] = _v186[_v187];
            delete _v186[_v187];
            continue;
          }
        }
        ctx.errors.push({ path: path + "/" + _v187, message: "unexpected property, got " + JSON.stringify(_v187), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v186)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v186["type"] !== undefined) {
      if (_v186["type"] !== "icon") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"icon\"" + ", got " + JSON.stringify(_v186["type"]) });
      }
    }
    if (_v186["library"] !== undefined) {
      validate_stringOrVariable(_v186["library"], ctx, path + "/library");
    }
    if (_v186["icon"] !== undefined) {
      validate_stringOrVariable(_v186["icon"], ctx, path + "/icon");
    }
    if (_v186["weight"] !== undefined) {
      validate_numberOrVariable(_v186["weight"], ctx, path + "/weight");
    }
    if (_v186["fill"] !== undefined) {
      const _v189: ValidationContext = { errors: [], partial: ctx.partial };
      validate_fills(_v186["fill"], _v189, path + "/fill");
      if (_v189.errors.length > 0 && ctx.transform) {
        const _v190 = ctx.transform("color", _v186["fill"]);
        if (_v190 !== undefined) _v186["fill"] = _v190;
        validate_fills(_v186["fill"], ctx, path + "/fill");
      } else {
        for (const _e of _v189.errors) ctx.errors.push(_e);
      }
    }
  }
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_size(v, ctx, path);
  validate_canHaveEffects(v, ctx, path);
}

export function validate_script(v: unknown, ctx: ValidationContext, path: string): void {
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_size(v, ctx, path);
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v191 = v as Record<string, unknown>;
    for (const _v192 of Object.keys(_v191)) {
      if (_v192 !== "type" && _v192 !== "clip" && _v192 !== "scriptUri" && _v192 !== "inputs" && _v192 !== "x" && _v192 !== "y" && _v192 !== "id" && _v192 !== "name" && _v192 !== "context" && _v192 !== "theme" && _v192 !== "enabled" && _v192 !== "opacity" && _v192 !== "flipX" && _v192 !== "flipY" && _v192 !== "layoutPosition" && _v192 !== "metadata" && _v192 !== "rotation" && _v192 !== "reusable" && _v192 !== "width" && _v192 !== "height") {
        ctx.errors.push({ path: path + "/" + _v192, message: "unexpected property, got " + JSON.stringify(_v192), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v191)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v191["type"] !== undefined) {
      if (_v191["type"] !== "script") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"script\"" + ", got " + JSON.stringify(_v191["type"]) });
      }
    }
    if (_v191["clip"] !== undefined) {
      validate_booleanOrVariable(_v191["clip"], ctx, path + "/clip");
    }
    if (_v191["scriptUri"] !== undefined) {
      if (typeof _v191["scriptUri"] !== "string") {
        ctx.errors.push({ path: path + "/scriptUri", message: "expected string" + ", got " + JSON.stringify(_v191["scriptUri"]) });
      }
    }
    if (_v191["inputs"] !== undefined) {
      if (typeof _v191["inputs"] !== "object" || _v191["inputs"] === null) {
        ctx.errors.push({ path: path + "/inputs", message: "expected object" + ", got " + JSON.stringify(_v191["inputs"]) });
      } else {
        const _v193 = _v191["inputs"] as Record<string, unknown>;
        for (const _v194 of Object.keys(_v193)) {
          if (typeof _v193[_v194] === "string") {
            const _v195: ValidationContext = { errors: [], partial: ctx.partial };
            let _v196 = false;
            if (!_v196) {
              const _v197: ValidationContext = { errors: [], partial: _v195.partial };
              if (typeof _v193[_v194] !== "string") {
                _v197.errors.push({ path: path + "/inputs" + "/" + _v194, message: "expected string" + ", got " + JSON.stringify(_v193[_v194]) });
              }
              if (_v197.errors.length === 0) _v196 = true;
            }
            if (!_v196) {
              const _v198: ValidationContext = { errors: [], partial: _v195.partial };
              validate_variable(_v193[_v194], _v198, path + "/inputs" + "/" + _v194);
              if (_v198.errors.length === 0) _v196 = true;
            }
            if (!_v196) {
              _v195.errors.push({ path: path + "/inputs" + "/" + _v194, message: "expected either string or \"$variable\"" + ", got " + JSON.stringify(_v193[_v194]) });
            }
            if (_v195.errors.length > 0) {
              ctx.errors.push({ path: path + "/inputs" + "/" + _v194, message: "expected one of: string, number, boolean, \"$variable\"" + ", got " + JSON.stringify(_v193[_v194]) });
            }
          } else if (!(typeof _v193[_v194] === "number") && !(typeof _v193[_v194] === "boolean")) {
            ctx.errors.push({ path: path + "/inputs" + "/" + _v194, message: "expected one of: string, number, boolean, \"$variable\"" + ", got " + JSON.stringify(_v193[_v194]) });
          }
        }
      }
    }
  }
}

export function validate_browser(v: unknown, ctx: ValidationContext, path: string): void {
  validate_entity(v, ctx, path);
  validate_size(v, ctx, path);
  validate_canHaveEffects(v, ctx, path);
  validate_canHaveStroke(v, ctx, path);
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v199 = v as Record<string, unknown>;
    for (const _v200 of Object.keys(_v199)) {
      if (_v200 !== "type" && _v200 !== "url" && _v200 !== "deviceId" && _v200 !== "zoom" && _v200 !== "scrollX" && _v200 !== "scrollY" && _v200 !== "cornerRadius" && _v200 !== "x" && _v200 !== "y" && _v200 !== "id" && _v200 !== "name" && _v200 !== "context" && _v200 !== "theme" && _v200 !== "enabled" && _v200 !== "opacity" && _v200 !== "flipX" && _v200 !== "flipY" && _v200 !== "layoutPosition" && _v200 !== "metadata" && _v200 !== "rotation" && _v200 !== "width" && _v200 !== "height" && _v200 !== "effect" && _v200 !== "stroke" && _v200 !== "strokeWidth" && _v200 !== "strokeLinecap" && _v200 !== "strokeLinejoin" && _v200 !== "strokeAlignment" && _v200 !== "strokeDash") {
        ctx.errors.push({ path: path + "/" + _v200, message: "unexpected property, got " + JSON.stringify(_v200), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v199)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v199["type"] !== undefined) {
      if (_v199["type"] !== "browser") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"browser\"" + ", got " + JSON.stringify(_v199["type"]) });
      }
    }
    if (_v199["url"] !== undefined) {
      if (typeof _v199["url"] !== "string") {
        ctx.errors.push({ path: path + "/url", message: "expected string" + ", got " + JSON.stringify(_v199["url"]) });
      }
    }
    if (_v199["deviceId"] !== undefined) {
      if (typeof _v199["deviceId"] !== "string") {
        ctx.errors.push({ path: path + "/deviceId", message: "expected string" + ", got " + JSON.stringify(_v199["deviceId"]) });
      }
    }
    if (_v199["zoom"] !== undefined) {
      if (typeof _v199["zoom"] !== "number") {
        ctx.errors.push({ path: path + "/zoom", message: "expected number" + ", got " + JSON.stringify(_v199["zoom"]) });
      }
    }
    if (_v199["scrollX"] !== undefined) {
      if (typeof _v199["scrollX"] !== "number") {
        ctx.errors.push({ path: path + "/scrollX", message: "expected number" + ", got " + JSON.stringify(_v199["scrollX"]) });
      }
    }
    if (_v199["scrollY"] !== undefined) {
      if (typeof _v199["scrollY"] !== "number") {
        ctx.errors.push({ path: path + "/scrollY", message: "expected number" + ", got " + JSON.stringify(_v199["scrollY"]) });
      }
    }
    if (_v199["cornerRadius"] !== undefined) {
      if (Array.isArray(_v199["cornerRadius"])) {
        if (_v199["cornerRadius"].length !== 4) {
          ctx.errors.push({ path: path + "/cornerRadius", message: "expected one of: number, \"$variable\", (number | \"$variable\")[4]" + ", got " + JSON.stringify(_v199["cornerRadius"]) });
        } else {
          for (let _v201 = 0; _v201 < _v199["cornerRadius"].length; _v201++) {
            validate_numberOrVariable(_v199["cornerRadius"][_v201], ctx, path + "/cornerRadius" + "/" + _v201);
          }
        }
      } else {
        const _v202: ValidationContext = { errors: [], partial: ctx.partial };
        let _v203 = false;
        if (!_v203) {
          const _v204: ValidationContext = { errors: [], partial: _v202.partial };
          validate_numberOrVariable(_v199["cornerRadius"], _v204, path + "/cornerRadius");
          if (_v204.errors.length === 0) _v203 = true;
        }
        if (!_v203) {
          _v202.errors.push({ path: path + "/cornerRadius", message: "expected either number or \"$variable\"" + ", got " + JSON.stringify(_v199["cornerRadius"]) });
        }
        if (_v202.errors.length > 0) {
          ctx.errors.push({ path: path + "/cornerRadius", message: "expected one of: number, \"$variable\", (number | \"$variable\")[4]" + ", got " + JSON.stringify(_v199["cornerRadius"]) });
        }
      }
    }
  }
}

export function validate_idPath(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "string") {
    ctx.errors.push({ path: path, message: "expected slash-separated path of IDs" + ", got " + JSON.stringify(v) });
  } else if (!_re4.test(v)) {
    ctx.errors.push({ path: path, message: "expected slash-separated path of IDs" + ", got " + JSON.stringify(v) });
  }
}

export function validate_ref(v: unknown, ctx: ValidationContext, path: string): void {
  validate_entity(v, ctx, path);
  validate_reusable(v, ctx, path);
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v205 = v as Record<string, unknown>;
    if (!ctx.partial && !("type" in _v205)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v205["type"] !== undefined) {
      if (_v205["type"] !== "ref") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"ref\"" + ", got " + JSON.stringify(_v205["type"]) });
      }
    }
    if (!ctx.partial && !("ref" in _v205)) {
      ctx.errors.push({ path: path + "/ref", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v205["ref"] !== undefined) {
      if (typeof _v205["ref"] !== "string") {
        ctx.errors.push({ path: path + "/ref", message: "expected string without slashes" + ", got " + JSON.stringify(_v205["ref"]) });
      } else if (!_re2.test(_v205["ref"])) {
        ctx.errors.push({ path: path + "/ref", message: "expected string without slashes" + ", got " + JSON.stringify(_v205["ref"]) });
      }
    }
    if (_v205["variant"] !== undefined) {
      validate_variant(_v205["variant"], ctx, path + "/variant");
    }
    if (_v205["descendants"] !== undefined) {
      if (typeof _v205["descendants"] !== "object" || _v205["descendants"] === null) {
        ctx.errors.push({ path: path + "/descendants", message: "expected object" + ", got " + JSON.stringify(_v205["descendants"]) });
      } else {
        const _v206 = _v205["descendants"] as Record<string, unknown>;
        for (const _v207 of Object.keys(_v206)) {
          validate_idPath(_v207, ctx, path + "/descendants" + "/" + _v207);
          if (typeof _v206[_v207] !== "object" || _v206[_v207] === null) {
            ctx.errors.push({ path: path + "/descendants" + "/" + _v207, message: "expected object" + ", got " + JSON.stringify(_v206[_v207]) });
          } else {
            const _v208 = _v206[_v207] as Record<string, unknown>;
          }
        }
      }
    }
  }
}

export function validate_child(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected {type: \"frame\" | \"variants\" | \"group\" | \"rectangle\" | \"ellipse\" | \"line\" | \"path\" | \"polygon\" | \"text\" | \"note\" | \"icon\" | \"script\" | \"browser\" | \"ref\"}" + ", got " + JSON.stringify(v) });
  } else {
    const _v209 = v as Record<string, unknown>;
    switch (_v209["type"]) {
      case "frame":
        validate_frame(v, ctx, path);
        break;
      case "variants":
        validate_variants(v, ctx, path);
        break;
      case "group":
        validate_group(v, ctx, path);
        break;
      case "rectangle":
        validate_rectangle(v, ctx, path);
        break;
      case "ellipse":
        validate_ellipse(v, ctx, path);
        break;
      case "line":
        validate_line(v, ctx, path);
        break;
      case "path":
        validate_path(v, ctx, path);
        break;
      case "polygon":
        validate_polygon(v, ctx, path);
        break;
      case "text":
        validate_text(v, ctx, path);
        break;
      case "note":
        validate_note(v, ctx, path);
        break;
      case "icon":
        validate_icon(v, ctx, path);
        break;
      case "script":
        validate_script(v, ctx, path);
        break;
      case "browser":
        validate_browser(v, ctx, path);
        break;
      case "ref":
        validate_ref(v, ctx, path);
        break;
      default:
        ctx.errors.push({ path: path + "/type", message: "expected one of: \"frame\", \"variants\", \"group\", \"rectangle\", \"ellipse\", \"line\", \"path\", \"polygon\", \"text\", \"note\", \"icon\", \"script\", \"browser\", \"ref\"" + ", got " + JSON.stringify(_v209["type"]) });
    }
  }
}

export function validate_canHaveChildren(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v210 = v as Record<string, unknown>;
    if (_v210["children"] !== undefined) {
      if (!Array.isArray(_v210["children"])) {
        ctx.errors.push({ path: path + "/children", message: "expected array" + ", got " + JSON.stringify(_v210["children"]) });
      } else {
        for (let _v211 = 0; _v211 < _v210["children"].length; _v211++) {
          validate_child(_v210["children"][_v211], ctx, path + "/children" + "/" + _v211);
        }
      }
    }
  }
}

export function validate_frame(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v212 = v as Record<string, unknown>;
    for (const _v213 of Object.keys(_v212)) {
      if (_v213 !== "type" && _v213 !== "clip" && _v213 !== "placeholder" && _v213 !== "slot" && _v213 !== "cornerRadius" && _v213 !== "x" && _v213 !== "y" && _v213 !== "id" && _v213 !== "name" && _v213 !== "context" && _v213 !== "theme" && _v213 !== "enabled" && _v213 !== "opacity" && _v213 !== "flipX" && _v213 !== "flipY" && _v213 !== "layoutPosition" && _v213 !== "metadata" && _v213 !== "rotation" && _v213 !== "width" && _v213 !== "height" && _v213 !== "fill" && _v213 !== "effect" && _v213 !== "stroke" && _v213 !== "strokeWidth" && _v213 !== "strokeLinecap" && _v213 !== "strokeLinejoin" && _v213 !== "strokeAlignment" && _v213 !== "strokeDash" && _v213 !== "reusable" && _v213 !== "children" && _v213 !== "layout" && _v213 !== "gap" && _v213 !== "layoutIncludeStroke" && _v213 !== "padding" && _v213 !== "justifyContent" && _v213 !== "alignItems") {
        if (ctx.transform) {
          const _v214 = ctx.transform("propertyAlias", _v213);
          if (typeof _v214 === "string" && (_v214 === "type" || _v214 === "clip" || _v214 === "placeholder" || _v214 === "slot" || _v214 === "cornerRadius" || _v214 === "x" || _v214 === "y" || _v214 === "id" || _v214 === "name" || _v214 === "context" || _v214 === "theme" || _v214 === "enabled" || _v214 === "opacity" || _v214 === "flipX" || _v214 === "flipY" || _v214 === "layoutPosition" || _v214 === "metadata" || _v214 === "rotation" || _v214 === "width" || _v214 === "height" || _v214 === "fill" || _v214 === "effect" || _v214 === "stroke" || _v214 === "strokeWidth" || _v214 === "strokeLinecap" || _v214 === "strokeLinejoin" || _v214 === "strokeAlignment" || _v214 === "strokeDash" || _v214 === "reusable" || _v214 === "children" || _v214 === "layout" || _v214 === "gap" || _v214 === "layoutIncludeStroke" || _v214 === "padding" || _v214 === "justifyContent" || _v214 === "alignItems") && !(_v214 in _v212)) {
            _v212[_v214] = _v212[_v213];
            delete _v212[_v213];
            continue;
          }
        }
        ctx.errors.push({ path: path + "/" + _v213, message: "unexpected property, got " + JSON.stringify(_v213), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v212)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v212["type"] !== undefined) {
      if (_v212["type"] !== "frame") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"frame\"" + ", got " + JSON.stringify(_v212["type"]) });
      }
    }
    if (_v212["clip"] !== undefined) {
      validate_booleanOrVariable(_v212["clip"], ctx, path + "/clip");
    }
    if (_v212["placeholder"] !== undefined) {
      if (typeof _v212["placeholder"] !== "boolean") {
        ctx.errors.push({ path: path + "/placeholder", message: "expected boolean" + ", got " + JSON.stringify(_v212["placeholder"]) });
      }
    }
    if (_v212["slot"] !== undefined) {
      if (typeof _v212["slot"] === "boolean") {
        const _v215: ValidationContext = { errors: [], partial: ctx.partial };
        let _v216 = false;
        if (!_v216) {
          const _v217: ValidationContext = { errors: [], partial: _v215.partial };
          if (_v212["slot"] !== false) {
            _v217.errors.push({ path: path + "/slot", message: "expected " + "false" + ", got " + JSON.stringify(_v212["slot"]) });
          }
          if (_v217.errors.length === 0) _v216 = true;
        }
        if (!_v216) {
          _v215.errors.push({ path: path + "/slot", message: "expected one of: false" + ", got " + JSON.stringify(_v212["slot"]) });
        }
        if (_v215.errors.length > 0) {
          ctx.errors.push({ path: path + "/slot", message: "expected either false or string[]" + ", got " + JSON.stringify(_v212["slot"]) });
        }
      } else if (Array.isArray(_v212["slot"])) {
        for (let _v218 = 0; _v218 < _v212["slot"].length; _v218++) {
          if (typeof _v212["slot"][_v218] !== "string") {
            ctx.errors.push({ path: path + "/slot" + "/" + _v218, message: "expected string" + ", got " + JSON.stringify(_v212["slot"][_v218]) });
          }
        }
      } else {
        ctx.errors.push({ path: path + "/slot", message: "expected either false or string[]" + ", got " + JSON.stringify(_v212["slot"]) });
      }
    }
  }
  validate_rectangleish(v, ctx, path);
  validate_reusable(v, ctx, path);
  validate_canHaveChildren(v, ctx, path);
  validate_layout(v, ctx, path);
}

export function validate_connectionAnchor(v: unknown, ctx: ValidationContext, path: string): void {
  if (v !== "center" && v !== "top" && v !== "left" && v !== "bottom" && v !== "right") {
    ctx.errors.push({ path: path, message: "expected one of: \"center\", \"top\", \"left\", \"bottom\", \"right\"" + ", got " + JSON.stringify(v) });
  }
}

export function validate_connectionEndpoint(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v219 = v as Record<string, unknown>;
    for (const _v220 of Object.keys(_v219)) {
      if (_v220 !== "path" && _v220 !== "anchor") {
        ctx.errors.push({ path: path + "/" + _v220, message: "unexpected property, got " + JSON.stringify(_v220), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("path" in _v219)) {
      ctx.errors.push({ path: path + "/path", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v219["path"] !== undefined) {
      validate_idPath(_v219["path"], ctx, path + "/path");
    }
    if (!ctx.partial && !("anchor" in _v219)) {
      ctx.errors.push({ path: path + "/anchor", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v219["anchor"] !== undefined) {
      validate_connectionAnchor(_v219["anchor"], ctx, path + "/anchor");
    }
  }
}

export function validate_connection(v: unknown, ctx: ValidationContext, path: string): void {
  validate_entity(v, ctx, path);
  validate_canHaveStroke(v, ctx, path);
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v221 = v as Record<string, unknown>;
    for (const _v222 of Object.keys(_v221)) {
      if (_v222 !== "type" && _v222 !== "source" && _v222 !== "target" && _v222 !== "x" && _v222 !== "y" && _v222 !== "id" && _v222 !== "name" && _v222 !== "context" && _v222 !== "theme" && _v222 !== "enabled" && _v222 !== "opacity" && _v222 !== "flipX" && _v222 !== "flipY" && _v222 !== "layoutPosition" && _v222 !== "metadata" && _v222 !== "rotation" && _v222 !== "stroke" && _v222 !== "strokeWidth" && _v222 !== "strokeLinecap" && _v222 !== "strokeLinejoin" && _v222 !== "strokeAlignment" && _v222 !== "strokeDash") {
        ctx.errors.push({ path: path + "/" + _v222, message: "unexpected property, got " + JSON.stringify(_v222), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v221)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v221["type"] !== undefined) {
      if (_v221["type"] !== "connection") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"connection\"" + ", got " + JSON.stringify(_v221["type"]) });
      }
    }
    if (!ctx.partial && !("source" in _v221)) {
      ctx.errors.push({ path: path + "/source", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v221["source"] !== undefined) {
      validate_connectionEndpoint(_v221["source"], ctx, path + "/source");
    }
    if (!ctx.partial && !("target" in _v221)) {
      ctx.errors.push({ path: path + "/target", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v221["target"] !== undefined) {
      validate_connectionEndpoint(_v221["target"], ctx, path + "/target");
    }
  }
}

export function validate_page(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v223 = v as Record<string, unknown>;
    for (const _v224 of Object.keys(_v223)) {
      if (_v224 !== "type" && _v224 !== "id" && _v224 !== "name" && _v224 !== "children") {
        ctx.errors.push({ path: path + "/" + _v224, message: "unexpected property, got " + JSON.stringify(_v224), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("type" in _v223)) {
      ctx.errors.push({ path: path + "/type", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v223["type"] !== undefined) {
      if (_v223["type"] !== "page") {
        ctx.errors.push({ path: path + "/type", message: "expected " + "\"page\"" + ", got " + JSON.stringify(_v223["type"]) });
      }
    }
    if (!ctx.partial && !("id" in _v223)) {
      ctx.errors.push({ path: path + "/id", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v223["id"] !== undefined) {
      if (typeof _v223["id"] !== "string") {
        ctx.errors.push({ path: path + "/id", message: "expected string" + ", got " + JSON.stringify(_v223["id"]) });
      }
    }
    if (_v223["name"] !== undefined) {
      if (typeof _v223["name"] !== "string") {
        ctx.errors.push({ path: path + "/name", message: "expected string" + ", got " + JSON.stringify(_v223["name"]) });
      }
    }
    if (_v223["children"] !== undefined) {
      if (!Array.isArray(_v223["children"])) {
        ctx.errors.push({ path: path + "/children", message: "expected array" + ", got " + JSON.stringify(_v223["children"]) });
      } else {
        for (let _v225 = 0; _v225 < _v223["children"].length; _v225++) {
          if (typeof _v223["children"][_v225] !== "object" || _v223["children"][_v225] === null) {
            ctx.errors.push({ path: path + "/children" + "/" + _v225, message: "expected {type: \"frame\" | \"variants\" | \"group\" | \"rectangle\" | \"ellipse\" | \"line\" | \"polygon\" | \"path\" | \"text\" | \"connection\" | \"note\" | \"icon\" | \"script\" | \"browser\" | \"ref\"}" + ", got " + JSON.stringify(_v223["children"][_v225]) });
          } else {
            const _v226 = _v223["children"][_v225] as Record<string, unknown>;
            switch (_v226["type"]) {
              case "frame":
                validate_frame(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "variants":
                validate_variants(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "group":
                validate_group(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "rectangle":
                validate_rectangle(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "ellipse":
                validate_ellipse(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "line":
                validate_line(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "polygon":
                validate_polygon(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "path":
                validate_path(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "text":
                validate_text(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "connection":
                validate_connection(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "note":
                validate_note(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "icon":
                validate_icon(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "script":
                validate_script(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "browser":
                validate_browser(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              case "ref":
                validate_ref(_v223["children"][_v225], ctx, path + "/children" + "/" + _v225);
                break;
              default:
                ctx.errors.push({ path: path + "/children" + "/" + _v225 + "/type", message: "expected one of: \"frame\", \"variants\", \"group\", \"rectangle\", \"ellipse\", \"line\", \"polygon\", \"path\", \"text\", \"connection\", \"note\", \"icon\", \"script\", \"browser\", \"ref\"" + ", got " + JSON.stringify(_v226["type"]) });
            }
          }
        }
      }
    }
  }
}

export function validate_document(v: unknown, ctx: ValidationContext, path: string): void {
  if (typeof v !== "object" || v === null) {
    ctx.errors.push({ path: path, message: "expected object" + ", got " + JSON.stringify(v) });
  } else {
    const _v227 = v as Record<string, unknown>;
    for (const _v228 of Object.keys(_v227)) {
      if (_v228 !== "version" && _v228 !== "fileToken" && _v228 !== "fonts" && _v228 !== "themes" && _v228 !== "imports" && _v228 !== "variables" && _v228 !== "children") {
        ctx.errors.push({ path: path + "/" + _v228, message: "unexpected property, got " + JSON.stringify(_v228), unexpectedProperty: true });
      }
    }
    if (!ctx.partial && !("version" in _v227)) {
      ctx.errors.push({ path: path + "/version", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v227["version"] !== undefined) {
      if (_v227["version"] !== "2.28") {
        ctx.errors.push({ path: path + "/version", message: "expected " + "\"2.28\"" + ", got " + JSON.stringify(_v227["version"]) });
      }
    }
    if (_v227["fileToken"] !== undefined) {
      if (typeof _v227["fileToken"] !== "string") {
        ctx.errors.push({ path: path + "/fileToken", message: "expected string" + ", got " + JSON.stringify(_v227["fileToken"]) });
      }
    }
    if (_v227["fonts"] !== undefined) {
      if (!Array.isArray(_v227["fonts"])) {
        ctx.errors.push({ path: path + "/fonts", message: "expected array" + ", got " + JSON.stringify(_v227["fonts"]) });
      } else {
        for (let _v229 = 0; _v229 < _v227["fonts"].length; _v229++) {
          if (typeof _v227["fonts"][_v229] !== "object" || _v227["fonts"][_v229] === null) {
            ctx.errors.push({ path: path + "/fonts" + "/" + _v229, message: "expected object" + ", got " + JSON.stringify(_v227["fonts"][_v229]) });
          } else {
            const _v230 = _v227["fonts"][_v229] as Record<string, unknown>;
            for (const _v231 of Object.keys(_v230)) {
              if (_v231 !== "name" && _v231 !== "url" && _v231 !== "style" && _v231 !== "weight" && _v231 !== "axes") {
                ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/" + _v231, message: "unexpected property, got " + JSON.stringify(_v231), unexpectedProperty: true });
              }
            }
            if (_v230["name"] !== undefined) {
              if (typeof _v230["name"] !== "string") {
                ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/name", message: "expected string" + ", got " + JSON.stringify(_v230["name"]) });
              }
            }
            if (_v230["url"] !== undefined) {
              if (typeof _v230["url"] !== "string") {
                ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/url", message: "expected string" + ", got " + JSON.stringify(_v230["url"]) });
              }
            }
            if (_v230["style"] !== undefined) {
              if (_v230["style"] !== "normal" && _v230["style"] !== "italic") {
                ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/style", message: "expected one of: \"normal\", \"italic\"" + ", got " + JSON.stringify(_v230["style"]) });
              }
            }
            if (_v230["weight"] !== undefined) {
              if (Array.isArray(_v230["weight"])) {
                if (_v230["weight"].length !== 2) {
                  ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/weight", message: "expected either number or number[2]" + ", got " + JSON.stringify(_v230["weight"]) });
                } else {
                  for (let _v232 = 0; _v232 < _v230["weight"].length; _v232++) {
                    if (typeof _v230["weight"][_v232] !== "number") {
                      ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/weight" + "/" + _v232, message: "expected number" + ", got " + JSON.stringify(_v230["weight"][_v232]) });
                    }
                  }
                }
              } else if (!(typeof _v230["weight"] === "number")) {
                ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/weight", message: "expected either number or number[2]" + ", got " + JSON.stringify(_v230["weight"]) });
              }
            }
            if (_v230["axes"] !== undefined) {
              if (!Array.isArray(_v230["axes"])) {
                ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/axes", message: "expected array" + ", got " + JSON.stringify(_v230["axes"]) });
              } else {
                for (let _v233 = 0; _v233 < _v230["axes"].length; _v233++) {
                  if (typeof _v230["axes"][_v233] !== "object" || _v230["axes"][_v233] === null) {
                    ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/axes" + "/" + _v233, message: "expected object" + ", got " + JSON.stringify(_v230["axes"][_v233]) });
                  } else {
                    const _v234 = _v230["axes"][_v233] as Record<string, unknown>;
                    for (const _v235 of Object.keys(_v234)) {
                      if (_v235 !== "tag" && _v235 !== "start" && _v235 !== "end") {
                        ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/axes" + "/" + _v233 + "/" + _v235, message: "unexpected property, got " + JSON.stringify(_v235), unexpectedProperty: true });
                      }
                    }
                    if (_v234["tag"] !== undefined) {
                      if (typeof _v234["tag"] !== "string") {
                        ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/axes" + "/" + _v233 + "/tag", message: "expected string" + ", got " + JSON.stringify(_v234["tag"]) });
                      }
                    }
                    if (_v234["start"] !== undefined) {
                      if (typeof _v234["start"] !== "number") {
                        ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/axes" + "/" + _v233 + "/start", message: "expected number" + ", got " + JSON.stringify(_v234["start"]) });
                      }
                    }
                    if (_v234["end"] !== undefined) {
                      if (typeof _v234["end"] !== "number") {
                        ctx.errors.push({ path: path + "/fonts" + "/" + _v229 + "/axes" + "/" + _v233 + "/end", message: "expected number" + ", got " + JSON.stringify(_v234["end"]) });
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    if (_v227["themes"] !== undefined) {
      if (typeof _v227["themes"] !== "object" || _v227["themes"] === null) {
        ctx.errors.push({ path: path + "/themes", message: "expected object" + ", got " + JSON.stringify(_v227["themes"]) });
      } else {
        const _v236 = _v227["themes"] as Record<string, unknown>;
        for (const _v237 of Object.keys(_v236)) {
          if (_re5.test(_v237)) {
            if (!Array.isArray(_v236[_v237])) {
              ctx.errors.push({ path: path + "/themes" + "/" + _v237, message: "expected array" + ", got " + JSON.stringify(_v236[_v237]) });
            } else {
              if (_v236[_v237].length < 1) {
                ctx.errors.push({ path: path + "/themes" + "/" + _v237, message: "expected at least 1 items" + ", got " + JSON.stringify(_v236[_v237].length) });
              }
              for (let _v238 = 0; _v238 < _v236[_v237].length; _v238++) {
                if (typeof _v236[_v237][_v238] !== "string") {
                  ctx.errors.push({ path: path + "/themes" + "/" + _v237 + "/" + _v238, message: "expected string" + ", got " + JSON.stringify(_v236[_v237][_v238]) });
                }
              }
            }
          }
        }
      }
    }
    if (_v227["imports"] !== undefined) {
      if (typeof _v227["imports"] !== "object" || _v227["imports"] === null) {
        ctx.errors.push({ path: path + "/imports", message: "expected object" + ", got " + JSON.stringify(_v227["imports"]) });
      } else {
        const _v239 = _v227["imports"] as Record<string, unknown>;
        for (const _v240 of Object.keys(_v239)) {
          if (typeof _v239[_v240] !== "string") {
            ctx.errors.push({ path: path + "/imports" + "/" + _v240, message: "expected string" + ", got " + JSON.stringify(_v239[_v240]) });
          }
        }
      }
    }
    if (_v227["variables"] !== undefined) {
      if (typeof _v227["variables"] !== "object" || _v227["variables"] === null) {
        ctx.errors.push({ path: path + "/variables", message: "expected object" + ", got " + JSON.stringify(_v227["variables"]) });
      } else {
        const _v241 = _v227["variables"] as Record<string, unknown>;
        for (const _v242 of Object.keys(_v241)) {
          if (_re5.test(_v242)) {
            if (typeof _v241[_v242] !== "object" || _v241[_v242] === null) {
              ctx.errors.push({ path: path + "/variables" + "/" + _v242, message: "expected {type: \"boolean\" | \"color\" | \"number\" | \"string\"}" + ", got " + JSON.stringify(_v241[_v242]) });
            } else {
              const _v243 = _v241[_v242] as Record<string, unknown>;
              switch (_v243["type"]) {
                case "boolean":
                  if (typeof _v241[_v242] !== "object" || _v241[_v242] === null) {
                    ctx.errors.push({ path: path + "/variables" + "/" + _v242, message: "expected object" + ", got " + JSON.stringify(_v241[_v242]) });
                  } else {
                    const _v244 = _v241[_v242] as Record<string, unknown>;
                    for (const _v245 of Object.keys(_v244)) {
                      if (_v245 !== "type" && _v245 !== "value") {
                        ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/" + _v245, message: "unexpected property, got " + JSON.stringify(_v245), unexpectedProperty: true });
                      }
                    }
                    if (!ctx.partial && !("type" in _v244)) {
                      ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "missing required property" + ", got " + JSON.stringify(_v241[_v242]) });
                    } else if (_v244["type"] !== undefined) {
                      if (_v244["type"] !== "boolean") {
                        ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "expected " + "\"boolean\"" + ", got " + JSON.stringify(_v244["type"]) });
                      }
                    }
                    if (!ctx.partial && !("value" in _v244)) {
                      ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v241[_v242]) });
                    } else if (_v244["value"] !== undefined) {
                      if (Array.isArray(_v244["value"])) {
                        for (let _v246 = 0; _v246 < _v244["value"].length; _v246++) {
                          if (typeof _v244["value"][_v246] !== "object" || _v244["value"][_v246] === null) {
                            ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v246, message: "expected object" + ", got " + JSON.stringify(_v244["value"][_v246]) });
                          } else {
                            const _v247 = _v244["value"][_v246] as Record<string, unknown>;
                            for (const _v248 of Object.keys(_v247)) {
                              if (_v248 !== "value" && _v248 !== "theme") {
                                ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v246 + "/" + _v248, message: "unexpected property, got " + JSON.stringify(_v248), unexpectedProperty: true });
                              }
                            }
                            if (!ctx.partial && !("value" in _v247)) {
                              ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v246 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v244["value"][_v246]) });
                            } else if (_v247["value"] !== undefined) {
                              validate_booleanOrVariable(_v247["value"], ctx, path + "/variables" + "/" + _v242 + "/value" + "/" + _v246 + "/value");
                            }
                            if (_v247["theme"] !== undefined) {
                              validate_theme(_v247["theme"], ctx, path + "/variables" + "/" + _v242 + "/value" + "/" + _v246 + "/theme");
                            }
                          }
                        }
                      } else {
                        const _v249: ValidationContext = { errors: [], partial: ctx.partial };
                        let _v250 = false;
                        if (!_v250) {
                          const _v251: ValidationContext = { errors: [], partial: _v249.partial };
                          validate_booleanOrVariable(_v244["value"], _v251, path + "/variables" + "/" + _v242 + "/value");
                          if (_v251.errors.length === 0) _v250 = true;
                        }
                        if (!_v250) {
                          _v249.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected either boolean or \"$variable\"" + ", got " + JSON.stringify(_v244["value"]) });
                        }
                        if (_v249.errors.length > 0) {
                          ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected one of: boolean, \"$variable\", object[]" + ", got " + JSON.stringify(_v244["value"]) });
                        }
                      }
                    }
                  }
                  break;
                case "color":
                  if (typeof _v241[_v242] !== "object" || _v241[_v242] === null) {
                    ctx.errors.push({ path: path + "/variables" + "/" + _v242, message: "expected object" + ", got " + JSON.stringify(_v241[_v242]) });
                  } else {
                    const _v252 = _v241[_v242] as Record<string, unknown>;
                    for (const _v253 of Object.keys(_v252)) {
                      if (_v253 !== "type" && _v253 !== "value") {
                        ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/" + _v253, message: "unexpected property, got " + JSON.stringify(_v253), unexpectedProperty: true });
                      }
                    }
                    if (!ctx.partial && !("type" in _v252)) {
                      ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "missing required property" + ", got " + JSON.stringify(_v241[_v242]) });
                    } else if (_v252["type"] !== undefined) {
                      if (_v252["type"] !== "color") {
                        ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "expected " + "\"color\"" + ", got " + JSON.stringify(_v252["type"]) });
                      }
                    }
                    if (!ctx.partial && !("value" in _v252)) {
                      ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v241[_v242]) });
                    } else if (_v252["value"] !== undefined) {
                      const _v254: ValidationContext = { errors: [], partial: ctx.partial };
                      if (Array.isArray(_v252["value"])) {
                        for (let _v255 = 0; _v255 < _v252["value"].length; _v255++) {
                          if (typeof _v252["value"][_v255] !== "object" || _v252["value"][_v255] === null) {
                            _v254.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v255, message: "expected object" + ", got " + JSON.stringify(_v252["value"][_v255]) });
                          } else {
                            const _v256 = _v252["value"][_v255] as Record<string, unknown>;
                            for (const _v257 of Object.keys(_v256)) {
                              if (_v257 !== "value" && _v257 !== "theme") {
                                _v254.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v255 + "/" + _v257, message: "unexpected property, got " + JSON.stringify(_v257), unexpectedProperty: true });
                              }
                            }
                            if (!_v254.partial && !("value" in _v256)) {
                              _v254.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v255 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v252["value"][_v255]) });
                            } else if (_v256["value"] !== undefined) {
                              const _v258: ValidationContext = { errors: [], partial: _v254.partial };
                              validate_colorOrVariable(_v256["value"], _v258, path + "/variables" + "/" + _v242 + "/value" + "/" + _v255 + "/value");
                              if (_v258.errors.length > 0 && _v254.transform) {
                                const _v259 = _v254.transform("color", _v256["value"]);
                                if (_v259 !== undefined) _v256["value"] = _v259;
                                validate_colorOrVariable(_v256["value"], _v254, path + "/variables" + "/" + _v242 + "/value" + "/" + _v255 + "/value");
                              } else {
                                for (const _e of _v258.errors) _v254.errors.push(_e);
                              }
                            }
                            if (_v256["theme"] !== undefined) {
                              validate_theme(_v256["theme"], _v254, path + "/variables" + "/" + _v242 + "/value" + "/" + _v255 + "/theme");
                            }
                          }
                        }
                      } else {
                        const _v260: ValidationContext = { errors: [], partial: _v254.partial };
                        let _v261 = false;
                        if (!_v261) {
                          const _v262: ValidationContext = { errors: [], partial: _v260.partial };
                          validate_colorOrVariable(_v252["value"], _v262, path + "/variables" + "/" + _v242 + "/value");
                          if (_v262.errors.length === 0) _v261 = true;
                        }
                        if (!_v261) {
                          _v260.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected either color hex string (#RRGGBBAA, #RRGGBB or #RGB) or \"$variable\"" + ", got " + JSON.stringify(_v252["value"]) });
                        }
                        if (_v260.errors.length > 0) {
                          _v254.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected one of: color hex string (#RRGGBBAA, #RRGGBB or #RGB), \"$variable\", object[]" + ", got " + JSON.stringify(_v252["value"]) });
                        }
                      }
                      if (_v254.errors.length > 0 && ctx.transform) {
                        const _v263 = ctx.transform("color", _v252["value"]);
                        if (_v263 !== undefined) _v252["value"] = _v263;
                        if (Array.isArray(_v252["value"])) {
                          for (let _v264 = 0; _v264 < _v252["value"].length; _v264++) {
                            if (typeof _v252["value"][_v264] !== "object" || _v252["value"][_v264] === null) {
                              ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v264, message: "expected object" + ", got " + JSON.stringify(_v252["value"][_v264]) });
                            } else {
                              const _v265 = _v252["value"][_v264] as Record<string, unknown>;
                              for (const _v266 of Object.keys(_v265)) {
                                if (_v266 !== "value" && _v266 !== "theme") {
                                  ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v264 + "/" + _v266, message: "unexpected property, got " + JSON.stringify(_v266), unexpectedProperty: true });
                                }
                              }
                              if (!ctx.partial && !("value" in _v265)) {
                                ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v264 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v252["value"][_v264]) });
                              } else if (_v265["value"] !== undefined) {
                                const _v267: ValidationContext = { errors: [], partial: ctx.partial };
                                validate_colorOrVariable(_v265["value"], _v267, path + "/variables" + "/" + _v242 + "/value" + "/" + _v264 + "/value");
                                if (_v267.errors.length > 0 && ctx.transform) {
                                  const _v268 = ctx.transform("color", _v265["value"]);
                                  if (_v268 !== undefined) _v265["value"] = _v268;
                                  validate_colorOrVariable(_v265["value"], ctx, path + "/variables" + "/" + _v242 + "/value" + "/" + _v264 + "/value");
                                } else {
                                  for (const _e of _v267.errors) ctx.errors.push(_e);
                                }
                              }
                              if (_v265["theme"] !== undefined) {
                                validate_theme(_v265["theme"], ctx, path + "/variables" + "/" + _v242 + "/value" + "/" + _v264 + "/theme");
                              }
                            }
                          }
                        } else {
                          const _v269: ValidationContext = { errors: [], partial: ctx.partial };
                          let _v270 = false;
                          if (!_v270) {
                            const _v271: ValidationContext = { errors: [], partial: _v269.partial };
                            validate_colorOrVariable(_v252["value"], _v271, path + "/variables" + "/" + _v242 + "/value");
                            if (_v271.errors.length === 0) _v270 = true;
                          }
                          if (!_v270) {
                            _v269.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected either color hex string (#RRGGBBAA, #RRGGBB or #RGB) or \"$variable\"" + ", got " + JSON.stringify(_v252["value"]) });
                          }
                          if (_v269.errors.length > 0) {
                            ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected one of: color hex string (#RRGGBBAA, #RRGGBB or #RGB), \"$variable\", object[]" + ", got " + JSON.stringify(_v252["value"]) });
                          }
                        }
                      } else {
                        for (const _e of _v254.errors) ctx.errors.push(_e);
                      }
                    }
                  }
                  break;
                case "number":
                  if (typeof _v241[_v242] !== "object" || _v241[_v242] === null) {
                    ctx.errors.push({ path: path + "/variables" + "/" + _v242, message: "expected object" + ", got " + JSON.stringify(_v241[_v242]) });
                  } else {
                    const _v272 = _v241[_v242] as Record<string, unknown>;
                    for (const _v273 of Object.keys(_v272)) {
                      if (_v273 !== "type" && _v273 !== "value") {
                        ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/" + _v273, message: "unexpected property, got " + JSON.stringify(_v273), unexpectedProperty: true });
                      }
                    }
                    if (!ctx.partial && !("type" in _v272)) {
                      ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "missing required property" + ", got " + JSON.stringify(_v241[_v242]) });
                    } else if (_v272["type"] !== undefined) {
                      if (_v272["type"] !== "number") {
                        ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "expected " + "\"number\"" + ", got " + JSON.stringify(_v272["type"]) });
                      }
                    }
                    if (!ctx.partial && !("value" in _v272)) {
                      ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v241[_v242]) });
                    } else if (_v272["value"] !== undefined) {
                      if (Array.isArray(_v272["value"])) {
                        for (let _v274 = 0; _v274 < _v272["value"].length; _v274++) {
                          if (typeof _v272["value"][_v274] !== "object" || _v272["value"][_v274] === null) {
                            ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v274, message: "expected object" + ", got " + JSON.stringify(_v272["value"][_v274]) });
                          } else {
                            const _v275 = _v272["value"][_v274] as Record<string, unknown>;
                            for (const _v276 of Object.keys(_v275)) {
                              if (_v276 !== "value" && _v276 !== "theme") {
                                ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v274 + "/" + _v276, message: "unexpected property, got " + JSON.stringify(_v276), unexpectedProperty: true });
                              }
                            }
                            if (!ctx.partial && !("value" in _v275)) {
                              ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v274 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v272["value"][_v274]) });
                            } else if (_v275["value"] !== undefined) {
                              validate_numberOrVariable(_v275["value"], ctx, path + "/variables" + "/" + _v242 + "/value" + "/" + _v274 + "/value");
                            }
                            if (_v275["theme"] !== undefined) {
                              validate_theme(_v275["theme"], ctx, path + "/variables" + "/" + _v242 + "/value" + "/" + _v274 + "/theme");
                            }
                          }
                        }
                      } else {
                        const _v277: ValidationContext = { errors: [], partial: ctx.partial };
                        let _v278 = false;
                        if (!_v278) {
                          const _v279: ValidationContext = { errors: [], partial: _v277.partial };
                          validate_numberOrVariable(_v272["value"], _v279, path + "/variables" + "/" + _v242 + "/value");
                          if (_v279.errors.length === 0) _v278 = true;
                        }
                        if (!_v278) {
                          _v277.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected either number or \"$variable\"" + ", got " + JSON.stringify(_v272["value"]) });
                        }
                        if (_v277.errors.length > 0) {
                          ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected one of: number, \"$variable\", object[]" + ", got " + JSON.stringify(_v272["value"]) });
                        }
                      }
                    }
                  }
                  break;
                case "string":
                  if (typeof _v241[_v242] !== "object" || _v241[_v242] === null) {
                    ctx.errors.push({ path: path + "/variables" + "/" + _v242, message: "expected object" + ", got " + JSON.stringify(_v241[_v242]) });
                  } else {
                    const _v280 = _v241[_v242] as Record<string, unknown>;
                    for (const _v281 of Object.keys(_v280)) {
                      if (_v281 !== "type" && _v281 !== "value") {
                        ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/" + _v281, message: "unexpected property, got " + JSON.stringify(_v281), unexpectedProperty: true });
                      }
                    }
                    if (!ctx.partial && !("type" in _v280)) {
                      ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "missing required property" + ", got " + JSON.stringify(_v241[_v242]) });
                    } else if (_v280["type"] !== undefined) {
                      if (_v280["type"] !== "string") {
                        ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "expected " + "\"string\"" + ", got " + JSON.stringify(_v280["type"]) });
                      }
                    }
                    if (!ctx.partial && !("value" in _v280)) {
                      ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v241[_v242]) });
                    } else if (_v280["value"] !== undefined) {
                      if (Array.isArray(_v280["value"])) {
                        for (let _v282 = 0; _v282 < _v280["value"].length; _v282++) {
                          if (typeof _v280["value"][_v282] !== "object" || _v280["value"][_v282] === null) {
                            ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v282, message: "expected object" + ", got " + JSON.stringify(_v280["value"][_v282]) });
                          } else {
                            const _v283 = _v280["value"][_v282] as Record<string, unknown>;
                            for (const _v284 of Object.keys(_v283)) {
                              if (_v284 !== "value" && _v284 !== "theme") {
                                ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v282 + "/" + _v284, message: "unexpected property, got " + JSON.stringify(_v284), unexpectedProperty: true });
                              }
                            }
                            if (!ctx.partial && !("value" in _v283)) {
                              ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value" + "/" + _v282 + "/value", message: "missing required property" + ", got " + JSON.stringify(_v280["value"][_v282]) });
                            } else if (_v283["value"] !== undefined) {
                              validate_stringOrVariable(_v283["value"], ctx, path + "/variables" + "/" + _v242 + "/value" + "/" + _v282 + "/value");
                            }
                            if (_v283["theme"] !== undefined) {
                              validate_theme(_v283["theme"], ctx, path + "/variables" + "/" + _v242 + "/value" + "/" + _v282 + "/theme");
                            }
                          }
                        }
                      } else {
                        const _v285: ValidationContext = { errors: [], partial: ctx.partial };
                        let _v286 = false;
                        if (!_v286) {
                          const _v287: ValidationContext = { errors: [], partial: _v285.partial };
                          validate_stringOrVariable(_v280["value"], _v287, path + "/variables" + "/" + _v242 + "/value");
                          if (_v287.errors.length === 0) _v286 = true;
                        }
                        if (!_v286) {
                          _v285.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected either string or \"$variable\"" + ", got " + JSON.stringify(_v280["value"]) });
                        }
                        if (_v285.errors.length > 0) {
                          ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/value", message: "expected one of: string, \"$variable\", object[]" + ", got " + JSON.stringify(_v280["value"]) });
                        }
                      }
                    }
                  }
                  break;
                default:
                  ctx.errors.push({ path: path + "/variables" + "/" + _v242 + "/type", message: "expected one of: \"boolean\", \"color\", \"number\", \"string\"" + ", got " + JSON.stringify(_v243["type"]) });
              }
            }
          }
        }
      }
    }
    if (!ctx.partial && !("children" in _v227)) {
      ctx.errors.push({ path: path + "/children", message: "missing required property" + ", got " + JSON.stringify(v) });
    } else if (_v227["children"] !== undefined) {
      if (!Array.isArray(_v227["children"])) {
        ctx.errors.push({ path: path + "/children", message: "expected array" + ", got " + JSON.stringify(_v227["children"]) });
      } else {
        for (let _v288 = 0; _v288 < _v227["children"].length; _v288++) {
          validate_page(_v227["children"][_v288], ctx, path + "/children" + "/" + _v288);
        }
      }
    }
  }
}

const _re0 = new RegExp("^\\$");
const _re1 = new RegExp("^#([0-9a-fA-F]{3}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})$");
const _re2 = new RegExp("^[^/]+$");
const _re3 = new RegExp("^(fit_content|fill_container)(\\(-?[0-9]+(\\.[0-9]+)?\\))?$");
const _re4 = new RegExp("^[^/]+(/[^/]+)*$");
const _re5 = new RegExp("[^:]+");