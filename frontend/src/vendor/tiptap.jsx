import { Dh, IpcSingleton, J8n, Jw, Kbn, Kz, M6n, ME, Mu, NE, PE, Qj, React, Tce, YR, Yw, Yz, gB, gwt, j4, jsxRuntime, lb, p_, platform, qbn, w2, wB } from "../runtime.js";

var EditorPortals = ({
  contentComponent: e
}) => {
  let t = (0, p_.useSyncExternalStore)(e.subscribe, e.getSnapshot, e.getServerSnapshot);
  return <jsxRuntime.Fragment>{Object.values(t)}</jsxRuntime.Fragment>;
};
function X8n() {
  let e = new Set(),
    t = {},
    n = false,
    r = () => {
      !n && e.size && (n = true, queueMicrotask(() => {
        n = false, e.forEach(e => e());
      }));
    };
  return {
    subscribe(t) {
      return e.add(t), () => {
        e.delete(t);
      };
    },
    getSnapshot() {
      return t;
    },
    getServerSnapshot() {
      return t;
    },
    setRenderer(e, n) {
      t = {
        ...t,
        [e]: Dh.createPortal(n.reactElement, n.element, e)
      }, r();
    },
    removeRenderer(e) {
      let n = {
        ...t
      };
      delete n[e], t = n, r();
    }
  };
}

var EditorContentImpl = class extends React.Component {
  constructor(e) {
    super(e), this.editorContentRef = React.createRef();
  }
  componentDidMount() {
    this.init();
  }
  componentDidUpdate() {
    this.init();
  }
  init() {
    let e = this.props.editor;
    if (e && !e.isDestroyed && e.view.dom?.parentNode) {
      if (e.contentComponent) return;
      let t = this.editorContentRef.current;
      t.append(...e.view.dom.parentNode.childNodes), e.setOptions({
        element: t
      }), e.contentComponent = X8n(), e.createNodeViews(), e.isEditorContentInitialized = true, this.forceUpdate();
    }
  }
  componentWillUnmount() {
    let e = this.props.editor;
    if (e) {
      e.isEditorContentInitialized = false, e.isDestroyed || e.view.setProps({
        nodeViews: {}
      }), e.contentComponent = null;
      try {
        if (!e.view.dom?.parentNode) return;
        let t = document.createElement(`div`);
        t.append(...e.view.dom.parentNode.childNodes), e.setOptions({
          element: t
        });
      } catch {}
    }
  }
  render() {
    let {
      editor: e,
      innerRef: t,
      ...n
    } = this.props;
    return <jsxRuntime.Fragment><div ref={J8n(t, this.editorContentRef)} {...n} />{e?.contentComponent && <EditorPortals contentComponent={e.contentComponent} />}</jsxRuntime.Fragment>;
  }
};
var Q8n = (0, React.forwardRef)((e, t) => {
  let n = React.useMemo(() => Math.floor(Math.random() * 0xffffffff).toString(), [e.editor]);
  return React.createElement(EditorContentImpl, {
    key: n,
    innerRef: t,
    ...e
  });
});
var MemoEditorContent = React.memo(Q8n);
var exn = typeof window < `u` ? React.useLayoutEffect : React.useEffect;
var txn = class {
  constructor(e) {
    this.transactionNumber = 0, this.lastTransactionNumber = 0, this.subscribers = new Set(), this.editor = e, this.lastSnapshot = {
      editor: e,
      transactionNumber: 0
    }, this.getSnapshot = this.getSnapshot.bind(this), this.getServerSnapshot = this.getServerSnapshot.bind(this), this.watch = this.watch.bind(this), this.subscribe = this.subscribe.bind(this);
  }
  getSnapshot() {
    return this.transactionNumber === this.lastTransactionNumber || (this.lastTransactionNumber = this.transactionNumber, this.lastSnapshot = {
      editor: this.editor,
      transactionNumber: this.transactionNumber
    }), this.lastSnapshot;
  }
  getServerSnapshot() {
    return {
      editor: null,
      transactionNumber: 0
    };
  }
  subscribe(e) {
    return this.subscribers.add(e), () => {
      this.subscribers.delete(e);
    };
  }
  watch(e) {
    if (this.editor = e, this.editor) {
      let e,
        t = t => {
          (t?.transaction === void 0 || t.transaction !== e) && (e = t?.transaction, this.transactionNumber += 1, this.subscribers.forEach(e => e()));
        },
        n = this.editor;
      return n.on(`transaction`, t), n.on(`update`, t), () => {
        n.off(`transaction`, t), n.off(`update`, t);
      };
    }
  }
};
function nxn(e) {
  let [t] = React.useState(() => new txn(e.editor)),
    n = (0, Tce.useSyncExternalStoreWithSelector)(t.subscribe, t.getSnapshot, t.getServerSnapshot, e.selector, e.equalityFn ?? w2);
  return exn(() => t.watch(e.editor), [e.editor, t]), React.useDebugValue(n), n;
}

var rxn = typeof window > `u`;
var ixn = rxn || !!(typeof window < `u` && window.next);
var axn = class e {
  constructor(e) {
    this.editor = null, this.subscriptions = new Set(), this.isComponentMounted = false, this.previousDeps = null, this.instanceId = ``, this.options = e, this.subscriptions = new Set(), this.setEditor(this.getInitialEditor()), this.scheduleDestroy(), this.getEditor = this.getEditor.bind(this), this.getServerSnapshot = this.getServerSnapshot.bind(this), this.subscribe = this.subscribe.bind(this), this.refreshEditorInstance = this.refreshEditorInstance.bind(this), this.scheduleDestroy = this.scheduleDestroy.bind(this), this.onRender = this.onRender.bind(this), this.createEditor = this.createEditor.bind(this);
  }
  setEditor(e) {
    this.editor = e, this.instanceId = Math.random().toString(36).slice(2, 9), this.subscriptions.forEach(e => e());
  }
  getInitialEditor() {
    let e = this.options.current.immediatelyRender,
      t = e ?? true;
    return (rxn || ixn && e === void 0) && (t = false), t ? this.createEditor() : null;
  }
  createEditor() {
    return new Kbn({
      ...this.options.current,
      onBeforeCreate: (...e) => {
        var t;
        return (t = this.options.current).onBeforeCreate?.call(t, ...e);
      },
      onBlur: (...e) => {
        var t;
        return (t = this.options.current).onBlur?.call(t, ...e);
      },
      onCreate: (...e) => {
        var t;
        return (t = this.options.current).onCreate?.call(t, ...e);
      },
      onDestroy: (...e) => {
        var t;
        return (t = this.options.current).onDestroy?.call(t, ...e);
      },
      onFocus: (...e) => {
        var t;
        return (t = this.options.current).onFocus?.call(t, ...e);
      },
      onSelectionUpdate: (...e) => {
        var t;
        return (t = this.options.current).onSelectionUpdate?.call(t, ...e);
      },
      onTransaction: (...e) => {
        var t;
        return (t = this.options.current).onTransaction?.call(t, ...e);
      },
      onUpdate: (...e) => {
        var t;
        return (t = this.options.current).onUpdate?.call(t, ...e);
      },
      onContentError: (...e) => {
        var t;
        return (t = this.options.current).onContentError?.call(t, ...e);
      },
      onDrop: (...e) => {
        var t;
        return (t = this.options.current).onDrop?.call(t, ...e);
      },
      onPaste: (...e) => {
        var t;
        return (t = this.options.current).onPaste?.call(t, ...e);
      },
      onDelete: (...e) => {
        var t;
        return (t = this.options.current).onDelete?.call(t, ...e);
      },
      onMount: (...e) => {
        var t;
        return (t = this.options.current).onMount?.call(t, ...e);
      },
      onUnmount: (...e) => {
        var t;
        return (t = this.options.current).onUnmount?.call(t, ...e);
      }
    });
  }
  getEditor() {
    return this.editor;
  }
  getServerSnapshot() {
    return null;
  }
  subscribe(e) {
    return this.subscriptions.add(e), () => {
      this.subscriptions.delete(e);
    };
  }
  static compareOptions(e, t) {
    return Object.keys(e).every(n => [`onCreate`, `onBeforeCreate`, `onDestroy`, `onUpdate`, `onTransaction`, `onFocus`, `onBlur`, `onSelectionUpdate`, `onContentError`, `onDrop`, `onPaste`].includes(n) ? true : n === `extensions` && e.extensions && t.extensions ? e.extensions.length === t.extensions.length && e.extensions.every((e, n) => e === t.extensions?.[n]) : e[n] === t[n]);
  }
  onRender(t) {
    return () => (this.isComponentMounted = true, clearTimeout(this.scheduledDestructionTimeout), this.editor && !this.editor.isDestroyed && t.length === 0 ? e.compareOptions(this.options.current, this.editor.options) || this.editor.setOptions({
      ...this.options.current,
      editable: this.editor.isEditable
    }) : this.refreshEditorInstance(t), () => {
      this.isComponentMounted = false, this.scheduleDestroy();
    });
  }
  refreshEditorInstance(e) {
    if (this.editor && !this.editor.isDestroyed) {
      if (this.previousDeps === null) {
        this.previousDeps = e;
        return;
      }
      if (this.previousDeps.length === e.length && this.previousDeps.every((t, n) => t === e[n])) return;
    }
    this.editor && !this.editor.isDestroyed && this.editor.destroy(), this.setEditor(this.createEditor()), this.previousDeps = e;
  }
  scheduleDestroy() {
    let e = this.instanceId,
      t = this.editor;
    this.scheduledDestructionTimeout = setTimeout(() => {
      this.isComponentMounted && this.instanceId === e ? t && t.setOptions(this.options.current) : t && !t.isDestroyed && (t.destroy(), this.instanceId === e && this.setEditor(null));
    }, 1);
  }
};
function oxn(e = {}, t = []) {
  let n = React.useRef(e);
  n.current = e;
  let [r] = React.useState(() => new axn(n)),
    i = (0, p_.useSyncExternalStore)(r.subscribe, r.getEditor, r.getServerSnapshot);
  return React.useDebugValue(i), React.useEffect(r.onRender(t)), nxn({
    editor: i,
    selector: ({
      transactionNumber: t
    }) => e.shouldRerenderOnTransaction === false || e.shouldRerenderOnTransaction === void 0 ? null : e.immediatelyRender && t === 0 ? 0 : t + 1
  }), i;
}

