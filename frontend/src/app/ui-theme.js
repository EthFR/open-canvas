// App-wide look preferences. They live in the `pencil-config` localStorage entry
// (same store as the other settings) and are applied as data attributes on <html>.
var CONFIG_KEY = `pencil-config`;

var APP_THEMES = [
  {
    id: `default`,
    label: `Default`,
    description: `Original OpenCanvas colors`,
    swatches: [`#18181b`, `#3f3f46`, `#fafafa`],
  },
  {
    id: `ocean`,
    label: `Ocean`,
    description: `Cool blue tones`,
    swatches: [`#0b1721`, `#0e6ba8`, `#6cc4f5`],
  },
  {
    id: `forest`,
    label: `Forest`,
    description: `Calm green tones`,
    swatches: [`#0f1711`, `#2f6b2f`, `#8fd17f`],
  },
  {
    id: `sunset`,
    label: `Sunset`,
    description: `Warm orange tones`,
    swatches: [`#1a1210`, `#c2410c`, `#fdba74`],
  },
  {
    id: `violet`,
    label: `Violet`,
    description: `Soft purple tones`,
    swatches: [`#120f1c`, `#6d28d9`, `#b79bfa`],
  },
];

function readUiConfig() {
  try {
    let raw = localStorage.getItem(CONFIG_KEY);
    let parsed = raw ? JSON.parse(raw) : {};
    return parsed && typeof parsed === "object" ? parsed : {};
  } catch {
    return {};
  }
}

function applyUiTheme() {
  if (typeof document === `undefined`) return;
  let config = readUiConfig();
  let root = document.documentElement;
  let theme = APP_THEMES.some((item) => item.id === config.appTheme) ? config.appTheme : `default`;
  root.dataset.ocTheme = theme;
  root.dataset.ocSquare = config.squareSidebar === true ? `true` : `false`;
}

function watchUiTheme() {
  applyUiTheme();
  if (typeof window === `undefined`) return;
  window.addEventListener(`storage`, (event) => {
    if (event.key === CONFIG_KEY) applyUiTheme();
  });
}

export { APP_THEMES, applyUiTheme, watchUiTheme };
