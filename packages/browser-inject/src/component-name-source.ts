const isUserName = (name: unknown): name is string =>
  typeof name === "string" &&
  name.length > 1 &&
  name[0] === name[0].toUpperCase() &&
  !name.endsWith("Provider") &&
  !name.endsWith("Context") &&
  !/^(Suspense|Fragment|StrictMode|Profiler|SuspenseList|Anonymous)$/.test(
    name,
  ) &&
  !/^[_$]/.test(name);

const nameOf = (o: { displayName?: string; name?: string }): string | null => {
  if (isUserName(o.displayName)) return o.displayName;
  if (isUserName(o.name)) return o.name;
  return null;
};

// A fiber's `type` is the component (function/class) or, for host nodes, a
// tag string; `forwardRef`/`memo` wrap it in an object.
const fromFiberType = (type: unknown): string | null => {
  if (typeof type === "function") {
    return nameOf(type as { displayName?: string; name?: string });
  }
  if (type && typeof type === "object") {
    const obj = type as {
      displayName?: string;
      render?: unknown;
      type?: unknown;
    };
    if (isUserName(obj.displayName)) return obj.displayName;
    const inner = obj.render ?? obj.type;
    if (typeof inner === "function") {
      return nameOf(inner as { displayName?: string; name?: string });
    }
  }
  return null;
};

function detectComponentName(element: Element): string | null {
  // React: every DOM node carries a hidden fiber pointer; walk up the fiber
  // tree to the nearest fiber whose type is a component rather than a tag.
  const reactKey = Object.keys(element).find(
    (k) =>
      k.startsWith("__reactFiber$") || k.startsWith("__reactInternalInstance$"),
  );
  if (reactKey) {
    type Fiber = {
      return: Fiber | null;
      type: unknown;
      elementType: unknown;
    };
    let fiber = Reflect.get(element, reactKey) as Fiber | null;
    for (let depth = 0; fiber && depth < 60; depth++) {
      const name = fromFiberType(fiber.elementType ?? fiber.type);
      if (name) return name;
      fiber = fiber.return;
    }
  }

  // Vue 3: the host node exposes `__vueParentComponent`; climb `.parent`.
  for (let el: Element | null = element; el; el = el.parentElement) {
    const comp = Reflect.get(el, "__vueParentComponent") as unknown;
    if (comp && typeof comp === "object") {
      type Vue = {
        type?: { __name?: string; name?: string };
        parent?: Vue | null;
      };
      for (let c = comp as Vue | null; c; c = c.parent ?? null) {
        const name = c.type?.__name ?? c.type?.name;
        if (isUserName(name)) return name;
      }
      break;
    }
  }

  // Svelte: `__svelte_meta` records the authoring component tag.
  for (let el: Element | null = element; el; el = el.parentElement) {
    const meta = Reflect.get(el, "__svelte_meta") as unknown;
    if (meta && typeof meta === "object") {
      type Meta = { parent?: Meta | null; componentTag?: string };
      for (
        let m = (meta as Meta).parent;
        m && typeof m === "object";
        m = m.parent ?? null
      ) {
        if (isUserName(m.componentTag)) return m.componentTag;
      }
      break;
    }
  }

  return null;
}

/**
 * Best-effort detection of the framework component that renders an element,
 * read from dev-mode internals (React fiber, Vue instance, Svelte meta).
 * These hooks exist only in unminified dev builds, so production yields null.
 *
 * One instance per picker/crawl/export session: the cache stores negative
 * results too, and a fresh instance lets a later session see fibers that were
 * not yet attached when an earlier one looked.
 */
export class ComponentNameResolver {
  // Fiber/instance walks are cheap but can run per element on hot paths —
  // memoize so repeated lookups don't re-crawl the tree.
  private readonly cache = new WeakMap<Element, string | null>();

  resolve(element: Element): string | null {
    let name = this.cache.get(element);
    if (name === undefined) {
      name = detectComponentName(element);
      this.cache.set(element, name);
    }
    return name;
  }
}