var EditorContent = (0, React.createContext)({
  editor: null
});
EditorContent.Consumer;
var NodeViewContext = (0, React.createContext)({
  onDragStart: () => {},
  nodeViewContentChildren: void 0,
  nodeViewContentRef: () => {}
});
var lxn = () => React.useContext(NodeViewContext);
var NodeViewWrapper = React.forwardRef((e, t) => {
  let {
      onDragStart: n
    } = lxn(),
    r = e.as || `div`;
  return jsxRuntime.jsx(r, {
    ...e,
    ref: t,
    "data-node-view-wrapper": ``,
    onDragStart: n,
    style: {
      whiteSpace: `normal`,
      ...e.style
    }
  });
});
function dxn(e) {
  return !!(typeof e == `function` && e.prototype && e.prototype.isReactComponent);
}

function fxn(e) {
  return !(typeof e != `object` || !e.$$typeof || e.$$typeof.toString() !== `Symbol(react.forward_ref)` && e.$$typeof.description !== `react.forward_ref`);
}

function pxn(e) {
  return !(typeof e != `object` || !e.$$typeof || e.$$typeof.toString() !== `Symbol(react.memo)` && e.$$typeof.description !== `react.memo`);
}

function mxn(e) {
  if (dxn(e) || fxn(e)) return true;
  if (pxn(e)) {
    let t = e.type;
    if (t) return dxn(t) || fxn(t);
  }
  return false;
}

function hxn() {
  try {
    if (React.version) return parseInt(React.version.split(`.`)[0], 10) >= 19;
  } catch {}
  return false;
}

