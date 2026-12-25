import shaderCatalog from "../data/shader-examples.json";
import { Button, FormattedMessage, React, classNames, jsxRuntime, rH, tH, useIntl } from "../runtime.js";

var shaderExamples = [...shaderCatalog].sort((e, t) => e.name.localeCompare(t.name, `en`));
function p9n(e = shaderExamples) {
  return e.slice(0, 13).flatMap(e => {
    let t = e.examples[0];
    return t ? [{
      ...t,
      name: e.name
    }] : [];
  });
}

function m9n(e) {
  let t = shaderExamples.flatMap(e => e.examples);
  for (let e = t.length - 1; e > 0; e--) {
    let n = Math.floor(Math.random() * (e + 1));
    [t[e], t[n]] = [t[n], t[e]];
  }
  return t.slice(0, e);
}

function ShaderPreview({
  item: e,
  baseUri: t
}) {
  let n = React.useRef(null),
    r = React.useRef(null),
    [i, a] = React.useState(false),
    [o, s] = React.useState(false),
    [c, l] = React.useState(false),
    [u, d] = React.useState(false);
  React.useEffect(() => {
    if (!e.previewVideo || !n.current) return;
    let t = new IntersectionObserver(([e]) => a(e.isIntersecting));
    t.observe(n.current);
    let r = window.matchMedia(`(prefers-reduced-motion: reduce)`),
      i = () => s(r.matches);
    return i(), r.addEventListener(`change`, i), () => {
      t.disconnect(), r.removeEventListener(`change`, i);
    };
  }, [e.previewVideo]);
  let f = i && !o && !u && !!e.previewVideo;
  return React.useEffect(() => {
    f || l(false);
    let n = r.current;
    if (!n) return;
    let i = n.querySelector(`source`);
    return i && e.previewVideo && (i.src = rH(e.previewVideo, t)), n.load(), () => {
      n.pause(), n.querySelector(`source`)?.removeAttribute(`src`), n.load();
    };
  }, [f, t, e.previewVideo]), <div ref={n} className="relative aspect-video w-full overflow-hidden rounded-sm bg-black"><img src={e.thumbnail ? rH(e.thumbnail, t) : void 0} alt="" loading="lazy" decoding="async" draggable={false} className="absolute inset-0 size-full object-cover" />{f && <video autoPlay muted loop playsInline preload="none" aria-hidden="true" tabIndex={-1} className={classNames(`absolute inset-0 size-full object-cover`, !c && `opacity-0`)} onLoadedData={() => l(true)} onError={() => d(true)} ref={r} key={e.previewVideo}><source src={rH(e.previewVideo, t)} type={`video/webm; codecs="${e.previewCodec}"`} /></video>}</div>;
}

function ShaderExample({
  item: e,
  onSelect: t,
  onCopy: n,
  copying: r
}) {
  let i = useIntl();
  return <div className="pointer-events-none absolute inset-x-1 bottom-1 grid grid-cols-1 gap-0.5 rounded-sm bg-black/80 p-1 opacity-0 transition-opacity group-hover/shader-preview:pointer-events-auto group-hover/shader-preview:opacity-100 group-focus-within/shader-preview:pointer-events-auto group-focus-within/shader-preview:opacity-100 @min-[520px]/shader-card:grid-cols-2 @min-[800px]/shader-card:grid-cols-4 [@media(hover:none)]:pointer-events-auto [@media(hover:none)]:opacity-100"><Button type="button" variant="ghost" size="sm" className="h-4 w-full min-w-0 justify-start px-1.5 text-[10px] @min-[220px]/shader-card:h-5 @min-[220px]/shader-card:text-[11px] text-white hover:bg-white/15 hover:text-white focus-visible:bg-white/15" aria-label={i.formatMessage({
      id: `goodies.shader.useExampleLabel`,
      defaultMessage: `Use Shader Example: {name}`
    }, {
      name: e.name
    })} onClick={() => t(e)}><FormattedMessage id="goodies.shader.useExample" defaultMessage="Use Shader Example" /></Button><Button type="button" variant="ghost" size="sm" className="h-4 w-full min-w-0 justify-start px-1.5 text-[10px] @min-[220px]/shader-card:h-5 @min-[220px]/shader-card:text-[11px] text-white hover:bg-white/15 hover:text-white focus-visible:bg-white/15" aria-label={i.formatMessage({
      id: `goodies.shader.addFillLabel`,
      defaultMessage: `Add Shader Fill: {name}`
    }, {
      name: e.name
    })} onClick={() => t({
      ...e,
      placement: tH.Fill,
      exampleFile: void 0
    })}><FormattedMessage id="goodies.shader.addFill" defaultMessage="Add Shader Fill" /></Button><Button type="button" variant="ghost" size="sm" className="h-4 w-full min-w-0 justify-start px-1.5 text-[10px] @min-[220px]/shader-card:h-5 @min-[220px]/shader-card:text-[11px] text-white hover:bg-white/15 hover:text-white focus-visible:bg-white/15" aria-label={i.formatMessage({
      id: `goodies.shader.applyEffectLabel`,
      defaultMessage: `Apply Shader Effect: {name}`
    }, {
      name: e.name
    })} onClick={() => t({
      ...e,
      placement: tH.Effect,
      exampleFile: void 0
    })}><FormattedMessage id="goodies.shader.applyEffect" defaultMessage="Apply Shader Effect" /></Button>{n && <Button type="button" variant="ghost" size="sm" className="h-4 w-full min-w-0 justify-start px-1.5 text-[10px] @min-[220px]/shader-card:h-5 @min-[220px]/shader-card:text-[11px] text-white hover:bg-white/15 hover:text-white focus-visible:bg-white/15" aria-label={i.formatMessage({
      id: `goodies.shader.copyFillLabel`,
      defaultMessage: `Copy Fill: {name}`
    }, {
      name: e.name
    })} disabled={r} onClick={() => n({
      ...e,
      placement: tH.Fill
    })}>{r ? <FormattedMessage id="goodies.shader.copying" defaultMessage="Copying…" /> : <FormattedMessage id="goodies.shader.copyFill" defaultMessage="Copy Fill" />}</Button>}</div>;
}

