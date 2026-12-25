import {
  A2,
  C5,
  CBe,
  CT,
  DUe,
  De,
  E2,
  EUe,
  F2,
  Fi,
  Gze,
  Hi,
  I9,
  IHe,
  J2,
  J6,
  Jb,
  Jze,
  K2,
  Kb,
  Kze,
  Logger,
  M2,
  MWe,
  Mb,
  O2,
  OWe,
  Oe,
  P2,
  PKe,
  Q_,
  R2,
  RKe,
  Rze,
  S9,
  ST,
  SceneGraph,
  Sr,
  TT,
  U2,
  V2,
  W2,
  W4,
  X2,
  Xb,
  Xw,
  Xze,
  Y2,
  Y6,
  YUe,
  Yb,
  Ybt,
  Yze,
  Z2,
  ZUe,
  Zze,
  _rt,
  _x,
  aWe,
  ab,
  c3,
  eBe,
  eIe,
  eT,
  fT,
  fb,
  fdt,
  iBe,
  j2,
  j4,
  l3,
  lBe,
  lWe,
  lb,
  mBe,
  nBe,
  oBe,
  oT,
  ob,
  pBe,
  pT,
  q2,
  qb,
  qbt,
  qze,
  rBe,
  t6,
  tBe,
  u6,
  ub,
  uet,
  v2,
  w2,
  w5,
  wi,
  yIe,
  ydt,
  zKe,
  zi,
} from "../runtime.js";

var legacySchemaConverterLogger = new Logger(`pencil-editor:legacy-schema-converter`);
function xdt(arg1) {
  arg1.version === `1.0` && (arg1 = Sdt(arg1));
  arg1.version === `2.0` && Cdt(arg1);
  arg1.version === `2.1` && wdt(arg1);
  arg1.version === `2.2` && Tdt(arg1);
  arg1.version === `2.3` && Edt(arg1);
  arg1.version === `2.4` && Ddt(arg1);
  arg1.version === `2.5` && Odt(arg1);
  arg1.version === `2.6` && kdt(arg1);
  arg1.version === `2.7` && Adt(arg1);
  arg1.version === `2.8` && jdt(arg1);
  arg1.version === `2.9` && Mdt(arg1);
  arg1.version === `2.10` && Ndt(arg1);
  arg1.version === `2.11` && Pdt(arg1);
  arg1.version === `2.12` && Fdt(arg1);
  arg1.version === `2.13` && Idt(arg1);
  arg1.version === `2.14` && Ldt(arg1);
  arg1.version === `2.15` && Rdt(arg1);
  arg1.version === `2.16` && zdt(arg1);
  arg1.version === `2.17` && Bdt(arg1);
  arg1.version === `2.18` && Vdt(arg1);
  arg1.version === `2.19` && Hdt(arg1);
  arg1.version === `2.20` && Udt(arg1);
  arg1.version === `2.21` && Wdt(arg1);
  arg1.version === `2.22` && Gdt(arg1);
  arg1.version === `2.23` && Kdt(arg1);
  arg1.version === `2.24` && qdt(arg1);
  arg1.version === `2.25` && Jdt(arg1);
  arg1.version === `2.26` && Ydt(arg1);
  arg1.version === `2.27` && Xdt(arg1);
  return arg1;
}

function Sdt(arg1) {
  let items = [];
  if (arg1.children)
    for (let value of arg1.children) {
      let result = Zdt(value);
      result && items.push(result);
    }
  if (arg1.connections)
    for (let value of arg1.connections) {
      let options = {
        type: `connection`,
        id: value.id || ydt(),
        x: 0,
        y: 0,
        source: {
          path: value.sourceNodeId,
          anchor: value.sourceAnchor,
        },
        target: {
          path: value.targetNodeId,
          anchor: value.targetAnchor,
        },
      };
      items.push(options);
    }
  return {
    version: `2.0`,
    children: items,
  };
}

function Cdt(arg1) {
  let handleAction = (arg12) => {
    typeof arg12 == `object` &&
      arg12 &&
      (`frameMaskDisabled` in arg12 &&
        ((arg12.clip = !arg12.frameMaskDisabled), delete arg12.frameMaskDisabled),
      `disabled` in arg12 && ((arg12.enabled = !arg12.disabled), delete arg12.disabled),
      Object.values(arg12).forEach(handleAction));
  };
  handleAction(arg1);
  arg1.version = `2.1`;
}

function wdt(arg1) {
  let handleAction = (arg12) => {
    if (typeof arg12 == `object` && arg12) {
      if (Array.isArray(arg12)) arg12.forEach(handleAction);
      else if (`type` in arg12 && arg12.type === `ref` && `overrides` in arg12) {
        let overrides = arg12.overrides;
        delete arg12.overrides;
        for (let value of overrides) {
          if (!(`property` in value) || typeof value.property != `string` || !(`value` in value))
            continue;
          let value2;
          if (`path` in value) {
            if (typeof value.path != `string`) continue;
            arg12.descendants ||= {};
            arg12.descendants[value.path] || (arg12.descendants[value.path] = {});
            value2 = arg12.descendants[value.path];
          } else value2 = arg12;
          value2[value.property] = value.value;
        }
      } else Object.values(arg12).forEach(handleAction);
    }
  };
  handleAction(arg1);
  arg1.version = `2.2`;
}