var ReactNodeView = class {
  constructor(e, {
    editor: t,
    props: n = {},
    as: r = `div`,
    className: i = ``
  }) {
    this.ref = null, this.destroyed = false, this.id = Math.floor(Math.random() * 0xffffffff).toString(), this.component = e, this.editor = t, this.props = n, this.element = document.createElement(r), this.element.classList.add(`react-renderer`), i && this.element.classList.add(...i.split(` `)), this.editor.isEditorContentInitialized ? (0, Dh.flushSync)(() => {
      this.render();
    }) : queueMicrotask(() => {
      this.destroyed || this.render();
    });
  }
  render() {
    var e;
    if (this.destroyed) return;
    let t = this.component,
      n = this.props,
      r = this.editor,
      i = hxn(),
      a = mxn(t),
      o = {
        ...n
      };
    o.ref && !(i || a) && delete o.ref, !o.ref && (i || a) && (o.ref = e => {
      this.ref = e;
    }), this.reactElement = jsxRuntime.jsx(t, {
      ...o
    }), (e = r?.contentComponent) == null || e.setRenderer(this.id, this);
  }
  updateProps(e = {}) {
    if (this.destroyed) return;
    let t = false,
      n = Object.keys(e);
    for (let r = 0; r < n.length; r += 1) {
      let i = n[r];
      if (e[i] !== this.props[i]) {
        t = true;
        break;
      }
    }
    t && (this.props = {
      ...this.props,
      ...e
    }, this.render());
  }
  destroy() {
    var e;
    this.destroyed = true, (e = this.editor?.contentComponent) == null || e.removeRenderer(this.id);
    try {
      this.element && this.element.parentNode && this.element.parentNode.removeChild(this.element);
    } catch {}
  }
  updateAttributes(e) {
    Object.keys(e).forEach(t => {
      this.element.setAttribute(t, e[t]);
    });
  }
};
React.createContext({
  markViewContentRef: () => {}
});
var NodeViewContent = class extends qbn {
  constructor(e, t, n) {
    if (super(e, t, n), this.selectionRafId = null, this.handlePositionUpdate = () => {
      let e = this.getPos();
      typeof e == `number` && e !== this.currentPos && (this.currentPos = e, this.renderer.updateProps({
        getPos: () => this.getPos()
      }), typeof this.options.attrs == `function` && this.updateElementAttributes());
    }, this.cachedExtensionWithSyncedStorage = null, !this.node.isLeaf) {
      this.contentDOMElement = this.options.contentDOMElementTag ? document.createElement(this.options.contentDOMElementTag) : document.createElement(this.node.isInline ? `span` : `div`), this.contentDOMElement.dataset.nodeViewContentReact = ``, this.contentDOMElement.dataset.nodeViewWrapper = ``, this.contentDOMElement.style.whiteSpace = `inherit`;
      let e = this.dom.querySelector(`[data-node-view-content]`);
      if (!e) return;
      e.appendChild(this.contentDOMElement);
    }
    this.options.trackNodeViewPosition && this.editor.on(`update`, this.handlePositionUpdate);
  }
  get extensionWithSyncedStorage() {
    if (!this.cachedExtensionWithSyncedStorage) {
      let e = this.editor,
        t = this.extension;
      this.cachedExtensionWithSyncedStorage = new Proxy(t, {
        get(n, r, i) {
          return r === `storage` ? e.storage[t.name] ?? {} : Reflect.get(n, r, i);
        }
      });
    }
    return this.cachedExtensionWithSyncedStorage;
  }
  mount() {
    let e = {
      editor: this.editor,
      node: this.node,
      decorations: this.decorations,
      innerDecorations: this.innerDecorations,
      view: this.view,
      selected: false,
      extension: this.extensionWithSyncedStorage,
      HTMLAttributes: this.HTMLAttributes,
      getPos: () => this.getPos(),
      updateAttributes: (e = {}) => this.updateAttributes(e),
      deleteNode: () => this.deleteNode(),
      ref: (0, React.createRef)()
    };
    if (!this.component.displayName) {
      let e = e => e.charAt(0).toUpperCase() + e.substring(1);
      this.component.displayName = e(this.extension.name);
    }
    let t = {
        onDragStart: this.onDragStart.bind(this),
        nodeViewContentRef: e => {
          e && this.contentDOMElement && e.firstChild !== this.contentDOMElement && (e.hasAttribute(`data-node-view-wrapper`) && e.removeAttribute(`data-node-view-wrapper`), e.appendChild(this.contentDOMElement));
        }
      },
      n = this.component,
      r = (0, React.memo)(e => <NodeViewContext.Provider value={t}>{(0, React.createElement)(n, e)}</NodeViewContext.Provider>);
    r.displayName = `ReactNodeView`;
    let i = this.node.isInline ? `span` : `div`;
    this.options.as && (i = this.options.as);
    let {
      className: a = ``
    } = this.options;
    this.handleSelectionUpdate = this.handleSelectionUpdate.bind(this), this.renderer = new ReactNodeView(r, {
      editor: this.editor,
      props: e,
      as: i,
      className: `node-${this.node.type.name} ${a}`.trim()
    }), this.editor.on(`selectionUpdate`, this.handleSelectionUpdate), this.updateElementAttributes(), this.currentPos = this.getPos();
  }
  get dom() {
    if (this.renderer.element.firstElementChild && !this.renderer.element.firstElementChild?.hasAttribute(`data-node-view-wrapper`)) throw Error(`Please use the NodeViewWrapper component for your node view.`);
    return this.renderer.element;
  }
  get contentDOM() {
    return this.node.isLeaf ? null : this.contentDOMElement;
  }
  handleSelectionUpdate() {
    this.selectionRafId &&= (cancelAnimationFrame(this.selectionRafId), null), this.selectionRafId = requestAnimationFrame(() => {
      this.selectionRafId = null;
      let e = this.currentPos;
      if (typeof e == `number`) {
        if (M6n({
          selection: this.editor.state.selection,
          pos: e,
          nodeSize: this.node.nodeSize,
          selectedOnTextSelection: this.options.selectedOnTextSelection
        })) {
          if (this.renderer.props.selected) return;
          this.selectNode();
        } else {
          if (!this.renderer.props.selected) return;
          this.deselectNode();
        }
      }
    });
  }
  update(e, t, n) {
    let r = e => {
      this.renderer.updateProps(e), typeof this.options.attrs == `function` && this.updateElementAttributes();
    };
    if (e.type !== this.node.type) return false;
    if (typeof this.options.update == `function`) {
      let i = this.node,
        a = this.decorations,
        o = this.innerDecorations;
      return this.node = e, this.decorations = t, this.innerDecorations = n, this.currentPos = this.getPos(), this.options.update({
        oldNode: i,
        oldDecorations: a,
        newNode: e,
        newDecorations: t,
        oldInnerDecorations: o,
        innerDecorations: n,
        updateProps: () => r({
          node: e,
          decorations: t,
          innerDecorations: n,
          extension: this.extensionWithSyncedStorage
        })
      });
    }
    if (e === this.node) return this.node = e, this.decorations = t, this.innerDecorations = n, true;
    let i = this.getPos();
    this.node = e, this.decorations = t, this.innerDecorations = n, this.currentPos = i;
    let a = {
      node: e,
      decorations: t,
      innerDecorations: n,
      extension: this.extensionWithSyncedStorage
    };
    return this.options.trackNodeViewPosition && (a.getPos = () => this.getPos()), r(a), true;
  }
  selectNode() {
    this.renderer.updateProps({
      selected: true
    }), this.renderer.element.classList.add(`ProseMirror-selectednode`);
  }
  deselectNode() {
    this.renderer.updateProps({
      selected: false
    }), this.renderer.element.classList.remove(`ProseMirror-selectednode`);
  }
  destroy() {
    this.renderer.destroy(), this.editor.off(`selectionUpdate`, this.handleSelectionUpdate), this.options.trackNodeViewPosition && this.editor.off(`update`, this.handlePositionUpdate), this.contentDOMElement = null, this.selectionRafId &&= (cancelAnimationFrame(this.selectionRafId), null);
  }
  updateElementAttributes() {
    if (this.options.attrs) {
      let e = {};
      if (typeof this.options.attrs == `function`) {
        let t = this.editor.extensionManager.attributes,
          n = gB(this.node, t);
        e = this.options.attrs({
          node: this.node,
          HTMLAttributes: n
        });
      } else e = this.options.attrs;
      this.renderer.updateAttributes(e);
    }
  }
};
function vxn(e, t) {
  return n => n.editor.contentComponent ? new NodeViewContent(e, n, t) : {};
}

var RichTextContext = (0, React.createContext)({
  get editor() {
    throw Error(`useTiptap must be used within a <Tiptap> provider`);
  }
});
RichTextContext.displayName = `TiptapContext`;
var bxn = () => React.useContext(RichTextContext);
function RichTextProvider({
  children: e,
  ...t
}) {
  let n = `editor` in t ? t.editor : t.instance;
  if (!n) throw Error("Tiptap: An editor instance is required. Pass a non-null `editor` prop.");
  let r = React.useMemo(() => ({
      editor: n
    }), [n]),
    i = React.useMemo(() => ({
      editor: n
    }), [n]);
  return <EditorContent.Provider value={i}><RichTextContext.Provider value={r}>{e}</RichTextContext.Provider></EditorContent.Provider>;
}

RichTextProvider.displayName = `Tiptap`;
function EditorProvider({
  ...e
}) {
  let {
    editor: t
  } = bxn();
  return <MemoEditorContent editor={t} {...e} />;
}

EditorProvider.displayName = `Tiptap.Content`, Object.assign(RichTextProvider, {
  Content: EditorProvider
});
var RB = new Map();
var zB = new Set();
function Cxn(e, t, n) {
  if (BB(e, t, n), RB.has(e)) for (let t of zB) t(e);
}

function BB(e, t, n) {
  !t && n.length === 0 ? RB.delete(e) : RB.set(e, {
    text: t,
    files: n
  });
}

function wxn(e) {
  return RB.get(e);
}

function Txn(e) {
  RB.delete(e);
  for (let t of zB) t(e);
}

function Exn(e) {
  return zB.add(e), () => zB.delete(e);
}

function Dxn(e) {
  return {
    type: `doc`,
    content: e.split(`
`).map(e => {
      let t = ME(e).map(e => e.type === `text` ? e : {
        type: `selectionChip`,
        attrs: {
          reference: e.reference
        }
      });
      return t.length > 0 ? {
        type: `paragraph`,
        content: t
      } : {
        type: `paragraph`
      };
    })
  };
}

function Oxn(e) {
  return PE(e.content.textBetween(0, e.content.size, `
`, e => e.type.name === `selectionChip` ? gwt(e.attrs.reference) : ``));
}

function kxn(e) {
  return e.replaceAll(`&`, `&amp;`).replaceAll(`<`, `&lt;`).replaceAll(`>`, `&gt;`).replaceAll(`"`, `&quot;`);
}

