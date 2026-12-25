import { ValidationContext, ValidationError, validate_affineTransform, validate_blendMode, validate_booleanOrVariable, validate_browser, validate_canHaveChildren, validate_canHaveEffects, validate_canHaveGraphics, validate_canHaveStroke, validate_child, validate_color, validate_colorOrVariable, validate_connection, validate_connectionAnchor, validate_connectionEndpoint, validate_document, validate_effect, validate_effects, validate_ellipse, validate_entity, validate_fill, validate_fills, validate_frame, validate_group, validate_icon, validate_idPath, validate_layout, validate_line, validate_note, validate_numberOrVariable, validate_page, validate_path, validate_polygon, validate_position, validate_rectangle, validate_rectangleish, validate_ref, validate_reusable, validate_script, validate_shaderUniforms, validate_size, validate_sizingBehavior, validate_stringOrVariable, validate_text, validate_textContent, validate_textStyle, validate_theme, validate_variable, validate_variant, validate_variants } from "./validator.mjs";
//#region src/schema-to-keys.d.ts
interface KeyRequirement {
  readonly key: string | undefined;
  readonly in: readonly string[] | undefined;
  readonly inLayout: boolean | undefined;
}
interface KeyFormat {
  readonly key: string;
  readonly default: unknown;
  readonly variable: boolean;
  readonly overridable: boolean;
  readonly writeDefault: boolean;
  readonly requires: KeyRequirement | undefined;
}
//#endregion
//#region src/node-keys.generated.d.ts
export declare const NODE_KEYS: {
  readonly page: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly frame: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: "fit_content";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: "fit_content";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "cornerRadius";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layout";
    readonly default: "horizontal";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "gap";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "layoutIncludeStroke";
    readonly default: false;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "padding";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "justifyContent";
    readonly default: "start";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "alignItems";
    readonly default: "start";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "clip";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "placeholder";
    readonly default: false;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "slot";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly variants: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: "fit_content";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: "fit_content";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "cornerRadius";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layout";
    readonly default: "horizontal";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "gap";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "layoutIncludeStroke";
    readonly default: false;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "padding";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "justifyContent";
    readonly default: "start";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "alignItems";
    readonly default: "start";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "layout";
      readonly in: readonly ["vertical", "horizontal"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "clip";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "placeholder";
    readonly default: false;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly group: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: "fit_content";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: true;
    };
  }, {
    readonly key: "height";
    readonly default: "fit_content";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: true;
    };
  }];
  readonly rectangle: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "cornerRadius";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly ellipse: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "innerRadius";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "startAngle";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "sweepAngle";
    readonly default: 360;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly line: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly path: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "fillRule";
    readonly default: "nonzero";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "geometry";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "viewBox";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly polygon: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "polygonCount";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "cornerRadius";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly text: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "textGrowth";
      readonly in: readonly ["fixed-width", "fixed-width-height"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "textGrowth";
      readonly in: readonly ["fixed-width-height"];
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "fontFamily";
    readonly default: "Inter";
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: true;
    readonly requires: undefined;
  }, {
    readonly key: "fontSize";
    readonly default: 14;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: true;
    readonly requires: undefined;
  }, {
    readonly key: "fontWeight";
    readonly default: "normal";
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: true;
    readonly requires: undefined;
  }, {
    readonly key: "letterSpacing";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "fontStyle";
    readonly default: "normal";
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "underline";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "lineHeight";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "textAlign";
    readonly default: "left";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "textAlignVertical";
    readonly default: "top";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strikethrough";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "href";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "content";
    readonly default: "";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "textGrowth";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly note: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "content";
    readonly default: "";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "color";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly icon: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "library";
    readonly default: "Material Symbols Rounded";
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: true;
    readonly requires: undefined;
  }, {
    readonly key: "icon";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "weight";
    readonly default: 200;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "fill";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly script: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "reusable";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "clip";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "scriptUri";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "inputs";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
  readonly browser: readonly [{
    readonly key: "type";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "id";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "x";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "y";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: undefined;
      readonly in: undefined;
      readonly inLayout: false;
    };
  }, {
    readonly key: "name";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "context";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "theme";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "enabled";
    readonly default: true;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "opacity";
    readonly default: 1;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipX";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "flipY";
    readonly default: false;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "layoutPosition";
    readonly default: "auto";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "metadata";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: false;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "rotation";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "width";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "height";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "effect";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "stroke";
    readonly default: undefined;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "strokeWidth";
    readonly default: 0;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinecap";
    readonly default: "butt";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeLinejoin";
    readonly default: "miter";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeAlignment";
    readonly default: "center";
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "strokeDash";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: {
      readonly key: "stroke";
      readonly in: undefined;
      readonly inLayout: undefined;
    };
  }, {
    readonly key: "url";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "deviceId";
    readonly default: undefined;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "zoom";
    readonly default: 1;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "scrollX";
    readonly default: 0;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "scrollY";
    readonly default: 0;
    readonly variable: false;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }, {
    readonly key: "cornerRadius";
    readonly default: 16;
    readonly variable: true;
    readonly overridable: true;
    readonly writeDefault: false;
    readonly requires: undefined;
  }];
};
export type KeyNodeType = keyof typeof NODE_KEYS;
export type NodeKey = (typeof NODE_KEYS)[KeyNodeType][number]["key"];
export declare const CAN_HAVE_CHILDREN: Readonly<Record<KeyNodeType, boolean>>;
//#endregion
//#region src/types.generated.d.ts
/** Top-left of the node's box, relative to the parent's top-left, x right, y down, 0 if omitted. Ignored in a layout. */
export interface Position {
  x?: number;
  y?: number;
}
/** Axis -> value for the subtree, instances included. Merges per axis with ancestors, the nearest winning. */
export interface Theme {
  [key: string]: string;
}
/** Binds the property to a variable. A number variable on any opacity or innerRadius is a percent, 0..100. */
export type Variable = `$${string}`;
export type BooleanOrVariable = boolean | Variable;
export type NumberOrVariable = number | Variable;
export interface Entity extends Position {
  /** Unique, no '/'. Generated if omitted. */
  id: string;
  name?: string;
  /** Notes for agents. Not drawn. */
  context?: string;
  theme?: Theme;
  /** false hides it and takes it out of layout. Default true. */
  enabled?: BooleanOrVariable;
  /** 0..1, not a percent. Applies to the node and its children as one layer. Drawn clamped to 0..1. Default 1. */
  opacity?: NumberOrVariable;
  /** Mirrors across the left edge. Add width to x to flip in place. Default false. */
  flipX?: BooleanOrVariable;
  /** Mirrors across the top edge. Add height to y to flip in place. Default false. */
  flipY?: BooleanOrVariable;
  /** absolute: out of the parent's layout, placed by x/y from the parent's top-left corner, padding ignored. Default "auto". */
  layoutPosition?: "auto" | "absolute";
  metadata?: {
    type: string;
    [key: string]: any;
  };
  /** Degrees CCW around the unrotated box's top-left corner, x/y. Layouts place the rotated bounding box. Default 0. */
  rotation?: NumberOrVariable;
}
/** fit_content: size of the children, but none count on a node with layout none. Hidden, absolute and fill_container children never count.
fill_container: inside the parent's padding, an equal share of what siblings leave on its layout's main axis and all of the cross axis.
Optional fallback, like fit_content(100): the size when no child counts, outside a layout or with absolute position, ignored otherwise. 0 without one. */
export type SizingBehavior = string;
export interface Size {
  width?: number | SizingBehavior;
  height?: number | SizingBehavior;
}
/** Hex color: #RGB, #RRGGBB, or #RRGGBBAA. */
export type Color = string;
export type ColorOrVariable = Color | Variable;
export type BlendMode = "normal" | "darken" | "multiply" | "linearBurn" | "colorBurn" | "light" | "screen" | "linearDodge" | "colorDodge" | "overlay" | "softLight" | "hardLight" | "difference" | "exclusion" | "hue" | "saturation" | "color" | "luminosity";
/** Uniform name -> number (float, int), boolean (bool), '#RRGGBB[AA]' (color), 2-4 numbers (vec2-4), image URL, 'pencil:object' or 'pencil:background' (sampler2D), or a variable of the uniform's type. Never @resolution or @time uniforms. */
export interface ShaderUniforms {
  [key: string]: number | boolean | string | number[];
}
export type Effect =
/** Blurs the entire node. */
{
  enabled?: BooleanOrVariable;
  type: "blur";
  radius?: NumberOrVariable;
} |
/** Blurs the backdrop behind the node. */
{
  enabled?: BooleanOrVariable;
  type: "background_blur";
  radius?: NumberOrVariable;
} |
/** Glass that refracts what's behind the node near its edges, with a lit rim. An opaque fill on the node covers it. */
{
  enabled?: BooleanOrVariable;
  type: "glass";
  /** Mixed in by its alpha, like #ffffff40 for milky glass. Default "#00000000". */
  tint?: ColorOrVariable;
  /** How far the edges bend the backdrop, in pixels. Default 0. */
  refraction?: NumberOrVariable;
  /** Width of the curved rim, px. The rest is flat. Default 0. */
  depth?: NumberOrVariable;
  /** Blur radius of the backdrop seen through the glass. Default 0. */
  blur?: NumberOrVariable;
} |
/** Shadow of everything the node draws, children included. A frame with a fill draws its inner shadow under the children. */
{
  type: "shadow";
  enabled?: BooleanOrVariable;
  /** Default "outer". */
  shadowType?: "inner" | "outer";
  offset?: {
    x: NumberOrVariable;
    y: NumberOrVariable;
  };
  /** Default 0. */
  blur?: NumberOrVariable;
  /** Default "#000000". */
  color?: ColorOrVariable;
  blendMode?: BlendMode;
} |
/** Post-processes the rendered node, 'pencil:object', with a shader in the shader fill's format. */
{
  type: "shader";
  enabled?: BooleanOrVariable;
  url: string;
  uniforms?: ShaderUniforms;
};
export type Effects = Effect | Effect[];
export interface CanHaveEffects {
  /** Order only matters between shadows, the last on top, and between shaders, each applied to the previous result. */
  effect?: Effects;
}
/** Affine matrix [a, b, c, d, tx, ty]. */
export type AffineTransform = [number, number, number, number, number, number];
export type Fill = ColorOrVariable | {
  type: "color";
  enabled?: BooleanOrVariable;
  blendMode?: BlendMode;
  /** Fill opacity can only be set via the hex alpha channel. */
  color: ColorOrVariable;
} | {
  type: "gradient";
  enabled?: BooleanOrVariable;
  blendMode?: BlendMode;
  /** Nothing is drawn without it. */
  gradientType?: "linear" | "radial" | "angular";
  opacity?: NumberOrVariable;
  /** Normalized to bbox. Default 0.5,0.5. */
  center?: Position;
  /** Normalized to bbox. Default 1,1. Linear: height = gradient length, centered on center, end colors continue past it, width ignored. Radial/Angular: ellipse diameters, the last stop on its edge, so 1,1 touches the box sides. */
  size?: {
    width?: NumberOrVariable;
    height?: NumberOrVariable;
  };
  /** Degrees CCW (0° up, 90° left, 180° down). Linear: direction from the first color to the last, so the first is at the bottom at 0° and on the right at 90°. Radial: rotates the ellipse. Angular: where the first color starts, 12 o'clock at 0°, the rest follow clockwise. */
  rotation?: NumberOrVariable;
  colors?: {
    color: ColorOrVariable;
    position: NumberOrVariable;
  }[];
} |
/** URL, or a path relative to the .pen file. */
{
  type: "image";
  enabled?: BooleanOrVariable;
  blendMode?: BlendMode;
  opacity?: NumberOrVariable;
  url?: string;
  /** cover fills and crops, contain fits the whole image centered, stretch distorts. Default "cover". */
  mode?: "cover" | "contain" | "stretch";
  /** Crops the image. Maps normalized image coordinates (0..1 across its width and height) into the crop's 0..1 box, so cropping x0..x1 and y0..y1 is [1/(x1-x0), 0, 0, 1/(y1-y0), -x0/(x1-x0), -y0/(y1-y0)], like [2, 0, 0, 1, -1, 0] for the right half. The mode fits the crop into the shape like a whole image, and cover keeps it inside the image. Defaults to identity, no crop. */
  transform?: AffineTransform;
} |
/** URL of a WebGL 1.0 fragment shader, relative to the .pen file. @directives in its block comments describe the uniforms, like a vec2 @resolution that gets the node size in px. */
{
  type: "shader";
  enabled?: BooleanOrVariable;
  blendMode?: BlendMode;
  opacity?: NumberOrVariable;
  url: string;
  uniforms?: ShaderUniforms;
} |
/** Bezier-interpolated color grid, row-major. Keep edge points at default positions. */
{
  type: "mesh_gradient";
  enabled?: BooleanOrVariable;
  blendMode?: BlendMode;
  opacity?: NumberOrVariable;
  columns?: number;
  rows?: number;
  /** One per vertex, columns * rows, row by row from the top-left. */
  colors?: ColorOrVariable[];
  /** columns * rows points in [0,1]. Defaults to an even grid. */
  points?: ( /** Auto-generated handles. */ [number, number] | /** Optional bezier handles (relative offsets); omitted = auto. */ {
    position: [number, number];
    leftHandle?: [number, number];
    rightHandle?: [number, number];
    topHandle?: [number, number];
    bottomHandle?: [number, number];
  })[];
};
export type Fills = Fill | Fill[];
export interface CanHaveStroke {
  /** Drawn in order, the last on top. */
  stroke?: Fills;
  /** Uniform or per side, missing sides 0. Only rectangles and frames draw sides apart, other shapes use the widest. Takes no layout space. Draws nothing without `stroke`. Default 0. */
  strokeWidth?: NumberOrVariable | {
    top?: NumberOrVariable;
    right?: NumberOrVariable;
    bottom?: NumberOrVariable;
    left?: NumberOrVariable;
  };
  /** Default "butt". */
  strokeLinecap?: "butt" | "round" | "square";
  /** Default "miter". */
  strokeLinejoin?: "miter" | "bevel" | "round";
  /** Default "center". */
  strokeAlignment?: "inner" | "center" | "outer";
  /** Alternating dash and gap lengths. Rectangles and frames fit them to each side. */
  strokeDash?: number[];
}
export interface CanHaveGraphics extends CanHaveEffects, CanHaveStroke {
  /** Drawn in order, the last on top. */
  fill?: Fills;
}
export interface Rectangleish extends Entity, Size, CanHaveGraphics {
  /** All radii are scaled down together until the two on each side fit its length, so a large number makes a pill. Default 0. */
  cornerRadius?: NumberOrVariable | /** [top-left, top-right, bottom-right, bottom-left] */ [NumberOrVariable, NumberOrVariable, NumberOrVariable, NumberOrVariable];
}
/** Maps variant axis names to values. */
export interface Variant {
  [key: string]: string;
}
export interface Reusable {
  /** true makes it a component for `ref` nodes. Default false. In a `variants` node, the axis -> value object that a ref's `variant` has to match, axes left out match any value. */
  reusable?: boolean | Variant;
}
export interface Layout {
  /** Flex direction. Children keep their size and overflow, never shrink or wrap. 'none' places children by x/y. Default "horizontal". */
  layout?: "none" | "vertical" | "horizontal";
  /** Space between children. Negative overlaps them. Default 0. */
  gap?: NumberOrVariable;
  /** Default false. */
  layoutIncludeStroke?: boolean;
  /** Default 0. */
  padding?: /** all sides */ NumberOrVariable | /** [vertical, horizontal] */ [NumberOrVariable, NumberOrVariable] | /** [top, right, bottom, left] */ [NumberOrVariable, NumberOrVariable, NumberOrVariable, NumberOrVariable];
  /** Main axis. Overflow is distributed like free space: center splits it to both sides, space_between overlaps children. space_around puts equal space around each child, so half at the edges. space_between and space_around ignore gap. A fill_container child leaves no space to distribute. Default "start". */
  justifyContent?: "start" | "center" | "end" | "space_between" | "space_around";
  /** Cross axis. To stretch, give children fill_container. Default "start". */
  alignItems?: "start" | "center" | "end";
}
/** Frame, with a frame's defaults, whose top-level reusable descendants are a component's variants. A ref to it shows the first variant matching its `variant`, missing axes taking their first value. */
export interface Variants extends Rectangleish, CanHaveChildren, Layout {
  type: "variants";
  /** Axis -> values, the first is the default. */
  reusable?: {
    [key: string]: string[];
  };
  /** Clips what children draw, strokes and shadows included, to its shape, rounded corners included. Default false. */
  clip?: BooleanOrVariable;
  /** Shows a Generating label while you work on it. Cleared when the user saves. Default false. */
  placeholder?: boolean;
}
/** Children are relative to its x/y. Its box is their bounds offset by its x/y, and a layout places that box. */
export interface Group extends Entity, Reusable, CanHaveChildren, CanHaveEffects {
  type: "group";
  /** Default "fit_content". */
  width?: SizingBehavior;
  /** Default "fit_content". */
  height?: SizingBehavior;
}
export interface Rectangle extends Rectangleish, Reusable {
  type: "rectangle";
}
export interface Ellipse extends Entity, Reusable, Size, CanHaveGraphics {
  type: "ellipse";
  /** Ring inner/outer radius ratio. 0=solid, 1=hollow. Default 0. */
  innerRadius?: NumberOrVariable;
  /** Arc start angle, degrees CCW from right. Default 0. */
  startAngle?: NumberOrVariable;
  /** Arc length from startAngle. Positive=CCW, negative=CW. Range -360..360. Default 360. */
  sweepAngle?: NumberOrVariable;
}
/** Defined by its bounding rectangle. */
export interface Line extends Entity, Reusable, Size, CanHaveGraphics {
  type: "line";
}
export interface Path extends Entity, Reusable, Size, CanHaveGraphics {
  /** Default "nonzero". */
  fillRule?: "nonzero" | "evenodd";
  /** SVG path. */
  geometry?: string;
  /** SVG coord-space [x,y,w,h] stretched onto the node box, not uniformly. Default: tight bbox of geometry. */
  viewBox?: [number, number, number, number];
  type: "path";
}
export interface Polygon extends Entity, Reusable, Size, CanHaveGraphics {
  type: "polygon";
  /** Number of corners, the first pointing up. Nothing is drawn without it. */
  polygonCount?: NumberOrVariable;
  /** Default 0. */
  cornerRadius?: NumberOrVariable;
}
export type StringOrVariable = string | Variable;
export interface TextStyle {
  /** An unknown family draws in a fallback font. Default "Inter". */
  fontFamily?: StringOrVariable;
  /** Default 14. */
  fontSize?: NumberOrVariable;
  /** "100".."900", "normal" or "bold". Default "normal". */
  fontWeight?: StringOrVariable;
  /** Pixels, not em. Default 0. */
  letterSpacing?: NumberOrVariable;
  /** "normal" or "italic". Default "normal". */
  fontStyle?: StringOrVariable;
  underline?: BooleanOrVariable;
  /** Multiple of fontSize, so a line is fontSize × lineHeight tall. 0 uses the font's own. Default 0. */
  lineHeight?: NumberOrVariable;
  /** Within the text box. With textGrowth auto the box is as wide as the longest line. Default "left". */
  textAlign?: "left" | "center" | "right" | "justify";
  /** Visible only with textGrowth fixed-width-height. Default "top". */
  textAlignVertical?: "top" | "middle" | "bottom";
  strikethrough?: BooleanOrVariable;
  href?: string;
}
export type TextContent = string | TextStyle[];
/** Invisible without a fill, which can be any fill type. Emoji draw as single-color glyphs in the fill color. Stroke keys, underline, strikethrough and href are dropped, neither drawn nor saved. */
export interface Text extends Entity, Reusable, Size, CanHaveGraphics, TextStyle {
  type: "text";
  /** Default "". */
  content?: TextContent;
  /** Required before width/height take effect.
  'auto': sized to the text, no wrapping, only \n breaks lines, width/height ignored.
  'fixed-width': set width, or it is 0. Wraps at it, height grows.
  'fixed-width-height': set both, or they are 0. Wraps at width, overflows vertically, unclipped. Default "auto". */
  textGrowth?: "auto" | "fixed-width" | "fixed-width-height";
}
export interface Note extends Entity, Size {
  type: "note";
  /** Default "". */
  content?: TextContent;
  /** Default #FEE484. */
  color?: ColorOrVariable;
}
/** Scaled to fit its box, 0x0 without width and height. */
export interface Icon extends Entity, Reusable, Size, CanHaveEffects {
  type: "icon";
  /** Valid: 'lucide', 'feather', 'Material Symbols Outlined', 'Material Symbols Rounded', 'Material Symbols Sharp', 'phosphor'. Default "Material Symbols Rounded". */
  library?: StringOrVariable;
  icon?: StringOrVariable;
  /** 100-700, Material Symbols only. Default 200. */
  weight?: NumberOrVariable;
  /** Invisible without one. */
  fill?: Fills;
}
/** Generates nested children from JavaScript. */
export interface Script extends Entity, Reusable, Size {
  type: "script";
  /** Clip overflow. Default false. */
  clip?: BooleanOrVariable;
  /** JS file URI, relative to the .pen file. */
  scriptUri?: string;
  /** Input values by name. */
  inputs?: {
    [key: string]: string | number | boolean | Variable;
  };
}
/** Live web page shown on the canvas. */
export interface Browser extends Entity, Size, CanHaveEffects, CanHaveStroke {
  type: "browser";
  /** Page URL with its scheme, like https://pen.dev. Without a scheme it is a file path relative to the document. Empty shows a URL prompt. */
  url?: string;
  /** Device to emulate, 'phone' or 'tablet-landscape'. Omit for responsive. */
  deviceId?: string;
  /** Page zoom factor. Default 1. */
  zoom?: number;
  /** Default 0. */
  scrollX?: number;
  /** Default 0. */
  scrollY?: number;
  /** Default 16. */
  cornerRadius?: NumberOrVariable | /** [top-left, top-right, bottom-right, bottom-left] */ [NumberOrVariable, NumberOrVariable, NumberOrVariable, NumberOrVariable];
}
/** Instance of a component. Other keys, sizes included, override the component's root. Anything not overridden follows the component. */
export interface Ref extends Entity, Reusable {
  type: "ref";
  /** ID of the referenced object. */
  ref: string;
  /** When `ref` is a `variants` node, selects the variant. Axes left out take their first value. */
  variant?: Variant;
  descendants?: {
    [key: string] /** ID path, like 'btn/label'. */ : {} /** Without `type`: properties merged into the descendant, and `children` replaces its children. With `type`: a new node tree replaces it. */;
  };
  [key: string]: any;
}
export type Child = Frame | Variants | Group | Rectangle | Ellipse | Line | Path | Polygon | Text | Note | Icon | Script | Browser | Ref;
export interface CanHaveChildren {
  children?: Child[];
}
/** Width and height default to fit_content. */
export interface Frame extends Rectangleish, Reusable, CanHaveChildren, Layout {
  type: "frame";
  /** Clips what children draw, strokes and shadows included, to its shape, rounded corners included. Default false. */
  clip?: BooleanOrVariable;
  /** Shows a Generating label while you work on it. Cleared when the user saves. Default false. */
  placeholder?: boolean;
  /** Marks a slot for instances to fill, listing IDs of suggested components. Any frame of an instance that is empty in the component can take children. */
  slot?: false | string[];
}
export type IdPath = string;
export type ConnectionAnchor = "center" | "top" | "left" | "bottom" | "right";
/** Slash-separated path of object IDs. */
export interface ConnectionEndpoint {
  path: IdPath;
  anchor: ConnectionAnchor;
}
/** Connection between objects. */
export interface Connection extends Entity, CanHaveStroke {
  type: "connection";
  source: ConnectionEndpoint;
  target: ConnectionEndpoint;
}
/** A separate canvas. */
export interface Page {
  type: "page";
  id: string;
  name?: string;
  children?: (Frame | Variants | Group | Rectangle | Ellipse | Line | Polygon | Path | Text | Connection | Note | Icon | Script | Browser | Ref)[];
}
export interface Document {
  version: "2.28";
  /** Stable token for this .pen file. Assigned on first save if missing. */
  fileToken?: string;
  fonts?: {
    name?: string;
    url?: string;
    style?: "normal" | "italic";
    weight?: number | [number, number];
    /** Variable font axes with their supported ranges. */
    axes?: {
      /** Four-letter axis tag (e.g., 'wght', 'wdth', 'opsz', 'slnt'). */
      tag?: string;
      start?: number;
      end?: number;
    }[];
  }[];
  /** Axis -> values, the first is the default. */
  themes?: {
    [key: string] /** RegEx: [^:]+ */ : string[];
  };
  imports?: {
    [key: string]: string /** Alias -> relative URI of a .pen file. Its IDs and variables take the alias as prefix: 'ui:button', '$ui:accent'. Not transitive. */;
  };
  /** A themed list resolves to its last entry whose theme matches, and an entry without theme always matches. No match: #000000, 0, "" or false. */
  variables?: {
    [key: string] /** RegEx: [^:]+ */ : {
      type: "boolean";
      value: BooleanOrVariable | {
        value: BooleanOrVariable;
        theme?: Theme;
      }[];
    } | {
      type: "color";
      value: ColorOrVariable | {
        value: ColorOrVariable;
        theme?: Theme;
      }[];
    } | {
      type: "number";
      value: NumberOrVariable | {
        value: NumberOrVariable;
        theme?: Theme;
      }[];
    } | {
      type: "string";
      value: StringOrVariable | {
        value: StringOrVariable;
        theme?: Theme;
      }[];
    };
  };
  /** At least one page. IDs are unique across the document. */
  children: Page[];
}
//#endregion
//#region src/index.d.ts
export declare const CURRENT_SCHEMA_VERSION = "2.28";
//#endregion
export { type KeyFormat, type KeyRequirement, ValidationContext, ValidationError, validate_affineTransform, validate_blendMode, validate_booleanOrVariable, validate_browser, validate_canHaveChildren, validate_canHaveEffects, validate_canHaveGraphics, validate_canHaveStroke, validate_child, validate_color, validate_colorOrVariable, validate_connection, validate_connectionAnchor, validate_connectionEndpoint, validate_document, validate_effect, validate_effects, validate_ellipse, validate_entity, validate_fill, validate_fills, validate_frame, validate_group, validate_icon, validate_idPath, validate_layout, validate_line, validate_note, validate_numberOrVariable, validate_page, validate_path, validate_polygon, validate_position, validate_rectangle, validate_rectangleish, validate_ref, validate_reusable, validate_script, validate_shaderUniforms, validate_size, validate_sizingBehavior, validate_stringOrVariable, validate_text, validate_textContent, validate_textStyle, validate_theme, validate_variable, validate_variant, validate_variants };
//# sourceMappingURL=index.d.mts.map