# Tailwind

Read with [code.md](./code.md), which maps .pen properties to CSS. Follow the project's Tailwind version and its token conventions. A new project uses Tailwind v4.

## Tokens

Define the design's variables in `:root` and each theme's selector under their own names. Register colors and fonts in `@theme inline` so they get utilities:

```css
@import "tailwindcss";

:root {
  --surface: #ffffff;
  --text-primary: #111111;
  --radius-m: 12px;
}

.dark {
  --surface: #0b0b0c;
  --text-primary: #f5f5f5;
}

@theme inline {
  --color-surface: var(--surface);
  --color-text-primary: var(--text-primary);
  --font-heading: "Inter", sans-serif;
}
```

This gives `bg-surface`, `text-text-primary` and `font-heading`. Use other variables directly: `rounded-(--radius-m)`, `gap-(--space-4)`, and `text-(length:--title-size)` for a font size.

Load web fonts with a `<link>` in `<head>`, or with `@import url()` above `@import "tailwindcss"`, never below it. With `next/font`, use `--font-heading: var(--font-inter), sans-serif` and put the font's `variable` class on `<html>`. Without `next/font` that variable doesn't exist and the text falls back to the default font.

The `.dark` selector only switches when something sets that class. Tailwind's own `dark:` variant follows the system setting unless the CSS declares `@custom-variant dark (&:where(.dark, .dark *));`. Without a theme toggle, use `@media (prefers-color-scheme: dark)` in place of `.dark`. When the code has a dark mode, a color the design sets as a plain hex has no dark value, so give it a token, choose a dark value, and tell the user which values you chose.

## .pen to classes

- Frame: `flex` with `flex-row` or `flex-col`, and always `items-*`, since .pen aligns to start by default.
- Fixed size on the parent's main axis: `w-[280px] shrink-0`. `fit_content`: `shrink-0`.
- `fill_container` on the main axis: `flex-1 min-w-0` in a row, `flex-1 min-h-0` in a column. On the cross axis: `self-stretch`. A pane that scrolls: `min-h-0 overflow-y-auto`.
- Uniform stroke: `outline-2 -outline-offset-2 outline-(--border)` for `inner`, `-outline-offset-1` for a 2 px `center` stroke.
- Effects: `shadow-[0_4px_12px_#00000040]`, `inset-shadow-[0_2px_4px_#00000080]`, `blur-[4px]` and `backdrop-blur-[4px]` for a radius of 8.
- Text: `leading-[1.5]` for `lineHeight: 1.5`, `tracking-[0.5px]`, `whitespace-pre` for `textGrowth: "auto"`. Set sizes as `text-[18px]`, since named sizes like `text-lg` also set a line height. Tailwind's base styles set a line height of 1.5 on the page, so a `lineHeight` of 0 needs `leading-[normal]`.