async function Axn(e) {
  let t = e.split(`
`).map(e => `<p>${ME(e).map(e => e.type === `text` ? kxn(e.text) : `<span data-type="selectionChip" data-reference="${kxn(JSON.stringify(e.reference))}">${kxn(NE(e.reference))}</span>`).join(``)}</p>`).join(``);
  await navigator.clipboard.write([new ClipboardItem({
    "text/plain": new Blob([PE(e)], {
      type: `text/plain`
    }),
    "text/html": new Blob([t], {
      type: `text/html`
    })
  })]);
}

var jxn = `aaa1rp3bb0ott3vie4c1le2ogado5udhabi7c0ademy5centure6ountant0s9o1tor4d0s1ult4e0g1ro2tna4f0l1rica5g0akhan5ency5i0g1rbus3force5tel5kdn3l0ibaba4pay4lfinanz6state5y2sace3tom5m0azon4ericanexpress7family11x2fam3ica3sterdam8nalytics7droid5quan4z2o0l2partments8p0le4q0uarelle8r0ab1mco4chi3my2pa2t0e3s0da2ia2sociates9t0hleta5torney7u0ction5di0ble3o3spost5thor3o0s4w0s2x0a2z0ure5ba0by2idu3namex4d1k2r0celona5laycard4s5efoot5gains6seball5ketball8uhaus5yern5b0c1t1va3cg1n2d1e0ats2uty4er2rlin4st0buy5t2f1g1h0arti5i0ble3d1ke2ng0o3o1z2j1lack0friday9ockbuster8g1omberg7ue3m0s1w2n0pparibas9o0ats3ehringer8fa2m1nd2o0k0ing5sch2tik2on4t1utique6x2r0adesco6idgestone9oadway5ker3ther5ussels7s1t1uild0ers6siness6y1zz3v1w1y1z0h3ca0b1fe2l0l1vinklein9m0era3p2non3petown5ital0one8r0avan4ds2e0er0s4s2sa1e1h1ino4t0ering5holic7ba1n1re3c1d1enter4o1rn3f0a1d2g1h0anel2nel4rity4se2t2eap3intai5ristmas6ome4urch5i0priani6rcle4sco3tadel4i0c2y3k1l0aims4eaning6ick2nic1que6othing5ud3ub0med6m1n1o0ach3des3ffee4llege4ogne5m0mbank4unity6pany2re3uter5sec4ndos3struction8ulting7tact3ractors9oking4l1p2rsica5untry4pon0s4rses6pa2r0edit0card4union9icket5own3s1uise0s6u0isinella9v1w1x1y0mru3ou3z2dad1nce3ta1e1ing3sun4y2clk3ds2e0al0er2s3gree4livery5l1oitte5ta3mocrat6ntal2ist5si0gn4v2hl2iamonds6et2gital5rect0ory7scount3ver5h2y2j1k1m1np2o0cs1tor4g1mains5t1wnload7rive4tv2ubai3pont4rban5vag2r2z2earth3t2c0o2deka3u0cation8e1g1mail3erck5nergy4gineer0ing9terprises10pson4quipment8r0icsson6ni3s0q1tate5t1u0rovision8s2vents5xchange6pert3osed4ress5traspace10fage2il1rwinds6th3mily4n0s2rm0ers5shion4t3edex3edback6rrari3ero6i0delity5o2lm2nal1nce1ial7re0stone6mdale6sh0ing5t0ness6j1k1lickr3ghts4r2orist4wers5y2m1o0o0d1tball6rd1ex2sale4um3undation8x2r0ee1senius7l1ogans4ntier7tr2ujitsu5n0d2rniture7tbol5yi3ga0l0lery3o1up4me0s3p1rden4y2b0iz3d0n2e0a1nt0ing5orge5f1g0ee3h1i0ft0s3ves2ing5l0ass3e1obal2o4m0ail3bh2o1x2n1odaddy5ld0point6f2odyear5g0le4p1t1v2p1q1r0ainger5phics5tis4een3ipe3ocery4up4s1t1u0cci3ge2ide2tars5ru3w1y2hair2mburg5ngout5us3bo2dfc0bank7ealth0care8lp1sinki6re1mes5iphop4samitsu7tachi5v2k0t2m1n1ockey4ldings5iday5medepot5goods5s0ense7nda3rse3spital5t0ing5t0els3mail5use3w2r1sbc3t1u0ghes5yatt3undai7ibm2cbc2e1u2d1e0ee3fm2kano4l1m0amat4db2mo0bilien9n0c1dustries8finiti5o2g1k1stitute6urance4e4t0ernational10uit4vestments10o1piranga7q1r0ish4s0maili5t0anbul7t0au2v3jaguar4va3cb2e0ep2tzt3welry6io2ll2m0p2nj2o0bs1urg4t1y2p0morgan6rs3uegos4niper7kaufen5ddi3e0rryhotels6properties14fh2g1h1i0a1ds2m1ndle4tchen5wi3m1n1oeln3matsu5sher5p0mg2n2r0d1ed3uokgroup8w1y0oto4z2la0caixa5mborghini8er3nd0rover6xess5salle5t0ino3robe5w0yer5b1c1ds2ease3clerc5frak4gal2o2xus4gbt3i0dl2fe0insurance9style7ghting6ke2lly3mited4o2ncoln4k2ve1ing5k1lc1p2oan0s3cker3us3l1ndon4tte1o3ve3pl0financial11r1s1t0d0a3u0ndbeck6xe1ury5v1y2ma0drid4if1son4keup4n0agement7go3p1rket0ing3s4riott5shalls7ttel5ba2c0kinsey7d1e0d0ia3et2lbourne7me1orial6n0u2rck0msd7g1h1iami3crosoft7l1ni1t2t0subishi9k1l0b1s2m0a2n1o0bi0le4da2e1i1m1nash3ey2ster5rmon3tgage6scow4to0rcycles9v0ie4p1q1r1s0d2t0n1r2u0seum3ic4v1w1x1y1z2na0b1goya4me2vy3ba2c1e0c1t0bank4flix4work5ustar5w0s2xt0direct7us4f0l2g0o2hk2i0co2ke1on3nja3ssan1y5l1o0kia3rton4w0ruz3tv4p1r0a1w2tt2u1yc2z2obi1server7ffice5kinawa6layan0group9lo3m0ega4ne1g1l0ine5oo2pen3racle3nge4g0anic5igins6saka4tsuka4t2vh3pa0ge2nasonic7ris2s1tners4s1y3y2ccw3e0t2f0izer5g1h0armacy6d1ilips5one2to0graphy6s4ysio5ics1tet2ures6d1n0g1k2oneer5zza4k1l0ace2y0station9umbing5s3m1n0c2ohl2ker3litie5rn2st3r0axi3ess3ime3o0d0uctions8f1gressive8mo2perties3y5tection8u0dential9s1t1ub2w0c2y2qa1pon3uebec3st5racing4dio4e0ad1lestate6tor2y4cipes5d0umbrella9hab3ise0n3t2liance6n0t0als5pair3ort3ublican8st0aurant8view0s5xroth6ich0ardli6oh3l1o1p2o0cks3deo3gers4om3s0vp3u0gby3hr2n2w0e2yukyu6sa0arland6fe0ty4kura4le1on3msclub4ung5ndvik0coromant12ofi4p1rl2s1ve2xo3b0i1s2c0b1haeffler7midt4olarships8ol3ule3warz5ience5ot3d1e0arch3t2cure1ity6ek2lect4ner3rvices6ven3w1x0y3fr2g1h0angrila6rp3ell3ia1ksha5oes2p0ping5uji3w3i0lk2na1gles5te3j1k0i0n2y0pe4l0ing4m0art3ile4n0cf3o0ccer3ial4ftbank4ware6hu2lar2utions7ng1y2y2pa0ce3ort2t3r0l2s1t0ada2ples4r1tebank4farm7c0group6ockholm6rage3e3ream4udio2y3yle4u0cks3pplies3y2ort5rf1gery5zuki5v1watch4iss4x1y0dney4stems6z2tab1ipei4lk2obao4rget4tamotors6r2too4x0i3c0i2d0k2eam2ch0nology8l1masek5nnis4va3f1g1h0d1eater2re6iaa2ckets5enda4ps2res2ol4j0maxx4x2k0maxx5l1m0all4n1o0day3kyo3ols3p1ray3shiba5tal3urs3wn2yota3s3r0ade1ing4ining5vel0ers0insurance16ust3v2t1ube2i1nes3shu4v0s2w1z2ua1bank3s2g1k1nicom3versity8o2ol2ps2s1y1z2va0cations7na1guard7c1e0gas3ntures6risign5mögensberater2ung14sicherung10t2g1i0ajes4deo3g1king4llas4n1p1rgin4sa1ion4va1o3laanderen9n1odka3lvo3te1ing3o2yage5u2wales2mart4ter4ng0gou5tch0es6eather0channel12bcam3er2site5d0ding5ibo2r3f1hoswho6ien2ki2lliamhill9n0dows4e1ners6me2oodside6rk0s2ld3w2s1tc1f3xbox3erox4ihuan4n2xx2yz3yachts4hoo3maxun5ndex5e1odobashi7ga2kohama6u0tube6t1un3za0ppos4ra3ero3ip2m1one3uerich6w2`;
var Mxn = `ελ1υ2бг1ел3дети4ею2католик6ом3мкд2он1сква6онлайн5рг3рус2ф2сайт3рб3укр3қаз3հայ3ישראל5קום3ابوظبي5رامكو5لاردن4بحرين5جزائر5سعودية6عليان5مغرب5مارات5یران5بارت2زار4يتك3ھارت5تونس4سودان3رية5شبكة4عراق2ب2مان4فلسطين6قطر3كاثوليك6وم3مصر2ليسيا5وريتانيا7قع4همراه5پاکستان7ڀارت4कॉम3नेट3भारत0म्3ोत5संगठन5বাংলা5ভারত2ৰত4ਭਾਰਤ4ભારત4ଭାରତ4இந்தியா6லங்கை6சிங்கப்பூர்11భారత్5ಭಾರತ4ഭാരതം5ලංකා4คอม3ไทย3ລາວ3გე2みんな3アマゾン4クラウド4グーグル4コム2ストア3セール3ファッション6ポイント4世界2中信1国1國1文网3亚马逊3企业2佛山2信息2健康2八卦2公司1益2台湾1灣2商城1店1标2嘉里0大酒店5在线2大拿2天主教3娱乐2家電2广东2微博2慈善2我爱你3手机2招聘2政务1府2新加坡2闻2时尚2書籍2机构2淡马锡3游戏2澳門2点看2移动2组织机构4网址1店1站1络2联通2谷歌2购物2通販2集团2電訊盈科4飞利浦3食品2餐厅2香格里拉3港2닷넷1컴2삼성2한국2`;
var Nxn = `numeric`;
var Pxn = `ascii`;
var Fxn = `alpha`;
var VB = `asciinumeric`;
var HB = `alphanumeric`;
var Ixn = `domain`;
var Lxn = `emoji`;
var Rxn = `scheme`;
var zxn = `slashscheme`;
var Bxn = `whitespace`;
function Vxn(e, t) {
  return e in t || (t[e] = []), t[e];
}

