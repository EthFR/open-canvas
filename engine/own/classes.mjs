// Built-in interactive classes for design elements in the HTML page preview.
// Pick one in the CSS & Animation section; it is stored in metadata.class.
export const PAGE_CLASSES = [
  {
    id: `oc-hover-lift`,
    label: `Hover lift`,
    description: `Moves the element up on hover.`,
  },
  {
    id: `oc-hover-glow`,
    label: `Hover glow`,
    description: `Adds a soft glow on hover.`,
  },
  {
    id: `oc-press`,
    label: `Press down`,
    description: `Shrinks the element while pressed.`,
  },
  {
    id: `oc-fade-in`,
    label: `Fade in`,
    description: `Fades the element in when the page opens.`,
  },
  {
    id: `oc-slide-up`,
    label: `Slide up`,
    description: `Slides the element up when the page opens.`,
  },
  {
    id: `oc-pop-in`,
    label: `Pop in`,
    description: `Scales the element in when the page opens.`,
  },
  {
    id: `oc-pulse`,
    label: `Pulse`,
    description: `Gently pulses forever.`,
  },
  {
    id: `oc-float`,
    label: `Float`,
    description: `Floats up and down forever.`,
  },
  {
    id: `oc-spin`,
    label: `Spin`,
    description: `Spins the element forever.`,
  },
];

export const PAGE_CLASSES_CSS = `
.oc-hover-lift{transition:transform .2s ease,box-shadow .2s ease}
.oc-hover-lift:hover{transform:translateY(-4px)}
.oc-hover-glow{transition:box-shadow .2s ease}
.oc-hover-glow:hover{box-shadow:0 0 24px rgba(120,170,255,.75)}
.oc-press{transition:transform .12s ease}
.oc-press:active{transform:scale(.96)}
@keyframes oc-fade-in{from{opacity:0}to{opacity:1}}
.oc-fade-in{animation:oc-fade-in .6s ease both}
@keyframes oc-slide-up{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
.oc-slide-up{animation:oc-slide-up .6s ease both}
@keyframes oc-pop-in{from{opacity:0;transform:scale(.9)}to{opacity:1;transform:scale(1)}}
.oc-pop-in{animation:oc-pop-in .45s ease both}
@keyframes oc-pulse{0%,100%{opacity:1}50%{opacity:.55}}
.oc-pulse{animation:oc-pulse 1.6s ease-in-out infinite}
@keyframes oc-float{0%,100%{transform:translateY(0)}50%{transform:translateY(-6px)}}
.oc-float{animation:oc-float 2.4s ease-in-out infinite}
@keyframes oc-spin{from{transform:rotate(0)}to{transform:rotate(360deg)}}
.oc-spin{animation:oc-spin 6s linear infinite}`;

export function classForPage(value) {
  if (typeof value !== `string`) return ``;
  let item = PAGE_CLASSES.find((entry) => entry.id === value.trim());
  return item ? item.id : ``;
}
