import { $et, A5, F5, I5, Net, Qet, R5, Tet, Xet, Yet, Zet, d3, defineExports, ett, qet, wet, zet } from "../runtime.js";

function rtt(e, t) {
  t = t === void 0 ? {} : t;
  var n = {},
    r = t.grammarSource,
    i = {
      start: Ql
    },
    a = Ql,
    o = `attribute`,
    s = `varying`,
    c = `const`,
    l = `bool`,
    u = `float`,
    d = `double`,
    f = `int`,
    p = `uint`,
    m = `break`,
    h = `continue`,
    g = `do`,
    _ = `else`,
    v = `for`,
    y = `if`,
    b = `discard`,
    x = `return`,
    S = `switch`,
    C = `case`,
    w = `default`,
    T = `subroutine`,
    E = `bvec2`,
    D = `bvec3`,
    O = `bvec4`,
    k = `ivec2`,
    A = `ivec3`,
    j = `ivec4`,
    M = `uvec2`,
    N = `uvec3`,
    P = `uvec4`,
    F = `vec2`,
    I = `vec3`,
    L = `vec4`,
    ee = `mat2`,
    te = `mat3`,
    R = `mat4`,
    ne = `centroid`,
    re = `in`,
    ie = `out`,
    ae = `inout`,
    oe = `uniform`,
    se = `patch`,
    ce = `sample`,
    le = `buffer`,
    ue = `shared`,
    de = `coherent`,
    fe = `volatile`,
    pe = `restrict`,
    me = `readonly`,
    he = `writeonly`,
    ge = `dvec2`,
    _e = `dvec3`,
    ve = `dvec4`,
    ye = `dmat2`,
    be = `dmat3`,
    xe = `dmat4`,
    Se = `noperspective`,
    Ce = `flat`,
    we = `smooth`,
    Te = `layout`,
    Ee = `mat2x2`,
    De = `mat2x3`,
    Oe = `mat2x4`,
    ke = `mat3x2`,
    Ae = `mat3x3`,
    je = `mat3x4`,
    Me = `mat4x2`,
    Ne = `mat4x3`,
    Pe = `mat4x4`,
    Fe = `dmat2x2`,
    Ie = `dmat2x3`,
    Le = `dmat2x4`,
    Re = `dmat3x2`,
    ze = `dmat3x3`,
    Be = `dmat3x4`,
    Ve = `dmat4x2`,
    He = `dmat4x3`,
    Ue = `dmat4x4`,
    We = `atomic_uint`,
    Ge = `sampler1D`,
    Ke = `sampler2D`,
    qe = `sampler3D`,
    Je = `samplerCube`,
    Ye = `sampler1DShadow`,
    Xe = `sampler2DShadow`,
    Ze = `samplerCubeShadow`,
    Qe = `sampler1DArray`,
    $e = `sampler2DArray`,
    et = `sampler1DArrayShadow`,
    tt = `sampler2DArrayShadow`,
    nt = `isampler1D`,
    rt = `isampler2D`,
    it = `isampler3D`,
    at = `isamplerCube`,
    ot = `isampler1Darray`,
    st = `isampler2DArray`,
    ct = `usampler1D`,
    lt = `usampler2D`,
    ut = `usampler3D`,
    dt = `usamplerCube`,
    ft = `usampler1DArray`,
    pt = `usampler2DArray`,
    mt = `sampler2DRect`,
    ht = `sampler2DRectShadow`,
    gt = `isampler2DRect`,
    _t = `usampler2DRect`,
    vt = `samplerBuffer`,
    yt = `isamplerBuffer`,
    bt = `usamplerBuffer`,
    xt = `samplerCubeArray`,
    St = `samplerCubeArrayShadow`,
    Ct = `isamplerCubeArray`,
    wt = `usamplerCubeArray`,
    Tt = `sampler2DMS`,
    Et = `isampler2DMS`,
    Dt = `usampler2DMS`,
    Ot = `sampler2DMSArray`,
    kt = `isampler2DMSArray`,
    At = `usampler2DMSArray`,
    jt = `image1D`,
    Mt = `iimage1D`,
    Nt = `uimage1D`,
    Pt = `image2D`,
    Ft = `iimage2D`,
    It = `uimage2D`,
    Lt = `image3D`,
    Rt = `iimage3D`,
    zt = `uimage3D`,
    Bt = `image2DRect`,
    Vt = `iimage2DRect`,
    Ht = `uimage2DRect`,
    Ut = `imageCube`,
    Wt = `iimageCube`,
    Gt = `uimageCube`,
    Kt = `imageBuffer`,
    qt = `iimageBuffer`,
    Jt = `uimageBuffer`,
    Yt = `image1DArray`,
    Xt = `iimage1DArray`,
    Zt = `uimage1DArray`,
    Qt = `image2DArray`,
    $t = `iimage2DArray`,
    en = `uimage2DArray`,
    tn = `imageCubeArray`,
    nn = `iimageCubeArray`,
    rn = `uimageCubeArray`,
    an = `image2DMS`,
    on = `iimage2DMS`,
    sn = `uimage2DMS`,
    cn = `image2DMArray`,
    ln = `iimage2DMSArray`,
    un = `uimage2DMSArray`,
    dn = `struct`,
    fn = `void`,
    pn = `while`,
    mn = `invariant`,
    hn = `precise`,
    gn = `highp`,
    _n = `mediump`,
    vn = `lowp`,
    yn = `precision`,
    bn = `true`,
    xn = `false`,
    Sn = `<<`,
    Cn = `>>`,
    z = `++`,
    wn = `--`,
    Tn = `<=`,
    En = `>=`,
    Dn = `==`,
    On = `!=`,
    kn = `&&`,
    An = `||`,
    jn = `^^`,
    Mn = `*=`,
    Nn = `/=`,
    Pn = `+=`,
    Fn = `%=`,
    In = `<<=`,
    Ln = `>>=`,
    Rn = `&=`,
    zn = `^=`,
    Bn = `|=`,
    Vn = `-=`,
    Hn = `(`,
    Un = `)`,
    Wn = `[`,
    Gn = `]`,
    Kn = `{`,
    qn = `}`,
    Jn = `.`,
    Yn = `,`,
    Xn = `:`,
    Zn = `=`,
    Qn = `;`,
    $n = `!`,
    er = `-`,
    tr = `~`,
    nr = `+`,
    rr = `*`,
    ir = `/`,
    ar = `%`,
    or = `<`,
    sr = `>`,
    cr = `|`,
    lr = `^`,
    ur = `&`,
    dr = `?`,
    fr = `0`,
    pr = `lf`,
    mr = `LF`,
    hr = `#`,
    gr = `//`,
    _r = `/*`,
    vr = `*/`,
    yr = /^[A-Za-z_]/,
    br = /^[A-Za-z_0-9]/,
    xr = /^[uU]/,
    Sr = /^[1-9]/,
    Cr = /^[0-7]/,
    wr = /^[xX]/,
    Tr = /^[0-9a-fA-F]/,
    Er = /^[0-9]/,
    Dr = /^[eE]/,
    Or = /^[+\-]/,
    kr = /^[fF]/,
    Ar = /^[^\n]/,
    jr = /^[ \t\n\r]/,
    Mr = Ul(`attribute`, false),
    Nr = Ul(`varying`, false),
    Pr = Ul(`const`, false),
    Fr = Ul(`bool`, false),
    Ir = Ul(`float`, false),
    Lr = Ul(`double`, false),
    Rr = Ul(`int`, false),
    zr = Ul(`uint`, false),
    Br = Ul(`break`, false),
    Vr = Ul(`continue`, false),
    Hr = Ul(`do`, false),
    Ur = Ul(`else`, false),
    Wr = Ul(`for`, false),
    Gr = Ul(`if`, false),
    Kr = Ul(`discard`, false),
    qr = Ul(`return`, false),
    Jr = Ul(`switch`, false),
    Yr = Ul(`case`, false),
    Xr = Ul(`default`, false),
    Zr = Ul(`subroutine`, false),
    Qr = Ul(`bvec2`, false),
    $r = Ul(`bvec3`, false),
    ei = Ul(`bvec4`, false),
    ti = Ul(`ivec2`, false),
    ni = Ul(`ivec3`, false),
    ri = Ul(`ivec4`, false),
    ii = Ul(`uvec2`, false),
    ai = Ul(`uvec3`, false),
    oi = Ul(`uvec4`, false),
    si = Ul(`vec2`, false),
    ci = Ul(`vec3`, false),
    li = Ul(`vec4`, false),
    ui = Ul(`mat2`, false),
    di = Ul(`mat3`, false),
    fi = Ul(`mat4`, false),
    pi = Ul(`centroid`, false),
    mi = Ul(`in`, false),
    hi = Ul(`out`, false),
    gi = Ul(`inout`, false),
    _i = Ul(`uniform`, false),
    vi = Ul(`patch`, false),
    yi = Ul(`sample`, false),
    bi = Ul(`buffer`, false),
    xi = Ul(`shared`, false),
    Si = Ul(`coherent`, false),
    Ci = Ul(`volatile`, false),
    wi = Ul(`restrict`, false),
    Ti = Ul(`readonly`, false),
    Ei = Ul(`writeonly`, false),
    Di = Ul(`dvec2`, false),
    Oi = Ul(`dvec3`, false),
    ki = Ul(`dvec4`, false),
    Ai = Ul(`dmat2`, false),
    ji = Ul(`dmat3`, false),
    Mi = Ul(`dmat4`, false),
    Ni = Ul(`noperspective`, false),
    Pi = Ul(`flat`, false),
    Fi = Ul(`smooth`, false),
    Ii = Ul(`layout`, false),
    Li = Ul(`mat2x2`, false),
    Ri = Ul(`mat2x3`, false),
    zi = Ul(`mat2x4`, false),
    Bi = Ul(`mat3x2`, false),
    Vi = Ul(`mat3x3`, false),
    Hi = Ul(`mat3x4`, false),
    Ui = Ul(`mat4x2`, false),
    Wi = Ul(`mat4x3`, false),
    Gi = Ul(`mat4x4`, false),
    Ki = Ul(`dmat2x2`, false),
    qi = Ul(`dmat2x3`, false),
    Ji = Ul(`dmat2x4`, false),
    Yi = Ul(`dmat3x2`, false),
    Xi = Ul(`dmat3x3`, false),
    Zi = Ul(`dmat3x4`, false),
    Qi = Ul(`dmat4x2`, false),
    $i = Ul(`dmat4x3`, false),
    ea = Ul(`dmat4x4`, false),
    ta = Ul(`atomic_uint`, false),
    na = Ul(`sampler1D`, false),
    ra = Ul(`sampler2D`, false),
    ia = Ul(`sampler3D`, false),
    aa = Ul(`samplerCube`, false),
    oa = Ul(`sampler1DShadow`, false),
    sa = Ul(`sampler2DShadow`, false),
    ca = Ul(`samplerCubeShadow`, false),
    la = Ul(`sampler1DArray`, false),
    ua = Ul(`sampler2DArray`, false),
    da = Ul(`sampler1DArrayShadow`, false),
    fa = Ul(`sampler2DArrayShadow`, false),
    pa = Ul(`isampler1D`, false),
    ma = Ul(`isampler2D`, false),
    ha = Ul(`isampler3D`, false),
    ga = Ul(`isamplerCube`, false),
    _a = Ul(`isampler1Darray`, false),
    va = Ul(`isampler2DArray`, false),
    ya = Ul(`usampler1D`, false),
    ba = Ul(`usampler2D`, false),
    xa = Ul(`usampler3D`, false),
    Sa = Ul(`usamplerCube`, false),
    Ca = Ul(`usampler1DArray`, false),
    wa = Ul(`usampler2DArray`, false),
    Ta = Ul(`sampler2DRect`, false),
    Ea = Ul(`sampler2DRectShadow`, false),
    Da = Ul(`isampler2DRect`, false),
    Oa = Ul(`usampler2DRect`, false),
    ka = Ul(`samplerBuffer`, false),
    Aa = Ul(`isamplerBuffer`, false),
    ja = Ul(`usamplerBuffer`, false),
    Ma = Ul(`samplerCubeArray`, false),
    Na = Ul(`samplerCubeArrayShadow`, false),
    Pa = Ul(`isamplerCubeArray`, false),
    Fa = Ul(`usamplerCubeArray`, false),
    Ia = Ul(`sampler2DMS`, false),
    La = Ul(`isampler2DMS`, false),
    Ra = Ul(`usampler2DMS`, false),
    za = Ul(`sampler2DMSArray`, false),
    Ba = Ul(`isampler2DMSArray`, false),
    Va = Ul(`usampler2DMSArray`, false),
    Ha = Ul(`image1D`, false),
    Ua = Ul(`iimage1D`, false),
    Wa = Ul(`uimage1D`, false),
    Ga = Ul(`image2D`, false),
    Ka = Ul(`iimage2D`, false),
    qa = Ul(`uimage2D`, false),
    Ja = Ul(`image3D`, false),
    Ya = Ul(`iimage3D`, false),
    Xa = Ul(`uimage3D`, false),
    Za = Ul(`image2DRect`, false),
    Qa = Ul(`iimage2DRect`, false),
    $a = Ul(`uimage2DRect`, false),
    eo = Ul(`imageCube`, false),
    to = Ul(`iimageCube`, false),
    no = Ul(`uimageCube`, false),
    ro = Ul(`imageBuffer`, false),
    io = Ul(`iimageBuffer`, false),
    ao = Ul(`uimageBuffer`, false),
    oo = Ul(`image1DArray`, false),
    so = Ul(`iimage1DArray`, false),
    co = Ul(`uimage1DArray`, false),
    lo = Ul(`image2DArray`, false),
    uo = Ul(`iimage2DArray`, false),
    fo = Ul(`uimage2DArray`, false),
    po = Ul(`imageCubeArray`, false),
    mo = Ul(`iimageCubeArray`, false),
    ho = Ul(`uimageCubeArray`, false),
    go = Ul(`image2DMS`, false),
    _o = Ul(`iimage2DMS`, false),
    vo = Ul(`uimage2DMS`, false),
    yo = Ul(`image2DMArray`, false),
    bo = Ul(`iimage2DMSArray`, false),
    xo = Ul(`uimage2DMSArray`, false),
    So = Ul(`struct`, false),
    Co = Ul(`void`, false),
    wo = Ul(`while`, false),
    To = Ul(`invariant`, false),
    eee = Ul(`precise`, false),
    Eo = Ul(`highp`, false),
    Do = Ul(`mediump`, false),
    Oo = Ul(`lowp`, false),
    ko = Ul(`precision`, false),
    Ao = Ul(`true`, false),
    jo = Ul(`false`, false),
    Mo = ql(`keyword`),
    No = Ul(`<<`, false),
    Po = Ul(`>>`, false),
    Fo = Ul(`++`, false),
    Io = Ul(`--`, false),
    Lo = Ul(`<=`, false),
    Ro = Ul(`>=`, false),
    zo = Ul(`==`, false),
    Bo = Ul(`!=`, false),
    Vo = Ul(`&&`, false),
    Ho = Ul(`||`, false),
    Uo = Ul(`^^`, false),
    Wo = Ul(`*=`, false),
    Go = Ul(`/=`, false),
    Ko = Ul(`+=`, false),
    qo = Ul(`%=`, false),
    Jo = Ul(`<<=`, false),
    Yo = Ul(`>>=`, false),
    Xo = Ul(`&=`, false),
    Zo = Ul(`^=`, false),
    Qo = Ul(`|=`, false),
    $o = Ul(`-=`, false),
    es = Ul(`(`, false),
    ts = Ul(`)`, false),
    ns = Ul(`[`, false),
    rs = Ul(`]`, false),
    is = Ul(`{`, false),
    as = Ul(`}`, false),
    ss = Ul(`.`, false),
    cs = Ul(`,`, false),
    ls = Ul(`:`, false),
    us = Ul(`=`, false),
    ds = Ul(`;`, false),
    fs = Ul(`!`, false),
    ps = Ul(`-`, false),
    ms = Ul(`~`, false),
    hs = Ul(`+`, false),
    gs = Ul(`*`, false),
    _s = Ul(`/`, false),
    vs = Ul(`%`, false),
    ys = Ul(`<`, false),
    bs = Ul(`>`, false),
    xs = Ul(`|`, false),
    Ss = Ul(`^`, false),
    Cs = Ul(`&`, false),
    tee = Ul(`?`, false),
    ws = Wl([[`A`, `Z`], [`a`, `z`], `_`], false, false),
    Ts = Wl([[`A`, `Z`], [`a`, `z`], `_`, [`0`, `9`]], false, false),
    Es = Wl([`u`, `U`], false, false),
    Ds = Wl([[`1`, `9`]], false, false),
    Os = Ul(`0`, false),
    ks = Wl([[`0`, `7`]], false, false),
    nee = Wl([`x`, `X`], false, false),
    As = Wl([[`0`, `9`], [`a`, `f`], [`A`, `F`]], false, false),
    js = Wl([[`0`, `9`]], false, false),
    Ms = ql(`exponent`),
    Ns = Wl([`e`, `E`], false, false),
    Ps = Wl([`+`, `-`], false, false),
    Fs = Wl([`f`, `F`], false, false),
    Is = Ul(`lf`, false),
    Ls = Ul(`LF`, false),
    Rs = ql(`primary expression`),
    zs = ql(`unary expression`),
    Bs = ql(`equality expression`),
    Vs = ql(`and expression`),
    Hs = ql(`asignment`),
    Us = ql(`expression`),
    Ws = ql(`precision statement`),
    Gs = ql(`function prototype`),
    Ks = ql(`function header`),
    ree = ql(`function prototype scope`),
    qs = ql(`function header scope`),
    Js = ql(`function parameters`),
    Ys = ql(`parameter declaration`),
    Xs = ql(`single type qualifier`),
    Zs = ql(`interpolation qualifier`),
    Qs = ql(`storage qualifier`),
    $s = ql(`type specifier`),
    ec = ql(`array specifier`),
    tc = ql(`precision qualifier`),
    nc = ql(`struct specifier`),
    rc = ql(`iteration statement`),
    ic = ql(`jump statement`),
    ac = ql(`prepocessor`),
    oc = Ul(`#`, false),
    sc = Wl([`
`], true, false),
    cc = ql(`whitespace`),
    lc = Ul(`//`, false),
    uc = Ul(`/*`, false),
    dc = Ul(`*/`, false),
    fc = Gl(),
    pc = Wl([` `, `	`, `
`, `\r`], false, false),
    mc = function (e, t) {
      return zm(Nm.scope, Pm()?.end), Fm(`program`, {
        wsStart: e,
        program: t,
        scopes: Nm.scopes
      });
    },
    hc = function (e, t) {
      return Fm(`keyword`, {
        token: e,
        whitespace: t
      });
    },
    gc = function (e, t) {
      return Fm(`float_constant`, {
        token: e,
        whitespace: t
      });
    },
    _c = function (e, t) {
      return Fm(`double_constant`, {
        token: e,
        whitespace: t
      });
    },
    vc = function (e, t) {
      return Fm(`int_constant`, {
        token: e,
        whitespace: t
      });
    },
    yc = function (e, t) {
      return Fm(`uint_constant`, {
        token: e,
        whitespace: t
      });
    },
    bc = function (e, t) {
      return Fm(`bool_constant`, {
        token: e,
        whitespace: t
      });
    },
    xc = function (e, t) {
      return Fm(`literal`, {
        literal: e,
        whitespace: t
      });
    },
    Sc = function (e, t) {
      return Fm(`identifier`, {
        identifier: e,
        whitespace: t
      });
    },
    Cc = function (e, t) {
      return Fm(`type_name`, {
        identifier: e,
        whitespace: t
      });
    },
    wc = function (e, t, n) {
      return Fm(`group`, {
        lp: e,
        expression: t,
        rp: n
      });
    },
    Tc = function (e) {
      let {
        identifier: t
      } = e;
      return Vm(Nm.scope, t, e), e;
    },
    Ec = function (e) {
      return e.flat().reduceRight((e, t) => e ? Fm(`postfix`, {
        expression: t,
        postfix: e
      }) : t);
    },
    Dc = function (e, t, n) {
      return Fm(`quantifier`, {
        lb: e,
        expression: t,
        rb: n
      });
    },
    Oc = function (e, t) {
      return Fm(`field_selection`, {
        dot: e,
        selection: t
      });
    },
    kc = function (e, t, n) {
      let r = e.partial,
        {
          identifier: i
        } = r,
        a = i.type === `postfix` ? i.expression.identifier ? i.expression.identifier.specifier : i.expression.specifier : i.specifier,
        o = a.identifier,
        s = Fm(`function_call`, {
          ...r,
          args: t || [],
          rp: n
        }),
        c = qet(Nm.scope, o),
        l = Zet.has(o),
        u = zet(Nm.scope, o);
      if (o && (u || a.type !== `type_name` || c && !l || (a = Fm(`identifier`, {
        identifier: a.identifier,
        whitespace: a.whitespace
      }), s.identifier.type === `postfix` ? s.identifier.expression.identifier = a : s.identifier = a), c || !l)) {
        if (u) {
          if (i.type === `type_specifier`) dte(Nm.scope, o, i.specifier);else throw Error(`Unknown function call identifier type ${i.type}. Please file a bug against @shaderfrog/glsl-parser and incldue your source grammar.`);
        } else lte(Nm.scope, o, s);
      }
      return s;
    },
    Ac = function (e) {
      return [e];
    },
    jc = function (e, t) {
      return [e, ...t.flat()];
    },
    Mc = function (e, t, n) {
      return F5({
        head: [e, t],
        lp: n
      });
    },
    Nc = function (e) {
      return F5({
        lp: e.partial.lp,
        identifier: [e.partial.head].flat().reduceRight((e, t) => e ? Fm(`postfix`, {
          expression: t,
          postfix: e
        }) : t)
      });
    },
    Pc = function (e, t, n, r) {
      return Fm(`function_call`, {
        identifier: e,
        lp: t,
        args: n,
        rp: r
      });
    },
    Fc = function (e, t) {
      return Fm(`unary`, {
        operator: e,
        expression: t
      });
    },
    Ic = function (e, t) {
      return Xet(e, t);
    },
    Lc = function (e, t, n, r, i) {
      return {
        question: t,
        left: n,
        right: i,
        colon: r
      };
    },
    iee = function (e, t) {
      return t ? Fm(`ternary`, {
        expression: e,
        ...t
      }) : e;
    },
    Rc = function (e, t, n) {
      return Fm(`assignment`, {
        left: e,
        operator: t,
        right: n
      });
    },
    zc = function (e) {
      return Fm(`declaration_statement`, {
        declaration: e.partial.node,
        semi: e.partial.semi
      });
    },
    Bc = function (e, t, n, r) {
      return F5({
        node: Fm(`qualifier_declarator`, {
          qualifiers: e,
          declarations: I5([t, ...n.map(e => e[1])]),
          commas: n.map(e => e[0])
        }),
        semi: r
      });
    },
    Vc = function (e, t, n, r, i, a, o) {
      let s = Fm(`interface_declarator`, {
        qualifiers: e,
        interface_type: t,
        lp: n,
        declarations: r,
        rp: i,
        identifier: a
      });
      return Hm(Nm.scope, [t.identifier, s]), F5({
        node: s,
        semi: o
      });
    },
    Hc = function (e, t, n, r) {
      return F5({
        node: Fm(`precision`, {
          prefix: e,
          qualifier: t,
          specifier: n
        }),
        semi: r
      });
    },
    Uc = function (e, t, n) {
      let r = (t?.parameters || []).filter(e => !!e.identifier).map(e => [e.identifier.identifier, e]);
      return Hm(Nm.scope, ...r), Fm(`function_prototype`, {
        header: e,
        ...t,
        rp: n
      });
    },
    Wc = function (e, t, n) {
      let r = Fm(`function_header`, {
        returnType: e,
        name: t,
        lp: n
      });
      return Nm.scope = Lm(Im(t.identifier, Nm.scope, n.location)), r;
    },
    Gc = function (e, t, n) {
      return Fm(`function_prototype`, {
        header: e,
        ...t,
        rp: n
      });
    },
    Kc = function (e, t, n) {
      return Fm(`function_header`, {
        returnType: e,
        name: t,
        lp: n
      });
    },
    qc = function (e, t) {
      return {
        parameters: [e, ...t.map(e => e[1])],
        commas: t.map(e => e[0])
      };
    },
    Jc = function (e, t, n) {
      return Fm(`parameter_declaration`, {
        qualifier: e,
        specifier: t,
        identifier: n?.[0],
        quantifier: n?.[1]
      });
    },
    Yc = function (e, t, n) {
      let r = [e.partial.declaration, ...t.map(e => e[1])].filter(e => !!e.identifier);
      return Bm(Nm.scope, e.partial.specified_type), Hm(Nm.scope, ...t.map(e => e[1]).map(e => [e.identifier.identifier, e])), F5({
        node: Fm(`declarator_list`, {
          specified_type: e.partial.specified_type,
          declarations: r,
          commas: t.map(e => e[0])
        }),
        semi: n
      });
    },
    Xc = function (e, t, n) {
      let [r, i] = n || [];
      return Fm(`declaration`, {
        identifier: e,
        quantifier: t,
        equal: r,
        initializer: i
      });
    },
    Zc = function (e, t) {
      let [n, r, i] = t || [],
        [a, o] = i || [];
      return n && Hm(Nm.scope, [n.identifier, n]), F5({
        declaration: Fm(`declaration`, {
          identifier: n,
          quantifier: r,
          equal: a,
          initializer: o
        }),
        specified_type: e
      });
    },
    Qc = function (e, t) {
      return Fm(`fully_specified_type`, {
        qualifiers: e,
        specifier: t
      });
    },
    $c = function (e, t, n, r) {
      return F5({
        qualifiers: [n, ...r.map(e => e[1])],
        commas: r.map(e => e[0])
      });
    },
    el = function (e, t, n, r) {
      return Fm(`layout_qualifier`, {
        layout: e,
        lp: t,
        ...n.partial,
        rp: r
      });
    },
    tl = function (e, t) {
      let [n, r] = t || [];
      return Fm(`layout_qualifier_id`, {
        identifier: e,
        operator: n,
        expression: r
      });
    },
    nl = function (e, t, n, r, i) {
      return F5({
        lp: t,
        type_names: [n, ...r.map(e => e[1])],
        commas: r.map(e => e[0]),
        rp: i
      });
    },
    rl = function (e, t) {
      return Fm(`subroutine_qualifier`, {
        subroutine: e,
        ...t?.partial
      });
    },
    il = function (e, t) {
      return Fm(`type_specifier`, {
        specifier: e,
        quantifier: t
      });
    },
    al = function (e, t, n) {
      return Fm(`array_specifier`, {
        lb: e,
        expression: t,
        rb: n
      });
    },
    ol = function (e) {
      return e;
    },
    sl = function (e, t, n, r, i) {
      let a = Fm(`struct`, {
        lb: n,
        declarations: r,
        rb: i,
        struct: e,
        typeName: t
      });
      return t && fte(Nm.scope, t.identifier, a.typeName), a;
    },
    cl = function (e, t) {
      return Bm(Nm.scope, e.specified_type), Fm(`struct_declaration`, {
        declaration: e,
        semi: t
      });
    },
    ll = function (e, t, n) {
      if (e) return Fm(`struct_declarator`, {
        specified_type: e,
        declarations: [t, ...n.map(e => e[1])],
        commas: n.map(e => e[0])
      });
    },
    ul = function (e, t) {
      return Fm(`quantified_identifier`, {
        identifier: e,
        quantifier: t
      });
    },
    dl = function (e, t, n, r, i) {
      return Fm(`initializer_list`, {
        lb: e,
        initializers: [t, ...n.map(e => e[1])],
        commas: I5(n.map(e => e[0]), r),
        rb: i
      });
    },
    fl = function (e) {
      return Nm.scope = Lm(Im(ett, Nm.scope)), e;
    },
    pl = function (e, t, n) {
      return zm(Nm.scope, n.location?.start), Nm.scope = Rm(Nm.scope), Fm(`compound_statement`, {
        lb: e,
        statements: (t || []).flat(),
        rb: n
      });
    },
    ml = function (e, t, n) {
      return Fm(`compound_statement`, {
        lb: e,
        statements: (t || []).flat(),
        rb: n
      });
    },
    hl = function (e, t) {
      return Fm(`expression_statement`, {
        expression: e,
        semi: t
      });
    },
    gl = function (e, t, n, r, i) {
      let [a, o] = i;
      return Fm(`if_statement`, {
        if: e,
        body: a,
        lp: t,
        condition: n,
        rp: r,
        ...(o && {
          else: o.flat()
        })
      });
    },
    _l = function (e, t, n, r, i, a, o) {
      return Fm(`switch_statement`, {
        switch: e,
        lp: t,
        expression: n,
        rp: r,
        lb: i,
        cases: pte(a),
        rb: o
      });
    },
    vl = function (e, t, n) {
      return F5(`case_label`, {
        case: e,
        test: t,
        colon: n
      });
    },
    yl = function (e, t) {
      return F5(`default_label`, {
        default: e,
        colon: t
      });
    },
    bl = function (e) {
      return Nm.scope = Lm(Im(`while`, Nm.scope)), e;
    },
    xl = function (e, t, n, r, i) {
      let a = i.rb ? i.rb.location?.start : i.location?.end;
      return zm(Nm.scope, a), Nm.scope = Rm(Nm.scope), Fm(`while_statement`, {
        while: e,
        lp: t,
        condition: n,
        rp: r,
        body: i
      });
    },
    Sl = function (e, t, n, r, i, a, o) {
      return Fm(`do_statement`, {
        do: e,
        body: t,
        while: n,
        lp: r,
        expression: i,
        rp: a,
        semi: o
      });
    },
    Cl = function (e) {
      return Nm.scope = Lm(Im(`for`, Nm.scope)), e;
    },
    wl = function (e, t, n, r, i, a, o, s) {
      let c = s.rb ? s.rb.location?.start : s.location?.end;
      return zm(Nm.scope, c), Nm.scope = Rm(Nm.scope), Fm(`for_statement`, {
        for: e,
        body: s,
        lp: t,
        init: n.expression || n.declaration,
        initSemi: n.semi,
        condition: r,
        conditionSemi: i,
        operation: a,
        rp: o
      });
    },
    Tl = function (e, t, n, r) {
      let i = Fm(`condition_expression`, {
        specified_type: e,
        identifier: t,
        operator: n,
        initializer: r
      });
      return Hm(Nm.scope, [t.identifier, i]), i;
    },
    El = function (e, t) {
      return Fm(`continue_statement`, {
        continue: e,
        semi: t
      });
    },
    Dl = function (e, t) {
      return Fm(`break_statement`, {
        break: e,
        semi: t
      });
    },
    Ol = function (e, t, n) {
      return Fm(`return_statement`, {
        return: e,
        expression: t,
        semi: n
      });
    },
    kl = function (e, t) {
      return Fm(`discard_statement`, {
        discard: e,
        semi: t
      });
    },
    Al = function (e, t) {
      return Fm(`preprocessor`, {
        line: e,
        _: t
      });
    },
    jl = function (e, t) {
      return (e.parameters || []).forEach(e => Bm(Nm.scope, e.specifier)), Bm(Nm.scope, e.header.returnType), cte(Nm.scope, e.header.name.identifier, e), Fm(`declaration_statement`, {
        declaration: e,
        semi: t
      });
    },
    Ml = function (e, t) {
      let n = Fm(`function`, {
        prototype: e,
        body: t
      });
      return zm(Nm.scope, t.rb.location?.start), Nm.scope = Rm(Nm.scope), (e.parameters || []).forEach(e => Bm(Nm.scope, e.specifier)), Bm(Nm.scope, e.header.returnType), ute(Nm.scope, e.header.name.identifier, n, n), n;
    },
    Nl = function (e, t) {
      return Yet(e, t);
    },
    Pl = function (e, t, n) {
      return I5(t, n);
    },
    Fl = function (e, t) {
      return I5(e, t.flat());
    },
    Il = function (e) {
      return e;
    },
    aee = function (e) {
      return e;
    },
    B = 0,
    V = 0,
    Ll = [{
      line: 1,
      column: 1
    }],
    Rl = 0,
    zl = [],
    H = 0,
    U = {},
    Bl;
  if (`startRule` in t) {
    if (!(t.startRule in i)) throw Error(`Can't start parsing from rule "` + t.startRule + `".`);
    a = i[t.startRule];
  }
  function Vl() {
    return e.substring(V, B);
  }
  function Hl() {
    return Yl(V, B);
  }
  function Ul(e, t) {
    return {
      type: `literal`,
      text: e,
      ignoreCase: t
    };
  }
  function Wl(e, t, n) {
    return {
      type: `class`,
      parts: e,
      inverted: t,
      ignoreCase: n
    };
  }
  function Gl() {
    return {
      type: `any`
    };
  }
  function Kl() {
    return {
      type: `end`
    };
  }
  function ql(e) {
    return {
      type: `other`,
      description: e
    };
  }
  function Jl(t) {
    var n = Ll[t],
      r;
    if (n) return n;
    for (r = t - 1; !Ll[r];) r--;
    for (n = Ll[r], n = {
      line: n.line,
      column: n.column
    }; r < t;) e.charCodeAt(r) === 10 ? (n.line++, n.column = 1) : n.column++, r++;
    return Ll[t] = n, n;
  }
  function Yl(e, t) {
    var n = Jl(e),
      i = Jl(t);
    return {
      source: r,
      start: {
        offset: e,
        line: n.line,
        column: n.column
      },
      end: {
        offset: t,
        line: i.line,
        column: i.column
      }
    };
  }
  function Xl(e) {
    B < Rl || (B > Rl && (Rl = B, zl = []), zl.push(e));
  }
  function Zl(e, t, n) {
    return new R5(R5.buildMessage(e, t), e, t, n);
  }
  function Ql() {
    var e,
      t,
      r,
      i = B * 306 + 0,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = Am(), r = nte(), r === n ? (B = e, e = n) : (V = e, e = mc(t, r)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function $l() {
    var t,
      r,
      i,
      a = B * 306 + 1,
      s = U[a];
    return s ? (B = s.nextPos, s.result) : (t = B, e.substr(B, 9) === o ? (r = o, B += 9) : (r = n, H === 0 && Xl(Mr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function eu() {
    var t,
      r,
      i,
      a = B * 306 + 2,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === s ? (r = s, B += 7) : (r = n, H === 0 && Xl(Nr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function tu() {
    var t,
      r,
      i,
      a = B * 306 + 3,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === c ? (r = c, B += 5) : (r = n, H === 0 && Xl(Pr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function nu() {
    var t,
      r,
      i,
      a = B * 306 + 4,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === l ? (r = l, B += 4) : (r = n, H === 0 && Xl(Fr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ru() {
    var t,
      r,
      i,
      a = B * 306 + 5,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === u ? (r = u, B += 5) : (r = n, H === 0 && Xl(Ir)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function iu() {
    var t,
      r,
      i,
      a = B * 306 + 6,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === d ? (r = d, B += 6) : (r = n, H === 0 && Xl(Lr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function au() {
    var t,
      r,
      i,
      a = B * 306 + 7,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 3) === f ? (r = f, B += 3) : (r = n, H === 0 && Xl(Rr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ou() {
    var t,
      r,
      i,
      a = B * 306 + 8,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === p ? (r = p, B += 4) : (r = n, H === 0 && Xl(zr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function su() {
    var t,
      r,
      i,
      a = B * 306 + 9,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === m ? (r = m, B += 5) : (r = n, H === 0 && Xl(Br)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function cu() {
    var t,
      r,
      i,
      a = B * 306 + 10,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === h ? (r = h, B += 8) : (r = n, H === 0 && Xl(Vr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function lu() {
    var t,
      r,
      i,
      a = B * 306 + 11,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === g ? (r = g, B += 2) : (r = n, H === 0 && Xl(Hr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function uu() {
    var t,
      r,
      i,
      a = B * 306 + 12,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === _ ? (r = _, B += 4) : (r = n, H === 0 && Xl(Ur)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function du() {
    var t,
      r,
      i,
      a = B * 306 + 13,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 3) === v ? (r = v, B += 3) : (r = n, H === 0 && Xl(Wr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function fu() {
    var t,
      r,
      i,
      a = B * 306 + 14,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === y ? (r = y, B += 2) : (r = n, H === 0 && Xl(Gr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function pu() {
    var t,
      r,
      i,
      a = B * 306 + 15,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === b ? (r = b, B += 7) : (r = n, H === 0 && Xl(Kr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function mu() {
    var t,
      r,
      i,
      a = B * 306 + 16,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === x ? (r = x, B += 6) : (r = n, H === 0 && Xl(qr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function hu() {
    var t,
      r,
      i,
      a = B * 306 + 17,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === S ? (r = S, B += 6) : (r = n, H === 0 && Xl(Jr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function gu() {
    var t,
      r,
      i,
      a = B * 306 + 18,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === C ? (r = C, B += 4) : (r = n, H === 0 && Xl(Yr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function _u() {
    var t,
      r,
      i,
      a = B * 306 + 19,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === w ? (r = w, B += 7) : (r = n, H === 0 && Xl(Xr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function vu() {
    var t,
      r,
      i,
      a = B * 306 + 20,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === T ? (r = T, B += 10) : (r = n, H === 0 && Xl(Zr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function yu() {
    var t,
      r,
      i,
      a = B * 306 + 21,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === E ? (r = E, B += 5) : (r = n, H === 0 && Xl(Qr)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function bu() {
    var t,
      r,
      i,
      a = B * 306 + 22,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === D ? (r = D, B += 5) : (r = n, H === 0 && Xl($r)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function xu() {
    var t,
      r,
      i,
      a = B * 306 + 23,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === O ? (r = O, B += 5) : (r = n, H === 0 && Xl(ei)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Su() {
    var t,
      r,
      i,
      a = B * 306 + 24,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === k ? (r = k, B += 5) : (r = n, H === 0 && Xl(ti)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Cu() {
    var t,
      r,
      i,
      a = B * 306 + 25,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === A ? (r = A, B += 5) : (r = n, H === 0 && Xl(ni)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function wu() {
    var t,
      r,
      i,
      a = B * 306 + 26,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === j ? (r = j, B += 5) : (r = n, H === 0 && Xl(ri)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Tu() {
    var t,
      r,
      i,
      a = B * 306 + 27,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === M ? (r = M, B += 5) : (r = n, H === 0 && Xl(ii)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Eu() {
    var t,
      r,
      i,
      a = B * 306 + 28,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === N ? (r = N, B += 5) : (r = n, H === 0 && Xl(ai)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Du() {
    var t,
      r,
      i,
      a = B * 306 + 29,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === P ? (r = P, B += 5) : (r = n, H === 0 && Xl(oi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ou() {
    var t,
      r,
      i,
      a = B * 306 + 30,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === F ? (r = F, B += 4) : (r = n, H === 0 && Xl(si)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ku() {
    var t,
      r,
      i,
      a = B * 306 + 31,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === I ? (r = I, B += 4) : (r = n, H === 0 && Xl(ci)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Au() {
    var t,
      r,
      i,
      a = B * 306 + 32,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === L ? (r = L, B += 4) : (r = n, H === 0 && Xl(li)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ju() {
    var t,
      r,
      i,
      a = B * 306 + 33,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === ee ? (r = ee, B += 4) : (r = n, H === 0 && Xl(ui)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Mu() {
    var t,
      r,
      i,
      a = B * 306 + 34,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === te ? (r = te, B += 4) : (r = n, H === 0 && Xl(di)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Nu() {
    var t,
      r,
      i,
      a = B * 306 + 35,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === R ? (r = R, B += 4) : (r = n, H === 0 && Xl(fi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Pu() {
    var t,
      r,
      i,
      a = B * 306 + 36,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === ne ? (r = ne, B += 8) : (r = n, H === 0 && Xl(pi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Fu() {
    var t,
      r,
      i,
      a = B * 306 + 37,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === re ? (r = re, B += 2) : (r = n, H === 0 && Xl(mi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Iu() {
    var t,
      r,
      i,
      a = B * 306 + 38,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 3) === ie ? (r = ie, B += 3) : (r = n, H === 0 && Xl(hi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Lu() {
    var t,
      r,
      i,
      a = B * 306 + 39,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === ae ? (r = ae, B += 5) : (r = n, H === 0 && Xl(gi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ru() {
    var t,
      r,
      i,
      a = B * 306 + 40,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === oe ? (r = oe, B += 7) : (r = n, H === 0 && Xl(_i)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function zu() {
    var t,
      r,
      i,
      a = B * 306 + 41,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === se ? (r = se, B += 5) : (r = n, H === 0 && Xl(vi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Bu() {
    var t,
      r,
      i,
      a = B * 306 + 42,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === ce ? (r = ce, B += 6) : (r = n, H === 0 && Xl(yi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Vu() {
    var t,
      r,
      i,
      a = B * 306 + 43,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === le ? (r = le, B += 6) : (r = n, H === 0 && Xl(bi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Hu() {
    var t,
      r,
      i,
      a = B * 306 + 44,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === ue ? (r = ue, B += 6) : (r = n, H === 0 && Xl(xi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Uu() {
    var t,
      r,
      i,
      a = B * 306 + 45,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === de ? (r = de, B += 8) : (r = n, H === 0 && Xl(Si)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Wu() {
    var t,
      r,
      i,
      a = B * 306 + 46,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === fe ? (r = fe, B += 8) : (r = n, H === 0 && Xl(Ci)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Gu() {
    var t,
      r,
      i,
      a = B * 306 + 47,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === pe ? (r = pe, B += 8) : (r = n, H === 0 && Xl(wi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ku() {
    var t,
      r,
      i,
      a = B * 306 + 48,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === me ? (r = me, B += 8) : (r = n, H === 0 && Xl(Ti)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function qu() {
    var t,
      r,
      i,
      a = B * 306 + 49,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 9) === he ? (r = he, B += 9) : (r = n, H === 0 && Xl(Ei)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ju() {
    var t,
      r,
      i,
      a = B * 306 + 50,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === ge ? (r = ge, B += 5) : (r = n, H === 0 && Xl(Di)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Yu() {
    var t,
      r,
      i,
      a = B * 306 + 51,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === _e ? (r = _e, B += 5) : (r = n, H === 0 && Xl(Oi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Xu() {
    var t,
      r,
      i,
      a = B * 306 + 52,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === ve ? (r = ve, B += 5) : (r = n, H === 0 && Xl(ki)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Zu() {
    var t,
      r,
      i,
      a = B * 306 + 53,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === ye ? (r = ye, B += 5) : (r = n, H === 0 && Xl(Ai)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Qu() {
    var t,
      r,
      i,
      a = B * 306 + 54,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === be ? (r = be, B += 5) : (r = n, H === 0 && Xl(ji)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function $u() {
    var t,
      r,
      i,
      a = B * 306 + 55,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === xe ? (r = xe, B += 5) : (r = n, H === 0 && Xl(Mi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ed() {
    var t,
      r,
      i,
      a = B * 306 + 56,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 13) === Se ? (r = Se, B += 13) : (r = n, H === 0 && Xl(Ni)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function td() {
    var t,
      r,
      i,
      a = B * 306 + 57,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === Ce ? (r = Ce, B += 4) : (r = n, H === 0 && Xl(Pi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function nd() {
    var t,
      r,
      i,
      a = B * 306 + 58,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === we ? (r = we, B += 6) : (r = n, H === 0 && Xl(Fi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function rd() {
    var t,
      r,
      i,
      a = B * 306 + 59,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === Te ? (r = Te, B += 6) : (r = n, H === 0 && Xl(Ii)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function id() {
    var t,
      r,
      i,
      a = B * 306 + 60,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === Ee ? (r = Ee, B += 6) : (r = n, H === 0 && Xl(Li)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ad() {
    var t,
      r,
      i,
      a = B * 306 + 61,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === De ? (r = De, B += 6) : (r = n, H === 0 && Xl(Ri)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function od() {
    var t,
      r,
      i,
      a = B * 306 + 62,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === Oe ? (r = Oe, B += 6) : (r = n, H === 0 && Xl(zi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function sd() {
    var t,
      r,
      i,
      a = B * 306 + 63,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === ke ? (r = ke, B += 6) : (r = n, H === 0 && Xl(Bi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function cd() {
    var t,
      r,
      i,
      a = B * 306 + 64,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === Ae ? (r = Ae, B += 6) : (r = n, H === 0 && Xl(Vi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ld() {
    var t,
      r,
      i,
      a = B * 306 + 65,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === je ? (r = je, B += 6) : (r = n, H === 0 && Xl(Hi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ud() {
    var t,
      r,
      i,
      a = B * 306 + 66,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === Me ? (r = Me, B += 6) : (r = n, H === 0 && Xl(Ui)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function dd() {
    var t,
      r,
      i,
      a = B * 306 + 67,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === Ne ? (r = Ne, B += 6) : (r = n, H === 0 && Xl(Wi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function fd() {
    var t,
      r,
      i,
      a = B * 306 + 68,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === Pe ? (r = Pe, B += 6) : (r = n, H === 0 && Xl(Gi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function pd() {
    var t,
      r,
      i,
      a = B * 306 + 69,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Fe ? (r = Fe, B += 7) : (r = n, H === 0 && Xl(Ki)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function md() {
    var t,
      r,
      i,
      a = B * 306 + 70,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Ie ? (r = Ie, B += 7) : (r = n, H === 0 && Xl(qi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function hd() {
    var t,
      r,
      i,
      a = B * 306 + 71,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Le ? (r = Le, B += 7) : (r = n, H === 0 && Xl(Ji)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function gd() {
    var t,
      r,
      i,
      a = B * 306 + 72,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Re ? (r = Re, B += 7) : (r = n, H === 0 && Xl(Yi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function _d() {
    var t,
      r,
      i,
      a = B * 306 + 73,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === ze ? (r = ze, B += 7) : (r = n, H === 0 && Xl(Xi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function vd() {
    var t,
      r,
      i,
      a = B * 306 + 74,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Be ? (r = Be, B += 7) : (r = n, H === 0 && Xl(Zi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function yd() {
    var t,
      r,
      i,
      a = B * 306 + 75,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Ve ? (r = Ve, B += 7) : (r = n, H === 0 && Xl(Qi)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function bd() {
    var t,
      r,
      i,
      a = B * 306 + 76,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === He ? (r = He, B += 7) : (r = n, H === 0 && Xl($i)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function xd() {
    var t,
      r,
      i,
      a = B * 306 + 77,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Ue ? (r = Ue, B += 7) : (r = n, H === 0 && Xl(ea)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Sd() {
    var t,
      r,
      i,
      a = B * 306 + 78,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 11) === We ? (r = We, B += 11) : (r = n, H === 0 && Xl(ta)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Cd() {
    var t,
      r,
      i,
      a = B * 306 + 79,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 9) === Ge ? (r = Ge, B += 9) : (r = n, H === 0 && Xl(na)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function wd() {
    var t,
      r,
      i,
      a = B * 306 + 80,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 9) === Ke ? (r = Ke, B += 9) : (r = n, H === 0 && Xl(ra)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Td() {
    var t,
      r,
      i,
      a = B * 306 + 81,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 9) === qe ? (r = qe, B += 9) : (r = n, H === 0 && Xl(ia)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ed() {
    var t,
      r,
      i,
      a = B * 306 + 82,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 11) === Je ? (r = Je, B += 11) : (r = n, H === 0 && Xl(aa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Dd() {
    var t,
      r,
      i,
      a = B * 306 + 83,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === Ye ? (r = Ye, B += 15) : (r = n, H === 0 && Xl(oa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Od() {
    var t,
      r,
      i,
      a = B * 306 + 84,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === Xe ? (r = Xe, B += 15) : (r = n, H === 0 && Xl(sa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function kd() {
    var t,
      r,
      i,
      a = B * 306 + 85,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 17) === Ze ? (r = Ze, B += 17) : (r = n, H === 0 && Xl(ca)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ad() {
    var t,
      r,
      i,
      a = B * 306 + 86,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 14) === Qe ? (r = Qe, B += 14) : (r = n, H === 0 && Xl(la)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function jd() {
    var t,
      r,
      i,
      a = B * 306 + 87,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 14) === $e ? (r = $e, B += 14) : (r = n, H === 0 && Xl(ua)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Md() {
    var t,
      r,
      i,
      a = B * 306 + 88,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 20) === et ? (r = et, B += 20) : (r = n, H === 0 && Xl(da)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Nd() {
    var t,
      r,
      i,
      a = B * 306 + 89,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 20) === tt ? (r = tt, B += 20) : (r = n, H === 0 && Xl(fa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Pd() {
    var t,
      r,
      i,
      a = B * 306 + 90,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === nt ? (r = nt, B += 10) : (r = n, H === 0 && Xl(pa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Fd() {
    var t,
      r,
      i,
      a = B * 306 + 91,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === rt ? (r = rt, B += 10) : (r = n, H === 0 && Xl(ma)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Id() {
    var t,
      r,
      i,
      a = B * 306 + 92,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === it ? (r = it, B += 10) : (r = n, H === 0 && Xl(ha)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ld() {
    var t,
      r,
      i,
      a = B * 306 + 93,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === at ? (r = at, B += 12) : (r = n, H === 0 && Xl(ga)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Rd() {
    var t,
      r,
      i,
      a = B * 306 + 94,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === ot ? (r = ot, B += 15) : (r = n, H === 0 && Xl(_a)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function zd() {
    var t,
      r,
      i,
      a = B * 306 + 95,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === st ? (r = st, B += 15) : (r = n, H === 0 && Xl(va)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Bd() {
    var t,
      r,
      i,
      a = B * 306 + 96,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === ct ? (r = ct, B += 10) : (r = n, H === 0 && Xl(ya)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Vd() {
    var t,
      r,
      i,
      a = B * 306 + 97,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === lt ? (r = lt, B += 10) : (r = n, H === 0 && Xl(ba)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Hd() {
    var t,
      r,
      i,
      a = B * 306 + 98,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === ut ? (r = ut, B += 10) : (r = n, H === 0 && Xl(xa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ud() {
    var t,
      r,
      i,
      a = B * 306 + 99,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === dt ? (r = dt, B += 12) : (r = n, H === 0 && Xl(Sa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Wd() {
    var t,
      r,
      i,
      a = B * 306 + 100,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === ft ? (r = ft, B += 15) : (r = n, H === 0 && Xl(Ca)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Gd() {
    var t,
      r,
      i,
      a = B * 306 + 101,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === pt ? (r = pt, B += 15) : (r = n, H === 0 && Xl(wa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Kd() {
    var t,
      r,
      i,
      a = B * 306 + 102,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 13) === mt ? (r = mt, B += 13) : (r = n, H === 0 && Xl(Ta)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function qd() {
    var t,
      r,
      i,
      a = B * 306 + 103,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 19) === ht ? (r = ht, B += 19) : (r = n, H === 0 && Xl(Ea)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Jd() {
    var t,
      r,
      i,
      a = B * 306 + 104,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 14) === gt ? (r = gt, B += 14) : (r = n, H === 0 && Xl(Da)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Yd() {
    var t,
      r,
      i,
      a = B * 306 + 105,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 14) === _t ? (r = _t, B += 14) : (r = n, H === 0 && Xl(Oa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Xd() {
    var t,
      r,
      i,
      a = B * 306 + 106,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 13) === vt ? (r = vt, B += 13) : (r = n, H === 0 && Xl(ka)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Zd() {
    var t,
      r,
      i,
      a = B * 306 + 107,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 14) === yt ? (r = yt, B += 14) : (r = n, H === 0 && Xl(Aa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Qd() {
    var t,
      r,
      i,
      a = B * 306 + 108,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 14) === bt ? (r = bt, B += 14) : (r = n, H === 0 && Xl(ja)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function $d() {
    var t,
      r,
      i,
      a = B * 306 + 109,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 16) === xt ? (r = xt, B += 16) : (r = n, H === 0 && Xl(Ma)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ef() {
    var t,
      r,
      i,
      a = B * 306 + 110,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 22) === St ? (r = St, B += 22) : (r = n, H === 0 && Xl(Na)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function tf() {
    var t,
      r,
      i,
      a = B * 306 + 111,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 17) === Ct ? (r = Ct, B += 17) : (r = n, H === 0 && Xl(Pa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function nf() {
    var t,
      r,
      i,
      a = B * 306 + 112,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 17) === wt ? (r = wt, B += 17) : (r = n, H === 0 && Xl(Fa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function rf() {
    var t,
      r,
      i,
      a = B * 306 + 113,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 11) === Tt ? (r = Tt, B += 11) : (r = n, H === 0 && Xl(Ia)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function af() {
    var t,
      r,
      i,
      a = B * 306 + 114,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === Et ? (r = Et, B += 12) : (r = n, H === 0 && Xl(La)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function of() {
    var t,
      r,
      i,
      a = B * 306 + 115,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === Dt ? (r = Dt, B += 12) : (r = n, H === 0 && Xl(Ra)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function sf() {
    var t,
      r,
      i,
      a = B * 306 + 116,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 16) === Ot ? (r = Ot, B += 16) : (r = n, H === 0 && Xl(za)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function cf() {
    var t,
      r,
      i,
      a = B * 306 + 117,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 17) === kt ? (r = kt, B += 17) : (r = n, H === 0 && Xl(Ba)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function lf() {
    var t,
      r,
      i,
      a = B * 306 + 118,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 17) === At ? (r = At, B += 17) : (r = n, H === 0 && Xl(Va)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function uf() {
    var t,
      r,
      i,
      a = B * 306 + 119,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === jt ? (r = jt, B += 7) : (r = n, H === 0 && Xl(Ha)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function df() {
    var t,
      r,
      i,
      a = B * 306 + 120,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === Mt ? (r = Mt, B += 8) : (r = n, H === 0 && Xl(Ua)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ff() {
    var t,
      r,
      i,
      a = B * 306 + 121,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === Nt ? (r = Nt, B += 8) : (r = n, H === 0 && Xl(Wa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function pf() {
    var t,
      r,
      i,
      a = B * 306 + 122,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Pt ? (r = Pt, B += 7) : (r = n, H === 0 && Xl(Ga)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function mf() {
    var t,
      r,
      i,
      a = B * 306 + 123,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === Ft ? (r = Ft, B += 8) : (r = n, H === 0 && Xl(Ka)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function hf() {
    var t,
      r,
      i,
      a = B * 306 + 124,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === It ? (r = It, B += 8) : (r = n, H === 0 && Xl(qa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function gf() {
    var t,
      r,
      i,
      a = B * 306 + 125,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === Lt ? (r = Lt, B += 7) : (r = n, H === 0 && Xl(Ja)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function _f() {
    var t,
      r,
      i,
      a = B * 306 + 126,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === Rt ? (r = Rt, B += 8) : (r = n, H === 0 && Xl(Ya)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function vf() {
    var t,
      r,
      i,
      a = B * 306 + 127,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 8) === zt ? (r = zt, B += 8) : (r = n, H === 0 && Xl(Xa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function yf() {
    var t,
      r,
      i,
      a = B * 306 + 128,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 11) === Bt ? (r = Bt, B += 11) : (r = n, H === 0 && Xl(Za)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function bf() {
    var t,
      r,
      i,
      a = B * 306 + 129,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === Vt ? (r = Vt, B += 12) : (r = n, H === 0 && Xl(Qa)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function xf() {
    var t,
      r,
      i,
      a = B * 306 + 130,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === Ht ? (r = Ht, B += 12) : (r = n, H === 0 && Xl($a)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Sf() {
    var t,
      r,
      i,
      a = B * 306 + 131,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 9) === Ut ? (r = Ut, B += 9) : (r = n, H === 0 && Xl(eo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Cf() {
    var t,
      r,
      i,
      a = B * 306 + 132,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === Wt ? (r = Wt, B += 10) : (r = n, H === 0 && Xl(to)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function wf() {
    var t,
      r,
      i,
      a = B * 306 + 133,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === Gt ? (r = Gt, B += 10) : (r = n, H === 0 && Xl(no)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Tf() {
    var t,
      r,
      i,
      a = B * 306 + 134,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 11) === Kt ? (r = Kt, B += 11) : (r = n, H === 0 && Xl(ro)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ef() {
    var t,
      r,
      i,
      a = B * 306 + 135,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === qt ? (r = qt, B += 12) : (r = n, H === 0 && Xl(io)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Df() {
    var t,
      r,
      i,
      a = B * 306 + 136,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === Jt ? (r = Jt, B += 12) : (r = n, H === 0 && Xl(ao)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Of() {
    var t,
      r,
      i,
      a = B * 306 + 137,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === Yt ? (r = Yt, B += 12) : (r = n, H === 0 && Xl(oo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function kf() {
    var t,
      r,
      i,
      a = B * 306 + 138,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 13) === Xt ? (r = Xt, B += 13) : (r = n, H === 0 && Xl(so)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Af() {
    var t,
      r,
      i,
      a = B * 306 + 139,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 13) === Zt ? (r = Zt, B += 13) : (r = n, H === 0 && Xl(co)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function jf() {
    var t,
      r,
      i,
      a = B * 306 + 140,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 12) === Qt ? (r = Qt, B += 12) : (r = n, H === 0 && Xl(lo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Mf() {
    var t,
      r,
      i,
      a = B * 306 + 141,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 13) === $t ? (r = $t, B += 13) : (r = n, H === 0 && Xl(uo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Nf() {
    var t,
      r,
      i,
      a = B * 306 + 142,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 13) === en ? (r = en, B += 13) : (r = n, H === 0 && Xl(fo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Pf() {
    var t,
      r,
      i,
      a = B * 306 + 143,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 14) === tn ? (r = tn, B += 14) : (r = n, H === 0 && Xl(po)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ff() {
    var t,
      r,
      i,
      a = B * 306 + 144,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === nn ? (r = nn, B += 15) : (r = n, H === 0 && Xl(mo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function If() {
    var t,
      r,
      i,
      a = B * 306 + 145,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === rn ? (r = rn, B += 15) : (r = n, H === 0 && Xl(ho)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Lf() {
    var t,
      r,
      i,
      a = B * 306 + 146,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 9) === an ? (r = an, B += 9) : (r = n, H === 0 && Xl(go)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Rf() {
    var t,
      r,
      i,
      a = B * 306 + 147,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === on ? (r = on, B += 10) : (r = n, H === 0 && Xl(_o)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function zf() {
    var t,
      r,
      i,
      a = B * 306 + 148,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 10) === sn ? (r = sn, B += 10) : (r = n, H === 0 && Xl(vo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Bf() {
    var t,
      r,
      i,
      a = B * 306 + 149,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 13) === cn ? (r = cn, B += 13) : (r = n, H === 0 && Xl(yo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Vf() {
    var t,
      r,
      i,
      a = B * 306 + 150,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === ln ? (r = ln, B += 15) : (r = n, H === 0 && Xl(bo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Hf() {
    var t,
      r,
      i,
      a = B * 306 + 151,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 15) === un ? (r = un, B += 15) : (r = n, H === 0 && Xl(xo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Uf() {
    var t,
      r,
      i,
      a = B * 306 + 152,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 6) === dn ? (r = dn, B += 6) : (r = n, H === 0 && Xl(So)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Wf() {
    var t,
      r,
      i,
      a = B * 306 + 153,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === fn ? (r = fn, B += 4) : (r = n, H === 0 && Xl(Co)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Gf() {
    var t,
      r,
      i,
      a = B * 306 + 154,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === pn ? (r = pn, B += 5) : (r = n, H === 0 && Xl(wo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Kf() {
    var t,
      r,
      i,
      a = B * 306 + 155,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 9) === mn ? (r = mn, B += 9) : (r = n, H === 0 && Xl(To)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function qf() {
    var t,
      r,
      i,
      a = B * 306 + 156,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === hn ? (r = hn, B += 7) : (r = n, H === 0 && Xl(eee)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Jf() {
    var t,
      r,
      i,
      a = B * 306 + 157,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 5) === gn ? (r = gn, B += 5) : (r = n, H === 0 && Xl(Eo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Yf() {
    var t,
      r,
      i,
      a = B * 306 + 158,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 7) === _n ? (r = _n, B += 7) : (r = n, H === 0 && Xl(Do)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Xf() {
    var t,
      r,
      i,
      a = B * 306 + 159,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === vn ? (r = vn, B += 4) : (r = n, H === 0 && Xl(Oo)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Zf() {
    var t,
      r,
      i,
      a = B * 306 + 160,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 9) === yn ? (r = yn, B += 9) : (r = n, H === 0 && Xl(ko)), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = hc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Qf() {
    var e,
      t,
      r,
      i = B * 306 + 161,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = mee(), t === n ? (B = e, e = n) : (r = Am(), V = e, e = gc(t, r)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function oee() {
    var e,
      t,
      r,
      i = B * 306 + 162,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = mee(), t === n ? (B = e, e = n) : (r = Am(), V = e, e = _c(t, r)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function $f() {
    var e,
      t,
      r,
      i = B * 306 + 163,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = fee(), t === n ? (B = e, e = n) : (r = Am(), V = e, e = vc(t, r)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function ep() {
    var e,
      t,
      r,
      i = B * 306 + 164,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = fee(), t === n ? (B = e, e = n) : (r = Am(), V = e, e = yc(t, r)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function tp() {
    var t,
      r,
      i,
      a = B * 306 + 165,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 4) === bn ? (r = bn, B += 4) : (r = n, H === 0 && Xl(Ao)), r === n && (e.substr(B, 5) === xn ? (r = xn, B += 5) : (r = n, H === 0 && Xl(jo))), r === n ? (B = t, t = n) : (i = Mm(), i === n ? (B = t, t = n) : (V = t, t = bc(r, i))), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function np() {
    var e,
      t = B * 306 + 166,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (H++, e = $l(), e === n && (e = eu(), e === n && (e = tu(), e === n && (e = nu(), e === n && (e = ru(), e === n && (e = iu(), e === n && (e = au(), e === n && (e = ou(), e === n && (e = su(), e === n && (e = cu(), e === n && (e = lu(), e === n && (e = uu(), e === n && (e = du(), e === n && (e = fu(), e === n && (e = pu(), e === n && (e = mu(), e === n && (e = hu(), e === n && (e = gu(), e === n && (e = _u(), e === n && (e = vu(), e === n && (e = yu(), e === n && (e = bu(), e === n && (e = xu(), e === n && (e = Su(), e === n && (e = Cu(), e === n && (e = wu(), e === n && (e = Tu(), e === n && (e = Eu(), e === n && (e = Du(), e === n && (e = Ou(), e === n && (e = ku(), e === n && (e = Au(), e === n && (e = ju(), e === n && (e = Mu(), e === n && (e = Nu(), e === n && (e = Pu(), e === n && (e = Fu(), e === n && (e = Iu(), e === n && (e = Lu(), e === n && (e = Ru(), e === n && (e = zu(), e === n && (e = Bu(), e === n && (e = Vu(), e === n && (e = Hu(), e === n && (e = Uu(), e === n && (e = Wu(), e === n && (e = Gu(), e === n && (e = Ku(), e === n && (e = qu(), e === n && (e = Ju(), e === n && (e = Yu(), e === n && (e = Xu(), e === n && (e = Zu(), e === n && (e = Qu(), e === n && (e = $u(), e === n && (e = ed(), e === n && (e = td(), e === n && (e = nd(), e === n && (e = rd(), e === n && (e = id(), e === n && (e = ad(), e === n && (e = od(), e === n && (e = sd(), e === n && (e = cd(), e === n && (e = ld(), e === n && (e = ud(), e === n && (e = dd(), e === n && (e = fd(), e === n && (e = pd(), e === n && (e = md(), e === n && (e = hd(), e === n && (e = gd(), e === n && (e = _d(), e === n && (e = vd(), e === n && (e = yd(), e === n && (e = bd(), e === n && (e = xd(), e === n && (e = Sd(), e === n && (e = Cd(), e === n && (e = wd(), e === n && (e = Td(), e === n && (e = Ed(), e === n && (e = Dd(), e === n && (e = Od(), e === n && (e = kd(), e === n && (e = Ad(), e === n && (e = jd(), e === n && (e = Md(), e === n && (e = Nd(), e === n && (e = Pd(), e === n && (e = Fd(), e === n && (e = Id(), e === n && (e = Ld(), e === n && (e = Rd(), e === n && (e = zd(), e === n && (e = Bd(), e === n && (e = Vd(), e === n && (e = Hd(), e === n && (e = Ud(), e === n && (e = Wd(), e === n && (e = Gd(), e === n && (e = Kd(), e === n && (e = qd(), e === n && (e = Jd(), e === n && (e = Yd(), e === n && (e = Xd(), e === n && (e = Zd(), e === n && (e = Qd(), e === n && (e = $d(), e === n && (e = ef(), e === n && (e = tf(), e === n && (e = nf(), e === n && (e = rf(), e === n && (e = af(), e === n && (e = of(), e === n && (e = sf(), e === n && (e = cf(), e === n && (e = lf(), e === n && (e = uf(), e === n && (e = df(), e === n && (e = ff(), e === n && (e = pf(), e === n && (e = mf(), e === n && (e = hf(), e === n && (e = gf(), e === n && (e = _f(), e === n && (e = vf(), e === n && (e = yf(), e === n && (e = bf(), e === n && (e = xf(), e === n && (e = Sf(), e === n && (e = Cf(), e === n && (e = wf(), e === n && (e = Tf(), e === n && (e = Ef(), e === n && (e = Df(), e === n && (e = Of(), e === n && (e = kf(), e === n && (e = Af(), e === n && (e = jf(), e === n && (e = Mf(), e === n && (e = Nf(), e === n && (e = Pf(), e === n && (e = Ff(), e === n && (e = If(), e === n && (e = Lf(), e === n && (e = Rf(), e === n && (e = zf(), e === n && (e = Bf(), e === n && (e = Vf(), e === n && (e = Hf(), e === n && (e = Uf(), e === n && (e = Wf(), e === n && (e = Gf(), e === n && (e = Kf(), e === n && (e = qf(), e === n && (e = Jf(), e === n && (e = Yf(), e === n && (e = Xf(), e === n && (e = Zf()))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), H--, e === n && H === 0 && Xl(Mo), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function rp() {
    var t,
      r,
      i,
      a = B * 306 + 167,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Sn ? (r = Sn, B += 2) : (r = n, H === 0 && Xl(No)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ip() {
    var t,
      r,
      i,
      a = B * 306 + 168,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Cn ? (r = Cn, B += 2) : (r = n, H === 0 && Xl(Po)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function ap() {
    var t,
      r,
      i,
      a = B * 306 + 169,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === z ? (r = z, B += 2) : (r = n, H === 0 && Xl(Fo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function op() {
    var t,
      r,
      i,
      a = B * 306 + 170,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === wn ? (r = wn, B += 2) : (r = n, H === 0 && Xl(Io)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function sp() {
    var t,
      r,
      i,
      a = B * 306 + 171,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Tn ? (r = Tn, B += 2) : (r = n, H === 0 && Xl(Lo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function cp() {
    var t,
      r,
      i,
      a = B * 306 + 172,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === En ? (r = En, B += 2) : (r = n, H === 0 && Xl(Ro)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function lp() {
    var t,
      r,
      i,
      a = B * 306 + 173,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Dn ? (r = Dn, B += 2) : (r = n, H === 0 && Xl(zo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function up() {
    var t,
      r,
      i,
      a = B * 306 + 174,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === On ? (r = On, B += 2) : (r = n, H === 0 && Xl(Bo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function dp() {
    var t,
      r,
      i,
      a = B * 306 + 175,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === kn ? (r = kn, B += 2) : (r = n, H === 0 && Xl(Vo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function fp() {
    var t,
      r,
      i,
      a = B * 306 + 176,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === An ? (r = An, B += 2) : (r = n, H === 0 && Xl(Ho)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function pp() {
    var t,
      r,
      i,
      a = B * 306 + 177,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === jn ? (r = jn, B += 2) : (r = n, H === 0 && Xl(Uo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function mp() {
    var t,
      r,
      i,
      a = B * 306 + 178,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Mn ? (r = Mn, B += 2) : (r = n, H === 0 && Xl(Wo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function hp() {
    var t,
      r,
      i,
      a = B * 306 + 179,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Nn ? (r = Nn, B += 2) : (r = n, H === 0 && Xl(Go)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function gp() {
    var t,
      r,
      i,
      a = B * 306 + 180,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Pn ? (r = Pn, B += 2) : (r = n, H === 0 && Xl(Ko)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function _p() {
    var t,
      r,
      i,
      a = B * 306 + 181,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Fn ? (r = Fn, B += 2) : (r = n, H === 0 && Xl(qo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function vp() {
    var t,
      r,
      i,
      a = B * 306 + 182,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 3) === In ? (r = In, B += 3) : (r = n, H === 0 && Xl(Jo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function yp() {
    var t,
      r,
      i,
      a = B * 306 + 183,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 3) === Ln ? (r = Ln, B += 3) : (r = n, H === 0 && Xl(Yo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function bp() {
    var t,
      r,
      i,
      a = B * 306 + 184,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Rn ? (r = Rn, B += 2) : (r = n, H === 0 && Xl(Xo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function xp() {
    var t,
      r,
      i,
      a = B * 306 + 185,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === zn ? (r = zn, B += 2) : (r = n, H === 0 && Xl(Zo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Sp() {
    var t,
      r,
      i,
      a = B * 306 + 186,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Bn ? (r = Bn, B += 2) : (r = n, H === 0 && Xl(Qo)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Cp() {
    var t,
      r,
      i,
      a = B * 306 + 187,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.substr(B, 2) === Vn ? (r = Vn, B += 2) : (r = n, H === 0 && Xl($o)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function wp() {
    var t,
      r,
      i,
      a = B * 306 + 188,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 40 ? (r = Hn, B++) : (r = n, H === 0 && Xl(es)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Tp() {
    var t,
      r,
      i,
      a = B * 306 + 189,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 41 ? (r = Un, B++) : (r = n, H === 0 && Xl(ts)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ep() {
    var t,
      r,
      i,
      a = B * 306 + 190,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 91 ? (r = Wn, B++) : (r = n, H === 0 && Xl(ns)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Dp() {
    var t,
      r,
      i,
      a = B * 306 + 191,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 93 ? (r = Gn, B++) : (r = n, H === 0 && Xl(rs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Op() {
    var t,
      r,
      i,
      a = B * 306 + 192,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 123 ? (r = Kn, B++) : (r = n, H === 0 && Xl(is)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function kp() {
    var t,
      r,
      i,
      a = B * 306 + 193,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 125 ? (r = qn, B++) : (r = n, H === 0 && Xl(as)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function see() {
    var t,
      r,
      i,
      a = B * 306 + 194,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 46 ? (r = Jn, B++) : (r = n, H === 0 && Xl(ss)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ap() {
    var t,
      r,
      i,
      a = B * 306 + 195,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 44 ? (r = Yn, B++) : (r = n, H === 0 && Xl(cs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function jp() {
    var t,
      r,
      i,
      a = B * 306 + 196,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 58 ? (r = Xn, B++) : (r = n, H === 0 && Xl(ls)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Mp() {
    var t,
      r,
      i,
      a = B * 306 + 197,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 61 ? (r = Zn, B++) : (r = n, H === 0 && Xl(us)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Np() {
    var t,
      r,
      i,
      a = B * 306 + 198,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 59 ? (r = Qn, B++) : (r = n, H === 0 && Xl(ds)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function cee() {
    var t,
      r,
      i,
      a = B * 306 + 199,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 33 ? (r = $n, B++) : (r = n, H === 0 && Xl(fs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Pp() {
    var t,
      r,
      i,
      a = B * 306 + 200,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 45 ? (r = er, B++) : (r = n, H === 0 && Xl(ps)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Fp() {
    var t,
      r,
      i,
      a = B * 306 + 201,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 126 ? (r = tr, B++) : (r = n, H === 0 && Xl(ms)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Ip() {
    var t,
      r,
      i,
      a = B * 306 + 202,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 43 ? (r = nr, B++) : (r = n, H === 0 && Xl(hs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Lp() {
    var t,
      r,
      i,
      a = B * 306 + 203,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 42 ? (r = rr, B++) : (r = n, H === 0 && Xl(gs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Rp() {
    var t,
      r,
      i,
      a = B * 306 + 204,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 47 ? (r = ir, B++) : (r = n, H === 0 && Xl(_s)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function zp() {
    var t,
      r,
      i,
      a = B * 306 + 205,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 37 ? (r = ar, B++) : (r = n, H === 0 && Xl(vs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Bp() {
    var t,
      r,
      i,
      a = B * 306 + 206,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 60 ? (r = or, B++) : (r = n, H === 0 && Xl(ys)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Vp() {
    var t,
      r,
      i,
      a = B * 306 + 207,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 62 ? (r = sr, B++) : (r = n, H === 0 && Xl(bs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function lee() {
    var t,
      r,
      i,
      a = B * 306 + 208,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 124 ? (r = cr, B++) : (r = n, H === 0 && Xl(xs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function uee() {
    var t,
      r,
      i,
      a = B * 306 + 209,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 94 ? (r = lr, B++) : (r = n, H === 0 && Xl(Ss)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function dee() {
    var t,
      r,
      i,
      a = B * 306 + 210,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 38 ? (r = ur, B++) : (r = n, H === 0 && Xl(Cs)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Hp() {
    var t,
      r,
      i,
      a = B * 306 + 211,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, e.charCodeAt(B) === 63 ? (r = dr, B++) : (r = n, H === 0 && Xl(tee)), r === n ? (B = t, t = n) : (i = Am(), V = t, t = xc(r, i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Up() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c,
      l = B * 306 + 212,
      u = U[l];
    if (u) return B = u.nextPos, u.result;
    if (t = B, r = B, H++, i = np(), H--, i === n ? r = void 0 : (B = r, r = n), r !== n) {
      if (i = B, a = B, yr.test(e.charAt(B)) ? (o = e.charAt(B), B++) : (o = n, H === 0 && Xl(ws)), o !== n) {
        for (s = [], br.test(e.charAt(B)) ? (c = e.charAt(B), B++) : (c = n, H === 0 && Xl(Ts)); c !== n;) s.push(c), br.test(e.charAt(B)) ? (c = e.charAt(B), B++) : (c = n, H === 0 && Xl(Ts));
        o = [o, s], a = o;
      } else B = a, a = n;
      i = a === n ? a : e.substring(i, B), i === n ? (B = t, t = n) : (a = Am(), V = t, t = Sc(i, a));
    } else B = t, t = n;
    return U[l] = {
      nextPos: B,
      result: t
    }, t;
  }
  function Wp() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c,
      l = B * 306 + 213,
      u = U[l];
    if (u) return B = u.nextPos, u.result;
    if (t = B, r = B, H++, i = np(), H--, i === n ? r = void 0 : (B = r, r = n), r !== n) {
      if (i = B, a = B, yr.test(e.charAt(B)) ? (o = e.charAt(B), B++) : (o = n, H === 0 && Xl(ws)), o !== n) {
        for (s = [], br.test(e.charAt(B)) ? (c = e.charAt(B), B++) : (c = n, H === 0 && Xl(Ts)); c !== n;) s.push(c), br.test(e.charAt(B)) ? (c = e.charAt(B), B++) : (c = n, H === 0 && Xl(Ts));
        o = [o, s], a = o;
      } else B = a, a = n;
      i = a === n ? a : e.substring(i, B), i === n ? (B = t, t = n) : (a = Am(), V = t, t = Cc(i, a));
    } else B = t, t = n;
    return U[l] = {
      nextPos: B,
      result: t
    }, t;
  }
  function fee() {
    var t,
      r,
      i,
      a,
      o = B * 306 + 214,
      s = U[o];
    return s ? (B = s.nextPos, s.result) : (t = B, r = B, i = qp(), i === n ? (B = r, r = n) : (a = Gp(), a === n && (a = null), i = [i, a], r = i), t = r === n ? r : e.substring(t, B), t === n && (t = B, r = B, i = pee(), i === n ? (B = r, r = n) : (a = Gp(), a === n && (a = null), i = [i, a], r = i), t = r === n ? r : e.substring(t, B), t === n && (t = B, r = B, i = Kp(), i === n ? (B = r, r = n) : (a = Gp(), a === n && (a = null), i = [i, a], r = i), t = r === n ? r : e.substring(t, B))), U[o] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Gp() {
    var t,
      r = B * 306 + 215,
      i = U[r];
    return i ? (B = i.nextPos, i.result) : (xr.test(e.charAt(B)) ? (t = e.charAt(B), B++) : (t = n, H === 0 && Xl(Es)), U[r] = {
      nextPos: B,
      result: t
    }, t);
  }
  function pee() {
    var t,
      r,
      i,
      a,
      o,
      s = B * 306 + 216,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (t = B, r = B, Sr.test(e.charAt(B)) ? (i = e.charAt(B), B++) : (i = n, H === 0 && Xl(Ds)), i !== n) {
      for (a = [], o = Jp(); o !== n;) a.push(o), o = Jp();
      i = [i, a], r = i;
    } else B = r, r = n;
    return t = r === n ? r : e.substring(t, B), U[s] = {
      nextPos: B,
      result: t
    }, t;
  }
  function Kp() {
    var t,
      r,
      i,
      a,
      o = B * 306 + 217,
      s = U[o];
    if (s) return B = s.nextPos, s.result;
    if (t = B, e.charCodeAt(B) === 48 ? (r = fr, B++) : (r = n, H === 0 && Xl(Os)), r !== n) {
      for (i = [], Cr.test(e.charAt(B)) ? (a = e.charAt(B), B++) : (a = n, H === 0 && Xl(ks)); a !== n;) i.push(a), Cr.test(e.charAt(B)) ? (a = e.charAt(B), B++) : (a = n, H === 0 && Xl(ks));
      r = [r, i], t = r;
    } else B = t, t = n;
    return U[o] = {
      nextPos: B,
      result: t
    }, t;
  }
  function qp() {
    var t,
      r,
      i,
      a,
      o,
      s = B * 306 + 218,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (t = B, e.charCodeAt(B) === 48 ? (r = fr, B++) : (r = n, H === 0 && Xl(Os)), r !== n) {
      if (wr.test(e.charAt(B)) ? (i = e.charAt(B), B++) : (i = n, H === 0 && Xl(nee)), i !== n) {
        for (a = [], Tr.test(e.charAt(B)) ? (o = e.charAt(B), B++) : (o = n, H === 0 && Xl(As)); o !== n;) a.push(o), Tr.test(e.charAt(B)) ? (o = e.charAt(B), B++) : (o = n, H === 0 && Xl(As));
        r = [r, i, a], t = r;
      } else B = t, t = n;
    } else B = t, t = n;
    return U[s] = {
      nextPos: B,
      result: t
    }, t;
  }
  function Jp() {
    var t,
      r = B * 306 + 219,
      i = U[r];
    return i ? (B = i.nextPos, i.result) : (Er.test(e.charAt(B)) ? (t = e.charAt(B), B++) : (t = n, H === 0 && Xl(js)), U[r] = {
      nextPos: B,
      result: t
    }, t);
  }
  function mee() {
    var t,
      r,
      i,
      a,
      o,
      s = B * 306 + 220,
      c = U[s];
    return c ? (B = c.nextPos, c.result) : (t = B, r = B, i = hee(), i === n ? (B = r, r = n) : (a = gee(), a === n && (a = null), o = _ee(), o === n && (o = null), i = [i, a, o], r = i), t = r === n ? r : e.substring(t, B), t === n && (t = B, r = B, i = Yp(), i === n ? (B = r, r = n) : (a = gee(), a === n ? (B = r, r = n) : (o = _ee(), o === n && (o = null), i = [i, a, o], r = i)), t = r === n ? r : e.substring(t, B)), U[s] = {
      nextPos: B,
      result: t
    }, t);
  }
  function hee() {
    var t,
      r,
      i,
      a,
      o,
      s = B * 306 + 221,
      c = U[s];
    return c ? (B = c.nextPos, c.result) : (t = B, r = B, i = Yp(), i === n && (i = null), e.charCodeAt(B) === 46 ? (a = Jn, B++) : (a = n, H === 0 && Xl(ss)), a === n ? (B = r, r = n) : (o = Yp(), o === n && (o = null), i = [i, a, o], r = i), t = r === n ? r : e.substring(t, B), U[s] = {
      nextPos: B,
      result: t
    }, t);
  }
  function gee() {
    var t,
      r,
      i,
      a,
      o,
      s = B * 306 + 222,
      c = U[s];
    return c ? (B = c.nextPos, c.result) : (H++, t = B, r = B, Dr.test(e.charAt(B)) ? (i = e.charAt(B), B++) : (i = n, H === 0 && Xl(Ns)), i === n ? (B = r, r = n) : (Or.test(e.charAt(B)) ? (a = e.charAt(B), B++) : (a = n, H === 0 && Xl(Ps)), a === n && (a = null), o = Yp(), o === n ? (B = r, r = n) : (i = [i, a, o], r = i)), t = r === n ? r : e.substring(t, B), H--, t === n && (r = n, H === 0 && Xl(Ms)), U[s] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Yp() {
    var t,
      r,
      i,
      a = B * 306 + 223,
      o = U[a];
    if (o) return B = o.nextPos, o.result;
    if (t = B, r = [], i = Jp(), i !== n) for (; i !== n;) r.push(i), i = Jp();else r = n;
    return t = r === n ? r : e.substring(t, B), U[a] = {
      nextPos: B,
      result: t
    }, t;
  }
  function _ee() {
    var t,
      r = B * 306 + 224,
      i = U[r];
    return i ? (B = i.nextPos, i.result) : (kr.test(e.charAt(B)) ? (t = e.charAt(B), B++) : (t = n, H === 0 && Xl(Fs)), t === n && (e.substr(B, 2) === pr ? (t = pr, B += 2) : (t = n, H === 0 && Xl(Is)), t === n && (e.substr(B, 2) === mr ? (t = mr, B += 2) : (t = n, H === 0 && Xl(Ls)))), U[r] = {
      nextPos: B,
      result: t
    }, t);
  }
  function Xp() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 225,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (H++, e = Qf(), e === n && (e = $f(), e === n && (e = ep(), e === n && (e = tp(), e === n && (e = oee(), e === n && (e = B, t = wp(), t === n ? (B = e, e = n) : (r = pm(), r === n ? (B = e, e = n) : (i = Tp(), i === n ? (B = e, e = n) : (V = e, e = wc(t, r, i)))), e === n && (e = B, t = Up(), t !== n && (V = e, t = Tc(t)), e = t)))))), H--, e === n && (t = n, H === 0 && Xl(Rs)), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function vee() {
    var e,
      t,
      r,
      i,
      a,
      o = B * 306 + 226,
      s = U[o];
    if (s) return B = s.nextPos, s.result;
    if (e = B, t = B, r = bee(), r !== n) {
      for (i = [], a = Zp(); a !== n;) i.push(a), a = Zp();
      r = [r, i], t = r;
    } else B = t, t = n;
    if (t === n) {
      if (t = B, r = Xp(), r !== n) {
        for (i = [], a = Zp(); a !== n;) i.push(a), a = Zp();
        r = [r, i], t = r;
      } else B = t, t = n;
    }
    return t !== n && (V = e, t = Ec(t)), e = t, U[o] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Zp() {
    var e,
      t = B * 306 + 227,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (e = yee(), e === n && (e = Qp(), e === n && (e = ap(), e === n && (e = op()))), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function yee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 228,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (e = B, t = Ep(), t === n ? (B = e, e = n) : (r = pm(), r === n ? (B = e, e = n) : (i = Dp(), i === n ? (B = e, e = n) : (V = e, e = Dc(t, r, i)))), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Qp() {
    var e,
      t,
      r,
      i = B * 306 + 229,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = see(), t === n ? (B = e, e = n) : (r = Up(), r === n ? (B = e, e = n) : (V = e, e = Oc(t, r))), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function bee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 230,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (e = B, t = $p(), t === n ? (B = e, e = n) : (r = xee(), r === n && (r = null), i = Tp(), i === n ? (B = e, e = n) : (V = e, e = kc(t, r, i))), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function xee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 231,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = Wf(), t !== n && (V = e, t = Ac(t)), e = t, e === n) {
      if (e = B, t = fm(), t !== n) {
        for (r = [], i = B, a = Ap(), a === n ? (B = i, i = n) : (o = fm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = Ap(), a === n ? (B = i, i = n) : (o = fm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
        V = e, e = jc(t, r);
      } else B = e, e = n;
    }
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function $p() {
    var e,
      t,
      r,
      i,
      a,
      o = B * 306 + 232,
      s = U[o];
    return s ? (B = s.nextPos, s.result) : (e = B, t = B, r = Cee(), r === n ? (B = t, t = n) : (i = See(), i === n ? (B = t, t = n) : (a = wp(), a === n ? (B = t, t = n) : (V = t, t = Mc(r, i, a)))), t === n && (t = B, r = bm(), r === n ? (B = t, t = n) : (i = See(), i === n && (i = null), a = wp(), a === n ? (B = t, t = n) : (V = t, t = Mc(r, i, a)))), t !== n && (V = e, t = Nc(t)), e = t, U[o] = {
      nextPos: B,
      result: e
    }, e);
  }
  function See() {
    var e,
      t = B * 306 + 233,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (e = yee(), e === n && (e = Qp()), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Cee() {
    var e,
      t,
      r,
      i,
      a,
      o = B * 306 + 234,
      s = U[o];
    return s ? (B = s.nextPos, s.result) : (e = B, t = bm(), t === n ? (B = e, e = n) : (r = wp(), r === n ? (B = e, e = n) : (i = xee(), i === n && (i = null), a = Tp(), a === n ? (B = e, e = n) : (V = e, e = Pc(t, r, i, a)))), U[o] = {
      nextPos: B,
      result: e
    }, e);
  }
  function em() {
    var e,
      t,
      r,
      i = B * 306 + 235,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (H++, e = vee(), e === n && (e = B, t = ap(), t === n && (t = op(), t === n && (t = Ip(), t === n && (t = Pp(), t === n && (t = cee(), t === n && (t = Fp()))))), t === n ? (B = e, e = n) : (r = em(), r === n ? (B = e, e = n) : (V = e, e = Fc(t, r)))), H--, e === n && (t = n, H === 0 && Xl(zs)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function tm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 236,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = em(), t !== n) {
      for (r = [], i = B, a = Lp(), a === n && (a = Rp(), a === n && (a = zp())), a === n ? (B = i, i = n) : (o = em(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = Lp(), a === n && (a = Rp(), a === n && (a = zp())), a === n ? (B = i, i = n) : (o = em(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function nm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 237,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = tm(), t !== n) {
      for (r = [], i = B, a = Ip(), a === n && (a = Pp()), a === n ? (B = i, i = n) : (o = tm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = Ip(), a === n && (a = Pp()), a === n ? (B = i, i = n) : (o = tm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function rm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 238,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = nm(), t !== n) {
      for (r = [], i = B, a = ip(), a === n && (a = rp()), a === n ? (B = i, i = n) : (o = nm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = ip(), a === n && (a = rp()), a === n ? (B = i, i = n) : (o = nm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function im() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 239,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = rm(), t !== n) {
      for (r = [], i = B, a = sp(), a === n && (a = cp(), a === n && (a = Bp(), a === n && (a = Vp()))), a === n ? (B = i, i = n) : (o = rm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = sp(), a === n && (a = cp(), a === n && (a = Bp(), a === n && (a = Vp()))), a === n ? (B = i, i = n) : (o = rm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function am() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 240,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (H++, e = B, t = im(), t !== n) {
      for (r = [], i = B, a = lp(), a === n && (a = up()), a === n ? (B = i, i = n) : (o = im(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = lp(), a === n && (a = up()), a === n ? (B = i, i = n) : (o = im(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return H--, e === n && (t = n, H === 0 && Xl(Bs)), U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function om() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 241,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (H++, e = B, t = am(), t !== n) {
      for (r = [], i = B, a = dee(), a === n ? (B = i, i = n) : (o = am(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = dee(), a === n ? (B = i, i = n) : (o = am(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return H--, e === n && (t = n, H === 0 && Xl(Vs)), U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function sm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 242,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = om(), t !== n) {
      for (r = [], i = B, a = uee(), a === n ? (B = i, i = n) : (o = om(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = uee(), a === n ? (B = i, i = n) : (o = om(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function cm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 243,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = sm(), t !== n) {
      for (r = [], i = B, a = lee(), a === n ? (B = i, i = n) : (o = sm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = lee(), a === n ? (B = i, i = n) : (o = sm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function lm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 244,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = cm(), t !== n) {
      for (r = [], i = B, a = dp(), a === n ? (B = i, i = n) : (o = cm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = dp(), a === n ? (B = i, i = n) : (o = cm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function um() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 245,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = lm(), t !== n) {
      for (r = [], i = B, a = pp(), a === n ? (B = i, i = n) : (o = lm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = pp(), a === n ? (B = i, i = n) : (o = lm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function wee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 246,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = um(), t !== n) {
      for (r = [], i = B, a = fp(), a === n ? (B = i, i = n) : (o = um(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = fp(), a === n ? (B = i, i = n) : (o = um(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function dm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c = B * 306 + 247,
      l = U[c];
    return l ? (B = l.nextPos, l.result) : (e = B, t = wee(), t === n ? (B = e, e = n) : (r = B, i = Hp(), i === n ? (B = r, r = n) : (a = pm(), a === n ? (B = r, r = n) : (o = jp(), o === n ? (B = r, r = n) : (s = fm(), s === n ? (B = r, r = n) : (V = r, r = Lc(t, i, a, o, s))))), r === n && (r = null), V = e, e = iee(t, r)), U[c] = {
      nextPos: B,
      result: e
    }, e);
  }
  function fm() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 248,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (e = B, t = em(), t === n ? (B = e, e = n) : (r = Tee(), r === n ? (B = e, e = n) : (i = fm(), i === n ? (B = e, e = n) : (V = e, e = Rc(t, r, i)))), e === n && (e = dm()), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Tee() {
    var e,
      t = B * 306 + 249,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (H++, e = Mp(), e === n && (e = mp(), e === n && (e = hp(), e === n && (e = _p(), e === n && (e = gp(), e === n && (e = Cp(), e === n && (e = vp(), e === n && (e = yp(), e === n && (e = bp(), e === n && (e = xp(), e === n && (e = Sp())))))))))), H--, e === n && H === 0 && Xl(Hs), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function pm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 250,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (H++, e = B, t = fm(), t !== n) {
      for (r = [], i = B, a = Ap(), a === n ? (B = i, i = n) : (o = fm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = Ap(), a === n ? (B = i, i = n) : (o = fm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = Ic(t, r);
    } else B = e, e = n;
    return H--, e === n && (t = n, H === 0 && Xl(Us)), U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function mm() {
    var e,
      t,
      r = B * 306 + 251,
      i = U[r];
    return i ? (B = i.nextPos, i.result) : (e = B, t = Dee(), t === n && (t = Eee(), t === n && (t = hm(), t === n && (t = Fee()))), t !== n && (V = e, t = zc(t)), e = t, U[r] = {
      nextPos: B,
      result: e
    }, e);
  }
  function hm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c = B * 306 + 252,
      l = U[c];
    if (l) return B = l.nextPos, l.result;
    if (e = B, t = ym(), t !== n) {
      for (r = Up(), r === n && (r = null), i = [], a = B, o = Ap(), o === n ? (B = a, a = n) : (s = Up(), s === n ? (B = a, a = n) : (o = [o, s], a = o)); a !== n;) i.push(a), a = B, o = Ap(), o === n ? (B = a, a = n) : (s = Up(), s === n ? (B = a, a = n) : (o = [o, s], a = o));
      a = Np(), a === n ? (B = e, e = n) : (V = e, e = Bc(t, r, i, a));
    } else B = e, e = n;
    return U[c] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Eee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c,
      l = B * 306 + 253,
      u = U[l];
    return u ? (B = u.nextPos, u.result) : (e = B, t = ym(), t === n ? (B = e, e = n) : (r = Up(), r === n ? (B = e, e = n) : (i = Op(), i === n ? (B = e, e = n) : (a = Wee(), a === n ? (B = e, e = n) : (o = kp(), o === n ? (B = e, e = n) : (s = Cm(), s === n && (s = null), c = Np(), c === n ? (B = e, e = n) : (V = e, e = Vc(t, r, i, a, o, s, c))))))), U[l] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Dee() {
    var e,
      t,
      r,
      i,
      a,
      o = B * 306 + 254,
      s = U[o];
    return s ? (B = s.nextPos, s.result) : (H++, e = B, t = Zf(), t === n ? (B = e, e = n) : (r = Sm(), r === n ? (B = e, e = n) : (i = bm(), i === n ? (B = e, e = n) : (a = Np(), a === n ? (B = e, e = n) : (V = e, e = Hc(t, r, i, a))))), H--, e === n && (t = n, H === 0 && Xl(Ws)), U[o] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Oee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 255,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (H++, e = B, t = kee(), t === n ? (B = e, e = n) : (r = Mee(), r === n && (r = null), i = Tp(), i === n ? (B = e, e = n) : (V = e, e = Uc(t, r, i))), H--, e === n && (t = n, H === 0 && Xl(Gs)), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function kee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 256,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (H++, e = B, t = _m(), t === n ? (B = e, e = n) : (r = Up(), r === n ? (B = e, e = n) : (i = wp(), i === n ? (B = e, e = n) : (V = e, e = Wc(t, r, i)))), H--, e === n && (t = n, H === 0 && Xl(Ks)), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Aee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 257,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (H++, e = B, t = jee(), t === n ? (B = e, e = n) : (r = Mee(), r === n && (r = null), i = Tp(), i === n ? (B = e, e = n) : (V = e, e = Gc(t, r, i))), H--, e === n && (t = n, H === 0 && Xl(ree)), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function jee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 258,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (H++, e = B, t = _m(), t === n ? (B = e, e = n) : (r = Up(), r === n ? (B = e, e = n) : (i = wp(), i === n ? (B = e, e = n) : (V = e, e = Kc(t, r, i)))), H--, e === n && (t = n, H === 0 && Xl(qs)), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Mee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 259,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (H++, e = B, t = gm(), t !== n) {
      for (r = [], i = B, a = Ap(), a === n ? (B = i, i = n) : (o = gm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = Ap(), a === n ? (B = i, i = n) : (o = gm(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      V = e, e = qc(t, r);
    } else B = e, e = n;
    return H--, e === n && (t = n, H === 0 && Xl(Js)), U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function gm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 260,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    for (H++, e = B, t = [], r = Nee(); r !== n;) t.push(r), r = Nee();
    return r = bm(), r === n ? (B = e, e = n) : (i = B, a = Up(), a === n ? (B = i, i = n) : (o = xm(), o === n && (o = null), a = [a, o], i = a), i === n && (i = null), V = e, e = Jc(t, r, i)), H--, e === n && (t = n, H === 0 && Xl(Ys)), U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Nee() {
    var e,
      t = B * 306 + 261,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (e = tu(), e === n && (e = Fu(), e === n && (e = Iu(), e === n && (e = Lu(), e === n && (e = Pee(), e === n && (e = Sm()))))), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Pee() {
    var e,
      t = B * 306 + 262,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (e = Uu(), e === n && (e = Wu(), e === n && (e = Gu(), e === n && (e = Ku(), e === n && (e = qu())))), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Fee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 263,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = B, t = Lee(), t !== n) {
      for (r = [], i = B, a = Ap(), a === n ? (B = i, i = n) : (o = Iee(), o === n ? (B = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = B, a = Ap(), a === n ? (B = i, i = n) : (o = Iee(), o === n ? (B = i, i = n) : (a = [a, o], i = a));
      i = Np(), i === n ? (B = e, e = n) : (V = e, e = Yc(t, r, i));
    } else B = e, e = n;
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Iee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 264,
      c = U[s];
    return c ? (B = c.nextPos, c.result) : (e = B, t = Up(), t === n ? (B = e, e = n) : (r = xm(), r === n && (r = null), i = B, a = Mp(), a === n ? (B = i, i = n) : (o = wm(), o === n ? (B = i, i = n) : (a = [a, o], i = a)), i === n && (i = null), V = e, e = Xc(t, r, i)), U[s] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Lee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c,
      l = B * 306 + 265,
      u = U[l];
    return u ? (B = u.nextPos, u.result) : (e = B, t = _m(), t === n ? (B = e, e = n) : (r = B, i = Up(), i === n ? (B = r, r = n) : (a = xm(), a === n && (a = null), o = B, s = Mp(), s === n ? (B = o, o = n) : (c = wm(), c === n ? (B = o, o = n) : (s = [s, c], o = s)), o === n && (o = null), i = [i, a, o], r = i), r === n && (r = null), V = e, e = Zc(t, r)), U[l] = {
      nextPos: B,
      result: e
    }, e);
  }
  function _m() {
    var e,
      t,
      r,
      i = B * 306 + 266,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = ym(), t === n && (t = null), r = bm(), r === n ? (B = e, e = n) : (V = e, e = Qc(t, r)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Ree() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c,
      l,
      u = B * 306 + 267,
      d = U[u];
    if (d) return B = d.nextPos, d.result;
    if (e = B, t = rd(), t !== n) {
      if (r = wp(), r !== n) {
        if (i = B, a = vm(), a !== n) {
          for (o = [], s = B, c = Ap(), c === n ? (B = s, s = n) : (l = vm(), l === n ? (B = s, s = n) : (c = [c, l], s = c)); s !== n;) o.push(s), s = B, c = Ap(), c === n ? (B = s, s = n) : (l = vm(), l === n ? (B = s, s = n) : (c = [c, l], s = c));
          V = i, i = $c(t, r, a, o);
        } else B = i, i = n;
        i === n ? (B = e, e = n) : (a = Tp(), a === n ? (B = e, e = n) : (V = e, e = el(t, r, i, a)));
      } else B = e, e = n;
    } else B = e, e = n;
    return U[u] = {
      nextPos: B,
      result: e
    }, e;
  }
  function vm() {
    var e,
      t,
      r,
      i,
      a,
      o = B * 306 + 268,
      s = U[o];
    return s ? (B = s.nextPos, s.result) : (e = B, t = Up(), t === n ? (B = e, e = n) : (r = B, i = Mp(), i === n ? (B = r, r = n) : (a = dm(), a === n ? (B = r, r = n) : (i = [i, a], r = i)), r === n && (r = null), V = e, e = tl(t, r)), e === n && (e = Hu()), U[o] = {
      nextPos: B,
      result: e
    }, e);
  }
  function ym() {
    var e,
      t,
      r = B * 306 + 269,
      i = U[r];
    if (i) return B = i.nextPos, i.result;
    if (e = [], t = zee(), t !== n) for (; t !== n;) e.push(t), t = zee();else e = n;
    return U[r] = {
      nextPos: B,
      result: e
    }, e;
  }
  function zee() {
    var e,
      t = B * 306 + 270,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (H++, e = Vee(), e === n && (e = Ree(), e === n && (e = Sm(), e === n && (e = Bee(), e === n && (e = Kf(), e === n && (e = qf()))))), H--, e === n && H === 0 && Xl(Xs), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Bee() {
    var e,
      t = B * 306 + 271,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (H++, e = nd(), e === n && (e = td(), e === n && (e = ed())), H--, e === n && H === 0 && Xl(Zs), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Vee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c,
      l,
      u = B * 306 + 272,
      d = U[u];
    if (d) return B = d.nextPos, d.result;
    if (H++, e = tu(), e === n && (e = Lu(), e === n && (e = Fu(), e === n && (e = Iu(), e === n && (e = Pu(), e === n && (e = zu(), e === n && (e = Bu(), e === n && (e = Ru(), e === n && (e = Vu(), e === n && (e = Hu(), e === n && (e = Uu(), e === n && (e = Wu(), e === n && (e = Gu(), e === n && (e = Ku(), e === n && (e = qu(), e === n && (e = eu(), e === n && (e = $l(), e === n))))))))))))))))) {
      if (e = B, t = vu(), t !== n) {
        if (r = B, i = wp(), i !== n) {
          if (a = Wp(), a !== n) {
            for (o = [], s = B, c = Ap(), c === n ? (B = s, s = n) : (l = Wp(), l === n ? (B = s, s = n) : (c = [c, l], s = c)); s !== n;) o.push(s), s = B, c = Ap(), c === n ? (B = s, s = n) : (l = Wp(), l === n ? (B = s, s = n) : (c = [c, l], s = c));
            s = Tp(), s === n ? (B = r, r = n) : (V = r, r = nl(t, i, a, o, s));
          } else B = r, r = n;
        } else B = r, r = n;
        r === n && (r = null), V = e, e = rl(t, r);
      } else B = e, e = n;
    }
    return H--, e === n && (t = n, H === 0 && Xl(Qs)), U[u] = {
      nextPos: B,
      result: e
    }, e;
  }
  function bm() {
    var e,
      t,
      r,
      i = B * 306 + 273,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (H++, e = B, t = Hee(), t === n ? (B = e, e = n) : (r = xm(), r === n && (r = null), V = e, e = il(t, r)), H--, e === n && (t = n, H === 0 && Xl($s)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Hee() {
    var e,
      t = B * 306 + 274,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (H++, e = Wf(), e === n && (e = ru(), e === n && (e = iu(), e === n && (e = au(), e === n && (e = ou(), e === n && (e = nu(), e === n && (e = Ou(), e === n && (e = ku(), e === n && (e = Au(), e === n && (e = Ju(), e === n && (e = Yu(), e === n && (e = Xu(), e === n && (e = yu(), e === n && (e = bu(), e === n && (e = xu(), e === n && (e = Su(), e === n && (e = Cu(), e === n && (e = wu(), e === n && (e = Tu(), e === n && (e = Eu(), e === n && (e = Du(), e === n && (e = ju(), e === n && (e = Mu(), e === n && (e = Nu(), e === n && (e = id(), e === n && (e = ad(), e === n && (e = od(), e === n && (e = sd(), e === n && (e = cd(), e === n && (e = ld(), e === n && (e = ud(), e === n && (e = dd(), e === n && (e = fd(), e === n && (e = Zu(), e === n && (e = Qu(), e === n && (e = $u(), e === n && (e = pd(), e === n && (e = md(), e === n && (e = hd(), e === n && (e = gd(), e === n && (e = _d(), e === n && (e = vd(), e === n && (e = yd(), e === n && (e = bd(), e === n && (e = xd(), e === n && (e = Sd(), e === n && (e = Cd(), e === n && (e = wd(), e === n && (e = Td(), e === n && (e = Ed(), e === n && (e = Dd(), e === n && (e = Od(), e === n && (e = kd(), e === n && (e = Ad(), e === n && (e = jd(), e === n && (e = Md(), e === n && (e = Nd(), e === n && (e = $d(), e === n && (e = ef(), e === n && (e = Pd(), e === n && (e = Fd(), e === n && (e = Id(), e === n && (e = Ld(), e === n && (e = Rd(), e === n && (e = zd(), e === n && (e = tf(), e === n && (e = Bd(), e === n && (e = Vd(), e === n && (e = Hd(), e === n && (e = Ud(), e === n && (e = Wd(), e === n && (e = Gd(), e === n && (e = nf(), e === n && (e = Kd(), e === n && (e = qd(), e === n && (e = Jd(), e === n && (e = Yd(), e === n && (e = Xd(), e === n && (e = Zd(), e === n && (e = Qd(), e === n && (e = rf(), e === n && (e = af(), e === n && (e = of(), e === n && (e = sf(), e === n && (e = cf(), e === n && (e = lf(), e === n && (e = uf(), e === n && (e = df(), e === n && (e = ff(), e === n && (e = pf(), e === n && (e = mf(), e === n && (e = hf(), e === n && (e = gf(), e === n && (e = _f(), e === n && (e = vf(), e === n && (e = yf(), e === n && (e = bf(), e === n && (e = xf(), e === n && (e = Sf(), e === n && (e = Cf(), e === n && (e = wf(), e === n && (e = Tf(), e === n && (e = Ef(), e === n && (e = Df(), e === n && (e = Of(), e === n && (e = kf(), e === n && (e = Af(), e === n && (e = jf(), e === n && (e = Mf(), e === n && (e = Nf(), e === n && (e = Pf(), e === n && (e = Ff(), e === n && (e = If(), e === n && (e = Lf(), e === n && (e = Rf(), e === n && (e = zf(), e === n && (e = Bf(), e === n && (e = Vf(), e === n && (e = Hf(), e === n && (e = Uee(), e === n && (e = Wp())))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), H--, e === n && H === 0 && Xl($s), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function xm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 275,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (H++, e = B, t = [], r = B, i = Ep(), i === n ? (B = r, r = n) : (a = dm(), a === n && (a = null), o = Dp(), o === n ? (B = r, r = n) : (V = r, r = al(i, a, o))), r !== n) for (; r !== n;) t.push(r), r = B, i = Ep(), i === n ? (B = r, r = n) : (a = dm(), a === n && (a = null), o = Dp(), o === n ? (B = r, r = n) : (V = r, r = al(i, a, o)));else t = n;
    return t !== n && (V = e, t = ol(t)), e = t, H--, e === n && (t = n, H === 0 && Xl(ec)), U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Sm() {
    var e,
      t = B * 306 + 276,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (H++, e = Jf(), e === n && (e = Yf(), e === n && (e = Xf())), H--, e === n && H === 0 && Xl(tc), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Uee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 277,
      c = U[s];
    return c ? (B = c.nextPos, c.result) : (H++, e = B, t = Uf(), t === n ? (B = e, e = n) : (r = Wp(), r === n && (r = null), i = Op(), i === n ? (B = e, e = n) : (a = Wee(), a === n ? (B = e, e = n) : (o = kp(), o === n ? (B = e, e = n) : (V = e, e = sl(t, r, i, a, o))))), H--, e === n && (t = n, H === 0 && Xl(nc)), U[s] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Wee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 278,
      o = U[a];
    if (o) return B = o.nextPos, o.result;
    if (e = [], t = B, r = Gee(), r === n ? (B = t, t = n) : (i = Np(), i === n ? (B = t, t = n) : (V = t, t = cl(r, i))), t !== n) for (; t !== n;) e.push(t), t = B, r = Gee(), r === n ? (B = t, t = n) : (i = Np(), i === n ? (B = t, t = n) : (V = t, t = cl(r, i)));else e = n;
    return U[a] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Gee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c = B * 306 + 279,
      l = U[c];
    if (l) return B = l.nextPos, l.result;
    if (e = B, t = _m(), t !== n) {
      if (r = Cm(), r !== n) {
        for (i = [], a = B, o = Ap(), o === n ? (B = a, a = n) : (s = Cm(), s === n ? (B = a, a = n) : (o = [o, s], a = o)); a !== n;) i.push(a), a = B, o = Ap(), o === n ? (B = a, a = n) : (s = Cm(), s === n ? (B = a, a = n) : (o = [o, s], a = o));
        V = e, e = ll(t, r, i);
      } else B = e, e = n;
    } else B = e, e = n;
    return U[c] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Cm() {
    var e,
      t,
      r,
      i = B * 306 + 280,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = Up(), t === n ? (B = e, e = n) : (r = xm(), r === n && (r = null), V = e, e = ul(t, r)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function wm() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c = B * 306 + 281,
      l = U[c];
    if (l) return B = l.nextPos, l.result;
    if (e = fm(), e === n) {
      if (e = B, t = Op(), t !== n) {
        if (r = wm(), r !== n) {
          for (i = [], a = B, o = Ap(), o === n ? (B = a, a = n) : (s = wm(), s === n ? (B = a, a = n) : (o = [o, s], a = o)); a !== n;) i.push(a), a = B, o = Ap(), o === n ? (B = a, a = n) : (s = wm(), s === n ? (B = a, a = n) : (o = [o, s], a = o));
          a = Ap(), a === n && (a = null), o = kp(), o === n ? (B = e, e = n) : (V = e, e = dl(t, r, i, a, o));
        } else B = e, e = n;
      } else B = e, e = n;
    }
    return U[c] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Tm() {
    var e,
      t = B * 306 + 282,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (e = Kee(), e === n && (e = Em()), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Em() {
    var e,
      t = B * 306 + 283,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (e = tte(), e === n && (e = mm(), e === n && (e = Yee(), e === n && (e = Xee(), e === n && (e = Zee(), e === n && (e = Qee(), e === n && (e = $ee())))))), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Kee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 284,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (e = B, t = B, r = Op(), r !== n && (V = t, r = fl(r)), t = r, t === n ? (B = e, e = n) : (r = Dm(), r === n && (r = null), i = kp(), i === n ? (B = e, e = n) : (V = e, e = pl(t, r, i))), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function qee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 285,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (e = B, t = Op(), t === n ? (B = e, e = n) : (r = Dm(), r === n && (r = null), i = kp(), i === n ? (B = e, e = n) : (V = e, e = ml(t, r, i))), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Jee() {
    var e,
      t = B * 306 + 286,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (e = qee(), e === n && (e = Em()), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Dm() {
    var e,
      t,
      r = B * 306 + 287,
      i = U[r];
    if (i) return B = i.nextPos, i.result;
    if (e = [], t = Tm(), t === n && (t = Om()), t !== n) for (; t !== n;) e.push(t), t = Tm(), t === n && (t = Om());else e = n;
    return U[r] = {
      nextPos: B,
      result: e
    }, e;
  }
  function Yee() {
    var e,
      t,
      r,
      i = B * 306 + 288,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = pm(), t === n && (t = null), r = Np(), r === n ? (B = e, e = n) : (V = e, e = hl(t, r)), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Xee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c,
      l,
      u,
      d = B * 306 + 289,
      f = U[d];
    return f ? (B = f.nextPos, f.result) : (e = B, t = fu(), t === n ? (B = e, e = n) : (r = wp(), r === n ? (B = e, e = n) : (i = pm(), i === n ? (B = e, e = n) : (a = Tp(), a === n ? (B = e, e = n) : (o = B, s = Tm(), s === n ? (B = o, o = n) : (c = B, l = uu(), l === n ? (B = c, c = n) : (u = Tm(), u === n ? (B = c, c = n) : (l = [l, u], c = l)), c === n && (c = null), s = [s, c], o = s), o === n ? (B = e, e = n) : (V = e, e = gl(t, r, i, a, o)))))), U[d] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Zee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c,
      l = B * 306 + 290,
      u = U[l];
    return u ? (B = u.nextPos, u.result) : (e = B, t = hu(), t === n ? (B = e, e = n) : (r = wp(), r === n ? (B = e, e = n) : (i = pm(), i === n ? (B = e, e = n) : (a = Tp(), a === n ? (B = e, e = n) : (o = Op(), o === n ? (B = e, e = n) : (s = Dm(), s === n ? (B = e, e = n) : (c = kp(), c === n ? (B = e, e = n) : (V = e, e = _l(t, r, i, a, o, s, c)))))))), U[l] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Qee() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 291,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (e = B, t = gu(), t === n ? (B = e, e = n) : (r = pm(), r === n ? (B = e, e = n) : (i = jp(), i === n ? (B = e, e = n) : (V = e, e = vl(t, r, i)))), e === n && (e = B, t = _u(), t === n ? (B = e, e = n) : (r = jp(), r === n ? (B = e, e = n) : (V = e, e = yl(t, r)))), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function $ee() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s,
      c,
      l,
      u = B * 306 + 292,
      d = U[u];
    return d ? (B = d.nextPos, d.result) : (H++, e = B, t = B, r = Gf(), r !== n && (V = t, r = bl(r)), t = r, t === n ? (B = e, e = n) : (r = wp(), r === n ? (B = e, e = n) : (i = ete(), i === n ? (B = e, e = n) : (a = Tp(), a === n ? (B = e, e = n) : (o = Jee(), o === n ? (B = e, e = n) : (V = e, e = xl(t, r, i, a, o)))))), e === n && (e = B, t = lu(), t === n ? (B = e, e = n) : (r = Tm(), r === n ? (B = e, e = n) : (i = Gf(), i === n ? (B = e, e = n) : (a = wp(), a === n ? (B = e, e = n) : (o = pm(), o === n ? (B = e, e = n) : (s = Tp(), s === n ? (B = e, e = n) : (c = Np(), c === n ? (B = e, e = n) : (V = e, e = Sl(t, r, i, a, o, s, c)))))))), e === n && (e = B, t = B, r = du(), r !== n && (V = t, r = Cl(r)), t = r, t === n ? (B = e, e = n) : (r = wp(), r === n ? (B = e, e = n) : (i = Yee(), i === n && (i = mm()), i === n && (i = null), a = ete(), a === n && (a = null), o = Np(), o === n ? (B = e, e = n) : (s = pm(), s === n && (s = null), c = Tp(), c === n ? (B = e, e = n) : (l = Jee(), l === n ? (B = e, e = n) : (V = e, e = wl(t, r, i, a, o, s, c, l)))))))), H--, e === n && (t = n, H === 0 && Xl(rc)), U[u] = {
      nextPos: B,
      result: e
    }, e);
  }
  function ete() {
    var e,
      t,
      r,
      i,
      a,
      o = B * 306 + 293,
      s = U[o];
    return s ? (B = s.nextPos, s.result) : (e = B, t = _m(), t === n ? (B = e, e = n) : (r = Up(), r === n ? (B = e, e = n) : (i = Mp(), i === n ? (B = e, e = n) : (a = wm(), a === n ? (B = e, e = n) : (V = e, e = Tl(t, r, i, a))))), e === n && (e = pm()), U[o] = {
      nextPos: B,
      result: e
    }, e);
  }
  function tte() {
    var e,
      t,
      r,
      i,
      a = B * 306 + 294,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (H++, e = B, t = cu(), t === n ? (B = e, e = n) : (r = Np(), r === n ? (B = e, e = n) : (V = e, e = El(t, r))), e === n && (e = B, t = su(), t === n ? (B = e, e = n) : (r = Np(), r === n ? (B = e, e = n) : (V = e, e = Dl(t, r))), e === n && (e = B, t = mu(), t === n ? (B = e, e = n) : (r = pm(), r === n && (r = null), i = Np(), i === n ? (B = e, e = n) : (V = e, e = Ol(t, r, i))), e === n && (e = B, t = pu(), t === n ? (B = e, e = n) : (r = Np(), r === n ? (B = e, e = n) : (V = e, e = kl(t, r)))))), H--, e === n && (t = n, H === 0 && Xl(ic)), U[a] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Om() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = B * 306 + 295,
      l = U[c];
    if (l) return B = l.nextPos, l.result;
    if (H++, t = B, r = B, i = B, e.charCodeAt(B) === 35 ? (a = hr, B++) : (a = n, H === 0 && Xl(oc)), a !== n) {
      for (o = [], Ar.test(e.charAt(B)) ? (s = e.charAt(B), B++) : (s = n, H === 0 && Xl(sc)); s !== n;) o.push(s), Ar.test(e.charAt(B)) ? (s = e.charAt(B), B++) : (s = n, H === 0 && Xl(sc));
      a = [a, o], i = a;
    } else B = i, i = n;
    return r = i === n ? i : e.substring(r, B), r === n ? (B = t, t = n) : (i = Am(), V = t, t = Al(r, i)), H--, t === n && (r = n, H === 0 && Xl(ac)), U[c] = {
      nextPos: B,
      result: t
    }, t;
  }
  function nte() {
    var e,
      t,
      r = B * 306 + 296,
      i = U[r];
    if (i) return B = i.nextPos, i.result;
    if (e = [], t = ite(), t === n && (t = Om()), t !== n) for (; t !== n;) e.push(t), t = ite(), t === n && (t = Om());else e = n;
    return U[r] = {
      nextPos: B,
      result: e
    }, e;
  }
  function rte() {
    var e,
      t,
      r,
      i = B * 306 + 297,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = Aee(), t === n ? (B = e, e = n) : (r = Np(), r === n ? (B = e, e = n) : (V = e, e = jl(t, r))), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function ite() {
    var e,
      t = B * 306 + 298,
      r = U[t];
    return r ? (B = r.nextPos, r.result) : (e = rte(), e === n && (e = km(), e === n && (e = mm())), U[t] = {
      nextPos: B,
      result: e
    }, e);
  }
  function km() {
    var e,
      t,
      r,
      i = B * 306 + 299,
      a = U[i];
    return a ? (B = a.nextPos, a.result) : (e = B, t = Oee(), t === n ? (B = e, e = n) : (r = qee(), r === n ? (B = e, e = n) : (V = e, e = Ml(t, r))), U[i] = {
      nextPos: B,
      result: e
    }, e);
  }
  function Am() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 300,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    for (H++, e = B, t = jm(), t === n && (t = null), r = [], i = B, a = W(), a === n ? (B = i, i = n) : (o = jm(), o === n && (o = null), a = [a, o], i = a); i !== n;) r.push(i), i = B, a = W(), a === n ? (B = i, i = n) : (o = jm(), o === n && (o = null), a = [a, o], i = a);
    return V = e, e = Nl(t, r), H--, t = n, H === 0 && Xl(cc), U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function W() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = B * 306 + 301,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (e = ate(), e === n) {
      if (e = B, t = ote(), t !== n) {
        for (r = [], i = B, a = jm(), a === n ? (B = i, i = n) : (o = W(), o === n ? (B = i, i = n) : (V = i, i = Pl(t, a, o))); i !== n;) r.push(i), i = B, a = jm(), a === n ? (B = i, i = n) : (o = W(), o === n ? (B = i, i = n) : (V = i, i = Pl(t, a, o)));
        V = e, e = Fl(t, r);
      } else B = e, e = n;
    }
    return U[s] = {
      nextPos: B,
      result: e
    }, e;
  }
  function ate() {
    var t,
      r,
      i,
      a,
      o,
      s = B * 306 + 302,
      c = U[s];
    if (c) return B = c.nextPos, c.result;
    if (t = B, r = B, e.substr(B, 2) === gr ? (i = gr, B += 2) : (i = n, H === 0 && Xl(lc)), i !== n) {
      for (a = [], Ar.test(e.charAt(B)) ? (o = e.charAt(B), B++) : (o = n, H === 0 && Xl(sc)); o !== n;) a.push(o), Ar.test(e.charAt(B)) ? (o = e.charAt(B), B++) : (o = n, H === 0 && Xl(sc));
      i = [i, a], r = i;
    } else B = r, r = n;
    return t = r === n ? r : e.substring(t, B), U[s] = {
      nextPos: B,
      result: t
    }, t;
  }
  function ote() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c,
      l = B * 306 + 303,
      u = U[l];
    if (u) return B = u.nextPos, u.result;
    if (t = B, r = B, e.substr(B, 2) === _r ? (i = _r, B += 2) : (i = n, H === 0 && Xl(uc)), i !== n) {
      for (a = [], o = B, s = B, H++, e.substr(B, 2) === vr ? (c = vr, B += 2) : (c = n, H === 0 && Xl(dc)), H--, c === n ? s = void 0 : (B = s, s = n), s === n ? (B = o, o = n) : (e.length > B ? (c = e.charAt(B), B++) : (c = n, H === 0 && Xl(fc)), c === n ? (B = o, o = n) : (V = o, o = Il(c))); o !== n;) a.push(o), o = B, s = B, H++, e.substr(B, 2) === vr ? (c = vr, B += 2) : (c = n, H === 0 && Xl(dc)), H--, c === n ? s = void 0 : (B = s, s = n), s === n ? (B = o, o = n) : (e.length > B ? (c = e.charAt(B), B++) : (c = n, H === 0 && Xl(fc)), c === n ? (B = o, o = n) : (V = o, o = Il(c)));
      e.substr(B, 2) === vr ? (o = vr, B += 2) : (o = n, H === 0 && Xl(dc)), o === n ? (B = r, r = n) : (i = [i, a, o], r = i);
    } else B = r, r = n;
    return t = r === n ? r : e.substring(t, B), U[l] = {
      nextPos: B,
      result: t
    }, t;
  }
  function jm() {
    var t,
      r,
      i,
      a = B * 306 + 304,
      o = U[a];
    if (o) return B = o.nextPos, o.result;
    if (t = B, r = [], jr.test(e.charAt(B)) ? (i = e.charAt(B), B++) : (i = n, H === 0 && Xl(pc)), i !== n) for (; i !== n;) r.push(i), jr.test(e.charAt(B)) ? (i = e.charAt(B), B++) : (i = n, H === 0 && Xl(pc));else r = n;
    return t = r === n ? r : e.substring(t, B), U[a] = {
      nextPos: B,
      result: t
    }, t;
  }
  function Mm() {
    var t,
      r,
      i,
      a = B * 306 + 305,
      o = U[a];
    return o ? (B = o.nextPos, o.result) : (t = B, r = B, H++, br.test(e.charAt(B)) ? (i = e.charAt(B), B++) : (i = n, H === 0 && Xl(Ts)), H--, i === n ? r = void 0 : (B = r, r = n), r === n ? (B = t, t = n) : (i = Am(), V = t, t = aee(i)), U[a] = {
      nextPos: B,
      result: t
    }, t);
  }
  let Nm = {
      options: t,
      location: Hl,
      text: Vl
    },
    {
      getLocation: Pm,
      node: Fm,
      makeScope: Im,
      warn: ste,
      pushScope: Lm,
      popScope: Rm,
      setScopeEnd: zm,
      createFunctionPrototype: cte,
      addFunctionCallReference: lte,
      createFunctionDefinition: ute,
      addTypeReference: dte,
      addTypeIfFound: Bm,
      createType: fte,
      addOrCreateBindingReference: Vm,
      createBindings: Hm,
      groupCases: pte
    } = Qet(Nm);
  if (Bl = a(), Bl !== n && B === e.length) return Bl;
  throw Bl !== n && B < e.length && Xl(Kl()), Zl(zl, Rl < e.length ? e.charAt(Rl) : null, Rl < e.length ? Yl(Rl, Rl + 1) : Yl(Rl, Rl));
}

var itt = Net($et);
var z5 = wet({
  program: function (e) {
    return z5(e.wsStart) + z5(e.program);
  },
  preprocessor: function (e) {
    return z5(e.line) + z5(e._);
  },
  keyword: function (e) {
    return z5(e.token) + z5(e.whitespace);
  },
  precision: function (e) {
    return z5(e.prefix) + z5(e.qualifier) + z5(e.specifier);
  },
  expression_statement: function (e) {
    return z5(e.expression) + z5(e.semi);
  },
  if_statement: function (e) {
    return z5(e.if) + z5(e.lp) + z5(e.condition) + z5(e.rp) + z5(e.body) + z5(e.else);
  },
  switch_statement: function (e) {
    return z5(e.switch) + z5(e.lp) + z5(e.expression) + z5(e.rp) + z5(e.lb) + z5(e.cases) + z5(e.rb);
  },
  break_statement: function (e) {
    return z5(e.break) + z5(e.semi);
  },
  do_statement: function (e) {
    return z5(e.do) + z5(e.body) + z5(e.while) + z5(e.lp) + z5(e.expression) + z5(e.rp) + z5(e.semi);
  },
  continue_statement: function (e) {
    return z5(e.continue) + z5(e.semi);
  },
  return_statement: function (e) {
    return z5(e.return) + z5(e.expression) + z5(e.semi);
  },
  discard_statement: function (e) {
    return z5(e.discard) + z5(e.semi);
  },
  while_statement: function (e) {
    return z5(e.while) + z5(e.lp) + z5(e.condition) + z5(e.rp) + z5(e.body);
  },
  for_statement: function (e) {
    return z5(e.for) + z5(e.lp) + z5(e.init) + z5(e.initSemi) + z5(e.condition) + z5(e.conditionSemi) + z5(e.operation) + z5(e.rp) + z5(e.body);
  },
  condition_expression: function (e) {
    return z5(e.specified_type) + z5(e.identifier) + z5(e.operator) + z5(e.initializer);
  },
  declaration_statement: function (e) {
    return z5(e.declaration) + z5(e.semi);
  },
  fully_specified_type: function (e) {
    return z5(e.qualifiers) + z5(e.specifier);
  },
  layout_qualifier: function (e) {
    return z5(e.layout) + z5(e.lp) + B5(e.qualifiers, e.commas) + z5(e.rp);
  },
  layout_qualifier_id: function (e) {
    return z5(e.identifier) + z5(e.operator) + z5(e.expression);
  },
  switch_case: function (e) {
    return z5(e.case) + z5(e.test) + z5(e.colon) + z5(e.statements);
  },
  default_case: function (e) {
    return z5(e.default) + z5(e.colon) + z5(e.statements);
  },
  declaration: function (e) {
    return z5(e.identifier) + z5(e.quantifier) + z5(e.equal) + z5(e.initializer);
  },
  declarator_list: function (e) {
    return z5(e.specified_type) + B5(e.declarations, e.commas);
  },
  type_specifier: function (e) {
    return z5(e.specifier) + z5(e.quantifier);
  },
  array_specifier: function (e) {
    return z5(e.lb) + z5(e.expression) + z5(e.rb);
  },
  identifier: function (e) {
    return e.identifier + z5(e.whitespace);
  },
  type_name: function (e) {
    return e.identifier + z5(e.whitespace);
  },
  function_header: function (e) {
    return z5(e.returnType) + z5(e.name) + z5(e.lp);
  },
  function_prototype: function (e) {
    return z5(e.header.returnType) + z5(e.header.name) + z5(e.header.lp) + (e.parameters ? B5(e.parameters, e.commas) : ``) + z5(e.rp);
  },
  parameter_declaration: function (e) {
    return z5(e.qualifier) + z5(e.specifier) + z5(e.identifier) + z5(e.quantifier);
  },
  compound_statement: function (e) {
    return z5(e.lb) + z5(e.statements) + z5(e.rb);
  },
  function: function (e) {
    return z5(e.prototype) + z5(e.body);
  },
  function_call: function (e) {
    return z5(e.identifier) + z5(e.lp) + z5(e.args) + z5(e.rp);
  },
  postfix: function (e) {
    return z5(e.expression) + z5(e.postfix);
  },
  quantifier: function (e) {
    return z5(e.lb) + z5(e.expression) + z5(e.rb);
  },
  quantified_identifier: function (e) {
    return z5(e.identifier) + z5(e.quantifier);
  },
  field_selection: function (e) {
    return z5(e.dot) + z5(e.selection);
  },
  subroutine_qualifier: function (e) {
    return z5(e.subroutine) + z5(e.lp) + z5(e.type_names) + z5(e.commas) + z5(e.rp);
  },
  assignment: function (e) {
    return z5(e.left) + z5(e.operator) + z5(e.right);
  },
  ternary: function (e) {
    return z5(e.expression) + z5(e.question) + z5(e.left) + z5(e.colon) + z5(e.right);
  },
  binary: function (e) {
    return z5(e.left) + z5(e.operator) + z5(e.right);
  },
  group: function (e) {
    return z5(e.lp) + z5(e.expression) + z5(e.rp);
  },
  unary: function (e) {
    return z5(e.operator) + z5(e.expression);
  },
  float_constant: function (e) {
    return z5(e.token) + z5(e.whitespace);
  },
  double_constant: function (e) {
    return z5(e.token) + z5(e.whitespace);
  },
  int_constant: function (e) {
    return z5(e.token) + z5(e.whitespace);
  },
  uint_constant: function (e) {
    return z5(e.token) + z5(e.whitespace);
  },
  bool_constant: function (e) {
    return z5(e.token) + z5(e.whitespace);
  },
  literal: function (e) {
    return z5(e.literal) + z5(e.whitespace);
  },
  struct: function (e) {
    return z5(e.struct) + z5(e.typeName) + z5(e.lb) + z5(e.declarations) + z5(e.rb);
  },
  struct_declaration: function (e) {
    return z5(e.declaration) + z5(e.semi);
  },
  interface_declarator: function (e) {
    return z5(e.qualifiers) + z5(e.interface_type) + z5(e.lp) + z5(e.declarations) + z5(e.rp) + z5(e.identifier);
  },
  struct_declarator: function (e) {
    return z5(e.specified_type) + B5(e.declarations, e.commas);
  },
  initializer_list: function (e) {
    return z5(e.lb) + B5(e.initializers, e.commas) + z5(e.rb);
  },
  qualifier_declarator: function (e) {
    return z5(e.qualifiers) + B5(e.declarations, e.commas);
  }
});
var B5 = Tet(z5);
var V5 = wet({
  program: function (e) {
    return V5(e.program) + V5(e.wsEnd);
  },
  segment: function (e) {
    return V5(e.blocks);
  },
  text: function (e) {
    return V5(e.text);
  },
  literal: function (e) {
    return V5(e.wsStart) + V5(e.literal) + V5(e.wsEnd);
  },
  identifier: function (e) {
    return V5(e.identifier) + V5(e.wsEnd);
  },
  binary: function (e) {
    return V5(e.left) + V5(e.operator) + V5(e.right);
  },
  group: function (e) {
    return V5(e.lp) + V5(e.expression) + V5(e.rp);
  },
  unary: function (e) {
    return V5(e.operator) + V5(e.expression);
  },
  unary_defined: function (e) {
    return V5(e.operator) + V5(e.lp) + V5(e.identifier) + V5(e.rp);
  },
  int_constant: function (e) {
    return V5(e.token) + V5(e.wsEnd);
  },
  elseif: function (e) {
    return V5(e.token) + V5(e.expression) + V5(e.wsEnd) + V5(e.body);
  },
  if: function (e) {
    return V5(e.token) + V5(e.expression) + V5(e.wsEnd) + V5(e.body);
  },
  ifdef: function (e) {
    return V5(e.token) + V5(e.identifier) + V5(e.wsEnd) + V5(e.body);
  },
  ifndef: function (e) {
    return V5(e.token) + V5(e.identifier) + V5(e.wsEnd) + V5(e.body);
  },
  else: function (e) {
    return V5(e.token) + V5(e.wsEnd) + V5(e.body);
  },
  error: function (e) {
    return V5(e.error) + V5(e.message) + V5(e.wsEnd);
  },
  undef: function (e) {
    return V5(e.undef) + V5(e.identifier) + V5(e.wsEnd);
  },
  define: function (e) {
    return V5(e.wsStart) + V5(e.define) + V5(e.identifier) + V5(e.body) + V5(e.wsEnd);
  },
  define_arguments: function (e) {
    return V5(e.wsStart) + V5(e.define) + V5(e.identifier) + V5(e.lp) + V5(e.args) + V5(e.rp) + V5(e.body) + V5(e.wsEnd);
  },
  conditional: function (e) {
    return V5(e.wsStart) + V5(e.ifPart) + V5(e.elseIfParts) + V5(e.elsePart) + V5(e.endif) + V5(e.wsEnd);
  },
  version: function (e) {
    return V5(e.version) + V5(e.value) + V5(e.profile) + V5(e.wsEnd);
  },
  pragma: function (e) {
    return V5(e.pragma) + V5(e.body) + V5(e.wsEnd);
  },
  line: function (e) {
    return V5(e.line) + V5(e.value) + V5(e.wsEnd);
  },
  extension: function (e) {
    return V5(e.extension) + V5(e.name) + V5(e.colon) + V5(e.behavior) + V5(e.wsEnd);
  }
});
var H5 = function () {
  return H5 = Object.assign || function (e) {
    for (var t, n = 1, r = arguments.length; n < r; n++) for (var i in t = arguments[n], t) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
    return e;
  }, H5.apply(this, arguments);
};
var att = function (e, t, n) {
  if (n || arguments.length === 2) for (var r = 0, i = t.length, a; r < i; r++) (a || !(r in t)) && (a ||= Array.prototype.slice.call(t, 0, r), a[r] = t[r]);
  return e.concat(a || Array.prototype.slice.call(t));
};
var ott = function (e) {
  var t = [...arguments].slice(1);
  return Object.entries(e).reduce(function (e, n) {
    var r,
      i = n[0],
      a = n[1];
    return H5(H5({}, e), !t.includes(i) && (r = {}, r[i] = a, r));
  }, {});
};
var stt = function (e) {
  for (var t, n = 0, r = [], i = ``, a = 0; a < e.length; a++) {
    if (t = e.charAt(a), t === `(` && n++, t === `)` && n--, n === -1) return (i !== `` || r.length) && r.push(i), {
      args: r,
      length: a
    };
    t === `,` && n === 0 ? (r.push(i), i = ``) : i += t;
  }
  return null;
};
var ctt = function (e) {
  var t,
    n,
    r,
    i = ``,
    a = 1,
    o = 0,
    s = 0;
  for (t = 0; t < e.length; t++) n = e.substring(t, t + 1), r = e.substring(t + 1, t + 2), n == `/` && r == `/` && !o && !s ? (o = a, t++) : (n == `
` && o && (o = 0), n == `/` && r == `*` && !s && !o ? (s = a, t++) : n == `*` && r == `/` && s ? (s == a && (i += ` `), s = 0, t++) : (!s && !o || n == `
`) && (i += n, a++));
  return i;
};
var ltt = function (e) {
  return e.replace(/\s+##\s+/g, ``);
};
var utt = function (e, t) {
  var n = function (e) {
    var r = t[e.type];
    if (!r) throw Error(`No evaluate() evaluator for ${e.type}`);
    return r(e, n);
  };
  return n(e);
};
var dtt = function (e, t, n, r) {
  for (var i = `\\b${t}\\s*\\(`, a = new RegExp(i, `m`), o = ``, s = r, c, l = function () {
      var r = stt(s.substring(c.index + c[0].length));
      if (r === null) throw Error(`${s.match(a)} unterminated macro invocation`);
      var i = (n.args || []).filter(function (e) {
          return e.literal !== `,`;
        }),
        l = r.args,
        u = r.length,
        d = c[0].length + u + 1;
      if (l.length > i.length) throw Error(`'${t}': Too many arguments for macro`);
      if (l.length < i.length) throw Error(`'${t}': Not enough arguments for macro`);
      var f = i.map(function (e) {
          return e.identifier;
        }),
        p = f.reduce(function (t, n, r) {
          var i;
          return H5(H5({}, t), (i = {}, i[n] = U5(l[r].trim(), e), i));
        }, {}),
        m = U5(ltt(n.body.replace(RegExp(`(` + f.map(function (e) {
          return `\\b${e}\\b`;
        }).join(`|`) + `)`, `g`), function (e) {
          return e in p ? p[e] : e;
        })), ott(e, t)),
        h = c.index + m.length,
        g = s.replace(s.substring(c.index, c.index + d), m);
      o += g.substring(0, h), s = g.substring(h);
    }; c = a.exec(s);) l();
  return o + s;
};
var ftt = function (e, t, n, r) {
  var i = RegExp(`\\b${t}\\b`, `g`),
    a = r;
  if (i.test(r)) {
    var o = U5(n.body || ``, ott(e, t));
    a = ltt(r.replace(RegExp(`\\b${t}\\b`, `g`), o));
  }
  return a;
};
var U5 = function (e, t) {
  return Object.entries(t).reduce(function (e, n) {
    var r = n[0],
      i = n[1];
    return i.args ? dtt(t, r, i, e) : ftt(t, r, i, e);
  }, e);
};
var ptt = function (e) {
  return !!e;
};
var mtt = function (e) {
  [...arguments].slice(1).forEach(function (t) {
    vtt(t, {
      unary_defined: {
        enter: function (e) {
          e.skip();
        }
      },
      identifier: {
        enter: function (t) {
          t.node.identifier = U5(t.node.identifier, e);
        }
      }
    });
  });
};
var htt = function (e, t) {
  if (t.type === `if`) return gtt(t.expression, e);
  if (t.type === `ifdef`) return t.identifier.identifier in e;
  if (t.type === `ifndef`) return !(t.identifier.identifier in e);
};
var gtt = function (e, t) {
  return utt(e, {
    int_constant: function (e) {
      return parseInt(e.token, 10);
    },
    unary_defined: function (e) {
      return e.identifier.identifier in t;
    },
    identifier: function (e) {
      return e.identifier;
    },
    group: function (e, t) {
      return t(e.expression);
    },
    binary: function (e, t) {
      var n = e.left,
        r = e.right,
        i = e.operator.literal;
      switch (i) {
        case `*`:
          return t(n) * t(r);
        case `/`:
          return t(n) / t(r);
        case `%`:
          return t(n) % t(r);
        case `+`:
          return t(n) + t(r);
        case `-`:
          return t(n) - t(r);
        case `<<`:
          return t(n) << t(r);
        case `>>`:
          return t(n) >> t(r);
        case `<`:
          return t(n) < t(r);
        case `>`:
          return t(n) > t(r);
        case `<=`:
          return t(n) <= t(r);
        case `>=`:
          return t(n) >= t(r);
        case `==`:
          return t(n) == t(r);
        case `!=`:
          return t(n) != t(r);
        case `&`:
          return t(n) & t(r);
        case `^`:
          return t(n) ^ t(r);
        case `|`:
          return t(n) | t(r);
        case `&&`:
          return t(n) && t(r);
        case `||`:
          return t(n) || t(r);
        default:
          throw Error(`Preprocessing error: Unknown binary operator ${i}`);
      }
    },
    unary: function (e, t) {
      switch (e.operator.literal) {
        case `+`:
          return t(e.expression);
        case `-`:
          return -1 * t(e.expression);
        case `!`:
          return !t(e.expression);
        case `~`:
          return ~t(e.expression);
        default:
          throw Error(`Preprocessing error: Unknown unary operator ${e.operator.literal}`);
      }
    }
  });
};
var _tt = function (e) {
  return e === void 0 && (e = {}), function (t) {
    var n = e?.[t.node.type];
    return typeof n == `function` ? n(t) : n;
  };
};
var vtt = A5;
var W5 = function (e) {
  return e;
};
var ytt = function (e, t) {
  return t === void 0 && (t = {}), e.replace(/\\[\n\r]/g, ``);
};
var btt = function (e, t) {
  t === void 0 && (t = {});
  var n = Object.entries(t.defines || {}).reduce(function (e, t) {
      var n,
        r = t[0],
        i = t[1];
      return H5(H5({}, e), (n = {}, n[r] = {
        body: i
      }, n));
    }, {}),
    r = _tt(t.preserve);
  return vtt(e, {
    conditional: {
      enter: function (e) {
        var t = W5(e),
          i = t.node;
        r(t) || (mtt.apply(void 0, att([n], att([i.ifPart.expression], i.elseIfParts.map(function (e) {
          return e.expression;
        }), true).filter(ptt), false)), htt(n, i.ifPart) ? t.replaceWith(i.ifPart.body) : i.elseIfParts.reduce(function (e, r) {
          return e || gtt(r.expression, n) && (t.replaceWith(r.body), true);
        }, false) || (i.elsePart ? t.replaceWith(i.elsePart.body) : t.remove()));
      }
    },
    text: {
      enter: function (e) {
        var t = W5(e);
        t.node.text = U5(t.node.text, n);
      }
    },
    define_arguments: {
      enter: function (e) {
        var t = W5(e),
          i = t.node,
          a = i.identifier.identifier,
          o = i.body;
        n[a] = {
          args: i.args,
          body: o
        }, !r(t) && t.remove();
      }
    },
    define: {
      enter: function (e) {
        var t = W5(e),
          i = t.node,
          a = i.identifier.identifier;
        n[a] = {
          body: i.body
        }, !r(t) && t.remove();
      }
    },
    undef: {
      enter: function (e) {
        var t = W5(e);
        delete n[t.node.identifier.identifier], !r(t) && t.remove();
      }
    },
    error: {
      enter: function (e) {
        var n = W5(e);
        if (t.stopOnError) throw Error(n.node.message);
        !r(n) && n.remove();
      }
    },
    pragma: {
      enter: function (e) {
        var t = W5(e);
        !r(t) && t.remove();
      }
    },
    version: {
      enter: function (e) {
        var t = W5(e);
        !r(t) && t.remove();
      }
    },
    extension: {
      enter: function (e) {
        var t = W5(e);
        !r(t) && t.remove();
      }
    },
    line: {
      enter: function (e) {
        var t = W5(e);
        !r(t) && t.remove();
      }
    }
  }), e;
};
var xtt = defineExports({
  SyntaxError: () => G5,
  parse: () => wtt
});
function Stt(e, t) {
  function n() {
    this.constructor = e;
  }
  n.prototype = t.prototype, e.prototype = new n();
}

function G5(e, t, n, r) {
  var i = Error.call(this, e);
  return Object.setPrototypeOf && Object.setPrototypeOf(i, G5.prototype), i.expected = t, i.found = n, i.location = r, i.name = `SyntaxError`, i;
}

Stt(G5, Error);
function Ctt(e, t, n) {
  return n ||= ` `, e.length > t ? e : (t -= e.length, n += n.repeat(t), e + n.slice(0, t));
}

G5.prototype.format = function (e) {
  var t = `Error: ` + this.message;
  if (this.location) {
    for (var n = null, r = 0; r < e.length; r++) if (e[r].source === this.location.source) {
      n = e[r].text.split(/\r\n|\n|\r/g);
      break;
    }
    var i = this.location.start,
      a = this.location.source + `:` + i.line + `:` + i.column;
    if (n) {
      var o = this.location.end,
        s = Ctt(``, i.line.toString().length),
        c = n[i.line - 1],
        l = i.line === o.line ? o.column : c.length + 1;
      t += `
 --> ` + a + `
` + s + ` |
` + i.line + ` | ` + c + `
` + s + ` | ` + Ctt(``, i.column - 1) + Ctt(``, l - i.column, `^`);
    } else t += `
 at ` + a;
  }
  return t;
}, G5.buildMessage = function (e, t) {
  var n = {
    literal: function (e) {
      return `"` + i(e.text) + `"`;
    },
    class: function (e) {
      var t = e.parts.map(function (e) {
        return Array.isArray(e) ? a(e[0]) + `-` + a(e[1]) : a(e);
      });
      return `[` + (e.inverted ? `^` : ``) + t + `]`;
    },
    any: function () {
      return `any character`;
    },
    end: function () {
      return `end of input`;
    },
    other: function (e) {
      return e.description;
    }
  };
  function r(e) {
    return e.charCodeAt(0).toString(16).toUpperCase();
  }
  function i(e) {
    return e.replace(/\\/g, `\\\\`).replace(/"/g, `\\"`).replace(/\0/g, `\\0`).replace(/\t/g, `\\t`).replace(/\n/g, `\\n`).replace(/\r/g, `\\r`).replace(/[\x00-\x0F]/g, function (e) {
      return `\\x0` + r(e);
    }).replace(/[\x10-\x1F\x7F-\x9F]/g, function (e) {
      return `\\x` + r(e);
    });
  }
  function a(e) {
    return e.replace(/\\/g, `\\\\`).replace(/\]/g, `\\]`).replace(/\^/g, `\\^`).replace(/-/g, `\\-`).replace(/\0/g, `\\0`).replace(/\t/g, `\\t`).replace(/\n/g, `\\n`).replace(/\r/g, `\\r`).replace(/[\x00-\x0F]/g, function (e) {
      return `\\x0` + r(e);
    }).replace(/[\x10-\x1F\x7F-\x9F]/g, function (e) {
      return `\\x` + r(e);
    });
  }
  function o(e) {
    return n[e.type](e);
  }
  function s(e) {
    var t = e.map(o),
      n,
      r;
    if (t.sort(), t.length > 0) {
      for (n = 1, r = 1; n < t.length; n++) t[n - 1] !== t[n] && (t[r] = t[n], r++);
      t.length = r;
    }
    switch (t.length) {
      case 1:
        return t[0];
      case 2:
        return t[0] + ` or ` + t[1];
      default:
        return t.slice(0, -1).join(`, `) + `, or ` + t[t.length - 1];
    }
  }
  function c(e) {
    return e ? `"` + i(e) + `"` : `end of input`;
  }
  return `Expected ` + s(e) + ` but ` + c(t) + ` found.`;
};
function wtt(e, t) {
  t = t === void 0 ? {} : t;
  var n = {},
    r = t.grammarSource,
    i = {
      start: zn
    },
    a = zn,
    o = `<<`,
    s = `>>`,
    c = `<=`,
    l = `>=`,
    u = `==`,
    d = `!=`,
    f = `&&`,
    p = `||`,
    m = `(`,
    h = `)`,
    g = `,`,
    _ = `!`,
    v = `-`,
    y = `~`,
    b = `+`,
    x = `*`,
    S = `/`,
    C = `%`,
    w = `<`,
    T = `>`,
    E = `|`,
    D = `^`,
    O = `&`,
    k = `:`,
    A = `#`,
    j = `define`,
    M = `line`,
    N = `undef`,
    P = `error`,
    F = `pragma`,
    I = `defined`,
    L = `if`,
    ee = `ifdef`,
    te = `ifndef`,
    R = `elif`,
    ne = `else`,
    re = `endif`,
    ie = `version`,
    ae = `extension`,
    oe = `0`,
    se = `//`,
    ce = `/*`,
    le = `*/`,
    ue = /^[A-Za-z_]/,
    de = /^[A-Za-z_0-9]/,
    fe = /^[uU]/,
    pe = /^[1-9]/,
    me = /^[0-7]/,
    he = /^[xX]/,
    ge = /^[0-9a-fA-F]/,
    _e = /^[0-9]/,
    ve = /^[\n\r]/,
    ye = /^[^\n\r]/,
    be = /^[ \t]/,
    xe = An(`<<`, false),
    Se = An(`>>`, false),
    Ce = An(`<=`, false),
    we = An(`>=`, false),
    Te = An(`==`, false),
    Ee = An(`!=`, false),
    De = An(`&&`, false),
    Oe = An(`||`, false),
    ke = An(`(`, false),
    Ae = An(`)`, false),
    je = An(`,`, false),
    Me = An(`!`, false),
    Ne = An(`-`, false),
    Pe = An(`~`, false),
    Fe = An(`+`, false),
    Ie = An(`*`, false),
    Le = An(`/`, false),
    Re = An(`%`, false),
    ze = An(`<`, false),
    Be = An(`>`, false),
    Ve = An(`|`, false),
    He = An(`^`, false),
    Ue = An(`&`, false),
    We = An(`:`, false),
    Ge = An(`#`, false),
    Ke = An(`define`, false),
    qe = An(`line`, false),
    Je = An(`undef`, false),
    Ye = An(`error`, false),
    Xe = An(`pragma`, false),
    Ze = An(`defined`, false),
    Qe = An(`if`, false),
    $e = An(`ifdef`, false),
    et = An(`ifndef`, false),
    tt = An(`elif`, false),
    nt = An(`else`, false),
    rt = An(`endif`, false),
    it = An(`version`, false),
    at = An(`extension`, false),
    ot = jn([[`A`, `Z`], [`a`, `z`], `_`], false, false),
    st = jn([[`A`, `Z`], [`a`, `z`], `_`, [`0`, `9`]], false, false),
    ct = Pn(`number`),
    lt = jn([`u`, `U`], false, false),
    ut = jn([[`1`, `9`]], false, false),
    dt = An(`0`, false),
    ft = jn([[`0`, `7`]], false, false),
    pt = jn([`x`, `X`], false, false),
    mt = jn([[`0`, `9`], [`a`, `f`], [`A`, `F`]], false, false),
    ht = jn([[`0`, `9`]], false, false),
    gt = Pn(`control line`),
    _t = jn([`
`, `\r`], false, false),
    vt = Pn(`token string`),
    yt = jn([`
`, `\r`], true, false),
    bt = Pn(`text`),
    xt = Pn(`if`),
    St = Pn(`primary expression`),
    Ct = Pn(`unary expression`),
    wt = Pn(`multiplicative expression`),
    Tt = Pn(`additive expression`),
    Et = Pn(`shift expression`),
    Dt = Pn(`relational expression`),
    Ot = Pn(`equality expression`),
    kt = Pn(`and expression`),
    At = Pn(`exclusive or expression`),
    jt = Pn(`inclusive or expression`),
    Mt = Pn(`logical and expression`),
    Nt = Pn(`logical or expression`),
    Pt = Pn(`constant expression`),
    Ft = Pn(`whitespace or comment`),
    It = An(`//`, false),
    Lt = An(`/*`, false),
    Rt = An(`*/`, false),
    zt = Mn(),
    Bt = Pn(`whitespace`),
    Vt = jn([` `, `	`], false, false),
    Ht = function (e, t) {
      return oi(`program`, {
        program: e.blocks,
        wsEnd: t
      });
    },
    Ut = function (e, t) {
      return oi(`int_constant`, {
        token: e,
        wsEnd: t
      });
    },
    Wt = function (e, t) {
      return oi(`literal`, {
        literal: e,
        wsEnd: t
      });
    },
    Gt = function (e) {
      return `#`;
    },
    Kt = function (e, t, n) {
      return oi(`literal`, {
        literal: t,
        wsStart: e,
        wsEnd: n
      });
    },
    qt = function (e, t) {
      return oi(`identifier`, {
        identifier: e,
        wsEnd: t
      });
    },
    Jt = function (e) {
      return oi(`identifier`, {
        identifier: e
      });
    },
    Yt = function (e) {
      return oi(`text`, {
        text: e.join(``)
      });
    },
    Xt = function (e) {
      return oi(`segment`, {
        blocks: e
      });
    },
    Zt = function (e, t, n, r, i) {
      return [r, ...i.flat()];
    },
    Qt = function (e, t, n, r, i, a) {
      return oi(`define_arguments`, {
        define: e,
        identifier: t,
        lp: n,
        args: r || [],
        rp: i,
        body: a
      });
    },
    $t = function (e, t, n) {
      return oi(`define`, {
        define: e,
        identifier: t,
        body: n
      });
    },
    en = function (e, t) {
      return oi(`line`, {
        line: e,
        value: t
      });
    },
    tn = function (e, t) {
      return oi(`undef`, {
        undef: e,
        identifier: t
      });
    },
    nn = function (e, t) {
      return oi(`error`, {
        error: e,
        message: t
      });
    },
    rn = function (e, t) {
      return oi(`pragma`, {
        pragma: e,
        body: t
      });
    },
    an = function (e, t, n) {
      return oi(`version`, {
        version: e,
        value: t,
        profile: n
      });
    },
    on = function (e, t, n, r) {
      return oi(`extension`, {
        extension: e,
        name: t,
        colon: n,
        behavior: r
      });
    },
    sn = function (e, t) {
      return {
        ...e,
        wsEnd: t
      };
    },
    cn = function (e, t, n) {
      return {
        ...e,
        body: n,
        wsEnd: t
      };
    },
    ln = function (e, t, n, r, i) {
      return oi(`elseif`, {
        token: t,
        expression: n,
        wsEnd: r,
        body: i
      });
    },
    un = function (e, t, n, r, i) {
      return oi(`else`, {
        token: n,
        wsEnd: r,
        body: i
      });
    },
    dn = function (e, t, n, r, i) {
      return oi(`conditional`, {
        ifPart: e,
        elseIfParts: t,
        elsePart: n,
        endif: r,
        wsEnd: i
      });
    },
    fn = function (e, t) {
      return oi(`ifdef`, {
        token: e,
        identifier: t
      });
    },
    pn = function (e, t) {
      return oi(`ifndef`, {
        token: e,
        identifier: t
      });
    },
    mn = function (e, t) {
      return oi(`if`, {
        token: e,
        expression: t
      });
    },
    hn = function (e, t, n) {
      return oi(`group`, {
        lp: e,
        expression: t,
        rp: n
      });
    },
    gn = function (e, t, n, r) {
      return oi(`unary_defined`, {
        operator: e,
        lp: t,
        identifier: n,
        rp: r
      });
    },
    _n = function (e, t) {
      return oi(`unary`, {
        operator: e,
        expression: t
      });
    },
    vn = function (e, t) {
      return ui(e, t);
    },
    yn = function (e, t) {
      return li(e, t);
    },
    bn = function (e, t, n) {
      return si(t, n);
    },
    xn = function (e, t) {
      return si(e, t.flat());
    },
    Sn = function (e) {
      return e;
    },
    Cn = function (e) {
      return e;
    },
    z = 0,
    wn = [{
      line: 1,
      column: 1
    }],
    Tn = 0,
    En = [],
    Dn = 0,
    On = {},
    kn;
  if (`startRule` in t) {
    if (!(t.startRule in i)) throw Error(`Can't start parsing from rule "` + t.startRule + `".`);
    a = i[t.startRule];
  }
  function An(e, t) {
    return {
      type: `literal`,
      text: e,
      ignoreCase: t
    };
  }
  function jn(e, t, n) {
    return {
      type: `class`,
      parts: e,
      inverted: t,
      ignoreCase: n
    };
  }
  function Mn() {
    return {
      type: `any`
    };
  }
  function Nn() {
    return {
      type: `end`
    };
  }
  function Pn(e) {
    return {
      type: `other`,
      description: e
    };
  }
  function Fn(t) {
    var n = wn[t],
      r;
    if (n) return n;
    for (r = t - 1; !wn[r];) r--;
    for (n = wn[r], n = {
      line: n.line,
      column: n.column
    }; r < t;) e.charCodeAt(r) === 10 ? (n.line++, n.column = 1) : n.column++, r++;
    return wn[t] = n, n;
  }
  function In(e, t) {
    var n = Fn(e),
      i = Fn(t);
    return {
      source: r,
      start: {
        offset: e,
        line: n.line,
        column: n.column
      },
      end: {
        offset: t,
        line: i.line,
        column: i.column
      }
    };
  }
  function Ln(e) {
    z < Tn || (z > Tn && (Tn = z, En = []), En.push(e));
  }
  function Rn(e, t, n) {
    return new G5(G5.buildMessage(e, t), e, t, n);
  }
  function zn() {
    var e,
      t = z * 76 + 0,
      n = On[t];
    return n ? (z = n.nextPos, n.result) : (e = Bn(), On[t] = {
      nextPos: z,
      result: e
    }, e);
  }
  function Bn() {
    var e,
      t,
      r,
      i = z * 76 + 1,
      a = On[i];
    return a ? (z = a.nextPos, a.result) : (e = z, t = Fr(), t === n ? (z = e, e = n) : (r = ei(), e = Ht(t, r)), On[i] = {
      nextPos: z,
      result: e
    }, e);
  }
  function Vn() {
    var e,
      t,
      r,
      i = z * 76 + 2,
      a = On[i];
    return a ? (z = a.nextPos, a.result) : (e = z, t = kr(), t === n ? (z = e, e = n) : (r = ei(), e = Ut(t, r)), On[i] = {
      nextPos: z,
      result: e
    }, e);
  }
  function Hn() {
    var t,
      r,
      i,
      a = z * 76 + 3,
      s = On[a];
    return s ? (z = s.nextPos, s.result) : (t = z, e.substr(z, 2) === o ? (r = o, z += 2) : (r = n, Dn === 0 && Ln(xe)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Un() {
    var t,
      r,
      i,
      a = z * 76 + 4,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.substr(z, 2) === s ? (r = s, z += 2) : (r = n, Dn === 0 && Ln(Se)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Wn() {
    var t,
      r,
      i,
      a = z * 76 + 5,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.substr(z, 2) === c ? (r = c, z += 2) : (r = n, Dn === 0 && Ln(Ce)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Gn() {
    var t,
      r,
      i,
      a = z * 76 + 6,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.substr(z, 2) === l ? (r = l, z += 2) : (r = n, Dn === 0 && Ln(we)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Kn() {
    var t,
      r,
      i,
      a = z * 76 + 7,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.substr(z, 2) === u ? (r = u, z += 2) : (r = n, Dn === 0 && Ln(Te)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function qn() {
    var t,
      r,
      i,
      a = z * 76 + 8,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.substr(z, 2) === d ? (r = d, z += 2) : (r = n, Dn === 0 && Ln(Ee)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Jn() {
    var t,
      r,
      i,
      a = z * 76 + 9,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.substr(z, 2) === f ? (r = f, z += 2) : (r = n, Dn === 0 && Ln(De)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Yn() {
    var t,
      r,
      i,
      a = z * 76 + 10,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.substr(z, 2) === p ? (r = p, z += 2) : (r = n, Dn === 0 && Ln(Oe)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Xn() {
    var t,
      r,
      i,
      a = z * 76 + 11,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 40 ? (r = m, z++) : (r = n, Dn === 0 && Ln(ke)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Zn() {
    var t,
      r,
      i,
      a = z * 76 + 12,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 41 ? (r = h, z++) : (r = n, Dn === 0 && Ln(Ae)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Qn() {
    var t,
      r,
      i,
      a = z * 76 + 13,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 44 ? (r = g, z++) : (r = n, Dn === 0 && Ln(je)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function $n() {
    var t,
      r,
      i,
      a = z * 76 + 14,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 33 ? (r = _, z++) : (r = n, Dn === 0 && Ln(Me)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function er() {
    var t,
      r,
      i,
      a = z * 76 + 15,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 45 ? (r = v, z++) : (r = n, Dn === 0 && Ln(Ne)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function tr() {
    var t,
      r,
      i,
      a = z * 76 + 16,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 126 ? (r = y, z++) : (r = n, Dn === 0 && Ln(Pe)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function nr() {
    var t,
      r,
      i,
      a = z * 76 + 17,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 43 ? (r = b, z++) : (r = n, Dn === 0 && Ln(Fe)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function rr() {
    var t,
      r,
      i,
      a = z * 76 + 18,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 42 ? (r = x, z++) : (r = n, Dn === 0 && Ln(Ie)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function ir() {
    var t,
      r,
      i,
      a = z * 76 + 19,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 47 ? (r = S, z++) : (r = n, Dn === 0 && Ln(Le)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function ar() {
    var t,
      r,
      i,
      a = z * 76 + 20,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 37 ? (r = C, z++) : (r = n, Dn === 0 && Ln(Re)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function or() {
    var t,
      r,
      i,
      a = z * 76 + 21,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 60 ? (r = w, z++) : (r = n, Dn === 0 && Ln(ze)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function sr() {
    var t,
      r,
      i,
      a = z * 76 + 22,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 62 ? (r = T, z++) : (r = n, Dn === 0 && Ln(Be)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function cr() {
    var t,
      r,
      i,
      a = z * 76 + 23,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 124 ? (r = E, z++) : (r = n, Dn === 0 && Ln(Ve)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function lr() {
    var t,
      r,
      i,
      a = z * 76 + 24,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 94 ? (r = D, z++) : (r = n, Dn === 0 && Ln(He)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function ur() {
    var t,
      r,
      i,
      a = z * 76 + 25,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 38 ? (r = O, z++) : (r = n, Dn === 0 && Ln(Ue)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function dr() {
    var t,
      r,
      i,
      a = z * 76 + 26,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, e.charCodeAt(z) === 58 ? (r = k, z++) : (r = n, Dn === 0 && Ln(We)), r === n ? (z = t, t = n) : (i = ei(), t = Wt(r, i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function fr() {
    var t,
      r,
      i,
      a = z * 76 + 27,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, r = z, e.charCodeAt(z) === 35 ? (i = A, z++) : (i = n, Dn === 0 && Ln(Ge)), r = i === n ? i : e.substring(r, z), r === n ? (z = t, t = n) : (i = ei(), t = Gt(i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  function pr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 28,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 6) === j ? (s = j, z += 6) : (s = n, Dn === 0 && Ln(Ke)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function mr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 30,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 4) === M ? (s = M, z += 4) : (s = n, Dn === 0 && Ln(qe)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function hr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 31,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 5) === N ? (s = N, z += 5) : (s = n, Dn === 0 && Ln(Je)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function gr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 32,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 5) === P ? (s = P, z += 5) : (s = n, Dn === 0 && Ln(Ye)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function _r() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 33,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 6) === F ? (s = F, z += 6) : (s = n, Dn === 0 && Ln(Xe)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function vr() {
    var t,
      r,
      i,
      a,
      o = z * 76 + 34,
      s = On[o];
    return s ? (z = s.nextPos, s.result) : (t = z, r = ei(), e.substr(z, 7) === I ? (i = I, z += 7) : (i = n, Dn === 0 && Ln(Ze)), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[o] = {
      nextPos: z,
      result: t
    }, t);
  }
  function yr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 35,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 2) === L ? (s = L, z += 2) : (s = n, Dn === 0 && Ln(Qe)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function br() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 36,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 5) === ee ? (s = ee, z += 5) : (s = n, Dn === 0 && Ln($e)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function xr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 37,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 6) === te ? (s = te, z += 6) : (s = n, Dn === 0 && Ln(et)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Sr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 38,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 4) === R ? (s = R, z += 4) : (s = n, Dn === 0 && Ln(tt)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Cr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 39,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 4) === ne ? (s = ne, z += 4) : (s = n, Dn === 0 && Ln(nt)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function wr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 40,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 5) === re ? (s = re, z += 5) : (s = n, Dn === 0 && Ln(rt)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Tr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 41,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 7) === ie ? (s = ie, z += 7) : (s = n, Dn === 0 && Ln(it)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Er() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 42,
      l = On[c];
    return l ? (z = l.nextPos, l.result) : (t = z, r = ei(), i = z, a = z, o = fr(), o === n ? (z = a, a = n) : (e.substr(z, 9) === ae ? (s = ae, z += 9) : (s = n, Dn === 0 && Ln(at)), s === n ? (z = a, a = n) : (o = [o, s], a = o)), i = a === n ? a : e.substring(i, z), i === n ? (z = t, t = n) : (a = ai(), a === n ? (z = t, t = n) : t = Kt(r, i, a)), On[c] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Dr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 43,
      l = On[c];
    if (l) return z = l.nextPos, l.result;
    if (t = z, r = z, i = z, ue.test(e.charAt(z)) ? (a = e.charAt(z), z++) : (a = n, Dn === 0 && Ln(ot)), a !== n) {
      for (o = [], de.test(e.charAt(z)) ? (s = e.charAt(z), z++) : (s = n, Dn === 0 && Ln(st)); s !== n;) o.push(s), de.test(e.charAt(z)) ? (s = e.charAt(z), z++) : (s = n, Dn === 0 && Ln(st));
      a = [a, o], i = a;
    } else z = i, i = n;
    return r = i === n ? i : e.substring(r, z), r === n ? (z = t, t = n) : (i = ei(), t = qt(r, i)), On[c] = {
      nextPos: z,
      result: t
    }, t;
  }
  function Or() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 44,
      l = On[c];
    if (l) return z = l.nextPos, l.result;
    if (t = z, r = z, i = z, ue.test(e.charAt(z)) ? (a = e.charAt(z), z++) : (a = n, Dn === 0 && Ln(ot)), a !== n) {
      for (o = [], de.test(e.charAt(z)) ? (s = e.charAt(z), z++) : (s = n, Dn === 0 && Ln(st)); s !== n;) o.push(s), de.test(e.charAt(z)) ? (s = e.charAt(z), z++) : (s = n, Dn === 0 && Ln(st));
      a = [a, o], i = a;
    } else z = i, i = n;
    return r = i === n ? i : e.substring(r, z), r !== n && (r = Jt(r)), t = r, On[c] = {
      nextPos: z,
      result: t
    }, t;
  }
  function kr() {
    var t,
      r,
      i,
      a,
      o = z * 76 + 45,
      s = On[o];
    return s ? (z = s.nextPos, s.result) : (Dn++, t = z, r = z, i = jr(), i === n ? (z = r, r = n) : (a = Ar(), a === n && (a = null), i = [i, a], r = i), t = r === n ? r : e.substring(t, z), t === n && (t = z, r = z, i = Mr(), i === n ? (z = r, r = n) : (a = Ar(), a === n && (a = null), i = [i, a], r = i), t = r === n ? r : e.substring(t, z), t === n && (t = z, r = z, i = Nr(), i === n ? (z = r, r = n) : (a = Ar(), a === n && (a = null), i = [i, a], r = i), t = r === n ? r : e.substring(t, z))), Dn--, t === n && (r = n, Dn === 0 && Ln(ct)), On[o] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Ar() {
    var t,
      r = z * 76 + 46,
      i = On[r];
    return i ? (z = i.nextPos, i.result) : (fe.test(e.charAt(z)) ? (t = e.charAt(z), z++) : (t = n, Dn === 0 && Ln(lt)), On[r] = {
      nextPos: z,
      result: t
    }, t);
  }
  function jr() {
    var t,
      r,
      i,
      a,
      o,
      s = z * 76 + 47,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (t = z, r = z, pe.test(e.charAt(z)) ? (i = e.charAt(z), z++) : (i = n, Dn === 0 && Ln(ut)), i !== n) {
      for (a = [], o = Pr(); o !== n;) a.push(o), o = Pr();
      i = [i, a], r = i;
    } else z = r, r = n;
    return t = r === n ? r : e.substring(t, z), On[s] = {
      nextPos: z,
      result: t
    }, t;
  }
  function Mr() {
    var t,
      r,
      i,
      a,
      o = z * 76 + 48,
      s = On[o];
    if (s) return z = s.nextPos, s.result;
    if (t = z, e.charCodeAt(z) === 48 ? (r = oe, z++) : (r = n, Dn === 0 && Ln(dt)), r !== n) {
      for (i = [], me.test(e.charAt(z)) ? (a = e.charAt(z), z++) : (a = n, Dn === 0 && Ln(ft)); a !== n;) i.push(a), me.test(e.charAt(z)) ? (a = e.charAt(z), z++) : (a = n, Dn === 0 && Ln(ft));
      r = [r, i], t = r;
    } else z = t, t = n;
    return On[o] = {
      nextPos: z,
      result: t
    }, t;
  }
  function Nr() {
    var t,
      r,
      i,
      a,
      o,
      s = z * 76 + 49,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (t = z, e.charCodeAt(z) === 48 ? (r = oe, z++) : (r = n, Dn === 0 && Ln(dt)), r !== n) {
      if (he.test(e.charAt(z)) ? (i = e.charAt(z), z++) : (i = n, Dn === 0 && Ln(pt)), i !== n) {
        for (a = [], ge.test(e.charAt(z)) ? (o = e.charAt(z), z++) : (o = n, Dn === 0 && Ln(mt)); o !== n;) a.push(o), ge.test(e.charAt(z)) ? (o = e.charAt(z), z++) : (o = n, Dn === 0 && Ln(mt));
        r = [r, i, a], t = r;
      } else z = t, t = n;
    } else z = t, t = n;
    return On[s] = {
      nextPos: z,
      result: t
    }, t;
  }
  function Pr() {
    var t,
      r = z * 76 + 50,
      i = On[r];
    return i ? (z = i.nextPos, i.result) : (_e.test(e.charAt(z)) ? (t = e.charAt(z), z++) : (t = n, Dn === 0 && Ln(ht)), On[r] = {
      nextPos: z,
      result: t
    }, t);
  }
  function Fr() {
    var e,
      t,
      r,
      i,
      a,
      o = z * 76 + 51,
      s = On[o];
    if (s) return z = s.nextPos, s.result;
    if (e = z, t = [], r = Ir(), r === n) {
      if (r = z, i = [], a = Rr(), a !== n) for (; a !== n;) i.push(a), a = Rr();else i = n;
      i !== n && (i = Yt(i)), r = i;
    }
    if (r !== n) {
      for (; r !== n;) if (t.push(r), r = Ir(), r === n) {
        if (r = z, i = [], a = Rr(), a !== n) for (; a !== n;) i.push(a), a = Rr();else i = n;
        i !== n && (i = Yt(i)), r = i;
      }
    } else t = n;
    return t !== n && (t = Xt(t)), e = t, On[o] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Ir() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c,
      l,
      u,
      d,
      f,
      p = z * 76 + 52,
      m = On[p];
    if (m) return z = m.nextPos, m.result;
    if (Dn++, t = zr(), t === n) {
      if (t = z, r = z, i = pr(), i !== n) {
        if (a = Or(), a !== n) {
          if (o = Xn(), o !== n) {
            if (s = z, c = Dr(), c !== n) {
              for (l = [], u = z, d = Qn(), d === n ? (z = u, u = n) : (f = Dr(), f === n ? (z = u, u = n) : (d = [d, f], u = d)); u !== n;) l.push(u), u = z, d = Qn(), d === n ? (z = u, u = n) : (f = Dr(), f === n ? (z = u, u = n) : (d = [d, f], u = d));
              s = Zt(i, a, o, c, l);
            } else z = s, s = n;
            s === n && (s = null), c = Zn(), c === n ? (z = r, r = n) : (l = Lr(), l === n && (l = null), r = Qt(i, a, o, s, c, l));
          } else z = r, r = n;
        } else z = r, r = n;
      } else z = r, r = n;
      if (r === n && (r = z, i = pr(), i === n ? (z = r, r = n) : (a = Dr(), a === n ? (z = r, r = n) : (o = Lr(), o === n && (o = null), r = $t(i, a, o))), r === n)) {
        if (r = z, i = mr(), i !== n) {
          if (a = z, o = [], s = Pr(), s !== n) for (; s !== n;) o.push(s), s = Pr();else o = n;
          a = o === n ? o : e.substring(a, z), a === n ? (z = r, r = n) : r = en(i, a);
        } else z = r, r = n;
        r === n && (r = z, i = hr(), i === n ? (z = r, r = n) : (a = Dr(), a === n ? (z = r, r = n) : r = tn(i, a)), r === n && (r = z, i = gr(), i === n ? (z = r, r = n) : (a = Lr(), a === n ? (z = r, r = n) : r = nn(i, a)), r === n && (r = z, i = _r(), i === n ? (z = r, r = n) : (a = Lr(), a === n ? (z = r, r = n) : r = rn(i, a)), r === n && (r = z, i = Tr(), i === n ? (z = r, r = n) : (a = kr(), a === n ? (z = r, r = n) : (o = Lr(), o === n && (o = null), r = an(i, a, o))), r === n && (r = z, i = Er(), i === n ? (z = r, r = n) : (a = Dr(), a === n ? (z = r, r = n) : (o = dr(), o === n ? (z = r, r = n) : (s = Lr(), s === n ? (z = r, r = n) : r = on(i, a, o, s)))))))));
      }
      r === n ? (z = t, t = n) : (ve.test(e.charAt(z)) ? (i = e.charAt(z), z++) : (i = n, Dn === 0 && Ln(_t)), i === n && (i = null), t = sn(r, i));
    }
    return Dn--, t === n && (r = n, Dn === 0 && Ln(gt)), On[p] = {
      nextPos: z,
      result: t
    }, t;
  }
  function Lr() {
    var t,
      r,
      i,
      a = z * 76 + 53,
      o = On[a];
    if (o) return z = o.nextPos, o.result;
    if (Dn++, t = z, r = [], ye.test(e.charAt(z)) ? (i = e.charAt(z), z++) : (i = n, Dn === 0 && Ln(yt)), i !== n) for (; i !== n;) r.push(i), ye.test(e.charAt(z)) ? (i = e.charAt(z), z++) : (i = n, Dn === 0 && Ln(yt));else r = n;
    return t = r === n ? r : e.substring(t, z), Dn--, t === n && (r = n, Dn === 0 && Ln(vt)), On[a] = {
      nextPos: z,
      result: t
    }, t;
  }
  function Rr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c = z * 76 + 54,
      l = On[c];
    if (l) return z = l.nextPos, l.result;
    if (Dn++, t = z, r = z, i = z, Dn++, a = z, o = ii(), o === n && (o = null), e.charCodeAt(z) === 35 ? (s = A, z++) : (s = n, Dn === 0 && Ln(Ge)), s === n ? (z = a, a = n) : (o = [o, s], a = o), Dn--, a === n ? i = void 0 : (z = i, i = n), i !== n) {
      if (a = [], ye.test(e.charAt(z)) ? (o = e.charAt(z), z++) : (o = n, Dn === 0 && Ln(yt)), o !== n) for (; o !== n;) a.push(o), ye.test(e.charAt(z)) ? (o = e.charAt(z), z++) : (o = n, Dn === 0 && Ln(yt));else a = n;
      a === n ? (z = r, r = n) : (ve.test(e.charAt(z)) ? (o = e.charAt(z), z++) : (o = n, Dn === 0 && Ln(_t)), o === n && (o = null), i = [i, a, o], r = i);
    } else z = r, r = n;
    return r === n && (ve.test(e.charAt(z)) ? (r = e.charAt(z), z++) : (r = n, Dn === 0 && Ln(_t))), t = r === n ? r : e.substring(t, z), Dn--, t === n && (r = n, Dn === 0 && Ln(bt)), On[c] = {
      nextPos: z,
      result: t
    }, t;
  }
  function zr() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c,
      l,
      u = z * 76 + 55,
      d = On[u];
    if (d) return z = d.nextPos, d.result;
    if (t = z, r = z, i = Br(), i === n ? (z = r, r = n) : (ve.test(e.charAt(z)) ? (a = e.charAt(z), z++) : (a = n, Dn === 0 && Ln(_t)), a === n ? (z = r, r = n) : (o = Fr(), o === n && (o = null), r = cn(i, a, o))), r !== n) {
      for (i = [], a = z, o = Sr(), o === n ? (z = a, a = n) : (s = $r(), s === n ? (z = a, a = n) : (ve.test(e.charAt(z)) ? (c = e.charAt(z), z++) : (c = n, Dn === 0 && Ln(_t)), c === n ? (z = a, a = n) : (l = Fr(), l === n && (l = null), a = ln(r, o, s, c, l)))); a !== n;) i.push(a), a = z, o = Sr(), o === n ? (z = a, a = n) : (s = $r(), s === n ? (z = a, a = n) : (ve.test(e.charAt(z)) ? (c = e.charAt(z), z++) : (c = n, Dn === 0 && Ln(_t)), c === n ? (z = a, a = n) : (l = Fr(), l === n && (l = null), a = ln(r, o, s, c, l))));
      a = z, o = Cr(), o === n ? (z = a, a = n) : (ve.test(e.charAt(z)) ? (s = e.charAt(z), z++) : (s = n, Dn === 0 && Ln(_t)), s === n ? (z = a, a = n) : (c = Fr(), c === n && (c = null), a = un(r, i, o, s, c))), a === n && (a = null), o = wr(), o === n ? (z = t, t = n) : (ve.test(e.charAt(z)) ? (s = e.charAt(z), z++) : (s = n, Dn === 0 && Ln(_t)), s === n && (s = null), t = dn(r, i, a, o, s));
    } else z = t, t = n;
    return On[u] = {
      nextPos: z,
      result: t
    }, t;
  }
  function Br() {
    var e,
      t,
      r,
      i = z * 76 + 56,
      a = On[i];
    return a ? (z = a.nextPos, a.result) : (Dn++, e = z, t = br(), t === n ? (z = e, e = n) : (r = Dr(), r === n ? (z = e, e = n) : e = fn(t, r)), e === n && (e = z, t = xr(), t === n ? (z = e, e = n) : (r = Dr(), r === n ? (z = e, e = n) : e = pn(t, r)), e === n && (e = z, t = yr(), t === n ? (z = e, e = n) : (r = $r(), r === n && (r = null), e = mn(t, r)))), Dn--, e === n && (t = n, Dn === 0 && Ln(xt)), On[i] = {
      nextPos: z,
      result: e
    }, e);
  }
  function Vr() {
    var e,
      t,
      r,
      i,
      a = z * 76 + 57,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (Dn++, e = Vn(), e === n && (e = z, t = Xn(), t === n ? (z = e, e = n) : (r = $r(), r === n ? (z = e, e = n) : (i = Zn(), i === n ? (z = e, e = n) : e = hn(t, r, i))), e === n && (e = Dr())), Dn--, e === n && (t = n, Dn === 0 && Ln(St)), On[a] = {
      nextPos: z,
      result: e
    }, e);
  }
  function Hr() {
    var e,
      t,
      r,
      i,
      a,
      o = z * 76 + 58,
      s = On[o];
    return s ? (z = s.nextPos, s.result) : (Dn++, e = z, t = vr(), t === n ? (z = e, e = n) : (r = Xn(), r === n && (r = null), i = Dr(), i === n ? (z = e, e = n) : (a = Zn(), a === n && (a = null), e = gn(t, r, i, a))), e === n && (e = z, t = nr(), t === n && (t = er(), t === n && (t = $n(), t === n && (t = tr()))), t === n ? (z = e, e = n) : (r = Hr(), r === n ? (z = e, e = n) : e = _n(t, r)), e === n && (e = Vr())), Dn--, e === n && (t = n, Dn === 0 && Ln(Ct)), On[o] = {
      nextPos: z,
      result: e
    }, e);
  }
  function Ur() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 59,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Hr(), t !== n) {
      for (r = [], i = z, a = rr(), a === n && (a = ir(), a === n && (a = ar())), a === n ? (z = i, i = n) : (o = Hr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = rr(), a === n && (a = ir(), a === n && (a = ar())), a === n ? (z = i, i = n) : (o = Hr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(wt)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Wr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 60,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Ur(), t !== n) {
      for (r = [], i = z, a = nr(), a === n && (a = er()), a === n ? (z = i, i = n) : (o = Ur(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = nr(), a === n && (a = er()), a === n ? (z = i, i = n) : (o = Ur(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(Tt)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Gr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 61,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Wr(), t !== n) {
      for (r = [], i = z, a = Un(), a === n && (a = Hn()), a === n ? (z = i, i = n) : (o = Wr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = Un(), a === n && (a = Hn()), a === n ? (z = i, i = n) : (o = Wr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(Et)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Kr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 62,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Gr(), t !== n) {
      for (r = [], i = z, a = Wn(), a === n && (a = Gn(), a === n && (a = or(), a === n && (a = sr()))), a === n ? (z = i, i = n) : (o = Gr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = Wn(), a === n && (a = Gn(), a === n && (a = or(), a === n && (a = sr()))), a === n ? (z = i, i = n) : (o = Gr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(Dt)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function qr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 63,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Kr(), t !== n) {
      for (r = [], i = z, a = Kn(), a === n && (a = qn()), a === n ? (z = i, i = n) : (o = Kr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = Kn(), a === n && (a = qn()), a === n ? (z = i, i = n) : (o = Kr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(Ot)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Jr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 64,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = qr(), t !== n) {
      for (r = [], i = z, a = ur(), a === n ? (z = i, i = n) : (o = qr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = ur(), a === n ? (z = i, i = n) : (o = qr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(kt)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Yr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 65,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Jr(), t !== n) {
      for (r = [], i = z, a = lr(), a === n ? (z = i, i = n) : (o = Jr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = lr(), a === n ? (z = i, i = n) : (o = Jr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(At)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Xr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 66,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Yr(), t !== n) {
      for (r = [], i = z, a = cr(), a === n ? (z = i, i = n) : (o = Yr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = cr(), a === n ? (z = i, i = n) : (o = Yr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(jt)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Zr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 67,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Xr(), t !== n) {
      for (r = [], i = z, a = Jn(), a === n ? (z = i, i = n) : (o = Xr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = Jn(), a === n ? (z = i, i = n) : (o = Xr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(Mt)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function Qr() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 68,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (Dn++, e = z, t = Zr(), t !== n) {
      for (r = [], i = z, a = Yn(), a === n ? (z = i, i = n) : (o = Zr(), o === n ? (z = i, i = n) : (a = [a, o], i = a)); i !== n;) r.push(i), i = z, a = Yn(), a === n ? (z = i, i = n) : (o = Zr(), o === n ? (z = i, i = n) : (a = [a, o], i = a));
      e = vn(t, r);
    } else z = e, e = n;
    return Dn--, e === n && (t = n, Dn === 0 && Ln(Nt)), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function $r() {
    var e,
      t = z * 76 + 69,
      r = On[t];
    return r ? (z = r.nextPos, r.result) : (Dn++, e = Qr(), Dn--, e === n && Dn === 0 && Ln(Pt), On[t] = {
      nextPos: z,
      result: e
    }, e);
  }
  function ei() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 70,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    for (Dn++, e = z, t = ii(), t === n && (t = null), r = [], i = z, a = ti(), a === n ? (z = i, i = n) : (o = ii(), o === n && (o = null), a = [a, o], i = a); i !== n;) r.push(i), i = z, a = ti(), a === n ? (z = i, i = n) : (o = ii(), o === n && (o = null), a = [a, o], i = a);
    return e = yn(t, r), Dn--, t = n, Dn === 0 && Ln(Ft), On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function ti() {
    var e,
      t,
      r,
      i,
      a,
      o,
      s = z * 76 + 71,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (e = ni(), e === n) {
      if (e = z, t = ri(), t !== n) {
        for (r = [], i = z, a = ii(), a === n ? (z = i, i = n) : (o = ti(), o === n ? (z = i, i = n) : i = bn(t, a, o)); i !== n;) r.push(i), i = z, a = ii(), a === n ? (z = i, i = n) : (o = ti(), o === n ? (z = i, i = n) : i = bn(t, a, o));
        e = xn(t, r);
      } else z = e, e = n;
    }
    return On[s] = {
      nextPos: z,
      result: e
    }, e;
  }
  function ni() {
    var t,
      r,
      i,
      a,
      o,
      s = z * 76 + 72,
      c = On[s];
    if (c) return z = c.nextPos, c.result;
    if (t = z, r = z, e.substr(z, 2) === se ? (i = se, z += 2) : (i = n, Dn === 0 && Ln(It)), i !== n) {
      for (a = [], ye.test(e.charAt(z)) ? (o = e.charAt(z), z++) : (o = n, Dn === 0 && Ln(yt)); o !== n;) a.push(o), ye.test(e.charAt(z)) ? (o = e.charAt(z), z++) : (o = n, Dn === 0 && Ln(yt));
      i = [i, a], r = i;
    } else z = r, r = n;
    return t = r === n ? r : e.substring(t, z), On[s] = {
      nextPos: z,
      result: t
    }, t;
  }
  function ri() {
    var t,
      r,
      i,
      a,
      o,
      s,
      c,
      l = z * 76 + 73,
      u = On[l];
    if (u) return z = u.nextPos, u.result;
    if (t = z, r = z, e.substr(z, 2) === ce ? (i = ce, z += 2) : (i = n, Dn === 0 && Ln(Lt)), i !== n) {
      for (a = [], o = z, s = z, Dn++, e.substr(z, 2) === le ? (c = le, z += 2) : (c = n, Dn === 0 && Ln(Rt)), Dn--, c === n ? s = void 0 : (z = s, s = n), s === n ? (z = o, o = n) : (e.length > z ? (c = e.charAt(z), z++) : (c = n, Dn === 0 && Ln(zt)), c === n ? (z = o, o = n) : o = Sn(c)); o !== n;) a.push(o), o = z, s = z, Dn++, e.substr(z, 2) === le ? (c = le, z += 2) : (c = n, Dn === 0 && Ln(Rt)), Dn--, c === n ? s = void 0 : (z = s, s = n), s === n ? (z = o, o = n) : (e.length > z ? (c = e.charAt(z), z++) : (c = n, Dn === 0 && Ln(zt)), c === n ? (z = o, o = n) : o = Sn(c));
      e.substr(z, 2) === le ? (o = le, z += 2) : (o = n, Dn === 0 && Ln(Rt)), o === n ? (z = r, r = n) : (i = [i, a, o], r = i);
    } else z = r, r = n;
    return t = r === n ? r : e.substring(t, z), On[l] = {
      nextPos: z,
      result: t
    }, t;
  }
  function ii() {
    var t,
      r,
      i,
      a = z * 76 + 74,
      o = On[a];
    if (o) return z = o.nextPos, o.result;
    if (Dn++, t = z, r = [], be.test(e.charAt(z)) ? (i = e.charAt(z), z++) : (i = n, Dn === 0 && Ln(Vt)), i !== n) for (; i !== n;) r.push(i), be.test(e.charAt(z)) ? (i = e.charAt(z), z++) : (i = n, Dn === 0 && Ln(Vt));else r = n;
    return t = r === n ? r : e.substring(t, z), Dn--, t === n && (r = n, Dn === 0 && Ln(Bt)), On[a] = {
      nextPos: z,
      result: t
    }, t;
  }
  function ai() {
    var t,
      r,
      i,
      a = z * 76 + 75,
      o = On[a];
    return o ? (z = o.nextPos, o.result) : (t = z, r = z, Dn++, de.test(e.charAt(z)) ? (i = e.charAt(z), z++) : (i = n, Dn === 0 && Ln(st)), Dn--, i === n ? r = void 0 : (z = r, r = n), r === n ? (z = t, t = n) : (i = ei(), t = Cn(i)), On[a] = {
      nextPos: z,
      result: t
    }, t);
  }
  e = ytt(e);
  let oi = (e, t) => ({
      type: e,
      ...t
    }),
    si = (...e) => e.flat().filter(e => e != null && e !== `` && e.length !== 0),
    ci = e => e.length > 1 ? e : e[0],
    li = (...e) => ci(si(e.flat())),
    ui = (...e) => e.flat().reduce((e, [t, n]) => ({
      type: `binary`,
      operator: t,
      left: e,
      right: n
    }));
  if (kn = a(), kn !== n && z === e.length) return kn;
  throw kn !== n && z < e.length && Ln(Nn()), Rn(En, Tn < e.length ? e.charAt(Tn) : null, Tn < e.length ? In(Tn, Tn + 1) : In(Tn, Tn));
}

var Ttt = function (e, t) {
  return Net(xtt)(t?.preserveComments ? e : ctt(e), t);
};
var Ett = {
  float: `float`,
  vec2: `float2`,
  vec3: `float3`,
  vec4: `float4`,
  int: `int`,
  ivec2: `int2`,
  ivec3: `int3`,
  ivec4: `int4`,
  bool: `bool`,
  bvec2: `bool2`,
  bvec3: `bool3`,
  bvec4: `bool4`,
  mat2: `float2x2`,
  mat3: `float3x3`,
  mat4: `float4x4`,
  sampler2D: `int`
};
function Dtt(e) {
  let t = false,
    n = Ttt(e, {
      preserveComments: false
    });
  vtt(n, {
    version: {
      enter(e) {
        t = Number.parseInt(e.node.value, 10) >= 300;
      }
    }
  });
  let r = V5(btt(n)),
    i = e => r.substring(e.start.offset, e.end.offset),
    a = itt(r, {
      stage: `fragment`,
      failOnWarn: true
    }),
    o = Ott(a);
  if (!o) throw Error(`main() is missing!`);
  let s = new Set();
  for (let e of a.scopes) {
    for (let t of Object.keys(e.bindings)) s.add(t);
    for (let t of Object.keys(e.types)) s.add(t);
    for (let t of Object.keys(e.functions)) s.add(t);
  }
  let c = [];
  A5(a, {
    declarator_list: {
      enter(e) {
        if (Att(e.node.specified_type)) {
          let t = e.node.specified_type.specifier.specifier;
          if (t.type !== `keyword` || !Ett[t.token]) throw Error(`Unsupported uniform type: ${i(e.node.specified_type.location)}`);
          for (let n of e.node.declarations) switch (t.token) {
            case `sampler2D`:
              c.push({
                name: n.identifier.identifier,
                type: `sampler2D`
              });
              break;
            case `bool`:
            case `bvec2`:
            case `bvec3`:
            case `bvec4`:
              c.push({
                name: n.identifier.identifier,
                type: `bool`
              });
              break;
            case `int`:
            case `ivec2`:
            case `ivec3`:
            case `ivec4`:
              c.push({
                name: n.identifier.identifier,
                type: `int`
              });
              break;
            case `float`:
            case `vec2`:
            case `vec3`:
            case `vec4`:
              c.push({
                name: n.identifier.identifier,
                type: `float`
              });
          }
        }
      }
    }
  });
  let l = e => {
      let t,
        n = 0;
      do t = `${e}_${n++}`; while (s.has(t));
      return s.add(t), t;
    },
    u,
    d = l(`fragCoord`),
    f = [],
    p = new Map(),
    m = new Map(),
    h,
    g;
  if (A5(a, {
    identifier: {
      enter(e) {
        !t && e.node.identifier === `gl_FragColor` ? (u ??= l(`fragColor`), e.node.identifier = u) : e.node.identifier === `gl_FragCoord` && (e.node.identifier = d);
      }
    },
    function_call: {
      enter(e) {
        if (e.node.identifier.type !== `identifier`) return;
        let n = e.node.identifier.identifier;
        n === (t ? `texture` : `texture2D`) ? (h ??= l(`texture`), e.node.identifier.identifier = h) : n === `textureSize` && (g ??= l(`textureSize`), e.node.identifier.identifier = g);
      }
    },
    declaration_statement: {
      enter(e) {
        let t = e.node.declaration;
        if (t.type === `precision`) e.remove();else if (t.type === `declarator_list`) {
          let n = t.specified_type.qualifiers;
          if (!n) return;
          for (let r of n) if (r.type === `keyword`) {
            if (r.token === `out`) {
              if (u || t.declarations.length !== 1) throw Error("More than one `out` variables are not allowed!");
              if (t.declarations[0].quantifier?.length || t.specified_type.specifier.specifier.type !== `keyword` || t.specified_type.specifier.specifier.token !== `vec4` || t.specified_type.specifier.quantifier?.length) throw Error("Must use a single `out vec4` variable!" + JSON.stringify(t));
              u = t.declarations[0].identifier.identifier, e.remove();
              return;
            }
            if (r.token === `in` || r.token === `varying`) throw Error(`The shader must not use anything but gl_FragCoord and uniforms!`);
            if (r.token === `uniform` && t.specified_type.specifier.specifier.type === `keyword` && t.specified_type.specifier.specifier.token === `sampler2D`) {
              t.specified_type.specifier.specifier.token = `shader`;
              for (let e of t.declarations) p.set(e.identifier.identifier, f.length), f.push(e.identifier.identifier);
            }
          }
        }
      }
    }
  }), !u) throw Error("No color output found. Expected `out vec4 <name>` or `gl_FragColor`.");
  if (A5(a, {
    keyword: {
      enter(e) {
        e.node.token = Ett[e.node.token] ?? e.node.token;
      }
    }
  }), A5(a, {
    declarator_list: {
      enter(e) {
        Att(e.node.specified_type) && e.skip();
      }
    },
    identifier: {
      enter(e) {
        e.node.identifier = p.get(e.node.identifier)?.toString() ?? e.node.identifier;
      }
    }
  }), h && (f.length === 1 ? a.program.unshift(`float4 ${h}(int t, float2 p) { return ${f[0]}.eval(p); }\n`) : a.program.unshift(`float4 ${h}(int t, float2 p) {
  switch (t) {
    ${f.map((e, t) => `case ${t}:${t === f.length - 1 ? ` default:` : ``} return ${e}.eval(p);`).join(`
`)}
  }
}
`)), g) {
    for (let e of f) m.set(e, l(`uTextureSize`));
    a.program.unshift(`int2 ${g}(int t, int lod) { return ${g}(t); }\n`), f.length === 1 ? a.program.unshift(`int2 ${g}(int t) { return ${m.get(f[0])}; }\n`) : a.program.unshift(`int2 ${g}(int t) {
  switch (t) {
    ${f.map((e, t) => `case ${t}:${t === f.length - 1 ? ` default:` : ``} return ${m.get(e)};`).join(`
`)}
  }
}
`);
  }
  let _ = 0;
  for (let e = 0; e < a.program.length; e++) {
    let t = a.program[e];
    t.type === `declaration_statement` && t.declaration.type === `declarator_list` && Att(t.declaration.specified_type) && a.program.splice(_++, 0, ...a.program.splice(e, 1));
  }
  if (m.size !== 0) {
    for (let e of c) if (e.type === `sampler2D`) {
      let t = m.get(e.name);
      if (t === void 0) continue;
      e.sizeName = t, a.program.splice(_++, 0, `uniform int2 ${t};\n`);
    }
  }
  a.program.splice(_, 0, `
    float4 ${u};
    float2 ${d};
    `);
  let v = l(`fragCoord`);
  return ktt(o, u, d, v), t && a.program.unshift(`#version 300
`), {
    sksl: z5(a),
    uniforms: c
  };
}

function Ott(e) {
  for (let t of e.program) if (t.type === `function` && t.prototype.header.name.identifier === `main`) return t;
}

function ktt(e, t, n, r) {
  e.prototype.header.returnType = `float4 `, e.prototype.parameters = [`float2 ${r}`], e.body.statements.unshift(`${n} = ${r};\n`), A5(e.body, {
    return_statement: {
      enter(e) {
        e.replaceWith({
          type: `literal`,
          literal: `return ${t};`,
          whitespace: `
`
        });
      }
    }
  }), e.body.statements.push(`return ${t};\n`);
}

function Att(e) {
  return e.qualifiers?.some(e => e.type === `keyword` && e.token === `uniform`) === true;
}

var jtt = class {
  getUniformCount() {
    return this.runtimeEffect.getUniformCount();
  }
  getUniformSize() {
    return this.runtimeEffect.getUniformSize();
  }
  getUniform(e) {
    return this.runtimeEffect.getUniform(e);
  }
  constructor(e, t) {
    let {
        sksl: n,
        uniforms: r
      } = t,
      i = e.RuntimeEffect.Make(n);
    if (i.effect == null || i.error != null) throw Error(i.error ?? `Failed to create RuntimeEffect!`);
    this.runtimeEffect = i.effect, this.textures = r.filter(e => e.type === `sampler2D`).map(({
      name: e
    }) => e);
    let a = new Map(r.filter(e => e.type === `sampler2D` && e.sizeName !== void 0).map(({
      sizeName: e,
      name: t
    }) => [e, t]));
    if (this.textureSizeOffsets = new Map(), a.size !== 0) for (let e = 0; e < this.runtimeEffect.getUniformCount(); e++) {
      let t = this.runtimeEffect.getUniform(e),
        n = a.get(t.name);
      n && this.textureSizeOffsets.set(n, t.offset);
    }
  }
  delete() {
    this.runtimeEffect.delete();
  }
  updateUniformsWithTexture(e, t, n) {
    let r = new Int32Array(e.buffer, e.byteOffset, e.length / Int32Array.BYTES_PER_ELEMENT),
      i = this.textureSizeOffsets.get(t);
    i !== void 0 && (r[i / Int32Array.BYTES_PER_ELEMENT] = n.width, r[i / Int32Array.BYTES_PER_ELEMENT + 1] = n.height);
  }
  makeShader(e, t, n) {
    if (n.length !== this.textures.length) throw Error(`Expected ${this.textures.length} images, got ${n.length}`);
    let r = new Int32Array(t.buffer, t.byteOffset, t.length / Int32Array.BYTES_PER_ELEMENT);
    for (let e = 0; e < n.length; e++) {
      let t = this.textureSizeOffsets.get(this.textures[e]);
      if (t === void 0) continue;
      let i = n[e];
      if (r[t / Int32Array.BYTES_PER_ELEMENT] !== i.width || r[t / Int32Array.BYTES_PER_ELEMENT + 1] !== i.height) throw Error(`Incorrect texture size for ${this.textures[e]}`);
    }
    let i = n.map(({
        shader: e,
        width: t,
        height: n
      }) => e.makeWithLocalMatrix([1 / t, 0, 0, 0, 0, 1 / n, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1])),
      a = this.runtimeEffect.makeShaderWithChildren(t, i, [1, 0, 0, 0, 0, -1, 0, e, 0, 0, 1, 0, 0, 0, 0, 1]);
    for (let e of i) e.delete();
    return a;
  }
};
var Mtt = [`float`, `int`, `bool`, `vec2`, `vec3`, `vec4`, `ivec2`, `ivec3`, `ivec4`, `sampler2D`];
function Ntt(e) {
  let t = itt(e, {
      stage: `fragment`,
      includeLocation: true
    }),
    n = [];
  for (let r of t.program) {
    if (r.type !== `declaration_statement`) continue;
    let t = r.declaration;
    if (t.type !== `declarator_list` || !Ptt(t)) continue;
    let i = Ftt(t);
    if (i == null) continue;
    let a = t.location?.start?.offset,
      o = a == null ? {} : Itt(e, a);
    for (let e of t.declarations) n.push({
      name: e.identifier.identifier,
      glslType: i,
      annotations: o
    });
  }
  return n;
}

function Ptt(e) {
  let t = e.specified_type?.qualifiers ?? [];
  for (let e of t) if (e.type === `keyword` && e.token === `uniform`) return true;
  return false;
}

function Ftt(e) {
  let t = e.specified_type?.specifier?.specifier;
  if (t.type === `keyword` && Mtt.includes(t.token)) return t.token;
}

function Itt(e, t) {
  let n = t - 1;
  for (; n >= 0 && Ltt(e[n]);) n--;
  if (n < 3 || e[n] !== `/` || e[n - 1] !== `*`) return {};
  let r = n - 2;
  for (; r >= 1;) {
    if (e[r - 1] === `/` && e[r] === `*`) {
      let t = e.substring(r + 1, n - 1);
      return t.startsWith(`*`) ? Rtt(t.substring(1)) : {};
    }
    r--;
  }
  return {};
}

function Ltt(e) {
  return e === ` ` || e === `	` || e === `
` || e === `\r`;
}

function Rtt(e) {
  let t = {};
  for (let n of e.split(`
`)) {
    let e = n.replace(/^\s*\*\s?/, ``).trim();
    if (e.length === 0) continue;
    let r = e;
    for (; r.length > 0;) {
      let e = r.match(/^@(\w+)\s*/);
      if (!e) break;
      let n = e[1];
      r = r.substring(e[0].length);
      let {
        args: i,
        remaining: a
      } = ztt(r);
      r = a, Btt(t, n, i);
    }
  }
  return t;
}

function ztt(e) {
  if (e.length === 0) return {
    args: ``,
    remaining: ``
  };
  if (e[0] === `(`) {
    let t = 0,
      n = -1;
    for (let r = 0; r < e.length; r++) if (e[r] === `(`) t++;else if (e[r] === `)` && (t--, t === 0)) {
      n = r;
      break;
    }
    if (n < 0) throw Error(`Unterminated argument list in annotation: '${e}'`);
    return {
      args: e.substring(1, n),
      remaining: e.substring(n + 1).trimStart()
    };
  }
  let t = e.indexOf(`@`);
  return t < 0 ? {
    args: e.trim(),
    remaining: ``
  } : {
    args: e.substring(0, t).trim(),
    remaining: e.substring(t)
  };
}

function Btt(e, t, n) {
  switch (t) {
    case `color`:
      if (n.length > 0) throw Error(`@color takes no arguments`);
      e.color = true;
      break;
    case `resolution`:
      if (n.length > 0) throw Error(`@resolution takes no arguments`);
      e.resolution = true;
      break;
    case `time`:
      if (n.length > 0) throw Error(`@time takes no arguments`);
      e.time = true;
      break;
    case `mouse`:
      if (n.length > 0) throw Error(`@mouse takes no arguments`);
      e.mouse = true;
      break;
    case `min`:
      e.min = Utt(`@min`, n);
      break;
    case `max`:
      e.max = Utt(`@max`, n);
      break;
    case `range`:
      {
        let t = Htt(n);
        if (t.length !== 2) throw Error(`@range expects 2 numeric arguments`);
        e.min = K5(`@range`, t[0]), e.max = K5(`@range`, t[1]);
        break;
      }
    case `default`:
      e.defaultValue = Vtt(n);
      break;
    case `sdf`:
      if (n.length > 0) throw Error(`@sdf takes no arguments`);
      e.sdf = true;
      break;
    case `content`:
      if (n.length > 0) throw Error(`@content takes no arguments`);
      e.content = true;
      break;
    case `backdrop`:
      if (n.length > 0) throw Error(`@backdrop takes no arguments`);
      e.backdrop = true;
      break;
    case `mipmap`:
      switch (n.trim()) {
        case ``:
        case `true`:
          e.mipmap = true;
          break;
        case `false`:
          e.mipmap = false;
          break;
        default:
          throw Error(`@mipmap takes true or false`);
      }
      break;
    case `label`:
      {
        let t = n.trim();
        if (t.length === 0) throw Error(`@label requires a value`);
        e.label = t;
        break;
      }
    default:
      throw Error(`Unknown annotation directive: @${t}`);
  }
}

function Vtt(e) {
  let t = e.trim();
  if (t.length === 0) throw Error(`@default requires a value`);
  if (t === `true`) return true;
  if (t === `false`) return false;
  if (t.startsWith(`#`)) {
    if (!/^#[0-9a-fA-F]+$/.test(t)) throw Error(`@default invalid hex literal: '${t}'`);
    return t;
  }
  let n = Htt(t);
  return n.length === 1 ? Number.isFinite(Number.parseFloat(n[0])) ? K5(`@default`, n[0]) : n[0] : n.map(e => K5(`@default`, e));
}

function Htt(e) {
  return e.split(`,`).map(e => e.trim()).filter(e => e.length > 0);
}

function Utt(e, t) {
  let n = t.trim();
  if (n.length === 0) throw Error(`${e} requires a numeric argument`);
  return K5(e, n);
}

function K5(e, t) {
  let n = Number.parseFloat(t);
  if (!Number.isFinite(n)) throw Error(`${e} got non-numeric value: '${t}'`);
  return n;
}

var q5 = `pencil:background`;
var J5 = `pencil:object`;
function Wtt(e, t) {
  return typeof t == `string` ? t.length === 0 ? void 0 : t : e.defaultValue;
}

function Gtt(e) {
  return e === `pencil:background` || e === `pencil:object`;
}

function Ktt(e, t) {
  let n = new Map();
  for (let e = 0; e < t.getUniformCount(); e++) {
    let r = t.getUniform(e);
    n.set(r.name, r.offset);
  }
  let r = [];
  for (let t of e) r.push(qtt(t.name, t.glslType, t.annotations, n.get(t.name)));
  return {
    uniforms: r,
    uniformSize: t.getUniformSize()
  };
}

function qtt(e, t, n, r) {
  if (n.color) {
    if (t !== `vec3` && t !== `vec4`) throw Error(`Uniform '${e}': @color requires vec3 or vec4`);
    return Z5(e, n, t), Y5(e, n, t), Q5(e, r), {
      type: `color`,
      name: e,
      label: n.label,
      offset: r,
      alpha: t.endsWith(`4`),
      defaultValue: Xtt(e, n, t)
    };
  }
  if (n.resolution) {
    if (t !== `vec2` && t !== `ivec2`) throw Error(`Uniform '${e}': @resolution requires vec2 or ivec2`);
    return X5(e, n), Z5(e, n, t), Y5(e, n, t), Q5(e, r), {
      type: `resolution`,
      name: e,
      label: n.label,
      offset: r,
      integer: t.startsWith(`i`)
    };
  }
  if (n.time) {
    if (t !== `float`) throw Error(`Uniform '${e}': @time requires float`);
    if (X5(e, n), Z5(e, n, t), n.defaultValue != null) throw Error(`Uniform '${e}': @time does not support @default`);
    return Y5(e, n, t), Q5(e, r), {
      type: `time`,
      name: e,
      label: n.label,
      offset: r
    };
  }
  if (n.mouse) {
    if (t !== `vec2` && t !== `ivec2`) throw Error(`Uniform '${e}': @mouse requires vec2 or ivec2`);
    if (X5(e, n), Z5(e, n, t), n.defaultValue != null) throw Error(`Uniform '${e}': @mouse does not support @default`);
    return Y5(e, n, t), Q5(e, r), {
      type: `mouse`,
      name: e,
      label: n.label,
      offset: r,
      integer: t.startsWith(`i`)
    };
  }
  if (n.sdf) {
    if (t !== `sampler2D`) throw Error(`Uniform '${e}': @sdf requires sampler2D`);
    if (X5(e, n), Z5(e, n, t), n.defaultValue != null) throw Error(`Uniform '${e}': @sdf does not support @default`);
    if (n.mipmap != null) throw Error(`Uniform '${e}': @sdf does not support @mipmap`);
    return {
      type: `sdf`,
      name: e,
      label: n.label
    };
  }
  if (n.content || n.backdrop) {
    let r = n.content ? `@content` : `@backdrop`;
    if (t !== `sampler2D`) throw Error(`Uniform '${e}': ${r} requires sampler2D`);
    if (X5(e, n), Z5(e, n, t), n.defaultValue != null) throw Error(`Uniform '${e}': ${r} does not support @default`);
    return {
      type: `sampler2D`,
      name: e,
      label: n.label,
      mipmap: n.mipmap ?? false,
      defaultValue: n.content ? J5 : q5
    };
  }
  switch (t) {
    case `float`:
      {
        X5(e, n), Y5(e, n, t), Q5(e, r);
        let i = Jtt(e, n);
        return {
          type: `float`,
          name: e,
          label: n.label,
          offset: r,
          defaultValue: i,
          min: n.min,
          max: n.max
        };
      }
    case `int`:
      {
        X5(e, n), Y5(e, n, t), Q5(e, r);
        let i = Math.trunc(Jtt(e, n));
        return {
          type: `int`,
          name: e,
          label: n.label,
          offset: r,
          defaultValue: i,
          min: n.min,
          max: n.max
        };
      }
    case `bool`:
      if (X5(e, n), Z5(e, n, t), Y5(e, n, t), Q5(e, r), n.defaultValue != null && typeof n.defaultValue != `boolean`) throw Error(`Uniform '${e}' is bool, @default must be true or false`);
      return {
        type: `bool`,
        name: e,
        label: n.label,
        offset: r,
        defaultValue: n.defaultValue ?? false
      };
    case `vec2`:
    case `vec3`:
    case `vec4`:
    case `ivec2`:
    case `ivec3`:
    case `ivec4`:
      {
        Z5(e, n, t), Y5(e, n, t), Q5(e, r);
        let i = Number.parseInt(t.charAt(t.length - 1), 10);
        return {
          type: `vec`,
          name: e,
          label: n.label,
          offset: r,
          dimension: i,
          integer: t.startsWith(`i`),
          defaultValue: Ytt(e, n, i)
        };
      }
    case `sampler2D`:
      if (X5(e, n), Z5(e, n, t), n.defaultValue != null && (typeof n.defaultValue != `string` || !Gtt(n.defaultValue))) throw Error(`Uniform '${e}': sampler2D @default must be ${q5} or ${J5}`);
      return {
        type: `sampler2D`,
        name: e,
        label: n.label,
        mipmap: n.mipmap ?? false,
        defaultValue: n.defaultValue
      };
    default:
      throw Error(`Unsupported uniform type: ${t}`);
  }
}

function Jtt(e, t) {
  if (t.defaultValue != null && typeof t.defaultValue != `number`) throw Error(`Uniform '${e}': @default must be a single number`);
  return t.defaultValue ?? 0;
}

function Ytt(e, t, n) {
  if (t.defaultValue != null && (!Array.isArray(t.defaultValue) || t.defaultValue.length !== n || !t.defaultValue.every(e => typeof e == `number`))) throw Error(`Uniform '${e}': @default needs ${n} numbers`);
  return t.defaultValue ?? Array(n).fill(0);
}

function Xtt(e, t, n) {
  if (t.defaultValue == null) return n === `vec3` ? `#ffffff` : `#ffffffff`;
  if (typeof t.defaultValue == `string`) {
    if (!t.defaultValue.startsWith(`#`)) throw Error(`Uniform '${e}': @color @default must be a hex color`);
    return t.defaultValue;
  }
  let r = n === `vec3` ? 3 : 4;
  if (!Array.isArray(t.defaultValue) || t.defaultValue.length !== r || !t.defaultValue.every(e => typeof e == `number`)) throw Error(`Uniform '${e}': @color @default needs ${r} numbers`);
  return `#${t.defaultValue.map(e => Math.round(d3(0, e, 1) * 255).toString(16).padStart(2, `0`)).join(``)}`;
}

function Y5(e, t, n) {
  if (t.mipmap != null) throw Error(`Uniform '${e}': @mipmap is not valid for '${n}'`);
}

function X5(e, t) {
  if (t.color) throw Error(`Uniform '${e}': @color only valid for vec3/vec4`);
}

function Z5(e, t, n) {
  if (t.min != null || t.max != null) throw Error(`Uniform '${e}': @range/@min/@max is not valid for '${n}'`);
}

function Q5(e, t) {
  if (t === void 0) throw Error(`Uniform '${e}': unknown offset'`);
}

var Ztt = function (e) {
  return e[e.Parse = 0] = `Parse`, e;
}({});
async function Qtt(e) {
  let {
    sksl: t,
    uniforms: n
  } = Dtt(e.source);
  return {
    sksl: t,
    uniforms: n,
    declarations: Ntt(e.source)
  };
}

var $tt = {
  name: `shader-parse`,
  handlers: {
    0: {
      run: Qtt,
      transferParams: () => [],
      transferResult: () => []
    }
  }
};
function $5(e, t) {
  return {
    name: e.name,
    handlers: e.handlers,
    script: t
  };
}


export { $5, $tt, Gtt, J5, Ktt, Wtt, Ztt, jtt, q5, rtt };