function UB(e, t, n) {
  t[Nxn] && (t[VB] = true, t[HB] = true), t[Pxn] && (t[VB] = true, t[Fxn] = true), t[VB] && (t[HB] = true), t[Fxn] && (t[HB] = true), t[HB] && (t[Ixn] = true), t[Lxn] && (t[Ixn] = true);
  for (let r in t) {
    let t = Vxn(r, n);
    t.indexOf(e) < 0 && t.push(e);
  }
}

function Hxn(e, t) {
  let n = {};
  for (let r in t) t[r].indexOf(e) >= 0 && (n[r] = true);
  return n;
}

function WB(e = null) {
  this.j = {}, this.jr = [], this.jd = null, this.t = e;
}

WB.groups = {}, WB.prototype = {
  accepts() {
    return !!this.t;
  },
  go(e) {
    let t = this,
      n = t.j[e];
    if (n) return n;
    for (let n = 0; n < t.jr.length; n++) {
      let r = t.jr[n][0],
        i = t.jr[n][1];
      if (i && r.test(e)) return i;
    }
    return t.jd;
  },
  has(e, t = false) {
    return t ? e in this.j : !!this.go(e);
  },
  ta(e, t, n, r) {
    for (let i = 0; i < e.length; i++) this.tt(e[i], t, n, r);
  },
  tr(e, t, n, r) {
    r ||= WB.groups;
    let i;
    return t && t.j ? i = t : (i = new WB(t), n && r && UB(t, n, r)), this.jr.push([e, i]), i;
  },
  ts(e, t, n, r) {
    let i = this,
      a = e.length;
    if (!a) return i;
    for (let t = 0; t < a - 1; t++) i = i.tt(e[t]);
    return i.tt(e[a - 1], t, n, r);
  },
  tt(e, t, n, r) {
    r ||= WB.groups;
    let i = this;
    if (t && t.j) return i.j[e] = t, t;
    let a = t,
      o,
      s = i.go(e);
    return s ? (o = new WB(), Object.assign(o.j, s.j), o.jr.push.apply(o.jr, s.jr), o.jd = s.jd, o.t = s.t) : o = new WB(), a && (r && (o.t && typeof o.t == `string` ? UB(a, Object.assign(Hxn(o.t, r), n), r) : n && UB(a, n, r)), o.t = a), i.j[e] = o, o;
  }
};
var GB = (e, t, n, r, i) => e.ta(t, n, r, i);
var KB = (e, t, n, r, i) => e.tr(t, n, r, i);
var Uxn = (e, t, n, r, i) => e.ts(t, n, r, i);
var qB = (e, t, n, r, i) => e.tt(t, n, r, i);
var JB = `WORD`;
var Wxn = `UWORD`;
var Gxn = `ASCIINUMERICAL`;
var Kxn = `ALPHANUMERICAL`;
var YB = `LOCALHOST`;
var qxn = `TLD`;
var Jxn = `UTLD`;
var XB = `SCHEME`;
var ZB = `SLASH_SCHEME`;
var Yxn = `NUM`;
var Xxn = `WS`;
var Zxn = `NL`;
var QB = `OPENBRACE`;
var $B = `CLOSEBRACE`;
var eV = `OPENBRACKET`;
var tV = `CLOSEBRACKET`;
var nV = `OPENPAREN`;
var rV = `CLOSEPAREN`;
var iV = `OPENANGLEBRACKET`;
var aV = `CLOSEANGLEBRACKET`;
var oV = `FULLWIDTHLEFTPAREN`;
var sV = `FULLWIDTHRIGHTPAREN`;
var cV = `LEFTCORNERBRACKET`;
var lV = `RIGHTCORNERBRACKET`;
var uV = `LEFTWHITECORNERBRACKET`;
var dV = `RIGHTWHITECORNERBRACKET`;
var fV = `FULLWIDTHLESSTHAN`;
var pV = `FULLWIDTHGREATERTHAN`;
var mV = `AMPERSAND`;
var hV = `APOSTROPHE`;
var gV = `ASTERISK`;
var _V = `AT`;
var vV = `BACKSLASH`;
var yV = `BACKTICK`;
var bV = `CARET`;
var xV = `COLON`;
var Qxn = `COMMA`;
var SV = `DOLLAR`;
var CV = `DOT`;
var wV = `EQUALS`;
var $xn = `EXCLAMATION`;
var TV = `HYPHEN`;
var EV = `PERCENT`;
var DV = `PIPE`;
var OV = `PLUS`;
var kV = `POUND`;
var AV = `QUERY`;
var e5n = `QUOTE`;
var t5n = `FULLWIDTHMIDDLEDOT`;
var n5n = `SEMI`;
var jV = `SLASH`;
var MV = `TILDE`;
var r5n = `UNDERSCORE`;
var i5n = `EMOJI`;
var NV = `SYM`;
var a5n = Object.freeze({
  __proto__: null,
  ALPHANUMERICAL: Kxn,
  AMPERSAND: mV,
  APOSTROPHE: hV,
  ASCIINUMERICAL: Gxn,
  ASTERISK: gV,
  AT: _V,
  BACKSLASH: vV,
  BACKTICK: yV,
  CARET: bV,
  CLOSEANGLEBRACKET: aV,
  CLOSEBRACE: $B,
  CLOSEBRACKET: tV,
  CLOSEPAREN: rV,
  COLON: xV,
  COMMA: Qxn,
  DOLLAR: SV,
  DOT: CV,
  EMOJI: i5n,
  EQUALS: wV,
  EXCLAMATION: $xn,
  FULLWIDTHGREATERTHAN: pV,
  FULLWIDTHLEFTPAREN: oV,
  FULLWIDTHLESSTHAN: fV,
  FULLWIDTHMIDDLEDOT: t5n,
  FULLWIDTHRIGHTPAREN: sV,
  HYPHEN: TV,
  LEFTCORNERBRACKET: cV,
  LEFTWHITECORNERBRACKET: uV,
  LOCALHOST: YB,
  NL: Zxn,
  NUM: Yxn,
  OPENANGLEBRACKET: iV,
  OPENBRACE: QB,
  OPENBRACKET: eV,
  OPENPAREN: nV,
  PERCENT: EV,
  PIPE: DV,
  PLUS: OV,
  POUND: kV,
  QUERY: AV,
  QUOTE: e5n,
  RIGHTCORNERBRACKET: lV,
  RIGHTWHITECORNERBRACKET: dV,
  SCHEME: XB,
  SEMI: n5n,
  SLASH: jV,
  SLASH_SCHEME: ZB,
  SYM: NV,
  TILDE: MV,
  TLD: qxn,
  UNDERSCORE: r5n,
  UTLD: Jxn,
  UWORD: Wxn,
  WORD: JB,
  WS: Xxn
});
var PV = /[a-z]/;
var FV = /\p{L}/u;
var o5n = /\p{Emoji}/u;
var IV = /\d/;
var s5n = /\s/;
var c5n = `\r`;
var l5n = `
`;
var u5n = `️`;
var d5n = `‍`;
var f5n = `￼`;
var p5n = null;
var m5n = null;
function h5n(e = []) {
  let t = {};
  WB.groups = t;
  let n = new WB();
  p5n ??= v5n(jxn), m5n ??= v5n(Mxn), qB(n, `'`, hV), qB(n, `{`, QB), qB(n, `}`, $B), qB(n, `[`, eV), qB(n, `]`, tV), qB(n, `(`, nV), qB(n, `)`, rV), qB(n, `<`, iV), qB(n, `>`, aV), qB(n, `（`, oV), qB(n, `）`, sV), qB(n, `「`, cV), qB(n, `」`, lV), qB(n, `『`, uV), qB(n, `』`, dV), qB(n, `＜`, fV), qB(n, `＞`, pV), qB(n, `&`, mV), qB(n, `*`, gV), qB(n, `@`, _V), qB(n, "`", yV), qB(n, `^`, bV), qB(n, `:`, xV), qB(n, `,`, Qxn), qB(n, `$`, SV), qB(n, `.`, CV), qB(n, `=`, wV), qB(n, `!`, $xn), qB(n, `-`, TV), qB(n, `%`, EV), qB(n, `|`, DV), qB(n, `+`, OV), qB(n, `#`, kV), qB(n, `?`, AV), qB(n, `"`, e5n), qB(n, `/`, jV), qB(n, `;`, n5n), qB(n, `~`, MV), qB(n, `_`, r5n), qB(n, `\\`, vV), qB(n, `・`, t5n);
  let r = KB(n, IV, Yxn, {
    [Nxn]: true
  });
  KB(r, IV, r);
  let i = KB(r, PV, Gxn, {
      [VB]: true
    }),
    a = KB(r, FV, Kxn, {
      [HB]: true
    }),
    o = KB(n, PV, JB, {
      [Pxn]: true
    });
  KB(o, IV, i), KB(o, PV, o), KB(i, IV, i), KB(i, PV, i);
  let s = KB(n, FV, Wxn, {
    [Fxn]: true
  });
  KB(s, PV), KB(s, IV, a), KB(s, FV, s), KB(a, IV, a), KB(a, PV), KB(a, FV, a);
  let c = qB(n, l5n, Zxn, {
      [Bxn]: true
    }),
    l = qB(n, c5n, Xxn, {
      [Bxn]: true
    }),
    u = KB(n, s5n, Xxn, {
      [Bxn]: true
    });
  qB(n, f5n, u), qB(l, l5n, c), qB(l, f5n, u), KB(l, s5n, u), qB(u, c5n), qB(u, l5n), KB(u, s5n, u), qB(u, f5n, u);
  let d = KB(n, o5n, i5n, {
    [Lxn]: true
  });
  qB(d, `#`), KB(d, o5n, d), qB(d, u5n, d);
  let f = qB(d, d5n);
  qB(f, `#`), KB(f, o5n, d);
  let p = [[PV, o], [IV, i]],
    m = [[PV, null], [FV, s], [IV, a]];
  for (let e = 0; e < p5n.length; e++) LV(n, p5n[e], qxn, JB, p);
  for (let e = 0; e < m5n.length; e++) LV(n, m5n[e], Jxn, Wxn, m);
  UB(qxn, {
    tld: true,
    ascii: true
  }, t), UB(Jxn, {
    utld: true,
    alpha: true
  }, t), LV(n, `file`, XB, JB, p), LV(n, `mailto`, XB, JB, p), LV(n, `http`, ZB, JB, p), LV(n, `https`, ZB, JB, p), LV(n, `ftp`, ZB, JB, p), LV(n, `ftps`, ZB, JB, p), UB(XB, {
    scheme: true,
    ascii: true
  }, t), UB(ZB, {
    slashscheme: true,
    ascii: true
  }, t), e = e.sort((e, t) => e[0] > t[0] ? 1 : -1);
  for (let t = 0; t < e.length; t++) {
    let r = e[t][0],
      i = e[t][1] ? {
        [Rxn]: true
      } : {
        [zxn]: true
      };
    r.indexOf(`-`) >= 0 ? i[Ixn] = true : PV.test(r) ? IV.test(r) ? i[VB] = true : i[Pxn] = true : i[Nxn] = true, Uxn(n, r, r, i);
  }
  return Uxn(n, `localhost`, YB, {
    ascii: true
  }), n.jd = new WB(NV), {
    start: n,
    tokens: Object.assign({
      groups: t
    }, a5n)
  };
}