function Tdt(arg1) {
  let handleAction = (arg12) => {
    if (
      typeof arg12 == `object` &&
      arg12 &&
      (arg12.type === `image` &&
        ((arg12.type = `rectangle`),
        delete arg12.imageUrl,
        (arg12.fill = {
          type: `image`,
          url: arg12.url,
          mode: `fill`,
        })),
      arg12.children)
    )
      for (let value of arg12.children) handleAction(value);
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.3`;
}

function Edt(arg1) {
  let handleAction = (arg12) => {
    if (typeof arg12 != `object` || !arg12) return;
    let layout = arg12.layout;
    if (
      (delete arg12.layout,
      (arg12.type === `frame` || arg12.type === `group`) &&
        (layout
          ? ((arg12.layout = layout.mode ?? `none`),
            (arg12.gap = layout.spacing),
            (arg12.layoutIncludeStroke = layout.includeStroke),
            (arg12.padding = layout.padding),
            (arg12.justifyContent = layout.justify),
            (arg12.alignItems = layout.align))
          : (arg12.layout = `none`)),
      arg12.type === `frame` && ((arg12.width ??= 0), (arg12.height ??= 0), (arg12.clip ??= true)),
      arg12.children)
    )
      for (let value of arg12.children) handleAction(value);
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.4`;
}

function Ddt(arg1) {
  let handleAction = (arg12) => {
    if (
      typeof arg12 == `object` &&
      arg12 &&
      (arg12.type === `text` &&
        arg12.size != null &&
        (arg12.size.width != null && (arg12.width = arg12.size.width),
        arg12.size.height != null && (arg12.height = arg12.size.height),
        delete arg12.size),
      arg12.children)
    )
      for (let value of arg12.children) handleAction(value);
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.5`;
}

function Odt(arg1) {
  let handleAction = (arg12) => {
      if (arg12.type !== `gradient`) return;
      let value = arg12.size?.width ?? 1,
        value2 = arg12.size?.height ?? 1,
        value3 = arg12.center?.x ?? 0.5,
        value4 = arg12.center?.y ?? 0.5;
      if (
        ((arg12.size ??= {}),
        (arg12.size.width = value2),
        arg12.gradientType === `linear` && typeof value == `number`
          ? (arg12.size.height = value / 2)
          : (arg12.size.height = value),
        arg12.gradientType === `linear` &&
          typeof arg12.rotation == `number` &&
          typeof arg12.size.height == `number`)
      ) {
        let result = l3(arg12.rotation * -1),
          value5 = arg12.size.height / 2;
        arg12.center = {
          x: value3 + Math.sin(result) * value5,
          y: value4 - Math.cos(result) * value5,
        };
      }
    },
    handleAction2 = (arg12) => {
      if (Array.isArray(arg12)) for (let value of arg12) handleAction(value);
      else typeof arg12 == `object` && handleAction(arg12);
    },
    handleAction3 = (arg12) => {
      if (typeof arg12 == `object` && arg12) {
        if (
          (arg12.fill && handleAction2(arg12.fill),
          arg12.stroke?.fill && handleAction2(arg12.stroke.fill),
          arg12.children)
        )
          for (let value of arg12.children) handleAction3(value);
        if (arg12.descendants) for (let value of Object.values(arg12.descendants)) handleAction3(value);
      }
    };
  if (arg1.children) for (let value of arg1.children) handleAction3(value);
  arg1.version = `2.6`;
}

function kdt(arg1) {
  let handleAction = (arg12) => {
    if (typeof arg12 == `object` && arg12) {
      if (
        ((arg12.type === `ellipse` || arg12.type === `ref`) &&
          typeof arg12.sweepAngle == `number` &&
          (arg12.sweepAngle = -arg12.sweepAngle),
        arg12.children)
      )
        for (let value of arg12.children) handleAction(value);
      if (arg12.descendants) for (let value of Object.values(arg12.descendants)) handleAction(value);
    }
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.7`;
}

function Adt(arg1) {
  arg1.version = `2.8`;
}

function jdt(arg1) {
  arg1.version = `2.9`;
}

function Mdt(arg1) {
  arg1.version = `2.10`;
  `imports` in arg1 &&
    typeof arg1.imports == `object` &&
    (arg1.imports = Object.fromEntries(
      Object.entries(arg1.imports).map(([value, value2]) =>
        typeof value2 == `string` && !value2.startsWith(`pencil:`)
          ? [
              value,
              value2
                .split(`/`)
                .map((item) => encodeURIComponent(item))
                .join(`/`),
            ]
          : [value, value2],
      ),
    ));
}

function Ndt(arg1) {
  arg1.version = `2.11`;
}

function Pdt(arg1) {
  let handleAction = (arg12) => {
    if (typeof arg12 == `object` && arg12) {
      if (
        (arg12.type === `icon_font` && (arg12.type = `icon`),
        `iconFontName` in arg12 && ((arg12.icon = arg12.iconFontName), delete arg12.iconFontName),
        `iconFontFamily` in arg12 &&
          ((arg12.library = arg12.iconFontFamily), delete arg12.iconFontFamily),
        typeof arg12.stroke == `object` && arg12.stroke !== null && !Array.isArray(arg12.stroke))
      ) {
        let stroke = arg12.stroke;
        switch (
          ((arg12.stroke = stroke.fill ?? []),
          (arg12.strokeWidth = stroke.thickness ?? 0),
          (arg12.strokeLinejoin = stroke.join ?? `miter`),
          stroke.cap)
        ) {
          case `round`:
            arg12.strokeLinecap = `round`;
            break;
          case `square`:
            arg12.strokeLinecap = `square`;
            break;
          default:
            arg12.strokeLinecap = `butt`;
        }
        switch (stroke.align) {
          case `outside`:
            arg12.strokeAlignment = `outer`;
            break;
          case `center`:
            arg12.strokeAlignment = `center`;
            break;
          default:
            arg12.strokeAlignment = `inner`;
        }
      }
      if (arg12.children) for (let value of arg12.children) handleAction(value);
      if (arg12.descendants) for (let value of Object.values(arg12.descendants)) handleAction(value);
    }
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.12`;
}

function Fdt(arg1) {
  arg1.version = `2.13`;
}

function Idt(arg1) {
  arg1.version = `2.14`;
}

function Ldt(arg1) {
  let handleAction = (arg12) => {
    if (typeof arg12 == `object` && arg12) {
      if (arg12.type === `rectangle` || arg12.type === `frame`) {
        let strokeWidth = arg12.strokeWidth;
        if (typeof strokeWidth == `object` && strokeWidth) {
          let value = strokeWidth.top ?? 0;
          (value !== (strokeWidth.right ?? 0) ||
            value !== (strokeWidth.bottom ?? 0) ||
            value !== (strokeWidth.left ?? 0)) &&
            (arg12.strokeLinejoin = `round`);
        }
      }
      if (arg12.children) for (let value of arg12.children) handleAction(value);
    }
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.15`;
}

function Rdt(arg1) {
  let handleAction = (arg12) => {
    if (typeof arg12 == `object` && arg12) {
      if (arg12.type === `group`) {
        let layout = arg12.layout;
        layout === `horizontal` || layout === `vertical`
          ? ((arg12.type = `frame`), (arg12.clip = false))
          : (delete arg12.layout,
            delete arg12.gap,
            delete arg12.padding,
            delete arg12.justifyContent,
            delete arg12.alignItems,
            delete arg12.layoutIncludeStroke);
      }
      if (arg12.children) for (let value of arg12.children) handleAction(value);
      if (arg12.descendants) for (let value of Object.values(arg12.descendants)) handleAction(value);
    }
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.16`;
}

function zdt(arg1) {
  arg1.version = `2.17`;
}

function Bdt(arg1) {
  arg1.version = `2.18`;
}

function Vdt(arg1) {
  let handleAction = (arg12) => {
      typeof arg12 == `object` &&
        arg12 &&
        arg12.type === `shadow` &&
        (arg12.shadowType === `inner` && (arg12.shadowType = `outer`), delete arg12.spread);
    },
    handleAction2 = (arg12) => {
      if (typeof arg12 == `object` && arg12) {
        if (Array.isArray(arg12.effect)) for (let value of arg12.effect) handleAction(value);
        else handleAction(arg12.effect);
        if (arg12.children) for (let value of arg12.children) handleAction2(value);
        if (arg12.descendants) for (let value of Object.values(arg12.descendants)) handleAction2(value);
      }
    };
  if (arg1.children) for (let value of arg1.children) handleAction2(value);
  arg1.version = `2.19`;
}

function Hdt(arg1) {
  let handleAction = (arg12) => {
      for (let value of Array.isArray(arg12) ? arg12 : [arg12])
        if (typeof value == `object` && value && value.type === `image`)
          switch (value.mode) {
            case `fill`:
              value.mode = `cover`;
              break;
            case `fit`:
              value.mode = `contain`;
              break;
            case void 0:
              value.mode = `stretch`;
          }
    },
    handleAction2 = (arg12) => {
      if (typeof arg12 == `object` && arg12) {
        if ((handleAction(arg12.fill), handleAction(arg12.stroke), arg12.children))
          for (let value of arg12.children) handleAction2(value);
        if (arg12.descendants) for (let value of Object.values(arg12.descendants)) handleAction2(value);
      }
    };
  if (arg1.children) for (let value of arg1.children) handleAction2(value);
  arg1.version = `2.20`;
}

function Udt(arg1) {
  arg1.version = `2.21`;
}

function Wdt(arg1) {
  let handleAction = (arg12) => {
    if (typeof arg12 == `object` && arg12) {
      switch (arg12.type) {
        case `prompt`:
          ((arg12.type = `note`), (arg12.color = `#AEDEFF`), delete arg12.model);
          break;
        case `context`:
          ((arg12.type = `note`), (arg12.color = `#DBDEE1`));
      }
      if (
        (arg12.type === `note` &&
          (delete arg12.fontFamily,
          delete arg12.fontSize,
          delete arg12.fontWeight,
          delete arg12.letterSpacing,
          delete arg12.fontStyle,
          delete arg12.underline,
          delete arg12.lineHeight,
          delete arg12.textAlign,
          delete arg12.textAlignVertical,
          delete arg12.strikethrough,
          delete arg12.href),
        arg12.children)
      )
        for (let value of arg12.children) handleAction(value);
      if (arg12.descendants) for (let value of Object.values(arg12.descendants)) handleAction(value);
    }
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.22`;
}

function Gdt(arg1) {
  let handleAction = (arg12) => {
    if (
      typeof arg12 == `object` &&
      arg12 &&
      ((arg12.type === `note` || arg12.type === `browser` || arg12.type === `connection`) &&
        delete arg12.reusable,
      arg12.children)
    )
      for (let value of arg12.children) handleAction(value);
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.23`;
}

function Kdt(arg1) {
  let handleAction = (arg12) => {
    if (
      typeof arg12 == `object` &&
      arg12 &&
      (arg12.type === `browser` &&
        typeof arg12.url == `string` &&
        arg12.url &&
        (arg12.url = Q_(arg12.url)),
      arg12.children)
    )
      for (let value of arg12.children) handleAction(value);
  };
  if (arg1.children) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.24`;
}

function qdt(arg1) {
  arg1.version = `2.25`;
}

function Jdt(arg1) {
  let handleAction = (arg12, arg2) => {
    if (Array.isArray(arg12))
      for (let value of arg12)
        typeof value == `object` &&
          value &&
          (typeof value.id == `string` && arg2.add(value.id), handleAction(value.children, arg2));
  };
  arg1.children = [
    {
      type: `page`,
      id: ((arg12) => {
        let value = new Set();
        handleAction(arg12, value);
        let text = `page`;
        for (let number = 2; value.has(text); number++) text = `page${number}`;
        return text;
      })(arg1.children),
      name: I9(1),
      children: Array.isArray(arg1.children) ? arg1.children : [],
    },
  ];
  arg1.version = `2.26`;
}

function Ydt(arg1) {
  let handleAction = (arg12) => {
    if (typeof arg12 == `object` && arg12) {
      if (
        (typeof arg12.width == `string` && arg12.width.startsWith(`$`) && delete arg12.width,
        typeof arg12.height == `string` && arg12.height.startsWith(`$`) && delete arg12.height,
        Array.isArray(arg12.children))
      )
        for (let value of arg12.children) handleAction(value);
      if (typeof arg12.descendants == `object` && arg12.descendants !== null)
        for (let value of Object.values(arg12.descendants)) handleAction(value);
    }
  };
  if (Array.isArray(arg1.children)) for (let value of arg1.children) handleAction(value);
  arg1.version = `2.27`;
}

function Xdt(arg1) {
  arg1.version = `2.28`;
}

function Zdt(arg1) {
  let value = arg1.properties ?? {},
    options = {
      id: arg1.id || ydt(),
      x: value.x ?? 0,
      y: value.y ?? 0,
      ...(value.flipX && {
        flipX: true,
      }),
      ...(value.flipY && {
        flipY: true,
      }),
      ...(value.disabled && {
        disabled: true,
      }),
      ...(value.rotation && {
        rotation: c3(value.rotation) * -1,
      }),
      ...(value.opacity != null &&
        value.opacity !== 1 && {
          opacity: value.opacity,
        }),
      ...($dt(value) && {
        stroke: nft(value),
      }),
      ...(eft(value) && {
        effect: rft(value),
      }),
    };
  if (Qdt(value)) {
    let result = tft(value);
    result != null && (options.fill = result);
  }
  switch (arg1.type) {
    case `frame`:
      return {
        type: `frame`,
        ...options,
        width: value.width ?? 0,
        height: value.height ?? 0,
        ...(value.cornerRadius && {
          cornerRadius: value.cornerRadius,
        }),
        ...(value.frameMaskDisabled !== void 0 && {
          frameMaskDisabled: value.frameMaskDisabled,
        }),
        ...(arg1.children?.length && {
          children: arg1.children.map(Zdt),
        }),
      };
    case `group`:
      return {
        type: `group`,
        ...options,
        ...(arg1.children?.length && {
          children: arg1.children.map(Zdt),
        }),
      };
    case `rectangle`:
      return {
        type: `rectangle`,
        ...options,
        width: value.width ?? 0,
        height: value.height ?? 0,
        ...(value.cornerRadius && {
          cornerRadius: value.cornerRadius,
        }),
      };
    case `ellipse`:
      return {
        type: `ellipse`,
        ...options,
        width: value.width ?? 0,
        height: value.height ?? 0,
      };
    case `line`:
      return {
        type: `line`,
        ...options,
        width: value.width ?? 0,
        height: value.height ?? 0,
      };
    case `path`:
      return {
        type: `path`,
        ...options,
        width: value.width ?? 0,
        height: value.height ?? 0,
        ...(value.pathData && {
          geometry: value.pathData,
        }),
      };
    case `text`: {
      let options2 = {
        type: `text`,
        ...options,
        ...(value.textContent && {
          content: value.textContent,
        }),
        ...(value.fontFamily && {
          fontFamily: value.fontFamily,
        }),
        ...(value.fontSize && {
          fontSize: value.fontSize,
        }),
        ...(value.fontWeight && {
          fontWeight: String(value.fontWeight),
        }),
        ...(value.fontStyle &&
          value.fontStyle !== `normal` && {
            fontStyle: value.fontStyle,
          }),
        ...(value.letterSpacing && {
          letterSpacing: value.letterSpacing,
        }),
        ...(value.textGrowth && {
          textGrowth: value.textGrowth,
        }),
        ...(value.lineHeight && {
          lineHeight: value.lineHeight,
        }),
        ...(value.textAlign && {
          textAlign: value.textAlign,
        }),
      };
      switch (value.textAlignVertical) {
        case `top`:
          options2.textAlignVertical = `top`;
          break;
        case `center`:
        case `middle`:
          options2.textAlignVertical = `middle`;
          break;
        case `bottom`:
          options2.textAlignVertical = `bottom`;
      }
      switch (value.textGrowth) {
        case `auto`:
          break;
        case `fixed-width`:
          options2.width = value.width ?? 0;
          break;
        case `fixed-width-height`:
          ((options2.width = value.width ?? 0), (options2.height = value.height ?? 0));
      }
      return options2;
    }
    case `sticky_note`:
      return {
        type: `note`,
        ...options,
        width: value.width ?? 0,
        height: value.height ?? 0,
        ...(value.textContent && {
          content: value.textContent,
        }),
        ...(value.fontFamily && {
          fontFamily: value.fontFamily,
        }),
        ...(value.fontSize && {
          fontSize: value.fontSize,
        }),
        ...(value.fontWeight && {
          fontWeight: String(value.fontWeight),
        }),
        ...(value.fontStyle &&
          value.fontStyle !== `normal` && {
            fontStyle: value.fontStyle,
          }),
        ...(value.letterSpacing && {
          letterSpacing: value.letterSpacing,
        }),
        ...(value.fillColor && {
          color: value.fillColor,
        }),
      };
    case `icon_font`:
      return {
        type: `icon_font`,
        ...options,
        width: value.width ?? 0,
        height: value.height ?? 0,
        ...(value.iconFontName && {
          iconFontName: value.iconFontName,
        }),
        ...(value.iconFontFamily && {
          iconFontFamily: value.iconFontFamily,
        }),
      };
  }
  legacySchemaConverterLogger.error(`Failed to convert legacy node with data`, arg1);
  return null;
}

function Qdt(arg1) {
  return (arg1.fillColor != null && arg1.fillColor !== `transparent`) || arg1.fillGradient != null;
}

function $dt(arg1) {
  return !!(arg1.strokeColor && arg1.strokeWidth);
}

function eft(arg1) {
  return !!(arg1.blurFilter && arg1.blurFilter > 0) || !!arg1.dropShadowFilter?.enabled;
}

function tft(arg1) {
  return arg1.fillGradient
    ? null
    : arg1.fillColor == null
      ? `#000000`
      : (ift(arg1.fillColor) ?? arg1.fillColor);
}

function nft(arg1) {
  let options = {};
  switch (
    (arg1.strokeWidth && (options.thickness = arg1.strokeWidth),
    arg1.lineJoin && (options.join = arg1.lineJoin),
    arg1.strokeColor && (options.fill = arg1.strokeColor),
    arg1.strokeAlignment)
  ) {
    case 0:
      options.align = `outside`;
      break;
    case 0.5:
      options.align = `center`;
      break;
    case 1:
      options.align = `inside`;
  }
  options.cap = arg1.lineCap;
  return options;
}

function rft(arg1) {
  let items = [];
  if (
    (arg1.blurFilter &&
      arg1.blurFilter > 0 &&
      items.push({
        type: `blur`,
        radius: arg1.blurFilter,
      }),
    arg1.dropShadowFilter?.enabled)
  ) {
    let dropShadowFilter = arg1.dropShadowFilter,
      result = u6(dropShadowFilter.color ?? `#000000ff`);
    result[3] *= dropShadowFilter.alpha ?? 1;
    dropShadowFilter.color &&
      items.push({
        type: `shadow`,
        shadowType: `outer`,
        offset: {
          x: dropShadowFilter.offset?.x ?? 0,
          y: dropShadowFilter.offset?.y ?? 0,
        },
        blur: dropShadowFilter.blur ?? 0,
        spread: dropShadowFilter.spread ?? 0,
        color: t6(result),
      });
  }
  return items.length === 1 ? items[0] : items;
}

function ift(arg1) {
  let result = arg1
    .replace(/\s/g, ``)
    .toLowerCase()
    .match(/^rgba?\((\d+),(\d+),(\d+)(?:,([0-9]*\.?[0-9]+))?\)$/);
  if (!result) return null;
  let [, value, value2, value3, value4] = result,
    result2 = parseInt(value, 10),
    result3 = parseInt(value2, 10),
    result4 = parseInt(value3, 10),
    value5 = value4 === void 0 ? 1 : Math.min(1, Math.max(0, parseFloat(value4)));
  if (result2 < 0 || result2 > 255 || result3 < 0 || result3 > 255 || result4 < 0 || result4 > 255)
    return null;
  let handleAction = (arg12) => Math.round(arg12).toString(16).padStart(2, `0`),
    result5 = handleAction(result2),
    result6 = handleAction(result3),
    result7 = handleAction(result4),
    result8 = handleAction(value5 * 255);
  return value5 < 1 ? `#${result5}${result6}${result7}${result8}` : `#${result5}${result6}${result7}`;
}

var aft = 512;
var oft = 50;
var sft = 10;
function cft(arg1) {
  switch (typeof arg1) {
    case `string`:
      return arg1.length > aft ? arg1.slice(0, aft) : arg1;
    case `number`:
      return Number.isFinite(arg1) ? arg1 : void 0;
    case `boolean`:
      return arg1;
    default:
      return arg1 === null ? null : void 0;
  }
}

function lft(arg1) {
  if (arg1 == null) return;
  let options = {};
  for (let [value, value2] of Object.entries(arg1)) {
    if (Array.isArray(value2)) {
      let items = [];
      for (let value3 of value2.slice(0, oft)) {
        let result2 = cft(value3);
        result2 !== void 0 && items.push(result2);
      }
      options[value] = items;
      continue;
    }
    let result = cft(value2);
    result !== void 0 && (options[value] = result);
  }
  return options;
}

function R9(arg1) {
  return arg1 instanceof Error
    ? arg1.name || `Error`
    : typeof arg1 == `string`
      ? `string`
      : arg1 === null
        ? `null`
        : typeof arg1;
}

function uft(arg1) {
  return arg1.replace(/, got .*$/, ``);
}

function dft(arg1) {
  let result = arg1.split(`
`),
    result2 = result.slice(0, sft).map(uft);
  result.length > sft && result2.push(`... ${result.length - sft} more`);
  return result2.join(`
`);
}

function fft(arg1) {
  return {
    errorCount: arg1.length,
    errors: dft(
      arg1.map((item) => `${item.path}: ${item.message}`).join(`
`),
    ),
  };
}

var pft = {
  page: pBe,
  frame: lBe,
  variants: Gze,
  group: Kze,
  rectangle: qze,
  ellipse: Jze,
  line: Yze,
  polygon: Zze,
  path: Xze,
  text: eBe,
  note: tBe,
  icon: nBe,
  ref: oBe,
  script: rBe,
  browser: iBe,
  connection: void 0,
};
function z9(arg1, arg2, arg3, arg4, arg5) {
  let value = pft[arg1];
  if (!value) {
    let text2 = `Unknown node type: ${arg1}`;
    arg4?.(text2);
    return arg2;
  }
  let options = {
    errors: [],
    partial: arg3,
    transform: Jft,
  };
  value(arg2, options, ``);
  let text = ``;
  for (let value2 of options.errors)
    if (arg5 != null && value2.unexpectedProperty === true && value2.path.lastIndexOf(`/`) === 0) {
      let result = value2.path.slice(1);
      delete arg2[result];
      arg5(result);
    } else text += `\n - ${value2.path} ${value2.message}`;
  text.length !== 0 && arg4?.(`Invalid properties:${text}`);
  return arg2;
}

function mft(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1) throw Error(`Node data must be an object`);
  let type = arg1.type;
  if (typeof type != `string`) throw Error(`Missing or invalid "type" property in node data`);
  return z9(type, arg1, false, arg2, arg3);
}

function hft(arg1, arg2) {
  let value = pft[arg1];
  if (!value) return [];
  let options = {
    errors: [],
    partial: true,
    transform: Jft,
  };
  value(arg2, options, ``);
  let items = [];
  for (let value2 of options.errors)
    value2.unexpectedProperty === true &&
      value2.path.lastIndexOf(`/`) === 0 &&
      items.push(value2.path.slice(1));
  return items;
}

var fileManagerLogger = new Logger(`pencil-editor:file-manager`);
var gft = {
  version: CBe,
  children: [],
};
var _ft = 8;
function vft(arg1, arg2) {
  if (!Array.isArray(arg1)) return;
  let value = new Map(),
    items = [];
  for (let number = 0; number < arg1.length; number++) {
    let value2 = arg1[number];
    if (typeof value2 != `object` || !value2) {
      items.push(`fonts[${number}]: expected object`);
      continue;
    }
    if (typeof value2.name != `string`) {
      items.push(`fonts[${number}]: 'name' must be a string`);
      continue;
    }
    if (typeof value2.url != `string`) {
      items.push(`fonts[${number}]: 'url' must be a string`);
      continue;
    }
    let result = value.get(value2.name);
    result ||
      ((result = {
        name: value2.name,
        styles: [],
      }),
      value.set(value2.name, result));
    let items2 = [],
      number2 = 400;
    if (
      (value2.weight !== void 0 &&
        (typeof value2.weight == `number`
          ? (number2 = value2.weight)
          : Array.isArray(value2.weight) &&
              value2.weight.length === 2 &&
              typeof value2.weight[0] == `number` &&
              typeof value2.weight[1] == `number`
            ? (number2 = value2.weight[0])
            : items.push(`fonts[${number}]: 'weight' must be a number or [number, number]`)),
      value2.axes !== void 0 && !Array.isArray(value2.axes))
    )
      items.push(`fonts[${number}]: 'axes' must be an array`);
    else if (Array.isArray(value2.axes))
      for (let number3 = 0; number3 < value2.axes.length; number3++) {
        let value3 = value2.axes[number3];
        typeof value3 != `object` || !value3
          ? items.push(`fonts[${number}].axes[${number3}]: expected object`)
          : typeof value3.tag == `string`
            ? value3.tag.length === 4
              ? value3.start !== void 0 && typeof value3.start != `number`
                ? items.push(`fonts[${number}].axes[${number3}]: 'start' must be a number`)
                : value3.end !== void 0 && typeof value3.end != `number`
                  ? items.push(`fonts[${number}].axes[${number3}]: 'end' must be a number`)
                  : items2.push({
                      tag: value3.tag,
                      start: value3.start,
                      end: value3.end,
                    })
              : items.push(`fonts[${number}].axes[${number3}]: 'tag' must be 4 characters`)
            : items.push(`fonts[${number}].axes[${number3}]: 'tag' must be a string`);
      }
    let result2 = Y6(value2.url, arg2);
    result2 !== `` &&
      result.styles.push({
        url: result2,
        weight: number2,
        italic: value2.style === `italic`,
        axes: items2.length > 0 ? items2 : void 0,
      });
  }
  items.length > 0 &&
    _x.error(
      j4().formatMessage({
        id: `files.toast.fontsParseFailed`,
        defaultMessage: `Failed to parse fonts`,
      }),
      {
        description: items.join(`
`),
      },
    );
  return Array.from(value.values());
}

function yft(arg1, arg2) {
  let result = arg1.toSorted((arg12, arg22) => arg12.name.localeCompare(arg22.name)),
    items = [];
  for (let value of result)
    for (let value2 of value.styles) {
      let value3 = value2.axes?.find((arg12) => arg12.tag === `wght`),
        value4;
      value3?.start !== void 0 && value3?.end !== void 0
        ? (value4 = [value3.start, value3.end])
        : value2.weight && (value4 = value2.weight);
      let result2 = Fi.from(value2.url);
      result2 = (result2 && arg2?.mapFont?.(result2)) ?? result2;
      items.push({
        name: value.name,
        url: ob(result2, arg2?.baseURI)?.toString() ?? value2.url,
        style: value2.italic ? `italic` : void 0,
        weight: value4 === 400 ? void 0 : value4,
        axes: value2.axes?.length
          ? value2.axes.map((item) => ({
              tag: item.tag,
              start: item.start,
              end: item.end,
            }))
          : void 0,
      });
    }
  return items;
}

var bft = class extends Error {
  constructor(arg1) {
    super(arg1);
    this.name = `DocumentParseError`;
  }
};
var xft = class extends bft {
  constructor(arg1) {
    super(`Unsupported file format ${arg1}`);
    this.version = arg1;
  }
};
var FileManager = class {
  constructor(arg1) {
    this.fileToken = void 0;
    this.fileTokenPersisted = false;
    this.manager = arg1;
  }
  async open(arg1) {
    this.manager.clearDocument();
    let uri = this.manager.documentManager.document.uri,
      result = this.manager.scenegraph.beginUpdate();
    try {
      let value;
      value = typeof arg1 == `string` ? arg1 : await arg1;
      await this.loadContent(result, value, uri);
      fileManagerLogger.debug(`Scene loaded successfully.`);
      return true;
    } catch (error) {
      error instanceof bft || v2(error);
      fileManagerLogger.error(`Error loading scene graph:`, error.toString());
      _x.error(
        uri
          ? j4().formatMessage(
              {
                id: `files.toast.openFailed`,
                defaultMessage: `Failed to open {file}`,
              },
              {
                file: zi(uri),
              },
            )
          : j4().formatMessage({
              id: `files.toast.openFileFailed`,
              defaultMessage: `Failed to open the file`,
            }),
        {
          description:
            error instanceof xft
              ? j4().formatMessage(
                  {
                    id: `files.toast.unsupportedFormat`,
                    defaultMessage: `Unsupported file format {version}. Update OpenCanvas to the latest version.`,
                  },
                  {
                    version: error.version,
                  },
                )
              : error instanceof Error
                ? error.message
                : void 0,
        },
      );
      return false;
    } finally {
      this.manager.scenegraph.commitBlock(result, {
        undo: false,
      });
      this.manager.requestFrame();
    }
  }
  async loadFile(arg1, arg2, arg3, value = false) {
    let documentManager = this.manager.documentManager;
    arg3 ??= documentManager.createDocumentID();
    let result = documentManager.documents.get(arg3),
      documentByURI = documentManager.getDocumentByURI(arg2);
    if (documentByURI && documentByURI !== result) throw Error(`${arg2} is already loaded`);
    if (result?.isValid() && result.uri?.toString() !== arg2.toString())
      throw Error(`Document '${arg3}' is loaded from '${result.uri}', not '${arg2}'`);
    result?.isBroken() &&
      result.uri?.toString() !== arg2.toString() &&
      documentManager.unsafeMoveDocument(arg1.rollback, result, arg2);
    let value2 = arg1.rollback.length,
      value3;
    try {
      let value4 = await this.manager.resourceLoader.readFile(arg2.toString(), fb.Document);
      if (
        (value && this.manager.undoManager.hasRedo()) ||
        documentManager.documents.get(arg3) !== result
      )
        return;
      value3 = Array.from(this.manager.selectionManager.selectedNodes, (arg12) => arg12.path);
      await this.loadContent(arg1, new TextDecoder().decode(value4), arg2, arg3);
    } catch (error) {
      if (result?.isValid()) throw error;
      fileManagerLogger.error(`Cannot import '${arg2}'!`, error);
      this.manager.undoManager.replay(arg1.rollback.splice(value2), null);
      result || documentManager.unsafeAddNewDocument(arg1.rollback, arg3, arg2, true);
    }
    let items = [],
      handleAction = (arg12) => {
        if (arg12.type === `broken_ref`) {
          let value4 = arg12;
          !value4.prototype && value4.data.ref.startsWith(`${arg3}:`) && items.push(value4);
        } else arg12.children.forEach(handleAction);
      };
    handleAction(documentManager.document.rootNode);
    for (let value4 of items)
      this.replaceNode(arg1, value4, value4.data, (arg12) => {
        fileManagerLogger.error(`Invalid property '${arg12}'`);
      });
    value3 &&
      this.manager.selectionManager.setSelection(
        new Set(value3.flatMap((item) => this.manager.scenegraph.getNodeByPath(item) ?? [])),
      );
    return documentManager.documents.get(arg3);
  }
  removeImport(arg1, arg2) {
    for (let value of [...arg2.pages]) arg1.deleteNode(value);
    for (let value of Array.from(this.manager.variableManager.variables.values()))
      value.document === arg2 && arg1.deleteVariable(value.qualifiedName);
    arg1.setThemes(
      Array.from(this.manager.variableManager.themes.values()).filter((item) => item.document !== arg2),
    );
    this.manager.documentManager.unsafeRemoveDocument(arg1.rollback, arg2);
  }
  async loadContent(arg1, arg2, arg3, arg4) {
    let value;
    if (arg2.trim() === ``) value = structuredClone(gft);
    else
      try {
        value = JSON.parse(arg2);
      } catch {
        try {
          value = JSON.parse(_rt(arg2));
        } catch (error) {
          throw new bft(`Failed to parse "${arg3}": ${error}`);
        }
      }
    value.version !== `2.28` && (value = xdt(value));
    let options = {
      errors: [],
      partial: false,
    };
    if ((mBe(value, options, ``), options.errors.length > 0)) {
      let value8 =
        `Document is not valid:
` +
        options.errors.map((item) => `- ${item.path} - ${item.message}`).join(`
`);
      fileManagerLogger.error(value8);
      this.manager.telemetry(`document-validation`, fft(options.errors));
    }
    let value2 = value;
    Array.isArray(value2.children) || (value2.children = []);
    let result = Wft(value2);
    result && fileManagerLogger.error(`Document had nodes outside of pages or nested pages`);
    for (let value8 of value2.children)
      qb(value8, (arg12) => {
        arg12.id ??= SceneGraph.createUniqueID();
        (arg12.type === `frame` || arg12.type === `variants` || arg12.type === `ref`) &&
          delete arg12.placeholder;
      });
    if (
      (Kft(value2) &&
        (_x.warning(
          j4().formatMessage({
            id: `files.toast.problemsFixed`,
            defaultMessage: `Some problems were fixed automatically`,
          }),
          {
            description: j4().formatMessage({
              id: `files.toast.duplicateIds`,
              defaultMessage: `The document contained duplicate identifiers`,
            }),
          },
        ),
        fileManagerLogger.error(`Document had duplicate IDs`)),
      value2.version !== `2.28`)
    )
      throw (
        fileManagerLogger.error(`Unsupported file format: ${value2.version}`),
        new xft(value2.version)
      );
    let documentManager = this.manager.documentManager,
      value3,
      value4 = false;
    if (arg4 === void 0) value3 = documentManager.document;
    else {
      let result4 = documentManager.documents.get(arg4);
      result4
        ? ((value3 = result4),
          (value4 = true),
          result4.isBroken() &&
            documentManager.unsafeSetRootNode(
              arg1.rollback,
              result4,
              this.manager.scenegraph.createRootNode(result4),
            ))
        : (value3 = documentManager.unsafeAddNewDocument(arg1.rollback, arg4, arg3, false));
    }
    if (arg4 === void 0) {
      let fileToken = value2.fileToken;
      fileToken && S9().safeParse(fileToken).success
        ? ((this.fileToken = fileToken), (this.fileTokenPersisted = true))
        : ((this.fileToken = this.createFileToken()), (this.fileTokenPersisted = false));
    }
    this.setDocumentFonts(value3, vft(value2.fonts, arg3), arg1.rollback);
    let value5 = false;
    if (arg4 === void 0) {
      if (!arg3?.decodedPath.toLowerCase().endsWith(`.lib.pen`))
        for (let [value8, value9] of Object.entries(value2.imports ?? {})) {
          let value10;
          try {
            if (((value10 = Fi.from(value9)), value10)) arg3 && (value10 = value10?.withBase(arg3));
            else {
              fileManagerLogger.error(`Invalid import URI: ${value9}`);
              continue;
            }
          } catch (error) {
            fileManagerLogger.error(`Cannot import '${value9}' with base URI '${arg3}'`, error);
            continue;
          }
          try {
            let result4 = new TextDecoder().decode(
              await this.manager.resourceLoader.readFile(value10.toString(), fb.Document),
            );
            await this.loadContent(arg1, result4, value10, value8);
          } catch (error) {
            fileManagerLogger.error(`Cannot import '${value9}'!`, error);
            value5 = true;
            this.manager.documentManager.unsafeAddNewDocument(arg1.rollback, value8, value10, true);
          }
        }
    } else
      for (let value8 of value2.children)
        qb(value8, (arg12) => {
          arg12.id = ST(arg12.id, value3);
          arg12.type === `ref`
            ? ((arg12.ref = arg12.ref
                .split(`/`)
                .map((item) => ST(item, value3))
                .join(`/`)),
              (arg12.descendants =
                arg12.descendants &&
                Object.fromEntries(
                  Object.entries(arg12.descendants).map(([value9, value10]) => [
                    value9
                      .split(`/`)
                      .map((item) => ST(item, value3))
                      .join(`/`),
                    value10,
                  ]),
                )))
            : arg12.type === `frame` &&
              (arg12.slot = Array.isArray(arg12.slot)
                ? arg12.slot?.map((arg13) => ST(arg13, value3))
                : void 0);
        });
    let value6 = value2.variables ?? {};
    for (let value8 of Array.from(this.manager.variableManager.variables.values()))
      value8.document === value3 &&
        (value6[value8.name]?.type === value8.type
          ? arg1.setVariable(value8, [])
          : arg1.deleteVariable(value8.qualifiedName));
    value2.variables && qft(arg1.rollback, value2.variables, this.manager.variableManager, value3);
    let result2 = Object.entries(value2.themes ?? {}).map(([value8, value9]) => ({
        name: value8,
        document: value3,
        values: value9,
      })),
      result3 = Array.from(this.manager.variableManager.themes.values()).filter(
        (item) => item.document !== value3,
      );
    (result2.length !== 0 || result3.length !== this.manager.variableManager.themes.size) &&
      this.manager.variableManager.unsafeSetThemes(result2.concat(result3), arg1.rollback);
    let handleAction = (arg12) => (arg4 === void 0 ? arg12 : ST(arg12, value3)),
      handleAction2 = ([value8, value9]) => [arg4 === void 0 ? value8 : ST(value8, value3), value9],
      value7 = false,
      handleAction3 = (arg12) => {
        fileManagerLogger.error(arg12);
        this.manager.telemetry(`document-validation-insert`, {
          message: dft(arg12),
        });
      },
      handleAction4 = (arg12) => {
        fileManagerLogger.error(`Invalid property '${arg12}'`);
        value7 = true;
      },
      handleAction5 = (arg12) => {
        fileManagerLogger.error(`Invalid ref '${arg12}'`);
        value7 = true;
      },
      handleAction6 = (arg12, arg22, arg32) => {
        fileManagerLogger.error(`Invalid override path '${arg32}' for '${arg12}'`);
        value7 = true;
      };
    if (value4) {
      this.spliceNodes(
        arg1,
        [
          {
            parent: value3.rootNode,
            index: 0,
            removed: value3.pages.slice(),
            nodes: value2.children,
          },
        ],
        {
          mapVariable: handleAction,
          mapTheme: handleAction2,
          baseURI: arg3,
          reportValidationError: handleAction3,
          reportInvalidProperty: handleAction4,
          reportInvalidRef: handleAction5,
          reportInvalidOverridePath: handleAction6,
        },
        (arg12) => `There's a cycle in the reference graph: ${arg12}!`,
      );
      let result4 = ST(``, value3),
        themes = this.manager.variableManager.themes,
        handleAction7 = (arg12) => {
          let theme = arg12.properties.theme;
          if (theme) {
            let value8 = new Map(
              [...theme].filter(
                ([value9, value10]) =>
                  !value9.startsWith(result4) || themes.get(value9)?.values.includes(value10),
              ),
            );
            value8.size !== theme.size &&
              arg1.update(arg12, {
                theme: value8,
              });
          }
          arg12.children.forEach(handleAction7);
        };
      handleAction7(this.manager.documentManager.document.rootNode);
    } else {
      let result4 = value3.pages.slice();
      this.insertNodesIntoParents(
        arg1,
        new Map([
          [
            value3.rootNode,
            {
              nodes: value2.children,
            },
          ],
        ]),
        handleAction,
        handleAction2,
        arg3,
        handleAction3,
        handleAction4,
        handleAction5,
        handleAction6,
      );
      result4.includes(this.manager.activePage) &&
        this.manager.showOpenedPage(value3.pages[result4.length]);
      for (let value8 of result4) arg1.deleteNode(value8);
    }
    (value5 || value7 || result) &&
      _x.warning(
        arg3
          ? j4().formatMessage(
              {
                id: `files.toast.fileHadProblems`,
                defaultMessage: `{file} had problems`,
              },
              {
                file: zi(arg3),
              },
            )
          : j4().formatMessage({
              id: `files.toast.documentHadProblems`,
              defaultMessage: `This document had problems`,
            }),
        {
          description: value5
            ? j4().formatMessage({
                id: `files.toast.librariesMissing`,
                defaultMessage: `Some imported libraries were not found while opening this document`,
              })
            : j4().formatMessage({
                id: `files.toast.invalidDataSkipped`,
                defaultMessage: `Some invalid data was skipped while opening this document`,
              }),
        },
      );
  }
  setDocumentFonts(arg1, arg2, arg3) {
    let fonts = arg1.fonts;
    arg1.fonts = arg2;
    arg3?.push(new E2((arg12, arg22) => this.setDocumentFonts(arg1, fonts, arg22)));
  }
  export(arg1) {
    let result = Fi.from(arg1.fileURI);
    if (result == null) throw Error(`Invalid document location "${arg1.fileURI}"`);
    let value;
    arg1.newFileToken && (value = this.createFileToken());
    let value2 = new Map(),
      value3;
    if (arg1.dependencyMove != null) {
      let result3 = Cft(arg1.dependencyMove.assetFolderURI),
        result4 = Cft(arg1.dependencyMove.sourceWorkspaceURI, true),
        decodedPath = Cft(arg1.dependencyMove.targetWorkspaceURI).decodedPath,
        value4 = result4.scheme === `file:` ? void 0 : result4.toString(),
        value5 = value4 == null ? result4.decodedPath : void 0,
        value6 = new Set();
      value3 = (arg12) => {
        let result5 = wft(arg12),
          value7 =
            result5 == null && value4 != null && arg12.toString().startsWith(value4)
              ? arg12.toString()
              : void 0,
          value8 = result5 ?? value7,
          value9;
        if (
          value8 != null &&
          ((value9 = value2.get(value8)),
          value9 == null &&
            (value7 != null ||
              (value5 != null && value8.startsWith(value5)) ||
              !value8.startsWith(decodedPath)))
        ) {
          let result6 = zi(arg12),
            value10 = result6.toLowerCase().endsWith(`.lib.pen`) ? `.lib.pen` : Yft(result6),
            text = `${C5(uet(result6, value10, true), (arg13) => value6.has(`${arg13}${value10}`.toLowerCase()))}${value10}`;
          value6.add(text.toLowerCase());
          let result7 = Hi(text).withBase(result3),
            documentByURI = this.manager.documentManager.getDocumentByURI(arg12);
          value9 =
            documentByURI != null && documentByURI.id != null && !documentByURI.isBroken()
              ? {
                  kind: 1,
                  library: documentByURI,
                  toURI: result7,
                }
              : {
                  kind: 0,
                  fromURI: arg12,
                  toURI: result7,
                };
          value2.set(value8, value9);
        }
        return value9?.toURI ?? arg12;
      };
    }
    let result2 = this.serializeDocument({
        document: this.manager.documentManager.document,
        baseURI: result,
        fileToken: value,
        mapImport: value3,
        mapFont: value3,
        mapImage: value3,
        mapScript: value3,
        mapShader: value3,
      }),
      options = {
        content: JSON.stringify(result2, null, 2),
        libraries: [],
        movedDependencies: [],
      };
    for (let value4 of value2.values())
      switch (value4.kind) {
        case 1: {
          let result3 = this.serializeDocument({
            document: value4.library,
            baseURI: value4.toURI,
            mapFont: value3,
            mapImage: value3,
            mapScript: value3,
            mapShader: value3,
          });
          options.libraries.push({
            fileURI: value4.toURI.toString(),
            content: JSON.stringify(result3, null, 2),
          });
          break;
        }
        case 0:
          break;
        default:
          throw Error(`Unhandled planned copy: ${value4}`);
      }
    for (let value4 of value2.values())
      switch (value4.kind) {
        case 0:
          options.movedDependencies.push({
            fromURI: value4.fromURI.toString(),
            toURI: value4.toURI.toString(),
          });
          break;
        case 1:
          break;
        default:
          throw Error(`Unhandled planned copy: ${value4}`);
      }
    value ?? (this.fileTokenPersisted = true);
    return options;
  }
  createFileToken() {
    return crypto.randomUUID();
  }
  markFileTokenConsumed(arg1) {
    arg1 === this.fileToken && !this.fileTokenPersisted && this.manager.documentModified();
  }
  draftSnapshot(value = {}) {
    let value2 = value.root ?? `zip:///`,
      value3 = new Map(),
      value4 = new Map(),
      value5 = new Map(),
      value6 = new Map(),
      value7 = new Map(),
      value8 = new Set(),
      value9 = new Set(),
      value10 = new Set(),
      value11 = new Set(),
      value12 = new Set(),
      value13 = new Map(),
      value14 = new Map();
    for (let value16 of this.manager.scenegraph.getNodes())
      if (value16 instanceof Xw) {
        let result3 = eT(value16);
        result3 &&
          value14.set(
            result3,
            Fi.from(`${value2}browser-previews/${encodeURIComponent(value16.path)}.jpg`),
          );
      }
    let handleAction = (arg1, arg2, arg3, arg4, value16 = Yft(zi(arg1))) => {
        if (arg1.isAbsolute && arg1.scheme !== `file:`) return arg1;
        let result3 = arg1.toString(),
          result4 = arg2.get(result3);
        if (result4) return result4;
        let text = `${C5(uet(zi(arg1), value16, true), (arg12) => arg3.has(`${arg12}${value16}`))}${value16}`;
        arg3.add(text);
        let result5 = Fi.from(`${value2}${arg4}/${encodeURIComponent(text)}`);
        arg2.set(result3, result5);
        return result5;
      },
      options = {
        mapFont: (arg1) => handleAction(arg1, value4, value9, `fonts`),
        mapImage: (arg1) => handleAction(arg1, value3, value8, `images`),
        mapScript: (arg1) => handleAction(arg1, value5, value10, `scripts`),
        mapShader: (arg1) => handleAction(arg1, value6, value11, `shaders`),
        mapImport: (arg1) => handleAction(arg1, value7, value12, `libraries`, `.lib.pen`),
      };
    for (let value16 of this.manager.documentManager.documents.values()) {
      if (value16.id === void 0 || value16.uri?.scheme !== `file:`) continue;
      let result3 = this.serializeDocument({
        baseURI: options.mapImport(value16.uri),
        document: value16,
        ...options,
      });
      value13.set(value16.uri.toString(), Mb(JSON.stringify(result3, null, 0)));
    }
    let document2 = this.manager.documentManager.document,
      value15 = Sr;
    switch (document2.kind) {
      case wi.File:
      case wi.Managed:
      case wi.Bundled:
        document2.uri != null && (value15 = zi(document2.uri));
        break;
      default: {
        let kind = document2.kind;
        throw Error(`Unhandled document kind: ${kind}`);
      }
    }
    let result = Fi.from(`${value2}${encodeURIComponent(value.fileName ?? value15)}`),
      result2 = this.serializeDocument({
        baseURI: result,
        document: document2,
        fileToken: value.newFileToken ? this.createFileToken() : void 0,
        ...options,
      });
    return {
      document: {
        uri: result,
        content: Mb(JSON.stringify(result2, null, 0)),
      },
      libraries: new Map(
        Array.from(value7.entries()).map(([value16, value17]) => [
          value16,
          {
            uri: value17,
            content: value13.get(value16),
          },
        ]),
      ),
      images: value3,
      fonts: value4,
      scripts: value5,
      shaders: value6,
      browserPreviews: value14,
    };
  }
  async checkForMissingFiles(arg1) {
    let items = [],
      number = 0,
      handleAction = async () => {
        for (; number < arg1.length; ) {
          let value = arg1[number++];
          try {
            let value2 = await this.manager.ipc.request(`stat-file`, value);
            (value2.exists && value2.isFile) || items.push(value);
          } catch (error) {
            fileManagerLogger.error(`Failed to stat ${value}`, error);
            items.push(value);
          }
        }
      },
      result = Array.from(
        {
          length: Math.min(_ft, arg1.length),
        },
        () => handleAction(),
      );
    await Promise.all(result);
    return items.map((item) => Fi.from(item));
  }
  serializeDocument(arg1) {
    if (arg1.document.isBroken()) throw Error(`Document ${arg1.document.uri} is broken!`);
    let items = [];
    for (let value of arg1.document.pages)
      items.push(
        Xb(value, {
          ...arg1,
          checkStructure: true,
        }),
      );
    let options = {
      version: CBe,
      children: items,
      themes: aWe(
        Array.from(this.manager.variableManager.themes.entries()).filter(
          ([value, value2]) => value2.document === arg1.document,
        ),
        arg1,
      ),
      variables: ab(
        Array.from(this.manager.variableManager.variables.values()).filter(
          (item) => item.document === arg1.document,
        ),
        arg1,
      ),
    };
    if (arg1.document.id === void 0) {
      let value =
        arg1.document.id === void 0
          ? Array.from(this.manager.documentManager.documents.values())
              .filter((item) => item.id !== void 0)
              .map((item) => [
                item.id,
                ob(arg1?.mapImport?.(item.uri) ?? item.uri, arg1?.baseURI).toString(),
              ])
          : [];
      value.length > 0 && (options.imports = Object.fromEntries(value));
      let value2 = arg1.fileToken ?? this.fileToken;
      value2 != null && (options.fileToken = value2);
    }
    arg1.document.fonts && (options.fonts = yft(arg1.document.fonts, arg1));
    return options;
  }
  insertNodes(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    if (arg2.destroyed) throw Error(`'${arg2.id}' is no longer in the document.`);
    Uft(arg2);
    let result = arg4.map((item) => mft(item, arg5, arg6));
    return this.insertNodesIntoParents(
      arg1,
      new Map([
        [
          arg2,
          {
            index: arg3,
            nodes: result,
          },
        ],
      ]),
      (arg12) => arg12,
      (arg12) => arg12,
      this.manager.documentManager.document.uri,
      arg5,
      arg6,
      arg7,
      arg8,
    );
  }
  insertNodesIntoParents(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    return arg1.changeVariants([...arg2.keys()], () =>
      this.insertNodesIntoParentsNow(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9),
    );
  }
  insertNodesIntoParentsNow(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    let items = [];
    for (let [value, { index: value2 }] of arg2) {
      if (value.prototype?.node && value.children.length !== 0 && !value.prototype.childrenOverridden)
        throw Error(
          `To modify '${value.path}' (${Bft(value)}), use Update("${value.path}", {...}) to update properties, or Replace("${value.path}", {...}) to replace it.`,
        );
      if (value2 !== void 0 && (value2 < 0 || value2 > value.children.length))
        throw Error(
          `Invalid insertion index ${value2}, ${value.type === `root` ? `the document` : `parent node '${value.path}'`} has ${value.children.length} children!`,
        );
      value.prototype?.node &&
        !value.prototype.childrenOverridden &&
        (this.manager.scenegraph.components.setChildrenOverridden(value, arg1.rollback, true, false),
        items.push(value));
    }
    let result = this.spliceNodes(
      arg1,
      [...arg2].map(([value, { index: value2, nodes: value3 }]) => ({
        parent: value,
        index: value2 ?? value.children.length,
        removed: [],
        nodes: value3,
      })),
      {
        mapVariable: arg3,
        mapTheme: arg4,
        baseURI: arg5,
        reportValidationError: arg6,
        reportInvalidProperty: arg7,
        reportInvalidRef: arg8,
        reportInvalidOverridePath: arg9,
      },
      (arg12) => `There's a cycle in the reference graph: ${arg12}!`,
    );
    for (let value of items) this.manager.scenegraph.components.recloneInstances(value, arg1.rollback);
    let result2 = [...arg2.values()].flatMap(({ nodes }) => nodes.map((item) => result.get(item.id)));
    return [...result2, ...[...result.values()].filter((item) => !result2.includes(item))];
  }
  spliceNodes(arg1, arg2, arg3, arg4) {
    let scenegraph = this.manager.scenegraph,
      value = new Map(),
      value2 = new Map();
    for (let { removed, nodes } of arg2)
      for (let value4 of nodes)
        (qb(value4, (arg12) => {
          if (arg12.id == null) {
            arg12.id = SceneGraph.createUniqueID();
            return;
          }
          let nodeByPath = scenegraph.getNodeByPath(arg12.id);
          if (nodeByPath && !removed.some((item) => nodeByPath.isDescendandOf(item)))
            throw Error(`Another node with id '${arg12.id}' already exists!`);
        }),
          (value = V9(value4, value, value2)));
    let value3 = new Map();
    try {
      this.buildNodes(arg1, value3, {
        splices: arg2,
        dataIndex: value,
        dataParents: value2,
        ...arg3,
      });
      let result = arg2.map(({ nodes }) => nodes.flatMap((item) => value3.get(item.id) ?? []));
      for (let [value4, { parent: value5, removed: value6 }] of arg2.entries()) {
        let result2 = fT(value5, result[value4]);
        if (result2) throw Error(arg4(pT(result2), value6));
      }
      for (let [
        value4,
        { parent: value5, index: value6, removed: value7, nodes: value8 },
      ] of arg2.entries()) {
        let value9 = value7.length === 1 && value8.length === 1,
          value10 = new Map(),
          handleAction = (arg12) => {
            let result2 = value.get(arg12.id),
              result3 = value3.get(arg12.id);
            if (
              result3 &&
              arg12.isUnique &&
              (arg12.reusable || O2(arg12)) &&
              (result2?.type === `variants` || (result2 && `reusable` in result2 && result2.reusable))
            ) {
              for (let node = result3.prototype?.node; node; node = node.prototype?.node)
                if (node === arg12)
                  throw Error(
                    `Can't replace '${arg12.path}' with a component that is an instance of it!`,
                  );
              value10.set(arg12, result3);
            }
            arg12.children.forEach(handleAction);
          };
        if ((value7.forEach(handleAction), value9 && result[value4].length === 1)) {
          let [value11] = value7;
          value11.isUnique
            ? this.manager.scenegraph.components.setOverriddenNode(
                result[value4][0],
                null,
                value11.overriddenNode,
                value11.overriddenChild,
              )
            : value11.parent?.prototype &&
              !value11.parent.prototype.childrenOverridden &&
              this.manager.scenegraph.components.setOverriddenNode(
                result[value4][0],
                null,
                value11.prototype?.node,
                value11.parent
                  ? value11.parent.resolvedPrototype?.children[value11.parent.childIndex(value11)]
                  : void 0,
              );
        }
        arg1.splice(value5, value6, value7, result[value4], value10);
      }
      this.insertIntoSceneGraph(arg1, value3.values());
      return value3;
    } catch (error) {
      throw (this.deleteCreatedTrees(arg1, value3.values()), error);
    }
  }
  moveNodes(arg1, arg2) {
    for (let value of arg2) {
      let node = value.node,
        index = value.index,
        value2 = value.parent ?? node.parent;
      if ((Uft(value2), value2 !== node.parent && value2.assertCanAddChild(node, null), node.isPage)) {
        arg1.changeParent(node, value2, index);
        continue;
      }
      if (node.parent?.prototype?.node && !node.parent.prototype.childrenOverridden) {
        let uniqueAncestor = node.parent?.uniqueAncestor;
        throw Error(
          `Cannot move descendants of instances! ('${node.path}' is a child of '${node.parent.path}', ${node.parent === uniqueAncestor ? `` : `which is under '${uniqueAncestor?.path}', `}an instance of '${uniqueAncestor?.prototype?.node?.path}')`,
        );
      }
      let result = arg1.leaveForMove(node, value2);
      if (result.prototype?.node && result.children.length !== 0 && !result.prototype.childrenOverridden)
        throw Error(`Can't move '${node.id}' under '${result.path}' because it's ${Bft(result)}!`);
      let result2 = fT(result, [node]);
      if (result2)
        throw Error(
          `Can't move '${node.id}' there, because it would create a cycle in the reference graph: ${pT(result2)}!`,
        );
      let value3 = node.parent && qbt(node, result);
      if (value3)
        throw Error(
          `Can't move '${node.id}' under '${result.path}' because the move removes '${value3.slot.path}' from '${value3.instance.path}'!`,
        );
      if ((arg1.changeParent(node, result, index), node.destroyed))
        throw Error(`Can't move '${node.id}' under '${result.path}' because the move removes it!`);
    }
  }
  buildNodes(
    arg1,
    arg2,
    {
      splices,
      dataIndex,
      dataParents,
      mapVariable,
      mapTheme,
      baseURI,
      reportValidationError,
      reportInvalidProperty,
      reportInvalidRef,
      reportInvalidOverridePath,
    },
  ) {
    let handleAction = (arg12, arg22) =>
        this.manager.variableManager.getVariable(mapVariable(arg12), arg22),
      options = {
        resolveVariable: handleAction,
        baseURI,
        mapTheme: mapTheme ?? J6,
      },
      options2 = {
        resolveVariable: handleAction,
        baseURI,
        mapTheme: J6,
      },
      value = new Map(),
      handleAction2 = (arg12) => (
        value.has(arg12) || value.set(arg12, this.manager.scenegraph.getNodeByPath(arg12)),
        value.get(arg12)
      ),
      handleAction3 = (arg12, arg22, arg3, value5 = false, arg5) => {
        let value6 = arg3 ? arg22.descendants?.[arg3] : arg22;
        if (arg3 && value6 && Jb(value6)) return (handleAction7(value6.id), arg2.get(value6.id));
        let result = jft(arg12, value6, arg3 === void 0);
        if (value6 && `children` in value6 && !result.isContainer) {
          reportValidationError?.(
            `Invalid properties:\n - /children '${result.type}' nodes can't have children`,
          );
          let { children, ...rest } = value6;
          value6 = rest;
        }
        let result2 = R2(arg12),
          value7 = value5 || (result !== arg12 && arg3 !== void 0 && !result2),
          value8 = value6 && Yb(value6),
          value9 = arg3 ? Hft(arg3) : arg22.id,
          result3 = SceneGraph.createNode(value9, result.type, Mft(result, arg12));
        arg2.set(arg3 ? `${arg22.id}/${arg3}` : arg22.id, result3);
        this.manager.scenegraph.components.attachToPrototype(
          result3,
          arg1.rollback,
          arg12,
          void 0,
          !!value8,
        );
        let value10 = result === arg12 || result2 ? arg12 : result;
        if (
          (this.manager.scenegraph.components.setResolvedPrototype(result3, null, value10),
          arg3 || this.setReusableFromData(arg1.rollback, result3, arg22.reusable),
          result3 instanceof oT)
        )
          ((result3.ownData = Fft(arg22, arg3, value6)), Tft(arg1, result3, Ift(value6), options2));
        else if (value6 != null) {
          if (typeof value6 != `object` || Array.isArray(value6))
            throw Error(`Invalid overrides for node "${arg12.id}": expected object`);
          let { ref, type, descendants, variant, ...rest } = value6;
          z9(result3.schemaType, rest, true, reportValidationError);
          let result4 = hft(result3.schemaType, rest);
          Tft(
            arg1,
            result3,
            result4.length === 0
              ? value6
              : Object.fromEntries(
                  Object.entries(value6).filter(([value11]) => !result4.includes(value11)),
                ),
            options2,
            reportInvalidProperty,
          );
        }
        if (value8)
          for (let value11 of value8) {
            handleAction7(value11.id);
            let result4 = arg2.get(value11.id);
            result4
              ? result3.addChild(result4)
              : fileManagerLogger.error(`Node of '${value9}' has missing child with id ${value11.id}!`);
          }
        else {
          let value11 = value10 === result && result !== arg12 ? U2(arg12, result) : arg5;
          for (let value12 of result3.canHaveChildren ? value10.children : []) {
            let value13 = value11?.get(value12),
              value14 =
                (value13 &&
                  handleAction3(
                    value13,
                    arg22,
                    Nft(arg3, result3, value13, !handleAction4(arg22, value13)),
                  )) ??
                handleAction3(value12, arg22, Nft(arg3, result3, value12, value7), value7, value11);
            result3.addChild(value14);
            value14.isUnique &&
              this.manager.scenegraph.components.setOverriddenNode(
                value14,
                null,
                value13 ?? value12,
                value12,
              );
          }
        }
        return result3;
      },
      handleAction4 = (arg12, arg22) => {
        let uniqueAncestor = arg22.parent?.uniqueAncestor;
        for (
          let value5 = arg2.get(arg12.ref) ?? handleAction2(arg12.ref);
          value5;
          value5 = value5.prototype?.node
        )
          if (uniqueAncestor?.isDescendandOf(value5)) return true;
        return false;
      },
      value2 = new Set(),
      value3 = new Kb(),
      handleAction5 = (arg12) =>
        arg12.parent
          ? j2(arg12)
          : Aft(arg12, dataIndex, dataParents, (arg13) => {
              if (!value2.has(arg13)) return (handleAction7(arg13), arg2.get(arg13));
            }),
      value4 = new Map();
    for (let { parent, removed, nodes } of splices)
      for (let value5 of nodes)
        value4.set(value5.id, {
          parent,
          removed,
        });
    let handleAction6 = (arg12) => {
        for (let value5 = arg12; value5; value5 = dataParents.get(value5)) {
          let result = value4.get(value5);
          if (result) return result;
        }
      },
      handleAction7 = (arg12, value5 = new Set()) => {
        if (value2.has(arg12))
          throw Error(`There's a cycle in the reference graph with node '${arg12}'!`);
        if (!arg2.has(arg12)) {
          value2.add(arg12);
          try {
            let result = dataIndex.get(arg12);
            if (!result || result.type === `connection`) return;
            if (result.type !== `ref`) {
              let result7 = ub(result, options),
                result8 = SceneGraph.createNode(result.id, result7.type, result7.properties);
              if (
                (this.setReusableFromData(
                  arg1.rollback,
                  result8,
                  `reusable` in result && result.type !== `variants` ? result.reusable : void 0,
                ),
                arg2.set(result.id, result8),
                result.type === `frame` && Array.isArray(result.slot)
                  ? result8.setSlot(arg1.rollback, result.slot)
                  : result.type === `variants` &&
                    this.manager.scenegraph.components.setVariants(
                      result8,
                      arg1.rollback,
                      yIe(result.reusable),
                    ),
                (result.type === `page` ||
                  result.type === `frame` ||
                  result.type === `variants` ||
                  result.type === `group`) &&
                  result.children)
              )
                for (let value9 of result.children) {
                  handleAction7(value9.id);
                  let result9 = arg2.get(value9.id);
                  result9
                    ? result8.addChild(result9)
                    : fileManagerLogger.error(
                        `Node of '${arg12}' has missing child with id ${value9.id}!`,
                      );
                }
              return;
            }
            let value6 = result,
              result2 = Vft(value6.ref);
            if (dataIndex.get(result2)?.type === `page`) {
              reportInvalidRef?.(value6.ref);
              arg2.set(value6.id, this.createBrokenRef(value6));
              return;
            }
            let result3 = new Set(value5).add(value6.id);
            for (let result7 = dataParents.get(result2); result7; result7 = dataParents.get(result7))
              if (result3.has(result7))
                throw Error(
                  `There's a cycle in the reference graph: '${result2}' would be inside its own instance '${result7}'!`,
                );
            handleAction7(result2, result3);
            let result4 = kft(value6, arg2.get(value6.ref) ?? handleAction2(value6.ref), handleAction5),
              value7 = result4 && !result4.isPage && Oft(result4, value6);
            if (!result4 || !value7) {
              reportInvalidRef?.(value6.ref);
              arg2.set(value6.id, this.createBrokenRef(value6));
              return;
            }
            Lft(value6, result4, (arg13) => reportInvalidOverridePath?.(value6.ref, value7, arg13));
            let result5 = handleAction3(result4, value6),
              result6 = handleAction6(value6.id),
              value8 = result6?.parent ?? null;
            this.manager.scenegraph.components.copy.pullBack(
              result5,
              (arg13) =>
                Ybt(arg13, value8) || !!result6?.removed.some((arg14) => arg13.isDescendandOf(arg14)),
              arg1.rollback,
              A2(value8),
            );
            this.manager.scenegraph.components.refreshPrototypeChainProperties(result5, value3);
            this.manager.scenegraph.components.markPrototypeChainsRefreshed(result5);
          } finally {
            value2.delete(arg12);
          }
        }
      };
    for (let { nodes } of splices) for (let value5 of nodes) handleAction7(value5.id);
  }
  replaceNode(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    if (arg2.isPage)
      throw Error(
        `'${arg2.id}' is a page. Pages can't be replaced, rename it with Update or remove it with Delete.`,
      );
    let scenegraph = this.manager.scenegraph,
      value = new Map(),
      handleAction = (arg12) => {
        for (let value2 of arg12.instances) {
          let uniqueAncestor = value2.uniqueAncestor;
          uniqueAncestor &&
            uniqueAncestor.prototype &&
            !uniqueAncestor.isDescendandOf(arg2) &&
            value.set(
              uniqueAncestor.path,
              PKe(uniqueAncestor, {
                id: uniqueAncestor.id,
                type: `ref`,
                ref: zKe(uniqueAncestor, void 0),
                reusable: lWe(uniqueAncestor),
              }),
            );
          handleAction(value2);
        }
      },
      handleAction2 = (arg12) => {
        arg12 instanceof oT && arg12.isUnique && handleAction(arg12);
        arg12.children.forEach(handleAction2);
      };
    handleAction2(arg2);
    let parent = arg2.parent,
      result = parent.childIndex(arg2),
      result2 = this.spliceNodes(
        arg1,
        [
          {
            parent,
            index: result,
            removed: [arg2],
            nodes: [arg3],
          },
        ],
        {
          mapVariable: (arg12) => arg12,
          baseURI: this.manager.documentManager.document.uri,
          reportValidationError: arg7,
          reportInvalidProperty: arg4,
          reportInvalidRef: arg5,
          reportInvalidOverridePath: arg6,
        },
        (arg12, [value2]) =>
          `Can't replace '${value2.path}', because it would create a cycle in the reference graph: ${arg12}!`,
      ).get(arg3.id);
    for (let [value2, value3] of value) {
      let nodeByPath = scenegraph.getNodeByPath(value2);
      nodeByPath && this.replaceNode(arg1, nodeByPath, value3, void 0, void 0, () => {});
    }
    return result2.destroyed ? parent.children[result] : result2;
  }
  deleteCreatedTrees(arg1, arg2) {
    for (let value of arg2)
      value.parent != null && !value.parent.destroyed && arg1.deleteNode(value, false);
  }
  insertIntoSceneGraph(arg1, arg2) {
    for (let value of arg2)
      if (value.parent) value.destroyed && !value.parent.destroyed && arg1.addNode(value, value.parent);
      else {
        let handleAction = (arg12) => {
          O2(arg12)
            ? (this.manager.scenegraph.components.rebase.setReusable(arg12, arg1.rollback, false, value),
              arg12.children.forEach(handleAction))
            : (arg12.children.forEach(handleAction),
              this.manager.scenegraph.components.rebase.setReusable(arg12, arg1.rollback, false, value));
        };
        handleAction(value);
      }
  }
  updateNodeProperties(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let handleAction = (arg12, arg22) => {
        if (arg22.type)
          return this.replaceNode(arg1, arg12, mft(arg22, arg4, arg5), arg5, arg6, arg7, arg4);
        {
          let { descendants, children, variant, ...rest } = arg22;
          if ((variant !== void 0 && (arg12 = this.updateVariant(arg1, arg12, variant)), descendants)) {
            if (typeof descendants != `object` || Array.isArray(descendants))
              throw Error(`Descendants must be an object!`);
            let path = arg12.path;
            for (let [value, value2] of Object.entries(descendants).sort(
              ([value3], [value4]) => value3.split(`/`).length - value4.split(`/`).length,
            )) {
              if (typeof value2 != `object` || !value2 || Array.isArray(value2))
                throw Error(`Invalid override data for path '${value}'!`);
              let nodeByPath = arg12.getNodeByPath(value);
              if (!nodeByPath) {
                let value3 = arg7?.(arg12.path, arg12, value);
                nodeByPath = value3 === void 0 ? void 0 : arg12.getNodeByPath(value3);
              }
              if (!nodeByPath) throw Error(`Node not found for override path: ${value}`);
              handleAction(nodeByPath, value2);
              arg12.destroyed && (arg12 = this.manager.scenegraph.getNodeByPath(path));
            }
          }
          let result2 = z9(arg12.schemaType, rest, true, arg4, arg5);
          if (
            (Tft(
              arg1,
              arg12,
              result2,
              {
                resolveVariable: (arg13, arg23) =>
                  this.manager.variableManager.getVariable(arg13, arg23),
                baseURI: this.manager.documentManager.document.uri,
                mapTheme: J6,
              },
              arg5,
            ),
            O2(arg12))
          ) {
            let { reusable } = result2;
            reusable !== void 0 && X2(arg1, arg12, yIe(reusable));
          } else if (`reusable` in result2 && result2.reusable !== void 0) {
            if (result2.reusable && !arg12.isUnique)
              throw Error(
                `'${arg12.path}' cannot be made reusable because it's a descendant a component instance!`,
              );
            arg1.rescoped.push(arg12);
            arg1.changeVariants([arg12.parent], () =>
              this.setReusableFromData(arg1.rollback, arg12, result2.reusable),
            );
            let result3 = j2(arg12),
              value = arg12.destroyed ? void 0 : result3 && fT(result3, [arg12]);
            if (value)
              throw Error(
                `Can't make '${arg12.id}' a variant, because it would create a cycle in the reference graph: ${pT(value)}!`,
              );
            Dft(arg12);
          }
          if (arg12.type === `frame`) {
            let value = result2;
            value.slot !== void 0 &&
              arg12.setSlot(arg1.rollback, Array.isArray(value.slot) ? value.slot : void 0);
          }
          if (children) {
            if (!Array.isArray(children))
              throw Error(`Node update "children" property must be an array!`);
            arg1.clearChildren(arg12);
            this.insertNodes(arg1, arg12, void 0, children, arg4, arg5, arg6, arg7);
          }
          return arg12;
        }
      },
      result = handleAction(arg2, arg3);
    this.manager.requestFrame();
    return result;
  }
  copyPage(arg1, arg2, arg3, arg4, arg5) {
    let result = this.manager.scenegraph.createAndInsertNode(
      arg1,
      void 0,
      `page`,
      lb(`page`, {
        name: arg3 ?? fdt(arg2.name),
      }),
      arg4,
      arg5,
    );
    for (let value of arg2.children)
      arg1.addNode(this.manager.scenegraph.components.copyNode(value, result), result);
    result.savedCamera = this.manager.cameraOf(arg2);
    return result;
  }
  copyNode(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    if ((Uft(arg3), arg2.isPage)) {
      for (let value in arg5)
        if (value !== `name`) throw Error(`A copy of a page takes only a name, not '${value}'.`);
      let result = z9(`page`, arg5, true, arg6);
      return this.copyPage(arg1, arg2, result.name, arg3, arg4);
    }
    let { descendants, variant, ...rest } = arg5;
    if (variant !== void 0) {
      let value = O2(arg2) ? arg2 : (P2(arg2) ?? j2(arg2));
      if (!value?.variants)
        throw Error(
          `'${arg2.path}' is not an instance of a variants node, so it has no variant to set!`,
        );
      U9(value, H9(variant));
    }
    let options = {
      ...z9(arg2.schemaType, rest, true, arg6, arg7),
      ...(descendants !== void 0 && {
        descendants,
      }),
      ...(variant !== void 0 && {
        variant,
      }),
      id: SceneGraph.createUniqueID(),
      type: `ref`,
      ref: arg2.parent ? arg2.path : arg2.id,
    };
    return this.insertNodesIntoParents(
      arg1,
      new Map([
        [
          arg3,
          {
            index: arg4,
            nodes: [options],
          },
        ],
      ]),
      (arg12) => arg12,
      (arg12) => arg12,
      this.manager.documentManager.document.uri,
      arg6,
      arg7,
      arg8,
      arg9,
    )[0];
  }
  updateVariant(arg1, arg2, arg3) {
    let result = P2(arg2);
    if (!result?.variants)
      throw Error(`'${arg2.path}' is not an instance of a variants node, so it has no variant to set!`);
    return this.setInstanceVariant(arg1, arg2, U9(result, H9(arg3)));
  }
  setInstanceVariant(arg1, arg2, arg3) {
    let result = P2(arg2);
    if (!result?.variants) throw Error(`'${arg2.id}' is not an instance of a variants node!`);
    let result2 = K2(result.variants, arg3),
      handleAction = (arg12) => JSON.stringify([...q2(result.variants, arg12)]),
      variant = arg2.prototype.node.properties.variant;
    arg2.isUnique
      ? result2.size === 0
        ? this.manager.scenegraph.components.unsafeRemoveOverride(
            arg2,
            `variant`,
            variant,
            arg1.rollback,
          )
        : this.manager.scenegraph.components.unsafeApplyChanges(
            arg2,
            {
              variant: result2,
            },
            arg1.rollback,
          )
      : handleAction(arg3) === handleAction(variant)
        ? this.manager.scenegraph.components.unsafeRemoveOverride(
            arg2,
            `variant`,
            variant,
            arg1.rollback,
          )
        : this.manager.scenegraph.components.unsafeApplyChanges(
            arg2,
            {
              variant: result2.size === 0 ? q2(result.variants, arg3) : result2,
            },
            arg1.rollback,
          );
    return this.manager.scenegraph.components.variantSwitch.reconcileInstance(arg2, arg1.rollback);
  }
  dropInapplicableOverrides(arg1, arg2) {
    let value = arg1.prototype;
    if (!value?.overriddenProperties?.size) return;
    let value2 = new Map(),
      { descendants, variant, ...rest } = PKe(arg1, {}, void 0, value2);
    for (let value3 of hft(arg1.schemaType, rest)) {
      let result = value2.get(value3);
      result &&
        this.manager.scenegraph.components.unsafeRemoveOverride(
          arg1,
          result,
          value.node.properties[result],
          arg2,
        );
    }
  }
  setReusableFromData(arg1, arg2, arg3) {
    this.manager.scenegraph.components.rebase.setReusable(arg2, arg1, arg3 !== void 0 && arg3 !== false);
    arg2.setVariantClause(arg1, typeof arg3 == `object` ? Y2(arg3) : void 0);
  }
  createBrokenRef(arg1) {
    let result = SceneGraph.createNode(
      arg1.id,
      `broken_ref`,
      lb(`broken_ref`, {
        x: arg1.x ?? 0,
        y: arg1.y ?? 0,
      }),
    );
    result.ownData = arg1;
    this.setReusableFromData(null, result, arg1.reusable);
    return result;
  }
};
function Cft(arg1, value = false) {
  let result = Fi.from(arg1);
  if (result == null || (!value && result.scheme !== `file:`) || !result.path.endsWith(`/`))
    throw Error(`Invalid folder "${arg1}"`);
  return result;
}

function wft(arg1) {
  let value;
  if (arg1.scheme === `file:` && arg1.authority === `//`)
    try {
      value = arg1.decodedPath;
    } catch (error) {
      if (!(error instanceof URIError)) throw error;
    }
  return value;
}

function Tft(arg1, arg2, arg3, arg4, arg5) {
  let value = arg3.descendants && new Map(Object.entries(arg3.descendants)),
    handleAction = (arg12, arg22) => {
      let value2;
      arg22 === void 0 ? (value2 = arg3) : ((value2 = value?.get(arg22)), value2 && value.delete(arg22));
      let value3;
      for (let value4 in value2) {
        switch (value4) {
          case `ref`:
          case `descendants`:
          case `children`:
            continue;
          case `variant`: {
            let result2 = P2(arg12);
            if (!result2) {
              arg5?.(value4);
              continue;
            }
            let result3 = K2(result2.variants ?? new Map(), Y2(H9(value2[value4])));
            value3 ??= {};
            value3.variant = result3.size === 0 ? void 0 : result3;
            continue;
          }
        }
        let result = OWe(arg12.type, value4);
        result == null
          ? (arg5?.(value4), fileManagerLogger.warn(`Unknown override property: ${value4}`))
          : result.overridable && ((value3 ??= {}), MWe(arg12, result, value2[value4], value3, arg4));
      }
      value3 && arg1.update(arg12, value3);
      for (let value4 of arg12.children)
        handleAction(
          value4,
          arg22 && !value4.isUnique
            ? arg12.isInstanceBoundary
              ? `${arg22}/${value4.id}`
              : RKe(arg22, value4.id)
            : value4.id,
        );
    };
  handleAction(arg2);
  return (value?.size ?? 0) === 0 ? void 0 : Object.fromEntries(value.entries());
}

function V9(arg1, value = new Map(), arg3) {
  if (arg1.id.indexOf(`/`) !== -1) throw Error(`Invalid node id containing slash '${arg1.id}'!`);
  if (value.has(arg1.id)) throw Error(`Duplicate node id '${arg1.id}'!`);
  if (
    (value.set(arg1.id, arg1),
    (arg1.type === `frame` ||
      arg1.type === `variants` ||
      arg1.type === `group` ||
      arg1.type === `page`) &&
      arg1.children)
  )
    for (let value2 of arg1.children) (arg3?.set(value2.id, arg1.id), V9(value2, value, arg3));
  else if (arg1.type === `ref`) {
    let result = Yb(arg1);
    if (result) for (let value2 of result) (arg3?.set(value2.id, arg1.id), V9(value2, value, arg3));
    else if (arg1.descendants)
      for (let [value2, value3] of Object.entries(arg1.descendants))
        if (Jb(value3)) (arg3?.set(value3.id, arg1.id), V9(value3, value, arg3));
        else {
          let result2 = Yb(value3);
          if (result2)
            for (let value4 of result2) (arg3?.set(value4.id, arg1.id), V9(value4, value, arg3));
        }
  }
  return value;
}

function H9(arg1) {
  if (
    typeof arg1 == `object` &&
    arg1 &&
    !Array.isArray(arg1) &&
    Object.values(arg1).every((item) => typeof item == `string`)
  )
    return arg1;
  throw Error(`"variant" must map axis names to values!`);
}

function U9(arg1, arg2) {
  let value = arg1.variants ?? new Map();
  for (let [value2, value3] of Object.entries(arg2)) {
    let result = value.get(value2);
    if (!result)
      throw Error(`'${arg1.id}' has no variant axis '${value2}'. Axes: ${[...value.keys()].join(`, `)}`);
    if (!result.includes(value3))
      throw Error(
        `Variant axis '${value2}' of '${arg1.id}' has no value '${value3}'. Values: ${result.join(`, `)}`,
      );
  }
  return new Map(Object.entries(arg2));
}

function Eft(arg1) {
  Dft(arg1);
  for (let value of arg1.children) Eft(value);
}

function Dft(arg1) {
  let variantClause = arg1.variantClause;
  if (variantClause) {
    let result = j2(arg1);
    if (!result)
      throw Error(`'${arg1.path}' is not in a variants node, so its "reusable" must be true or false!`);
    U9(result, Object.fromEntries(variantClause));
  }
}

function Oft(arg1, arg2) {
  return O2(arg1) ? J2(arg1, K2(arg1.variants ?? new Map(), Y2(arg2.variant))) : arg1;
}

function kft(arg1, arg2, arg3) {
  let value = arg2 && !O2(arg2) ? arg3(arg2) : void 0;
  if (!arg2 || !value) return arg2;
  arg1.ref = value.parent ? value.path : value.id;
  let variantClause = arg2.variantClause;
  arg1.variant = variantClause && Pft(K2(value.variants, variantClause));
  arg1.variant || delete arg1.variant;
  return value;
}

function Aft(arg1, arg2, arg3, arg4) {
  if (arg1.reusable)
    for (let result = arg3.get(arg1.id); result; result = arg3.get(result)) {
      let result2 = arg2.get(result);
      if (result2?.type === `variants`) {
        let ownNames = arg4(result);
        return ownNames && O2(ownNames) ? ownNames : void 0;
      }
      if (!result2 || result2.type === `ref` || (`reusable` in result2 && result2.reusable)) return;
    }
}

function jft(arg1, arg2, arg3) {
  let value = arg3 && O2(arg1) ? arg1 : P2(arg1),
    variant = arg2?.variant;
  if (!value || (value !== arg1 && variant === void 0)) return arg1;
  let result = J2(value, K2(value.variants ?? new Map(), variant === void 0 ? void 0 : Y2(H9(variant))));
  return result && (value === arg1 || result !== F2(arg1)) ? result : arg1;
}

function Mft(arg1, arg2) {
  if (arg1 === arg2) return arg2.properties;
  let options = {};
  for (let value of CT) options[value] = arg1.properties[value];
  options.variant = arg2.properties.variant;
  return options;
}

function Nft(arg1, arg2, arg3, arg4) {
  return arg1 && (arg4 || !arg3.isUnique)
    ? arg2.isInstanceBoundary
      ? `${arg1}/${arg3.id}`
      : RKe(arg1, arg3.id)
    : arg3.id;
}

function Pft(arg1) {
  return arg1.size === 0 ? void 0 : Object.fromEntries(arg1);
}

function Fft(arg1, arg2, arg3) {
  let { id: id2, type, x, y, ref, reusable, descendants, ...rest } = arg3 ?? {},
    value = arg2 ? `${arg2}/` : ``,
    result = Object.fromEntries(
      Object.entries(arg1.descendants ?? {})
        .filter(([value2]) => value2.startsWith(value))
        .map(([value2, value3]) => [value2.slice(value.length), value3]),
    ),
    options = {
      ...rest,
      ...(Object.keys(result).length !== 0 && {
        descendants: result,
      }),
    };
  return Object.keys(options).length === 0 ? void 0 : options;
}

function Ift(arg1) {
  let { x, y } = arg1 ?? {};
  return {
    ...(x !== void 0 && {
      x,
    }),
    ...(y !== void 0 && {
      y,
    }),
  };
}

function Lft(arg1, arg2, arg3) {
  if (!arg1.descendants) return;
  let options = {},
    handleAction = (arg12, arg22, arg32, arg4) => ({
      node: R2(arg12) ? arg12 : jft(arg12, arg22, arg32),
      container: (arg32 && O2(arg12) ? arg12 : P2(arg12)) ?? arg4,
    }),
    value = new Map(),
    handleAction2 = (arg12, arg22, arg32, arg4) => {
      let value2 = handleAction(arg12, arg22, arg32, arg4);
      if (value2.node !== arg12 && !R2(arg12))
        for (let [value3, value4] of U2(arg12, value2.node)) value.set(value3, value4);
      return value2;
    },
    result = handleAction2(arg2, arg1, true, void 0),
    handleAction3 = (arg12) => value.get(arg12) ?? arg12,
    handleAction4 = (arg12) => {
      let { node, container } = result,
        value2,
        text = ``,
        text2 = ``,
        result2 = arg12.split(`/`);
      for (let [value3, value4] of result2.entries()) {
        if (node.type === `broken_ref`) {
          let result4 = result2.slice(value3).join(`/`);
          return value2 ? `${value2}/${result4}` : result4;
        }
        let result3 = zft(node, value4, handleAction3),
          node2 = result3?.node,
          path = result3?.path;
        if ((!node2 || node2 === node) && container) {
          let result4 = eIe(node),
            nodeByPath = container.getNodeByPath(value4),
            value6 =
              result4 && nodeByPath?.isDescendandOf(result4) ? void 0 : nodeByPath?.properties.name,
            value7 = container,
            handleAction5 = (arg13) => arg13.filter((item) => W2(item, value7) === value6),
            result5 = M2(value7).find((item) => nodeByPath?.isDescendandOf(item)),
            value8 =
              value6 !== void 0 && result5 && handleAction5(V2(result5)).length === 1
                ? handleAction5(V2(node, handleAction3))
                : [];
          node2 = value8.length === 1 ? value8[0] : void 0;
          path = node2?.getInstancePath(node);
        }
        if (!node2 || node2 === node || path === void 0) return;
        let value5 = node2.isUnique ? text : text2;
        value2 = Rft(value5, path);
        ({ node, container } = handleAction2(handleAction3(node2), options[value2], false, container));
        node === handleAction3(node2)
          ? (text2 = node2.isInstanceBoundary
              ? value2
              : Rft(value5, path.substring(0, path.lastIndexOf(`/`))))
          : (text = text2 = value2);
      }
      return value2;
    };
  for (let [value2, value3] of Object.entries(arg1.descendants).sort(
    ([value4], [value5]) => value4.split(`/`).length - value5.split(`/`).length,
  )) {
    let value4 = handleAction4(value2) ?? arg3?.(value2);
    value4 && (options[value4] = value3);
  }
  arg1.descendants = options;
}

function Rft(arg1, arg2) {
  return arg1 && arg2 ? `${arg1}/${arg2}` : arg1 || arg2;
}

function zft(arg1, arg2, arg3) {
  let resolvedPrototype = arg1.resolvedPrototype,
    handleAction = (arg12, arg22, arg32, arg4) => {
      if ((arg12.isUnique && (arg22 = ``), arg22 + arg12.id === arg2))
        return {
          node: arg12,
          path: arg2,
        };
      if (
        !arg32 &&
        !arg4 &&
        !arg12.isUnique &&
        arg12.id === arg2 &&
        arg12.prototype &&
        resolvedPrototype &&
        Z2(arg12.prototype.node, resolvedPrototype) === arg2
      )
        return {
          node: arg12,
          path: arg22 + arg12.id,
        };
      !arg32 && arg12.isInstanceBoundary && (arg22 += `${arg12.id}/`);
      let value =
        arg4 ||
        (!arg32 &&
          (arg12.isUnique ||
            (arg12.prototype !== void 0 && arg12.resolvedPrototype !== arg12.prototype.node)));
      for (let value2 of arg12.children) {
        let value3 = handleAction(arg3(value2), arg22, false, value);
        if (value3) return value3;
      }
    };
  return handleAction(arg1, ``, true, false);
}

function Bft(arg1) {
  let uniqueAncestor = arg1.uniqueAncestor;
  return `${uniqueAncestor === arg1 ? `` : `a descendant of '${uniqueAncestor?.path}', which is `}an instance of '${uniqueAncestor?.prototype?.node?.path}'`;
}

function Vft(arg1) {
  let result = arg1.indexOf(`/`);
  return result === -1 ? arg1 : arg1.substring(0, result);
}

function Hft(arg1) {
  let result = arg1.lastIndexOf(`/`);
  return result === -1 ? arg1 : arg1.substring(result + 1);
}

function Uft(arg1) {
  if (arg1.type !== `root` && !arg1.isContainer)
    throw Error(`'${arg1.path}' is a ${arg1.type} and can't have children.`);
}

function Wft(arg1) {
  let value = false,
    items = [],
    items2 = [];
  for (let value2 of arg1.children)
    value2.type === `page` ? items.push(value2) : (items2.push(value2), (value = true));
  if (
    (items.length === 0 &&
      items.push({
        type: `page`,
        id: items2.length === 0 ? `page` : SceneGraph.createUniqueID(),
      }),
    items2.length !== 0)
  ) {
    items[0].children ??= [];
    for (let value2 of items2) items[0].children.push(value2);
  }
  for (let value2 of items) value2.children != null && Gft(value2.children, items) && (value = true);
  for (let number = 0; number < items.length; number++) {
    let value2 = items[number];
    (value2.name == null || value2.name.trim() === ``) && (value2.name = I9(number + 1));
  }
  arg1.children = items;
  return value;
}

function Gft(arg1, arg2) {
  let value = false;
  for (let value2 = arg1.length - 1; value2 >= 0; value2--) {
    let value3 = arg1[value2];
    value3.type === `page`
      ? (arg1.splice(value2, 1), arg2.push(value3), (value = true))
      : `children` in value3 &&
        Array.isArray(value3.children) &&
        Gft(value3.children, arg2) &&
        (value = true);
  }
  return value;
}

function Kft(arg1) {
  let handleAction = (arg12) => {
    if (`children` in arg12) {
      let children = arg12.children;
      children.length !== 0 && children[0].type === `ref` && children[0].id === children[0].ref
        ? delete arg12.children
        : children.forEach(handleAction);
    }
    arg12.type === `ref` && arg12.descendants && Object.values(arg12.descendants).forEach(handleAction);
  };
  for (let value3 of arg1.children) value3.children?.forEach(handleAction);
  let value = false,
    value2 = new Set();
  for (let value3 of arg1.children)
    for (let value4 of value3.children ?? [])
      qb(value4, (arg12) => {
        value2.has(arg12.id) && ((arg12.id = SceneGraph.createUniqueID()), (value = true));
        value2.add(arg12.id);
      });
  for (let value3 of arg1.children)
    (value2.has(value3.id) && ((value3.id = SceneGraph.createUniqueID()), (value = true)),
      value2.add(value3.id));
  return value;
}

function qft(
  arg1,
  arg2,
  arg3,
  arg4,
  value = (arg12) => arg12,
  value2 = ([value6, value7]) => [ST(value6, arg4), value7],
  arg7,
  arg8,
  arg9,
) {
  let value3 = new Map(Object.entries(arg2)),
    value4 = new Set(),
    value5 = new Set(),
    handleAction = (arg12, arg22, arg32) => {
      switch (arg22) {
        case `boolean`:
          switch (typeof arg32) {
            case `boolean`:
              return arg32;
            case `string`:
              return arg32.startsWith(`$`)
                ? handleAction2(arg32.substring(1), arg22)
                : arg32 !== `false`;
            default:
              arg7?.(arg12, arg32);
              return;
          }
        case `number`:
          switch (typeof arg32) {
            case `number`:
              return arg32;
            case `string`:
              return arg32.startsWith(`$`)
                ? handleAction2(arg32.substring(1), arg22)
                : parseFloat(arg32);
            default:
              arg7?.(arg12, arg32);
              return;
          }
        case `color`:
          if (typeof arg32 == `string`)
            return arg32.startsWith(`$`) ? handleAction2(arg32.substring(1), arg22) : arg32;
          arg7?.(arg12, arg32);
          return;
        case `string`:
          if (typeof arg32 == `string`)
            return arg32.startsWith(`\\$`)
              ? arg32.substring(1)
              : arg32.startsWith(`$`)
                ? handleAction2(arg32.substring(1), arg22)
                : arg32;
          arg7?.(arg12, arg32);
          return;
      }
    },
    handleAction2 = (arg12, arg22) => {
      let result = value3.get(arg12);
      if (result && result.type !== arg22) {
        arg9?.(arg12);
        return;
      }
      let variable = arg3.getVariable(ST(value(arg12), arg4), arg22);
      if (!result || value4.has(arg12)) return (variable || arg9?.(arg12), variable);
      if (value5.has(arg12)) {
        arg8?.(arg12);
        return;
      }
      value5.add(arg12);
      let { value: value6 } = result;
      variable ??= arg3.unsafeAddVariable(value(arg12), arg4, arg22, arg1);
      let result2 = (
        Array.isArray(value6)
          ? value6
          : [
              {
                value: value6,
                theme: void 0,
              },
            ]
      ).map(({ value: value7, theme }) => ({
        value: handleAction(arg12, arg22, value7) ?? variable.defaultValue,
        theme:
          theme === void 0
            ? void 0
            : new Map(
                Object.entries(theme)
                  .map(value2)
                  .filter((item) => item !== void 0),
              ),
      }));
      variable.unsafeSetValues(variable.values.concat(result2), arg1);
      value5.delete(arg12);
      value4.add(arg12);
      return variable;
    };
  for (let [value6, { type: value7 }] of value3.entries()) handleAction2(value6, value7);
}

function Jft(arg1, arg2) {
  switch (arg1) {
    case `propertyAlias`:
      if (arg2 === `color` || arg2 === `textColor` || arg2 === `fillColor` || arg2 === `backgroundColor`)
        return `fill`;
      if (arg2 === `borderRadius`) return `cornerRadius`;
      if (arg2 === `strokeColor`) return `stroke`;
      break;
    case `iconAlias`:
      if (arg2 === `color` || arg2 === `textColor` || arg2 === `fillColor` || arg2 === `backgroundColor`)
        return `fill`;
      if (arg2 === `fontFamily` || arg2 === `font`) return `library`;
      break;
    case `padding`:
      if (Array.isArray(arg2)) {
        if (arg2.length === 1) return arg2[0];
        if (arg2.length === 3) return [arg2[0], arg2[1], arg2[2], arg2[1]];
      }
      if (typeof arg2 == `object` && arg2) {
        let value = arg2;
        if (`top` in value || `right` in value || `bottom` in value || `left` in value)
          return [
            typeof value.top == `number` ? value.top : 0,
            typeof value.right == `number` ? value.right : 0,
            typeof value.bottom == `number` ? value.bottom : 0,
            typeof value.left == `number` ? value.left : 0,
          ];
      }
      break;
    case `color`:
      if (typeof arg2 == `string`) {
        if (arg2 === `transparent` || arg2 === `none`) return `#00000000`;
        let result = IHe(arg2);
        if (result) return t6(result);
      }
      break;
    case `justifyContent`:
      if (typeof arg2 == `string`)
        switch (arg2.toLowerCase()) {
          case `flex-start`:
          case `flex_start`:
          case `flex start`:
          case `flexstart`:
            return `start`;
          case `flex-end`:
          case `flex_end`:
          case `flex end`:
          case `flexend`:
            return `end`;
          case `space-between`:
          case `space between`:
          case `spacebetween`:
          case `between`:
            return `space_between`;
          case `space-around`:
          case `space around`:
          case `spacearound`:
          case `around`:
            return `space_around`;
        }
      break;
    case `alignItems`:
      if (typeof arg2 == `string`)
        switch (arg2.toLowerCase()) {
          case `flex-start`:
          case `flex_start`:
          case `flex start`:
          case `flexstart`:
          case `min`:
            return `start`;
          case `flex-end`:
          case `flex_end`:
          case `flex end`:
          case `flexend`:
          case `max`:
            return `end`;
        }
      break;
    case `sizingBehavior`:
      if (typeof arg2 == `string`)
        switch (arg2.toLowerCase()) {
          case `hug_contents`:
          case `hug_content`:
          case `hug`:
          case `fit`:
          case `fill_content`:
            return `fit_content`;
          case `fill`:
            return `fill_container`;
        }
      break;
    case `textAlign`:
      if (typeof arg2 == `string`)
        switch (arg2.toLowerCase()) {
          case `start`:
            return `left`;
          case `end`:
            return `right`;
          case `middle`:
            return `center`;
        }
      break;
    case `textAlignVertical`:
      if (typeof arg2 == `string`)
        switch (arg2.toLowerCase()) {
          case `start`:
            return `top`;
          case `center`:
            return `middle`;
          case `end`:
            return `bottom`;
        }
      break;
    case `textGrowth`:
      if (typeof arg2 == `string`)
        switch (arg2.toLowerCase()) {
          case `auto-grow`:
          case `auto-width`:
          case `auto-width-height`:
          case `fit_content`:
            return `auto`;
        }
      break;
    case `fontWeight`:
      if (typeof arg2 == `number`)
        switch (arg2) {
          case 100:
          case 200:
          case 300:
          case 400:
          case 500:
          case 600:
          case 700:
          case 800:
          case 900:
            return String(arg2);
        }
  }
}

function Yft(arg1) {
  let result = arg1.lastIndexOf(`.`);
  return result < 0 ? `` : arg1.substring(result);
}

var Xft = `data-pen-node-clipboard`;
var Zft = `data-pen-property-clipboard`;
var Qft = (function (arg1) {
  arg1[(arg1.MapToExisting = 0)] = `MapToExisting`;
  arg1[(arg1.ImportAsNew = 1)] = `ImportAsNew`;
  return arg1;
})({});
function $ft(arg1, arg2) {
  let value = new Set(),
    handleAction = (arg12) => {
      value.has(arg12) ||
        arg12.document.isBroken() ||
        (value.add(arg12), arg12.dependencies.forEach(handleAction));
    };
  for (let value4 of arg1) handleAction(value4);
  let value2 = new Set();
  for (let value4 of value)
    for (let value5 of value4.values) for (let value6 of value5.theme?.keys() ?? []) value2.add(value6);
  let value3 = new Map();
  for (let value4 of value2) {
    let result = arg2.variableManager.themes.get(value4);
    result != null && value3.set(value4, result);
  }
  return {
    themes: aWe(value3),
    variables: ab([...value]),
  };
}

function ept(arg1, arg2, arg3, value = {}) {
  let options = {
      includeLocalData: true,
      ...value,
    },
    value2 = new Set(),
    handleAction = (arg12) => {
      for (let value3 of arg12.properties.getUsedVariables()) value2.add(value3);
      arg12.children.forEach(handleAction);
    };
  arg1.forEach(handleAction);
  let uri = arg2.documentManager.document.uri;
  return {
    source: arg3,
    sourceURI: hpt(arg1) ? uri?.toString() : void 0,
    localData: options.includeLocalData ? arg1.map((item) => item.path) : [],
    remoteData: {
      ...$ft(value2, arg2),
      nodes: arg1.map((item) =>
        Xb(item, {
          resolveInstances: true,
        }),
      ),
    },
  };
}

function tpt(arg1, arg2) {
  let result = new TextEncoder().encode(JSON.stringify(arg1)),
    result2 = document.createElement(`span`);
  result2.setAttribute(Xft, Oe(result));
  arg2 != null && (result2.textContent = arg2);
  return result2.outerHTML;
}

function npt(arg1) {
  let result = new DOMParser().parseFromString(arg1, `text/html`).querySelector(`[${Xft}]`);
  if (!(result instanceof HTMLElement)) return null;
  let attribute = result.getAttribute(Xft);
  if (!attribute) return null;
  let result2 = De(attribute);
  return JSON.parse(new TextDecoder().decode(result2));
}

async function rpt(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  if (
    typeof arg1 != `object` ||
    !arg1.remoteData ||
    typeof arg1.remoteData != `object` ||
    !Array.isArray(arg1.remoteData.nodes)
  )
    throw Error(`Invalid clipboard data structure`);
  let items = [],
    value = new Map(),
    value2;
  if (arg1.source === arg5) value2 = arg1.localData;
  else if (arg1.sourceURI) {
    let result = Fi.from(arg1.sourceURI);
    if (!result) throw Error(`Invalid source URI: ${arg1.sourceURI}`);
    let value4,
      documentByURI = arg2.documentManager.getDocumentByURI(result);
    documentByURI == null
      ? result.decodedPath.toLowerCase().endsWith(`.lib.pen`) &&
        (await arg6(result)) &&
        (value4 = await arg2.fileManager.loadFile(arg4, result))
      : documentByURI.id !== void 0 && (value4 = documentByURI);
    value2 = value4 && arg1.localData.map((item) => `${value4.id}:${item}`);
  }
  if (arg3.destroyed) throw Error(`'${arg3.id}' is no longer in the document.`);
  let value3 = value2 != null && value2.length > 0 ? gpt(arg2.scenegraph, value2) : void 0;
  if (value3)
    for (let value4 of value3) {
      let result = arg2.scenegraph.components.copyNode(value4, arg3);
      arg4.addNode(result, arg3);
      items.push(result);
      result.setWorldTransform(arg4, value4.getWorldMatrix());
      value.set(result, value4);
    }
  else {
    let result = ipt(arg1.remoteData.variables, arg2),
      value4;
    if (result.length > 0) {
      let value5 = arg7 ? await arg7(result) : cpt(result, arg2);
      if (value5 == null)
        return {
          nodes: [],
          createdNodeToSourceNode: value,
        };
      value4 = new Map();
      for (let value6 of value5) value4.set(value6.name, value6);
    }
    let { variableMapping, themeMapping } = lpt(
        arg1.remoteData.themes,
        arg1.remoteData.variables,
        arg2,
        arg4,
        value4,
      ),
      document2 = arg2.documentManager.document;
    for (let value5 of arg1.remoteData.nodes) {
      let result2 = arg2.scenegraph.deserializePastedNode(
        (arg12) => variableMapping.get(arg12) ?? arg12,
        ([value6, value7]) => {
          let value8 = themeMapping.get(value6) ?? value6;
          if (arg2.variableManager.themes.has(ST(value8, document2))) return [value8, value7];
        },
        arg4,
        value5,
        arg3,
      );
      result2 && items.push(result2);
    }
  }
  return {
    nodes: items,
    createdNodeToSourceNode: value,
  };
}

function ipt(arg1, arg2) {
  let items = [];
  for (let [value, value2] of Object.entries(arg1 ?? {})) {
    if (opt(value, value2, arg2)) continue;
    let result = arg2.variableManager.variables.get(value);
    if (!result) continue;
    let value3 = Object.values(ab([result]) ?? {})[0];
    value3 != null &&
      items.push({
        name: value,
        existing: value3,
        incoming: value2,
      });
  }
  return items;
}

function apt(arg1, arg2) {
  if (!Array.isArray(arg1) || !Array.isArray(arg2)) return w2(arg1, arg2);
  if (arg1.length !== arg2.length) return false;
  for (let number = 0; number < arg1.length; number++) {
    let value = arg1[number],
      value2 = arg2[number];
    if (
      !w2(value.value, value2.value) ||
      !w2(
        value.theme == null ? void 0 : Object.values(value.theme),
        value2.theme == null ? void 0 : Object.values(value2.theme),
      )
    )
      return false;
  }
  return true;
}

function opt(arg1, arg2, arg3) {
  let document2 = arg3.documentManager.document,
    result = w5(arg1);
  for (let number = 1; ; number++) {
    let value = number === 1 ? result : `${result}-${number}`,
      result2 = arg3.variableManager.variables.get(ST(value, document2));
    if (!result2) return;
    let value2 = Object.values(ab([result2]) ?? {})[0];
    if (value2 != null && value2.type === arg2.type && apt(value2.value, arg2.value)) return value;
  }
}

function spt(arg1, arg2, arg3) {
  let result = w5(arg1);
  for (let [value, value2] of arg3) if (w5(value) === result && w2(value2.values, arg2)) return value;
}

function cpt(arg1, arg2) {
  let value = new Set();
  return arg1.map((item) => {
    let result = C5(
      w5(item.name),
      (arg12) => arg2.variableManager.variables.has(arg12) || value.has(arg12),
    );
    value.add(result);
    return {
      name: item.name,
      action: 1,
      newName: result,
      value: item.incoming,
    };
  });
}

function lpt(arg1, arg2, arg3, arg4, arg5) {
  let options = {},
    value = new Map();
  for (let [value6, value7] of Object.entries(arg2 ?? {})) {
    let result = arg3.variableManager.variables.get(value6);
    if (!result) {
      options[value6] = value7;
      continue;
    }
    let value8 = arg5?.get(value6);
    if (value8) {
      switch (value8.action) {
        case 0:
          value8.targetName !== value6 && value.set(value6, value8.targetName);
          break;
        case 1:
          ((options[value6] = value8.value), value.set(value6, value8.newName));
          break;
        default:
          throw Error(`Unknown variable conflict resolution: ${value8}`);
      }
      continue;
    }
    let result2 = opt(value6, value7, arg3);
    if (result2) result2 !== value6 && value.set(value6, result2);
    else if (result.type !== value7.type) {
      let result3 = C5(w5(value6), (arg12) => arg3.variableManager.variables.has(arg12));
      value.set(value6, result3);
      options[value6] = value7;
    }
  }
  let value2 = new Set();
  for (let value6 of Object.values(options))
    if (Array.isArray(value6.value))
      for (let value7 of value6.value) for (let value8 in value7.theme ?? {}) value2.add(value8);
  let value3 = new Map(
      Array.from(arg3.variableManager.themes.entries()).map(([value6, value7]) => [
        value6,
        {
          name: value7.name,
          document: value7.document,
          values: [...value7.values],
        },
      ]),
    ),
    value4 = new Map();
  for (let [value6, value7] of Object.entries(arg1 ?? {})) {
    if (!value2.has(value6)) continue;
    let result = spt(value6, value7, value3),
      value8 = result ?? value6;
    result == null && value3.has(value6) && (value8 = C5(w5(value6), (arg12) => value3.has(arg12)));
    value8 !== value6 && value4.set(value6, value8);
    result ??
      value3.set(value8, {
        name: value8,
        document: arg3.documentManager.document,
        values: value7,
      });
  }
  arg4.setThemes(Array.from(value3.values()));
  let value5 = Object.keys(options).length;
  value5 > 0 &&
    _x.info(
      j4().formatMessage(
        {
          id: `clipboard.toast.variablesImported`,
          defaultMessage: `{count, plural, one {Imported # new variable} other {Imported # new variables}}`,
        },
        {
          count: value5,
        },
      ),
    );
  qft(
    arg4.rollback,
    options,
    arg3.variableManager,
    arg3.documentManager.document,
    (arg12) => value.get(arg12) ?? arg12,
    ([value6, value7]) => [value4.get(value6) ?? value6, value7],
  );
  return {
    variableMapping: value,
    themeMapping: value4,
  };
}

function W9(arg1, arg2) {
  let value = new Set();
  for (let value2 of arg1.fills ?? []) TT(value2, value);
  for (let value2 of arg1.effects ?? []) TT(value2, value);
  return {
    ...$ft(value, arg2),
    fills: arg1.fills == null ? void 0 : ZUe(arg1.fills),
    effects: arg1.effects == null ? void 0 : YUe(arg1.effects),
  };
}

function upt(arg1) {
  return `<span ${Zft}="${Oe(new TextEncoder().encode(JSON.stringify(arg1)))}"></span>`;
}

function dpt(arg1) {
  let result = new DOMParser().parseFromString(arg1, `text/html`).querySelector(`[${Zft}]`);
  if (!(result instanceof HTMLElement)) return null;
  let attribute = result.getAttribute(Zft);
  if (!attribute) return null;
  let result2 = De(attribute);
  return JSON.parse(new TextDecoder().decode(result2));
}

function fpt(arg1, arg2) {
  arg1.setData(`text/html`, upt(arg2));
  return true;
}

async function ppt(arg1) {
  let result = upt(arg1);
  try {
    await navigator.clipboard.write([
      new ClipboardItem({
        "text/html": new Blob([result], {
          type: `text/html`,
        }),
      }),
    ]);
    return true;
  } catch {
    return false;
  }
}

function mpt(arg1, arg2, arg3) {
  if (typeof arg1 != `object` || !arg1) throw Error(`Invalid property clipboard data structure`);
  let options = {
    errors: [],
    partial: false,
  };
  if (
    (arg1.fills != null && W4(arg1.fills, options, ``),
    arg1.effects != null && Rze(arg1.effects, options, ``),
    options.errors.length > 0)
  )
    throw Error(
      `Invalid property clipboard data:\n${options.errors.map(
        (item) => `- ${item.path} - ${item.message}`,
      ).join(`
`)}`,
    );
  let { variableMapping } = lpt(arg1.themes, arg1.variables, arg2, arg3),
    handleAction = (arg12, arg22) =>
      arg2.variableManager.getVariable(variableMapping.get(arg12) ?? arg12, arg22);
  return {
    fills: EUe(handleAction, arg2.documentManager.document.uri, arg1.fills),
    effects: DUe(handleAction, arg2.documentManager.document.uri, arg1.effects),
  };
}

function hpt(arg1) {
  for (let value of arg1) if (value.reusable || hpt(value.children)) return true;
  return false;
}

function gpt(arg1, arg2) {
  let items = [];
  for (let value of arg2) {
    let nodeByPath = arg1.getNodeByPath(value);
    if (!nodeByPath) return;
    items.push(nodeByPath);
  }
  return items;
}

var _pt = new Int32Array(1);
var vpt = new Float32Array(_pt.buffer);
var ypt = class {
  constructor(arg1) {
    if (arg1 && !(arg1 instanceof Uint8Array))
      throw Error(`Must initialize a ByteBuffer with a Uint8Array`);
    this._data = arg1 || new Uint8Array(256);
    this._index = 0;
    this.length = arg1 ? arg1.length : 0;
  }
  toUint8Array() {
    return this._data.subarray(0, this.length);
  }
  readByte() {
    if (this._index + 1 > this._data.length) throw Error(`Index out of bounds`);
    return this._data[this._index++];
  }
  readByteArray() {
    let result = this.readVarUint(),
      _index = this._index,
      value = _index + result;
    if (value > this._data.length) throw Error(`Read array out of bounds`);
    this._index = value;
    let value2 = new Uint8Array(result);
    value2.set(this._data.subarray(_index, value));
    return value2;
  }
  readVarFloat() {
    let _index = this._index,
      _data = this._data,
      value = _data.length;
    if (_index + 1 > value) throw Error(`Index out of bounds`);
    let value2 = _data[_index];
    if (value2 === 0) return ((this._index = _index + 1), 0);
    if (_index + 4 > value) throw Error(`Index out of bounds`);
    let value3 =
      value2 | (_data[_index + 1] << 8) | (_data[_index + 2] << 16) | (_data[_index + 3] << 24);
    this._index = _index + 4;
    value3 = (value3 << 23) | (value3 >>> 9);
    _pt[0] = value3;
    return vpt[0];
  }
  readVarUint() {
    let number = 0,
      number2 = 0;
    do {
      var result = this.readByte();
      number |= (result & 127) << number2;
      number2 += 7;
    } while (result & 128 && number2 < 35);
    return number >>> 0;
  }
  readVarInt() {
    let value = this.readVarUint() | 0;
    return value & 1 ? ~(value >>> 1) : value >>> 1;
  }
  readVarUint64() {
    let result = BigInt(0),
      result2 = BigInt(0),
      result3 = BigInt(7),
      value;
    for (; (value = this.readByte()) & 128 && result2 < 56; )
      ((result |= BigInt(value & 127) << result2), (result2 += result3));
    result |= BigInt(value) << result2;
    return result;
  }
  readVarInt64() {
    let result = this.readVarUint64(),
      result2 = BigInt(1),
      value = result & result2;
    result >>= result2;
    return value ? ~result : result;
  }
  readString() {
    let text = ``;
    for (;;) {
      let value,
        result = this.readByte();
      if (result < 192) value = result;
      else {
        let result2 = this.readByte();
        if (result < 224) value = ((result & 31) << 6) | (result2 & 63);
        else {
          let result3 = this.readByte();
          if (result < 240) value = ((result & 15) << 12) | ((result2 & 63) << 6) | (result3 & 63);
          else {
            let result4 = this.readByte();
            value =
              ((result & 7) << 18) | ((result2 & 63) << 12) | ((result3 & 63) << 6) | (result4 & 63);
          }
        }
      }
      if (value === 0) break;
      value < 65536
        ? (text += String.fromCharCode(value))
        : ((value -= 65536),
          (text += String.fromCharCode((value >> 10) + 55296, (value & 1023) + 56320)));
    }
    return text;
  }
  _growBy(arg1) {
    if (this.length + arg1 > this._data.length) {
      let value = new Uint8Array((this.length + arg1) << 1);
      value.set(this._data);
      this._data = value;
    }
    this.length += arg1;
  }
  writeByte(arg1) {
    let value = this.length;
    this._growBy(1);
    this._data[value] = arg1;
  }
  writeByteArray(arg1) {
    this.writeVarUint(arg1.length);
    let value = this.length;
    this._growBy(arg1.length);
    this._data.set(arg1, value);
  }
  writeVarFloat(arg1) {
    let value = this.length;
    vpt[0] = arg1;
    let value2 = _pt[0];
    if (((value2 = (value2 >>> 23) | (value2 << 9)), !(value2 & 255))) {
      this.writeByte(0);
      return;
    }
    this._growBy(4);
    let _data = this._data;
    _data[value] = value2;
    _data[value + 1] = value2 >> 8;
    _data[value + 2] = value2 >> 16;
    _data[value + 3] = value2 >> 24;
  }
  writeVarUint(arg1) {
    if (arg1 < 0 || arg1 > 0xffffffff) throw Error(`Outside uint range: ` + arg1);
    do {
      let value = arg1 & 127;
      arg1 >>>= 7;
      this.writeByte(arg1 ? value | 128 : value);
    } while (arg1);
  }
  writeVarInt(arg1) {
    if (arg1 < -0x80000000 || arg1 > 0x7fffffff) throw Error(`Outside int range: ` + arg1);
    this.writeVarUint(((arg1 << 1) ^ (arg1 >> 31)) >>> 0);
  }
  writeVarUint64(arg1) {
    if (typeof arg1 == `string`) arg1 = BigInt(arg1);
    else if (typeof arg1 != `bigint`)
      throw Error(`Expected bigint but got ` + typeof arg1 + `: ` + arg1);
    if (arg1 < 0 || arg1 > BigInt(`0xFFFFFFFFFFFFFFFF`)) throw Error(`Outside uint64 range: ` + arg1);
    let result = BigInt(127),
      result2 = BigInt(7);
    for (let number = 0; arg1 > result && number < 8; number++)
      (this.writeByte(Number(arg1 & result) | 128), (arg1 >>= result2));
    this.writeByte(Number(arg1));
  }
  writeVarInt64(arg1) {
    if (typeof arg1 == `string`) arg1 = BigInt(arg1);
    else if (typeof arg1 != `bigint`)
      throw Error(`Expected bigint but got ` + typeof arg1 + `: ` + arg1);
    if (arg1 < -BigInt(`0x8000000000000000`) || arg1 > BigInt(`0x7FFFFFFFFFFFFFFF`))
      throw Error(`Outside int64 range: ` + arg1);
    let result = BigInt(1);
    this.writeVarUint64(arg1 < 0 ? ~(arg1 << result) : arg1 << result);
  }
  writeString(arg1) {
    let value;
    for (let number = 0; number < arg1.length; number++) {
      let result = arg1.charCodeAt(number);
      if (number + 1 === arg1.length || result < 55296 || result >= 56320) value = result;
      else {
        let result2 = arg1.charCodeAt(++number);
        value = (result << 10) + result2 + -56613888;
      }
      if (value === 0) throw Error(`Cannot encode a string containing the null character`);
      value < 128
        ? this.writeByte(value)
        : (value < 2048
            ? this.writeByte(((value >> 6) & 31) | 192)
            : (value < 65536
                ? this.writeByte(((value >> 12) & 15) | 224)
                : (this.writeByte(((value >> 18) & 7) | 240),
                  this.writeByte(((value >> 12) & 63) | 128)),
              this.writeByte(((value >> 6) & 63) | 128)),
          this.writeByte((value & 63) | 128));
    }
    this.writeByte(0);
  }
};
function G9(arg1) {
  return JSON.stringify(arg1);
}

function bpt(arg1, arg2, arg3) {
  var result = Error(arg1);
  throw ((result.line = arg2), (result.column = arg3), result);
}

function xpt(arg1, arg2) {
  let items = [],
    text = `  `;
  items.push(`function (bb) {`);
  items.push(`  var result = {};`);
  items.push(`  if (!(bb instanceof this.ByteBuffer)) {`);
  items.push(`    bb = new this.ByteBuffer(bb);`);
  items.push(`  }`);
  items.push(``);
  arg1.kind === `MESSAGE` &&
    (items.push(`  while (true) {`),
    items.push(`    switch (bb.readVarUint()) {`),
    items.push(`      case 0:`),
    items.push(`        return result;`),
    items.push(``),
    (text = `        `));
  for (let number = 0; number < arg1.fields.length; number++) {
    let value = arg1.fields[number],
      value2;
    switch (value.type) {
      case `bool`:
        value2 = `!!bb.readByte()`;
        break;
      case `byte`:
        value2 = `bb.readByte()`;
        break;
      case `int`:
        value2 = `bb.readVarInt()`;
        break;
      case `uint`:
        value2 = `bb.readVarUint()`;
        break;
      case `float`:
        value2 = `bb.readVarFloat()`;
        break;
      case `string`:
        value2 = `bb.readString()`;
        break;
      case `int64`:
        value2 = `bb.readVarInt64()`;
        break;
      case `uint64`:
        value2 = `bb.readVarUint64()`;
        break;
      default: {
        let value3 = arg2[value.type];
        value3
          ? (value2 =
              value3.kind === `ENUM`
                ? `this[` + G9(value3.name) + `][bb.readVarUint()]`
                : `this[` + G9(`decode` + value3.name) + `](bb)`)
          : bpt(
              `Invalid type ` + G9(value.type) + ` for field ` + G9(value.name),
              value.line,
              value.column,
            );
      }
    }
    arg1.kind === `MESSAGE` && items.push(`      case ` + value.value + `:`);
    value.isArray
      ? value.isDeprecated
        ? value.type === `byte`
          ? items.push(text + `bb.readByteArray();`)
          : (items.push(text + `var length = bb.readVarUint();`),
            items.push(text + `while (length-- > 0) ` + value2 + `;`))
        : value.type === `byte`
          ? items.push(text + `result[` + G9(value.name) + `] = bb.readByteArray();`)
          : (items.push(text + `var length = bb.readVarUint();`),
            items.push(text + `var values = result[` + G9(value.name) + `] = Array(length);`),
            items.push(text + `for (var i = 0; i < length; i++) values[i] = ` + value2 + `;`))
      : value.isDeprecated
        ? items.push(text + value2 + `;`)
        : items.push(text + `result[` + G9(value.name) + `] = ` + value2 + `;`);
    arg1.kind === `MESSAGE` && (items.push(`        break;`), items.push(``));
  }
  arg1.kind === `MESSAGE`
    ? (items.push(`      default:`),
      items.push(`        throw new Error("Attempted to parse invalid message");`),
      items.push(`    }`),
      items.push(`  }`))
    : items.push(`  return result;`);
  items.push(`}`);
  return items.join(`
`);
}

function Spt(arg1, arg2) {
  let items = [];
  items.push(`function (message, bb) {`);
  items.push(`  var isTopLevel = !bb;`);
  items.push(`  if (isTopLevel) bb = new this.ByteBuffer();`);
  for (let number = 0; number < arg1.fields.length; number++) {
    let value = arg1.fields[number],
      value2;
    if (!value.isDeprecated) {
      switch (value.type) {
        case `bool`:
        case `byte`:
          value2 = `bb.writeByte(value);`;
          break;
        case `int`:
          value2 = `bb.writeVarInt(value);`;
          break;
        case `uint`:
          value2 = `bb.writeVarUint(value);`;
          break;
        case `float`:
          value2 = `bb.writeVarFloat(value);`;
          break;
        case `string`:
          value2 = `bb.writeString(value);`;
          break;
        case `int64`:
          value2 = `bb.writeVarInt64(value);`;
          break;
        case `uint64`:
          value2 = `bb.writeVarUint64(value);`;
          break;
        default: {
          let value3 = arg2[value.type];
          if (value3)
            value2 =
              value3.kind === `ENUM`
                ? `var encoded = this[` +
                  G9(value3.name) +
                  `][value]; if (encoded === void 0) throw new Error("Invalid value " + JSON.stringify(value) + ` +
                  G9(` for enum ` + G9(value3.name)) +
                  `); bb.writeVarUint(encoded);`
                : `this[` + G9(`encode` + value3.name) + `](value, bb);`;
          else throw Error(`Invalid type ` + G9(value.type) + ` for field ` + G9(value.name));
        }
      }
      items.push(``);
      items.push(`  var value = message[` + G9(value.name) + `];`);
      items.push(`  if (value != null) {`);
      arg1.kind === `MESSAGE` && items.push(`    bb.writeVarUint(` + value.value + `);`);
      value.isArray
        ? value.type === `byte`
          ? items.push(`    bb.writeByteArray(value);`)
          : (items.push(`    var values = value, n = values.length;`),
            items.push(`    bb.writeVarUint(n);`),
            items.push(`    for (var i = 0; i < n; i++) {`),
            items.push(`      value = values[i];`),
            items.push(`      ` + value2),
            items.push(`    }`))
        : items.push(`    ` + value2);
      arg1.kind === `STRUCT` &&
        (items.push(`  } else {`),
        items.push(`    throw new Error(` + G9(`Missing required field ` + G9(value.name)) + `);`));
      items.push(`  }`);
    }
  }
  arg1.kind === `MESSAGE` && items.push(`  bb.writeVarUint(0);`);
  items.push(``);
  items.push(`  if (isTopLevel) return bb.toUint8Array();`);
  items.push(`}`);
  return items.join(`
`);
}

function Cpt(arg1) {
  let options = {},
    value = arg1.package,
    items = [];
  value === null
    ? (items.push(`var exports = exports || {};`), (value = `exports`))
    : items.push(`var ` + value + ` = exports || ` + value + ` || {}, exports;`);
  items.push(value + `.ByteBuffer = ` + value + `.ByteBuffer || require("kiwi-schema").ByteBuffer;`);
  for (let number = 0; number < arg1.definitions.length; number++) {
    let value2 = arg1.definitions[number];
    options[value2.name] = value2;
  }
  for (let number = 0; number < arg1.definitions.length; number++) {
    let value2 = arg1.definitions[number];
    switch (value2.kind) {
      case `ENUM`: {
        let options2 = {};
        for (let number2 = 0; number2 < value2.fields.length; number2++) {
          let value3 = value2.fields[number2];
          options2[value3.name] = value3.value;
          options2[value3.value] = value3.name;
        }
        items.push(value + `[` + G9(value2.name) + `] = ` + JSON.stringify(options2, null, 2) + `;`);
        break;
      }
      case `STRUCT`:
      case `MESSAGE`:
        (items.push(``),
          items.push(value + `[` + G9(`decode` + value2.name) + `] = ` + xpt(value2, options) + `;`),
          items.push(``),
          items.push(value + `[` + G9(`encode` + value2.name) + `] = ` + Spt(value2, options) + `;`));
        break;
      default:
        bpt(`Invalid definition kind ` + G9(value2.kind), value2.line, value2.column);
    }
  }
  items.push(``);
  return items.join(`
`);
}

function wpt(arg1) {
  let options = {
    ByteBuffer: ypt,
  };
  Function(`exports`, Cpt(arg1))(options);
  return options;
}

var Tpt = [`bool`, `byte`, `int`, `uint`, `float`, `string`, `int64`, `uint64`];
var Ept = [`ENUM`, `STRUCT`, `MESSAGE`];
function Dpt(arg1) {
  let value = arg1 instanceof ypt ? arg1 : new ypt(arg1),
    result = value.readVarUint(),
    items = [];
  for (let number = 0; number < result; number++) {
    let result2 = value.readString(),
      result3 = value.readByte(),
      result4 = value.readVarUint(),
      items2 = [];
    for (let number2 = 0; number2 < result4; number2++) {
      let result5 = value.readString(),
        result6 = value.readVarInt(),
        value2 = !!(value.readByte() & 1),
        result7 = value.readVarUint();
      items2.push({
        name: result5,
        line: 0,
        column: 0,
        type: Ept[result3] === `ENUM` ? null : result6,
        isArray: value2,
        isDeprecated: false,
        value: result7,
      });
    }
    items.push({
      name: result2,
      line: 0,
      column: 0,
      kind: Ept[result3],
      fields: items2,
    });
  }
  for (let number = 0; number < result; number++) {
    let fields = items[number].fields;
    for (let number2 = 0; number2 < fields.length; number2++) {
      let value2 = fields[number2],
        type = value2.type;
      if (type !== null && type < 0) {
        if (~type >= Tpt.length) throw Error(`Invalid type ` + type);
        value2.type = Tpt[~type];
      } else {
        if (type !== null && type >= items.length) throw Error(`Invalid type ` + type);
        value2.type = type === null ? null : items[type].name;
      }
    }
  }
  return {
    package: null,
    definitions: items,
  };
}

export {
  Dpt,
  Eft,
  FileManager,
  Qft,
  R9,
  U9,
  W9,
  dft,
  dpt,
  ept,
  fpt,
  lft,
  mft,
  mpt,
  npt,
  ppt,
  qft,
  rpt,
  tpt,
  wpt,
  xdt,
  z9,
};