function ShaderExampleCard({
  item: e,
  baseUri: t,
  onSelect: n,
  onCopy: r,
  copying: i,
  caption: a,
  credit: o
}) {
  let s = useIntl();
  return <article className="@container/shader-card group min-w-0"><div className="group/shader-preview relative"><button type="button" aria-label={s.formatMessage({
        id: `goodies.shader.exampleLabel`,
        defaultMessage: `Use shader example: {name}`
      }, {
        name: e.name
      })} title={s.formatMessage({
        id: `goodies.shader.exampleTooltip`,
        defaultMessage: `Apply {label} to the selection, or insert its editable example`
      }, {
        label: e.label
      })} onClick={() => n(e)} className="block w-full rounded-sm text-left outline-none focus-visible:ring-2 focus-visible:ring-light-blue"><ShaderPreview item={e} baseUri={t} /></button><ShaderExample item={e} onSelect={n} onCopy={r} copying={i} /></div><p className="mt-2 text-[clamp(11px,0.85cqw,18px)] leading-snug text-zinc-700 dark:text-zinc-300">{a ?? e.label}</p>{o && <p className="mt-1 text-[clamp(10px,0.75cqw,16px)] leading-snug text-zinc-500 dark:text-zinc-400">{o}</p>}</article>;
}

function ShaderExamples({
  baseUri: e,
  categories: t = shaderExamples,
  onSelect: n,
  onCopy: r,
  copyingId: i
}) {
  return <div className="@container/shaders w-full"><div className="grid grid-cols-1 items-start gap-x-[clamp(32px,2.8cqw,64px)] gap-y-[clamp(48px,5.4cqw,120px)] px-[clamp(16px,2.8cqw,64px)] pt-[clamp(24px,2.8cqw,64px)] pb-[clamp(40px,4.3cqw,96px)] @min-[1200px]/shaders:grid-cols-2">{t.map(t => <section aria-labelledby={`shader-category-${t.id}`} className="@container flex min-w-0 flex-col gap-[clamp(20px,1.8cqw,40px)]" key={t.id}><header><h2 id={`shader-category-${t.id}`} className="text-[clamp(28px,4.3cqw,96px)] font-semibold leading-none tracking-[-0.015em] text-zinc-900 dark:text-zinc-100">{t.name}</h2></header><div className="grid min-w-0 grid-cols-1 items-start gap-[clamp(20px,2.8cqw,64px)] @min-[640px]:grid-cols-2"><ShaderExampleCard item={t.examples[0]} baseUri={e} onSelect={n} onCopy={r} copying={i === t.examples[0].id} caption={t.caption} credit={t.credit} /><div className="grid min-w-0 grid-cols-2 gap-x-[clamp(12px,1.4cqw,32px)] gap-y-[clamp(14px,1.25cqw,28px)]">{t.examples.slice(1).map(t => <ShaderExampleCard item={t} baseUri={e} onSelect={n} onCopy={r} copying={i === t.id} key={t.id} />)}</div></div></section>)}</div></div>;
}


export { ShaderExample, ShaderExamples, ShaderPreview, m9n, p9n, shaderExamples };