function g5n(e, t) {
  let n = _5n(t.replace(/[A-Z]/g, e => e.toLowerCase())),
    r = n.length,
    i = [],
    a = 0,
    o = 0;
  for (; o < r;) {
    let s = e,
      c = null,
      l = 0,
      u = null,
      d = -1,
      f = -1;
    for (; o < r && (c = s.go(n[o]));) s = c, s.accepts() ? (d = 0, f = 0, u = s) : d >= 0 && (d += n[o].length, f++), l += n[o].length, a += n[o].length, o++;
    a -= d, o -= f, l -= d, i.push({
      t: u.t,
      v: t.slice(a - l, a),
      s: a - l,
      e: a
    });
  }
  return i;
}

function _5n(e) {
  let t = [],
    n = e.length,
    r = 0;
  for (; r < n;) {
    let i = e.charCodeAt(r),
      a,
      o = i < 55296 || i > 56319 || r + 1 === n || (a = e.charCodeAt(r + 1)) < 56320 || a > 57343 ? e[r] : e.slice(r, r + 2);
    t.push(o), r += o.length;
  }
  return t;
}

function LV(e, t, n, r, i) {
  let a,
    o = t.length;
  for (let n = 0; n < o - 1; n++) {
    let o = t[n];
    e.j[o] ? a = e.j[o] : (a = new WB(r), a.jr = i.slice(), e.j[o] = a), e = a;
  }
  return a = new WB(n), a.jr = i.slice(), e.j[t[o - 1]] = a, a;
}

