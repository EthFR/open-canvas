import { validate_affineTransform, validate_blendMode, validate_booleanOrVariable, validate_browser, validate_canHaveChildren, validate_canHaveEffects, validate_canHaveGraphics, validate_canHaveStroke, validate_child, validate_color, validate_colorOrVariable, validate_connection, validate_connectionAnchor, validate_connectionEndpoint, validate_document, validate_effect, validate_effects, validate_ellipse, validate_entity, validate_fill, validate_fills, validate_frame, validate_group, validate_icon, validate_idPath, validate_layout, validate_line, validate_note, validate_numberOrVariable, validate_page, validate_path, validate_polygon, validate_position, validate_rectangle, validate_rectangleish, validate_ref, validate_reusable, validate_script, validate_shaderUniforms, validate_size, validate_sizingBehavior, validate_stringOrVariable, validate_text, validate_textContent, validate_textStyle, validate_theme, validate_variable, validate_variant, validate_variants } from "./validator.mjs";
//#region src/node-keys.generated.ts
const NODE_KEYS = {
	page: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	frame: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: "fit_content",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: "fit_content",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "cornerRadius",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layout",
			default: "horizontal",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "gap",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "layoutIncludeStroke",
			default: false,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "padding",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "justifyContent",
			default: "start",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "alignItems",
			default: "start",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "clip",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "placeholder",
			default: false,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "slot",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		}
	],
	variants: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: "fit_content",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: "fit_content",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "cornerRadius",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layout",
			default: "horizontal",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "gap",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "layoutIncludeStroke",
			default: false,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "padding",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "justifyContent",
			default: "start",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "alignItems",
			default: "start",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "layout",
				in: ["vertical", "horizontal"],
				inLayout: void 0
			}
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "clip",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "placeholder",
			default: false,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	group: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: "fit_content",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: true
			}
		},
		{
			key: "height",
			default: "fit_content",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: true
			}
		}
	],
	rectangle: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "cornerRadius",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		}
	],
	ellipse: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "innerRadius",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "startAngle",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "sweepAngle",
			default: 360,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	line: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	path: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "fillRule",
			default: "nonzero",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "geometry",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "viewBox",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	polygon: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "polygonCount",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "cornerRadius",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	text: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "textGrowth",
				in: ["fixed-width", "fixed-width-height"],
				inLayout: void 0
			}
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "textGrowth",
				in: ["fixed-width-height"],
				inLayout: void 0
			}
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "fontFamily",
			default: "Inter",
			variable: true,
			overridable: true,
			writeDefault: true,
			requires: void 0
		},
		{
			key: "fontSize",
			default: 14,
			variable: true,
			overridable: true,
			writeDefault: true,
			requires: void 0
		},
		{
			key: "fontWeight",
			default: "normal",
			variable: true,
			overridable: true,
			writeDefault: true,
			requires: void 0
		},
		{
			key: "letterSpacing",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "fontStyle",
			default: "normal",
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "underline",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "lineHeight",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "textAlign",
			default: "left",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "textAlignVertical",
			default: "top",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strikethrough",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "href",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "content",
			default: "",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "textGrowth",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	note: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "content",
			default: "",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "color",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	icon: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "library",
			default: "Material Symbols Rounded",
			variable: true,
			overridable: true,
			writeDefault: true,
			requires: void 0
		},
		{
			key: "icon",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "weight",
			default: 200,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "fill",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	script: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "reusable",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "clip",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "scriptUri",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "inputs",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	],
	browser: [
		{
			key: "type",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "id",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "x",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "y",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: void 0,
				in: void 0,
				inLayout: false
			}
		},
		{
			key: "name",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "context",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "theme",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "enabled",
			default: true,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "opacity",
			default: 1,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipX",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "flipY",
			default: false,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "layoutPosition",
			default: "auto",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "metadata",
			default: void 0,
			variable: false,
			overridable: false,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "rotation",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "width",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "height",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "effect",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "stroke",
			default: void 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "strokeWidth",
			default: 0,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinecap",
			default: "butt",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeLinejoin",
			default: "miter",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeAlignment",
			default: "center",
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "strokeDash",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: {
				key: "stroke",
				in: void 0,
				inLayout: void 0
			}
		},
		{
			key: "url",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "deviceId",
			default: void 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "zoom",
			default: 1,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "scrollX",
			default: 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "scrollY",
			default: 0,
			variable: false,
			overridable: true,
			writeDefault: false,
			requires: void 0
		},
		{
			key: "cornerRadius",
			default: 16,
			variable: true,
			overridable: true,
			writeDefault: false,
			requires: void 0
		}
	]
};
const CAN_HAVE_CHILDREN = {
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
	browser: false
};
//#endregion
//#region src/index.ts
const CURRENT_SCHEMA_VERSION = "2.28";
//#endregion
export { CAN_HAVE_CHILDREN, CURRENT_SCHEMA_VERSION, NODE_KEYS, validate_affineTransform, validate_blendMode, validate_booleanOrVariable, validate_browser, validate_canHaveChildren, validate_canHaveEffects, validate_canHaveGraphics, validate_canHaveStroke, validate_child, validate_color, validate_colorOrVariable, validate_connection, validate_connectionAnchor, validate_connectionEndpoint, validate_document, validate_effect, validate_effects, validate_ellipse, validate_entity, validate_fill, validate_fills, validate_frame, validate_group, validate_icon, validate_idPath, validate_layout, validate_line, validate_note, validate_numberOrVariable, validate_page, validate_path, validate_polygon, validate_position, validate_rectangle, validate_rectangleish, validate_ref, validate_reusable, validate_script, validate_shaderUniforms, validate_size, validate_sizingBehavior, validate_stringOrVariable, validate_text, validate_textContent, validate_textStyle, validate_theme, validate_variable, validate_variant, validate_variants };

//# sourceMappingURL=index.mjs.map