function v5n(e) {
  let t = [],
    n = [],
    r = 0;
  for (; r < e.length;) {
    let i = 0;
    for (; `0123456789`.indexOf(e[r + i]) >= 0;) i++;
    if (i > 0) {
      t.push(n.join(``));
      for (let t = parseInt(e.substring(r, r + i), 10); t > 0; t--) n.pop();
      r += i;
    } else n.push(e[r]), r++;
  }
  return t;
}

var RV = {
  defaultProtocol: `http`,
  events: null,
  format: b5n,
  formatHref: b5n,
  nl2br: false,
  tagName: `a`,
  target: null,
  rel: null,
  validate: true,
  truncate: 1 / 0,
  className: null,
  attributes: null,
  ignoreTags: [],
  render: null
};
function y5n(e, t = null) {
  let n = Object.assign({}, RV);
  e && (n = Object.assign(n, e instanceof y5n ? e.o : e));
  let r = n.ignoreTags,
    i = [];
  for (let e = 0; e < r.length; e++) i.push(r[e].toUpperCase());
  this.o = n, t && (this.defaultRender = t), this.ignoreTags = i;
}

y5n.prototype = {
  o: RV,
  ignoreTags: [],
  defaultRender(e) {
    return e;
  },
  check(e) {
    return this.get(`validate`, e.toString(), e);
  },
  get(e, t, n) {
    let r = t != null,
      i = this.o[e];
    return i && (typeof i == `object` ? (i = n.t in i ? i[n.t] : RV[e], typeof i == `function` && r && (i = i(t, n))) : typeof i == `function` && r && (i = i(t, n.t, n)), i);
  },
  getObj(e, t, n) {
    let r = this.o[e];
    return typeof r == `function` && t != null && (r = r(t, n.t, n)), r;
  },
  render(e) {
    let t = e.render(this);
    return (this.get(`render`, null, e) || this.defaultRender)(t, e.t, e);
  }
};
function b5n(e) {
  return e;
}

function x5n(e, t) {
  this.t = `token`, this.v = e, this.tk = t;
}

x5n.prototype = {
  isLink: false,
  toString() {
    return this.v;
  },
  toHref(e) {
    return this.toString();
  },
  toFormattedString(e) {
    let t = this.toString(),
      n = e.get(`truncate`, t, this),
      r = e.get(`format`, t, this);
    return n && r.length > n ? r.substring(0, n) + `…` : r;
  },
  toFormattedHref(e) {
    return e.get(`formatHref`, this.toHref(e.get(`defaultProtocol`)), this);
  },
  startIndex() {
    return this.tk[0].s;
  },
  endIndex() {
    return this.tk[this.tk.length - 1].e;
  },
  toObject(e = RV.defaultProtocol) {
    return {
      type: this.t,
      value: this.toString(),
      isLink: this.isLink,
      href: this.toHref(e),
      start: this.startIndex(),
      end: this.endIndex()
    };
  },
  toFormattedObject(e) {
    return {
      type: this.t,
      value: this.toFormattedString(e),
      isLink: this.isLink,
      href: this.toFormattedHref(e),
      start: this.startIndex(),
      end: this.endIndex()
    };
  },
  validate(e) {
    return e.get(`validate`, this.toString(), this);
  },
  render(e) {
    let t = this,
      n = this.toHref(e.get(`defaultProtocol`)),
      r = e.get(`formatHref`, n, this),
      i = e.get(`tagName`, n, t),
      a = this.toFormattedString(e),
      o = {},
      s = e.get(`className`, n, t),
      c = e.get(`target`, n, t),
      l = e.get(`rel`, n, t),
      u = e.getObj(`attributes`, n, t),
      d = e.getObj(`events`, n, t);
    return o.href = r, s && (o.class = s), c && (o.target = c), l && (o.rel = l), u && Object.assign(o, u), {
      tagName: i,
      attributes: o,
      content: a,
      eventListeners: d
    };
  }
};
function zV(e, t) {
  class n extends x5n {
    constructor(t, n) {
      super(t, n), this.t = e;
    }
  }
  for (let e in t) n.prototype[e] = t[e];
  return n.t = e, n;
}

var S5n = zV(`email`, {
  isLink: true,
  toHref() {
    return `mailto:` + this.toString();
  }
});
var C5n = zV(`text`);
var w5n = zV(`nl`);
var BV = zV(`url`, {
  isLink: true,
  toHref(e = RV.defaultProtocol) {
    return this.hasProtocol() ? this.v : `${e}://${this.v}`;
  },
  hasProtocol() {
    let e = this.tk;
    return e.length >= 2 && e[0].t !== YB && e[1].t === xV;
  }
});
var VV = e => new WB(e);
function T5n({
  groups: e
}) {
  let t = e.domain.concat([mV, gV, _V, vV, yV, bV, SV, wV, TV, Yxn, EV, DV, OV, kV, jV, NV, MV, r5n]),
    n = [hV, xV, Qxn, CV, $xn, EV, AV, e5n, n5n, iV, aV, QB, $B, tV, eV, nV, rV, oV, sV, cV, lV, uV, dV, fV, pV],
    r = [mV, hV, gV, vV, yV, bV, SV, wV, TV, QB, $B, EV, DV, OV, kV, AV, jV, NV, MV, r5n],
    i = VV(),
    a = qB(i, MV);
  GB(a, r, a), GB(a, e.domain, a);
  let o = VV(),
    s = VV(),
    c = VV();
  GB(i, e.domain, o), GB(i, e.scheme, s), GB(i, e.slashscheme, c), GB(o, r, a), GB(o, e.domain, o);
  let l = qB(o, _V);
  qB(a, _V, l), qB(s, _V, l), qB(c, _V, l);
  let u = qB(a, CV);
  GB(u, r, a), GB(u, e.domain, a);
  let d = VV();
  GB(l, e.domain, d), GB(d, e.domain, d);
  let f = qB(d, CV);
  GB(f, e.domain, d);
  let p = VV(S5n);
  GB(f, e.tld, p), GB(f, e.utld, p), qB(l, YB, p);
  let m = qB(d, TV);
  qB(m, TV, m), GB(m, e.domain, d), GB(p, e.domain, d), qB(p, CV, f), qB(p, TV, m);
  let h = qB(o, TV),
    g = qB(o, CV);
  qB(h, TV, h), GB(h, e.domain, o), GB(g, r, a), GB(g, e.domain, o);
  let _ = VV(BV);
  GB(g, e.tld, _), GB(g, e.utld, _), GB(_, e.domain, o), GB(_, r, a), qB(_, CV, g), qB(_, TV, h), qB(_, _V, l);
  let v = qB(_, xV),
    y = VV(BV);
  GB(v, e.numeric, y);
  let b = VV(BV),
    x = VV();
  GB(b, t, b), GB(b, n, x), GB(x, t, b), GB(x, n, x), qB(_, jV, b), qB(y, jV, b);
  let S = qB(s, xV),
    C = qB(qB(qB(c, xV), jV), jV);
  GB(s, e.domain, o), qB(s, CV, g), qB(s, TV, h), GB(c, e.domain, o), qB(c, CV, g), qB(c, TV, h), GB(S, e.domain, b), qB(S, jV, b), qB(S, AV, b), GB(C, e.domain, b), GB(C, t, b), qB(C, jV, b);
  let w = [[QB, $B], [eV, tV], [nV, rV], [iV, aV], [oV, sV], [cV, lV], [uV, dV], [fV, pV]];
  for (let e = 0; e < w.length; e++) {
    let [r, i] = w[e],
      a = qB(b, r);
    qB(x, r, a);
    let o = VV(BV);
    GB(a, t, o);
    let s = VV();
    GB(a, n, s), qB(a, i, b), GB(o, t, o), GB(o, n, s), GB(s, t, o), GB(s, n, s), qB(o, i, b), qB(s, i, b);
  }
  return qB(i, YB, _), qB(i, Zxn, w5n), {
    start: i,
    tokens: a5n
  };
}

function E5n(e, t, n) {
  let r = n.length,
    i = 0,
    a = [],
    o = [];
  for (; i < r;) {
    let s = e,
      c = null,
      l = null,
      u = 0,
      d = null,
      f = -1;
    for (; i < r && !(c = s.go(n[i].t));) o.push(n[i++]);
    for (; i < r && (l = c || s.go(n[i].t));) c = null, s = l, s.accepts() ? (f = 0, d = s) : f >= 0 && f++, i++, u++;
    if (f < 0) i -= u, i < r && (o.push(n[i]), i++);else {
      o.length > 0 && (a.push(D5n(C5n, t, o)), o = []), i -= f, u -= f;
      let e = d.t,
        r = n.slice(i - u, i);
      a.push(D5n(e, t, r));
    }
  }
  return o.length > 0 && a.push(D5n(C5n, t, o)), a;
}

function D5n(e, t, n) {
  let r = n[0].s,
    i = n[n.length - 1].e;
  return new e(t.slice(r, i), n);
}

var HV = {
  scanner: null,
  parser: null,
  tokenQueue: [],
  pluginQueue: [],
  customSchemes: [],
  initialized: false
};
function O5n() {
  HV.scanner = h5n(HV.customSchemes);
  for (let e = 0; e < HV.tokenQueue.length; e++) HV.tokenQueue[e][1]({
    scanner: HV.scanner
  });
  HV.parser = T5n(HV.scanner.tokens);
  for (let e = 0; e < HV.pluginQueue.length; e++) HV.pluginQueue[e][1]({
    scanner: HV.scanner,
    parser: HV.parser
  });
  return HV.initialized = true, HV;
}

function k5n(e) {
  return HV.initialized || O5n(), E5n(HV.parser.start, e, g5n(HV.scanner.start, e));
}

k5n.scan = g5n;
function A5n(e, t = null, n = null) {
  if (t && typeof t == `object`) {
    if (n) throw Error(`linkifyjs: Invalid link type ${t}; must be a string`);
    n = t, t = null;
  }
  let r = new y5n(n),
    i = k5n(e),
    a = [];
  for (let e = 0; e < i.length; e++) {
    let n = i[e];
    n.isLink && (!t || n.t === t) && r.check(n) && a.push(n.toFormattedObject(r));
  }
  return a;
}

function j5n(e) {
  platform.isBrowser ? window.open(e, `_blank`, `noopener,noreferrer`) : IpcSingleton.getIPC().notify(`open-external-url`, {
    url: e
  });
}

function M5n(e, t) {
  let {
      scenegraph: n
    } = t,
    r = n.beginUpdate();
  if (!r) return;
  let i;
  try {
    let a = n.findEmptySpaceOnCanvas(t.activePage, Jw, Yw, 40, `right`);
    i = n.createAndInsertNode(r, void 0, `browser`, lb(`browser`, {
      name: new URL(e).hostname,
      x: a.x,
      y: a.y,
      width: Jw,
      height: Yw,
      url: e
    }), a.parent), n.commitBlock(r, {
      undo: true
    });
  } catch (e) {
    n.rollbackBlock(r), Mu(e), Qj.error(j4().formatMessage({
      id: `agent.chatLinks.openFailed`,
      defaultMessage: `Could not open link on canvas`
    }));
    return;
  }
  t.selectionManager.selectNode(i), t.camera.ensureVisible(i.getWorldBounds(), {
    animate: true
  });
}

function N5n(e) {
  return A5n(e, `url`, {
    defaultProtocol: `https`
  }).filter(({
    href: e
  }) => /^https?:/.test(e));
}

function P5n(e, t) {
  let n = [];
  return e.forEach((e, r) => {
    if (!e.isText || !e.text) return;
    let i = t + 1 + r;
    for (let t of N5n(e.text)) n.push(Kz.inline(i + t.start, i + t.end, {
      nodeName: `a`,
      href: t.href,
      target: `_blank`,
      rel: `noopener noreferrer`,
      title: `${platform.cmdKey}-click to open ${t.href}`,
      class: `text-blue-500 underline underline-offset-2 dark:text-blue-400`
    }));
  }), n;
}

function F5n(e) {
  let t = [];
  return e.descendants((e, n) => !e.isTextblock || (t.push(...P5n(e, n)), false)), Yz.create(e, t);
}

function I5n(e, t) {
  let {
      doc: n,
      mapping: r
    } = e,
    i = new Map();
  r.maps.forEach((e, t) => {
    let a = r.slice(t + 1);
    e.forEach((e, t, r, o) => {
      let s = Math.max(0, a.map(r, -1) - 1),
        c = Math.min(n.content.size, a.map(o, 1) + 1);
      n.nodesBetween(s, c, (e, t) => !e.isTextblock || (i.set(t, e), false));
    });
  });
  let a = t.map(r, n);
  for (let [e, t] of i) a = a.remove(a.find(e + 1, e + t.nodeSize - 1)), a = a.add(n, P5n(t, e));
  return a;
}

var L5n = wB.create({
  name: `promptLinks`,
  addProseMirrorPlugins() {
    return [new YR({
      state: {
        init: (e, t) => F5n(t.doc),
        apply: (e, t) => e.docChanged ? I5n(e, t) : t
      },
      props: {
        decorations(e) {
          return this.getState(e);
        },
        handleClick: (e, t, n) => {
          if (n.button !== 0 || !n.metaKey && !n.ctrlKey) return false;
          let r = n.target instanceof Element ? n.target.closest(`a`) : void 0;
          if (!r || !e.dom.contains(r)) return false;
          let i = r.getAttribute(`href`);
          return i ? (n.preventDefault(), n.stopPropagation(), j5n(i), true) : false;
        }
      }
    })];
  }
});
function R5n(e) {
  return () => {
    let t = new Event(`closeautofocus`, {
      cancelable: true
    });
    return e(t), !t.defaultPrevented;
  };
}

var HintContext = (0, React.createContext)(true);

export { Axn, BB, Cxn, Dxn, Exn, HintContext, L5n, M5n, MemoEditorContent, N5n, NodeViewWrapper, Oxn, R5n, Txn, j5n, oxn, vxn, wxn };
